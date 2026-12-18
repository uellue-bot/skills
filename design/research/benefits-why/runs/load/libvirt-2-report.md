# Load test, real run, second tester: bare libvirt (virt-install, virsh)

Tester: Fable, 2026-12-18, brief `brief-tester.md`, the changed counting rules (69e82be). The tester's final report, word for word; not reviewed by a person.

# Report: load test, way `libvirt2` (a VM made with `virt-install` and `virsh`, connection `qemu:///system`)

**For people.** The end was reached in all four parts and everything was removed, but only after seven recoveries, five of them with a fix that no source at hand named. By the soft scale's rule the way is **heavy**. No `report.md` was written, as instructed; this message is the report. The log is at `/tmp/claude-20335/-opt-werkstatt-claude-home/eda6c222-d877-4050-b81e-884a4e04d069/scratchpad/load2/libvirt/log.md`. Not reviewed by a person. Written in the agent machine `werkstatt-dev`.

## Profile (from the brief, not from a stakeholder record)

Research software engineer; knows git, Python, a shell, ssh as a user; has run `docker run` from a tutorial; never set up a virtual machine; libvirt, cloud-init, virtiofs, bridge, subuid, user namespace mean nothing. Goal of the task: an AI agent somewhere it cannot harm the workstation or colleagues' things.

**Prepared, not counted:** `virt-install` 5.0.0 and `virsh` installed; user in group `libvirt`; libvirt's network `default` active; KVM available (the host is itself a VM on AMD, so nested); passwordless `sudo`; an ssh key pair in `~/.ssh`.

## Steps reached and not reached (real run)

| Part | Result |
|---|---|
| (a) checkout shared, a change in the guest shows on the host | reached, after recoveries 1, 2, 3, 4, 5, 6 |
| (b) `git status` | reached (`apt install git` in the guest) |
| (c) `claude --version` | reached: `2.1.352 (Claude Code)` |
| (d) `docker compose version` | reached: `Docker Compose version v5.8.1`; `hello-world` ran |
| leave, list, stop, start, back in | reached; the share had to be mounted again by hand |
| remove everything | reached; two log files needed `sudo rm` |

Not reached: nothing. Nothing was given up after 15 minutes.

## Indicator table (real run; extraneous in brackets)

| Indicator | Count | Events (step, cause) |
|---|---|---|
| Decision without a default | 7 (6) | S1 install method; S2 distribution and release; S2 image variant; S2 image format (all: the way has no image); S3b where the pool's directory goes (disk permission); S10 which of three ways to make the share writable (uid mismatch). Intrinsic: S3 the machine's name |
| Concept the step needs | 4 (4) | S1 cloud image and cloud-init; S3b storage pool and volume; S4 virtiofs with shared memory backing; S5 firmware (BIOS or UEFI) and its nvram |
| Lookup | 16 (14) | Product help, 6: S3b virsh pool and vol commands; S4 suboption lists to turn XML into options; S6 `vol-resize`; S8 `domifaddr`; S14 `shutdown` and `list`; S15 order of pool removal. Product documentation, 2: S3b storage.html; S4 formatdomain and the virtiofs guide. Outside, 6: S2 OpenStack image guide; S2 Debian cloud images page; S4 asked someone (virtiofs avoids the permission error); S5 asked someone (UEFI ends the boot loop); S7 asked someone (a disk started once gets no network in a new domain); S10 asked someone (guest account with the host's uid). Intrinsic outside, 2: S12 Docker's docs; S13 Claude Code's docs |
| Value to carry | 3 (3) | S8 the machine's address; S8 the login account name; S9 the mount tag (needed again after the restart) |
| Hidden dependency | 2 (2) | S7 the first start writes the machine's identity into the disk, a new domain on it has no network; S10 the guest account's uid must equal the owner's uid on the host |
| Feedback missing or misleading | 6 (6) | S3 `virt-install` made a pool named `libvirt` on my whole directory, silently; S3b capacity back to 3 GiB after the upload, silently; S5 "Domain creation completed. Restarting guest." for a machine in a boot loop; S7 no network, no message; S8 a console login prompt for an account without a password; S14 the share is gone after a restart, silently |
| Recovery | 7 (7) | #1 S3 disk not readable by the hypervisor's user (message named the fix; the fix taken, an own pool, was found in the product's documentation); #2 S4 shared folder not readable (found); #3 S5 boot loop (found, outside); #4 S6 `undefine` refused because of nvram (found in product help); #5 S7 no network (found, outside); #6 S10 "Permission denied" writing to the share (found, outside); #7 S14 mount again (known from S9) |
| Irreversible step | 3 (3) | S15 `virsh undefine`; `virsh vol-delete`; `virsh pool-delete` (no dry run, no undo). `virsh destroy` (forced power-off) was used six times and is not counted |
| Something of others in reach | 3 (3) | S3b others' pools `boot-scratch` and `devvm` accepted by every pool and vol command; S14 `virsh list --all` shows every user's machines and every command takes any name; S15 the pool `libvirt` has no name of mine, only its path proves it |
| Goal undone | 0 | on paper, not verified: see below |
| Left behind | 2 (2) | S15 `/var/log/libvirt/qemu/lt-libvirt2-fs0-virtiofsd.log` and `/var/log/swtpm/libvirt/qemu/lt-libvirt2-swtpm.log`: no `virsh` command lists or removes them, and `destroy --remove-logs` took only the main log |

Causes behind the extraneous events: about eight (no image with the way; the hypervisor's user cannot read a user's directory; the boot loop; one disk reused across domains; uid mismatch through the share; the share is not mounted on its own; a shared namespace on the system connection; logs outside libvirt's own lists).

**Plain numbers:** about 147 commands typed (host about 111, guest about 36); `virt-install` run 8 times; administrator rights on the host in 6 command lines (`sudo tail` of the log, three `sudo ls`, `sudo rm` of two logs, `sudo find`), in the guest about 25 `sudo` commands; 10 documents opened; in the manual page of 1900 lines, `--import` is at line 550, `--cloud-init` at 695, `--filesystem` at 1051, EXAMPLES at 1811. No package installed on the host.

**Terms in the text the profile does not know and no step needed:** KVM, Xen, hypervisor, libosinfo, virtio, SPICE, VNC, PXE, kickstart, NoCloud, sysfs, LXC, OpenVZ, SEV, IOMMU, 9p, vhost-user, memfd, NUMA, hugepages.

## Level

**Heavy**, by the rule: lookups outside the product's help and documentation (6), concepts the step needs (4), recoveries whose fix had to be found (5). The scale is the plugin's own and rests on little: one person's remark and four counted runs. The counts are a lower bound: I knew the field, and four of the six outside lookups are "asked someone" because I knew the answer and no reachable source gave it.

## The five most costly events

- **1** S5, boot loop: the Debian 13 `generic` image restarted once a second with the default firmware while `virt-install` reported "Domain creation completed". Three diagnostic runs, a checksum, a `sudo` look at the log; `--boot uefi` fixed it, and no source says so. This may be particular to this host (nested, AMD); I did not establish that.
- **2** S7, no network after re-creating the domain on a disk that had been started once: no message; the fix was to delete the volume, upload the image again and repeat four commands.
- **3** S10, "Permission denied" in the share: host uid 20335 against guest uid 1000; ten guest commands to make an account with the host's ids.
- **4** S3 and S4, the hypervisor's user cannot read a user's directory: the message's fix is to open one's directories to another account (here they were not mine); the way round was a storage pool, then virtiofs with shared memory backing, three new concepts.
- **5** S2, finding a disk image: two outside pages and three choices (release, variant, format) before the first `virt-install`.

## Questions this way made me answer that I had not expected

- Which install method? `--import` of a ready image, from the manual page's Debian example.
- Which image, which variant, which format? Debian 13 `generic`, qcow2, from the OpenStack guide and Debian's page.
- How do I log in? ssh key through `--cloud-init clouduser-ssh-key=`; account name `debian` from the OpenStack guide.
- Where may the disk lie so that the hypervisor can read it? In a pool of my own under `/var/lib/libvirt/images/`, a pattern copied from another's pool.
- How big is the disk? 3 GiB as shipped; `virsh vol-resize` to 20G.
- Which way of sharing a folder? virtiofs, after the simple form failed.
- Which firmware? UEFI, by trial.
- What is the machine's address? `virsh domifaddr`.
- Who owns the files in the share? An extra guest account with my host uid and gid.
- How does the share come back after a restart? By hand; a permanent mount was not set up.
- Is this pool named `libvirt` mine? Yes, by its path.
- In what order does a pool go away? `pool-destroy` (stop), `pool-delete` (its directory), `pool-undefine`.

## Minutes and commands

About 16 minutes of agent wall-clock for the run (12:13:47 to 12:29 UTC), plus writing; about 147 commands. This says nothing about a person's time.

## Cases where the counting rules were unclear

- **1** A thing made unasked that the product can list and remove but never mentions (the pool `libvirt`): by the wording it is not "left behind"; I counted it as feedback missing and as something to tell apart. The rule may want a case for "made silently, listed only if you know where to look".
- **2** Hidden dependency "with no link between them": virtiofs needs memory backing; libvirt's guide links the two, the tool the person types into (`virt-install`) does not. I did not count it. The rule does not say where the link must be.
- **3** A lookup that the text at hand links to but that is another product's page (the manual page's link to the OpenStack guide): counted as outside.
- **4** "Asked someone" for knowledge I had and could not source: four lookups. A trial that happens to work (`--boot uefi`) fits neither "lookup" nor "at hand"; I counted it as outside.
- **5** A recovery whose message names a fix the person should not take (open their directories to another account), so that another fix is found elsewhere: counted once, as "named", with the lookups listed separately.
- **6** Events caused by an earlier recovery (the storage pool's concept, lookups and choice follow from recovery 1): counted each, cause named; the table then shows one cause many times.
- **7** Irreversible steps that the task itself asks for (removal): counted as extraneous because the tool offers no dry run; arguable.
- **8** Things made by a neighbouring tool, not the product (ssh's `known_hosts` lines and `ssh-keygen -R`'s `known_hosts.old`): not counted, mentioned.
- **9** A record that expires on its own (the DHCP lease): listed by the product, removable by nobody; not counted.
- **10** A possible "goal undone" that I saw on paper and did not test: on the system connection the share's helper runs as root, and the guest account has passwordless `sudo`, so root in the guest may be able to write root-owned files into the checkout on the host. Nothing at hand says so. Not counted; worth a test of its own.
- **11** Defaults I overrode without need (memory, CPUs) and a default that fits only with a display (`--graphics`): not counted as decisions.
- **12** Out of role: before reading any help I looked at the host's state (`virsh list`, `pool-list`, `/dev/kvm`, disk space). Not counted.

## What was left behind

Nothing of mine in libvirt (`virsh list --all` empty, pools `boot-scratch` and `devvm` only, network `default` only), nothing under `/var/lib/libvirt`, `/var/log`, `/etc/libvirt`, `/run/libvirt` with my name (`sudo find`), no process, `~/.ssh` as at the start, the checkout clean (`git status`). Remaining:

- one line in `virsh net-dhcp-leases default` for my machine's MAC, until it expires at about 13:25 UTC;
- in the scratch folder: the log, the console captures (`console7.masked.txt` and `console9.masked.txt` with addresses masked), the fetched pages in `docs/`, `man-virt-install.txt`.

Two deviations from a clean record: the two leftover log files were removed with `sudo rm` on their full paths, and `~/.ssh/known_hosts` (created by my ssh, three lines, all mine) and `known_hosts.old` were removed.

Log: `/tmp/claude-20335/-opt-werkstatt-claude-home/eda6c222-d877-4050-b81e-884a4e04d069/scratchpad/load2/libvirt/log.md`
