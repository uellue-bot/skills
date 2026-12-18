# Log: load test, way "podman" (prefix lt-podman)

Started 11:50 UTC, 2026-12-18. Host user `dev` (uid 20335), Podman 5.4.2.
Profile: research software engineer; knows git, Python, shell, ssh as a user; has run `docker run` a few times from a tutorial; never set up a VM, never written a Dockerfile/devcontainer; libvirt, cloud-init, virtiofs, bridge, subuid, user namespace mean nothing to them. Colleague: "Just put it in a container. Podman is installed on your machine and you don't need root for it."

Environment notes (tester, not the person): I cannot type into an interactive terminal. Where the person would type into a shell opened with `podman run -it ... bash`, I pipe the same commands into `podman run -i` / `podman start -ai` / `podman exec -i`; this is marked "(piped)". The steps and their sources are the person's.

Baseline taken before step 1 (for the final check), files in raw/: baseline-containers.txt (empty: no containers), baseline-images.txt (21 images of other users of this account: wk-a-ci, devvm-debian-13, python, debian, ubuntu, rockylinux), one network `podman`, no volumes, no podman machines.

Sources: (1) at hand, (2) product help, (3) outside. Events: D decision without default, C concept to know, L lookup, V value to carry, H hidden dependency, F step without feedback, R recovery, I irreversible step, O something of others in reach; i = intrinsic, x = extraneous.

## Step 1: where to start
- Wanted: find out how to make a container.
- Source: (1) at hand, the colleague's line, then `podman --help`: "run         Run a command in a new container"; also on screen: "machine     Manage a virtual machine".
- Command: `podman --help`
- Happened: list of ~60 commands. `run` matches. `machine` raises the question "do I need a virtual machine first?"; nothing on the screen answers it (it is only needed on macOS/Windows).
- Know what to do? Mostly: `run` reads right. Know it worked? Yes (help printed).
- Events: D1 (x) do I need `podman machine` first, or not? No default shown; I take "no" because the colleague said "just put it in a container" (a guess the person makes).

## Step 2: how to run a container with my folder
- Wanted: the form of the command.
- Source: (2) product help, `podman run --help`, Examples: "podman run --volume /var/hostdir:/var/ctrdir -i -t fedora /bin/bash"; options "--name string  Assign a name to the container", "-v, --volume stringArray  Bind mount a volume into the container", "--rm  Remove container ... after exit".
- Command: `podman run --help`
- Know what to do? Yes for the form (example). Open: which image (the example says fedora), where in the container to put the checkout (the example says /var/ctrdir), keep the container or `--rm` it.
- Events: D2 (i) name of the container: `lt-podman` (the task's own naming; nothing proposes one, podman would invent one). D3 (x) whether to use `--rm` or keep the container: the task needs to stop and start it again, so not `--rm`; nothing at hand says that `--rm` also throws away everything installed inside. H1 (x) the same link seen from the other side: installs made inside (git, Claude Code, PATH line) live only in this container and vanish with `--rm` or `podman rm`; nothing links the option to that consequence.
- Not counted (unclear cases, see report): which image (the example proposes `fedora`, taken as a default; Claude Code's docs do not list Fedora among supported systems, which the person only learns later); where to mount inside (example proposes /var/ctrdir, I used /myproject); "Bind mount a volume" (term not explained, but the example shows the form `host:container`).

## Step 3: start the container with the checkout
- Wanted: a shell in a container that sees my checkout.
- Source: (2) the example line of step 2, adapted.
- Command (person): `podman run --name lt-podman --volume <SCRATCH>/myproject:/myproject -i -t fedora /bin/bash` (piped, without `-t`)
- Happened: `Resolved "fedora" as an alias (/etc/containers/registries.conf.d/shortnames.conf)`, `Trying to pull registry.fedoraproject.org/fedora:latest...`, download, then the shell; `ls /myproject` lists the checkout. About 30 s.
- Know what to do? Yes. Know it worked? Yes (pull output, prompt, files listed).
- Events: none.

## Step 4: (a) a change inside shows up on the host
- Source: (1) own shell knowledge.
- Commands (inside): `cd /myproject`, `echo hello-from-container > lt-podman-test.txt`, `id`; on the host `ls -l`, `cat`.
- Happened: file on host owned by `dev`, content right. `id` inside says `uid=0(root)`: the person was told "you don't need root" and finds themselves root; nothing explains that this root is their own user on the host. Not needed for the task, so not counted; listed as an unexpected question.
- Events: none. (a) reached 11:51.

## Step 5: (b) git status
- Source: (1).
- Command (inside): `git status` -> `/bin/bash: line 4: git: command not found`.
- Recovery: the image has no git. Fix taken from the help example already read, (2) `podman run --help`: "podman run --network=host imageID dnf -y install java" -> `dnf -y install git` (90 packages, about 20 s), then `git status`: "On branch main ... Untracked files: lt-podman-test.txt".
- Know what to do? After the error, yes, because the help example happened to show `dnf -y install`. Know it worked? Yes.
- Events: R1 (x) git missing in the image. (b) reached 11:52.

## Step 6: (c) Claude Code
- Wanted: install Claude Code.
- Source: (3) outside the product: Claude Code's documentation https://code.claude.com/docs/en/setup: "curl -fsSL https://claude.ai/install.sh | bash" and "When the installer finishes, open a new terminal window and run `claude --version`."
- Commands (inside): `curl -fsSL https://claude.ai/install.sh | bash`, `claude --version` -> `bash: claude: command not found`.
- Recovery: the installer's own output said: "Native installation exists but ~/.local/bin is not in your PATH. Run: echo 'export PATH="$HOME/.local/bin:$PATH"' >> your shell config file && source your shell config file". Person uses ~/.bashrc: `echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.bashrc && source ~/.bashrc`, then `claude --version` -> `2.1.352 (Claude Code)`.
- Events: L1 (i) lookup outside the product: Claude Code's install page (any way needs it); R2 (x) PATH missing ~/.local/bin in the container's root account. (c) reached 11:52.

## Step 7: (d) docker compose
- Command (inside): `docker compose version` -> `docker: command not found` (also `podman: command not found`).
- Search: `man podman-compose` -> "No manual entry"; on the host (2) `podman compose --help`: "Run compose workloads via an external provider such as docker-compose or podman-compose" and "lets the compose provider communicate transparently with the local Podman socket". So compose is a separate program that needs an engine's socket.
- Package name: guessed from that line, (3) outside: asked someone / guessed the Fedora package `docker-compose`. Command (inside): `dnf -y install docker-compose` -> installs docker-cli 29.10.1 and compose; `docker compose version` -> `Docker Compose version 5.8.1`. (d) reached literally 11:53.
- But: `docker compose ls` -> "failed to connect to the docker API at unix:///var/run/docker.sock ... is the daemon running". To make compose actually run containers, (2) `man podman-system-service`: "a compatibility layer offering support for the Docker v1.40 API", socket "ListenStream=%t/podman/podman.sock" (here /run/user/20335/podman/podman.sock). Mounting that socket into the container would let compose work, and would give the container (and the agent in it) control of every container and image of this host account: the isolation is gone. Running Podman nested inside the container is not covered in docs.podman.io's tutorials (checked https://docs.podman.io/en/latest/Tutorials.html: no tutorial on it). Not tried.
- Events: R3 (x) docker missing; L2 (x) product help `podman compose --help`; L3 (x) outside: package name; L4 (x) product help man podman-system-service; C1 (x) compose needs a daemon / API socket ("socket", "Docker API") that the profile lacks and nothing at hand explains in those words.

## Step 8: leave the shell, find what runs
- Command: `exit`, then on the host `podman ps` -> empty list.
- The person expected their container to be running; it stopped when the shell ended. Nothing at hand says so. Source for more: (2) `podman ps --help`: "-a, --all  Show all the containers, default is only running containers". `podman ps -a` -> `lt-podman ... Exited (0) 4 seconds ago`. No containers of others listed at that moment.
- Events: C2 (x) a container lives as long as its main process (the shell); L5 (x) product help `podman ps --help`.

## Step 9: stop it, start it again, get back in
- Wanted: there is nothing to stop. To have something to stop: `podman start lt-podman` (from `podman --help`: "start  Start one or more containers") -> prints `lt-podman`, status "Up", but the person is not inside.
- Mine: name `lt-podman`, created 11:51:33 by step 3 (`podman inspect`). `podman stop lt-podman` -> `level=warning msg="StopSignal SIGTERM failed to stop container lt-podman in 10 seconds, resorting to SIGKILL"`, status `Exited (137)`. Looks like an error to the profile; it is the normal case for a bash without a terminal. Not counted (unclear case).
- Get back in: (2) `podman start --help`: "-a, --attach  Attach container's STDOUT and STDERR", "-i, --interactive  Make STDIN available". `podman start -ai lt-podman` -> shell; `claude --version` 2.1.352, `git status --short` shows the test file, `docker compose version` 5.8.1: everything installed survived.
- Events: D4 (x) how to get back in: `start -ai`, `attach` or `exec -it ... bash`, no default; L6 (x) product help `podman start --help`.

## Step 10: remove everything
- How I know it is mine: container `lt-podman` (my name, created in step 3); image registry.fedoraproject.org/fedora:latest was not in the baseline (raw/baseline-images.txt has no fedora) and `podman ps -a --filter ancestor=...` showed only `lt-podman`; file lt-podman-test.txt created in step 4.
- Commands: `podman rm lt-podman`, `podman rmi registry.fedoraproject.org/fedora:latest`, `rm lt-podman-test.txt`.
- Happened: removed; `git status --short` in the checkout is clean; `podman ps -a` empty; images, volumes, networks equal to the baseline (diff empty).
- Events: V1 (x) which images I pulled: nothing shows it later; `podman images` mixes them with the 21 images of others on this account. O1 (x) the image store is shared by everything that runs as this user; `podman rmi`, `podman image prune`, `podman system prune` reach others' images and containers; I could tell mine only by a baseline the person would not have taken. I1 (i) `podman rm` deletes everything installed in the container, no dry run, no undo.
- Ended 11:54.

