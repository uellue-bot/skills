# devvm, following the third version's README (why-d acbbb82), a newcomer's profile

Tester: Opus, 2026-12-18, brief `brief-tester.md`, the third version of the counting rules; the profile knows a shell, sudo, git and Claude Code, and ssh keys, Docker and virtual machines only as words. The tester's final report, word for word; not reviewed by a person.

## Load test: devvm (prefix `lt-devvm4a`). The task was reached, and the level is **moderate**.

The run was real: one virtual machine, the default backend libvirt, the README's first path. I followed the README in order. All four end conditions were met. I stopped the machine, started it, logged in again and removed it. Nothing of mine is left.

As the brief asked, I wrote no `report.md`; the full report is this message. The log is at `/tmp/claude-20335/-opt-werkstatt-claude-home/eda6c222-d877-4050-b81e-884a4e04d069/scratchpad/load4/devvm-a/log.md`.

**Profile (from the brief, with the caller's change).**
- A research software engineer who knows a shell, `sudo`, git and Claude Code as a user.
- Knows ssh keys, Docker and virtual machines only as words.
- Wants the agent isolated from the workstation.
- An administrator prepared the workstation; this is not counted. libvirt, Podman and Docker were installed, the user was in the groups `libvirt` and `docker`, and `~/.config/devvm/site.env` already existed (2 cores, 4096 MB, 20 GB). The base image was already in the shared folder for disks, so nothing was downloaded.

**What I did differently from the README.**
- **No clone.** I used the existing clone in place of `~/.local/share/devvm` and ran its `install.sh`. `~/.local/bin/devvm` did not exist before, so the link was made, and I removed it at the end.
- **`devvm setup` in a throwaway home.** I ran it with `HOME=<SCRATCH>/lt-devvm4a-fakehome` so that it could not write the real `site.env`. This gave the real questions; I labelled it "real run, throwaway home". With the real home it would have proposed `~/.ssh/id_ed25519.pub` as the key.
- **The machine's name.** I set it with `devvm use lt-devvm4a-myproject`, which the README offers. A real user would keep the default, `myproject-main`.
- **No terminal.** I sent the shell commands through `devvm ssh '...'` and used `destroy -y`, so the size question and destroy's question were not shown to me interactively. The run took about 6 minutes of commands and about 20 minutes with reading and logging.

**Steps reached (all of them).**
- `install.sh`, then `devvm setup` and `devvm use`.
- `devvm create`: about 1 minute. It printed "is ready", and also printed the Docker and Docker Compose versions.
- `devvm setup-dev`: about 1 minute.
- Inside the machine:
  - (a) `/workspaces/myproject` is the checkout. A file written in the machine showed up on the host with my uid and gid, and the host's `git status` listed it.
  - (b) `git status` works.
  - (c) `claude --version` printed "2.1.355 (Claude Code)".
  - (d) `docker compose version` printed "Docker Compose version 2.26.1-4".
- `devvm ls` and `devvm status` showed what runs, including the helper process that serves the folder, with its pid.
- `devvm stop`, `devvm start` and `devvm ssh` worked, and the file and Claude Code were still there.
- `devvm destroy` and `devvm use --clear` ran, then I removed the leftovers by hand.
- Not reached: nothing.

### Indicator table (task: from installation to removal; extraneous in brackets)

| Indicator | Count | Events (step: cause) |
|---|---|---|
| Decision without a default | 1 [1] | `devvm setup`: the question "Make VMs agent machines by default? [Y/n]" proposes Y, which is wrong for the README's first path. The README says in bold to answer `n`. |
| Concept the step needs | 0 [0] | None. On paper only: without an existing key, `ssh-keygen`, the passphrase and `ssh-add` would be concepts the profile lacks. |
| Lookup | 0 [0] | None. Everything came from the README in order and from devvm's output. `devvm use --clear` came from `devvm use`'s own output. |
| Value to carry | 0 [0] | None. |
| Hidden dependency | 0 [0] | None. The sizes from `site.env` differ from the README's 8/16/80, but `create` names where each value comes from. |
| Feedback missing or misleading | 1 [1] | `setup-dev`: the Claude Code installer's warning "~/.local/bin is not in your PATH. Run: echo ... >> ~/.bashrc" is passed through unexplained, and `claude` works anyway. |
| Recovery | 0 [0] | None. |
| Irreversible step | 1 [1] | Clean-up: a hand `rm` of the leftover files in the shared folder for disks, with no undo. Cause: destroy keeps files of each machine. |
| Something of others in reach | 1 [1] | Same `rm`: the folder `/var/lib/libvirt/images/devvm` holds about 200 files of other machines and users. Also noted, not counted: `devvm ls` lists other users' machines, but marks mine with `*` and acts on mine. |
| Goal undone | 0 [0] | Not counted, only noted: a writable shared checkout lets the machine change git hooks that then run on the host. The README warns at line 320, after the steps, and the task needs the shared folder. |
| Left behind | 2 [2] | Destroy: the host key pair `lt-devvm4a-myproject.hostkey(.pub)` is documented under "Left behind", but no command lists or removes it. The files `lt-devvm4a-myproject.create.lock` and `.snapshots.lock` are documented nowhere I read. Destroy's own message says only "the disk and 1 snapshot(s) are removed". |
| Intrinsic, apart | 1 | Choosing the machine's name, forced by the test. |

Causes: 3. Destroy keeps per-machine files in a shared folder (4 events), the agent-machine question has the wrong default (1), and the installer's warning is passed through (1).

**Plain numbers.**
- Commands typed: about 27, including 6 inside the machine; the clone would add 1.
- `sudo`: 0.
- Documents opened: 1, the README (plus `devvm --help`, which I opened only to check that `setup` writes `site.env`).
- The section the task needs ("Getting it running") starts at line 181 of 364. It is one link away from line 25.

**Level (soft scale, extraneous events only): moderate.** Nothing counts towards heavy: no lookup outside devvm's own help and documentation, no missing concept, no recovery, no goal undone. It is moderate because of the decision without a default, something of others in reach and the two things left behind. The scale rests on few runs; the level and the kinds of event carry more weight than the single counts.

### The five most costly events
- **1** Destroy keeps the host key pair and the lock files in the shared folder for disks. The person has to find them and remove them with `rm` among about 200 files of others, with no undo. That one cause gives 4 events.
- **2** The agent-machine question proposes Y. A reader who presses Enter makes `create` stop and name `--no-agent`, which would be a recovery.
- **3** The Claude Code installer's PATH warning after `setup-dev` looks like a fault and tells the person to edit `~/.bashrc` without saying in which machine. It is not needed.
- **4** `destroy` does not say what it kept; that is only in the README at line 334, far from line 161 where the person learns `destroy`.
- **5** The text and the output disagree in two places (findings, not counted):
  - The README says `install.sh` ends with `Next: devvm setup`, but it did not print that here.
  - `setup-dev` says "see DEVVM_CLAUDE_TOKEN_FILE in the README", but that name is only in `docs/claude-code.md`.

### Questions this way made me answer that I had not expected
- **Folder for the disks?** Enter took the proposed one.
- **Which public key?** Enter took the proposed one. Without a key, `ssh-keygen` would be needed.
- **Agent machines by default?** `n`, because the README says so in bold.
- **Which name for the machine?** `devvm use`, forced by the test.
- **Which size?** Enter took the values shown, which came from `site.env`.
- **Install all of `setup-dev` or only `--parts git,claude`?** The default, because the README says it "is fine".
- **How to get rid of devvm itself?** The README has no uninstall text, so I removed the link with `rm`.

### Where the profile would not understand a sentence, or why a command is shown
I read "the first two sections" as the opening (lines 1–31) and "Why devvm" (lines 33–122).
- **L7–9** "with what could do more damage than one is willing to absorb kept out of reach": it is unclear what is kept out.
- **L16–17** The sizes 8 cores, 16 GB and 80 GB: the person cannot tell whether the workstation can afford them. On this host the machine got 2/4/20 instead.
- **L27–31** The three commands are shown without `devvm setup`. The reader does not know that `setup` must come first, or why `claude` appears only in a comment.
- **L39–42** "a container described by a configuration file in the project", and "with Docker, among the containers of everyone on the workstation": the person does not know why other people's containers matter.
- **L48–49** "A container is at first no machine to log in to: it ends with the program started in it, and who owns the files it writes has to be arranged": not understood.
- **L59** "a dated build, checked against its recorded checksum" and "the distribution's own image": the word "image" is unknown.
- **L61** "with the key named once in `devvm setup`. The machine's identity is made on the workstation before the first connection, and every connection checks it": this needs ssh keys and host keys, which the profile lacks.
- **L62** "files end up with another owner" and "the same user and group id": it is unclear why this matters. "`devvm push` and `devvm fetch`": it is unclear when one would want them.
- **L64** "other users' virtual machines among them": why would my list show other people's machines? Nothing explains it.
- **L66** The Ubuntu 24.04 sentence ("cannot record a running machine that has a shared folder ... with the machine off") is not understood. "Snapshot" is used here but only defined at line 149.
- **L83** "a GPU passed in": the person does not know why it is mentioned.
- **L92–100** "loaded keys (agent forwarding)", "graphical display (X11)", `-X`/`-Y`, "a `ForwardAgent` line of the ssh configuration that names an agent socket", "`devvm ssh -A`": the whole bullet is out of reach for this profile.
- **L101–104** "a linked git worktree ... the main repository's git directory": mostly understood.
- **L107–115** "Root in a virtual machine is not root on the workstation's files, where ... `virtiofsd` ... 1.13 or later; Ubuntu 22.04 and 24.04 have an older one": the person cannot tell whether this concerns them or how to check. It is also not said why files owned by the administrator are a danger.
- **L116–119** "Where the administrator inside a container would be the administrator of the workstation (the usual Docker installation)": the person cannot tell whether their Docker is "usual", or what "the unshared way" is at that point.
- In the next section ("What using it looks like"), also unclear: the leading colon in `devvm cp :report.md`, and the `IP` column with values such as `127.0.0.1:40613`.

### Where the counting rules were unclear
- **U1** A question whose proposed answer is wrong while the text names the right one: I counted a decision without a default.
- **U2** A step only the test forced (the name): I counted it intrinsic, apart.
- **U3** The README warns about the writable shared checkout and git hooks, but the task needs that folder: I counted no goal undone and no decision, only a note.
- **U4** One cause giving 4 events: I counted each, as the rules say. Whether the host key and the lock files are one thing left behind or two is unclear; I counted two (one documented, one not).
- **U5** `setup` was run for real in a throwaway home, which is neither "on paper" nor the real path: I gave it its own label.
- **U6** A third-party installer's alarming message passed through by devvm: I counted it against devvm.

### Left behind: nothing
- **Removed by hand:** the four `lt-devvm4a-myproject.*` files in `/var/lib/libvirt/images/devvm` (my prefix, made at 13:48 and 13:52 by my run, owned by my user), the link `~/.local/bin/devvm`, and the throwaway home in SCRATCH.
- **Checked, zero matches for `lt-devvm4a`:** libvirt domains and volumes, the folder for disks, Podman containers and images, Docker containers, images, volumes and networks, and `~/.ssh/known_hosts`.
- **Also checked:** no `virtiofsd` process for SCRATCH; `~/.config/devvm/site.env` unchanged (content compared, mtime 12-09); `myproject` `git status` clean.
- **Not touched:** the base images in the folder for disks are dated 12-12 and 12-14 and are not mine.
- The machine's private IP address appears in the log only as ADDRESS-A.
