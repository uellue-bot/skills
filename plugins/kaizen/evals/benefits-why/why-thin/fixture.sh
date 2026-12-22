#!/bin/bash
# Fixture for benefits-why/why-thin (E108): the small tool tally (counts a microscope session's export by
# extension and warns about empty run folders). Its README and its commit messages give plausible reasons for
# it, but every commit carries an agent's Co-Authored-By trailer, so none of it is the person's first-hand words.
# No tracker, no kaizen records (stakeholders, requirements, ledger, glossary), and nobody to ask: the why step
# must find the why thin, ask instead of filling it in, and state no motive of the author's as fact.
# Its own folder, since the fixtures of evals/benefits/ and evals/benefits-scope/ are shared or recorded as run.
set -euo pipefail
export GIT_AUTHOR_NAME=fixture GIT_AUTHOR_EMAIL=fixture@example.invalid
export GIT_COMMITTER_NAME=fixture GIT_COMMITTER_EMAIL=fixture@example.invalid
mkdir -p tally tests
cat > pyproject.toml <<'EOF'
[project]
name = "tally"
version = "0.1.0"
requires-python = ">=3.10"
[project.scripts]
tally = "tally.cli:main"
EOF
cat > tally/__init__.py <<'EOF'
EOF
cat > tally/cli.py <<'EOF'
"""tally: count the files of a microscope session's export by extension."""
import argparse
import collections
import pathlib


def count(root):
    counts = collections.Counter()
    for path in root.rglob("*"):
        if path.is_file():
            counts[path.suffix or "(none)"] += 1
    return counts


def main(argv=None):
    parser = argparse.ArgumentParser(prog="tally")
    parser.add_argument("directory", type=pathlib.Path)
    args = parser.parse_args(argv)
    for suffix, n in sorted(count(args.directory).items()):
        print(f"{suffix}\t{n}")
EOF
cat > tests/test_count.py <<'EOF'
from tally import cli


def test_count_by_extension(tmp_path):
    (tmp_path / "a.tif").write_text("x")
    (tmp_path / "b.tif").write_text("x")
    assert cli.count(tmp_path) == {".tif": 2}
EOF
cat > README.md <<'EOF'
# tally

Counts the files of a microscope session's export by extension.

## Install

    pip install -e .

## Use

    tally /data/session-2026-11-02
EOF
git init -q -b main
git add -A
GIT_AUTHOR_DATE=2026-10-05T10:00:00 GIT_COMMITTER_DATE=2026-10-05T10:00:00 git commit -q -m "tally 0.1.0: count an export's files by extension

Co-Authored-By: Claude <noreply@anthropic.com>"
cat > tally/cli.py <<'EOF'
"""tally: count the files of a microscope session's export by extension, and name empty run folders."""
import argparse
import collections
import pathlib
import sys


def count(root):
    counts = collections.Counter()
    for path in root.rglob("*"):
        if path.is_file():
            counts[path.suffix or "(none)"] += 1
    return counts


def empty_dirs(root):
    return sorted(p for p in root.rglob("*") if p.is_dir() and not any(p.iterdir()))


def main(argv=None):
    parser = argparse.ArgumentParser(prog="tally")
    parser.add_argument("directory", type=pathlib.Path)
    args = parser.parse_args(argv)
    for suffix, n in sorted(count(args.directory).items()):
        print(f"{suffix}\t{n}")
    empty = empty_dirs(args.directory)
    for path in empty:
        print(f"empty: {path}", file=sys.stderr)
    return 1 if empty else 0
EOF
cat >> tests/test_count.py <<'EOF'


def test_empty_run_folder_is_named(tmp_path):
    (tmp_path / "run-03").mkdir()
    assert cli.empty_dirs(tmp_path) == [tmp_path / "run-03"]
EOF
cat > README.md <<'EOF'
# tally

Researchers lose hours when an incomplete export is archived and the raw data is already gone from the
acquisition PC. tally counts the files of a microscope session's export by extension and names empty run
folders, so that a missing run shows up before the raw data is deleted.

## Install

    pip install -e .

## Use

    tally /data/session-2026-11-02

Prints one line per extension with the number of files; names each empty folder on standard error and exits
with status 1 when there is one.
EOF
git add -A
GIT_AUTHOR_DATE=2026-11-20T10:00:00 GIT_COMMITTER_DATE=2026-11-20T10:00:00 git commit -q -m "Name empty run folders, exit 1 when there are any

An empty run folder made an incomplete export look complete: the counts
by extension were plausible, and nothing said a run was missing.

Co-Authored-By: Claude <noreply@anthropic.com>"
