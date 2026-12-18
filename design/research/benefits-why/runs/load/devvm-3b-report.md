# devvm, following the first blind run's README (why-pilot ffca259), second tester

Tester: Fable, 2026-12-18, brief `brief-tester.md`, the third version of the counting rules. The tester's final report, word for word; not reviewed by a person.

# Report: load of the way "devvm" (run `devvm3b`, prefix `lt-devvm3b`)

Every end of the task was reached in a real run of about 5 minutes, and the level by the soft scale is **moderate**. The log is at `/tmp/claude-20335/-opt-werkstatt-claude-home/eda6c222-d877-4050-b81e-884a4e04d069/scratchpad/load3/devvm-b/log.md`; no `report.md` was written, as instructed. Private addresses are replaced by ADDRESS-A in the log and in the two saved outputs beside it.

## Profile

A research software engineer who knows git, Python, a shell and ssh as a user, and has run `docker run` a few times. They have never set up a virtual machine; libvirt, cloud-init, virtiofs, bridge, subuid and user namespace mean nothing to them. The goal behind the task is isolation: an agent that cannot harm the workstation or colleagues' things.

**Prepared, not counted:** libvirt, Podman and Docker installed; the groups `libvirt` and `docker`; `~/.config/devvm/site.env`; an SSH key; the Debian 13 base image already in the image folder; the clone of devvm, used in place of `git clone` (I did not clone again).

## Steps

| Step | Reached | How |
|---|---|---|
| Prerequisites (`apt install`, `usermod`, new login) | on paper | prepared by the administrator |
| `install.sh` from the clone | yes | "Linked /home/dev/.local/bin/devvm -> ..." |
| `devvm setup` | on paper | `site.env` exists; the three questions were read from the README |
| `devvm init`, edit of `.devvm/config.env` | yes | no packages added; name prefix set to `lt-devvm3b-myproject-` |
| `devvm create` | yes | 65 s; machine `lt-devvm3b-myproject-main`, a virtual machine |
| `devvm setup-dev` | yes | 76 s, the default six parts |
| (a) files shared, change shows on the host | yes | file written in the machine appeared in `myproject`, owned by `dev` |
| (b) `git status` | yes | "On branch main" |
| (c) `claude --version` | yes | "2.1.352 (Claude Code)"; not logged in |
| (d) `docker compose version` | yes | "Docker Compose version 2.26.1-4"; `docker ps` worked without `sudo` |
| Find what is mine: `devvm ls`, `devvm status` | yes | `*` marks the checkout's machine |
| `devvm stop`, `devvm start`, back in | yes | file, Claude Code and Docker still there |
| `devvm destroy` | yes | "Destroyed ...: the disk and 1 snapshot(s) are removed" |
| Remove everything else | yes, by hand | four leftover files and the link, see below |

Not exercised: the interactive shell of `devvm ssh` and the key presses at the prompts of `create` and `destroy`, because the agent's shell has no terminal. I used `devvm ssh '...'` (named in `create`'s output) and `destroy -y` (named in `destroy`'s refusal).

## Indicator table (real run unless marked "paper")

| Indicator | Count (extraneous) | Events, with step and cause |
|---|---|---|
| Decision without a default | 1 (0) | Edit of `config.env`: which system packages the project needs; intrinsic. |
| Concept the step needs | 0 (0) | None. |
| Lookup | 1 (1) | Removing devvm itself: the README and the reference's "Installation" say nothing on uninstalling; product documentation, no answer. Cause: no word on uninstalling. |
| Value to carry | 0 (0) | None; the commands act on the checkout's machine, and the address is never needed. |
| Hidden dependency | 0 (0) | None. |
| Feedback missing or misleading | 2 (2) | `setup-dev`: the Claude Code installer's warning "~/.local/bin is not in your PATH. Run: echo ... >> ~/.bashrc" is passed through, though `claude` is found without it. `destroy`: says the disk and snapshot are removed, silent on four files it keeps. |
| Recovery | 0 (0) | None. `destroy` refused once for lack of a terminal and named `-y`; that is the harness's. |
| Irreversible step | 1 (0) | `destroy`: intrinsic; it asks first and acts on the checkout's own machine. |
| Something of others in reach | 1 (1) | `devvm prune`, paper, not run: it acts on the base images all machines of the workstation share, and nothing marks whose they are. Noted, not counted: `devvm ls` lists every machine and `-n NAME` reaches any, but `*` marks one's own. |
| Goal undone | 0 (0) | None counted. The README warns that the shared checkout, `.git` and hooks included, is in the machine's reach; the task asks for the shared checkout, so the default fits. |
| Left behind | 2 (2) | After `destroy`, in `/var/lib/libvirt/images/devvm`: `lt-devvm3b-myproject-main.create.lock`, `.hostkey`, `.hostkey.pub`, `.snapshots.lock`. In `~/.cache/virt-manager/virt-install.log`: 13 lines naming the machine. No devvm command lists or removes either. |

There are four causes behind the six extraneous events: files kept after `destroy` (2 events), the installer's output passed through (1), no word on uninstalling (1), and a shared image store without owners (1, shared with the log file's cause in part).

**Plain numbers:**
- **Commands:** 13 on the host and 5 in the machine in the real run, plus `rm` of the link; 4 more on paper (`apt install`, `usermod`, `git clone`, `devvm setup`) and one new login.
- **Administrator rights:** 0 in the real run; 2 on paper, 3 if the image folder has to be made.
- **Documents opened:** 2 (README.md, `docs/reference.md`).
- **Distance:** "Getting started" begins at line 57 of 414; list, stop and start are at line 208.
- **Time:** about 5 minutes of work by the agent, of which about 3 were waiting.

**Terms in the text the profile does not know and no step needs:** virtiofsd, cloud-init, vCPUs, "Creating domain", "cloudinit.iso", AppArmor, `userns-remap`, subuid, "base image" (guessable from "downloads the image").

## Level

**Moderate**, by the rule: there is no lookup outside the product's documentation, no missing concept, no recovery whose fix had to be found and no goal undone, but something is left behind and something of others is in reach. The scale rests on little; the level and the kinds of event carry, a single count does not. The counts are a lower bound, since an agent takes the short path.

## The five most costly events

- **1** `destroy` leaves four files named after the machine in the shared image folder and reports only what it removed. The reference mentions the host key (line 449) and `create.lock` (line 858), not `snapshots.lock`. The same folder holds about 240 such files of earlier machines.
- **2** Nothing says how to remove devvm itself: the link, the clone, `site.env`, the image folder made with `sudo`, the base image.
- **3** In `setup-dev`'s 467 lines of output, the installer's warning tells the reader to run a command that is not needed.
- **4** `devvm prune` is offered for cleaning up, on a store shared by every machine of the workstation, with "base image" unexplained.
- **5** On paper only: at `devvm setup`'s third question, Enter means "agent machines by default", the wrong answer for the README's own path. The README says so in bold and names `create --no-agent`.

## Questions I had not expected

- **Which system packages does my project need?** None; Docker is a default (README line 50), and that git is in the machine is only implied.
- **How do I give the machine my own name?** `DEVVM_VM_PREFIX` in `config.env`, from the comment in that file; only the brief made me ask.
- **Which size?** Enter; the values came from the site settings.
- **All six parts of `setup-dev`, or only `git,claude`?** The default, which puts three add-ons of other authors into the machine.
- **Should I run the PATH line the installer prints?** No; `claude` worked.
- **Is `prune` mine to run?** No; not run.
- **How do I uninstall devvm?** Not documented; I removed the link that `install.sh` named.
- **Agent machine, yes or no; which folder; which key?** Paper only: `n`, the offered folder; for the key the README does not say whether a value is offered.

## Where the counting rules were unclear

- **A prompt whose default contradicts the text.** The text proposes a fitting answer (`n`), so it is no "decision without a default", yet Enter leads to an error later. I did not count it; an indicator for a default that does not fit the path followed would catch it.
- **Left behind: per thing or per cause?** I counted 2 (the four files as one, the log lines as one).
- **Lookup for a leftover.** The "Left behind" row says the search is not a lookup, while the paragraph on causes lists "a lookup, a missing message, a removal by hand" for the same case. I counted the missing message and not the lookup.
- **What the tester does because the brief asks.** Searching the image folder and removing four files by hand in a folder full of others' files would be an irreversible step with something of others in reach. A user has no reason to do it, so I did not count it.
- **Events caused by the harness.** No terminal meant `destroy` refused and named `-y`; I did not count it as a recovery.
- **A lookup that finds nothing.** The rule asks where the answer was found; for uninstalling, the product's documentation had none, and the step came from earlier output. I counted 1 lookup, "product documentation, no answer".
- **A name the brief imposes.** Setting the prefix was a step with a source at hand, not a decision of the person's; not counted.
- **Reading on in the same document.** List, stop and start are 150 lines after "Getting started" ends. I took the README read in order as "at hand" and counted no lookup; the distance is given as a plain number instead.
- **A step considered and not taken** (`prune`): I counted "something of others in reach" on paper, because the person must decide at that point.
- **Things the person made by following the text** (`site.env`, the clone, the image folder): not "left behind" by the row's wording, yet nothing removes them. They are covered only through the uninstall lookup.

## What is left

Checked after the removal: no machine in `virsh list --all`, only the network `default`, no container of mine in Docker or Podman, no `virtiofsd` process, nothing named `lt-devvm3b` in the image folder, `~/.ssh` or `~/.config`, and `~/.local/bin/devvm` gone.

- **Removed by hand:** the four files named after my machine in the image folder, and the link I made.
- **Still there:** 13 lines naming my machine in `~/.cache/virt-manager/virt-install.log`, a log shared with other runs, which I left as it is.
- **Touched, not mine:** `shares.lock` and `virt-install.lock` in the image folder have new times; `site.env` and the base images are unchanged.
- **Inside the scratch folder:** `myproject/.devvm/config.env`, `myproject/lt-devvm3b-touch.txt`, `create.out`, `setupdev.out` and `log.md` remain.

`sudo` was not used, no package was installed, and `werkstatt-upgrade` was not run.
