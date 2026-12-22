# Fact check (Opus) of the variant's commit 8a0e2ef

Derived by an agent, 2026-12-22; not a source. The sub-agent's final report, word for word; not reviewed by a person. The three too-broad sentences were narrowed in 24267ed.

I found nothing wrong in the commit's README changes. Three sentences are true but claim more than the source supports. No facts are lost and no links are broken. I only read files; nothing was changed. Checkout: /home/dev/devvm/.worktrees/why-f, commit 8a0e2ef.

**True but too broad, with corrected wording**
- **README:40**, "This lists the public file of each key that step 3 would find." Setup offers only one key as the default: the one already in its settings file, otherwise the first `~/.ssh/id_*.pub` the glob finds (devvm:484-487). A path can also be typed in. Corrected: "This lists the public files of your keys; step 3 offers one of them and takes another by its path:"
- **README:47**, KVM is "the part of Linux that runs virtual machines". KVM is the kernel's virtualisation support. QEMU, installed in step 1, runs the VMs and uses KVM as its accelerator (`man qemu-system`, `-accel kvm`). Corrected: "KVM, the virtualisation built into the Linux kernel". That was the old wording.
- **README:363-364**, "the first steps do not need it". Step 6 (README:179-181) sends the reader to this section because a git hook written in the VM runs on the workstation. Corrected: "beyond the git-hook risk that step 6 names, the first steps do not need it."

**Facts lost:** none.
- The gloss on virtiofsd moved from the limits section to README:63-64.
- "Debian 13, unless `DEVVM_IMAGE` names another" became "(step 8)"; step 8 still has it at README:202-204.
- "Host … that the machine runs on" and "without root" were dropped. "Host is the workstation" stays at README:146 and 263, and the table says "no root" for Podman (README:268).
- The only removal is the opening's direct link to `#a-first-machine`. The section now follows the opening at once, so no fact goes with it.

**References:** all resolve.
- Every anchor exists: `#what-it-settles`, `#what-it-does-not-protect`, `#which-machine-when`, and all 18 links into `docs/reference.md`.
- The references by position still point the right way:
  - "step 3/4/7/8" at README:40, 110, 130, 165, 348
  - "below" for `push`/`fetch` at README:272, which are at README:282
  - "follows the table" at README:313
- The commit did one thing the brief didn't mention: it also moved "Everyday commands" from after "What it does not protect" to directly after "A first machine". The links in that block still work.

**Verdicts on the 26 added or reworded sentences:** 22 true, 3 true but too broad, 0 wrong, 1 not checkable (README:308, the audience half of "This section is for readers who weigh devvm…").
- README:24: true. The SSH options are `-o ForwardAgent=no -o ForwardX11=no -o PermitLocalCommand=no` (devvm:1420); `man ssh_config` confirms what each option means.
- README:46-47, "it asks before replacing it": true, but the `ssh-keygen` manual page doesn't say so. It comes from the program itself, which contains the prompt "already exists. Overwrite (y/n)?".
- README:61, libvirt as "the service that manages VMs": true per `man libvirtd` ("management daemon").
- README:104-105, `[Y/n]` on a first run: true (devvm:473-475, 501).
- README:148-151, the Ubuntu 24.04 snapshot steps: true (docs/reference.md:13-15; `cmd_stop` at devvm:5373 runs `virsh shutdown`).

**Opening word count:** 325 by `wc -w`, counting the `# devvm` heading and link markup; about 323 without the heading. The old opening had 314.

**Not checked:**
- virtiofsd has no manual page installed here, so its description was checked against docs/reference.md only.
- Statements about Podman and Docker that the commit left unchanged.
- How GitHub actually renders the anchors; I checked them against the heading text only.
- I didn't run `./devvm --help`.
