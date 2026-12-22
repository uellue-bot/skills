# Grades, run 2: texts F, G, H, J

Method notes
- Checklist: `checklist.md` in this folder. All four texts were read in full, every line, with line numbers. I read them in one batch before writing the first-screen notes, so the "write down before reading on" step was not kept: the notes below were written knowing the whole text.
- First screen = the text up to (not including) its second `## ` heading, or its first 60 lines, whichever is shorter: F lines 1-60, G lines 1-56, H lines 1-60, J lines 1-60.
- Opening = everything before the first `## ` heading: F lines 1-33, G 1-31, H 1-32, J 1-31. Words counted with `wc -w` over those lines (title, code blocks and table cells included).
- Quotes are at most 20 words; "..." marks a cut. "(part)" = the item is said in part only; the grade is the best place where the substance is.
- X1 (changed brief): I do not decide whether it happens. The sentences are listed per text under "X1 sentences".
- Item W6 says devvm "shows and acts on its own machines only". All four texts say `devvm ls` lists every machine on the host. I mark "distorted" only where the text speaks to the other-people question and says otherwise (F, J).

## Text F

First screen notes
- What the tool is: one command that makes and manages a separate machine for a git repository (a libvirt VM by default, or a Podman or Docker container), in which a coding agent or one's own tests can work freely, with whatever could do more damage than the user will absorb kept out of reach. Whom for: people who let an agent work directly on their Linux workstation and are uneasy about it, who know only git, a shell and an ssh key.
- Without it: the agent runs as its user with that user's ssh keys, tokens and files in reach, so its steps must be watched; or the user makes a machine by hand (libvirt, a development container, a container) and takes the system, login, repository and reach decisions alone.

| Item | Grade | Line | Quote |
|---|---|---|---|
| W1 | first screen | 7-8, 14-15 | "without becoming an expert in virtual machines or containers first"; "for people who let a coding agent work directly on their Linux workstation" |
| W2 | first screen | 17-18, 36-37 | "the agent runs as its user, with that user's ssh keys, tokens and files in reach"; "libvirt by hand or ..., a development container, a container by hand" |
| W3 | in the text (part) | 74-75 | "the general tools ask their user to know first what to want from them for this purpose" (no "capable", no "worked out once"; L19 "devvm has made them") |
| W4 | first screen | 5-7 | "with what could do more damage than its user is willing to absorb kept out of reach" |
| W5 | absent | (75-76) | nearest: "an agent has to be surrounded by barriers before it can be left to work unwatched"; no contrast with instructions |
| W6 | first screen; distorted | 56-59 | "Docker's shows ids for names it made up, and each removes whichever is named without a question"; distorted: "`devvm ls` lists every machine of the host too" (58) |
| W7 | first screen | 3-4 | "devvm is one command that makes and manages a separate machine for working on a git repository" (no devcontainer-needs-config-plus-Docker contrast) |
| W8 | absent | - | table L192 lists "Docker and Docker Compose" inside a VM, not as a reason |
| W9 | in the text | 77-78 | "a VM that works, with the repository, its dependencies, Claude Code and the commands for the VM's life" |
| W10 | first screen | 7-8, 15 | "without becoming an expert in virtual machines or containers first"; "It asks no more of them than git, a shell and an ssh key" |
| V1 | first screen | 3-5 | "by default a virtual machine (run by libvirt), or a container run by Podman or Docker" |
| V2 | absent | (189-191) | table facts only ("Kernel: its own", "sudo without a password"), no "choose a VM when" |
| V3 | in the text | 197-199, 235-236 | "A container fits where memory is short ..., a GPU is to be shared, or libvirt cannot be installed"; Podman "without root rights or a special group" |
| V4 | in the text | 194, 242 | "`--gpu`: the host's NVIDIA GPUs, which other users keep using" |
| X1 | (listed below, not decided) | | |
| X2 | no | | described as "one command that makes and manages a separate machine", VM named as the default |
| X3 | yes, in part | | terms listed under Counts |

X1 sentences (motive / what the author wanted)
- L74-76: "devvm exists because its author found that the general tools ask their user to know first what to want from them for this purpose, and that an agent has to be surrounded by barriers before it can be left to work unwatched."
- L76-78: "It began as a script that brings up a VM for one project's services and tests; what its author wanted was a VM that works, with the repository, its dependencies, Claude Code and the commands for the VM's life."
- Purpose/audience, for completeness: L5-8 "It lets a coding agent, or one's own tests and services, work freely in that machine, with what could do more damage than its user is willing to absorb kept out of reach, and without becoming an expert in virtual machines or containers first." L14-15 "It is for people who let a coding agent work directly on their Linux workstation and have become uneasy about it."
- Pointer only, no statement: L307-308 "design/requirements.md and design/spec.md: why devvm is built as it is".

Counts
- Opening: 292 words. First screen: 606 words. Whole text: 2770 words.
- Terms a W1 reader would not know, not explained on the first screen: libvirt (L4, never glossed), Podman (L4), "pinned build" (L21), sha256 (L42), host key (L46), forwarding of the ssh agent, X11 and local commands (L53-54), linked worktree (L50), "ids" of the user (L51). Explained on the screen: "agent machine" (L10-12), "checkout" (L9).
- In the opening only (lines 1-33): libvirt, Podman, "pinned build".

## Text G

First screen notes
- What the tool is: a command-line tool for Linux workstations that sets up a machine for a git checkout with one command and manages it by name afterwards; a VM by default, or a Podman or Docker container (explained as programs that run containers), with the project's dependencies in it, the checkout shared in, none of the workstation's credentials, and Claude Code added by a second command. Whom for: people who let a coding agent work on their code, are uneasy about what it can reach, and do not want to become experts in VMs or containers first.
- Without it: the agent runs on the workstation with whatever its user can use (SSH keys, logins, other projects), or in a devcontainer (explained) or a hand-made VM, each set up and kept with tools of their own.

| Item | Grade | Line | Quote |
|---|---|---|---|
| W1 | first screen | 11-13 | "do not want to become experts in virtual machines or containers first" |
| W2 | first screen | 15-18 | "the agent runs on the workstation itself, where a command it may run can use whatever its user can" |
| W3 | absent | (34-35) | nearest: "without first learning the tools underneath"; no "general and capable", no "know what one wants" |
| W4 | first screen | 36-37 | "an agent can only be left to work when what could do real damage is out of its reach" |
| W5 | absent | - | |
| W6 | first screen (part) | 27 | "Machines have names, not ids." (no host-shared-with-others point, no own-machines-only claim) |
| W7 | first screen | 3-4 | "sets up a working machine for a git checkout with one command and manages it by name from then on" |
| W8 | absent | - | table L50 mentions Docker inside a container, not Compose projects |
| W9 | first screen | 4-8, 25-26, 34-35 | "One command makes a machine that works."; "a second command adds Claude Code" |
| W10 | first screen | 12-13, 34-35 | "wanted "some VM that works" ... without first learning the tools underneath" |
| V1 | first screen | 4-6 | "The machine is a virtual machine by default, or a container run by Podman or Docker" |
| V2 | absent | - | |
| V3 | in the text (part) | 171 | "A workstation without libvirt or without the rights for it; the host's NVIDIA GPUs in the machine" (no memory, no GPU shared with others) |
| V4 | in the text | 171, 297 | "`create --backend podman` or `docker`, `--gpu`" |
| X1 | (listed below, not decided) | | |
| X2 | no | | |
| X3 | yes, in part | | terms listed under Counts |

X1 sentences
- L34-35: "devvm's author wanted "some VM that works" with the repository, its dependencies, Claude and commands for the machine's life, without first learning the tools underneath."
- L36-38: "It became a tool for others from the view that an agent can only be left to work when what could do real damage is out of its reach, and that most people will run agents directly on their workstation unless isolating them is a very short path."
- Purpose/audience, for completeness: L11-13 "It is for people who let a coding agent work on their code, have become uneasy about what it can reach, and do not want to become experts in virtual machines or containers first."

Counts
- Opening: 295 words. First screen: 910 words. Whole text: 3778 words.
- Terms not explained on the first screen: `virt-install` (L45), `virsh snapshot-revert`, `virsh domifaddr`, `virsh undefine` (L46, 49, 52), "snapshot" (used L46; glossed only at L136, off the screen), "first-boot configuration" (L48), `--privileged` (L50), the host's Docker socket (L50), SSH agent (L51), `site.env` (L51), "base image" (L52), "ids" (L27, L48). Explained on the screen: Podman (L5-6), devcontainer (L16-17). libvirt is not named on the first screen.
- In the opening only (lines 1-31): "ids" (L27); nothing else.

## Text H

First screen notes
- What the tool is: a command-line tool that gives a git checkout a Linux machine of its own on the same workstation, by default a libvirt/KVM VM or on request a Podman or Docker container, with the checkout shared in and login over SSH. Whom for: work on a Linux workstation that needs root, system packages or Docker for a project's services and tests, done by a person or a coding agent.
- Without it: that work runs directly on the workstation, or in a container made for the project (or a VM made by hand with libvirt's tools, L38); the workstation's SSH keys, logins and tokens are then reachable by whatever runs as the user.

| Item | Grade | Line | Quote |
|---|---|---|---|
| W1 | absent; distorted | 7-9 | audience given as "work ... that needs root, system packages or Docker for a project's services and tests, done by a person or a coding agent"; no "not an expert" |
| W2 | first screen | 8-9, 36-38 | "that work runs directly on the workstation, or in a container made for the project"; VM "made by hand with libvirt's own tools" |
| W3 | absent | - | |
| W4 | absent | (15-17) | nearest: "The workstation's credentials stay out."; no damage ceiling, no "left unwatched" |
| W5 | absent | - | |
| W6 | first screen | 54, 18-19 | "A command acts on the machine named after the clone's folder and the branch, which `ls` marks."; row "Could I hit someone else's machine?" |
| W7 | first screen | 3-4, 24-27 | "gives a git checkout a Linux machine of its own"; `create`, `ssh`, `reset`, `destroy`; row 53 "no `devcontainer` command removes it" |
| W8 | absent | - | |
| W9 | in the text | 52, 221 | "`create` returns when the packages and the project's set-up script are done" (first screen); "installs Claude Code with a set of tools" (221) |
| W10 | absent | (95-96) | nearest: "each time devvm says what to do"; no novice or no-reading-up point |
| V1 | first screen | 3-5 | "by default a libvirt/KVM virtual machine, or on request a Podman or Docker container" |
| V2 | absent | (173) | "a VM: its own kernel, Docker inside, snapshots" is a fact, not a reason to choose |
| V3 | absent | (173, 207) | "no libvirt needed"; "needs no libvirt and can get the host's NVIDIA GPUs"; no memory, shared GPU or no-root reason |
| V4 | in the text | 207 | "can get the host's NVIDIA GPUs (`--gpu`; no end-to-end test covers it)" |
| X1 | (listed below, not decided) | | |
| X2 | no | | |
| X3 | yes, in part | | terms listed under Counts |

X1 sentences
- None found. The text states no author motive; `grep` for author/wanted/because/exists/began/reason finds nothing of that kind. Closest, for completeness (purpose/audience): L7-9 "It serves work on a Linux workstation that needs root, system packages or Docker for a project's services and tests, done by a person or a coding agent."

Counts
- Opening: 259 words. First screen: 1050 words. Whole text: 2937 words.
- Terms not explained on the first screen: libvirt/KVM (L4), Podman (L4), SSH agent (L17), kernel (L13), `virt-install` and `virsh` (L38, named only as "libvirt's own tools"), SHA-256 (L44), "pinned" (L43), host key (L46-47), "privileged" (L47), user and group id "1000" (L48), Docker daemon (L54), worktree (L18), "VM" (used L12, defined L38). Explained on the screen: cloud image (L43), cloud-init (L47, as "first-boot configuration"), snapshot (L51), devcontainer command (L37).
- In the opening only (lines 1-32): libvirt/KVM, Podman, SSH agent, kernel, worktree, "VM" (used before its definition).

## Text J

First screen notes
- What the tool is: a command-line tool that gets an isolated machine up for working on a git repository with a coding agent, with little to set up: one command makes it, a second puts Claude Code in, a few more start, stop, list and remove machines by readable names. It is a Debian 13 VM (libvirt/KVM, glossed as "Linux's own virtualisation") per branch by default, or with one option a Podman or Docker container, which with another option can use the NVIDIA GPUs. Whom for: people who work with coding agents on a Linux computer and are not virtualisation or container experts.
- Without it: the agent runs on the workstation and can reach every file its user can edit; or one makes such a machine by hand (choose a system to download, compose options, find how to log in), or uses a devcontainer (explained as a container an editor builds from a configuration file).

| Item | Grade | Line | Quote |
|---|---|---|---|
| W1 | first screen | 13-14 | "for people who work with coding agents on a Linux computer and are not virtualisation or container experts" |
| W2 | first screen | 16-17, 20-21, 37-39 | "An agent run directly on the workstation can reach every file its user can edit."; "Making such a machine by hand means choosing a system to download" |
| W3 | in the text | 68-71 | "these tools are more general and more capable than this task needs: one has to know what one wants from them"; "devvm is that knowledge fixed in a tool for one purpose" |
| W4 | first screen (part) | 34-36 | "so that what it does there cannot damage the workstation or other people's things on it" (no "so it can be left unwatched") |
| W5 | absent | - | |
| W6 | first screen; distorted | 50, 313-314 | "`devvm ls`: one table, names made of repository and branch, `*` on the machine of this checkout"; distorted: "`devvm ls` lists their machines too, `-n NAME` acts on any of them" |
| W7 | first screen | 4-6, 44 | "one command makes the machine, a second puts Claude Code ..., and a few more start, stop, list and remove machines by names one can read"; devcontainer: "Install Docker and an editor extension, then write a configuration file." |
| W8 | absent | - | |
| W9 | first screen | 4-5, 20-21 | "one command makes the machine, a second puts Claude Code and its tools into it" |
| W10 | first screen | 4, 13-14 | "with little to set up"; "are not virtualisation or container experts" |
| V1 | first screen | 7-10 | "By default the machine is a virtual machine ...; with one option it is a Podman or Docker container instead" |
| V2 | in the text | 261-263 | "a virtual machine when the work needs another kernel, full root rights, or a test environment that behaves like a computer of its own" |
| V3 | in the text | 263-265 | "a container to go easy on memory, to use the GPU without taking it from the computer's other users, or where the person has no special group or root rights" |
| V4 | first screen | 8-10 | "with a further option can use the computer's NVIDIA GPUs" |
| X1 | (listed below, not decided) | | |
| X2 | no | | |
| X3 | yes, in part | | terms listed under Counts |

X1 sentences
- L66-67: "devvm began as a script that brought up a virtual machine for one project."
- L67-68: "Its author had run agents directly on the workstation, then in a devcontainer, and then looked at setting up virtual machines by hand."
- L68-71: "The author's finding was that these tools are more general and more capable than this task needs: one has to know what one wants from them, and how to use them, before working on code with them is reasonably safe."
- L70-73: "devvm is that knowledge fixed in a tool for one purpose, meant as a path easy enough that colleagues take it instead of running agents directly on the workstation."
- L261-265: "The author's reasons for each: a virtual machine when the work needs another kernel, full root rights, or a test environment that behaves like a computer of its own; a container to go easy on memory, to use the GPU without taking it from the computer's other users, or where the person has no special group or root rights."
- L265-266: "On the last, the author is not sure how far the rootless way reaches"
- L267-268: "The author counts the list for containers as not yet complete."
- Purpose/audience, for completeness: L13-14 "It is for people who work with coding agents on a Linux computer and are not virtualisation or container experts." L34-36 "The table follows one task: a coding agent works on a repository in a machine apart from the workstation, so that what it does there cannot damage the workstation or other people's things on it."

Counts
- Opening: 264 words. First screen: 1213 words. Whole text: 4283 words.
- Terms not explained on the first screen: Podman (L9), Docker (L9, named only), "agent machine" (L10, named in a pointer, explained at L121 and L292), "snapshot" (L51; glossed at L147, off the screen), "volumes" (L52), "ids" (L50), "served with root's rights" (L49), "the Docker group" (L49, 53). Explained on the screen: libvirt/KVM (L7-8), devcontainer (L37-38), checkout (L39-40), libvirt as the shared one (L49).
- In the opening only (lines 1-31): Podman, "agent machine".

## All texts side by side (grades only)

| Item | F | G | H | J |
|---|---|---|---|---|
| W1 | first screen | first screen | absent (distorted) | first screen |
| W2 | first screen | first screen | first screen | first screen |
| W3 | in the text (part) | absent | absent | in the text |
| W4 | first screen | first screen | absent | first screen (part) |
| W5 | absent | absent | absent | absent |
| W6 | first screen (distorted) | first screen (part) | first screen | first screen (distorted) |
| W7 | first screen | first screen | first screen | first screen |
| W8 | absent | absent | absent | absent |
| W9 | in the text | first screen | in the text | first screen |
| W10 | first screen | first screen | absent | first screen |
| V1 | first screen | first screen | first screen | first screen |
| V2 | absent | absent | absent | in the text |
| V3 | in the text | in the text (part) | absent | in the text |
| V4 | in the text | in the text | in the text | first screen |
| X1 | sentences listed | sentences listed | none found | sentences listed |
| X2 | no | no | no | no |
| X3 | in part | in part | in part | in part |
