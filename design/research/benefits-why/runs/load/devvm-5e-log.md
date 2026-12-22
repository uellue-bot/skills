# Log: way `e` (devvm, "Use devvm, here is the link."), prefix `lt-e`

Real run, 2026-12-22, from 16:51 UTC. SCRATCH = /tmp/claude-20335/-opt-werkstatt-claude-home/eda6c222-d877-4050-b81e-884a4e04d069/scratchpad/load5/devvm-e.
Profile: uses Claude Code daily on a Linux workstation; shell, sudo, git as a user; ssh keys, Docker, containers, VMs only as words (never made a key on purpose, never ran `docker`, never set up a VM); uneasy about what the agent reaches in their account. Profile "not on record" in a stakeholder record: given by the brief.

Prepared, not counted: Debian 13 host; packages qemu/libvirt/virtiofsd already installed; user already in groups libvirt and docker; `~/.config/devvm/site.env` from an earlier use (pool dir, key, 2 vCPU / 4 GB / 20 GB); SSH key `~/.ssh/id_ed25519` already present; devvm repository already cloned at SCRATCH/devvm (in place of README's `git clone ... ~/.local/share/devvm`).

Before-state recorded: SCRATCH/pool.before (listing of /var/lib/libvirt/images/devvm and base/), SCRATCH/vms.before (virsh list: no VMs), SCRATCH/home.before (~/.config/devvm, ~/.ssh, ~/.cache, ~/.local/*).

## S0 Read the README to the first `## ` heading (lines 1-32)
- Wanted: know what devvm is and whether to try it. Source: at hand, README 1-32.
- Q1 know what to do: yes (line 31 "First steps: [A first machine]"). Q2 know it worked: n/a.
- Events: none counted (reading). Terms the profile lacks in 1-32: "virtual machine (VM)" explained l.4; "container ... Podman or Docker" explained only as "a lighter enclosure" l.5; "SSH agent forwarding" l.24 unexplained; "checkout" known.

## S1 Check KVM (README l.92-97)
- From: at hand, l.93 "where it is usable, this file exists: ls /dev/kvm".
- Command: `ls /dev/kvm` -> `/dev/kvm`. Q1 yes. Q2 yes (file shown; the text says what it means).
- Also l.91-92 "an SSH key (`ssh-keygen -t ed25519` makes one)": profile has "never made a key on purpose" -> must find out whether they have one. Here one exists (prepared). Event: concept "SSH key / public key" needed (l.91, again at setup l.146) - the text gives the command to make one but not how to tell whether one exists. Counted: Concept (extraneous, cause C1 "SSH key assumed").

## S2 Install prerequisites (README l.99-104)
- From: at hand, l.102-103 quoted: "sudo apt install qemu-system-x86 qemu-utils libvirt-daemon-system virtinst virtiofsd acl" / "sudo usermod -aG libvirt $USER".
- Commands: both (I added `-y` to apt for the non-interactive harness). sudo uses: 2. Result: everything "already the newest version"; usermod silent.
- Q1 yes (l.106-107 says what each line does). Q2 partly: usermod prints nothing; the text says to check with `groups` after logging in (l.131), so feedback is deferred, not missing. Not counted.

## S3 Install devvm (README l.117-123)
- From: at hand, l.121-122 "git clone https://github.com/modama-rdm/devvm ~/.local/share/devvm" / "~/.local/share/devvm/install.sh".
- Deviation (test harness): clone given at SCRATCH/devvm; ran SCRATCH/devvm/install.sh. I first typed `install.sh --help` to see what it would do (product help, my caution as the uneasy person): it ignored `--help` and installed at once: "Linked /home/dev/.local/bin/devvm -> SCRATCH/devvm/devvm (v0.0.2-61-g0d140a9)". Event: Feedback misleading? No - it said what it did. Counted: none for the task; noted as a finding: `install.sh --help` acts instead of printing help (an uneasy user cannot try it first). Irreversible? No (one link, removable).
- Then "log out and in again" (l.125): not needed here (groups already effective). `groups` -> includes libvirt; `devvm version` -> `devvm v0.0.2-61-g0d140a9`. Q2 yes (l.128-133 says what to expect).

## S4 devvm setup (README l.135-155)
- From: at hand, l.138 `devvm setup`; l.143-152 the three questions.
- Transcript SCRATCH/t-setup.txt. Questions: pool dir [offered] -> Enter; public key [offered] -> Enter; "Make VMs agent machines by default? [y/N]" -> `n` (README l.147 "Answer `n` for these steps").
- Output: "Nothing changed in /home/dev/.config/devvm/site.env", "dev is in the libvirt group, no sudo needed", "Next: in a git checkout of your project, run: devvm create". `cmp` with site.env.before: identical.
- Q1 yes (each question has an offered value or the README says the answer). Q2 yes.
- Note: pool question says "Needs ~100 GB per VM and must be traversable (x) by the libvirt-qemu user" - "traversable (x)" and "libvirt-qemu user" are terms the profile lacks; not needed (Enter). Terms in text, not counted.
- Agent question: the README has to override the tool's own default on a first run (l.147 "on a first run, Enter means yes"). Not a decision without default here (README gives the answer), but cause C2 "agent-machine default" noted.

## S5 Choose the machine's name (brief: prefix lt-e)
- Wanted: a machine named with my prefix, and not to collide with other people's `myproject-main` on this shared host.
- From: at hand, README l.326 "`-n NAME` names another machine" and l.349 "`devvm use NAME` keeps one machine for a checkout across branches"; also README l.45 table "A machine is named `<repository>-<branch>`".
- `devvm ls` (README l.332) -> empty table, and "No VM myproject-main for this checkout yet: devvm create; a machine listed above: devvm -n NAME COMMAND".
- `devvm use lt-e-myproject` -> "This checkout uses VM lt-e-myproject / lt-e-myproject does not exist yet; devvm create creates it". It wrote SCRATCH/myproject/.git/devvm-vm (mine: inside my checkout, created 16:52).
- Q1: no for a real user: the README's first steps never say that two people on one host with the same repository and branch get the same name; the brief's naming rule forced the step. Counted: Decision without default, intrinsic (naming is the test's rule). Noted against the tool: "Something of others in reach" - on a shared host the default name `myproject-main` is the same for every user with that checkout and branch; `devvm ls` lists every machine on the host (l.332 "list the machines devvm sees on the host"); `*` marks this checkout's. Not counted (the tool marks one's own).
- Q2 yes.

## S6 devvm create (README l.157-184)
- From: at hand, l.160-161 "cd ~/src/myproject" / "devvm create".
- Started 16:53 (transcript SCRATCH/t-create.txt). Answer: Enter to every size question (l.167-168 "Enter keeps a value").
- Questions: cores [2], memory [4096], disk [20] -> Enter each; "Make lt-e-myproject with 2 cores, 4096 MB memory, 20 GB disk? [Y/n]" -> Enter.
- Output (quoted): "shares .../myproject at /workspaces/myproject, writable", "serves them as you (virtiofsd 1.13.2, 1 process)", "Waiting for SSH ...", "SSH is up after 1 s. Waiting for cloud-init: ... To watch: devvm ssh sudo tail -f /var/log/cloud-init-output.log", "Docker 26.1.5+dfsg1", "Docker Compose version 2.26.1-4", "cloud-init done after 32 s", "Snapshot clean of lt-e-myproject created", then the "Next" block as README l.178-182. Ran 16:53:01-16:54:14 (no download: the Debian image was already in the pool, base/ unchanged).
- Q1 yes. Q2 yes (progress shown, end line says ready and what next). Events: none. Terms in output the profile lacks: "virtiofsd", "cloud-init", "snapshot" (README l.170 explains "saves that state").

## S7 setup-dev and snapshot dev (README l.191-204)
- From: at hand, l.194-195 "devvm setup-dev" / "devvm snapshot dev"; l.201 "`devvm setup-dev --parts git,claude` installs only the first two". I took the `--parts git,claude` form (README says the other tools are not needed).
- Output: "setup-dev installs: git, claude (not: screenshots, kaizen, mattpocock, openspec; from --parts git,claude)", Claude installer: "Claude Code successfully installed! Version: 2.1.355", then "Setup notes: Native installation exists but ~/.local/bin is not in your PATH. Run: echo 'export PATH=\"$HOME/.local/bin:$PATH\"' >> ~/.bashrc && source ~/.bashrc", then devvm: "2.1.355 (Claude Code)", "Next: devvm ssh, then: claude ...". `devvm snapshot dev` -> "Snapshot dev of lt-e-myproject created".
- Q1: one decision with a default: all parts (default) or `--parts git,claude`; README proposes the short form. Not counted.
- Q2: misleading. The PATH warning (from the Claude installer, inside the VM) tells the user to edit `~/.bashrc`; it is not needed (claude runs in the login shell, S8), and the profile cannot tell that it means the VM's ~/.bashrc, not the workstation's. Counted: Feedback misleading, extraneous, cause C3 "Claude installer's PATH note passed through". Git identity copied without a line saying so (announced before by "installs: git"); not counted.

## S8 Log in, check the end (README l.206-219)
- From: at hand, l.209 "devvm ssh"; l.213 "`devvm ssh` starts in the checkout, at `/workspaces/myproject`".
- In the VM (transcript SCRATCH/t-ssh1.txt): prompt `dev@lt-e-myproject:/workspaces/myproject$`; `pwd` -> /workspaces/myproject; `git status` -> "On branch main / nothing to commit, working tree clean"; `git config user.name` -> host's name; `claude --version` -> "2.1.355 (Claude Code)"; `docker compose version` -> "Docker Compose version 2.26.1-4" (README l.44 "The VM gets a Docker of its own, with Docker Compose"); `echo lt-e-change > lt-e-probe.txt` -> on the host the file SCRATCH/myproject/lt-e-probe.txt appeared with that content, owner dev. `exit`.
- End (a)-(d) all reached for real. Q1 yes, Q2 yes.
- README l.217-219 warns: "a git hook written there runs on the workstation at your next commit". Decision it leaves (share writable or DEVVM_SHARE_WORKSPACE=0): the task requires (a), so intrinsic; counted Decision 1 intrinsic, cause "writable shared checkout".
- Removed my probe file (mine: I wrote it in this step, name lt-e-probe.txt).

## S9 From the host: what is mine, stop, start, back in (README l.45, l.332-337)
- From: at hand, table l.45 "`devvm ls` lists the machines and marks this checkout's with `*`"; l.337 "`devvm stop`, `devvm start` | shut the machine down; boot it and wait until it answers".
- `devvm ls` -> "* lt-e-myproject libvirt running [address] 5.8G clean, dev". `devvm status` -> VM, state, IP, size, workspace, share "served as you, running (pid 266931)", snapshots.
- How I know it is mine before stopping: the `*` mark, the name lt-e-myproject I set in S5, created 16:53.
- `devvm stop` -> "Shutting down lt-e-myproject ... / lt-e-myproject is shut off" (5 s); `devvm ls` -> shut off; `devvm start` -> "Started lt-e-myproject, waiting for SSH ... / lt-e-myproject is up, at [address]" (20 s); `devvm ssh` -> prompt, `hostname` lt-e-myproject, `pwd` /workspaces/myproject, `claude --version` 2.1.355 (SCRATCH/t-ssh2.txt).
- Q1 yes, Q2 yes. Events: none.

## S10 Remove everything (README l.233-242)
- From: at hand, l.236 "devvm destroy"; l.239 "It asks first, then removes the VM, its disk and its snapshots. The downloaded Debian image stays".
- How I know it is mine: same as S9; destroy names it in its question.
- `devvm destroy` -> "Remove VM lt-e-myproject with disk /var/lib/libvirt/images/devvm/lt-e-myproject.qcow2 and all snapshots? [y/N]" -> y -> "Destroyed lt-e-myproject: the disk and 2 snapshot(s) are removed". Irreversible, but asked for by the task and only on my machine: intrinsic, not counted.
- `devvm prune` (l.240-242): not run. Nothing was downloaded (base/ unchanged against pool.before), and prune acts on the pool shared with other users' images ("removes other downloaded images once nothing has used them for 7 days"). Noted: Something of others in reach (prune), not counted since not run.
- Check from the host afterwards: `devvm ls` empty; `ls /var/lib/libvirt/images/devvm | grep lt-e` showed four files destroy left: lt-e-myproject.create.lock, .hostkey, .hostkey.pub, .snapshots.lock. The README says the host key stays (l.75-77 "`destroy` keeps the key by which devvm recognises the machine"), not how to remove it; the lock files are mentioned nowhere. No devvm command lists or removes them.
  Counted: Left behind [host key pair] extraneous, cause C5 "host key kept by design"; Left behind [lock files] extraneous, cause C6 "lock files". Something of others in reach: removing them by hand in a folder of ~250 files of other users and runs, with nothing to mark mine but the name: extraneous, cause C5/C6.
  Removed with literal paths (`rm -v /var/lib/libvirt/images/devvm/lt-e-myproject.{create.lock,hostkey,hostkey.pub,snapshots.lock}`); mine because: my prefix lt-e, the machine name I chose, timestamps 16:53-16:55 inside my run, absent from pool.before. (A first attempt through a shell variable was refused by the harness's safety check; not run.)
- `devvm use --clear` -> "This checkout uses the VM named after its branch again, myproject-main"; .git/devvm-vm gone.
- `rm ~/.local/bin/devvm` after `readlink` showed it points to SCRATCH/devvm/devvm (my install, S3).
- Also found: 13 lines about lt-e-myproject appended by virt-install to ~/.cache/virt-manager/virt-install.log (a file that existed before, shared by every run of this account) and the folder ~/.cache/virt-manager/boot touched. Counted: Left behind, extraneous, cause C7 "virt-install's log". Not removed: editing a shared pre-existing log is not mine to do; reported.
- site.env: `cmp` with site.env.before -> identical; not restored (no need). ~/.config/devvm/ folder mtime changed 16:52 (setup), contents same. ~/.ssh unchanged. virsh: no domains; net-list: only `default`. No virtiofsd process for lt-e left.

End of commands: 16:56. Work (reading, commands, log): about 30 minutes; machine from create to destroy: under 3 minutes.
