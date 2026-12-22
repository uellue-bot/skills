Rework a README into a variant with another order. Do not run `werkstatt-upgrade`. Do not push. Do not read GitHub issues or pull requests. Do not use `--no-verify`. Edit with the Edit tool only, never with replacement scripts. Do not create or start machines or containers; reading `./devvm --help` and the code is allowed.

The worktree: /home/dev/devvm/.worktrees/why-f (branch `why-f`), a copy of a README draft for devvm (a command-line tool that gives each git checkout its own virtual machine or container, to work in and to run coding agents in). Work only there; read no other worktree.

The reader: someone who uses Claude Code every day on a Linux workstation, knows a shell, sudo and git as a user, and knows ssh keys, Docker, containers and virtual machines only as words. They became uneasy about what the agent can reach in their account. A colleague sent them the link.

A tester with that profile followed the current text on a real machine and reached every goal. What it could not follow, by line of the current `README.md`:
- sentences: l.22-25 (SSH agent forwarding); l.43, l.44, l.46, l.48, l.57-63, l.66-67 (all in the comparison section "What it settles"); l.147-152 (agent machines, and why Enter means yes); l.186-189 (the Ubuntu 24.04 snapshot case); l.257-261; l.305-310; l.314-319.
- terms without explanation before or in the first steps: SSH agent (l.24), snapshot (l.49, explained only by use at l.170), KVM (l.93), libvirt (l.107), virtiofsd (l.108), rootless (l.114), public key (l.146).
- commands without what they do for the reader: l.92 `ssh-keygen -t ed25519` (nothing on how to tell whether a key exists, or what happens if one does); l.189 `devvm stop`, `devvm snapshot clean`, `devvm start`.
- the section the reader needs ("A first machine") starts at l.88 of 420, after a dense comparison table.

What to do:
1. Order: after the opening (the text before the first `## ` heading), "A first machine" comes first, then "Everyday commands", then "Which machine when", then the comparison ("What it settles"), then "What it does not protect" and the rest. Fix every reference that the move breaks ("above", "below", anchors, the opening's pointers).
2. From the opening to the end of "A first machine", the reader above must be able to follow every sentence: explain a term in a few words where it first appears, or move the sentence to a later section and leave a pointer. Say how to tell whether an ssh key exists (`ls ~/.ssh/*.pub`) and that `ssh-keygen` asks before replacing one; check such statements against the code or the tool's manual page, and state nothing you did not check.
3. The comparison and the limits may keep terms this reader does not know, but each section says in its first sentence whom it is for and that the first steps do not need it.
4. Keep every fact and every limit; change no claim's scope; add no claim. The opening stays within about 300 words; the whole text no longer than it is now plus about 3 %.

Then run `tests/run.sh unit` (and `tests/run.sh private lint` if it exists as a target), and commit once, message "README: the first steps directly after the opening, the comparison after them", ending with:

Refs uellue-bot/skills#52

Co-Authored-By: Claude Fable 5.2 <noreply@anthropic.com>

Check `git log --oneline -1` afterwards (a hook can refuse a commit silently).

Final message, at most 200 words: the commit's short id; the new order of headings; the word counts (opening, whole, before and after); each of the tester's points as fixed, moved or left with the reason; what you checked against the code; the tests' last lines.
