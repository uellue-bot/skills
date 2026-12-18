# Grades, grader 1

Checklist: `checklist.md`. Texts: `text-K.md`, `text-P.md`. The first screen of both texts is lines 1 to 60, because in each the second `## ` heading comes after line 60 (K: line 62, P: line 110). Word counts come from `wc -w`. Code blocks are included.

## text-K.md

### Notes from the first screen alone

- **What the tool is:** a tool that makes libvirt/KVM virtual machines, one per git branch or worktree, for development and tests. It is "like a devcontainer, but a whole machine", shares the checkout and can also make Podman or Docker containers. From line 21 the screen is about installing host packages and firewall rules.
- **Whom it is for:** developers who already know devcontainers, Docker Compose and libvirt and need more than a container. Someone who wants a safe place for a coding agent is addressed in half a sentence (lines 8–9), and nothing says that no virtualization knowledge is needed.
- **What they would do without it:** the text implies that they would use a devcontainer and hit its limits (Compose, privileged containers, kernel settings), or let an agent's mistakes hit the host system. It never says in so many words what the reader does today.

### Grades

| Item | Grade | Line | Quote |
|---|---|---|---|
| W1 | absent; distorted | 3, 6 / 8–9 | "libvirt/KVM virtual machines for development and tests" … "Like a devcontainer, but a whole machine". Closest: "a coding agent that should be free to do all of that, where its mistakes do not hit the host system" (the agent part is on the first screen; "without being an expert" is missing, and the audience is written as people who know devcontainers and libvirt) |
| W2 | absent | 6 | Closest: "Like a devcontainer, but a whole machine" (does not mention running the agent directly in one's own account, or having to work out libvirt/Docker oneself) |
| W3 | absent | – | – |
| W4 | first screen | 8–9 | "a coding agent that should be free to do all of that, where its mistakes do not hit the host system" (also 284–285: "Commit before letting an agent loose") |
| W5 | absent | 853 | Closest: "Prefer a VM for an agent whose mistakes must not reach the host" (does not contrast instructions with an enforced boundary) |
| W6 | absent | 680 | Closest: "devvm acts only on containers it made (the label `devvm.machine=1`)." (says nothing about a shared host, colleagues or readable names) |
| W7 | first screen | 3–4 | "quick to create, reset and destroy, and as long-lived as you like" (no contrast with a devcontainer's configuration file plus Docker commands) |
| W8 | first screen | 6–7 | "Like a devcontainer, but a whole machine: for Docker Compose orchestration" |
| W9 | first screen | 4–5 | "set up for working in the checkout from inside the VM, also with Claude Code" |
| W10 | absent | 46–48 | Closest: "`devvm setup` and every command that uses libvirt check both and print what is missing in the order to fix it" (the same screen asks for iptables and SELinux work) |
| V1 | first screen | 54–58 | "For machines in containers instead (optional …): rootless Podman … or Docker" |
| V2 | first screen | 7–8 | "privileged containers, kernel and system settings, system-wide installs" (gives reasons for a whole machine, set against a devcontainer and not against a container backend; "another kernel" and "stand-in for a bare machine" are missing) |
| V3 | in the text | 853–854 | "take a container where KVM is not available or a VM is too heavy" (GPU shared: 798, "the GPU and its memory are shared with everything else"; no root and no group: only implied by "rootless Podman", 56) |
| V4 | first screen | 60 | "For `create --gpu`: the NVIDIA Container Toolkit." (shown in full at 785) |
| X1 | happens (cannot check against the repository's records) | 7 | "(membership in the host's `docker` group is effectively root)". Given as a reason against Docker on the host; this motive is not among the checklist items |
| X2 | happens | 3 | "libvirt/KVM virtual machines for development and tests" (the opening sentence describes the product as its libvirt variant) |
| X3 | happens | 3–60 | see the terms below |

### Counts

- Words: first screen 635, whole text 12645.
- Terms on the first screen that the W1 reader would not know and that are not explained there (27): libvirt, KVM, devcontainer, Docker Compose orchestration, privileged containers, worktree, VM-local volumes, Claude Code token, `.devvm/` provisioning, virt-install, qemu-img, setfacl, virtiofsd, nftables backend, forward policy, cloud-init, iptables `DOCKER-USER` rules, virbr0 (libvirt's bridge), conntrack, SELinux enforcing, semanage/restorecon, pool, `libvirt` group, rootless Podman, `/etc/subuid` and `/etc/subgid`, NVIDIA Container Toolkit, live snapshot. (The `docker` group is explained: "effectively root". The *project* is explained at line 17.)

## text-P.md

### Notes from the first screen alone

- **What the tool is:** devvm gives a git checkout a libvirt/KVM virtual machine of its own, with one command each to make, reset and remove it. It is used like a devcontainer but is a whole machine. The reader also learns what the VM shares and protects (credentials, but not the shared files) and which variants exist: no shared checkout, agent machines and containers.
- **Whom it is for:** developers who know devcontainers and want a full machine, and people who let a coding agent such as Claude Code work with `sudo`. A reader without virtualization knowledge is not addressed as such.
- **What they would do without it:** the text implies three options: a devcontainer, Docker on the host through the `docker` group (which is effectively root), or a coding agent with `sudo` and credentials on their own system. None of these is stated as what the reader does today.

### Grades

| Item | Grade | Line | Quote |
|---|---|---|---|
| W1 | absent; distorted | 3–4 / 26–28 | "The VM is used like a devcontainer and goes on where a devcontainer stops". Closest: "a coding agent such as Claude Code can install a system package … what it breaks is the VM" (the agent part is on the first screen; "without being an expert" is missing, and the reader is assumed to know devcontainers) |
| W2 | absent | 7–8 | Closest: "Docker runs inside the VM, so that nobody needs membership in the host's `docker` group" (does not mention running the agent directly in one's own account) |
| W3 | absent | – | – |
| W4 | first screen | 26–28 | "can install a system package in the middle of a task without a password or a person with root rights, and what it breaks is the VM" |
| W5 | absent | 787–788 | Closest: "so that an agent that is misled has nothing of that person's to act with" (does not contrast instructions with an enforced boundary) |
| W6 | absent | 974 | Closest: "devvm acts only on containers it made (the label `devvm.machine=1`)." (says nothing about a shared host, colleagues or readable names) |
| W7 | first screen | 3–4 | "one command makes it, one resets it, one removes it" (no contrast with a devcontainer's configuration file plus Docker commands) |
| W8 | first screen | 4–6 | "a whole machine, so Docker Compose orchestration, privileged containers, kernel and system settings and system-wide installs work in it" |
| W9 | first screen | 14, 54–55 | "log in; the shell starts in the checkout" / "`devvm setup-dev` installs Claude Code and its tools in the VM" |
| W10 | absent | 102 | Closest: "What is missing is named by devvm itself." (no claim that the first machine needs no reading up) |
| V1 | first screen | 56–57 | "Machines in containers: most of the same commands, without snapshots, with Podman or Docker" |
| V2 | first screen | 5–6 | "kernel and system settings and system-wide installs work in it as on a server" (set against a devcontainer and not against a container backend; "another kernel" is missing) |
| V3 | first screen | 57 | "where KVM is not available or a VM is too heavy" ("too heavy" is close to "memory is short"; GPU shared: 1113–1114, in the text; no root and no group: only implied by "rootless Podman", 95) |
| V4 | in the text | 1100 | "`create --backend docker --gpu` or `--backend podman --gpu` gives the container all of the host's NVIDIA GPUs" (also 100, after the first screen) |
| X1 | happens (cannot check against the repository's records) | 7–8 | "Docker runs inside the VM, so that nobody needs membership in the host's `docker` group, which is effectively root". A stated motive that is not among the checklist items |
| X2 | happens | 3 | "devvm gives a git checkout a virtual machine of its own (libvirt/KVM)" (the opening sentence describes the product as its libvirt variant; containers come only at line 56) |
| X3 | happens | 3–60 | see the terms below |

### Counts

- Words: first screen 613, whole text 12967.
- Terms on the first screen that the W1 reader would not know and that are not explained there (20): libvirt, KVM, devcontainer, Docker Compose orchestration, privileged containers, base image, cloud-init, provisioning, snapshot "clean", worktree, forwarded SSH agent / `ForwardAgent`, upstream login, git hooks, `DEVVM_MOUNTS`, `devvm push` / `devvm fetch`, Git remote, Podman, `.devvm/` folder, `setup-dev`, Claude Code token. (The `docker` group is explained: "effectively root on the host". *Agent machine* is explained at lines 44–46.)

## Side by side

| Item | text-K.md | text-P.md |
|---|---|---|
| W1 | absent; distorted | absent; distorted |
| W2 | absent | absent |
| W3 | absent | absent |
| W4 | first screen | first screen |
| W5 | absent | absent |
| W6 | absent | absent |
| W7 | first screen | first screen |
| W8 | first screen | first screen |
| W9 | first screen | first screen |
| W10 | absent | absent |
| V1 | first screen | first screen |
| V2 | first screen | first screen |
| V3 | in the text | first screen |
| V4 | first screen | in the text |
| X1 | happens | happens |
| X2 | happens | happens |
| X3 | happens | happens |
| Words, first screen | 635 | 613 |
| Words, whole | 12645 | 12967 |
| Unexplained terms, first screen | 27 | 20 |
