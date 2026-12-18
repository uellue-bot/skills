# Grades 1: text-M.md and text-T.md

Both texts read in full, line by line (M: 414 lines; T: 1236 lines, in four parts: 1-300, 300-619, 620-939, 940-1236).

First screen, as the brief defines it: M lines 1-56 (second `## ` at line 57); T lines 1-60 (second `## ` at line 62, so the 60-line limit is shorter).

Changes to the brief from the caller: for X1, no verdict; every sentence that says why the tool exists or what its author wanted is listed, quoted in full, with its line number.

## text-M.md

### Notes after the first screen, before reading on

- **What the tool is:** A command-line tool for Linux workstations that makes a working machine for a git checkout with one command and manages it by name. The machine is a virtual machine or a Podman or Docker container, with the project's dependencies, the checkout shared in, no workstation credentials, and Claude Code one command later.
- **Whom it is for:** People who let a coding agent work on their code and have grown uneasy about what it can reach. They do not want to become experts in virtual machines or containers first.
- **What they would do without it:** Run the agent on the workstation itself, where it can use the user's SSH keys, logins and other projects. Or use a devcontainer or a hand-made virtual machine, set up and looked after with separate tools (the table spells out those steps).

### Grades

| Item | Grade | Line | Quote |
|---|---|---|---|
| W1 | first screen | 11-13 | "It is for people who let a coding agent work on their code, have become uneasy about what it can reach, and do not want to become experts in virtual machines or containers first." (34 words; the whole sentence is the evidence) |
| W2 | first screen | 15-18 | "Without devvm, the agent runs on the workstation itself … Or it runs in a devcontainer … or a hand-made virtual machine" |
| W3 | first screen, partial | 34-35; 40-52 | "wanted "some VM that works" … without first learning the tools underneath." The table shows, per question, the decisions one would make by hand and devvm's answer. The text does not say the existing tools are general and capable, or that devvm is those answers worked out once; the table only implies it. |
| W4 | first screen | 36-37 | "an agent can only be left to work when what could do real damage is out of its reach" |
| W5 | absent | (20) | Nearest: "The agent has root rights in the machine, not on the workstation." Nothing sets instructions to an agent against an enforced boundary. |
| W6 | first screen, partial | 27-28 | "Machines have names, not ids. The machine of a checkout is named after the project and the branch" The shared host, acting only on its own machines, and not removing a colleague's machine are all absent. |
| W7 | first screen | 34-35; 17-18 | "commands for the machine's life"; a devcontainer is "set up and looked after with tools of their own" |
| W8 | first screen, partial | 40-41; 50 | "somewhere it has root rights and Docker"; table row "How does Docker get in?" Docker Compose and a project that "does many things" are not named. |
| W9 | first screen | 6-8 | "By default it has the project's dependencies installed and the checkout shared into it … a second command adds Claude Code." |
| W10 | first screen | 12-13; 35 | "do not want to become experts in virtual machines or containers first"; "without first learning the tools underneath" |
| V1 | first screen | 4-5 | "The machine is a virtual machine by default, or a container run by Podman or Docker" (libvirt is first named at line 65; "the same commands work on it" at line 300) |
| V2 | in the text, partial | 171 | Container "gives up: Saved states, `reset` and `save`; Docker inside; a kernel of its own". Full root with all capabilities and the stand-in for a bare machine as a test environment are absent. |
| V3 | in the text, partial | 171 | "A workstation without libvirt or without the rights for it; the host's NVIDIA GPUs in the machine". Short memory and sharing the GPU with other users are absent. |
| V4 | in the text | 171; 297 | "`create --backend podman` or `docker`, `--gpu`"; "with --gpu, the host's NVIDIA GPUs" (containers only, line 204) |
| X1 | see list below | | |
| X2 | does not happen | 4-5 | "The machine is a virtual machine by default, or a container run by Podman or Docker" |
| X3 | happens (in the table, lines 43-52; lines 1-30 do not) | 45-52 | e.g. "`virt-install`, run without its console, returns before the first boot has finished; `virsh domifaddr` gives the address." |

**distorted:** none found.

### X1: every sentence on why the tool exists or what its author wanted

- Line 11-13: "It is for people who let a coding agent work on their code, have become uneasy about what it can reach, and do not want to become experts in virtual machines or containers first."
- Line 34-35: "devvm's author wanted "some VM that works" with the repository, its dependencies, Claude and commands for the machine's life, without first learning the tools underneath."
- Line 36-38: "It became a tool for others from the view that an agent can only be left to work when what could do real damage is out of its reach, and that most people will run agents directly on their workstation unless isolating them is a very short path."

### Counts

- Words (`wc -w`, which counts whitespace-separated tokens, markdown and table pipes included): first screen (lines 1-56) 910; whole text 3778.
- Terms on the first screen that the W1 reader would not know and that are not explained there (20, all in the table, lines 45-52): `virt-install`; a shared folder "mounted in the machine"; `virsh snapshot-revert`; "a kind of snapshot"; "three variants of Debian's image"; "first-boot configuration"; "the user id that decides who owns shared files"; "run without its console"; `virsh domifaddr`; "the host's Docker socket"; `--privileged`; "forwards the SSH agent"; `.gitconfig`; `site.env`; `devvm ssh -A`; "Claude token"; a container "found by its label"; `virsh undefine` "with its storage options"; "the base image"; `devvm prune`. Explained there: Podman and Docker (line 5), devcontainer (line 17).

## text-T.md

### Notes after the first screen, before reading on

- **What the tool is:** A tool for libvirt/KVM virtual machines for development and tests, one per git branch or worktree, quick to create, reset and destroy, with the checkout shared in and optionally Claude Code. Machines in containers (Podman or Docker) appear only as an optional alternative in the prerequisites.
- **Whom it is for:** Developers who need more than a devcontainer: Docker Compose, privileged containers, kernel and system settings, system-wide installs. Also people running a coding agent that should be free to do all that without its mistakes hitting the host. The prerequisites (KVM, libvirt, virtiofsd, firewall rules) assume an administrator's knowledge.
- **What they would do without it:** Use a devcontainer, accepting that membership in the host's `docker` group is effectively root. Or, by implication, let the work or the agent act on the host system.

### Grades

| Item | Grade | Line | Quote |
|---|---|---|---|
| W1 | absent (only its first half, on the first screen) | 8-9 | "or a coding agent that should be free to do all of that, where its mistakes do not hit the host system." Not becoming an expert in virtualization is not said. |
| W2 | first screen, partial (implied) | 6-7; 9 | "Like a devcontainer, but a whole machine … (membership in the host's `docker` group is effectively root)"; "where its mistakes do not hit the host system" |
| W3 | absent | | |
| W4 | first screen | 8-9 | "a coding agent that should be free to do all of that, where its mistakes do not hit the host system" (also 284-285: "Commit before letting an agent loose") |
| W5 | absent | | Nothing sets instructions to an agent against an enforced boundary (lines 465-470 are about SSH agent forwarding). |
| W6 | in the text, partial | 680 | "devvm acts only on containers it made (the label `devvm.machine=1`)." Readable names: line 383. The shared host and colleagues' machines are absent. |
| W7 | first screen, partial | 3 | "quick to create, reset and destroy, and as long-lived as you like" The contrast with a devcontainer's configuration file plus Docker commands is absent. |
| W8 | first screen | 6-8 | "Like a devcontainer, but a whole machine: for Docker Compose orchestration … privileged containers, kernel and system settings" |
| W9 | first screen | 4-5 | "set up for working in the checkout from inside the VM, also with Claude Code." (dependencies through provisioning: 17-19) |
| W10 | absent | | The first screen is mostly prerequisites (lines 21-60). |
| V1 | first screen | 54-55; 664-667 | "For machines in containers instead (optional, see Machines in containers)"; "makes the machine a container instead of a VM … used as a VM is" |
| V2 | first screen | 6-8 | "a whole machine: for Docker Compose orchestration …, privileged containers, kernel and system settings, system-wide installs" (framed against a devcontainer; "for development and tests" at line 3; "Prefer a VM for an agent whose mistakes must not reach the host" at line 853) |
| V3 | in the text, partial | 853-854 | "take a container where KVM is not available or a VM is too heavy." Rootless Podman without root: lines 55-58. The GPU only for containers: line 793. Sharing the GPU with other users is named only as a risk (798-799), not as a reason to choose. |
| V4 | in the text | 785-786 | "`create --backend docker --gpu` or `--backend podman --gpu` gives the container all of the host's NVIDIA GPUs" (named in passing on the first screen, line 60) |
| X1 | see list below | | |
| X2 | happens | 3 | "libvirt/KVM virtual machines for development and tests, quick to create, reset and destroy" |
| X3 | happens | 3-9; 23-60 | e.g. "libvirt/KVM virtual machines"; "Like a devcontainer"; "`virtiofsd` for shared folders" |

**distorted:** none graded. The nearest case is the product framing under X2: the opening presents devvm as a libvirt tool and containers as an optional alternative.

### X1: every sentence on why the tool exists or what its author wanted

Purpose and origin:

- Line 3-5: "libvirt/KVM virtual machines for development and tests, quick to create, reset and destroy, and as long-lived as you like."
- Line 6-9: "Like a devcontainer, but a whole machine: for Docker Compose orchestration (membership in the host's `docker` group is effectively root), privileged containers, kernel and system settings, system-wide installs, or a coding agent that should be free to do all of that, where its mistakes do not hit the host system."
- Line 379-381: "What devvm makes easy is creating, resetting and removing them, so that a separate VM for an experiment or a parallel branch costs little."
- Line 1168: "devvm started in the data management system ("modama") repository."

Reasons for single design choices, one of them attributed to the owner:

- Line 465-468: "Why not SSH agent forwarding (`ssh -A`), in either mode? While a forwarded session is open, every process of the VM user can use the agent socket, including a Claude Code session in another terminal, and with it push anywhere your key may push. Pushing upstream from the host keeps the decision about what reaches upstream with you."
- Line 486-488: "devvm guards its own connections only: your own `ssh` to the VM's address takes whatever your configuration says, and that is accepted (the owner, 2026-12-03)."
- Line 117-119: "The exception are the site's limits: `DEVVM_MAX_VCPUS`, `DEVVM_MAX_RAM_MB` and `DEVVM_MAX_DISK_GB` in `site.env` (or the environment) cap the size of a VM, to keep the host from running out of resources."
- Line 142-144: "a short name of the table [`images`](images): `debian:13`, `ubuntu:22.04`, `ubuntu:24.04`, `ubuntu:26.04`, `rocky:9`, `rocky:10`. Each is pinned to a dated build of the distribution's cloud image and its sha256, so that test runs are reproducible;"
- Line 853-854: "Prefer a VM for an agent whose mistakes must not reach the host; take a container where KVM is not available or a VM is too heavy."
- Line 1220-1221: "CI (`.github/workflows/tests.yml`) runs lint and unit tests, and the e2e test on a runner with KVM, on pull requests, not on pushes, to spare GitHub's runners."

### Counts

- Words (`wc -w`, same method): first screen (lines 1-60) 635; whole text 12645.
- Terms on the first screen that the W1 reader would not know and that are not explained there (33): libvirt; KVM; devcontainer; Docker Compose orchestration; the `docker` group being effectively root; privileged containers; worktree; Rocky; VM-local volumes; `.devvm/`; provisioning; `virt-install`; `qemu-img`; `setfacl`; `virtiofsd`; live snapshot; "clean" (snapshot name); SELinux enforcing; the pool; `semanage` and `restorecon`; `virtqemud.socket` and the other sockets; libvirt's nftables backend; the forward policy; cloud-init; libvirt's bridge `virbr0`; `iptables` `DOCKER-USER`; conntrack; Podman; rootless Podman; `/etc/subuid` and `/etc/subgid`; machines in containers; `create --backend libvirt`; NVIDIA Container Toolkit.

## Side by side

| Item | text-M | text-T |
|---|---|---|
| W1 | first screen | absent (first half only, on the first screen) |
| W2 | first screen | first screen, partial |
| W3 | first screen, partial | absent |
| W4 | first screen | first screen |
| W5 | absent | absent |
| W6 | first screen, partial | in the text, partial |
| W7 | first screen | first screen, partial |
| W8 | first screen, partial | first screen |
| W9 | first screen | first screen |
| W10 | first screen | absent |
| V1 | first screen | first screen |
| V2 | in the text, partial | first screen |
| V3 | in the text, partial | in the text, partial |
| V4 | in the text | in the text |
| X1 | 3 sentences listed (11-13, 34-35, 36-38) | 10 sentences listed (4 on purpose and origin, 6 design reasons) |
| X2 | does not happen | happens |
| X3 | happens (table, lines 43-52) | happens |
| Words, first screen / whole | 910 / 3778 | 635 / 12645 |
| Unexplained first-screen terms | 20 | 33 |
