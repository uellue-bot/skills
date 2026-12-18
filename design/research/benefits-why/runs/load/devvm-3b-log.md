# Log: load test of devvm (way `devvm3b`, prefix `lt-devvm3b`)

Real run on 2026-12-18, 12:44:47 to 12:49:23 UTC (about 5 minutes of work by an agent; waits: `create` 65 s, `setup-dev` 76 s, `stop` and `start` together about 30 s). `S` stands for the scratch folder of this run (`.../scratchpad/load3/devvm-b`). Private addresses are replaced by ADDRESS-A. Whole outputs: `S/create.out`, `S/setupdev.out`.

Profile: research software engineer; knows git, Python, a shell, ssh as a user; has run `docker run` a few times; has never set up a virtual machine; libvirt, cloud-init, virtiofs, bridge, subuid, user namespace mean nothing.

Prepared by someone else, not counted: libvirt, Podman and Docker installed; membership in `libvirt` and `docker`; `~/.config/devvm/site.env` (image folder, public key, size 2 cores / 4096 MB / 20 GB); an SSH key; the base image of Debian 13 already in the image folder; the clone of devvm at `S/devvm` (used in place of `git clone ... ~/.local/share/devvm`; I did not clone again).

No terminal: the agent's shell has none, so prompts could not be answered by key. Where that changed what happened, the step says so.

## Step 1: read the README from its start

- Source: at hand. Read lines 1 to 163 in order (introduction, comparison table, "Getting started"), then on to "Usage" (line 208) when the task needed list, stop and start.
- Know what to do: yes ("To try it: Getting started"). Know it worked: not applicable.
- Events: none. Noted: "Getting started" begins at line 57 of 414; the comparison table before it (line 50) is where the reader learns "A virtual machine has Docker among its default packages."

## Step 2: prerequisites (on paper, prepared)

- Source: at hand, README step 1: "`sudo apt install qemu-system-x86 qemu-utils libvirt-daemon-system virtinst virtiofsd acl`", "Then `sudo usermod -aG libvirt $USER`, and log in again."
- Not run: the administrator prepared it. On paper: 2 commands, 2 uses of `sudo`, one new login. The reader must know their distribution and its version (three bullet variants).
- Checked for real: `ls ~/.ssh/*.pub` showed `id_ed25519.pub` (README: "an SSH key (`ssh-keygen -t ed25519` makes one)").
- Know what to do: yes. Know it worked: on paper, nothing in the README says how to see that the group took effect; `devvm setup` is said to print the missing line.
- Events (on paper): none counted.

## Step 3: install

- Source: at hand, README step 2: "`~/.local/share/devvm/install.sh`"; the clone replaced as the brief says.
- Before: `ls ~/.local/bin/devvm` gave "No such file or directory", so no other tester's link was there.
- Command: `S/devvm/install.sh`
- Output: `Linked /home/dev/.local/bin/devvm -> S/devvm/devvm (v0.0.2-63-gffca259)`, exit 0; `which devvm` found it.
- Know what to do: yes. Know it worked: yes.
- Events: none.

## Step 4: `devvm setup` (on paper, not run)

- Source: at hand, README step 2. Not run because `site.env` exists and must not be changed. What it would ask, from the README: "The folder for images and disks, about 100 GB per machine" (a path is offered; if it cannot be made, "setup stops and prints the command that makes it (`sudo install -d -o USER /var/lib/libvirt/images/devvm`)"); "The public key that may log in to the machines"; "Make VMs agent machines by default? [Y/n]. **Answer `n`** for the path described here."
- On paper: 1 command, 3 questions, possibly 1 more `sudo` and a second run.
- Know what to do: yes for the first and third question. For the public key the README does not say whether a value is offered. Know it worked: not seen.
- Events (on paper): none counted. Noted: at the third question Enter means yes, which is the wrong answer for this path; the README says so in bold and names the way out (`devvm create --no-agent`). See "unclear rules" in the report.

## Step 5: `devvm init`

- Source: at hand, README step 3: "In the checkout, `devvm init` writes `.devvm/config.env`."
- Command: `cd S/myproject && devvm init`
- Output: `Wrote S/myproject/.devvm/config.env`, exit 0.
- Know what to do: yes. Know it worked: yes.
- Events: none.

## Step 6: edit `.devvm/config.env`

- Source: at hand, README step 3: "Add the system packages the project needs, by their names in the machine's distribution"; and the file itself: "# VMs of this project are named <prefix><branch>" / "DEVVM_VM_PREFIX=myproject-".
- Decision 1: which system packages does my project need? Nothing proposes an answer (the example `build-essential python3-venv` is for something else). I answered: none. Docker is covered by README line 50; that git is in the machine is nowhere said outright (implied by "a commit made in the machine").
- Name: the brief wants the prefix `lt-devvm3b`. Changed `DEVVM_VM_PREFIX=myproject-` to `DEVVM_VM_PREFIX=lt-devvm3b-myproject-` (the comment in the file gave the way). A user on their own would keep the default; not counted.
- Then `devvm ls` (README "Usage": "every machine on this workstation; * marks this checkout's") to see the name before making anything. Output: an empty table and "No VM lt-devvm3b-myproject-main for this checkout yet: devvm create; a machine listed above: devvm -n NAME COMMAND".
- Know what to do: partly (the packages are the reader's to know). Know it worked: yes, `devvm ls` named the machine to come.
- Events: decision without a default 1, intrinsic (the project's packages).

## Step 7: `devvm create`

- Source: at hand, README step 4: "`cd ~/src/myproject` / `devvm create`"; "Enter keeps a value, and a last Enter confirms."
- Command: `devvm create` in `S/myproject`, with Enter piped in.
- Output (65 s, exit 0), shortened:
  - "Size of lt-devvm3b-myproject-main: cores: 2 (site settings, ...) memory: 4096 MB ... disk: 20 GB ..." then "No terminal to ask: taken as shown" (the harness; a person presses Enter).
  - "shares S/myproject at /workspaces/myproject, writable" / "serves them as you (virtiofsd 1.13.2, 1 process)"
  - "lt-devvm3b-myproject-main is at ADDRESS-A" / "Waiting for SSH ..." / "SSH is up after 1 s. Waiting for cloud-init: packages and the project's provisioning, usually a few minutes. To watch: devvm ssh sudo tail -f /var/log/cloud-init-output.log"
  - "Docker 26.1.5+dfsg1" / "Docker Compose version 2.26.1-4" / "cloud-init done after 28 s" / "Snapshot clean of lt-devvm3b-myproject-main created"
  - "lt-devvm3b-myproject-main is ready, with snapshot "clean" to return to. Next, depending on the use: Interactive development: devvm setup-dev ... devvm ssh log in, then: claude ..."
- Know what to do: yes. Know it worked: yes; it says what it waits for, that it is ready, and what comes next.
- Events: none. Terms in the output the profile does not know and no step needs: virtiofsd, cloud-init, vCPUs, "Creating domain", "cloudinit.iso". The address is printed and never needed (no value to carry). No download was shown, although the README says `create` "downloads the image": the image was there already.

## Step 8: `devvm setup-dev`

- Source: at hand, README step 5 and the end of `create`'s output: "devvm setup-dev  git identity from the host, install Claude Code".
- Decision with a default: all six parts, or `--parts git,claude`. The README names both; I took the default as the first path does.
- Command: `devvm setup-dev`
- Output (76 s, 467 lines, exit 0): first line "setup-dev installs: git, screenshots, claude, kaizen, mattpocock, openspec (the default)", then several hundred lines of the package manager, then from the installer of Claude Code: "⚠ Setup notes: ● Native installation exists but ~/.local/bin is not in your PATH. Run: echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.bashrc && source ~/.bashrc" / "✅ Installation complete!" / "2.1.352 (Claude Code)", then the plugins, then "Next: devvm ssh, then: claude."
- Know what to do: yes. Know it worked: mostly; the last lines say what is next, but the warning in the middle tells the reader to run a command, and nothing says whether devvm took care of it. In step 9 `claude` was found without it.
- Events: feedback missing or misleading 1, extraneous (a message that alarms and means nothing; cause: the installer's output is passed through unchanged).

## Step 9: `devvm ssh`, the four checks

- Source: at hand, README step 5: "`devvm ssh`  # a shell in the checkout, in the machine"; `create`'s output: "devvm ssh '...' (runs in /workspaces/myproject)".
- Command: `devvm ssh '...'` with the checks as one command line, because the agent has no terminal for an interactive shell. The interactive form `devvm ssh` was not tried.
- Output: `pwd` gave `/workspaces/myproject`; `whoami` gave `dev`; `hostname` gave `lt-devvm3b-myproject-main`; `ls` showed the checkout's files; `git status` gave "On branch main / Untracked files: .devvm/"; `claude --version` gave "2.1.352 (Claude Code)"; `docker compose version` gave "Docker Compose version 2.26.1-4"; `docker ps` gave an empty list without `sudo`; `echo "changed in the machine" > lt-devvm3b-touch.txt` made a file owned by `dev`.
- On the host: `ls -l S/myproject/lt-devvm3b-touch.txt` showed the file, owned by `dev`, with the text; `git status --short` showed it as untracked.
- Ends (a), (b), (c), (d): all reached.
- Know what to do: yes. Know it worked: yes.
- Events: none.

## Step 10: what is running that is mine

- Source: at hand, README "Usage": "`devvm ls`  # every machine on this workstation; * marks this checkout's" and "`devvm status`  # state, address, size, shared folders, saved states". This is line 208 and after; "Getting started" does not cover it.
- Commands: `devvm ls`, `devvm status`
- Output: `* lt-devvm3b-myproject-main  libvirt  running  ADDRESS-A  3.9G  clean`; status: "State: running", "Size: 2 vCPUs, 4096 MB RAM", "Workspace: S/myproject at /workspaces/myproject", "Share: ... (writable), served as you, running (pid ...)", "Snapshot clean".
- Know what to do: yes. Know it worked: yes.
- Events: none counted. Noted (something of others in reach, not counted): `devvm ls` lists every machine of the workstation and `devvm -n NAME COMMAND` acts on any of them, but the tool marks this checkout's machine with `*` and acts on it unless told otherwise. No other machine was listed during this run.

## Step 11: stop, start, back in

- Source: at hand, README "Usage": "`devvm stop`  # shut down, and wait until it is off", "`devvm start`  # boot, and wait until a login works".
- How I know it is mine: the name starts with `lt-devvm3b`, `devvm ls` marks it with `*` for my checkout, and I made it in step 7.
- Commands: `devvm stop`; `devvm ls`; `devvm start`; `devvm ssh '...'`
- Output: "Shutting down lt-devvm3b-myproject-main ..." / "lt-devvm3b-myproject-main is shut off"; `ls` showed "shut off"; "Started lt-devvm3b-myproject-main, waiting for SSH ..." / "lt-devvm3b-myproject-main is up, at ADDRESS-A"; in the machine again: the file from step 9 was there, `claude --version` and `docker compose version` answered as before.
- Know what to do: yes. Know it worked: yes.
- Events: none.

## Step 12: `devvm destroy`

- Source: at hand, README step 6: "`devvm destroy`  # remove the machine; devvm create makes a new one"; "Usage": "remove the machine, its disk and saved states; asks first".
- How I know it is mine: as in step 11; the question it asks names the machine and its disk.
- Commands: `devvm destroy` (without input), then `devvm destroy -y`
- Output: "Remove VM lt-devvm3b-myproject-main with disk /var/lib/libvirt/images/devvm/lt-devvm3b-myproject-main.qcow2 and all snapshots? (no terminal to confirm; use destroy -y)", exit 1. Then with `-y`: "Destroyed lt-devvm3b-myproject-main: the disk and 1 snapshot(s) are removed", exit 0. `devvm ls`: empty table.
- Know what to do: yes. Know it worked: the message says yes, but see step 14: four files named after the machine stayed, and the message does not mention them.
- Events: irreversible step 1, intrinsic (the task asks for the removal; it asks first and acts on the checkout's own machine). Feedback missing or misleading 1, extraneous (a thing left without a word; cause: files kept after `destroy`). The first call's refusal is the harness's (no terminal), not counted as a recovery; its message named the fix.

## Step 13: `devvm prune` (considered, not run)

- Source: at hand, README table line 52: "`devvm destroy` removes the machine, its disk and saved states; `devvm prune` unused base images"; "Usage": "delete base images that no machine uses, after 7 days unused".
- Not run. The image folder is shared by everything on this workstation, the base image was there before my run, and nothing tells me which image is mine. By its description it would not take an image used today anyway.
- Know what to do: no; the README does not say whether a first user who wants everything gone should run it, and "base image" is not explained (it can be guessed from "downloads the image").
- Events: something of others in reach 1, extraneous, on paper (a shared store; the person must tell apart themselves).

## Step 14: is anything left? (the tester's check; a user has no reason to look)

- Commands (read-only): `ls -la /var/lib/libvirt/images/devvm | grep lt-devvm`; `virsh -c qemu:///system list --all`, `net-list --all`; `docker ps -a` and `podman ps -a` filtered for the prefix; `pgrep -u dev -a virtiofsd`; `find ~ -newermt '2026-12-18 12:44'`; `grep -rl lt-devvm3b ~/.ssh ~/.config/devvm ~/.config/libvirt`.
- Found in the image folder after `destroy`: `lt-devvm3b-myproject-main.create.lock`, `lt-devvm3b-myproject-main.hostkey`, `lt-devvm3b-myproject-main.hostkey.pub`, `lt-devvm3b-myproject-main.snapshots.lock`. The same folder holds about 240 files of earlier machines of others, most of them such lock files.
- Found in `~/.cache/virt-manager/virt-install.log`: 13 lines that name my machine (the log of a program devvm calls; shared with every other run).
- Nothing else: no machine, no network of mine (only `default`), no container, no process, nothing in `~/.ssh`.
- Product documentation, searched afterwards (`docs/reference.md`): line 449 "The key is kept when a VM is destroyed, so a VM re-created under the same name has the same identity; delete `DEVVM_POOL_DIR/<vm>.hostkey*` to rotate it."; line 858 "The file `DEVVM_POOL_DIR/<vm>.create.lock` stays in the pool after `destroy`; it is harmless". (Line 856, in the part on agent machines, says "`destroy` also removes the VM's host key"; for the ordinary machine here it was kept.) No command of devvm lists or removes these files. `snapshots.lock` is not mentioned.
- Removed by hand, by full name: the four files. How I know they are mine: their names are my machine's name, their times are 12:45 and 12:48 of today, and my `create` made them. Left as they are: `shares.lock` and `virt-install.lock` in the same folder (shared by all machines), the log lines.
- Events: left behind 2, extraneous (the four files in the image folder; the lines in virt-install's log). The search and the removal by hand are not counted for the person, see "unclear rules".

## Step 15: remove devvm itself

- Source: looked for one. README "Installing a fixed version, updating" and `docs/reference.md` "Installation" (lines 52 to 76) say how to install and update, nothing on removing. `install.sh`'s own message in step 3 ("Linked /home/dev/.local/bin/devvm -> ...") shows what it made.
- Command: `rm ~/.local/bin/devvm` after `readlink` showed that it points into my clone.
- On paper, a real user would also have `~/.local/share/devvm` (the clone), `~/.config/devvm/site.env`, the image folder made with `sudo`, the base image, the packages of step 2 and the group membership; none of the texts says how to take these back.
- Know what to do: no. Know it worked: yes (`ls` no longer finds the link).
- Events: lookup 1, extraneous, product documentation, no answer found there (cause: no word on uninstalling); the step was then taken from output at hand.

## Aside

- `devvm destroy --help`, typed after the machine was gone, answered "Unknown option for destroy: --help (only -y)". The README promises help only for `devvm` without arguments, so this is not counted.

## Plain numbers

- Commands typed on the host in the real run, each form once: 13 (`ls ~/.ssh/*.pub`, `install.sh`, `devvm init`, the edit of `config.env`, `devvm ls`, `devvm create`, `devvm setup-dev`, `devvm ssh`, `ls`/`cat` of the changed file, `devvm status`, `devvm stop`, `devvm start`, `devvm destroy`) plus `rm` of the link; in the machine: 5 (`ls`, `git status`, `claude --version`, `docker compose version`, the `echo` into a file). `destroy -y` in place of answering the question is the harness's. The tester's check in step 14 and the removal by hand: about 10 more.
- On paper, not run: 4 commands (`apt install`, `usermod`, `git clone`, `devvm setup`) and one new login.
- Administrator rights: 0 in the real run; 2 on paper (3 if the image folder has to be made).
- Documents opened: 2 (README.md; `docs/reference.md`, sections "Installation" and, for step 14 only, the lines on host keys and lock files).
- Distance: the section the task starts in is at line 57 of 414; list, stop and start are at line 208.
