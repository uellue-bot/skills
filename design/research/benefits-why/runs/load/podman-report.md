# Load test, real run: bare Podman (rootless)

Tester: Opus, 2026-12-18, brief `brief-tester.md`. The tester's final report, word for word; not reviewed by a person.

I ran the whole Podman way (rootless, `lt-podman`), and all task ends (a) to (d) were reached. The level is **heavy**. One problem with the deliverables: the log was written, but the harness refused to let me create `report.md` ("Subagents should return findings as text"). I did not get around that another way, so the full report is below. If you want it on disk, save this text as /tmp/claude-20335/-opt-werkstatt-claude-home/eda6c222-d877-4050-b81e-884a4e04d069/scratchpad/load/podman/report.md.

Log: /tmp/claude-20335/-opt-werkstatt-claude-home/eda6c222-d877-4050-b81e-884a4e04d069/scratchpad/load/podman/log.md
Baseline lists from before the run: /tmp/claude-20335/-opt-werkstatt-claude-home/eda6c222-d877-4050-b81e-884a4e04d069/scratchpad/load/podman/raw/

## Indicator table (counted from a real run; extraneous in brackets)

| Indicator | Count | Events (step) |
|---|---|---|
| Decision without a default | 4 [3] | D1 (x) whether `podman machine` is needed first (1); D2 (i) container name (2); D3 (x) `--rm` or keep the container (2); D4 (x) `start -ai`, `attach` or `exec -it` to get back in (9) |
| Concept to know beforehand | 2 [2] | C1 (x) compose needs an engine API socket (7); C2 (x) the container stops when its shell exits (8) |
| Lookup | 6 [5] | L1 (i) outside: Claude Code's install docs (6); L2 (x) product help, `podman compose --help` (7); L3 (x) outside: package name `docker-compose` guessed (7); L4 (x) product help, `man podman-system-service` (7); L5 (x) product help, `podman ps --help` for `-a` (8); L6 (x) product help, `podman start --help` (9) |
| Value to carry | 1 [1] | V1 (x) which images I pulled, so I can remove them later (10) |
| Hidden dependency | 1 [1] | H1 (x) everything installed inside lives only in this container and is lost with `--rm` or `podman rm`; nothing connects the option to that (2) |
| Step without feedback | 0 [0] | none |
| Recovery | 3 [3] | R1 (x) `git: command not found` (5); R2 (x) `claude: command not found`, because ~/.local/bin is not on PATH (6); R3 (x) `docker: command not found` (7) |
| Irreversible step | 1 [0] | I1 (i) `podman rm` deletes the container with all installs, with no dry run (10) |
| Something of others in reach | 1 [1] | O1 (x) everything run as this user shares one image store: `podman images` showed 21 images of others, and `rmi`, `image prune` or `system prune` reach them (10) |

## Level

**Heavy**, by the soft scale's rule. It has a lookup outside the product's help (L3), concepts nothing at hand explains (C1, C2), and three recoveries. Even without (d) it would still be heavy (R1, R2, C2). The rule is the plugin's own and rests on little; a person's own rating replaces it. The counts are a lower bound, because I know Podman and took the short path.

## Five most costly events

- **1** C2 + L5 (step 8): after `exit`, `podman ps` is empty. The container stopped with its shell, nothing says so, and `-a` is only found in `podman ps --help`.
- **2** R3 + L3 + C1 (step 7): there is no docker inside, and the package name is a guess. Once it is installed, `docker compose version` prints 5.8.1, but `docker compose ls` fails with "failed to connect to the docker API at unix:///var/run/docker.sock". The documented fix is to mount the host's Podman socket (`man podman-system-service`: "compatibility layer offering support for the Docker v1.40 API"). That gives the container control of every container and image of the host account, so the isolation is gone. Podman nested inside a container is not in the docs.podman.io tutorials. I did not try either.
- **3** O1 + V1 (step 10): rootless Podman puts everything one user makes into one store, mixed with others' images. Telling mine apart needed a baseline that the person would not have taken.
- **4** R1 (step 5): the Fedora image has no git. The fix comes only from an unrelated example in `podman run --help` ("dnf -y install java").
- **5** D3 + H1 (step 2): `--rm` or keep. With `--rm`, the whole setup (git, Claude Code, compose) is lost at the first `exit`, and nothing at hand says so.

## Run facts

- **What was run:** `podman run --name lt-podman --volume <SCRATCH>/myproject:/myproject -i -t fedora /bin/bash`, the form of the example in `podman run --help`. I cannot type into a terminal, so I piped the commands without `-t`.
- **Inside:**
  - `dnf -y install git`
  - `curl -fsSL https://claude.ai/install.sh | bash` gave 2.1.352, after adding `export PATH="$HOME/.local/bin:$PATH"` to ~/.bashrc
  - `dnf -y install docker-compose` gave Compose 5.8.1
- **Host:** no sudo used, nothing installed on it.
- **Stop/start:** `podman stop` printed "StopSignal SIGTERM failed ... resorting to SIGKILL" and Exited (137). That looks alarming but is harmless; I did not count it. After `podman start -ai lt-podman`, all installs were still there.
- **Time:** 11:50 to 11:54 UTC wall clock, plus about 10 minutes for docs and writing. The person would type about 33 commands and open 2 documentation pages and 1 man page.

## Unexpected questions (one line each)

- **Do I need `podman machine` first?** No, I went on the colleague's word; nothing on screen says it is for macOS/Windows only.
- **Which image?** `fedora`, from the help example. It is not on Claude Code's list of supported systems, but it worked.
- **Where should the checkout go inside?** /myproject.
- **Keep the container or use `--rm`?** Keep it, because the task restarts it.
- **Why am I `uid=0(root)` when "no root" was promised?** I left this unanswered; files on the host came out owned by me.
- **dnf or apt?** dnf, from the help example.
- **Why is nothing running?** It stopped with the shell; `podman ps -a` showed it.
- **How do I get back in?** `start -ai`, from `podman start --help`.
- **Is the SIGKILL warning an error?** No, I ignored it.
- **Which images are mine?** I compared with the baseline.

## Where the counting rules were unclear

- **A default from an example that does not fit the task:** `fedora` and `/var/ctrdir` were proposed by the help example. I counted no decision.
- **The scale and intrinsic lookups:** the soft scale does not say whether an intrinsic outside lookup (L1, Claude Code's docs) makes a task heavy. I did not rely on L1 for the level.
- **No grading of recoveries:** R2 had its fix printed on the spot and cost far less than R3, but both count the same.
- **Alarming feedback that is not an error:** the SIGKILL warning and exit 137 are neither a recovery nor missing feedback. Perhaps they need their own category, "misleading feedback".
- **A concept the step does not need:** root inside a "rootless" container was not counted, only listed as a question.
- **An end reached only literally:** (d) prints a version but compose cannot run. I counted the events on the way to "what it would take", not the cost of doing it.
- **One fact under two indicators:** D3 and H1 are the same fact, and I counted both.
- **Others' things under the same Unix user:** I marked O1 extraneous. A host with one person per account would not show it.
- **"Stop it" when nothing runs:** leaving the shell had already stopped the container. I started it detached so there was something to stop; the rules do not say how to count a step the way makes moot.

## What was left behind

Nothing that I found. I removed the container `lt-podman`, the image registry.fedoraproject.org/fedora:latest and the test file `lt-podman-test.txt`. Before each removal I checked that it was mine:
- the container by its name and creation time;
- the image by its absence from the baseline, and `--filter ancestor` showed only `lt-podman` using it;
- the test file because I created it in step 4.

Checks afterwards:
- `podman ps -a` is empty.
- Images, volumes and networks match the baseline (diff empty; the 21 images that were there before are untouched).
- `podman machine list` was empty and was not used.
- `git status` in the checkout is clean.
- Nothing was written outside <SCRATCH>: dnf caches and the Claude Code install were inside the removed container.
