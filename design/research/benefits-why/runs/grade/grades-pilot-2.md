# Grades 2: text-M.md and text-T.md against checklist.md

Not reviewed by a person. Written in the agent machine `werkstatt-dev`.

How it was done, and where it departs from the brief:

- Both texts were read in full, line by line (text-M.md lines 1-414; text-T.md lines 1-1237, in two reads).
- Departure: the brief asks to read only the first screen first and to write the notes before reading on. Each file was read whole before the notes were written. The notes below are written from the first-screen lines only, but they are not a blind first impression.
- First screen, by the brief's rule (up to the second `## ` heading, or 60 lines, whichever is shorter): text-M.md lines 1-56 (second `## ` heading at line 57); text-T.md lines 1-60 (second `## ` heading at line 62).
- "partial" after a grade means: part of the item is said in substance at that place, the rest is absent. What is missing is named in the quote column.
- X1 is not decided here, as instructed: the sentences are listed in full instead.

## text-M.md

### First-screen notes (lines 1-56)

**What the tool is.** A command-line tool for Linux workstations that makes a working machine for a git checkout with one command and manages it by name afterwards; the machine is a virtual machine by default, or a Podman or Docker container. It has the project's dependencies and the shared checkout, none of the workstation's credentials, and a second command adds Claude Code.

**Whom it is for.** People who let a coding agent work on their code and have become uneasy about what it can reach. They do not want to become experts in virtual machines or containers first.

**What they would do without it.** Run the agent on the workstation itself, where it can use the user's SSH keys, logins and other projects. Or run it in a devcontainer or a hand-made virtual machine, each set up and looked after with tools of its own; a table of eight questions shows those steps beside devvm's.

### Items

| Item | Grade | Line | Quote |
|---|---|---|---|
| W1 | first screen | 11-13 | "people who let a coding agent work on their code ... do not want to become experts in virtual machines or containers" |
| W2 | first screen | 15-18 | "Without devvm, the agent runs on the workstation itself ... Or it runs in a devcontainer ... or a hand-made virtual machine" |
| W3 | first screen, partial | 43 | "\| Question \| Without devvm \| With devvm \|". Shown by the table's form only; that the tools are general and capable, and that devvm is the answers worked out once, is not stated. |
| W4 | first screen | 36-37 | "an agent can only be left to work when what could do real damage is out of its reach" |
| W5 | absent | | Nothing on instructions to an agent as a weak safeguard, nor on a boundary enforced by code. |
| W6 | first screen, partial; possibly distorted | 27 | "Machines have names, not ids." A host shared with others, own machines only and the colleague's machine are absent. Possible distortion, line 214: "devvm ls # every machine on this workstation; * marks this checkout's" |
| W7 | first screen | 3-4, 52 | "sets up a working machine ... with one command and manages it by name from then on"; "A devcontainer: its command-line tool has no remove command" |
| W8 | first screen, partial | 50 | "A devcontainer: Docker inside the container, or the host's Docker socket." Docker in the machine is there; Docker Compose and a project that "does many things" are not named anywhere. |
| W9 | first screen | 6-8 | "it has the project's dependencies installed and the checkout shared into it ...; a second command adds Claude Code" |
| W10 | first screen | 34-35 | "without first learning the tools underneath" (also line 25: "One command makes a machine that works.") |
| V1 | first screen | 4-6 | "The machine is a virtual machine by default, or a container run by Podman or Docker" (line 300: "the same commands work on it") |
| V2 | in the text, partial | 171 | Container "gives up": "Saved states, `reset` and `save`; Docker inside; a kernel of its own". Full root with all capabilities and the stand-in for a bare machine are absent; no "choose a virtual machine when". |
| V3 | in the text, partial | 171 | "A workstation without libvirt or without the rights for it; the host's NVIDIA GPUs in the machine". Short memory absent; the GPU staying shared with other users absent. |
| V4 | in the text | 297 | "devvm create --backend podman # or docker; with --gpu, the host's NVIDIA GPUs" (line 204: refused for virtual machines) |
| X1 | not decided; sentences listed below | 34-38 | |
| X2 | does not happen | 4-6 | "The machine is a virtual machine by default, or a container run by Podman or Docker". Noted: the heading of line 279 is "A VM from a remote", while its text says "machine". |
| X3 | happens, in the table only (lines 43-52) | 45, 50, 51 | "`virt-install` options"; "the host's Docker socket"; "unless `site.env` allows `devvm ssh -A`". Lines 1-31 explain Podman, Docker and devcontainer where they first appear. |

### X1: every sentence that says why the tool exists or what its author wanted

- Lines 34-35: "devvm's author wanted "some VM that works" with the repository, its dependencies, Claude and commands for the machine's life, without first learning the tools underneath."
- Lines 36-38: "It became a tool for others from the view that an agent can only be left to work when what could do real damage is out of its reach, and that most people will run agents directly on their workstation unless isolating them is a very short path."
- Borderline (says whom it is for, not a motive), lines 11-13: "It is for people who let a coding agent work on their code, have become uneasy about what it can reach, and do not want to become experts in virtual machines or containers first."

No other sentence of the text states a motive or the author's wish.

### Counts

- Words: first screen (lines 1-56) 910; whole text 3778. Lines 1-31, up to the first `## ` heading: 295.
- Terms on the first screen that the reader of W1 would not know and that are not explained there: 8, all in the table. `virt-install` (45, 49); `virsh` with `snapshot-revert`, `domifaddr`, `undefine` (46, 49, 52); "a kind of snapshot" (46); "first-boot configuration" (48); "Docker socket" (50); `--privileged` (50); `site.env` (51); "base image" (52).
- Borderline, not counted: "SSH agent" and `devvm ssh -A` (51); "Claude token" (51); "found by its label" (52); "a recent host" (45); "git checkout", `sudo`, "root rights" (4, 20).

## text-T.md

### First-screen notes (lines 1-60)

**What the tool is.** libvirt/KVM virtual machines for development and tests, by default one per git branch or worktree, with the checkout shared in, Debian 13 with Docker, also with Claude Code; "like a devcontainer, but a whole machine". That a machine can be a container instead appears only as the last, optional prerequisite (lines 54-60).

**Whom it is for.** It is not said. A reader infers: someone whose project needs Docker Compose, privileged containers, kernel or system settings or system-wide installs, or who wants a coding agent free to do those; the reader must already know libvirt, KVM and devcontainers.

**What they would do without it.** It is not said. The comparison with a devcontainer and "where its mistakes do not hit the host system" let one guess a devcontainer, or work on the host itself.

### Items

| Item | Grade | Line | Quote |
|---|---|---|---|
| W1 | first screen, partial | 8-9 | "or a coding agent that should be free to do all of that, where its mistakes do not hit the host" The agent is one of five uses; a reader who is no expert in virtualization is not named anywhere. |
| W2 | absent | | Nothing on what the person does today. |
| W3 | absent | | |
| W4 | first screen | 8-9 | "a coding agent that should be free to do all of that, where its mistakes do not hit the host system" (also 1063-1064) |
| W5 | absent | | Lines 850-851 compare a container's and a VM's kernel boundary, not instructions with a boundary. |
| W6 | in the text, partial; possibly distorted | 680 | "devvm acts only on containers it made (the label `devvm.machine=1`)." Readable names at 383-384. A shared host and a colleague's machine are absent. Possible distortion, line 170: "devvm ls # every machine on this host; * marks the one of this checkout" |
| W7 | first screen, partial | 3-4 | "quick to create, reset and destroy, and as long-lived as you like" The contrast with a devcontainer's configuration file plus Docker commands is absent. |
| W8 | first screen | 6-7 | "Like a devcontainer, but a whole machine: for Docker Compose orchestration" |
| W9 | first screen | 4-5 | "set up for working in the checkout from inside the VM, also with Claude Code" (Claude Code comes with `setup-dev`, line 985) |
| W10 | absent | | |
| V1 | first screen | 54-55 | "For machines in containers instead (optional ...): rootless Podman ... or Docker". In substance at 667: "Afterwards the machine is used as a VM is". See X2. |
| V2 | first screen, partial | 7-8 | "privileged containers, kernel and system settings, system-wide installs" Also 853: "Prefer a VM for an agent whose mistakes must not reach the host". The stand-in for a bare machine as a test environment is absent. |
| V3 | in the text, partial | 853-854 | "take a container where KVM is not available or a VM is too heavy" Rootless Podman at 55-56 and 372; GPU at 785. Short memory only as "too heavy". GPU sharing appears as a risk, 798-799: "the GPU and its memory are shared with everything else on the host that uses them". |
| V4 | in the text | 785-786 | "`create --backend docker --gpu` or `--backend podman --gpu` gives the container all of the host's NVIDIA GPUs" (line 60 on the first screen names only the prerequisite) |
| X1 | not decided; sentences listed below | | |
| X2 | happens | 3 | "libvirt/KVM virtual machines for development and tests, quick to create, reset and destroy" Also 818: "An agent machine is a VM in which a coding agent works with `sudo`" (line 846 then allows a container). |
| X3 | happens, throughout the first screen | 3, 6, 23 | "libvirt/KVM virtual machines"; "Like a devcontainer"; "KVM, libvirt, `virt-install`, `qemu-img` and `setfacl` on the host, and `virtiofsd`" |

### X1: every sentence that says why the tool exists or what its author wanted

No sentence of the text names the author's wish or a motive as the author's. The sentences that say what the tool is for:

- Lines 3-4: "libvirt/KVM virtual machines for development and tests, quick to create, reset and destroy, and as long-lived as you like."
- Lines 6-9: "Like a devcontainer, but a whole machine: for Docker Compose orchestration (membership in the host's `docker` group is effectively root), privileged containers, kernel and system settings, system-wide installs, or a coding agent that should be free to do all of that, where its mistakes do not hit the host system."
- Lines 379-380: "What devvm makes easy is creating, resetting and removing them, so that a separate VM for an experiment or a parallel branch costs little."

Sentences that give the reason for one design choice, or the tool's origin, not for the tool as a whole:

- Line 465: "Why not SSH agent forwarding (`ssh -A`), in either mode?"
- Lines 465-467: "While a forwarded session is open, every process of the VM user can use the agent socket, including a Claude Code session in another terminal, and with it push anywhere your key may push."
- Lines 467-468: "Pushing upstream from the host keeps the decision about what reaches upstream with you."
- Lines 486-488, the only place that names the owner: "devvm guards its own connections only: your own `ssh` to the VM's address takes whatever your configuration says, and that is accepted (the owner, 2026-12-03)."
- Line 1168: "devvm started in the data management system ("modama") repository."

### Counts

- Words: first screen (lines 1-60) 635; whole text 12645. Lines 1-20, up to the first `## ` heading: 202.
- Terms on the first screen that the reader of W1 would not know and that are not explained there: 28. libvirt (3); KVM (3); worktree (5); devcontainer (6); "Docker Compose orchestration" (6); "privileged containers" (7); "kernel and system settings" (8); "VM-local volumes" (12-13); provisioning (18); `virt-install` (23); `qemu-img` (23); `setfacl` (23); `virtiofsd` (23); QEMU (27); "live snapshot" (29); the snapshot "clean" (31); `virtqemud.socket`, `virtnetworkd.socket`, `virtstoraged.socket` (33); "SELinux enforcing" (34); "the pool" (35); `semanage` and `restorecon` (36); "nftables backend" (37); "forward policy" (38); cloud-init (39); "libvirt's bridge", `virbr0` (39-41); `iptables` with `conntrack` (41-42); "rootless Podman" (55); `/etc/subuid` and `/etc/subgid` (56); "NVIDIA Container Toolkit" (60).
- Borderline, not counted: "the `libvirt` group" (45), "the group `docker`" (57), `sudo`, "Claude Code token" (15).

## Side by side

| Item | text-M.md | text-T.md |
|---|---|---|
| W1 | first screen | first screen, partial |
| W2 | first screen | absent |
| W3 | first screen, partial | absent |
| W4 | first screen | first screen |
| W5 | absent | absent |
| W6 | first screen, partial; possibly distorted | in the text, partial; possibly distorted |
| W7 | first screen | first screen, partial |
| W8 | first screen, partial | first screen |
| W9 | first screen | first screen |
| W10 | first screen | absent |
| V1 | first screen | first screen |
| V2 | in the text, partial | first screen, partial |
| V3 | in the text, partial | in the text, partial |
| V4 | in the text | in the text |
| X1 | not decided; 2 sentences listed, 1 borderline | not decided; no sentence names the author's wish; 3 purpose and 5 design-reason or origin sentences listed |
| X2 | does not happen | happens |
| X3 | happens, in the table only (8 terms) | happens (28 terms) |
