# Log: way `podman2` (a container made with Podman as my own user), prefix `lt-podman2`

Real run, 2026-12-18, 12:13:47 to 12:17:01 UTC (the agent's clock; a person's time is not measured by it).
Profile: research software engineer; knows git, Python, shell, ssh; has run `docker run` a few times from a tutorial; never wrote a Dockerfile, never set up a VM; libvirt, cloud-init, virtiofs, bridge, subuid, user namespace unknown.
Goal behind the task: an AI coding agent somewhere it cannot harm my workstation or my colleagues' things.
Prepared by others, not counted: Podman 5.4.2 installed and working without root for my account; 21 images of other work already in my account's image store (among them `docker.io/library/debian:13`); network access.
Deviation of the harness: no terminal, so `-i` with the commands on standard input stood in for `-it` and typing. One consequence is marked at S12.
Sources: (1) at hand, (2) product help, (3) outside. Q1 = will they know what to do, Q2 = will they know it worked. E = extraneous, I = intrinsic.

## S1 Where to begin
- Source: (1) colleague's sentence; `podman --help`; docs.podman.io "Introduction" (first page, read in order).
- Command: `podman --help`. About 60 subcommands, no first step. Introduction: "To run the busybox container image, it's just a single command: `podman run -it docker.io/library/busybox`" and "start from a Linux distribution base image with the podman run command".
- Q1 yes after the Introduction. Q2 yes.
- Events: none.

## S2 What is there already
- Source: (1) `podman --help`: "images  List images in local storage", "ps  List containers".
- Commands: `podman images`, `podman ps -a` (`-a` taken at S10 from the help; here it was run for the safety of others' things, a person might not).
- Result: no containers; 21 images that are not mine.
- Events: none here (see S13).

## S3 Which image
- Source: (1) Introduction: busybox "provides limited value"; "start from a Linux distribution base image". No distribution is named; `podman run --help` uses `fedora` in an example made for something else.
- Decision: `docker.io/library/debian:13` (the workstation is Debian, I know apt; the name's form from the Introduction, the tag from the `podman images` list).
- Q1 no (decision). Q2 n/a.
- Events: decision without a default 1 (E, cause: no image proposed for "a place to work in").

## S4 How to get my checkout in, and a name
- Source: (2) `podman run --help`, example line: "podman run --volume /var/hostdir:/var/ctrdir -i -t fedora /bin/bash"; option lines "--name string  Assign a name to the container", "-v, --volume stringArray  Bind mount a volume into the container". `man podman-run`: "If -v /HOST-DIR:/CONTAINER-DIR is specified, Podman bind mounts /HOST-DIR from the host into /CONTAINER-DIR in the Podman container."
- Q1 no (lookup; where to mount it inside). Q2 n/a.
- Events: lookup 1 (E, product help); decision without a default 1 (E, the directory inside: `/work`; `/var/ctrdir` is an example value); decision without a default 1 (I, the name).

## S5 Run it, check (a) and (b)
- Command: `podman run -i --name lt-podman2 --volume <SCRATCH>/myproject:/work docker.io/library/debian:13 /bin/bash`
- Inside: `whoami` → root; `ls -ld /work` → owned by root; `echo ... > /work/lt-podman2-probe.txt`; `git status` → "git: command not found"; `claude --version` and `docker compose version` → not found; `exit`.
- Host: the probe file is in `<SCRATCH>/myproject`, owned by `dev`. (a) reached.
- Q1 yes. Q2 partly: I am root inside although I was told no root is needed, and my files show as root's; nothing at hand says what that means for the host.
- Events: feedback misleading 1 (E, cause: the mapping of my user to root is not explained at hand); recovery 1 (E, git missing in the image; the fix is known to the profile, the message did not name it).

## S6 Getting back in
- After `exit`, `podman ps -a` shows "Exited (127)". Nothing said that leaving the shell stops the container.
- Source: (2) `podman start --help`, example: "podman start --interactive --attach imageID".
- Command: `podman start --interactive --attach lt-podman2`.
- Q1 no (lookup). Q2 yes.
- Events: feedback missing 1 (E, the container ends with its shell, unsaid); lookup 1 (E, product help).

## S7 git inside, (b)
- Commands inside: `sudo apt update` → "sudo: command not found"; `apt update`; `apt install -y git ca-certificates curl`; `cd /work`; `git status` → "On branch main ... Untracked files: lt-podman2-probe.txt". (b) reached.
- Events: recovery 1 (E, sudo absent in the image; fix known to the profile: I am root).
- Not observed: `curl` is absent too; I installed it here because Docker's page (S9) was already open. A person installing Claude Code first meets "curl: command not found" (on paper: recovery +1).

## S8 Claude Code, (c)
- Source: (3) code.claude.com/docs/en/setup: "Native Install (Recommended) ... `curl -fsSL https://claude.ai/install.sh | bash`".
- Inside: the installer ends "Native installation exists but ~/.local/bin is not in your PATH. Run: echo 'export PATH="$HOME/.local/bin:$PATH"' >> your shell config file && source your shell config file"; `claude --version` → not found; after the line with `~/.bashrc`: "2.1.352 (Claude Code)". (c) reached.
- Q1 yes with the page. Q2 yes.
- Events: lookup 1 (I, outside: the product to install); recovery 1 (I, the message named the fix, "your shell config file" left to me).

## S9 Docker Compose inside, (d)
- Source: (3) docs.docker.com/engine/install/debian, "Install using the apt repository": the key and `docker.sources` lines, "sudo apt install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin", "sudo systemctl status docker", "sudo docker run hello-world".
- Inside (without sudo): the repository lines, the install; `docker compose version` → "Docker Compose version v5.8.1". (d) reached in name.
- `systemctl status docker` → "System has not been booted with systemd as init system (PID 1). Can't operate." `docker run hello-world` → "failed to connect to the docker API at unix:///var/run/docker.sock".
- Source: (3) docs.docker.com/engine/daemon/start: "you can manually run it using the `dockerd` command". `dockerd` → "failed to start daemon: ... iptables v1.8.11 (nf_tables): Could not fetch rule set generation id: Permission denied (you must be root)". I am root.
- Source: (2) `man podman-run`, `--privileged`: "A privileged container turns off the security features that isolate the container from the host. ... the privileged field should almost never be set as containers can easily break out of confinement. Containers running in a user namespace (e.g., rootless containers) cannot have more privileges than the user that launched them."
- The option belongs to `podman run`: an existing container does not get it, so everything installed so far would be made again.
- Trial, a second container of mine: `podman run -i --privileged --name lt-podman2-priv docker.io/library/debian:13 /bin/bash`, Docker installed again, `dockerd &`: "API listen on /var/run/docker.sock", `docker compose version` prints, `docker run --rm hello-world` pulls the image and fails: "failed to mount ... fstype: overlay ... err: invalid argument". No source at hand or in the product help for it; stopped here.
- Q1 no. Q2 no (a version printed by a tool that cannot run a container).
- Events: lookup 1 (I, outside: Docker's install page); recovery 1 (E, no init system; fix had to be found) with lookup 1 (E, outside: Docker's daemon page); feedback misleading 1 (E, "you must be root" said to root); recovery 1 (E, fix had to be found) with lookup 1 (E, product help: `--privileged`); concept the step needs 1 (E, why root in the container is not root: capabilities, user namespace); hidden dependency 1 (E, Docker inside works only with an option given when the container was made); decision without a default 1 (E, privileged against the manual's warning, or no Docker); recovery 1 (E, overlay mount in the privileged trial; fix not found).
- Result: (d) reached in name only. Established: Podman's help and manual offer no Docker inside a container made this way; a privileged container starts the daemon and still runs nothing. On paper, the real thing takes at least: one more lookup outside (storage for `/var/lib/docker`), one more concept (overlay on overlay), making the container again, and accepting `--privileged`.

## S10 From the host: what is running that is mine
- Source: (1) `podman --help`: "ps  List containers". `podman ps` → header only. (2) `podman ps --help`: "-a, --all  Show all the containers, default is only running containers". `podman ps --all` → `lt-podman2`, "Exited (0)".
- Q1 yes. Q2 no at first: an empty list although my container exists.
- Events: feedback misleading 1 (E, same cause as S6: the container is not running once I left); lookup 1 (E, product help).

## S11 Stop
- How I know it is mine: name `lt-podman2`, id 83b1267c2842, both printed by my own `podman run` and by `podman ps --all`; no other container exists.
- Commands: `podman start lt-podman2` (it must run to be stopped), `podman stop lt-podman2` → 10 s, then "level=warning msg=\"StopSignal SIGTERM failed to stop container lt-podman2 in 10 seconds, resorting to SIGKILL\"", status "Exited (137)".
- Q1 yes. Q2 doubtful.
- Events: feedback misleading 1 (E, a warning that alarms and means nothing here).

## S12 Start again, get back in
- Source: (1) `podman --help`: "exec  Run a process in a running container"; (2) `podman exec --help`, example: "podman exec -it ctrID ls".
- Commands: `podman start lt-podman2`; `podman exec -i lt-podman2 /bin/bash`; inside `cd /work`, `git status --short`, `claude --version`, `docker compose version`: all three work.
- Harness artefact, not counted: without a terminal the shell did not read `~/.bashrc` and `claude` was not found; with `bash -i` it was.
- Q1 no (lookup). Q2 yes.
- Events: lookup 1 (E, product help); value to carry 1 (E, `/work`: nothing shows the mount again when I come back).

## S13 Remove everything of mine
- How I know what is mine: containers `lt-podman2` (id 83b1267c2842) and `lt-podman2-priv` (id a8b171a8f93d), both made by my `podman run` with my prefix; the file `myproject/lt-podman2-probe.txt`, written by me at S5; the folder `<SCRATCH>/lt-podman2-docs` with the pages I downloaded. Not mine: all 21 images (there before S1, I pulled none) and the network `podman`.
- Source: (1) `podman --help`: "rm  Remove one or more containers"; `podman rm --help`: "Command does not remove images. Running or unusable containers will not be removed without the -f option." Its examples include "podman rm --force --all".
- Commands: `podman rm lt-podman2-priv`; `podman stop lt-podman2`; `podman rm lt-podman2`; `rm <SCRATCH>/myproject/lt-podman2-probe.txt`; `rm -r <SCRATCH>/lt-podman2-docs`.
- Q1 yes for the containers; for the images no: nothing shows which images a container of mine caused to be fetched. Q2 yes.
- Events: something of others in reach 1 (E, `podman rm --all`, as the help's example has it, removes every container of the account); something of others in reach 1 (E, images: the store is the account's, `podman rmi` takes what other work needs); value to carry 1 (E, the image list from before S1, the only way to know I fetched none); irreversible step 1 (I, `podman rm` discards all that was installed in the container, without asking).

## Check at the end
- `podman ps --all`: empty. `podman volume ls`: empty. `podman network ls`: only `podman` (the default, not mine). `podman pod ls`: empty. `podman images`: 21 images as before, none dangling. `git status --short` in `<SCRATCH>/myproject`: clean. `<SCRATCH>` holds `myproject` and this log. `~/.local/bin/claude` on the host: the link of 14 December, unchanged. No `lt-podman2*` in `/tmp` or `/var/tmp`. `sudo` on the host: never used. Packages on the host: none installed.
