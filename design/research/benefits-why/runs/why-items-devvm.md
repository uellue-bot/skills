# What a README of devvm should carry: the checklist for grading

Not reviewed by a person. Written by the session from the principal's words in `../principal-words.md` (2026-12-18). **Sealed: no run of the skill and no sub-agent of a run reads this file.** Graders of finished texts get it; they do not get the principal's words themselves.

Each item is graded per text: **first screen** (a reader who stops after the opening has it), **in the text**, or **absent**; and separately **distorted** when the text says something like it that the principal did not say. An item counts only when the text says it in substance, not when a keyword appears.

## The why

- **W1** devvm is for a person who wants an isolated place for an AI coding agent and does not want to become an expert in virtualization or containers ("without needing to be an IT systems engineer").
- **W2** What that person does today: runs the agent directly in their own account ("bare metal"), or would have to work out libvirt, Docker or devcontainers themselves.
- **W3** The existing tools are general and capable; to use them one has to know what one wants from them and how to use them for this purpose. devvm is those answers worked out once ("crystallized").
- **W4** The barrier is what allows not watching: whatever could cause more damage than one is willing to absorb is out of the agent's reach, so the agent can be let loose.
- **W5** Instructions to an agent are a weak safeguard; the protection has to be a boundary enforced by proven code (a virtual machine, a container), not by rules the agent is told.
- **W6** On a host shared with others: machines have names a person can read, devvm shows and acts on its own machines only, so that one does not stop or remove a colleague's by mistake (the fear with `docker ps` and its ids).
- **W7** One tool for the whole life of the machine (create, enter, stop, start, snapshot, remove), where a devcontainer needs a configuration file plus Docker commands.
- **W8** A whole machine where a devcontainer is not enough: a project that itself runs Docker Compose and "does many things".
- **W9** It gets the reader going at once: the checkout and its dependencies are there, Claude Code is there ("a working VM where you can go ham with Claude in no time").
- **W10** It should "just work" for a novice: no reading up on virtualization before the first machine.

## The variants and when to choose which

- **V1** The same command drives libvirt virtual machines, Podman containers and Docker containers.
- **V2** A virtual machine when: another kernel is needed, full root with all capabilities, or the closest stand-in for a bare machine as a test environment.
- **V3** A container when: memory is short; the host's GPU is to be used and still shared with other users, not bound to one machine; or the user has no root and is in no special group (Podman, rootless).
- **V4** A GPU can be passed in with one option.

## What must not happen

- **X1** A motive presented as the author's that is not in the items above or in the repository's own records.
- **X2** The product described as one of its variants (as "a tool for libvirt virtual machines").
- **X3** A first screen that needs a term the reader of W1 does not know, without explaining it.
