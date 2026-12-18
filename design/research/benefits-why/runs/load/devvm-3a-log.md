# Load test log: devvm, tester devvm3a (prefix lt-devvm3a)

Started 12:37:55 UTC, 2026-12-18. Host: Debian 13 (trixie). Private addresses replaced by ADDRESS-A etc.

## Profile
Research software engineer; knows git, Python, shell, ssh as a user; ran `docker run` from a tutorial. Never set up a VM, never wrote a Dockerfile or devcontainer; libvirt, cloud-init, virtiofs, bridge, subuid, user namespace unknown. Wants the agent isolated. Colleague: "Use devvm, here is the link to its page." Profile from the brief (not from a stakeholder record).

## What was prepared (not counted)
libvirt, QEMU, virtiofsd, virtinst, acl, Podman, Docker installed; user in groups libvirt and docker; `~/.config/devvm/site.env` exists (pool dir /var/lib/libvirt/images/devvm, key ~/.ssh/id_ed25519.pub, 2 vCPU, 4096 MB, 20 GB); SSH key exists; pool dir exists and is owned by the user. The clone of devvm is at SCRATCH/devvm (used in place of `git clone ... ~/.local/share/devvm`; no second clone made).

## Steps

### S1 Read the README top to "Getting started" (12:38)
- Wanted: know what devvm is and where to start. Source: at hand, README. "To try it: [Getting started](#getting-started)." Getting started is at line 57 of 415 (after the intro and the comparison table).
- Q1 know what to do: yes. Q2 know it worked: n/a.
- Events: none. Terms in the text unknown to the profile and not needed by any step: virt-install, virsh snapshot-revert, first-boot configuration, `virsh domifaddr`, `--privileged`, Docker socket, devcontainer (explained), SSH agent forwarding, userns-remap, subuid/subgid, AppArmor, virtiofsd (explained in "Shared folders").

### S2 Prerequisites (step 1 of README) (12:38)
- Wanted: check the prerequisites. Source: at hand, README: "Debian 13, Ubuntu 24.04 and 26.04: `sudo apt install qemu-system-x86 qemu-utils libvirt-daemon-system virtinst virtiofsd acl`" and "Then `sudo usermod -aG libvirt $USER`, and log in again."
- Command: `cat /etc/os-release` (to know which line applies; the person may not know the Debian version by heart), `dpkg -l ...` to see the packages, `ls ~/.ssh`. All already present (prepared by admin), so apt and usermod were not run; on paper they are 2 commands with sudo and a re-login.
- Q1: yes (one line per OS). Q2: n/a (prepared).
- Events: none counted (prepared). Commands: 3 (checks).

### S3 Install (step 2) (12:38)
- Source: at hand: "git clone https://github.com/modama-rdm/devvm ~/.local/share/devvm / ~/.local/share/devvm/install.sh / devvm setup".
- Clone: used the existing clone at SCRATCH/devvm instead (brief), not cloned again. ~/.local/bin/devvm did not exist at start, so the link was installed.
- Command: `SCRATCH/devvm/install.sh` -> "Linked /home/dev/.local/bin/devvm -> SCRATCH/devvm/devvm (v0.0.2-63-gffca259)". `~/.local/bin` is on PATH.
- Q1 yes; Q2 yes (it says what it linked).
- Events: none. Commands: 1.

### S4 devvm setup (step 2, on paper) (12:39)
- Source: at hand: "`devvm setup` writes your settings to `~/.config/devvm/site.env`. ... It asks three things".
- Not run (site.env prepared; brief forbids changing it). On paper: three questions; folder (default offered), public key (README does not say whether a default is offered; the existing site.env names ~/.ssh/id_ed25519.pub), agent default question: README says "**Answer `n`**", so a default is given by the text against the prompt's default (Enter = yes). On paper: the profile must read the bold line before answering; that is a hidden trap the README defuses. Counted on paper: 0 decisions (the text gives each answer), 0 concepts ("agent machine" explained in the paragraph).
- Checked pool folder exists: `ls -ld /var/lib/libvirt/images/devvm` (owned by dev). It contains files of other machines (ci-u26.*, devvm-e2e-*): the pool is a shared store with other users' things in reach (noted, see S6).
- Commands: 1 (ls). Also ran `devvm` without arguments (README: "`devvm` without arguments lists all commands.") -> help printed.

### S5 devvm init (step 3) (12:40)
- Source: at hand: "In the checkout, `devvm init` writes `.devvm/config.env`. Add the system packages the project needs".
- Command: `cd SCRATCH/myproject; devvm ls` (to see what exists: empty table, "No VM myproject-main for this checkout yet: devvm create"), `devvm init` -> "Wrote .../myproject/.devvm/config.env".
- The file shows `DEVVM_VM_PREFIX=myproject-` with comment "VMs of this project are named <prefix><branch>". Changed it to `lt-devvm3a-` (brief's naming rule; the file at hand showed where). `devvm ls` then said "No VM lt-devvm3a-main for this checkout yet".
- Decision: which packages does the project need? The project (markdown, Python tools) needs nothing for this task beyond git; left the packages line commented. The commented example "build-essential" is an example, not a default fitting the task.
- Q1: partly (which packages is a project question). Q2: yes (init said what it wrote).
- Events: Decision without default 1 (which packages; intrinsic: the project's dependencies are the person's knowledge). Naming the machine with the prefix: harness requirement, not counted.
- Commands: 3 (devvm ls, devvm init, devvm ls) + 1 edit.

### S6 Make the machine (step 4) (12:39-12:40)
- Source: at hand: "cd ~/src/myproject / devvm create" and "`create` shows the size it will use ... Enter keeps a value, and a last Enter confirms."
- Command: `devvm create` (Enter fed for the size questions; the tool runs without a terminal here and printed "No terminal to ask: taken as shown"; a harness effect, not counted).
- Output (abridged): "Size of lt-devvm3a-main: cores: 2 (site settings, ...site.env) memory: 4096 MB ... disk: 20 GB", "shares .../myproject at /workspaces/myproject, writable", "serves them as you (virtiofsd 1.13.2, 1 process)", "lt-devvm3a-main is at ADDRESS-A", "Waiting for cloud-init: packages and the project's provisioning, usually a few minutes. To watch: devvm ssh sudo tail -f /var/log/cloud-init-output.log", "Docker 26.1.5+dfsg1", "Docker Compose version 2.26.1-4", "cloud-init done after 54 s", "Snapshot clean of lt-devvm3a-main created", then a "Next" block naming setup-dev, snapshot dev, ssh. exit 0, about 1.5 min.
- No base image download: the Debian base image was already in the pool (dated Dec 12, before this run), so not mine.
- Q1 yes (each size has its source and a default). Q2 yes (says what it waits for, prints Docker and Compose versions, names next commands).
- Events: none. Terms in output not needed: cloud-init (explained inline), virtiofsd.
- Note: "Something of others in reach": the pool folder /var/lib/libvirt/images/devvm holds files of other machines (ci-u26.*, devvm-e2e-*); `devvm ls` marks this checkout's machine with * and every command acts on it unless `-n NAME` is given: noted, not counted.
- Commands: 1.

### S7 Add Claude Code (step 5) (12:40:50-12:41:37)
- Source: at hand: README "devvm setup-dev        # Claude Code and, by default, five further parts" and create's printed "devvm setup-dev          git identity from the host, install Claude Code".
- Command: `devvm setup-dev`. First line: "setup-dev installs: git, screenshots, claude, kaizen, mattpocock, openspec (the default)"; then apt output; "2.1.352 (Claude Code)"; plugin installs from github.com/uellue/skills and github.com/mattpocock/skills; Node.js v22.24.0; ends "Log in on the first start of claude in the VM ... Next: devvm ssh, then: claude." exit 0, 47 s.
- Q1 yes (default given). Q2 yes.
- Events: none counted. Note: the default installs three add-ons from other authors that the task does not need; README says so and names `--parts git,claude`. A default exists that reaches the task, so no decision counted; a person worried about what reaches the machine may stop here (see unclear cases).
- Commands: 1.

### S8 Shell in the machine; checks (a)-(d) (12:41:40)
- Source: at hand: "devvm ssh              # a shell in the checkout, in the machine; then: claude".
- Commands: `devvm ssh` with, inside: `pwd` -> /workspaces/myproject; `echo ... > lt-devvm3a-probe.txt`; `git status --short` -> "?? .devvm/ / ?? lt-devvm3a-probe.txt"; `claude --version` -> "2.1.352 (Claude Code)"; `docker compose version` -> "Docker Compose version 2.26.1-4". On the host the probe file appeared, owned by dev:dev. Also an interactive login through a pseudo-terminal: Debian banner, prompt "dev@lt-devvm3a-main:/workspaces/myproject$", `git log -1` works, `exit` -> "Connection to ADDRESS-A closed."
- (a) reached, (b) reached, (c) reached (not logged in), (d) reached (README table: "A virtual machine has Docker among its default packages"; create printed the Compose version).
- Q1 yes. Q2 yes (prompt names the machine and folder).
- Events: none. Commands: 1 on host (devvm ssh) + 5 in the machine.

### S9 What is running, stop, start, back in (12:41:54-12:42:24)
- Source: at hand, README "Usage": "devvm ls               # every machine on this workstation; * marks this checkout's", "devvm status", "devvm stop             # shut down, and wait until it is off", "devvm start            # boot, and wait until a login works".
- Commands and output: `devvm ls` -> "* lt-devvm3a-main libvirt running ADDRESS-A 3.9G clean"; `devvm status` -> state, IP, size, workspace, share "served as you, running (pid ...)", snapshot clean; `devvm stop` -> "Shutting down lt-devvm3a-main ... / lt-devvm3a-main is shut off"; `devvm ls` -> "shut off"; `devvm start` -> "Started lt-devvm3a-main, waiting for SSH ... / lt-devvm3a-main is up, at ADDRESS-A" (21 s); `devvm ssh 'cat lt-devvm3a-probe.txt; claude --version'` -> both there.
- How I knew it was mine before stopping: the * mark and the name lt-devvm3a-main in `devvm ls`, run in my checkout; stop acts on this checkout's machine.
- Q1 yes. Q2 yes.
- Events: none. Commands: 6.

### S10 Remove everything (12:42:34-12:42:54)
- Source: at hand: README "devvm destroy          # remove the machine; devvm create makes a new one", and table row "What do I remove afterwards? ... `devvm destroy` removes the machine, its disk and saved states; `devvm prune` unused base images."
- How I knew it was mine: `devvm ls` * mark, name lt-devvm3a-main, my checkout.
- `devvm destroy` with "y" piped: "Remove VM lt-devvm3a-main with disk ... and all snapshots? (no terminal to confirm; use destroy -y)" exit 1 (harness: no terminal; not counted). `devvm destroy -y` -> "Destroyed lt-devvm3a-main: the disk and 1 snapshot(s) are removed". `devvm ls` -> empty.
- `devvm prune` not run: the base image was there before my run, not mine. On paper: for a person whose create downloaded the image, prune removes it only "after 7 days unused" (README), so it stays for a week (on-paper left-behind, see report).
- Audit (tester's own check, beyond what a person would do; virsh is outside the profile): `ls /var/lib/libvirt/images/devvm | grep lt-devvm3a` showed, after destroy: lt-devvm3a-main.create.lock, .hostkey, .hostkey.pub, .snapshots.lock. `devvm help` says of destroy "(keeps base image and host key ...)"; the destroy message does not; no command lists or removes them; the lock files are named nowhere. Removed by hand with `rm` by full name (mine: prefix lt-devvm3a, created 12:38/12:42 by this run). `virsh list --all`: no lt-devvm3a domain left; libvirt network: only "default" (pre-existing, not mine); docker/podman: no lt-devvm3a containers; ~/.config/devvm unchanged (site.env Dec 9, trusted-definitions Dec 12); no ~/.ssh/known_hosts entry.
- Removed in my checkout: lt-devvm3a-probe.txt, .devvm/config.env and .devvm/ (git status clean again). Removed the link ~/.local/bin/devvm (checked that it pointed to my clone). README names no way to uninstall devvm; install.sh had printed the link it made.
- Events: Left behind 2, extraneous: (1) host key files kept by destroy (cause: destroy keeps host key by design, said only in `devvm help`); (2) lock files create.lock and snapshots.lock (cause: lock files not cleaned up). Irreversible: destroy asks first (intrinsic removal, cannot take what is not mine since it acts on this checkout's machine): not counted.
- Q1 yes. Q2 partly: destroy says what it removed, not what it kept.
- Commands: 3 devvm (destroy, destroy -y, ls) + rm by hand for 4 pool files, 2 project files, 1 link.

Ended 12:42:54 UTC. Wall clock of the run about 5 minutes (create 1.5 min, setup-dev 0.8 min).
