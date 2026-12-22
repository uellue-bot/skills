# Load test log: devvm, tester devvm4a (prefix lt-devvm4a)

Start: 2026-12-22 13:47 UTC. Tester: agent playing the profile below.

Profile (from the brief, as changed by the caller): research software engineer; knows a shell, `sudo`, git and Claude Code as a user. Does NOT know ssh keys, Docker or virtual machines beyond the words; never set up a VM, a Dockerfile or a devcontainer; libvirt, cloud-init, virtiofs, bridge, subuid, user namespace mean nothing. Wants the agent isolated. Colleague said: "Use devvm, here is the link to its page."

Prepared, not counted: libvirt, Podman and Docker installed; user in groups `libvirt` and `docker`; devvm site settings already in ~/.config/devvm/site.env (not to be changed). The clone of devvm at SCRATCH/devvm stands in for the clone the README asks for. ~/.local/bin/devvm did not exist at start (checked with `ls -la ~/.local/bin/devvm`: "No such file or directory"), so the link may be installed. ~/.local/bin is already on PATH.

SCRATCH = /tmp/claude-20335/-opt-werkstatt-claude-home/eda6c222-d877-4050-b81e-884a4e04d069/scratchpad/load4/devvm-a

Notation: Q1 = will they know what to do? Q2 = will they know it worked? Events marked I (intrinsic) or E (extraneous).

## Step 0: open the page
- Wanted: learn what devvm is and how to start.
- Source: the colleague's link, the repository page = README.md, read in order.
- Command: none (document opened: README.md, 1).
- Happened: Intro gives the three commands `devvm create`, `devvm setup-dev`, `devvm ssh` "After a one-time installation". The installation section is at line 181 of 364, after three sections of explanation (the reader has to scroll past "Why devvm" and "What using it looks like"; the link "installation" in line 25 jumps there).
- Q1: yes (the link "one-time installation" leads there). Q2: n/a.
- Events: none counted. Distance to the section the task needs: line 181 of 364 (about half the README), one link away from line 25.

## Step 1: prerequisites (read only)
- Wanted: know whether the workstation is fit.
- Source: README "Prerequisites": "The packages do not have to be known beforehand: `devvm setup` prints the line that installs them."
- Command: none. Did not open docs/prerequisites.md (README says it is not needed).
- Q1 yes, Q2 n/a. Events: none. Note: "What memory the workstation itself needs is not documented" - the reader cannot check fitness; not counted (no step needs it).

## Step 2: installation (13:48)
- Wanted: install devvm.
- Source: README "Installation": "git clone https://github.com/modama-rdm/devvm ~/.local/share/devvm" / "~/.local/share/devvm/install.sh".
- Deviation by brief: did NOT clone; used the existing clone at SCRATCH/devvm in place of ~/.local/share/devvm. ~/.local/bin/devvm did not exist, so ran install.sh, which made the link.
- Command: `SCRATCH/devvm/install.sh` (1 command typed; the clone would be a second).
- Happened: `Linked /home/dev/.local/bin/devvm -> SCRATCH/devvm/devvm (v0.0.2-70-gacbbb82)`, exit 0. The README says install.sh "ends with `Next: devvm setup`"; it did not print that line here (PATH already had ~/.local/bin). The person still has the README's next step in front of them.
- Q1 yes. Q2 yes ("Linked ...").
- Events: none counted. Finding (text vs output, not counted): promised "Next: devvm setup" line absent.

## Step 3: devvm setup (13:49), on paper for the writing part
- Wanted: the one-time set-up.
- Source: README "First steps": "**1. `devvm setup`**, once per workstation."
- Because ~/.config/devvm/site.env must not be changed, ran it with HOME set to a throwaway folder SCRATCH/lt-devvm4a-fakehome (mine: made by me in SCRATCH), to see the questions; the real file was not touched. The questions, as the real home would see them, reconstructed: the throwaway home had no key, the real one has ~/.ssh/id_ed25519.pub, which setup would propose.
- Commands (as a person would type them): `devvm setup` (1).
- Happened (throwaway home):
  - "Directory for base images, VM disks and SSH host keys of all projects. Needs ~100 GB per VM and must be traversable (x) by the libvirt-qemu user. DEVVM_POOL_DIR [/var/lib/libvirt/images/devvm]:" -> Enter.
  - Public key: in the throwaway home "No public key found ... make one with ssh-keygen -t ed25519"; in the real home it would propose /home/dev/.ssh/id_ed25519.pub -> Enter. (Typed the path in the throwaway run.)
  - "Make VMs agent machines by default? [Y/n]" -> `n`, as the README says ("**Answer `n`** for the first steps described here").
  - "Wrote .../site.env", "dev is in the libvirt group, no sudo needed", "Next: in a git checkout of your project, run: devvm create".
  - It did not stop for packages (all prepared).
- Q1: yes for each question: defaults proposed and the README names the answer for the one where the default is wrong. Q2: yes ("Wrote", "Next:").
- Events:
  - Hidden dependency / decision? The default of the agent-machine question (Y) is the wrong answer for the README's own first path; the README warns. Counted: 1 decision without a default (E; cause: default Y of agent question). The README supplies the answer, so the person is not stuck; I count it because the prompt's proposed answer does not fit the task. (Counting case U1.)
  - Terms in the question, no step needs them (Enter suffices): "base images", "SSH host keys", "traversable (x)", "libvirt-qemu user", "DEVVM_POOL_DIR", "public key". Listed as terms, not counted.
  - On paper (not on this host): with no key, the person would need ssh-keygen: concept "ssh key pair", decision on passphrase (ssh-keygen asks, empty default offered), and the README's warning about ssh-add. Not counted in the real run; noted as on-paper load.

## Step 4: choose the machine's name (13:49)
- Wanted: a machine named with my prefix (the brief's rule; also: the default name `myproject-main` is a name other people's checkouts of a folder called myproject would get too).
- Source: README "What using it looks like": "`devvm use NAME` keeps one machine for a checkout across branches, and `devvm -n NAME ...` addresses any machine by name." Also `devvm --help`: "use [VM|--clear]  set the VM of this checkout, instead of the one named after the branch".
- Commands: `devvm use lt-devvm4a-myproject` (1); `devvm use` (1, to check).
- Happened: "This checkout uses VM lt-devvm4a-myproject / lt-devvm4a-myproject does not exist yet; devvm create creates it". The check: "(set with devvm use; devvm use --clear returns to the branch's VM myproject-main)". `git status` stays clean (the setting is not in the working tree).
- Q1: yes (README line). Q2: yes.
- Events: decision of a name: intrinsic and forced by the test (a real user would take the default myproject-main). Counted 0 (the default fits a real user's task). Note: a real user would not need this step.

## Step 5: devvm create (13:49-13:50)
- Wanted: make the machine.
- Source: README First steps "**2. `devvm create`**, in the checkout of your project."
- Command: `devvm create` (1), Enter for the size (here piped, so devvm said "No terminal to ask: taken as shown").
- Happened: size shown with the source of each value ("cores: 2 (site settings, /home/dev/.config/devvm/site.env)", 4096 MB, 20 GB); "shares .../myproject at /workspaces/myproject, writable"; "serves them as you (virtiofsd 1.13.2, 1 process)"; virt-install lines; "lt-devvm4a-myproject is at ADDRESS-A"; "SSH is up after 1 s. Waiting for cloud-init ..."; "Docker 26.1.5+dfsg1" / "Docker Compose version 2.26.1-4"; "cloud-init done after 54 s"; "Snapshot clean ... created"; "lt-devvm4a-myproject is ready, with snapshot "clean" to return to. Next, depending on the use:" with the next commands. Took about 1 minute (the base image was already in the shared pool; no download seen).
- Q1 yes. Q2 yes (clear "is ready" and next steps).
- Events: none counted. Terms in output no step needs: "virtiofsd", "cloud-init", "vCPUs", "snapshot", "provisioning", "Allocating 'virtinst-...-cloudinit.iso'", "Creating domain...". Not counted.

## Step 6: devvm setup-dev (13:50-13:51)
- Wanted: Claude Code in the machine.
- Source: README "**3. `devvm setup-dev`** copies your git name and email into the machine and installs Claude Code. ... The default is fine for a first machine".
- Command: `devvm setup-dev` (1).
- Happened: about 1 minute; apt output, then Claude Code installer: "✔ Claude Code successfully installed! Version: 2.1.355", then "⚠ Setup notes: ● Native installation exists but ~/.local/bin is not in your PATH. Run: echo 'export PATH=...' >> ~/.bashrc && source ~/.bashrc", then "✅ Installation complete!", "2.1.355 (Claude Code)"; plugins kaizen and mattpocock-skills installed; Node v22.24.0; "Log in on the first start of claude in the VM, or let setup-dev pass a token, see DEVVM_CLAUDE_TOKEN_FILE in the README."; "Next: devvm ssh, then: claude."
- Q1 yes. Q2: mostly yes, but the PATH warning alarms: it tells the person to edit ~/.bashrc, without saying in which machine, and the task turned out not to need it (claude runs in `devvm ssh`, step 7).
- Events:
  - Feedback misleading: 1 (E; cause: Claude Code installer's PATH warning passed through unexplained by devvm). Alarms and means nothing here.
  - Finding, not counted (task does not need a token): "see DEVVM_CLAUDE_TOKEN_FILE in the README" - the README does not contain that name; it is in docs/claude-code.md (checked with grep over README.md and docs/).
  - Terms no step needs: "marketplace", "kaizen", "mattpocock-skills", "OpenSpec", "Node.js", "plugin".

## Step 7: check the end inside the machine (13:51)
- Wanted: (a) files there and changes come back, (b) git status, (c) claude --version, (d) docker compose version.
- Source: README "**4. `devvm ssh`**, then `claude`"; "`devvm ssh` logs in"; help "ssh [CMD...] log in to the VM or run CMD there, both in the workspace". The checks themselves (`git status`, `claude --version`, `docker compose version`) are the task's.
- Command (run as one, since this tester has no terminal; a person would type `devvm ssh` and then the commands): `devvm ssh 'pwd; claude --version; git status; docker compose version; echo lt-devvm4a-change > lt-devvm4a-probe.txt; ls -ln lt-devvm4a-probe.txt'` = 1 devvm ssh + 5 commands inside (6 typed). On the host: `ls -ln lt-devvm4a-probe.txt`, `git status --short` (2).
- Happened: "/workspaces/myproject", "2.1.355 (Claude Code)", "On branch main / nothing to commit, working tree clean", "Docker Compose version 2.26.1-4". The file written in the machine shows on the host with my uid 20335 and gid 1001 (same owner on both sides), and host `git status` shows "?? lt-devvm4a-probe.txt".
- Q1 yes. Q2 yes.
- Events: none. Ends (a)-(d) reached. (d) was also announced by create's output.

## Step 8: from the host, what is running that is mine (13:52)
- Source: README "What using it looks like": "devvm ls # every machine on this workstation; * marks this checkout's" / "devvm status # state, size, shared folders and snapshots of this one".
- Commands: `devvm ls`, `devvm status` (2).
- Happened: ls: "* lt-devvm4a-myproject  libvirt  running  ADDRESS-A  4.1G  clean" (no other machine listed at that moment). status: state, IP, size, workspace, "Share: ... (writable), served as you, running (pid NNN)", snapshot clean.
- Q1 yes. Q2 yes: the helper process that serves the folder is named too, so "what runs that is mine" is answered in one place.
- Events: something of others in reach: noted, not counted (README: ls shows "other users' virtual machines among them", marks mine with `*`, commands act on mine unless `-n`).

## Step 9: stop, start, back in (13:52)
- Source: README: "devvm stop # shut it down", "devvm start # boot it again and wait until it can be logged in to".
- Commands: `devvm stop`, `devvm ls`, `devvm start`, `devvm ssh` + `cat lt-devvm4a-probe.txt`, `claude --version`, `rm lt-devvm4a-probe.txt` (7).
- Happened: "Shutting down ... is shut off"; ls "shut off"; "Started ..., waiting for SSH ... is up, at ADDRESS-A"; inside the probe file and Claude Code 2.1.355 are still there; probe removed from inside, gone on the host.
- Q1 yes. Q2 yes. Events: none.

## Step 10: remove (13:52)
- How I know it is mine: `devvm ls` marks it with `*`, name has my prefix, made at 13:49 by my `create`; destroy acts on this checkout's machine and names it in its question.
- Source: README "devvm destroy # remove the machine with its disk and snapshots; asks first".
- Commands: `devvm destroy` (asks "Remove VM lt-devvm4a-myproject with disk /var/lib/libvirt/images/devvm/lt-devvm4a-myproject.qcow2 and all snapshots?"; here without terminal, so `destroy -y`), `devvm ls`, `devvm use --clear` (from `devvm use`'s own output: "devvm use --clear returns to the branch's VM myproject-main"), `devvm use` (4; destroy+answer counted 1).
- Happened: "Destroyed lt-devvm4a-myproject: the disk and 1 snapshot(s) are removed". Nothing said about what was kept.
- Q1 yes. Q2: partly: destroy does not say that it kept files (the README's "Left behind" paragraph says so, at line 334, after "Getting it running"; the person learns `destroy` at line 161).
- Events:
  - Left behind 1 (E; cause: destroy keeps per-machine files in the shared pool folder): host key pair `lt-devvm4a-myproject.hostkey(.pub)` in /var/lib/libvirt/images/devvm; documented in README "Left behind" ("keeps ... the identity key of an ordinary machine"), but no command lists or removes it (prune: base images only, per help).
  - Left behind 1 (E; same cause): `lt-devvm4a-myproject.create.lock`, `.snapshots.lock` in the same folder, documented nowhere I read.
  - Something of others in reach 1 (E; same cause): removing these by hand means `rm` in a folder that holds about 200 files of other machines and other people's tests (host keys, locks); I had to tell mine apart by name and time.
  - Irreversible step 1 (E; same cause): that `rm` by hand has no undo and could take what is not mine.
  - Finding: README says nothing on removing devvm itself (the link, the clone); install.sh's line ("links the devvm command into ~/.local/bin") is enough for a shell user to `rm` the link. Not counted.

## Step 11: clean-up check (13:52-13:53)
- Removed by hand: the four lt-devvm4a-myproject.* files in /var/lib/libvirt/images/devvm (mine: my prefix, created 13:48/13:52, owner my user); the link ~/.local/bin/devvm (made by install.sh at 13:48, points into SCRATCH); SCRATCH/lt-devvm4a-fakehome (made by me). Commands: ls, rm, readlink+rm (3).
- Checked, all zero matches for lt-devvm4a: libvirt domains (`virsh list --all`), libvirt volumes in pool default, files in the pool folder, podman containers and images, docker containers, images, volumes, networks; ~/.ssh/known_hosts (no match); virtiofsd processes for SCRATCH (none); ~/.config/devvm/site.env unchanged (content compared, mtime 12-09); myproject `git status` clean; ~/.local/bin/devvm gone. Base images in the pool date from 12-12/12-14: not mine, left alone.
- No sudo used in the whole run.

End: 13:53 UTC. Commands run about 6 minutes; with reading and writing about 20 minutes.

## Counting cases where the rules were unclear
- U1: a prompt whose proposed answer (agent machines, `[Y/n]`) is wrong for the task, while the text the person follows names the right answer in bold. Counted as a decision without a default; could also be read as "default given by the text". 
- U2: a step the test forced (naming the machine with a prefix) that a real user would not take: counted intrinsic, apart.
- U3: the default shared writable checkout lets a program in the machine change git hooks that run on the host; the README warns (line 320), after the steps. The rule says count "the decision it leaves them with", but the task requires the shared folder, so the decision has a default that fits: counted 0, noted.
- U4: one cause (destroy keeps per-machine files in a shared folder) gives left behind x2, others in reach, irreversible. Counted each, as the rules say; whether the lock files and the host key are one "thing" or two is unclear (counted 2: one documented, one not).
- U5: setup was run for real but in a throwaway home: neither "on paper" nor the real path. Labelled "real run, throwaway home".
- U6: an alarming third-party message (Claude Code installer's PATH warning) passed through by the tool: counted against the tool (extraneous).
