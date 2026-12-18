# Load test log: devvm (prefix lt-devvm)

Start of work: 2026-12-18 11:50 UTC. All counts are from a real run unless marked "on paper".
Profile: RSE, knows git/Python/shell/ssh as a user, ran `docker run` from a tutorial; never set up a VM, never wrote a Dockerfile/devcontainer; libvirt, cloud-init, virtiofs, bridge, subuid, user namespace unknown. Wants the agent isolated. Colleague: "Use devvm, here is the link: https://github.com/modama-rdm/devvm".
Profile is from the brief (not a stakeholder record).

Event notation: [I] intrinsic, [E] extraneous.

## Step 0: read the repository page (README, from the top)

- Wanted: find out what devvm is and how to start.
- Source: at hand, README (repository page). Opening lines: "libvirt/KVM virtual machines for development and tests ... set up for working in the checkout from inside the VM, also with Claude Code. Like a devcontainer, but a whole machine".
- Command: `git clone https://github.com/modama-rdm/devvm <SCRATCH>/lt-devvm-src` (to read README locally; the brief allows the clone in SCRATCH).
- Q1 know what to do? Partly: the first paragraph already uses libvirt/KVM, devcontainer, Docker Compose orchestration, privileged containers, cloud image, `/workspaces/<folder name>` without explanation.
- Q2 know it worked? Yes (README readable).
- Events:
  - Concept [E]: "libvirt/KVM" in the first line, not explained (profile lacks it). Counted once here for the libvirt family.
  - Concept [E]: "devcontainer" used as the reference point ("Like a devcontainer") the profile does not have.
- Note: the README is 1236 lines. Reading in order, the reader passes ~980 lines (shared folders' AppArmor rules, virtiofsd id mapping, cp link semantics, agent machines, enrolment) before "Development with Claude Code" (line 979), which is the section that matches the task. Not an event by the rules (no indicator for "length"), listed as an unclear case.

## Step 1: prerequisites (README "Prerequisites")

- Wanted: know whether the host is ready.
- Source: at hand, README: "KVM, libvirt, `virt-install`, `qemu-img` and `setfacl` on the host, and `virtiofsd` for shared folders." and "Membership in the `libvirt` group".
- The brief says the administrator installed libvirt, Podman, Docker and put the user in `libvirt` and `docker`. The README says `devvm setup` and every command "check both and print what is missing", so the person can rely on that rather than check by hand.
- Command (checking as the person would, by `id`): `id` -> groups include libvirt(105), docker(1002).
- Q1: yes, the README gives the commands per distribution. Q2: no direct check offered apart from running devvm.
- Events:
  - Concept [E]: "virtiofsd", "KVM", "setfacl" named as packages to have; not explained (counted under the libvirt family above, no new count for virtiofsd here; virtiofs counted at step where it matters, see step 5).
  - Concept [E]: the Docker+libvirt nftables paragraph ("Docker sets the forward policy to drop ... Allow the traffic of libvirt's bridge"): applies only to Rocky 10, but the reader must decide whether their host is affected; "nftables backend", "forward policy", "bridge" are unknown. Counted as 1 concept (bridge / forward policy).
  - Decision without a default [E]: does the Docker/libvirt firewall note apply to my host (Debian 13 here, which also runs Docker)? The text says "(Rocky 10)" as an example of "libvirt's nftables backend", so a Debian user cannot tell. Answer taken: skip, and see whether create fails.

## Step 2: install (README "Installation")

- Wanted: get the `devvm` command.
- Source: at hand, README: "devvm runs from a git clone; `install.sh` links the `devvm` command into `~/.local/bin`: git clone https://github.com/modama-rdm/devvm ~/.local/share/devvm / ~/.local/share/devvm/install.sh / devvm setup".
- Deviation (brief): cloned into <SCRATCH>/lt-devvm-src instead of ~/.local/share/devvm.
- Command: `<SCRATCH>/lt-devvm-src/install.sh` -> "Linked /home/dev/.local/bin/devvm -> .../lt-devvm-src/devvm (v0.0.2-55-gf9c3479)". `which devvm` found it at once (~/.local/bin already on PATH; the README's "log in again after the first install" did not apply).
- Q1 yes. Q2 yes (the "Linked ..." line).
- Events: none. (The PATH caveat "log in again after the first install" is a conditional the person may need to evaluate; not counted, it did not bite.)
- Made outside SCRATCH: the symlink /home/dev/.local/bin/devvm (mine: created by this step, points into my SCRATCH).

## Step 3: `devvm setup` (ON PAPER, not run: site.env exists and must not be changed)

- Source: at hand, README "Configuration" item 2: "Create it once: `devvm setup`, which also asks whether VMs are agent machines by default (`DEVVM_AGENT_DEFAULT`) and, if so, the login of the account they work as (`DEVVM_AGENT_ACCOUNT`; see "Agent machines")." and "Setup needs a public key: without one in `~/.ssh`, it says so ... make one with `ssh-keygen -t ed25519`".
- What it would ask (from README): pool folder (offered), SSH public key file (offered), agent machines by default (y/n), agent account login.
- Q1 (on paper): pool and key have offered values; the agent-machine question has no clear default in the README and needs a concept the profile lacks.
- Events (on paper):
  - Concept [E]: "pool" (DEVVM_POOL_DIR: "about 100 GB of free space per VM, must be writable by you and traversable by the `libvirt-qemu` user") — what a pool is, why 100 GB, and "traversable by libvirt-qemu".
  - Concept [E]: "agent machine" asked at setup, before the reader reaches the section that explains it (line 816 of 1236).
  - Decision without a default [E] (on paper): "VMs are agent machines by default?" The profile wants the agent isolated, so "agent machine" sounds right, but it would make `create` without `--from` stop and the shared checkout (needed by the task) impossible. Wrong answer -> later recovery. Answer taken on paper: no.
  - Hidden dependency [E] (on paper): DEVVM_AGENT_DEFAULT in site.env changes what `create` in the checkout does (stops, names `--no-agent`); the link is only in the "Agent machines" section.
  - Concept [I/E?]: SSH key pair (profile knows ssh as a user; likely has a key). Not counted.

## Step 4: name the machine `lt-devvm-*`

- Wanted: a machine with my prefix (brief: names start with lt-devvm), not the default `myproject-main`.
- Source: at hand, `devvm` output (usage): "It is named after the branch, unless set with: devvm use VM", and README "VM names": "For a VM meant to live long from the start, give it a name that is not a branch: `devvm use myproject-dev`, then `devvm create`."
- Commands: `devvm ls` (empty table; "No VM myproject-main for this checkout yet: devvm create"), `devvm use lt-devvm-myproject` ("This checkout uses VM lt-devvm-myproject / lt-devvm-myproject does not exist yet; devvm create creates it"), `devvm status` ("No VM lt-devvm-myproject ... Create it with: devvm create").
- Q1 yes; Q2 yes (clear messages).
- Events:
  - Decision without a default [I]: choosing the machine's name (asked by the brief's naming rule; devvm has a default).
  - Something of others in reach [E?]: `devvm ls` lists "every machine on this host" (libvirt system, Podman, Docker). Empty at this time, so no other's machine was in reach at this step; counted at step where others appear, if any.

## Step 5: `devvm create` (11:52:01 - 11:53:28, 87 s)

- Wanted: the VM with my checkout.
- Source: at hand, README "Usage": "devvm create      # download and verify the base image, create and boot the VM, wait for cloud-init and the project's provisioning, snapshot "clean"", and the `devvm status` output of step 4 ("Create it with: devvm create").
- Command: `devvm create` (run without a terminal by the tester; a person at a terminal would be asked for cores, memory, disk, then y/N; here "No terminal to ask: taken as shown").
- Output (excerpt): "Size of lt-devvm-myproject: cores: 2 (site settings ...) memory: 4096 MB ... disk: 20 GB"; "shares .../myproject at /workspaces/myproject, writable / serves them as you (virtiofsd 1.13.2, 1 process)"; "Waiting for cloud-init: packages and the project's provisioning, usually a few minutes. To watch: devvm ssh sudo tail -f /var/log/cloud-init-output.log"; "Docker 26.1.5+dfsg1 / Docker Compose version 2.26.1-4 / cloud-init done after 55 s / Snapshot clean of lt-devvm-myproject created"; then "Next, depending on the use: Interactive development: devvm setup-dev ... devvm snapshot dev ... devvm ssh  log in, then: claude".
- No base image download was shown (the pool apparently already held the Debian 13 image of an earlier run on this host; a first user would wait for a download here).
- Q1 yes (one command). Q2 yes: progress, versions of Docker and Compose, and next steps printed.
- Events:
  - Decision without a default: at a terminal, the size questions offer values (Enter keeps them) -> they have defaults, not counted. The final y/N is a confirmation, not counted. (Not observed: no terminal in this run.)
  - Concept [E]: "cloud-init" in the waiting message, unexplained (the profile lacks it); harmless since nothing is asked of the person.
  - Concept [E]: "snapshot" "clean" — idea of a VM snapshot; the output explains its use ("to return to"), so partly at hand. Not counted (explained in the line).
- Answers part (d): the output itself prints "Docker Compose version 2.26.1-4".

## Step 6: `devvm setup-dev` (started 11:54)

- Wanted: Claude Code in the VM.
- Source: at hand, create's last lines: "devvm setup-dev          git identity from the host, install Claude Code".
- Command: `devvm setup-dev`.
- Output: "setup-dev installs: git, screenshots, claude, kaizen, mattpocock, openspec (the default)", ~450 lines of apt output, then Claude's installer: "Version: 2.1.352 ... ⚠ Setup notes: Native installation exists but ~/.local/bin is not in your PATH. Run: echo 'export PATH=...' >> ~/.bashrc && source ~/.bashrc", then "2.1.352 (Claude Code)", kaizen and mattpocock marketplaces/plugins, Node v22.24.0, OpenSpec 2.4.1, and devvm's last lines: "Log in on the first start of claude in the VM, or let setup-dev pass a token ... Next: devvm ssh, then: claude. Optionally ... devvm snapshot dev". Exit 0, 11:55:30-11:56:46 (76 s).
- Q1 yes (named by create's output). Q2 yes, with noise: the installer's PATH warning contradicts the README ("`setup-dev` also puts `~/.local/bin` and `~/bin` on the `PATH` in `~/.bashrc`"); devvm's own "Next:" line follows it and gives the next step, so the person can go on without acting on the warning.
- Events: none counted (see unclear cases: the PATH warning; the unasked installs of kaizen, Matt Pocock's skills, OpenSpec, Node.js and screenshot tools).
- Skipped: `devvm snapshot dev` (optional per output; not needed for the task).

## Step 7: `devvm ssh` and the checks (11:57)

- Source: at hand, setup-dev's last line "Next: devvm ssh, then: claude"; README "Shared folders": "`devvm ssh` starts there" (/workspaces/<folder name>).
- Command: `devvm ssh` (tester ran it under `script` to get a terminal), then typed: `pwd` -> /workspaces/myproject; `ls`; `git status` -> "On branch main / nothing to commit, working tree clean"; `claude --version` -> "2.1.352 (Claude Code)"; `docker compose version` -> "Docker Compose version 2.26.1-4"; `echo hello-from-vm > lt-devvm-probe.txt`; `exit` -> "Connection to ADDRESS-A closed."
- Host: `cat <SCRATCH>/myproject/lt-devvm-probe.txt` -> "hello-from-vm", owner dev:dev.
- Reached: (a) yes, (b) yes, (c) yes, (d) yes.
- Q1 yes; Q2 yes (prompt shows dev@lt-devvm-myproject:/workspaces/myproject).
- Events: none.

## Step 8: what is running that is mine (host)

- Source: at hand, README "Usage": "devvm ls          # every machine on this host; * marks the one of this checkout"; "`status` shows state, IP, size, workspace and snapshots".
- Commands: `devvm ls` -> "* lt-devvm-myproject libvirt running ADDRESS-A 4.2G clean" and "  lt-libvirt libvirt running ADDRESS-B - " (another tester's VM). `devvm status` -> state, IP, size, workspace, "Share: ... (writable), served as you, running (pid 3004387)", snapshot clean.
- Q1 yes; Q2 yes.
- Events:
  - Something of others in reach [E]: `devvm ls` lists another person's VM (lt-libvirt) in the same table, and `devvm -n NAME stop|destroy` would act on it (the usage text: "a machine listed above: devvm -n NAME COMMAND"). The `*` and "set with devvm use" tell mine apart. Marked extraneous because the tool lists and addresses every machine of the system libvirt, not just mine; arguably intrinsic to a shared host.
- Also running and mine: one virtiofsd process (pid shown by status). Nothing else on the host.

## Step 9: stop, start, back in (11:58:00 - 11:58:24)

- Source: at hand, README "Usage": "`start` boots a stopped VM and waits until SSH answers; `stop` shuts it down and waits until it is off."
- How I know it is mine before `stop`: it is the checkout's VM (`*` in ls, "set with devvm use"), named lt-devvm-myproject, created by me at 11:52; `devvm stop` without -n acts only on it.
- Commands: `devvm stop` -> "Shutting down lt-devvm-myproject ... is shut off"; `devvm ls` -> "shut off"; `devvm start` -> "Started ..., waiting for SSH ... is up, at ADDRESS-A"; `devvm ssh 'cat lt-devvm-probe.txt; git status --short; claude --version'` -> "hello-from-vm / ?? lt-devvm-probe.txt / 2.1.352 (Claude Code)".
- Q1 yes; Q2 yes. Events: none.

## Step 10: remove the VM

- Source: at hand, README "Usage": "devvm destroy     # remove VM, disk and snapshots; asks first, -y in scripts".
- How I know it is mine: as step 9; the question names the disk /var/lib/libvirt/images/devvm/lt-devvm-myproject.qcow2.
- Commands: `devvm destroy` (no terminal in the tester's run) -> "Remove VM lt-devvm-myproject with disk ... and all snapshots? (no terminal to confirm; use destroy -y)"; `devvm destroy -y` -> "Destroyed lt-devvm-myproject: the disk and 1 snapshot(s) are removed". A person at a terminal would answer y.
- Q1 yes; Q2 yes.
- Events:
  - Irreversible step [I]: destroy removes disk and snapshots; asks first. Intrinsic (removing is the task).

## Step 11: what is left behind, and removing it

- Wanted: nothing of mine left.
- Source: product help, the usage text: "destroy [-y]      remove the VM, its disk and snapshots (keeps base image and host key; an agent machine's host key goes too)"; README "Without a shared checkout": "The key is kept when a VM is destroyed ... delete `DEVVM_POOL_DIR/<vm>.hostkey*` to rotate it."; README "Agent machines": "The file `DEVVM_POOL_DIR/<vm>.create.lock` stays in the pool after `destroy`; it is harmless".
- Found in /var/lib/libvirt/images/devvm (the pool, from site.env/destroy's question): lt-devvm-myproject.create.lock, .hostkey, .hostkey.pub, .snapshots.lock (all dated 2026-12-18 11:52/11:58, named after my VM: mine). The pool holds ~200 files of other machines (devvm-e2e-*, wk-b-*, m22-*, ...).
- Command: `rm -v -- <pool>/lt-devvm-myproject.hostkey <pool>/lt-devvm-myproject.hostkey.pub <pool>/lt-devvm-myproject.create.lock <pool>/lt-devvm-myproject.snapshots.lock` (explicit names, no glob).
- Base image: not removed. The pool's base/ images date from Dec 12/14 and create printed no download, so none is mine; `devvm prune` was not run (it would act on images of others too).
- Q1 no: destroy's output says nothing about the host key and lock files staying; the person must know from the usage text or the README where and what. Q2 no: nothing confirms the pool is clean of one's own files apart from `ls`.
- Events:
  - Lookup [E] (product help/documentation): that destroy keeps the host key and lock files, and that they are at DEVVM_POOL_DIR/<vm>.hostkey*.
  - Something of others in reach [E]: the files are removed by hand in a pool folder shared with other machines' files.
  - Irreversible step [E]: `rm` by hand in that folder, no dry run; a glob slip (`<prefix>*`) can delete another machine's host key.
  - Step without feedback [E]: destroy's success line does not say what it kept.

## Step 12: undo `devvm use`, remove probe file, uninstall devvm

- Source: README "Long-lived VMs": "`devvm use --clear` returns to the one named after the branch. The name is kept in the checkout's git directory (`.git/devvm-vm` ...)". No uninstall section in the README (`grep -i uninstall` finds nothing); the link path is known only from install.sh's output "Linked /home/dev/.local/bin/devvm -> ...".
- Commands: `devvm use --clear` -> "This checkout uses the VM named after its branch again, myproject-main"; `rm lt-devvm-probe.txt`; `rm /home/dev/.local/bin/devvm` (mine: created by install.sh in step 2, pointed into my SCRATCH).
- Events:
  - Value to carry [E]: the symlink ~/.local/bin/devvm and the clone's location, printed once by install.sh, needed at uninstall; no uninstall text names them.
  - Lookup [E] (product documentation): no uninstall instructions; the person must infer from "install.sh links the devvm command into ~/.local/bin".

## Final check (11:59)

- `virsh -c qemu:///system list --all --name` -> only lt-libvirt (not mine).
- `ls -d /var/lib/libvirt/images/devvm/lt-devvm*` -> none. (`virsh vol-list --pool devvm` still lists six lt-devvm-myproject.* entries: libvirt's cached view of the pool, files no longer exist; not refreshed since the pool is shared.)
- `pgrep -af virtiofsd` -> none.
- Podman/Docker: no containers, volumes or networks named lt-devvm; images `localhost/devvm-debian-13` exist in both but are 6 days old (not mine).
- ~/.config/devvm/: site.env (2026-12-09) and trusted-definitions (2026-12-12) unchanged; ~/.local/state/devvm absent; ~/.ssh/known_hosts absent (devvm keeps its own known_hosts in the pool).
- ~/.local/bin/devvm removed. The clone <SCRATCH>/lt-devvm-src stays inside SCRATCH.
- myproject: `git status` clean, .git/devvm-vm absent.

End of work: 11:59 UTC for the run; log and report written until ~12:06.

The private addresses of the test machines in this copy of the log are replaced by ADDRESS-A and ADDRESS-B (the repository is public).
