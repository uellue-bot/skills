# Log: lt-devvm2 (devvm, from its README)

Start 12:13:47 UTC, 2026-12-18. Before the start: `~/.local/bin/devvm` did not exist; `~/.config/devvm/site.env` and `trusted-definitions` existed (prepared by the administrator, not counted, not changed).

Profile: research software engineer; knows git, Python, shell, ssh; a few `docker run`; never set up a VM; libvirt, cloud-init, virtiofs, bridge, subuid, user namespace unknown.
Prepared by the administrator, not counted: libvirt, Podman, Docker installed; groups `libvirt`, `docker`; `~/.config/devvm/site.env` (pool, SSH key, size 2 cores / 4096 MB / 20 GB); the Debian base image was already in the pool (create downloaded nothing).
No terminal in this run: where a person types `devvm ssh` and works in the shell, I ran `devvm ssh 'CMD'` (README l.218); where devvm asks at a terminal, it took the shown values or I passed `-y` (README l.175). Neither is counted as an event.
Sources: README = <SCRATCH>/devvm/README.md (1236 lines), read in order to l.440, then the section the intro links to (l.979-1083). Q1 = will they know what to do; Q2 = will they know it worked.

## Step 1: get devvm (12:14)
- Source, at hand, README l.64-70: "devvm runs from a git clone; `install.sh` links the `devvm` command into `~/.local/bin`: git clone https://github.com/modama-rdm/devvm ~/.local/share/devvm / ~/.local/share/devvm/install.sh / devvm setup"
- Commands: `git clone https://github.com/modama-rdm/devvm` (into <SCRATCH>, by the brief, instead of ~/.local/share/devvm); `<SCRATCH>/devvm/install.sh`
- Output: `Linked /home/dev/.local/bin/devvm -> <SCRATCH>/devvm/devvm (v0.0.2-55-gf9c3479)`. `devvm --version` answers. ~/.local/bin was already on the PATH (README l.73 warns that a first install needs a new login).
- Q1 yes. Q2 yes. Events: none.

## Step 2: `devvm setup` (on paper, not run: site.env exists and must not change)
- Source, at hand, README l.70 and l.99-111: "Create it once: `devvm setup`, which also asks whether VMs are agent machines by default (`DEVVM_AGENT_DEFAULT`) and, if so, the login of the account they work as"; l.95-97: pool folder (`DEVVM_POOL_DIR`) and SSH public key (`DEVVM_SSH_PUBKEY_FILE`); l.107: "Setup needs a public key: without one in `~/.ssh` ... make one with `ssh-keygen -t ed25519`".
- What it would ask, from the README only: the pool folder (l.129: "about 100 GB of free space per VM, must be writable by you and traversable by the `libvirt-qemu` user"), the public key, whether VMs are agent machines by default, the account. The README says it "offers the values in the file" on a second run; what it offers on a first run the README does not say.
- Q1 no, on paper: "agent machine" is not explained before l.816 ("Agent machines"); a person who came for an AI agent may well say yes, and the help (create --agent: "it shares nothing") shows that this would end (a). Q2 unknown.
- Events ON PAPER (not in the real-run table): lookup 1 (product documentation, section "Agent machines", for the question about agent machines), extraneous; decision without a default: not known without seeing the prompts.

## Step 3: name the machine (12:14)
- The brief wants the prefix lt-devvm2; the default name would be `myproject-main` (README l.383).
- Source, at hand, README l.416-417: "For a VM meant to live long from the start, give it a name that is not a branch: `devvm use myproject-dev`, then `devvm create`."
- Command (in <SCRATCH>/myproject): `devvm use lt-devvm2-myproject`
- Output: "This checkout uses VM lt-devvm2-myproject / lt-devvm2-myproject does not exist yet; devvm create creates it"
- Q1 yes (but the line is at l.416 of the README, 250 lines after "Usage"). Q2 yes.
- Events: decision without a default 1, intrinsic to this test (the name; devvm has a default, the brief forbids it).

## Step 4: create (12:14:33 to 12:16:35, 2 min)
- Source, at hand, README l.171: "devvm create # download and verify the base image, create and boot the VM, wait for cloud-init and the project's provisioning, snapshot "clean""
- Command: `devvm create`
- Output (whole in <SCRATCH>/create.out): size with the origin of each value ("cores: 2 (site settings, ...)"), "No terminal to ask: taken as shown"; "shares <SCRATCH>/myproject at /workspaces/myproject, writable / serves them as you"; "lt-devvm2-myproject is at ADDRESS-A"; "Docker 26.1.5 / Docker Compose version 2.26.1-4 / cloud-init done after 86 s / Snapshot clean ... created"; then "Next ... devvm setup-dev ... devvm ssh  log in, then: claude".
- At a terminal: three size questions, each with the value offered (Enter), and one y. Defaults fit: not counted.
- Q1 yes. Q2 yes: it says what it waits for, how long, and what comes next.
- Events: none. Terms not needed: cloud-init, virtiofsd, snapshot "clean".

## Step 5: Claude Code (12:16:40 to 12:17:58)
- Source, at hand, create's output: "devvm setup-dev  git identity from the host, install Claude Code"; also README l.985.
- Command: `devvm setup-dev`
- Output (466 lines, in <SCRATCH>/setup-dev.out): first line "setup-dev installs: git, screenshots, claude, kaizen, mattpocock, openspec (the default)"; package noise; "2.1.352 (Claude Code)"; two plugin marketplaces and plugins installed; Node v22.24.0; openspec 2.4.1; "Next: devvm ssh, then: claude."
- Q1 yes. Q2 yes (the version is printed; the end names the next step).
- Events: none. Noted, not counted: the default also installs two plugins, Node.js, OpenSpec and screenshot tools, which the task did not ask for; all inside the VM, the first line says so, `--parts` (README l.1012) narrows it.

## Step 6: in the machine (12:18)
- Source, at hand, create's and setup-dev's output: "devvm ssh  log in, then: claude"; README l.218 for `devvm ssh CMD`.
- Command: `devvm ssh`, there: `git status`, `claude --version`, `docker compose version`, `echo ... > lt-devvm2-probe.txt`, `exit`; on the host `cat <SCRATCH>/myproject/lt-devvm2-probe.txt` (run as one `devvm ssh '...'`).
- Output: pwd /workspaces/myproject, user dev, host lt-devvm2-myproject; "On branch main / nothing to commit, working tree clean"; "2.1.352 (Claude Code)"; "Docker Compose version 2.26.1-4"; the file is on the host with the text written in the VM, owner dev.
- (a) reached, (b) reached, (c) reached, (d) reached. Claude was not logged in to.
- Q1 yes. Q2 yes. Events: none.
- Noted: README l.283-301 (at hand) says the writable shared checkout lets code in the VM reach the host (git hooks, `.devvm/config.env`) and names the way without sharing. The task asks for the shared files, and the text says it: no "goal undone" counted.

## Step 7: what is running that is mine (12:18)
- Source, at hand, README l.170: "devvm ls # every machine on this host; * marks the one of this checkout"
- Command: `devvm ls` (and `devvm status`, README l.202)
- Output: "* lt-devvm2-myproject  libvirt  running  ADDRESS-A  4.0G  clean" and a second line "lt-libvirt2  libvirt  running" (another tester's machine).
- Q1 yes. Q2 yes.
- Events: something of others in reach: 0 counted, see the unclear cases (the list shows a machine that is not mine; `*` marks mine and every command acts on mine unless I pass `-n`).

## Step 8: stop, start, back in (12:18:11 to 12:18:35)
- Source, at hand, README l.195: "`start` boots a stopped VM and waits until SSH answers; `stop` shuts it down and waits until it is off."
- Mine because: `devvm use` says "This checkout uses VM lt-devvm2-myproject", the name I gave, `*` in `devvm ls`.
- Commands: `devvm stop` ("Shutting down ... / lt-devvm2-myproject is shut off"), `devvm ls` (shut off), `devvm start` ("Started ..., waiting for SSH ... / is up, at ADDRESS-A"), `devvm ssh` (probe file, claude 2.1.352, compose 2.26.1-4 all still there).
- Q1 yes. Q2 yes. Events: none.

## Step 9: remove the machine (12:18)
- Source, at hand, README l.175: "devvm destroy # remove VM, disk and snapshots; asks first, -y in scripts"
- Mine because: as in step 8; the question names it: "Remove VM lt-devvm2-myproject with disk /var/lib/libvirt/images/devvm/lt-devvm2-myproject.qcow2 and all snapshots?"
- Command: `devvm destroy` (without a terminal: "no terminal to confirm; use destroy -y", then `devvm destroy -y`)
- Output: "Destroyed lt-devvm2-myproject: the disk and 1 snapshot(s) are removed"; `devvm ls` no longer lists it.
- Q1 yes. Q2 no, see step 10: the message reads as complete, and four files stay.
- Events: irreversible step 1, intrinsic (removing is the task; devvm asks and names what goes).

## Step 10: the rest (12:18 to 12:19)
- `.git/devvm-vm` in my checkout (from step 3). Source, at hand, README l.418: "`devvm use --clear` returns to the one named after the branch". Command: `devvm use --clear`; the file is gone. No event.
- My probe file: `rm <SCRATCH>/myproject/lt-devvm2-probe.txt`; `git status` clean.
- In the pool, after destroy: `lt-devvm2-myproject.create.lock`, `.hostkey` (a private key), `.hostkey.pub`, `.snapshots.lock`. Nothing said so; `devvm ls`, `status` and `prune` (README l.157: "deletes downloaded images") do not show or remove them. Found by listing the folder that destroy's question named; README l.386 mentions "the SSH host key file" keyed on the name, nowhere that it stays. Mine because: the four names start with my machine's name and carry today's 12:14 and 12:18. Command: `rm` with the four full paths. Shared files there (`shares.lock`, `virt-install.lock`, `base/`) left alone.
  Events, cause "destroy keeps the machine's lock and host key files": left behind 1 (extraneous); feedback missing 1 at step 9 (extraneous); lookup 1 (product: destroy's own question and README l.386; see unclear cases) (extraneous).
- The `devvm` command itself: the README names no way to uninstall. Looked in the product's help: `devvm` (command list: nothing), `<SCRATCH>/devvm/install.sh --help`: it did not print help, it ran the install again ("Already up to date. / Linked ..."). Removed by what the install had printed ("Linked /home/dev/.local/bin/devvm -> ..."): `rm /home/dev/.local/bin/devvm`. Mine because: it did not exist at the start, and `readlink` shows my clone in <SCRATCH>.
  Events, cause "no uninstall documented": lookup 1 (product help, nothing found; done from general shell knowledge) (extraneous); feedback misleading 1 (`install.sh --help` installs) (extraneous).

## Final check (12:19:16), not part of the counted task
- `ls /var/lib/libvirt/images/devvm | grep lt-devvm2`: nothing. `virsh -c qemu:///system list --all --name`: only lt-libvirt2 (not mine). No virtiofsd or qemu process with my name. `docker ps -a`, `podman ps -a`, `docker images`, `docker volume ls`, `docker network ls`: nothing with lt-devvm2. `find /home/dev /var/lib/libvirt /etc /var/tmp -name '*lt-devvm2*'`: nothing. `~/.config/devvm`: both files with their old dates. No `~/.ssh/known_hosts` entry (devvm keeps its own).
- One trace: `virsh vol-list devvm` still names six `lt-devvm2-myproject.*` entries. The files do not exist; it is libvirt's remembered listing of the shared pool `devvm`, which a refresh of that pool clears. Not refreshed by me: the pool is shared.
- One use of `sudo` (`sudo -n true`, a no-op, by mistake in the check); none in the task.
- Left in <SCRATCH>: the clone `devvm/`, `myproject/` (clean), `create.out`, `setup-dev.out`, this log.
- Mistake in the check, without effect: I typed `devvm prune --help`; it answered "prune takes no arguments, got: --help" and did nothing.
End 12:19:16. About 6 minutes at the machine, of which 3.5 waiting for create and setup-dev.
