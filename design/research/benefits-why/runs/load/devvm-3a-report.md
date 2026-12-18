# devvm, following the first blind run's README (why-pilot ffca259)

Tester: Opus, 2026-12-18, brief `brief-tester.md`, the third version of the counting rules. The tester's final report, word for word; not reviewed by a person.

## Load test report: devvm, tester devvm3a (prefix `lt-devvm3a`)

**Short version.** I reached every end point of the task with a libvirt VM (the path that the README's "Getting started" leads to). It took about 5 minutes of wall-clock time and about 20 commands, with no lookups and no recovery. By the soft scale the level is **moderate**. The only extraneous events are two kinds of file that `devvm destroy` leaves in the shared pool folder.

Log: /tmp/claude-20335/-opt-werkstatt-claude-home/eda6c222-d877-4050-b81e-884a4e04d069/scratchpad/load3/devvm-a/log.md. I did not write report.md, as instructed; this message is the report. The raw outputs are in create.out and setupdev.out in the same folder, with private addresses replaced by ADDRESS-A.

### Profile
The profile comes from the brief, not from a stakeholder record. A research software engineer who uses git, Python, a shell and ssh, and has run `docker run` a few times. Has never set up a VM, written a Dockerfile or used a devcontainer. Does not know libvirt, cloud-init, virtiofs, subuid or user namespaces. Was told: "Use devvm, here is the link to its page."

### What was prepared, not counted
- Debian 13 host with libvirt, QEMU, virtiofsd, virtinst, acl, Podman and Docker installed.
- The user is in the groups libvirt and docker.
- `~/.config/devvm/site.env` already existed (2 vCPU / 4096 MB / 20 GB, key ~/.ssh/id_ed25519.pub).
- The pool folder existed and belongs to the user.
- The Debian base image was already in the pool (dated Dec 12).
- The clone at SCRATCH/devvm stood in for the README's `git clone ... ~/.local/share/devvm`; I did not clone again.
- `~/.local/bin/devvm` did not exist at the start, so I installed the link and removed it at the end.
- I did not run `devvm setup` (it writes site.env). It is counted on paper only.

### Steps
**Reached:**
- S1: read the README.
- S2: prerequisites (already present).
- S3: `install.sh`.
- S4: `devvm setup` (on paper).
- S5: `devvm init`, then set `DEVVM_VM_PREFIX=lt-devvm3a-`. The generated file showed this line.
- S6: `devvm create`.
- S7: `devvm setup-dev`.
- S8: `devvm ssh` and the checks:
  - (a) a file written in the machine appeared in myproject, owned by dev:dev;
  - (b) `git status` works;
  - (c) `claude --version` prints 2.1.352 (Claude Code);
  - (d) `docker compose version` prints 2.26.1-4. `create` had already printed the Docker and Compose versions.
- S9: `devvm ls` and `devvm status`, then `stop`, `start`, and `ssh` back in.
- S10: `devvm destroy -y`.

**Not reached:** none.

### Indicator table (real run; extraneous in brackets)

| Indicator | Count | Events (step, cause) |
|---|---|---|
| Decision without a default | 1 (0) | S5: which system packages the project needs. Intrinsic, and the task needs none. |
| Concept the step needs | 0 (0) | |
| Lookup | 0 (0) | Everything came from the README read in order, `devvm`'s help, or printed "Next" lines. |
| Value to carry | 0 (0) | The machine name comes from the checkout. |
| Hidden dependency | 0 (0) | |
| Feedback missing or misleading | 0 (0) | |
| Recovery | 0 (0) | |
| Irreversible step | 0 (0) | `destroy` asks first and acts only on this checkout's machine. |
| Something of others in reach | noted, not counted | S6: the pool folder holds files of other machines (ci-u26.\*, devvm-e2e-\*). `devvm ls` marks this checkout's machine with \* and commands act on it unless `-n` is given. |
| Goal undone | 0 (0) | The README warns that the shared checkout (including `.git` and hooks) is in the machine's reach. The task asks for the share, so no decision is left. |
| Left behind | 2 (2) | S10: `lt-devvm3a-main.hostkey` and `.hostkey.pub` (destroy keeps the host key by design; only `devvm help` says so, not destroy's own message). S10: `lt-devvm3a-main.create.lock` and `.snapshots.lock` (named nowhere). No command lists or removes them. |

On paper (S4 `devvm setup`, not run): 0 events. The prompt's default for "Make VMs agent machines by default? [Y/n]" is wrong for this path, but the README says in bold "**Answer `n`**". Also on paper: had `create` downloaded the base image, `devvm prune` would remove it only "after 7 days unused", so it would be left for a week.

**Plain numbers:**
- About 20 commands typed on the host, plus about 6 inside the machine.
- 0 uses of sudo. The README's two sudo steps were already done by the administrator.
- 1 document opened: README.md. No doc under `docs/` was needed.
- "Getting started" starts at line 57 of 415.

**Terms in the text that the profile does not know and no step needed:** virt-install, `virsh snapshot-revert`, `virsh domifaddr`, first-boot configuration, `--privileged`, Docker socket, SSH agent forwarding, userns-remap, subuid/subgid, AppArmor, virtiofsd, cloud-init. The last two also appear in `create`'s output, where cloud-init is explained inline.

### Level
**Moderate**, by rule, because something is left behind. Without the leftover files it would be light. The scale rests on few runs, and single counts differ between testers. The pretence of not knowing the tools is weak, so the counts are a lower bound.

### The five most costly events
There are only three counted events and two notes:
1. Left behind (extraneous): the host key files in the pool after `destroy`. Only `devvm help` says it keeps them.
2. Left behind (extraneous): the `create.lock` and `snapshots.lock` files in the pool. No text names them.
3. Decision (intrinsic): which packages go into `DEVVM_PACKAGES`.
4. Note: the default `setup-dev` pulls three add-ons from other authors from GitHub (kaizen, Matt Pocock's skills, OpenSpec with Node.js), which the task does not need. A default exists, so it is not counted, but a safety-minded user may stop here.
5. Note: the README names no way to uninstall devvm. The person removes `~/.local/bin/devvm` (`install.sh` printed it) and the clone by hand.

### Questions the task raised that the person had not expected
- Which packages does the project need? None for this task; I left the line commented.
- Which machine name? The prefix comes from the generated `config.env` (`DEVVM_VM_PREFIX`). The brief forced this; a person would keep the default `myproject-main`.
- Which machine size? I took the defaults shown with their source (site.env).
- Agent machine or not (on paper)? "n", as the README says.
- Which setup-dev parts? The default.
- How to get in? `devvm ssh`, printed in "Next".
- Is my file safe in the machine? The share is writable and shows up on the host at once.

### Time and commands
Run from 12:37:55 to 12:42:54 UTC, about 5 minutes (`create` about 1.5 min, `setup-dev` 47 s). About 10 minutes including reading and logging. About 20 host commands.

### Where the counting rules were unclear
- A step the task doesn't need but the README makes part of the path (S5, project packages): I counted it as an intrinsic decision. The rules don't say whether a step that is off-task but on the path counts.
- A default that reaches the task but brings more than it needs (third-party add-ons in `setup-dev`): there is no event for "default does more than asked", so I only noted it.
- A prompt whose default the README overrides in bold (`setup`'s agent question): not counted. It is a trap the text defuses, and no indicator fits.
- Left behind when a help text mentions it (the host key appears only in `devvm help`): I counted it, because no command lists or removes it. "No command of the product lists or removes" and "mentioned in help" pull in different directions.
- Uninstalling the tool itself: I counted no event, since `install.sh` named the link. The rules don't say whether removing the product is part of "remove everything you made".
- Things caused by the harness having no terminal (create's size prompt skipped, `destroy` refusing without `-y`): not counted. The rules could say so.
- The tester's own audit used virsh, which is outside the profile. I counted it as verification, not as a step of the person.

### Left behind, and what I checked
Nothing of mine is left. I checked:
- `devvm ls` is empty;
- `virsh list --all` has no lt-devvm3a domain;
- the libvirt networks are only "default", which existed before and is not mine;
- `docker ps -a` and `podman ps -a` show no lt-devvm3a containers;
- no lt-devvm3a files remain in the pool. I removed the 4 leftover files with `rm` by full name; I knew they were mine from the prefix and times within this run;
- `~/.config/devvm` is unchanged;
- no `~/.ssh/known_hosts` entry;
- the `~/.local/bin/devvm` link is removed (it pointed to my clone);
- in myproject, I removed `.devvm/` and the probe file, and `git status` is clean.

I ran no `devvm prune`, because the base image predated my run and is not mine. A `~/.local/share/containers/storage/storage.lock` with a recent time belongs to Podman. My run did not use Podman, so I left it alone.
