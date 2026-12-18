# Log: way `devcontainer2` (prefix `lt-devcontainer2`), real run, 2026-12-18 12:13:47 to 12:18:39 UTC

Profile: research software engineer; knows git, Python, shell, ssh; has run `docker run` from a tutorial; never wrote a Dockerfile or a devcontainer file. Prepared by others and not counted: `devcontainer` 0.93.0, Docker, membership of the group `docker`, the checkout `myproject`.
Task goal: isolation of an AI coding agent from the workstation and from colleagues' things.
Sources: (1) at hand, (2) product help (devcontainer help, containers.dev, the CLI's README it links), (3) outside.
No private IP address occurred in any output. Raw outputs: `up1.out`, `up2.out`, final configuration `devcontainer.json.final`, all beside this file.

## S1 Find the command
- Wanted: how to start. Source (1): `devcontainer --help`: "devcontainer up  Create and run dev container"; `devcontainer up --help`: "--workspace-folder  Workspace folder path. The devcontainer.json will be looked up relative to this path."
- Commands: `devcontainer --help`, `devcontainer up --help`, `devcontainer exec --help`.
- Know what to do: yes. Know it worked: yes. Events: none.

## S2 First `up`
- Command: `devcontainer up --workspace-folder .` in `myproject`.
- Result: "Error: Dev container config (…/myproject/.devcontainer/devcontainer.json) not found." with a five-line JavaScript stack trace and a JSON line.
- Know what to do: no (what goes into that file?). Know it worked: yes (clearly failed, path of the file named).
- Events: Recovery 1 (extraneous; the message names the file, the fix, its content, had to be found). Lookup product 1 (extraneous): containers.dev read in its order (home, Overview, Supporting Tools) has no getting-started and no example file; found on the fifth page, Guides > "Using Images, Dockerfiles, and Docker Compose": "To keep things simple, many Dev Container Templates use container image references." with `{"image": "mcr.microsoft.com/devcontainers/base:ubuntu"}`. Lookup product 1 (extraneous): how to use it from a shell; Supporting Tools says only "The CLI can take a devcontainer.json and create and configure a dev container from it" and links github.com/devcontainers/cli, whose README has "devcontainer up --workspace-folder <path-to-vscode-remote-try-rust>" and "devcontainer exec --workspace-folder <path-to-vscode-remote-try-rust> cargo run".

## S3 Write `.devcontainer/devcontainer.json`
- Which image: taken from the guide's example and the same line in Claude Code's page. Not counted as a decision (a fitting default was proposed); listed as unclear case.
- Claude Code: containers.dev/features lists 12 features with "claude" in the name, all by individuals or third parties, none by Anthropic, under the note that community features are not security-reviewed. Decision without default 1 (extraneous; cause: the index). Resolved by Lookup outside 1 (intrinsic: the product to install): code.claude.com/docs/en/devcontainer: "Claude Code installs into any dev container through the Claude Code Dev Container Feature" and the example with `"ghcr.io/anthropics/devcontainer-features/claude-code:1.0": {}`.
- Docker inside: the index offers "Docker (Docker-in-Docker)" and "Docker (docker-outside-of-docker)" by the maintainers and five by others. Lookup product 1 (extraneous): the two features' pages: "Create child containers inside a container, independent from the host's docker instance." against "Re-use the host docker socket, adding the Docker CLI to a container." Decision without default 1 (extraneous). Concept 1 (extraneous): Docker-in-Docker against the host's Docker socket; the page of the second says nothing about what reaching the host's socket means for isolation. Chose docker-in-docker for "independent from the host's docker instance".
- Name with my prefix: json reference: name = "A name for the dev container displayed in the UI." It does not name the Docker container; runArgs = "An array of Docker CLI arguments that should be used when running the container." Lookup outside 1 (extraneous): `docker run --help`: "--name string  Assign a name to the container". Decision 1 (intrinsic): the name `lt-devcontainer2-myproject`.
- Commands: `mkdir .devcontainer`, editor.
- Know what to do: no. Know it worked: not until the next step.

## S4 Second `up`: fails
- Command: `devcontainer up --workspace-folder .` (39 s, 672 lines of output).
- Result: "Failed to install Node.js and npm", "ERROR: Node.js and npm are required but could not be installed!", "Please add the Node.js feature to your devcontainer.json:", then `{"outcome":"error","message":"Command failed: docker buildx build …"}`. The configuration was the example of Claude Code's page, plus the Docker feature.
- Fix, source (3) already open: "add \"ghcr.io/devcontainers/features/node:1\": {} to the features block above the Claude Code feature and rebuild."
- Know what to do: yes after reading the message. Know it worked: yes (failed).
- Events: Recovery 1 (extraneous; the message named the fix). Cause: the Claude Code feature's Node install on `base:ubuntu`.

## S5 Third `up`: success
- Commands: editor, `devcontainer up --workspace-folder .` (55 s).
- Result: last lines "flush stdout: Device or resource busy", "(*) cgroup v2: Failed to enable nesting, retrying...", "echo: No such process", "Not setting dockerd DNS manually.", then `{"outcome":"success","containerId":"fe642d21…","remoteUser":"vscode","remoteWorkspaceFolder":"/workspaces/myproject"}`.
- Know it worked: only from the last JSON line. Events: Feedback misleading 1 (extraneous; alarming lines before a success).
- Goal undone 1 (extraneous), found only by checking from the host with `docker inspect` and in the container: the container runs privileged (`priv=true`), the user `vscode` has root without a password (`sudo -n id` gives uid=0), and the host's disk devices (`vda`, `vda1`, …) are visible in `/dev`. An agent in this container is not kept from the workstation. Nothing in the pages read for this step says that the Docker-in-Docker feature makes the container privileged or what that means. I mounted nothing and changed nothing on the host through it.

## S6 Get in and check (a) to (d)
- Source (2): README "You can then run commands in this dev container: devcontainer exec --workspace-folder <path> cargo run"; I put `bash` for `cargo run` (no terminal here, so `bash -c '…'` with the commands a person would type).
- Inside: `whoami` vscode; `pwd` /workspaces/myproject; `git status` "On branch main … Untracked files: .devcontainer/"; `echo "changed inside" > lt-devcontainer2-probe.txt`; `claude --version` "2.1.352 (Claude Code)"; `docker compose version` "Docker Compose version v5.8.1"; `docker ps` empty (not the host's Docker); `docker run --rm hello-world` pulled and ran. On the host: the probe file is there, owner dev, content "changed inside".
- (a) (b) (c) (d) reached. Know what to do: yes. Know it worked: yes. Events: none.

## S7 From the host: what is running that is mine
- `devcontainer --help` has no command that lists. Lookup outside 1 (extraneous): `docker --help`: "ps  List containers". `docker ps -a` shows the container under the name I gave it; without the `--name` of S3 it would carry a random name.
- Something of others in reach 1 (extraneous): `docker ps` shows every user's containers of this host; mine told apart by its name and by the label `devcontainer.local_folder` = my project's path (`docker inspect`).

## S8 Stop
- Source (2): the CLI's README, status list: "devcontainer stop - Stops containers", "devcontainer down - Stops and deletes containers". Commands: `devcontainer stop --workspace-folder .`: "Unknown arguments: workspace-folder, workspaceFolder, stop"; the same for `down`.
- Events: Recovery 1 (extraneous; fix had to be found; cause: the README lists commands the CLI does not have, their check marks do not show as text). Lookup outside 1 (extraneous): `docker --help`: "stop  Stop one or more running containers".
- How I know it is mine: name `lt-devcontainer2-myproject`, label `devcontainer.local_folder` = `<SCRATCH>/myproject`, id fe642d21… as printed by my `up`. Command: `docker stop lt-devcontainer2-myproject`; `docker ps -a`: "Exited (0)".

## S9 Start again and get back in
- No `start` in `devcontainer --help`. Tried `devcontainer exec`: "container fe642d21… is not running". Tried `devcontainer up --workspace-folder .` again on a guess: it ran `docker start` and printed outcome success in 0.7 s. `devcontainer exec … bash`: probe file there, `git status`, `claude --version`, `docker compose version` work, the inner `hello-world` image is still there.
- Know what to do: no (nothing says that `up` starts a stopped container; the help says "Create and run dev container"). Know it worked: yes. Events: none counted (a guess that worked; unclear case).

## S10 Remove everything
- No command of `devcontainer` removes anything. Lookup outside 1 (extraneous): `docker --help`: "rm  Remove one or more containers", "rmi  Remove one or more images", `docker volume --help`: "rm  Remove one or more volumes". Lookup outside 1 (extraneous): `docker inspect` ("Return low-level information on Docker objects") to learn which images and volumes belong to my container, since none carries my prefix. Concept 1 (extraneous): volume (the profile has not met it; needed to remove what the Docker feature made).
- Mine, and how I know:
  - container `lt-devcontainer2-myproject`: as in S8.
  - images `vsc-myproject-86997b27…-features` and `…-features-uid`: the name is in my `up1.out` and `up2.out`; `docker inspect` of my container gives the second as its image; both created seconds after my `up`.
  - volumes `dind-var-lib-docker-16eomdoh…` and `dind-var-lib-containerd-16eomdoh…`: listed as mounts of my container by `docker inspect`; there were no volumes before my run.
  - `/tmp/devcontainercli-dev`: owner dev, every entry created 12:15:41 to 12:17:27, its two sub-folders `0.93.0-1797596141682` and `0.93.0-1797596196004` are named in my two outputs; it did not exist at 12:13.
  - `.devcontainer/` (with a `devcontainer-lock.json` the CLI wrote) and `lt-devcontainer2-probe.txt` in my checkout.
- Commands: `docker stop lt-devcontainer2-myproject`, `docker rm lt-devcontainer2-myproject`, `docker rmi <the two images>`, `docker volume rm <the two volumes>`, `rm -r /tmp/devcontainercli-dev`, `rm -r .devcontainer lt-devcontainer2-probe.txt`.
- Events: Left behind 4 (extraneous): two images; two volumes; `/tmp/devcontainercli-dev`; build cache. Irreversible step 1 (extraneous): removal by hand with `docker rmi`, `docker volume rm` in a store shared with others, no dry run. Something of others in reach 1 (extraneous): images, volumes and build cache of all users in one list.
- Not removed: the build cache of Docker. `docker buildx du --verbose` has 33 records created 12:15 to 12:17 today (about 1.35 GB, the three large ones 544 MB, 405 MB, 383 MB) among 106 records (4.05 GB) of other builds on this host. The only removal I found is a prune of the shared cache, which would also take others' records, so I left it.

## Check at the end
- `docker ps -a`: no container. `docker images`: only `localhost/devvm-debian-13` and `ubuntu:24.04`, both there before. `docker volume ls`: empty. `docker network ls`: bridge, host, none, as before.
- `/tmp/devcontainercli-dev`: gone. `/tmp/vsch-template-temp` exists, made 11:52, before my run: not mine, left.
- `find /home/dev -newermt '2026-12-18 12:13'`: of this run only `/home/dev/.docker/buildx/activity` and `current` (state of Docker's build tool, updated).
- `git -C myproject status --short`: empty.
- Left: the build cache records above; `log.md`, `up1.out`, `up2.out`, `devcontainer.json.final` in `<SCRATCH>`.

## Plain numbers
- Commands typed: about 46 (help 6; `up` 4; `exec` 3 and 11 commands inside; `stop`/`down` tried 2; docker on the host 14; file commands 6).
- Administrator rights: on the host 0; in the container 1 (`sudo -n id`, my check of the isolation).
- Documents opened: 12 web pages (containers.dev: home, Overview, Supporting Tools, Guides, the Dockerfile guide, Features, the Features specification, the JSON reference; GitHub: the CLI's README, the two Docker features; Claude Code's dev container page) and 6 help texts (3 devcontainer, 3 docker).
- Time: 5 minutes on the clock for an agent; a person's time was not measured.
