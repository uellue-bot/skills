# devvm, following the README of the full run at the skill's reviewed state (why-e 0d140a9), a newcomer's profile

Derived by an agent, 2026-12-22; not a source. Tester: Opus, brief `brief-tester.md` with a newcomer's profile (knows a shell, sudo, git and Claude Code; ssh keys, Docker and virtual machines only as words). The tester's final report, word for word; not reviewed by a person.

## How the devvm run went (way `e`)

The harness would not let me write report.md, so the whole report is below. The log is at /tmp/claude-20335/-opt-werkstatt-claude-home/eda6c222-d877-4050-b81e-884a4e04d069/scratchpad/load5/devvm-e/log.md. Below, SCRATCH stands for /tmp/claude-20335/-opt-werkstatt-claude-home/eda6c222-d877-4050-b81e-884a4e04d069/scratchpad/load5/devvm-e. Nobody has reviewed this report.

**Result:** every end point of the task was reached on the real host by following the README's "A first machine" section in order. The level is **moderate**. I read none of devvm's code and looked nothing up outside the README and `devvm help`. Nothing of mine is left that I could remove; one exception is listed under "Left behind".

### Profile
- **Who:** someone who uses Claude Code every day on a Linux workstation.
- **Knows:** a shell, sudo and git as a user.
- **Knows only as words:** ssh keys, Docker, containers and VMs. Has never made a key on purpose, never run `docker`, never set up a VM.
- **Wants:** is uneasy about what the agent can reach in their account.
- **Source:** the profile comes from the brief; there is no stakeholder record.

**Prepared beforehand, not counted:**
- A Debian 13 host with qemu, libvirt and virtiofsd installed.
- The user is already in the `libvirt` group.
- `~/.ssh/id_ed25519` exists.
- `~/.config/devvm/site.env` exists from an earlier use (2 vCPU, 4 GB, 20 GB).
- devvm is cloned at SCRATCH/devvm.
- The Debian image is already in the pool, so `create` did not download anything.

### Steps
- **S0** Read the README up to the first heading.
- **S1** `ls /dev/kvm`
- **S2** `apt install` and `usermod`
- **S3** `install.sh`, then `groups` and `devvm version`
- **S4** `devvm setup`: Enter, Enter, then `n` for the agent question, as README l.147 says. `cmp` shows site.env is unchanged.
- **S5** Naming: `devvm ls`, then `devvm use lt-e-myproject`.
- **S6** `devvm create`: Enter for every size value; it took 73 s.
- **S7** `devvm setup-dev --parts git,claude`, then `devvm snapshot dev`.
- **S8** `devvm ssh`: lands in `/workspaces/myproject`. `git status` works. `claude --version` prints 2.1.355. `docker compose version` prints 2.26.1-4. A file written inside appeared on the host.
- **S9** On the host: `devvm ls` marks my machine with `*`. Then `stop`, `start` and `ssh` back in.
- **S10** `devvm destroy`, then removing by hand what destroy left.

Not reached: none.

### Indicator table (real run; extraneous counts in brackets)

| Indicator | Count | Events (step, cause) |
|---|---|---|
| Decision without a default | 2 [0] | S5: the machine name on a shared host (the test's prefix rule). S8: keep the shared checkout writable despite the git-hook warning at README l.217-219 (the task needs the files shared). |
| Concept the step needs | 0 [0] | Only on paper; see "SSH key" below. |
| Lookup | 1 [0] | S5: how to name the machine. Found in the README at l.326 (`-n NAME`) and l.349 (`devvm use NAME`), not in the first steps (intrinsic). |
| Value to carry | 0 [0] | |
| Hidden dependency | 0 [0] | |
| Feedback missing or misleading | 1 [1] | S7: the Claude Code installer's note "~/.local/bin is not in your PATH. Run: echo … >> ~/.bashrc" is passed through. It is not needed, and this person cannot tell that it means the VM's `~/.bashrc`, not the workstation's (cause C3). |
| Recovery | 0 [0] | |
| Irreversible step | 0 [0] | `destroy` asks first, names the disk and acts only on my machine. |
| Something of others in reach | 1 [1] | S10: removing destroy's leftovers by hand among about 250 files of other users and runs in `/var/lib/libvirt/images/devvm`. Nothing but the name tells mine apart (C5, C6). Noted, not counted: `devvm prune` acts on the shared image pool, and the default name `<repo>-<branch>` is the same for two users of one host. |
| Goal undone | 0 [0] | The warnings at l.217-219 and l.297-304 are noted. |
| Left behind | 3 [3] | S10, three causes. C5: the host key pair `lt-e-myproject.hostkey` and `.hostkey.pub`; the README documents that destroy keeps it (l.75-77), but no command removes it. C6: `lt-e-myproject.create.lock` and `.snapshots.lock`, which nothing mentions. C7: 13 lines in `~/.cache/virt-manager/virt-install.log`. |

That is 5 extraneous events from 4 causes (C3, C5, C6, C7).

**Plain numbers:**
- About 24 commands typed on the host and 7 in the VM.
- sudo used twice: `apt install` and `usermod`.
- One document needed: the README. I also opened `devvm help` out of caution; the steps did not need it.
- The section the task needs starts at README l.88 of 420, after a dense comparison table of 11 rows. The naming help is at l.326 and l.349.

**SSH key, on paper only:** a person without an SSH key meets l.91-92 ("an SSH key (`ssh-keygen -t ed25519` makes one)") and l.146 ("the public key"). That is a concept the step needs. They also have to decide whether they already have a key; the README does not say how to check or what happens if `ssh-keygen` meets an existing key. That would make the level heavy.

### Level
**Moderate**: something of others in reach, and things left behind. There was no outside lookup, no needed concept, no recovery and no goal undone. It would be **heavy** on a host without an SSH key (on paper). The scale rests on little evidence: earlier runs agreed on levels between testers, but single counts differed up to threefold.

### Five most costly events
- **1** Destroy leaves the host key pair and two lock files in the shared pool. No command removes them, so the person has to find their own files among about 250 others and delete them by hand (C5, C6).
- **2** The Claude installer's PATH note in setup-dev invites editing `~/.bashrc`, which a user may do on the workstation; it is not needed (C3).
- **3** virt-install adds lines about the machine to a shared log in `~/.cache` that nothing mentions (C7).
- **4** The default machine name `<repo>-<branch>` collides between users of one host, and the first steps don't say so. Avoiding it needs `devvm use`, found only at l.349 (intrinsic here).
- **5** The SSH key is assumed (l.91, l.146) without saying how to tell whether one exists. This only shows on paper, because this host already had a key.

### Questions this way asked that I had not expected
- **Which machine name on a shared host?** `devvm use lt-e-myproject`.
- **Agent machine by default?** `n`, as README l.147 says, against the tool's first-run default.
- **Size?** Kept the offered values with Enter.
- **Which setup-dev parts?** `--parts git,claude`, from README l.201.
- **Take the "dev" snapshot?** Yes.
- **Run the installer's PATH line?** No.
- **Run `devvm prune`?** No: nothing was downloaded, and it acts on the shared pool.
- **What did destroy leave, and is it mine?** I compared the pool with a listing taken before the run.

### Time and commands
- About 30 minutes of work; the commands ran from 16:51 to 16:56 UTC.
- About 31 commands typed.
- Machine times: create 73 s, setup-dev 19 s, stop 5 s, start 20 s, destroy 5 s.

### Where the counting rules were unclear
- **Prepared prerequisites:** the SSH key hides a concept this person lacks. I counted it on paper only.
- **The test's naming rule:** I counted the naming step as intrinsic, but the name collision it avoids is real on a shared host.
- **Documented leftovers:** the host key is in the README, yet no command removes it. I counted it as left behind.
- **Lines added to a shared log:** I counted them as left behind, but they cannot be removed without touching others' lines.
- **Third-party messages:** the Claude installer's message, passed through by the tool, I counted as extraneous to this way.
- **One cause, two indicators:** the leftovers in a shared folder gave both "left behind" and "others in reach". I counted both.
- **My own detour:** `install.sh --help` installed at once instead of printing help. It is outside the task's steps, so I did not count it and report it as a finding.

### The README, read as this person
**Sentences not understood:**
- l.22-25: SSH agent forwarding.
- l.43: "an editor that opens a container may pass the user's keys along".
- l.44: "a container with all privileges … can become root".
- l.46: key fingerprint, and "checks by a key devvm made".
- l.48: the whole row about root and shared folders.
- l.57-63: agent, X11 and local-command forwarding, `-A`.
- l.66-67: "maps the container's users".
- l.147-152: agent machines, and why Enter means yes.
- l.186-189: the Ubuntu 24.04 snapshot case.
- l.257-261: subuid, kernel, daemon, userns-remap.
- l.305-310: NAT, FORWARD policy.
- l.314-319: older virtiofsd, setuid-root, device file.

**Terms used without explanation:**
- SSH agent (l.24), X11 (l.58), fingerprint (l.46).
- snapshot (l.49; only explained by use at l.170), checksum (l.50), token file (l.51), Rocky (l.78).
- KVM (l.93) and libvirt (l.107), each with only a one-line gloss.
- virtiofsd (l.108; glossed only at l.314).
- Podman (l.5, l.114), rootless (l.114; glossed at l.251).
- public key (l.146), cloud image and sha256 (l.290), git hook (l.218).
- kernel and daemon (l.256-258), `/etc/subuid` (l.257), userns-remap (l.261).
- NAT and FORWARD policy (l.305-307), setuid-root (l.317), the `DEVVM_*` settings (l.60, l.365).

**Commands shown without what they do for the person:**
- l.92 `ssh-keygen -t ed25519`: nothing on what to do if a key already exists.
- l.189 `devvm stop`, `devvm snapshot clean`, `devvm start`: given only as a workaround.

**Would this person try devvm after the text before the first `## ` heading?** Yes: l.10-12 describes them exactly, and l.31 points to the first steps.

### Other findings
- `install.sh --help` installs instead of printing help, so a cautious user cannot look before it acts.
- The setup question about the pool says "must be traversable (x) by the libvirt-qemu user". This person would not understand it; Enter was enough.

### Left behind
**What I removed, and how I know it was mine:**
- The four `lt-e-myproject.*` files in the pool: my prefix, timestamps 16:53-16:55 inside my run, and absent from the listing taken before.
- The `~/.local/bin/devvm` link: `readlink` showed it points into my scratch clone.
- `.git/devvm-vm`: removed with `devvm use --clear`.

**Checked afterwards:**
- `devvm ls` is empty; `virsh list --all` shows no machines; `virsh net-list` shows only `default`.
- No virtiofsd process for my machine.
- `base/` is unchanged; nothing was downloaded.
- `cmp` shows `~/.config/devvm/site.env` identical to the copy, so I did not restore it.
- `~/.ssh` is unchanged.
- No container, image, volume or network was made.

**Still there:** 13 lines about `lt-e-myproject` in the shared `~/.cache/virt-manager/virt-install.log`. I did not edit them, because the file holds other runs' lines too. The log and the transcripts stay in SCRATCH.

**For you:** the host's git name and email were copied into the VM, and the tool output showed them. They are a person's personal data, so I kept them out of the log and this report.
