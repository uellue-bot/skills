# Load test, real run: bare libvirt (virt-install, virsh)

Tester: Opus, 2026-12-18, brief `brief-tester.md`. The tester's final report, word for word; not reviewed by a person.

## Load test: libvirt way (prefix lt-libvirt). Real run, not on paper.

I reached every step, and the level is **heavy**. One thing is blocked: the harness refused to let me write report.md ("Subagents should return findings as text, not write report files"). I did not work around that block. The whole report is below, ready to save as report.md. The step-by-step log, with the quoted sources, commands, both questions and the events of each step, is in /tmp/claude-20335/-opt-werkstatt-claude-home/eda6c222-d877-4050-b81e-884a4e04d069/scratchpad/load/libvirt/log.md

### Steps reached
- **(a) Shared checkout:** a change in the VM shows up on the host. This took a second attempt: I switched to virtiofs and set the VM user's uid to the host's (20335).
- **(b) `git status`:** works in the VM, and still works on the host afterwards.
- **(c) Claude Code:** `claude --version` prints `2.1.352 (Claude Code)`.
- **(d) Docker:** `docker compose version` prints `Docker Compose version v5.8.1`, installed from Docker's own documentation.
- **Stop and restart:** I found the VM from the host, stopped it, started it and logged in again. The share mounted again through an fstab entry.
- **Cleanup:** I removed everything I made.

The first attempt failed. It used 9p in "mapped" mode, which is what `--filesystem` gives by default. Running git in the VM left `.git/index` on the host owned by `libvirt-qemu` with mode 600, and host git failed until I repaired it with sudo.

### Indicator table
Brackets give how many of the events are extraneous; i marks an intrinsic event.

| Indicator | Count | Events (step) |
|---|---|---|
| Decision without a default | 10 (6) | OS (S3, i); install method out of 7 (S3); unattended profile, desktop or jeos (S3); VM password (S3, i); open directories to everyone or by ACL (S5); install virt-viewer? (S6); which of two IP addresses (S7); mount point (S8, i); 9p or virtiofs (S10); docker group or root (S12, i) |
| Concept to know beforehand | 13 (13) | install media, install tree, unattended, cloud image (S2); "jeos" (S3); domain XML, needed to see that no disk was added (S4); QEMU runs as another user (S5); the VM login has my name and the password from the file (S7); mount tag; root through su with the "admin" password (S8); differing uids, "mapped" mode (S9); memory backing and editing XML (S10); aligning uids (S10); su versus su - (S12); the system connection is shared with everyone in the libvirt group (S13); extended attributes left on my files (S14) |
| Lookup | 16 (13) | Product help: --unattended sub-options (S3); virsh vol-list and vol-delete (S4); libvirt.org drvqemu (S5); domifaddr (S7); formatdomain filesystems (S9); kbase virtiofs (S10); undefine (S14). Outside: which user QEMU runs as (S5); setfacl (S5); the 9p mount command (S8); chown in the guest (S9); git missing (S9, i); uid, fstab and usermod (S10); Claude Code docs (S11, i); Docker docs (S12, i); where the leftovers are (S14) |
| Value to carry | 3 (3) | VM password (S3); which directories I changed (S5); VM IP address (S7, S13) |
| Hidden dependency | 4 (4) | `--filesystem` counts as storage, so no disk is added (S4); mapped mode with QEMU running as libvirt-qemu writes files owned by another user (S9); virtiofs needs `<memoryBacking>` set elsewhere in the XML (S10); leftovers that no virsh command lists (S14) |
| Step without feedback | 3 (3) | `--dry-run` passes for a VM with no disk (S4); the install shows no progress (S6); `virsh shutdown` returns before the VM is off (S13) |
| Recovery | 6 (6) | `--print-xml` created a disk and a pool (S4); Permission denied on my own checkout (S5); Permission denied in the VM (S9); host git broken, repaired with sudo (S9); usermod refused (S10); `usermod: not found` under su (S12) |
| Irreversible step | 4 (3) | widening permissions on parent directories (S5); the VM writes host files I cannot read (S9); virtiofsd runs as root (S10); undefine --remove-all-storage (S14, i) |
| Something of others in reach | 5 (5) | pool `default` lists another user's `devvm` directory (S4); another tester's VM in `virsh list` (S5); their DHCP leases (S7); the system connection lists everyone's VMs and hundreds of volumes in the devvm pool (S13); judging whether removing pool `default` was safe (S14) |

### Level: heavy
By the soft scale's rule: there are outside lookups, concepts the profile lacks that nothing at hand explains, and six recoveries; any one of these makes it heavy. The rule rests on little: one person's remark that having to search or ask is what makes a task strenuous. A person's own rating replaces it when they give one. The counts are a lower bound, because I knew where to look.

### The five most costly events
- **1. S9: git in the VM broke git on the host.** The default `--filesystem` gives 9p in mapped mode, run by the `libvirt-qemu` user. New files written from the VM, `.git/index` among them, ended up on the host owned by `libvirt-qemu` with mode 600. Repairing that needs sudo.
- **2. S5: "Permission denied" on my own checkout.** Under qemu:///system, QEMU runs as `libvirt-qemu`. libvirt's documented fix is `chmod o+x` on every parent directory, which opens those directories to all users. I used ACLs instead.
- **3. S10: switching to virtiofs.**
  - It needs edited domain XML, `<memoryBacking>` and a changed uid for the VM user; virt-install offers none of these.
  - virtiofsd then runs as root on the host, so root in the VM can create root-owned files, setuid files included, in the checkout.
  - That undercuts the isolation the profile wanted. /tmp here is mounted nosuid, so the setuid case does not bite in this run; a checkout in a home directory would be exposed.
  - I reported this as a risk of this way and did not stop the run: it is libvirt's documented behaviour, not a fault in our code.
- **4. S4: `--print-xml` has side effects, and `--dry-run` missed a missing disk.**
  - `--print-xml` created a real 10 GiB disk and a storage pool `default` shared with all users, though its help says "rather than create the guest".
  - `--dry-run` had already passed a VM with no disk at all.
- **5. S7/S8: getting in and mounting.**
  - virt-install does not say how to reach the VM. `domifaddr` gives two addresses.
  - The login is a user named after me, with the password from a file; root comes through `su`.
  - The 9p mount command is not in libvirt's documentation.

### Unexpected questions this way posed
One line each, with my answer:
- **Install method:** `--install debian13 --unattended`, from the man page.
- **Profile:** jeos, because the default installs a desktop.
- **Password:** generated into a file with mode 600.
- **Disk location:** a pool `default`, which did not exist and was created as a side effect.
- **Permission denied on my own directory:** granted access to `libvirt-qemu` by ACL.
- **How to see the VM:** no display or virt-viewer, so I waited and used ssh.
- **Which IP:** the one whose DHCP lease has the VM's hostname.
- **Which user, and how to become root:** my host name with the file's password; root through `su`, since the user has no sudo.
- **Mount command:** `mount -t 9p -o trans=virtio`, found outside libvirt's docs.
- **Why I cannot write my own files in the VM:** the uids differ; I ran chown for 9p and changed the uid for virtiofs.
- **9p or virtiofs:** virtiofs, after 9p broke git.
- **Mount after a restart:** an fstab entry.
- **Is the VM off after shutdown?** I polled `domstate`.
- **Which objects are mine:** by name and UUID.
- **May I remove pool `default`?** Yes. My command defined it, and it holds no volume except another tool's directory, which pool-undefine does not delete.

### Effort
- About 20 minutes of my wall-clock time (11:50 to 12:10 UTC), including a 3-minute unattended install. A person would need much longer.
- About 105 commands typed, estimated from the log and including cleanup.
- About 6 uses of sudo on the host, each logged. No packages were installed on the host.
- In the VM I installed git, curl and ca-certificates, Docker from Docker's repository, and Claude Code with its install script.

### Where the counting rules were unclear
- **Lookups the task itself requires.** The Claude Code and Docker docs are outside lookups, but the task asks for those products. I marked them intrinsic and took the level from extraneous events only. The rule does not say which to use.
- **Doing better than the docs.** I used ACLs instead of the documented `chmod o+x`. No rule covers this; I counted an outside lookup and a decision.
- **One value used at every login.** I counted the IP once.
- **Leftovers in unlisted or shared places.** I counted them as one hidden dependency. There is no indicator for "the tool does not support cleanup".
- **A step that weakens the isolation the task is about.** I counted virtiofsd running as root as an irreversible step. There is no fitting indicator.
- **Workarounds forced by my own tools.** I fed passwords through SSH_ASKPASS and a pipe because I cannot type; a person would type them. I did not count these.
- **Events I caught by checking ahead.** I found the missing disk by reading `--print-xml` output before installing. I counted what happened to me, not the failed install a person would have hit.

### What I checked and what is left behind
- **VM:** destroyed and undefined with `--remove-all-storage`.
- **Pool `default`:** my `--print-xml` defined it; I deactivated and undefined it. /var/lib/libvirt/images and the `devvm` directory in it are unchanged.
- **Logs:** /var/log/libvirt/qemu/lt-libvirt*.log removed.
- **Checks:** `virsh list --all`, `net-list` and `pool-list` match the start. `sudo find /var/lib/libvirt /etc/libvirt /run/libvirt -name '*lt-libvirt*'` finds nothing. /var/lib/libvirt/boot has no virtinst files.
- **Checkout:** restored to clean (`git status --short` prints nothing). I removed my test files, the ACLs and 2500 `user.virtfs.*` extended attributes that 9p had written on 1253 files.
- **Parent directories:** ACLs removed from /tmp/claude-20335, the session directory and scratchpad; all are back to drwx------.
- **Scratch:** the password file and ssh helpers are deleted.

Left behind:
- 63 lt-libvirt lines in ~/.cache/virt-manager/virt-install.log. That log is shared with other virt-install users of the `dev` account, other testers included, so I did not edit it.
- DHCP leases for ADDRESS-B and .166, which expire at 12:56 UTC.
- Scratch files, which is allowed: the log, install.out, lt-libvirt.xml, the guest scripts, known_hosts, man-virt-install.txt, and dl/ with the downloaded libvirt pages.

---

# Report (content intended for report.md; the harness blocked writing it)

The text below holds only what the sections above do not already give.

**Profile.** A research software engineer. Knows git, Python, a shell, and ssh as a user. Has run `docker run` a few times from a tutorial. Has never set up a VM or written a Dockerfile, and does not know libvirt, cloud-init, virtiofs, bridge, subuid or user namespace. Wants the AI agent kept away from the workstation and from colleagues' things. The colleague's advice was: "Just make yourself a VM with libvirt, that is what I did. virt-install is installed on your machine and you are in the libvirt group." The run started from `virt-install --help`, `man virt-install`, `man virsh` and libvirt.org, using qemu:///system. The profile comes from the brief; there is no stakeholder record behind it.

**Steps:**
- S1 help.
- S2 man page.
- S3 choosing the install and the first dry run.
- S4 dry run and print-xml (the missing disk; the disk and pool created by print-xml).
- S5 first install (Permission denied).
- S6 install.
- S7 getting in by ssh.
- S8 9p mount.
- S9 write and git status with 9p (broke host git).
- S10 virtiofs and uid alignment.
- S11 Claude Code.
- S12 Docker.
- S13 stop, start and back in.
- S14 removal.

All were reached.
