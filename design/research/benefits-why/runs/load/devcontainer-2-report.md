# Load test, real run, second tester: a devcontainer from the shell

Tester: Fable, 2026-12-18, brief `brief-tester.md`, the changed counting rules (69e82be). The tester's final report, word for word; not reviewed by a person.

# Report: way `devcontainer2` (prefix `lt-devcontainer2`), real run, 2026-12-18

**For people.** The end was reached in all four points (a) to (d), and stop, start and removal worked, but only with Docker's own commands for everything after the first shell. Level by the soft scale's rule: **heavy**. One finding stops short of the goal: the container that offers `docker compose` runs privileged, with root without a password and the host's disk devices visible, and nothing in the pages read says so. One thing is left behind: about 1.35 GB of Docker build cache that I could not remove without touching others' records.

No `report.md` was written, as instructed. The log is at `/tmp/claude-20335/-opt-werkstatt-claude-home/eda6c222-d877-4050-b81e-884a4e04d069/scratchpad/load2/devcontainer/log.md`; beside it `up1.out`, `up2.out` (raw output of the two builds) and `devcontainer.json.final`. No private IP address occurred in any output. Not reviewed by a person.

## Profile
Research software engineer; knows git, Python, shell, ssh as a user; has run `docker run` from a tutorial; never wrote a Dockerfile or a devcontainer file; wants an AI coding agent where it cannot harm the workstation or colleagues' things. Prepared by others and not counted: `devcontainer` 0.93.0, Docker, the group `docker`, the checkout.

## Steps
| Step | What | Reached |
|---|---|---|
| S1 | `devcontainer --help`, `up --help`, `exec --help` | yes |
| S2 | `devcontainer up --workspace-folder .`: "Dev container config (…/.devcontainer/devcontainer.json) not found." | failed, as a first user would meet it |
| S3 | write `.devcontainer/devcontainer.json` (image, Claude Code feature, Docker-in-Docker feature, `runArgs --name`) | yes |
| S4 | `up`: build fails, "Failed to install Node.js and npm" | failed; fix named |
| S5 | add the node feature, `up`: success after 55 s | yes |
| S6 | `devcontainer exec --workspace-folder . bash`; (a) file changed inside shows on the host, (b) `git status` works, (c) `claude --version` "2.1.352 (Claude Code)", (d) `docker compose version` "v5.8.1", inner `docker run hello-world` works | yes, all four |
| S7 | from the host, what is mine: `docker ps -a` (no devcontainer command lists) | yes, outside the way |
| S8 | stop: `devcontainer stop` and `down` from the README do not exist; `docker stop` | yes, outside the way |
| S9 | start again: `devcontainer up` once more (a guess; it ran `docker start`), `exec` again | yes |
| S10 | remove: `docker rm`, `docker rmi` (2 images), `docker volume rm` (2 volumes), `rm -r /tmp/devcontainercli-dev`, my files in the checkout | yes, except the build cache |

Not reached: nothing of the task; the build cache was not removed.

## Indicator table (real run; extraneous in brackets)
| Indicator | Count | Events |
|---|---|---|
| Decision without a default | 3 [2] | S3 which of 12 community "claude" features, none official in the index [ext]; S3 Docker-in-Docker or docker-outside-of-docker [ext]; S3 the container's name (intrinsic) |
| Concept the step needs | 2 [2] | S3 Docker-in-Docker against the host's Docker socket; S10 volume (to remove what the Docker feature made) |
| Lookup | 9 [8]: product 3 [3], outside 6 [5] | product: S2 a starting `devcontainer.json` (fifth page of containers.dev, a guide of 2022); S2 how to use it from a shell (the CLI's README on GitHub); S3 the two Docker features' pages. Outside: S3 Claude Code's own page for the feature (intrinsic); S3 `docker run --help` for `--name`; S7 `docker ps`; S8 `docker stop`; S10 `docker rm`/`rmi`/`volume rm`; S10 `docker inspect` to learn which images and volumes are mine |
| Value to carry | 0 | the folder is the key for `up` and `exec`; names are shown again by Docker |
| Hidden dependency | 0 | node feature before the Claude feature: named by the message |
| Feedback missing or misleading | 1 [1] | S5 "cgroup v2: Failed to enable nesting, retrying...", "echo: No such process", "flush stdout: Device or resource busy" directly before `"outcome":"success"` |
| Recovery | 3 [3]: fix found 2, fix named 1 | S2 no config file (file named, content had to be found); S4 Node.js install fails with the example of Claude Code's page (fix named); S8 `devcontainer stop`/`down`: "Unknown arguments" (fix found outside) |
| Irreversible step | 1 [1] | S10 removal by hand of images and volumes in a store shared with others, no dry run |
| Something of others in reach | 2 [2] | S7/S8 `docker ps`/`docker stop` on all users' containers; S10 all users' images, volumes and build cache |
| Goal undone | 1 [1] | S5 the container is privileged (`docker inspect`: Privileged=true), `sudo -n id` gives root, `/dev/vda*` of the host is visible; nothing at hand says so |
| Left behind | 4 [4] | two images `vsc-myproject-<hash>-features[-uid]`; two volumes `dind-var-lib-*`; `/tmp/devcontainercli-dev`; build cache |

Causes behind the extraneous events: about seven (no getting-started for the shell on containers.dev; the feature index without an official Claude Code feature; the Claude feature's Node install; the Docker-in-Docker feature: privileged, volumes, alarming lines; the CLI has no list, stop, start or remove; the README names `stop`/`down`; the shared Docker daemon).

Plain numbers: about 46 commands typed; administrator rights 0 on the host, 1 in the container (my check of the isolation); 12 web pages and 6 help texts opened; the first usable example is on the fifth page of containers.dev. Terms in the text the profile does not know and no step needed: OCI, lifecycle scripts, `remoteUser`/`containerUser`, BuildKit, cgroup, Moby, lockfile.

## Level
**Heavy** by the rule: five extraneous lookups outside the product's help, two concepts, two recoveries whose fix had to be found, one goal undone. The rule is the plugin's own and rests on little (one person's remark and four counted runs); the counts are a lower bound, since I know the field.

## The five most costly events
- **1** Goal undone (S5): Docker-in-Docker makes the container privileged with root without a password; the isolation the task is for is not there, and the person would not find out.
- **2** No way out in the product (S7, S8, S10): list, stop and remove need four outside lookups in Docker's help, and the README names `devcontainer stop` and `down`, which answer "Unknown arguments".
- **3** Left behind (S10): images and volumes with hash names without my prefix, a folder in `/tmp`, and build cache; finding them took `docker inspect`, and they sit among other users' things.
- **4** No starting point for the shell (S2): containers.dev has no getting-started; the first example file is in a guide, the commands in a README on GitHub.
- **5** Which Claude Code feature (S3) and then its failure (S4): 12 unofficial features in the index; the official one is found only in Claude Code's documentation, and its own example fails to build until the node feature is added.

## Questions I had not expected
- **1** What goes into `devcontainer.json`? The guide's `{"image": …}` example.
- **2** Which image? `mcr.microsoft.com/devcontainers/base:ubuntu`, from both examples.
- **3** Which of 12 Claude Code features? The one Claude Code's page names, `ghcr.io/anthropics/devcontainer-features/claude-code:1.0`.
- **4** Docker inside or the host's Docker? Docker-in-Docker, for "independent from the host's docker instance".
- **5** How does the container get my name? `runArgs: ["--name", …]`, from `docker run --help`; `name` is only a display name.
- **6** How to get a shell? `devcontainer exec --workspace-folder . bash`, by analogy to the README's `cargo run`.
- **7** Which user am I inside? `vscode`, from the `up` output; that it has root came from trying.
- **8** How to see, stop and start it? `docker ps`, `docker stop`; `devcontainer up` again starts it (a guess).
- **9** What else did it make? Found by `docker images`, `docker volume ls`, `docker inspect`, `ls /tmp`, `docker buildx du`.
- **10** Is it isolated at all? No answer in the pages read; `docker inspect` says privileged.

## Unclear counting cases
- **1** A guess that works (S9, `up` to restart): the first question is a no, but no indicator fits; counted 0.
- **2** A default from another product's documentation (the image line in Claude Code's page): counted as a default, so no decision.
- **3** One document answering several questions (`docker --help` for list, stop, remove): counted one lookup per question, not per document.
- **4** A requirement of the brief (the prefix) causing a lookup (`--name`): counted extraneous, since on a shared host the person needs it too.
- **5** The first error (no config file): recovery, concept or only a lookup? Counted recovery plus two lookups, no concept.
- **6** `devcontainer-lock.json` written into the checkout unasked: not counted as left behind, since `git status` shows it and the README mentions it.
- **7** Goal undone found only by a check outside the profile's reach (`docker inspect`, `sudo`): counted, at the step that caused it.
- **8** Left behind that cannot be removed safely (build cache): counted once; the rule has no place for "could not remove without touching others".
- **9** Irreversible step at a removal the task asks for: counted, because the damage would fall on others' things in the shared store.
- **10** The choice not taken (docker-outside-of-docker would also undo the goal, unsaid): on paper only, not counted.

## Time and what is left
- About 5 minutes on the clock (12:13:47 to 12:18:39 UTC) as an agent; a person's time was not measured. Two builds took 39 s and 55 s.
- Checked at the end: `docker ps -a` empty; `docker images` only the two that were there before; `docker volume ls` empty; networks unchanged; `/tmp/devcontainercli-dev` gone; `git status` of the checkout clean; nothing new under `/home/dev` except Docker's build tool state files.
- Left behind: 33 build cache records of my two builds (about 1.35 GB of 4.05 GB), because the only removal I found prunes the shared cache. `/tmp/vsch-template-temp` dates from 11:52, before my run, and was left as not mine.
