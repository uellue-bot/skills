# Load test, real run: devvm (default backend, upstream main f9c3479)

Tester: Opus, 2026-12-18, brief `brief-tester.md`. The tester's final report, word for word; not reviewed by a person.

The devvm run reached every part of the task, and nothing of mine is left outside <SCRATCH>. By the soft scale's rule the level is **heavy**. That comes only from three concepts in the README's opening and prerequisites that nothing at hand explains. There was no lookup outside devvm's own documentation and no recovery. If only concepts that blocked a step counted, it would be **moderate**.

I could not write the report file. My Write to `<SCRATCH>/report.md` was refused ("Subagents should return findings as text, not write report files"). I did not get around that, so the report is in this message. The log is complete at /tmp/claude-20335/-opt-werkstatt-claude-home/eda6c222-d877-4050-b81e-884a4e04d069/scratchpad/load/devvm/log.md.

**Profile:** taken from the brief, not from a stakeholder record. The administrator had already set up libvirt, Podman, Docker, the groups and `site.env`. The pool already held the Debian 13 base image, so no download was needed.

## Steps (all reached)

- **0–2** Read the README from the top. Cloned devvm into <SCRATCH>/lt-devvm-src and ran its `install.sh`, which linked `~/.local/bin/devvm`.
- **3** `devvm setup` on paper only, because `site.env` must not be changed.
- **4** `devvm use lt-devvm-myproject` to name the machine.
- **5** `devvm create` (87 s). Its output already printed the Docker Compose version.
- **6** `devvm setup-dev` installed Claude Code 2.1.352 (76 s).
- **7** `devvm ssh` starts in /workspaces/myproject. All four checks passed:
  - (a) a file written in the VM appeared on the host;
  - (b) `git status` works;
  - (c) `claude --version` prints a version;
  - (d) `docker compose version` prints 2.26.1-4.
- **8** `devvm ls` and `devvm status` show what is mine: `*` marks the VM, and status shows the virtiofsd pid.
- **9** `devvm stop`, `devvm start` and `devvm ssh` again (24 s).
- **10** `devvm destroy`.
- **11** Removed by hand the host key and lock files that destroy keeps in the pool.
- **12** `devvm use --clear`, removed my test file in the checkout, and removed the `devvm` link.

## Indicator table, real run (extraneous in brackets)

| Indicator | Count | Events (step) |
|---|---|---|
| Decision without a default | 2 [1] | whether the Docker/libvirt firewall note applies to a Debian host (1); the machine's name (4, intrinsic) |
| Concept to know beforehand | 3 [3] | libvirt/KVM in the first line (0); "like a devcontainer" (0); bridge and forward policy in the firewall note (1) |
| Lookup | 2 [2] | that destroy keeps the host key and lock files, and where (11, product help/docs); no uninstall section in the README (12, docs) |
| Value to carry | 1 [1] | the link and clone paths, printed only by `install.sh`, needed to uninstall (12) |
| Hidden dependency | 0 | |
| Step without feedback | 1 [1] | destroy's success line does not say what it kept (11) |
| Recovery | 0 | |
| Irreversible step | 2 [1] | destroy, which asks first (10, intrinsic); `rm` by hand in the shared pool, no dry run (11) |
| Something of others in reach | 2 [2] | `devvm ls` lists another tester's VM `lt-libvirt` and offers `devvm -n NAME COMMAND` (8); the pool folder holds about 200 files of other machines (11) |

**On paper (step 3, `devvm setup`):**
- Concepts 2 [2]: "pool" and "agent machine".
- Decision without a default 1 [1]: "VMs are agent machines by default?"
- Hidden dependency 1 [1]: that setting in `site.env` makes `create` in a checkout stop.

## The five most costly events

- **1** Steps 0–1: three unexplained concepts and a firewall paragraph the reader cannot place come before the first command. A Debian reader cannot tell whether "libvirt's nftables backend (Rocky 10)" applies to them.
- **2** Step 3 (paper): setup asks whether VMs are agent machines by default. The README explains the term about 800 lines later. A plausible "yes" from someone who wants isolation would break the shared checkout this task needs.
- **3** Step 11: destroy leaves `<vm>.hostkey*` and lock files in the pool. Its output does not say so. Removing them means looking it up, then deleting by hand among about 200 files of others, with no dry run.
- **4** Step 8: `devvm ls` shows other people's VMs in the same table, and any command with `-n` reaches them. Only the `*` tells mine apart.
- **5** Step 12: there are no uninstall instructions. The link path appeared once, in `install.sh`'s output.

## Questions this way made me answer that I had not expected

- **6** Which name for the VM? The default is repository plus branch. I used `devvm use`, found in the usage text.
- **7** Does the firewall note apply to my host? I skipped it; create did not fail.
- **8** (paper) Agent machines by default? I answered no, because I needed the shared checkout.
- **9** Should I follow the Claude installer's warning to add `~/.local/bin` to PATH? No: devvm's "Next:" line and the README say setup-dev already does it.
- **10** Do I want kaizen, Matt Pocock's skills, OpenSpec, Node.js and the X11 screenshot tools in the VM? setup-dev installs them by default; I accepted. `--parts` would choose.
- **11** Is the base image mine to remove, and should I run `devvm prune`? No to both: the image predates my run, and prune would act on shared images.
- Which image and user, and how to get in, were never asked: Debian 13 and `devvm ssh` were the defaults, and both were right.

## Time and commands

- About 9 minutes of work, 11:50 to 11:59, plus about 7 minutes of writing. Machine waits totalled about 3 minutes.
- About 30 commands typed by the person. At a terminal, create would add three Enters and a `y`, and destroy a `y`.

## Where the counting rules were unclear

- **12** README length is not counted anywhere. The section for this task starts at line 979 of 1236, and the reader passes AppArmor, virtiofsd, `cp` and enrolment detail first.
- **13** Concepts in output that no step needs ("cloud-init", "snapshot clean"). I did not count them.
- **14** Concepts in the opening text. I counted them, and they alone make the level heavy.
- **15** A third-party installer's PATH hint that devvm's next line corrects. Not counted.
- **16** Extras installed by default, without being asked for. No indicator fits; not counted.
- **17** Others' machines visible on a shared host: intrinsic or extraneous? I marked them extraneous.
- **18** One cause, the kept host key, gave four events (lookup, feedback, reach, `rm`). That may be double counting.
- **19** Whether events hidden by the administrator's preparation (prerequisites, `site.env`) count. I logged setup on paper and the prerequisites not at all.
- **20** Without a terminal, create took the sizes unasked and destroy required `-y`. Not counted.

## What I checked is left

- **libvirt:** the only domain is `lt-libvirt`, another tester's.
- **Pool:** no `lt-devvm*` files on disk. libvirt's cached `vol-list` for pool `devvm` still names six stale entries; I did not refresh the shared pool.
- **Processes:** no virtiofsd.
- **Containers:** no Podman or Docker containers, volumes or networks named `lt-devvm`. The `localhost/devvm-debian-13` images are 6 days old, not mine.
- **Config and links:** `~/.config/devvm` unchanged; `~/.local/state/devvm` absent; `~/.local/bin/devvm` removed.
- **Checkout:** myproject is clean, and `.git/devvm-vm` is gone.
- **Inside <SCRATCH> only:** the clone, `create.out`, `setupdev.out` and `log.md`.
- **Shared lock files:** my run touched `virt-install.lock` and `shares.lock` in the pool. All devvm users share them, so I left them.

No sudo was used. I installed no packages, and the only file I wrote outside <SCRATCH> was the `~/.local/bin/devvm` link, since removed. I deleted only explicitly named files of my VM, never with a glob.
