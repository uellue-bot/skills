# Load test, real run: a devcontainer from the shell

Tester: Opus, 2026-12-18, brief `brief-tester.md`. The tester's final report, word for word; not reviewed by a person.

I finished the devcontainer run (prefix lt-devcontainer, counted from a real run). All four goals were reached, stop, start and re-entry worked, and nothing of mine is left. Level: **heavy**.

**report.md was not written.** The harness blocks subagents from writing report files. The full report is below. The step log was written: /tmp/claude-20335/-opt-werkstatt-claude-home/eda6c222-d877-4050-b81e-884a4e04d069/scratchpad/load/devcontainer/log.md

## Indicator table (extraneous in brackets)
Steps: S1 help, S2 find docs, S3 template, S4 features, S5 first `up` (fails), S6 `up`, S7 shell and checks, S8 find mine, S9 stop, S10 start and re-enter, S11 remove, S12 final check.

| Indicator | Count | Events |
|---|---|---|
| Decision without default | 4 (3) | S3: which base of about 250 templates (intrinsic). S4: which Claude Code feature (12 community ones, none by Anthropic or the spec maintainers). S4: docker-in-docker or docker-outside-of-docker. S4: Claude feature tag `:1` (README) or `:2` (table). |
| Concept to know | 5 (5) | S3: template reference "in a supported OCI registry". S4: in-docker vs outside-of-docker (outside hands the container the host's Docker). S4: docker-in-docker makes the container `--privileged`; the feature README does not say so, only the `docker run` line in the `up` log shows it. S8: labels and filters to find one's container. S11: named volumes and build cache made on the user's behalf. |
| Lookup | 7 (7): 3 product docs, 4 outside | S2: CLI README on GitHub. S3: templates list. S4: features list and feature READMEs. S8: `docker ps` and label filter (outside). S9: `docker stop` (outside; README: "[ ] `devcontainer stop`"). S11: `docker rm`/`rmi`/`volume rm` (outside; "[ ] `devcontainer down`"). S11: `docker buildx du`/`prune --filter id` (outside). |
| Value to carry | 3 (3) | S8: container id. S11: image names. S11: volume names (shown only in the long `up` log or by `docker inspect`). |
| Hidden dependency | 1 (1) | S5: the template's Debian trixie image vs docker-in-docker's default `moby: true`. |
| Step without feedback | 0 | |
| Recovery | 2 (2) | S5: build failed; the error named the fix `"moby": false`. S11: the first prune round left 16 build-cache entries (parents cannot go before children), so it had to be repeated. |
| Irreversible | 2 (1) | S11: rm/rmi/volume rm (intrinsic). S11: prune on the shared build cache, where a wrong filter removes others' entries. |
| Others in reach | 3 (3) | S8: `docker ps` lists every container on the shared daemon. S9: `docker stop` works on any of them. S11: the build cache and `/tmp/devcontainercli-dev` are shared and have no owner mark. |

**Why heavy, by the soft scale's rule:** it needs lookups outside the product's help and docs (S8, S9, S11), concepts nothing at hand explains, and recoveries. The rule is the plugin's own and rests on little; no person gave a rating.

## Five most costly events
- **1** S8, S9, S11: the CLI ends at `up`/`exec`. Listing, stopping and removing are plain Docker, taken from outside the product docs, with no list of what `up` created: 2 images of 2.0 and 2.3 GB, 2 `dind-*` volumes, build cache, `/tmp/devcontainercli-dev`, and 2 files in the checkout.
- **2** S4: docker-in-docker silently makes the container `--privileged`. That weakens the isolation the profile came for, and nothing at hand says so. The alternative, docker-outside-of-docker, would hand over the host's Docker.
- **3** S4: the Claude Code feature must be picked from 12 community features by unknown maintainers, none official, with a `:1`/`:2` mismatch between README and table.
- **4** S8, S9, S11: everything runs on the host's shared Docker daemon. Containers get random names (`unruffled_almeida`) and images are named `vsc-myproject-<hash>` without my prefix. Mine could be told apart only by the label `devcontainer.local_folder` and by creation times; anyone's containers can be stopped or removed.
- **5** S5: the official Debian template plus the official docker-in-docker feature fail to build together until `"moby": false` is set.

## Questions this way made me answer that I had not expected
- Which template? Debian.
- Which Claude feature? devcontainers-extra, `:2`.
- Docker in-docker or outside? In-docker.
- `moby`? false, as the error said.
- Which user inside? `vscode`, from the `up` JSON.
- How to get a shell? `devcontainer exec --workspace-folder . bash`, inferred from "Execute a command".
- What is my container called? A random name; found by label.
- How to stop it? `docker stop`.
- Does `up` restart the stopped container or make a new one? It restarts it (`docker start` in the log).
- What did `up` create, and how is it removed? Found from the log and `docker inspect`, removed by hand.
- Is this isolated? It runs privileged.

## Minutes and commands
- About 15 minutes of work; commands ran from 11:50:48 to 11:54:39 UTC, and the two builds took 26 s and 21 s.
- About 20 distinct host commands. The build-cache prune was one command per entry, 28 entries, repeated in rounds.
- 2 file edits and 9 commands inside the container.
- No `sudo`, no package installs.

## Where the counting rules were unclear
- `devcontainer templates apply` wrote `.github/dependabot.yml` into the checkout unasked. Its output listed the file, so I did not count it as a step without feedback; no indicator covers an unrequested change to the user's files.
- Is choosing a base system intrinsic or extraneous? I counted it intrinsic.
- I counted `--privileged` as a concept. It could also be a hidden dependency, or a new kind of event: "weakens the goal silently".
- Removal is what the task asks, but on a shared daemon it reaches others' things. I split it: removing named things intrinsic, prune by filter extraneous.
- Things made on the user's behalf outside the work folder (`/tmp/devcontainercli-dev`, the build cache) I counted under "others in reach". They may need an indicator of their own.
- I counted 28 identical prune calls as one lookup and one recovery.
- An error that names its own fix (S5) still counts as a full recovery; the rules have no lighter grade.
- Values that `docker images` shows again I still counted as values to carry, because nothing links them to the project.

## Left behind
Nothing:
- `docker ps -a`, `docker images -a`, `docker volume ls` and `docker network ls` match the baseline.
- `docker buildx du --verbose` has no entry from today.
- `git status` in the checkout is clean at 6ece2a1.
- No `/tmp/devcontainer*`, `~/.devcontainer*` or `~/.cache/devcontainer*`.

Before each removal I recorded in the log how I knew the item was mine: the container label with my path, the images and volumes tied to my container and absent from the baseline, build-cache entries timed to my builds, and the `/tmp` folder created at my first CLI call.
