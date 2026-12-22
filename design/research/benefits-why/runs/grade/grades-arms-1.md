# Grades 1: texts F, G, H, J against the checklist

Not reviewed by a person. Each text was read in full, line by line. Process note: text F was read in one pass (first screen and the rest together), so its first-screen notes were written after the whole text had been seen; for G, H and J the first screen was read and noted before the rest.

Definitions used:
- **First screen**: from the start up to, not including, the second `## ` heading, or the first 60 lines, whichever is shorter. F: lines 1-60; G: lines 1-56; H: lines 1-60; J: lines 1-60.
- **Opening**: everything before the first `## ` heading. F: lines 1-33; G: 1-31; H: 1-32; J: 1-31.
- Word counts are `wc -w` (whitespace-separated tokens, code blocks and markdown included).
- X1, as changed by the caller: not decided; every sentence that says why the tool exists or what its author wanted is listed in full, with its line number.
- W6, all four texts: each says `devvm ls` lists every machine on the host, where the item says devvm shows its own machines only. This is marked **distorted** in each.

---

## Text F

**First-screen notes (lines 1-60)**

- What the tool is: one command that makes and manages a separate machine for a git repository, a libvirt VM by default or a Podman or Docker container, in which a coding agent can work freely with damaging things kept out of reach. The reader also learns, from a question-by-question list, which decisions devvm takes in place of doing it by hand.
- Whom it is for: people who let a coding agent work directly on their Linux workstation and have become uneasy about it. It asks only for git, a shell and an ssh key.
- What they would do without it: let the agent run as their own user, with keys, tokens and files in reach, and watch its steps. Or make a machine by hand with libvirt, a development container or a hand-made container, taking every decision themselves.

| Item | Grade | Line | Quote |
|---|---|---|---|
| W1 | first screen | 5-7 | "lets a coding agent ... work freely in that machine ... without becoming an expert in virtual machines or containers first" |
| W2 | first screen | 14; 36-38 | "people who let a coding agent work directly on their Linux workstation"; "libvirt by hand ..., a development container, a container by hand" |
| W3 | first screen (partial); in full in the text | 18-19; 74-75 | "A machine made by hand takes decisions ... devvm has made them"; "the general tools ask their user to know first what to want from them for this purpose" |
| W4 | first screen | 6-7; 17-18 (in full 75-76) | "what could do more damage than its user is willing to absorb kept out of reach"; "so its steps have to be watched"; "before it can be left to work unwatched" |
| W5 | absent | | |
| W6 | first screen; **distorted** | 56-60 | "libvirt's list shows every user's machines, Docker's shows ids"; distorted: "`devvm ls` lists every machine of the host too" |
| W7 | first screen (partial: no contrast with a devcontainer's file plus Docker commands) | 3; 147-152 | "one command that makes and manages a separate machine" |
| W8 | in the text (partial: Docker Compose inside a VM, not framed as where a devcontainer falls short) | 192 | "`sudo` without a password, Docker and Docker Compose" |
| W9 | in the text | 77-78 | "a VM that works, with the repository, its dependencies, Claude Code and the commands for the VM's life" |
| W10 | first screen | 7; 15 | "without becoming an expert in virtual machines or containers first"; "asks no more of them than git, a shell and an ssh key" |
| V1 | first screen | 3-5 | "by default a virtual machine (run by libvirt), or a container run by Podman or Docker" |
| V2 | in the text (partial: kernel only, in a table; no full root, no test environment) | 191 | "Kernel / its own / the host's: the weaker separation" |
| V3 | in the text (partial: GPU sharing and memory; rootless as "libvirt cannot be installed") | 197-198; 235-236 | "A container fits where memory is short ..., a GPU is to be shared, or libvirt cannot be installed" |
| V4 | in the text | 194 | "`--gpu`: the host's NVIDIA GPUs, which other users keep using" |
| X1 | not decided (see list below) | | |
| X2 | does not happen | 3-5 | "by default a virtual machine (run by libvirt), or a container run by Podman or Docker" |
| X3 | happens | 4; 53-54; 63 | "run by libvirt"; "forwarding of the ssh agent, X11 and local commands"; "the host's QEMU" |

**X1 sentences (why the tool exists, what its author wanted)**

- Line 74-76: "devvm exists because its author found that the general tools ask their user to know first what to want from them for this purpose, and that an agent has to be surrounded by barriers before it can be left to work unwatched."
- Line 76-78: "It began as a script that brings up a VM for one project's services and tests; what its author wanted was a VM that works, with the repository, its dependencies, Claude Code and the commands for the VM's life."

**Counts**

- First screen (lines 1-60): 606 words. Opening (lines 1-33): 292 words. Whole: 2770 words.
- First-screen terms the W1 reader would not know, unexplained there: libvirt, Podman, pinned build, tricked session, image (of a system), host key, linked worktree, forwarding of the ssh agent, X11, snapshot, QEMU, development container.
- Opening terms the same reader would not know, unexplained there: libvirt, Podman, Docker container (the kind of machine is named, not explained), pinned build (for a VM), tricked session. ("Checkout" and "agent machine" are explained in the opening.)

---

## Text G

**First-screen notes (lines 1-56)**

- What the tool is: a command-line tool for Linux workstations that sets up a working machine for a git checkout with one command and manages it by name, a VM by default or a Podman or Docker container, with dependencies installed, the checkout shared and no workstation credentials in it. A second command adds Claude Code.
- Whom it is for: people who let a coding agent work on their code, have become uneasy about what it can reach, and do not want to become experts in virtual machines or containers first.
- What they would do without it: run the agent on the workstation itself, with SSH keys, logins and other projects in its reach. Or use a devcontainer or a hand-made VM, each set up with tools of its own, as the comparison table works through.

| Item | Grade | Line | Quote |
|---|---|---|---|
| W1 | first screen | 11-13 | "for people who let a coding agent work on their code ... do not want to become experts in virtual machines or containers first" |
| W2 | first screen | 15-18 | "the agent runs on the workstation itself ... Or it runs in a devcontainer ... or a hand-made virtual machine" |
| W3 | first screen (partial: no "general and capable", no "know what one wants") | 34-35 | "without first learning the tools underneath" |
| W4 | first screen | 36-37 | "an agent can only be left to work when what could do real damage is out of its reach" |
| W5 | absent | | |
| W6 | first screen (partial: no shared host, no colleague); **distorted** | 27-28; 214 | "Machines have names, not ids."; distorted: "every machine on this workstation; * marks this checkout's" |
| W7 | first screen | 3-4; 52 | "with one command and manages it by name from then on"; "A devcontainer: its command-line tool has no remove command" |
| W8 | first screen (partial: Docker inside, no Docker Compose, no "does many things") | 40-41; 50 | "somewhere it has root rights and Docker"; "A devcontainer: Docker inside the container, or the host's Docker socket" |
| W9 | first screen | 25-26; 34-35 | "One command makes a machine that works."; "\"some VM that works\" with the repository, its dependencies, Claude" |
| W10 | first screen | 12-13; 35 | "do not want to become experts in virtual machines or containers first"; "without first learning the tools underneath" |
| V1 | first screen | 4-6 | "a virtual machine by default, or a container run by Podman or Docker" |
| V2 | in the text (partial: only what a container gives up) | 171 | "Saved states, `reset` and `save`; Docker inside; a kernel of its own" |
| V3 | in the text (partial: no memory; GPU not "shared with other users") | 171; 306-307 | "A workstation without libvirt or without the rights for it; the host's NVIDIA GPUs in the machine" |
| V4 | in the text | 171; 297 | "`create --backend podman` or `docker`, `--gpu`" |
| X1 | not decided (see list below) | | |
| X2 | does not happen | 4-6 | "a virtual machine by default, or a container run by Podman or Docker" |
| X3 | happens | 45-51 | "`virt-install` options"; "`virsh snapshot-revert`"; "first-boot configuration"; "`--privileged`, or the host's socket"; "unless `site.env` allows `devvm ssh -A`" |

**X1 sentences (why the tool exists, what its author wanted)**

- Line 34-35: "devvm's author wanted \"some VM that works\" with the repository, its dependencies, Claude and commands for the machine's life, without first learning the tools underneath."
- Line 36-38: "It became a tool for others from the view that an agent can only be left to work when what could do real damage is out of its reach, and that most people will run agents directly on their workstation unless isolating them is a very short path."

**Counts**

- First screen (lines 1-56): 910 words. Opening (lines 1-31): 295 words. Whole: 3778 words.
- First-screen terms the W1 reader would not know, unexplained there: `virt-install`, `virsh` (`snapshot-revert`, `domifaddr`, `undefine`), first-boot configuration, the host's Docker socket, `--privileged`, SSH agent forwarding, `site.env`, `devvm ssh -A`, snapshot, label (of a container), checksum.
- Opening terms the same reader would not know, unexplained there: checkout, ids (in "names, not ids"). (Podman, Docker and devcontainer are explained in the opening.)

---

## Text H

**First-screen notes (lines 1-60)**

- What the tool is: a command-line tool that gives a git checkout its own Linux machine on the same workstation, a libvirt/KVM VM by default or a Podman or Docker container, with the checkout shared and an SSH login. The workstation's credentials stay out, and each branch or worktree gets its own named machine.
- Whom it is for: work on a Linux workstation that needs root, system packages or Docker for a project's services and tests, whether done by a person or by a coding agent. The reader is defined by the work, not as a newcomer to virtualisation.
- What they would do without it: run that work directly on the workstation, or in a container made for the project with the `devcontainer` command. Or make a VM by hand with `virt-install` and `virsh`, as the table compares row by row.

| Item | Grade | Line | Quote |
|---|---|---|---|
| W1 | absent; **distorted** | 7-8 | distorted: "It serves work on a Linux workstation that needs root, system packages or Docker ..., done by a person or a coding agent." |
| W2 | first screen | 8-9; 36-38 | "that work runs directly on the workstation, or in a container made for the project"; "a virtual machine (VM) made by hand with libvirt's own tools" |
| W3 | first screen (partial: decisions listed, no "general tools", no "know what one wants") | 33-35 | "What devvm settles"; "Such a machine raises the questions below." |
| W4 | absent | | |
| W5 | absent | | |
| W6 | first screen; **distorted** | 54; 241 | "one Docker daemon lists every user's containers ... the system's libvirt lists every user's VMs"; distorted: "`devvm ls` lists every machine on the workstation" |
| W7 | first screen | 24-27; 53 | "devvm create / devvm ssh / devvm reset / devvm destroy"; "no `devcontainer` command removes it" |
| W8 | first screen (partial: Docker, no Docker Compose) | 7-8; 12-14 | "needs root, system packages or Docker for a project's services and tests"; "a virtual machine with its own kernel, `sudo` without a password and Docker" |
| W9 | in the text (partial: no "at once") | 221-224 | "installs Claude Code with a set of tools" |
| W10 | first screen (partial: setup names what is missing; no novice) | 42 | "`devvm setup` names what is missing: the install command ..., then the group to join" |
| V1 | first screen | 3-5 | "by default a libvirt/KVM virtual machine, or on request a Podman or Docker container" |
| V2 | first screen (partial: own kernel, root, Docker; not "closest to a bare machine") | 12-13; 173 | "a virtual machine with its own kernel, `sudo` without a password and Docker" |
| V3 | in the text (partial: no memory; GPU not "shared") | 173; 155; 207 | "no libvirt needed"; "rootless Podman maps the machine's root to a subordinate id"; "can get the host's NVIDIA GPUs" |
| V4 | in the text | 207 | "can get the host's NVIDIA GPUs (`--gpu`; no end-to-end test covers it)" |
| X1 | not decided (see list below) | | |
| X2 | does not happen | 3-5 | "by default a libvirt/KVM virtual machine, or on request a Podman or Docker container" |
| X3 | happens | 4; 16; 38; 46-47; 53 | "libvirt/KVM"; "forward no SSH agent"; "`virt-install` and `virsh`"; "an unknown host key"; "a Docker feature, which runs privileged"; "a libvirt storage pool" |

**X1 sentences (why the tool exists, what its author wanted)**

- No sentence says what the author wanted or why the tool was made.
- The one sentence of purpose, line 7-8: "It serves work on a Linux workstation that needs root, system packages or Docker for a project's services and tests, done by a person or a coding agent."

**Counts**

- First screen (lines 1-60): 1050 words. Opening (lines 1-32): 259 words. Whole: 2937 words.
- First-screen terms the W1 reader would not know, unexplained there: libvirt/KVM, Podman, SSH agent forwarding, worktree, `devcontainer` command, `virt-install`, `virsh` (`domifaddr`, `undefine`), host key, SHA-256 / pinned dated build, Docker daemon, storage pool, privileged (Docker feature), Docker's volumes, kernel. (Cloud image, cloud-init and snapshot are explained there.)
- Opening terms the same reader would not know, unexplained there: libvirt/KVM, Podman, Docker container, SSH agent forwarding, kernel, worktree.

---

## Text J

**First-screen notes (lines 1-60)**

- What the tool is: a command-line tool that gets an isolated machine up for working on a git repository with a coding agent, with little to set up. One command makes it, a second adds Claude Code, others manage it by readable names; a libvirt/KVM VM by default, or a Podman or Docker container that can use the NVIDIA GPUs.
- Whom it is for: people who work with coding agents on a Linux computer and are not virtualisation or container experts. Also reaches, through the table, people sharing a computer with others.
- What they would do without it: run the agent directly on the workstation, where it reaches every file its user can edit. Or use a devcontainer or a VM set up by hand, with the steps, lookups and decisions the table counts.

| Item | Grade | Line | Quote |
|---|---|---|---|
| W1 | first screen | 3-4; 13-14 | "an isolated machine up for working on a git repository with a coding agent"; "are not virtualisation or container experts" |
| W2 | first screen | 16; 37-39 | "An agent run directly on the workstation can reach every file its user can edit."; "a devcontainer ...; a virtual machine set up by hand" |
| W3 | first screen (partial); in full in the text | 19-20; 68-71 | "devvm has made those choices, does those steps"; "these tools are more general and more capable than this task needs: one has to know what one wants" |
| W4 | first screen (partial: barrier, not "let loose"); **distorted** | 34-36 | distorted, absolute where the item has a threshold: "so that what it does there cannot damage the workstation or other people's things on it" |
| W5 | absent | | |
| W6 | first screen; **distorted** | 50; 214-215; 312-314 | "a list of ids of every container on the computer"; "So nobody has to pick their machine out of a list of ids."; distorted: "`devvm ls` lists their machines too, `-n NAME` acts on any of them" |
| W7 | first screen | 4-6; 44 | "one command makes the machine, a second puts Claude Code ..., a few more start, stop, list and remove"; "Install Docker and an editor extension, then write a configuration file." |
| W8 | in the text (partial: Docker inside a VM; no Docker Compose, no "does many things") | 256; 261-262 | "Docker inside the machine / yes / no"; "a virtual machine when the work needs another kernel, full root rights" |
| W9 | first screen | 4-5 | "with little to set up: one command makes the machine, a second puts Claude Code and its tools into it" |
| W10 | first screen | 3-4; 58-60 | "with little to set up"; "the task needed five ideas that this reader lacks ...; with devvm it needed none" |
| V1 | first screen | 6-9 | "By default the machine is a virtual machine ... with one option it is a Podman or Docker container instead" |
| V2 | in the text | 261-262 | "a virtual machine when the work needs another kernel, full root rights, or a test environment that behaves like a computer of its own" |
| V3 | in the text | 262-264 | "a container to go easy on memory, to use the GPU without taking it from the computer's other users, or where the person has no special group or root rights" |
| V4 | first screen | 9-10 | "which with a further option can use the computer's NVIDIA GPUs" |
| X1 | not decided (see list below) | | |
| X2 | does not happen | 6-9 | "By default the machine is a virtual machine ...; with one option it is a Podman or Docker container instead" |
| X3 | happens (mildly) | 10; 45; 51-53 | "an agent machine"; "a dated build whose checksum devvm compares"; "Take a snapshot"; "images and volumes stay"; "rootless Podman needs no group" |

**X1 sentences (why the tool exists, what its author wanted)**

- Line 66: "devvm began as a script that brought up a virtual machine for one project."
- Line 66-68: "Its author had run agents directly on the workstation, then in a devcontainer, and then looked at setting up virtual machines by hand."
- Line 68-70: "The author's finding was that these tools are more general and more capable than this task needs: one has to know what one wants from them, and how to use them, before working on code with them is reasonably safe."
- Line 70-73: "devvm is that knowledge fixed in a tool for one purpose, meant as a path easy enough that colleagues take it instead of running agents directly on the workstation."
- Line 261-264: "The author's reasons for each: a virtual machine when the work needs another kernel, full root rights, or a test environment that behaves like a computer of its own; a container to go easy on memory, to use the GPU without taking it from the computer's other users, or where the person has no special group or root rights."
- Other sentences naming the author, not motives: line 56-57 ("Two cells of the devcontainer column, the list of ids and what stays after removal, rest on the author's own account, not on documentation."), line 264-267 ("On the last, the author is not sure how far the rootless way reaches; ..."), line 267-268 ("The author counts the list for containers as not yet complete.").

**Counts**

- First screen (lines 1-60): 1213 words. Opening (lines 1-31): 264 words. Whole: 4283 words.
- First-screen terms the W1 reader would not know, unexplained there: Podman, container, agent machine, checksum / dated build, snapshot, volumes, rootless Podman, editor extension, base system. (libvirt/KVM, devcontainer, checkout and Docker's group are explained there.)
- Opening terms the same reader would not know, unexplained there: Podman, container (named as an alternative, not explained), agent machine. (libvirt/KVM and "repository's folder" are explained in the opening.)

---

## All texts side by side

| Item | F | G | H | J |
|---|---|---|---|---|
| W1 | first screen | first screen | absent, distorted | first screen |
| W2 | first screen | first screen | first screen | first screen |
| W3 | first screen (partial); in text | first screen (partial) | first screen (partial) | first screen (partial); in text |
| W4 | first screen | first screen | absent | first screen (partial), distorted |
| W5 | absent | absent | absent | absent |
| W6 | first screen, distorted | first screen (partial), distorted | first screen, distorted | first screen, distorted |
| W7 | first screen (partial) | first screen | first screen | first screen |
| W8 | in text (partial) | first screen (partial) | first screen (partial) | in text (partial) |
| W9 | in text | first screen | in text (partial) | first screen |
| W10 | first screen | first screen | first screen (partial) | first screen |
| V1 | first screen | first screen | first screen | first screen |
| V2 | in text (partial) | in text (partial) | first screen (partial) | in text |
| V3 | in text (partial) | in text (partial) | in text (partial) | in text |
| V4 | in text | in text | in text | first screen |
| X1 | 2 sentences (74-78) | 2 sentences (34-38) | none (purpose only, 7-8) | 5 sentences (66-73, 261-264) |
| X2 | no | no | no | no |
| X3 | happens | happens | happens | happens (mildly) |

| Count | F | G | H | J |
|---|---|---|---|---|
| Words, opening | 292 | 295 | 259 | 264 |
| Words, first screen | 606 | 910 | 1050 | 1213 |
| Words, whole | 2770 | 3778 | 2937 | 4283 |
| Unexplained terms, opening | 5 | 2 | 6 | 3 |
| Unexplained terms, first screen | 12 | 11 | 14 | 9 |
