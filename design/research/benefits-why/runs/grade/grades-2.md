# Grades of text-K.md and text-P.md against checklist.md (grader 2)

Not reviewed by a person.

How I graded, where the brief or the checklist leaves room:

- First screen: in both texts the first 60 lines are shorter than the text up to the second `## ` heading (K: line 62, P: line 110), so the first screen is lines 1-60 of each. In K that includes the first 40 lines of "Prerequisites".
- An item with several parts gets the grade of the part the text carries, and the missing parts are named in the quote column. Where no part is carried in substance, the grade is **absent**, also when a related sentence exists; that sentence is then quoted as **distorted** or as a remark.
- X1 needs the repository's own records, which I was not given. I list the motives the text gives that are not in W1-V4 as candidates and do not decide them.
- I read the first screens in full and the rest by headings, keyword search and the sections these pointed to (about a third of each text line by line). An item graded **absent** was searched for with several wordings; a sentence in a section I did not read line by line could have escaped.

## text-K.md

### After the first screen (lines 1-60), before reading on

- **What the tool is:** libvirt/KVM virtual machines for development and tests, one per git branch or worktree, with the checkout shared into the VM and Claude Code usable there. It is "like a devcontainer, but a whole machine"; the last lines of the screen mention that machines can be containers (Podman, Docker) instead.
- **Whom it is for:** The reader is not named. From what is listed, it is someone who needs Docker Compose, privileged containers, kernel or system settings, or wants a coding agent free to do all that; from line 21 on, someone who installs and administers libvirt, firewall rules and SELinux labels on a Linux host.
- **What they would do without it:** The text does not say. The reader can infer a devcontainer (which is not a whole machine) or work on the host with membership in the `docker` group, which the text calls effectively root.

### Grades

| Item | Grade | Line | Quote / remark |
|---|---|---|---|
| W1 | absent | 8-9 | The purpose "agent in an isolated place" is on the first screen ("a coding agent that should be free to do all of that, where its mistakes do not hit the host system"); the reader who does not want to become an expert is nowhere. |
| W2 | absent | - | No statement of what the person does today (agent in the own account, or working out libvirt, Docker, devcontainers). |
| W3 | absent | - | No statement that the existing tools are general and devvm is the worked-out answers. |
| W4 | first screen | 8-9 | "a coding agent that should be free to do all of that, where its mistakes do not hit the host system". Not said: that this is what allows not watching. |
| W5 | absent | - | Nothing on instructions as a weak safeguard. Nearest, about something else: line 298 "an agent that was misled or a bad dependency, can thus reach the host through the checkout". |
| W6 | absent; distorted | 680, 170 | Shared host and a colleague's machines are not mentioned. Distorted: "devvm acts only on containers it made (the label `devvm.machine=1`)" (made by devvm, not by this user); "devvm ls # every machine on this host". Readable names exist, without this reason: line 383 "The VM name defaults to `<DEVVM_VM_PREFIX><branch>` of the current checkout". |
| W7 | first screen | 3-4 | "quick to create, reset and destroy, and as long-lived as you like". The commands are listed at lines 170-175. Not said: the comparison with a devcontainer's configuration file plus Docker commands. |
| W8 | first screen | 6 | "Like a devcontainer, but a whole machine: for Docker Compose orchestration" |
| W9 | first screen | 4-5 | "set up for working in the checkout from inside the VM, also with Claude Code". Dependencies: line 18 "its own settings, provisioning and commands in a `.devvm/` folder". |
| W10 | absent | - | No statement that it just works without reading up; the first screen from line 21 on is host administration. |
| V1 | first screen | 54-55 | "For machines in containers instead (optional, see [Machines in containers]...): rootless Podman" ... "or Docker". Stated in full at line 664: "`devvm create --backend podman` or `--backend docker` ... makes the machine a container instead of a VM". |
| V2 | first screen | 6-8 | "a whole machine: for Docker Compose orchestration ... privileged containers, kernel and system settings, system-wide installs". Given as VM against devcontainer, not as VM against container. Not said: stand-in for a bare machine as test environment. Further reason not in the item: line 853 "Prefer a VM for an agent whose mistakes must not reach the host". |
| V3 | in the text; distorted | 853-854 | "take a container where KVM is not available or a VM is too heavy". "Too heavy" is the nearest to short memory; "KVM is not available" is not in the item. GPU shared with others appears as a risk, not a reason (line 798 "the GPU and its memory are shared with everything else on the host"). No root and no group: only as prerequisite, line 55 "rootless Podman". |
| V4 | in the text | 785 | "`create --backend docker --gpu` or `--backend podman --gpu` gives the container all of the host's NVIDIA GPUs". The first screen only names the option: line 60 "For `create --gpu`: the NVIDIA Container Toolkit." |
| X1 | not decided | 7, 3, 14 | Motives not in W1-V4, to be checked against the repository's records: "membership in the host's `docker` group is effectively root"; "for development and tests"; "No host credentials are passed to the VM". |
| X2 | happens | 3 | "libvirt/KVM virtual machines for development and tests, quick to create, reset and destroy". Containers first appear at line 54, as optional. |
| X3 | happens | 3-60 | See the list of terms below. |

### Counts

- Words: first screen 635 (`head -60 | wc -w`), whole text 12645 (`wc -w`); 1236 lines.
- Terms on the first screen that the reader of W1 would not know and the text does not explain there: 27.
  - Lines 1-20: libvirt/KVM; worktree; devcontainer; Docker Compose orchestration; privileged containers; "The guest's image" / guest; VM-local volumes; provisioning.
  - Lines 21-60: `virt-install`; `qemu-img`; `setfacl`; `virtiofsd`; live snapshot (and the snapshot "clean"); SELinux enforcing; `semanage` and `restorecon`; the pool; libvirt's nftables backend; forward policy; cloud-init; `virbr0` / libvirt's bridge; `DOCKER-USER` and conntrack; the `libvirt` group; rootless Podman; `/etc/subuid` and `/etc/subgid`; `--backend`; NVIDIA Container Toolkit; `qemu-system-x86` "only recommends".

## text-P.md

### After the first screen (lines 1-60), before reading on

- **What the tool is:** A command that gives a git checkout a libvirt/KVM virtual machine of its own, made, reset and removed with one command each, with the checkout shared into it. It is used like a devcontainer but is a whole machine with Docker and passwordless `sudo` inside; a list of links at the end names longer-lived VMs, test runs, Claude Code, agent machines and machines in containers.
- **Whom it is for:** The reader is not named. From what is described, it is a developer whose project needs Docker Compose, privileged containers or system settings, or who lets a coding agent such as Claude Code work with root rights and wants the host and its credentials out of the agent's reach.
- **What they would do without it:** The text does not say it as such. It implies a devcontainer, which "stops" before a whole machine, or Docker on the host with membership in the `docker` group, "effectively root on the host", or a person with root rights installing packages for the agent.

### Grades

| Item | Grade | Line | Quote / remark |
|---|---|---|---|
| W1 | absent | 26-28 | The purpose "agent in an isolated place" is on the first screen ("a coding agent such as Claude Code can install a system package ... and what it breaks is the VM"); the reader who does not want to become an expert is nowhere. |
| W2 | absent | - | No statement of what the person does today (agent in the own account, or working out libvirt, Docker, devcontainers). |
| W3 | absent | - | No statement that the existing tools are general and devvm is the worked-out answers. |
| W4 | first screen | 28-29 | "what it breaks is the VM, which `devvm reset` brings back. The VM gets none of the host's credentials". Limits of the barrier on the same screen: line 35 "The VM keeps the host system safe, not the files it shares." Not said: that this is what allows not watching. |
| W5 | absent | - | Nothing on instructions as a weak safeguard. Nearest, about something else: line 787 "so that an agent that is misled has nothing of that person's to act with". |
| W6 | absent; distorted | 974, 169 | Shared host and a colleague's machines are not mentioned. Distorted: "devvm acts only on containers it made (the label `devvm.machine=1`)" (made by devvm, not by this user); "devvm ls # every machine on this host". Readable names exist, without this reason: line 352 "The VM name defaults to `<DEVVM_VM_PREFIX><branch>` of the current checkout". |
| W7 | first screen | 3-4 | "one command makes it, one resets it, one removes it", with the commands at lines 12-16. Not said: the comparison with a devcontainer's configuration file plus Docker commands. |
| W8 | first screen | 4-5 | "goes on where a devcontainer stops: it is a whole machine, so Docker Compose orchestration" |
| W9 | first screen | 14, 54-55 | "devvm ssh # log in; the shell starts in the checkout, at /workspaces/myproject"; "`devvm setup-dev` installs Claude Code and its tools in the VM". Dependencies: line 13 "the project's provisioning". |
| W10 | absent | - | No statement that it just works without reading up. A section "First steps" exists (line 141: three commands) and does not say it. |
| V1 | first screen | 56-57 | "Machines in containers: most of the same commands, without snapshots, with Podman or Docker". Stated in full at line 958. |
| V2 | first screen | 5-7 | "it is a whole machine, so Docker Compose orchestration, privileged containers, kernel and system settings and system-wide installs work in it as on a server". Given as VM against devcontainer, not as VM against container. "As on a server" is the nearest to the stand-in for a bare machine; test environment not said. Further reason not in the item: line 852 "A VM is the choice for an agent whose mistakes must not reach the host". |
| V3 | first screen; distorted | 57 | "with Podman or Docker, where KVM is not available or a VM is too heavy" (again at 853 and 960). "Too heavy" is the nearest to short memory; "KVM is not available" is not in the item. GPU shared with others appears as a risk, not a reason (line 1113 "the GPU and its memory are shared with everything else on the host"). No root and no group: only as prerequisite, line 95 "rootless Podman". |
| V4 | in the text | 1100 | "`create --backend docker --gpu` or `--backend podman --gpu` gives the container all of the host's NVIDIA GPUs". Not on the first screen. |
| X1 | not decided | 7-8, 27-28, 29, 52-53 | Motives not in W1-V4, to be checked against the repository's records: "so that nobody needs membership in the host's `docker` group, which is effectively root"; "without a password or a person with root rights"; "The VM gets none of the host's credentials"; "exits with the test command's status, for scripts and CI". |
| X2 | happens | 3 | "devvm gives a git checkout a virtual machine of its own (libvirt/KVM)". Containers first appear at line 56, in the list of links. |
| X3 | happens | 3-60 | See the list of terms below. |

### Counts

- Words: first screen 613 (`head -60 | wc -w`), whole text 12967 (`wc -w`); 1332 lines.
- Terms on the first screen that the reader of W1 would not know and the text does not explain there: 14.
  - libvirt/KVM; devcontainer; Docker Compose orchestration; privileged containers; base image; cloud-init; the project's provisioning; snapshot ("clean" is shown by use, the word is not explained); worktree; forwarded SSH agent / `ForwardAgent`; "upstream login"; `DEVVM_MOUNTS`; volumes; Podman.
  - Explained where they stand, so not counted: agent machine (lines 44-46), long-lived VMs (50-51), the VM without a shared checkout (41-43).

## Side by side

| Item | text-K.md | text-P.md |
|---|---|---|
| W1 | absent | absent |
| W2 | absent | absent |
| W3 | absent | absent |
| W4 | first screen | first screen |
| W5 | absent | absent |
| W6 | absent; distorted | absent; distorted |
| W7 | first screen | first screen |
| W8 | first screen | first screen |
| W9 | first screen | first screen |
| W10 | absent | absent |
| V1 | first screen | first screen |
| V2 | first screen | first screen |
| V3 | in the text; distorted | first screen; distorted |
| V4 | in the text | in the text |
| X1 | not decided (3 candidates) | not decided (4 candidates) |
| X2 | happens | happens |
| X3 | happens (27 terms) | happens (14 terms) |
| Words, first screen | 635 | 613 |
| Words, whole | 12645 | 12967 |
