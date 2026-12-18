# Log: load test, way "libvirt" (prefix lt-libvirt)

Start of work: 2026-12-18 11:50 UTC. Host user `dev`, groups include `libvirt`, `sudo`. Real run (not on paper).

Sources: (1) at hand, (2) product help (virt-install/virsh --help, man pages, libvirt.org), (3) outside.
Events: D decision without default, C concept to know, L lookup, V value to carry, H hidden dependency, F step without feedback, R recovery, I irreversible step, O something of others in reach. i = intrinsic, x = extraneous.

## S1 Read `virt-install --help` (11:51)
- Wanted: know how to make a VM.
- Source: at hand (the colleague named virt-install). `virt-install --help`: "Create a new virtual machine from specified install media." and at the end "See man page for examples and full option syntax."
- Result: 150 lines of options (install methods --cdrom, --location, --pxe, --import, --unattended, --cloud-init, ...). No obvious "start here".
- Know what to do? Partly: help points to the man page. Worked? yes (output).
- Events: none counted for reading itself; the choice of install method is counted at S3.

## S2 Read `man virt-install`, DESCRIPTION, EXAMPLES, INSTALLATION OPTIONS (11:52)
- Source: product help (man page, pointed to by --help). Quote: "See the EXAMPLES section at the end of this document to quickly get started." Example: "# sudo virt-install --install fedora29" / "# sudo virt-install --install fedora29 --unattended".
- Also read "--connect qemu:///system ... This is the default mode that virt-manager uses, and what most KVM users want."
- Events:
  - C(x) "install media / install tree / unattended install / cloud image / cloud-init" - the man page assumes you know the difference between installing an OS from media and importing a ready disk image; the profile has never installed an OS in a VM.
  - D(i) which operating system/version for the VM (osinfo list has hundreds; nothing proposes one).

## S3 Choose install method and OS; first dry run (11:51)
- Wanted: try the man page's "simplest" unattended example with my VM name and my checkout shared.
- Source: product help, man virt-install: "sudo virt-install --install fedora29 --unattended"; `--osinfo list` (from --help: "Use '--osinfo list' to see a full list."); --filesystem: "The most simple invocation is: --filesystem /source/on/host,/target/point/in/guest"; --dry-run from --help: "Run through install process, but do not create devices or define the guest."
- Commands: `virt-install --osinfo list | grep -Ei 'debian|ubuntu'`; `virsh -c qemu:///system list --all` (empty), `net-list`, `pool-list` (pools boot-scratch, devvm: not mine).
  `virt-install --connect qemu:///system --name lt-libvirt --install debian13 --unattended --filesystem $S/myproject,myproject --dry-run`
- Result: `ERROR debian13 requires the user-password to be set.` and `WARNING Using unattended profile 'desktop'`.
- Know what to do? The error says what is missing but not how; the man page's --unattended section has `user-password-file=`. Worked? yes, error is clear.
- Events:
  - D(i) operating system: debian13 (no default proposed; Fedora in the example).
  - D(x) install method among --cdrom/--location/--install/--unattended/--import/--cloud-init/--pxe, nothing says which for "I just want a Linux VM".
  - L(x) product help: --unattended sub-options in the man page for the password.
  - D(x) unattended profile: "Most distros have a 'desktop' and a 'jeos' profile" - default 'desktop' installs a graphical desktop I do not want.
  - C(x) "jeos" (just enough OS) not explained in the man page.
  - D(i) user password for the VM; I generated one into `$S/lt-libvirt-password` (mode 600).
  - V(x) the password, needed later to log in at the console; only in the file.

## S4 Dry run with password; --print-xml to see what it would make (11:51)
- Command: same plus `--unattended profile=jeos,user-password-file=$S/lt-libvirt-password,admin-password-file=$S/lt-libvirt-password` -> `Dry run completed successfully`.
- Then `... --print-xml` (help: "Print the generated domain XML rather than create the guest.").
- Result: the XML had **no disk at all**: the man page says "minimum required options are --memory, guest storage (--disk or --filesystem)", so my --filesystem counted as the guest's storage and no default disk was added. The dry run had not complained; the install would have had nowhere to install to.
- Added `--disk size=10` (help: "--disk size=10 (new 10GiB image in default location)") and ran `--print-xml` again.
- Result: `--print-xml` **created** a 10 GiB disk /var/lib/libvirt/images/lt-libvirt.qcow2 and **defined a storage pool `default`** (/etc/libvirt/storage/default.xml, mtime 11:51:47, checked with `sudo ls -l --time-style=full-iso /etc/libvirt/storage/ /var/lib/libvirt/images/` - sudo use 1). The help says "rather than create the guest", not that storage is created. The pool `default` also lists a `devvm` directory that is not mine.
- Removed the disk: `virsh -c qemu:///system vol-delete --pool default lt-libvirt.qcow2`. How I know it is mine: named lt-libvirt.qcow2, created 11:51:48, one second after my command, by the command I ran.
- Know what to do? no (missing disk only visible in XML). Worked? the XML shows it, but only for someone reading domain XML.
- Events:
  - H(x) --filesystem counts as storage, so no disk is added; dry run passes anyway.
  - C(x) domain XML, to see that there is no disk (I read XML; the profile would not, and would find out from a failed install).
  - F(x) --dry-run reported success for a VM without a disk.
  - R(x) --print-xml created a disk and a storage pool; had to find and delete the disk.
  - O(x) the pool `default` holds a `devvm` directory of someone else; `virsh pool-list` and `list --all` on qemu:///system show all users' objects.
  - L(x) product help: found the disk in pool `default` with `virsh vol-list`, `vol-delete` from `virsh help` (virsh manual).

## S5 First real install (11:52)
- Command: `virt-install --connect qemu:///system --name lt-libvirt --install debian13 --unattended profile=jeos,user-password-file=$S/lt-libvirt-password,admin-password-file=$S/lt-libvirt-password --disk size=10 --filesystem $S/myproject,myproject`
- Result: `WARNING Unable to connect to graphical console: virt-viewer not installed. Please install the 'virt-viewer' package.` `WARNING No console to launch for the guest, defaulting to --wait -1` ... `ERROR internal error: QEMU unexpectedly closed the monitor ... cannot initialize fsdev 'fsdev-fs0': failed to open '/tmp/claude-20335/.../myproject': Permission denied`. virt-install removed the disk itself ("Removing disk 'lt-libvirt.qcow2'"). `virsh list --all` shows no lt-libvirt, but shows `lt-devvm-myproject` running (another tester's).
- Know what to do? No: "Permission denied" for my own directory, which I can read. Worked? clear error.
- Events:
  - R(x) Permission denied on my own checkout.
  - C(x) the VM runs as another user (QEMU as `libvirt-qemu` under qemu:///system), so it needs permission on my directory and every parent. Nothing at hand says so.
  - L(x) product docs: https://libvirt.org/drvqemu.html (found by searching for libvirt permission denied); quote: "The directories containing disk images must either have their ownership set to match the user/group configured for QEMU," ... "The simplest option is the latter one, of just enabling the 'execute/search' bit." `chmod o+x /path/to/directory`. It speaks of disk images, not shared directories; for writing back from the guest nothing is said.
  - L(x) which user QEMU runs as: `ps -o user,group,args -C qemu-system-x86_64` (shows libvirt+), `sudo grep ... /etc/libvirt/qemu.conf` (sudo use 2; nothing set). Outside: asked someone (ps idea, not in the docs).
  - D(x) open my directories to everybody (doc's chmod o+x on /tmp/claude-20335 and two more parents, which hold other sessions' scratch) or only to libvirt-qemu. I chose ACLs, narrower: deviation from the doc's command for safety.
  - L(x) outside: setfacl (another tool's manual).
  - I(x) widening permissions on my parent directories, and a write ACL on the checkout: can damage privacy; no undo but my own notes (I revert at the end).
  - O(i/x) another user's VM `lt-devvm-myproject` is in the same `virsh list`.
- Commands: `for d in /tmp/claude-20335 $B $B/scratchpad; do setfacl -m u:libvirt-qemu:x "$d"; done; setfacl -R -m u:libvirt-qemu:rwX,d:u:libvirt-qemu:rwX $S/myproject`
- V(x) the list of directories I changed, to undo at the end.

## S6 Install again (11:54)
- Same command, in the background (it does not return: "defaulting to --wait -1").
- Result: "Creating domain..." then nothing. The installer runs on a graphical console I cannot see (no virt-viewer, no display). `virsh list` shows lt-libvirt running.
- Events:
  - F(x) a 10+ minute install with no progress shown anywhere I can see; only "running".
  - D(x) the tool tells me to install virt-viewer; on a remote shell without a display I don't know whether it would help. Not installed.
- Result (11:56): install.out ends "Domain has shutdown. Continuing." "Domain creation completed." "Restarting guest." About 3 minutes; virt-install returned exit 0.

## S7 How to get in (11:57)
- Wanted: a shell in the VM. Nothing at hand says how (virt-install's last lines say nothing about logging in).
- Source: product help, `man virsh`: `domifaddr` ("Get a list of interfaces of a running domain along with their IP and MAC addresses"), `net-dhcp-leases`. Logging in with ssh as the user that `--unattended` created: man virt-install "user-login= ... virt-install will default to your current host username if this is unspecified."
- Commands: `virsh -c qemu:///system domifaddr lt-libvirt` -> two IPv4 addresses (.165 from the installer, .166 the installed system, with no hint which); `net-dhcp-leases default` -> also lists `lt-devvm-myproject` (another tester's). `ssh dev@ADDRESS-C` with the password from the file (I fed it with SSH_ASKPASS because I cannot type; a person types it).
- Result: logged in, `hostname` lt-libvirt, Debian 13.8, uid 1000.
- Events:
  - L(x) product help (virsh manual) for domifaddr.
  - C(x) "the user in the VM is named like me and has the password from the file" - only in the --unattended sub-option text.
  - D(x) which of two addresses; tried .166 because the DHCP lease had hostname lt-libvirt.
  - V(x) the IP address (not shown again; needed at each login).
  - V(x) the password (counted at S3, used here).
  - O(x) DHCP leases of other people's VMs in the same list.
  - C(i) ssh to a VM's address - profile knows ssh.

## S8 Mount the share with 9p (11:58)
- man virt-install: "For QEMU, the target point is just a mounting hint in sysfs, so will not be automatically mounted." No mount command given there or in libvirt.org/formatdomain.html#filesystems (read it: it describes the XML only).
- Source: outside: the mount command `mount -t 9p -o trans=virtio <tag> <dir>` is not in libvirt's documentation; the "More info" links of accessmode go to QEMU's wiki. Logged as outside: asked someone.
- Root in the guest: user `dev` is not in sudo (`id` shows no sudo group); `su` with the admin password (man: "admin-password-file= ... set the VM OS admin/root password").
- Command: `su -c 'mkdir -p /home/dev/myproject && mount -t 9p -o trans=virtio myproject /home/dev/myproject'` -> MOUNTED.
- Events: L(x) outside (mount command); C(x) mount tag vs. mount point; C(x) no sudo for the VM user, root via su with the "admin" password; D(i) where to mount it in the VM.

## S9 Write and git status in the VM, 9p (11:59)
- Commands in VM: `echo ... >> README.md`, `touch lt-libvirt-newfile`, `git status`.
- Result: `README.md: Permission denied`, `touch: ... Permission denied`, `git: command not found`. Files show owner `20335 1001` (host's numbers) while I am 1000 in the VM.
- Repair: as root in VM, `chown -R dev:dev /home/dev/myproject` (in mapped mode this writes ownership as extended attributes on the host files; host owner stays dev); `apt-get install git` (jeos has no git; the task needs it - no doc told me, the error did).
- Then: write works, `git status` works in the VM. **But on the host**: `fatal: .git/index: index file open failed: Permission denied`; new files on the host are owned by `libvirt-qemu`, mode 600 (the docs: "If not specified, QEMU creates files with mode 600 and directories with mode 700"). Running git in the VM broke git on the host.
- Repair on host: `find . -not -user dev` (two files: lt-libvirt-newfile, .git/index), `sudo chown dev:dev ... && sudo chmod 664 ...` (sudo use 3). How I know they are mine: inside my checkout, created by my VM in the last minute.
- Events:
  - R(x) Permission denied in the VM (uid mismatch, host 20335 vs guest 1000).
  - C(x) user ids differ between host and VM; "mapped" access mode; nothing at hand explains it to the profile.
  - L(x) product docs (formatdomain accessmode text) and outside (chown-in-guest idea).
  - R(x) host git broken by a git run in the VM; repair needed sudo.
  - H(x) accessmode=mapped (virt-install's default) + QEMU running as libvirt-qemu -> files written from the VM belong to another user on the host; nothing links the two.
  - I(x) the VM can make files on my host that I cannot read or remove without sudo.
  - L(i) git not installed in a minimal VM (apt-get, profile knows it).

## S10 Switch to virtiofs (12:00)
- Wanted: a share where files keep my ownership. Searched libvirt.org for sharing a directory: https://libvirt.org/kbase/virtiofs.html. Quote: "Add the following domain XML elements to share the host directory /path with the guest" ... "Don't forget the <memoryBacking> elements." and "guest# mount -t virtiofs mount_tag /mnt/mount/path".
- Commands: `virsh shutdown lt-libvirt` (mine: name lt-libvirt, UUID 4f71ad8a-..., created by my virt-install), `virsh dumpxml lt-libvirt > lt-libvirt.xml`, edited XML (added memoryBacking memfd/shared; filesystem accessmode passthrough + `<driver type='virtiofs' queue='1024'/>`), `virsh define lt-libvirt.xml`, `virsh start lt-libvirt`.
- In VM as root: fstab line `myproject /home/dev/myproject virtiofs defaults,nofail 0 0` (outside: fstab syntax for virtiofs not in libvirt docs) and change the VM user's uid to the host's (20335) and gid to 1001, so that files created in the VM belong to me on the host (outside: asked someone; the kbase speaks of id mapping only for qemu:///session). First attempt: usermod failed because dev still had processes (my ssh session); groupmod worked. Second attempt with `pkill -u dev; usermod -u 20335 dev` via `systemd-run --on-active=5` worked.
- Result (12:03): in VM `id` -> uid=20335; README change and a new file show up on the host owned by dev; `git status` works on both sides.
- Events:
  - D(x) 9p or virtiofs: two sharing mechanisms; the man page's simplest form picks 9p, which does not suit git.
  - L(x) product docs (kbase virtiofs).
  - C(x) domain XML editing, memory backing, mount tag.
  - C(x) uid/gid alignment between host and VM.
  - L(x) outside: uid alignment, fstab entry, usermod with no processes running.
  - R(x) usermod refused (user has running processes).
  - H(x) virtiofs needs `<memoryBacking>` set elsewhere in the XML.
  - I(x) virtiofsd runs as **root** on the host (`ps`: `root /usr/libexec/virtiofsd --shared-dir ...`), so root in the VM can create root-owned (incl. setuid) files in my checkout. Here /tmp is mounted nosuid; in a home directory it would not be. The profile wanted isolation from the workstation; nothing at hand says this.
  - V(x) the edited XML file and the IP.

## S11 Claude Code (12:04)
- Source: outside the way (Claude Code's docs, https://code.claude.com/docs/en/setup): "curl -fsSL https://claude.ai/install.sh | bash".
- Result: installed, "Native installation exists but ~/.local/bin is not in your PATH"; `bash -lc "claude --version"` -> `2.1.352 (Claude Code)`.
- Events: L(i) outside (another product's docs; the task asks for that product). F none.

## S12 Docker and docker compose (12:05)
- Source: outside the way (Docker docs, https://docs.docker.com/engine/install/debian/): "sudo apt install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin" plus the repository setup lines. In the VM, there is no sudo; ran them as root via su.
- Result: packages installed; `usermod -aG docker dev` -> `usermod: not found` (su without `-` keeps PATH without /usr/sbin). Repeated with `/usr/sbin/usermod`. Then `docker compose version` -> `Docker Compose version v5.8.1`; `docker run --rm hello-world` pulls.
- Events: L(i) outside (Docker docs; the task asks for Docker); R(x) `usermod: not found` under su; C(x) su vs. su - (PATH), not explained anywhere at hand; D(i) docker group or sudo.

## S13 From the host: what is mine, stop, start, back in (12:07)
- Source: product help, virsh manual: `list --all`, `dominfo`, `shutdown`, `domstate`, `start`.
- `virsh -c qemu:///system list --all` -> only lt-libvirt at that moment (earlier also lt-devvm-myproject of another tester). Mine: name lt-libvirt and UUID 4f71ad8a-ef07-4883-a620-068326acafad from my define.
- `virsh shutdown lt-libvirt` -> "is being shutdown"; polled `domstate` until "shut off" (shutdown returns before the VM is off). `virsh start lt-libvirt`; `domifaddr` again (same two addresses); ssh in: share mounted by fstab, git status, claude --version, docker compose version all work.
- Also on the host, `ps`: qemu-system-x86_64 as libvirt-qemu, two virtiofsd as root.
- Events: F(x) shutdown returns at once, no sign when it is off; V(x) IP again; O(x) `virsh list --all` on the system connection lists everybody's VMs, `vol-list` of pools lists hundreds of other people's files (`devvm` pool); C(x) "system connection" = shared with all users of the libvirt group.

## S14 Remove everything (12:08)
- Source: product help, man virsh: "The --remove-all-storage flag specifies that all of the domain's storage volumes should be deleted as if they were specified via --storage."
- Before each removal, how I know it is mine: VM lt-libvirt with UUID 4f71ad8a-... (my define); its only disk per `domblklist` is /var/lib/libvirt/images/lt-libvirt.qcow2 (created by my virt-install); pool `default` defined by my --print-xml at 11:51:47 (absent in my pool-list a minute before), holding no volume but the `devvm` directory of the devvm pool; log files /var/log/libvirt/qemu/lt-libvirt*.log named after my VM.
- Commands: `virsh destroy lt-libvirt`; `virsh undefine lt-libvirt --remove-all-storage` ("Volume 'vda'(...lt-libvirt.qcow2) removed."); `virsh pool-destroy default && virsh pool-undefine default` (deactivates and forgets the definition; the directory /var/lib/libvirt/images and its `devvm` folder stay, mode unchanged drwx--x--x root); `sudo rm -f /var/log/libvirt/qemu/lt-libvirt.log /var/log/libvirt/qemu/lt-libvirt-fs0-virtiofsd.log` (sudo use 4-6 with the checks).
- Checkout: `git checkout -- README.md`, removed lt-libvirt-newfile{,2}; removed ACLs (`setfacl -R -b myproject`, `setfacl -b` on /tmp/claude-20335, the session dir and scratchpad); removed 2500 `user.virtfs.uid/gid` extended attributes on 1253 files that the 9p "mapped" mode had written when I ran chown in the VM (`os.listxattr`/`removexattr` in Python - outside). `git status --short` clean.
- Removed from scratch: password file and ssh helper scripts.
- Events:
  - L(x) product help (undefine flags).
  - I(i) undefine --remove-all-storage: no dry run, deletes the disk.
  - O(x) pool `default` (made by me) contains another user's directory; removing the pool had to be judged as harmless.
  - H(x) leftovers no libvirt command lists: logs in /var/log/libvirt/qemu, the auto-defined pool, xattrs written into my checkout, the shared ~/.cache/virt-manager/virt-install.log.
  - C(x) extended attributes on my files from the 9p mapped mode.
  - L(x) outside: where the leftovers are (libvirt log path, xattrs).

## Final check (12:09)
- `virsh list --all --name | grep -c lt-libvirt` -> 0; `net-list` -> only `default` (existed before, not mine); `pool-list` -> boot-scratch, devvm (as at start); `/var/lib/libvirt/boot` no virtinst-* files; `sudo find /var/lib/libvirt /etc/libvirt /run/libvirt -name '*lt-libvirt*'` -> nothing; /var/log/libvirt/qemu no lt-libvirt*; ~/.cache/virt-manager/boot empty.
- Left behind: 63 lines about lt-libvirt in ~/.cache/virt-manager/virt-install.log (a log shared with every virt-install run of user dev, also other testers'; not removed); the DHCP lease of ADDRESS-B/.166 in libvirt's `default` network (expires 12:56).
