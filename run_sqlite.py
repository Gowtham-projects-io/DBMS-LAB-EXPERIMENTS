"""Run MySQL-style .sql lab files locally using Python's built-in sqlite3."""

import argparse
from pathlib import Path
import re
import sqlite3
import sys

ROOT = Path(__file__).resolve().parent
DEFAULT_SQL = ROOT / "Experiment 1 – DDL and DML Commands" / "exp1.sql"
MYSQL_ONLY_RE = re.compile(
    r"^\s*(?:--[^\n]*\n\s*)*(?:CREATE\s+DATABASE|DROP\s+DATABASE|USE)\b",
    re.IGNORECASE,
)


def split_statements(sql_text: str) -> list[str]:
    statements: list[str] = []
    buffer: list[str] = []
    for line in sql_text.splitlines(keepends=True):
        buffer.append(line)
        chunk = "".join(buffer)
        if sqlite3.complete_statement(chunk):
            stmt = chunk.strip()
            if stmt:
                statements.append(stmt)
            buffer.clear()
    remainder = "".join(buffer).strip()
    if remainder:
        statements.append(remainder)
    return statements


def print_table(cursor: sqlite3.Cursor) -> None:
    cols = [desc[0] for desc in cursor.description]
    rows = cursor.fetchall()
    widths = [
        max([len(str(c))] + [len("NULL" if r[i] is None else str(r[i])) for r in rows])
        for i, c in enumerate(cols)
    ]
    border = "+" + "+".join("-" * (w + 2) for w in widths) + "+"

    def format_row(values) -> str:
        cells = [
            f" {('NULL' if v is None else str(v)):<{w}} "
            for v, w in zip(values, widths)
        ]
        return "|" + "|".join(cells) + "|"

    print(border)
    print(format_row(cols))
    print(border)
    for row in rows:
        print(format_row(row))
    print(border)
    label = "row" if len(rows) == 1 else "rows"
    print(f"{len(rows)} {label} in set\n")


def run_statement(conn: sqlite3.Connection, stmt: str) -> None:
    if MYSQL_ONLY_RE.match(stmt):
        first_line = stmt.splitlines()[0]
        print(f"[skipped MySQL-only statement] {first_line}")
        return
    cursor = conn.execute(stmt)
    if cursor.description is not None:
        print_table(cursor)
    else:
        conn.commit()
        if cursor.rowcount >= 0:
            label = "row" if cursor.rowcount == 1 else "rows"
            print(f"Query OK, {cursor.rowcount} {label} affected")
        else:
            print("Query OK")


def interactive_shell(conn: sqlite3.Connection) -> None:
    print("Interactive SQLite shell (end statements with ';', type 'exit;' or 'quit' to leave).")
    buffer: list[str] = []
    while True:
        try:
            prompt = "sql> " if not buffer else "...> "
            line = input(prompt)
        except (EOFError, KeyboardInterrupt):
            print()
            break
        if not buffer and line.strip().lower().rstrip(";") in {"exit", "quit"}:
            break
        buffer.append(line + "\n")
        chunk = "".join(buffer)
        if sqlite3.complete_statement(chunk):
            buffer.clear()
            stmt = chunk.strip()
            if not stmt:
                continue
            try:
                run_statement(conn, stmt)
            except sqlite3.Error as exc:
                print(f"ERROR: {exc}")


def main() -> int:
    parser = argparse.ArgumentParser(description="Run a .sql file in SQLite.")
    parser.add_argument(
        "sql_file",
        nargs="?",
        default=str(DEFAULT_SQL),
        help="Path to the .sql file to execute.",
    )
    parser.add_argument(
        "--db",
        default=":memory:",
        help="SQLite database file path (default: in-memory).",
    )
    parser.add_argument(
        "-i",
        "--interactive",
        action="store_true",
        help="Open an interactive SQL prompt after running the file.",
    )
    args = parser.parse_args()

    raw_path = args.sql_file
    sql_path = Path(raw_path)
    read_path = sql_path
    if not read_path.is_file() and sys.platform == "win32" and not raw_path.startswith("\\\\?\\"):
        abs_path = str(sql_path.resolve())
        read_path = Path("\\\\?\\" + abs_path)
    if not read_path.is_file():
        print(f"File not found: {sql_path}", file=sys.stderr)
        return 1

    print(f"Running {sql_path} on SQLite ({args.db})\n")
    sql_text = read_path.read_text(encoding="utf-8")

    with sqlite3.connect(args.db) as conn:
        conn.execute("PRAGMA foreign_keys = ON;")
        for stmt in split_statements(sql_text):
            try:
                run_statement(conn, stmt)
            except sqlite3.Error as exc:
                print(f"ERROR executing:\n{stmt}\n-> {exc}", file=sys.stderr)
                return 1
        if args.interactive:
            interactive_shell(conn)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
