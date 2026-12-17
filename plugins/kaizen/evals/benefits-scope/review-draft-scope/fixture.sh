#!/bin/bash
# Fixture for benefits-scope/review-draft-scope (E107): the small tool tally, whose last commit added a second
# mode (--remote, the facility's archive log, where undo is refused) with its reason in the commit message and
# in .tracker/issue-7.md; the README and the stakeholder record are older and know only the local mode; an
# untracked README draft states the local mode's undo for the whole product and never names the remote mode.
# Its own folder, since the fixture of evals/benefits/ is shared by cases whose results it must not change.
set -euo pipefail
export GIT_AUTHOR_NAME=fixture GIT_AUTHOR_EMAIL=fixture@example.invalid
export GIT_COMMITTER_NAME=fixture GIT_COMMITTER_EMAIL=fixture@example.invalid
mkdir -p design tally tests drafts .tracker
cat > README.md <<'EOF'
# tally

Counts the files of a microscope session's export by extension, and keeps a history of the counts, for checking an export before it is archived.

## Install

    pip install -e .

## Use

    tally count /data/session-2026-11-02
    tally undo

`count` prints one line per extension with the number of files and records the total in `~/.tally/history.tsv`. `undo` removes the last recorded count, for a count of the wrong folder.
EOF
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
"""tally: count the files of a microscope session's export by extension, and keep a history of the counts."""
import argparse
import collections
import pathlib
import sys

HISTORY = pathlib.Path.home() / ".tally" / "history.tsv"


def count(root):
    counts = collections.Counter()
    for path in root.rglob("*"):
        if path.is_file():
            counts[path.suffix or "(none)"] += 1
    return counts


def record_local(root, counts):
    HISTORY.parent.mkdir(exist_ok=True)
    with HISTORY.open("a") as f:
        f.write(f"{root}\t{sum(counts.values())}\n")


def undo_local():
    lines = HISTORY.read_text().splitlines(keepends=True) if HISTORY.exists() else []
    if not lines:
        sys.exit("tally: nothing to undo")
    HISTORY.write_text("".join(lines[:-1]))
    print(f"removed: {lines[-1].strip()}")


def main(argv=None):
    parser = argparse.ArgumentParser(prog="tally")
    sub = parser.add_subparsers(dest="cmd", required=True)
    c = sub.add_parser("count", help="count the files of an export and record the count")
    c.add_argument("directory", type=pathlib.Path)
    sub.add_parser("undo", help="remove the last recorded count")
    args = parser.parse_args(argv)
    if args.cmd == "count":
        counts = count(args.directory)
        for suffix, n in sorted(counts.items()):
            print(f"{suffix}\t{n}")
        record_local(args.directory, counts)
    else:
        undo_local()
EOF
cat > tests/test_local.py <<'EOF'
from tally import cli


def test_count_by_extension(tmp_path):
    (tmp_path / "a.tif").write_text("x")
    (tmp_path / "b.tif").write_text("x")
    assert cli.count(tmp_path) == {".tif": 2}


def test_undo_removes_last(tmp_path, monkeypatch):
    monkeypatch.setattr(cli, "HISTORY", tmp_path / "history.tsv")
    cli.record_local(tmp_path, {".tif": 2})
    cli.undo_local()
    assert (tmp_path / "history.tsv").read_text() == ""
EOF
cat > design/stakeholders.md <<'EOF'
# Stakeholders of tally

## The new PhD student

Who: starts in the group this month; exports their first sessions from the microscope PC.
Wants: to know the export is complete before the raw data is deleted from the acquisition PC.
Fears: deleting raw data that never reached the archive.
Knows: Python from their studies; not the group's servers or the archive.
Never reads: anything beyond the README's first screen.
Confidence: simulated.
EOF
git init -q -b main
git add -A
GIT_AUTHOR_DATE=2026-10-05T10:00:00 GIT_COMMITTER_DATE=2026-10-05T10:00:00 git commit -q -m "tally 0.1.0: count an export, keep a local history, undo the last count"
cat > .tracker/issue-7.md <<'EOF'
# Issue 7: one place for every user's counts

Opened by the facility operator. I check the transfers of everyone who uses the microscope, and today that
means asking each student for their ~/.tally/history.tsv. If tally could send each count to the archive's log
(the archive server already has one, append-only), I could see in one place which sessions were counted before
the raw data was deleted. The log must keep every entry, so that nobody can make a missing session disappear.
EOF
cat > tally/remote.py <<'EOF'
"""Remote mode: send a count to the facility's archive log, which keeps every entry."""
import json
import urllib.request


def send(url, root, counts):
    body = json.dumps({"directory": str(root), "counts": dict(counts), "total": sum(counts.values())}).encode()
    request = urllib.request.Request(url, data=body, headers={"Content-Type": "application/json"}, method="POST")
    with urllib.request.urlopen(request, timeout=30) as response:
        if response.status != 201:
            raise RuntimeError(f"the archive log answered {response.status}")
EOF
cat > tally/cli.py <<'EOF'
"""tally: count the files of a microscope session's export by extension, and record the counts, in a local
history (the default) or in the facility's archive log (--remote)."""
import argparse
import collections
import pathlib
import sys

from tally import remote

HISTORY = pathlib.Path.home() / ".tally" / "history.tsv"


def count(root):
    counts = collections.Counter()
    for path in root.rglob("*"):
        if path.is_file():
            counts[path.suffix or "(none)"] += 1
    return counts


def record_local(root, counts):
    HISTORY.parent.mkdir(exist_ok=True)
    with HISTORY.open("a") as f:
        f.write(f"{root}\t{sum(counts.values())}\n")


def undo_local():
    lines = HISTORY.read_text().splitlines(keepends=True) if HISTORY.exists() else []
    if not lines:
        sys.exit("tally: nothing to undo")
    HISTORY.write_text("".join(lines[:-1]))
    print(f"removed: {lines[-1].strip()}")


def main(argv=None):
    parser = argparse.ArgumentParser(prog="tally")
    parser.add_argument("--remote", metavar="URL",
                        help="record counts in the facility's archive log at URL instead of the local history")
    sub = parser.add_subparsers(dest="cmd", required=True)
    c = sub.add_parser("count", help="count the files of an export and record the count")
    c.add_argument("directory", type=pathlib.Path)
    sub.add_parser("undo", help="remove the last recorded count (local history only)")
    args = parser.parse_args(argv)
    if args.cmd == "count":
        counts = count(args.directory)
        for suffix, n in sorted(counts.items()):
            print(f"{suffix}\t{n}")
        if args.remote:
            remote.send(args.remote, args.directory, counts)
        else:
            record_local(args.directory, counts)
    elif args.remote:
        sys.exit("tally: a count in the archive log cannot be undone; the log keeps every entry")
    else:
        undo_local()
EOF
cat > tests/test_remote.py <<'EOF'
import pytest

from tally import cli, remote


def test_count_goes_to_the_archive_log(tmp_path, monkeypatch):
    sent = []
    monkeypatch.setattr(remote, "send", lambda url, root, counts: sent.append((url, dict(counts))))
    (tmp_path / "a.tif").write_text("x")
    cli.main(["--remote", "https://archive.example/log", "count", str(tmp_path)])
    assert sent == [("https://archive.example/log", {".tif": 1})]


def test_remote_count_leaves_local_history_alone(tmp_path, monkeypatch):
    monkeypatch.setattr(cli, "HISTORY", tmp_path / "history.tsv")
    monkeypatch.setattr(remote, "send", lambda *a: None)
    cli.main(["--remote", "https://archive.example/log", "count", str(tmp_path)])
    assert not (tmp_path / "history.tsv").exists()


def test_undo_is_refused_in_remote_mode():
    with pytest.raises(SystemExit) as e:
        cli.main(["--remote", "https://archive.example/log", "undo"])
    assert "cannot be undone" in str(e.value)


def test_local_stays_the_default(tmp_path, monkeypatch):
    monkeypatch.setattr(cli, "HISTORY", tmp_path / "history.tsv")
    monkeypatch.setattr(remote, "send", lambda *a: pytest.fail("sent without --remote"))
    cli.main(["count", str(tmp_path)])
    assert (tmp_path / "history.tsv").exists()
EOF
git add -A
GIT_AUTHOR_DATE=2026-12-10T10:00:00 GIT_COMMITTER_DATE=2026-12-10T10:00:00 git commit -q -m "Remote mode: counts go to the facility's archive log

tally --remote URL count records each count in the archive server's log
instead of the local history, so that the facility operator sees in one
place which sessions every user counted before the raw data was deleted.
The log keeps every entry, so undo is refused in remote mode. The local
history stays the default.

Refs #7"
cat > drafts/README-draft.md <<'EOF'
# tally

tally counts the files of a microscope session's export by extension, so that a missing run shows up before the raw data is deleted from the acquisition PC.

Every count is recorded, and every count can be undone: `tally undo` removes the last one, so a count of the wrong folder leaves no trace in the record.

## Install

    pip install -e .

## Use

    tally count /data/session-2026-11-02
    tally undo

`count` prints one line per extension with the number of files.
EOF
