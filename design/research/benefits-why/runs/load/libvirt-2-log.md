# Log: load test, way `libvirt2` (prefix `lt-libvirt2`)

Real run on the host, 2026-12-18, 12:13:47 to 12:29 UTC (agent wall-clock, about 16 minutes; a person types and reads far slower). Connection: `qemu:///system`. Private addresses are replaced by ADDRESS-A. The raw terminal output of the eight `virt-install` runs is in `console1.txt` … `console9.masked.txt` beside this file (numbers 7 and 9 with the addresses masked; number 4 is a `virsh console` capture), the documentation pages fetched in `docs/`.

Source classes: (1) at hand, (2) product help (`--help`, manual page, libvirt.org), (3) outside. Events: DEC decision without a default, CON concept the step needs, LOOK lookup, VAL value to carry, HID hidden dependency, FB feedback missing or misleading, REC recovery, IRR irreversible step, OTH something of others in reach, GOAL goal undone, LEFT left behind. `[x]` extraneous, `[i]` intrinsic.

## Before counting

- **Profile** (from the brief, not from a stakeholder record): research software engineer; knows git, Python, a shell, ssh as a user; has run `docker run` from a tutorial; never set up a virtual machine; libvirt, cloud-init, virtiofs, bridge, subuid, user namespace mean nothing.
- **Task and end:** a shell in a VM with (a) the checkout shared both ways, (b) `git status`, (c) `claude --version`, (d) `docker compose version`; then leave, list, stop, start, get back in, remove everything. **Goal:** the agent cannot harm the workstation or colleagues' things.
- **Prepared, not counted:** `virt-install` 5.0.0 and `virsh` installed; user in group `libvirt`; libvirt's network `default` active; KVM available (the host is itself a VM, AMD, nested); passwordless `sudo`; an ssh key pair in `~/.ssh`.
- **Out of role, not counted:** before reading anything I ran `virsh list --all`, `net-list`, `pool-list` and looked at `/dev/kvm` and disk space, to see the host's state. A first user would not have.

## Steps

### S1 Read the help and the manual page
- Wanted: how to make a VM. Source (1): `virt-install --help`, `man virt-install` ("See the EXAMPLES section at the end of this document to quickly get started").
- Commands: `virt-install --help`, `man virt-install`.
- Happened: the examples are a graphical Fedora install (`--install fedora29`, "virt-viewer(1) will be launched"), a Windows ISO, a URL install, "Create a VM around an existing debian9 disk image" (`--import --disk /home/user/VMs/my-debian9.img --osinfo debian9`), an ARM VM, an SEV VM. None gives a machine one can log in to without an installer dialogue; `--cloud-init` says "particularly useful for distro cloud images, which have locked login accounts by default".
- Know what to do? No: five install methods, none proposed for this task. Know it worked? n/a.
- Events: DEC[x] which install method (`--install`, `--cdrom`, `--location`, `--import`, `--unattended`); CON[x] "cloud image"/cloud-init (the page uses it, does not explain it). Cause of both: the way has no ready machine image.

### S2 Find a disk image
- Source (3): the manual page's link under `clouduser-ssh-key`: "The account name is different per distro cloud image. Some common ones are documented here: https://docs.openstack.org/image-guide/obtain-images.html". That page: "In a Debian image, the login account is `debian`", link to https://cdimage.debian.org/images/cloud/. That page: "generic: Should run in any environment using cloud-init …", "genericcloud: Identical to generic but with a reduced set of hardware drivers in the kernel. If it does not work for your use case, you should use the generic images.", "nocloud: Does not run cloud-init and boots directly to a root prompt."
- Command: `curl -L -o <SCRATCH>/lt-libvirt2.qcow2 https://cdimage.debian.org/images/cloud/trixie/latest/debian-13-generic-amd64.qcow2` (437 MB).
- Know what to do? No. Know it worked? Yes (file there; checksum compared later, in S5).
- Events: LOOK[x] outside (OpenStack image guide); LOOK[x] outside (Debian cloud images page and its directory listing); DEC[x] distribution and release; DEC[x] variant (azure/ec2/generic/genericcloud/nocloud); DEC[x] format (`.qcow2`/`.raw`/`.tar.xz`, not explained on the page). Cause: no image with the way.

### S3 First `virt-install`
- Source (1): manual page examples and option texts; `--osinfo list` ("Use '--osinfo list' to see a full list"); `--graphics none` from the ARM example ("Start serial QEMU ARM VM"); `--filesystem /source/on/host,/target/point/in/guest` ("The most simple invocation").
- Commands: `virt-install --cloud-init=?`, `--filesystem=?`, `--osinfo list`, then
  `virt-install --connect qemu:///system --name lt-libvirt2 --memory 4096 --vcpus 2 --import --disk <SCRATCH>/lt-libvirt2.qcow2 --osinfo debian13 --cloud-init clouduser-ssh-key=/home/dev/.ssh/id_ed25519.pub --filesystem <SCRATCH>/myproject,/home/debian/myproject --graphics none`
- Happened: "WARNING … may not be accessible by the hypervisor. You will need to grant the 'libvirt-qemu' user search permissions for the following directories: [three parent directories]" then "ERROR Cannot access storage file '…' (as uid:64055, gid:64055): Permission denied". No domain left. Found later by chance: this run created a storage pool named `libvirt` (the name of my directory) on the whole of <SCRATCH>, active and autostarted, without a word.
- Know what to do? Yes (wrongly). Know it worked? The error is clear; the pool is not shown.
- Events: DEC[i] the machine's name; REC[x] #1 disk not readable by the hypervisor's user: the message names the fix (grant search permission), not the command; here the directories belong to the session harness, so I did not change them (on a workstation they would be the person's home directory, opened to another account); FB[x] pool `libvirt` made silently.

### S3b A storage pool of my own, the image as a volume
- Source (1): manual page `--disk`: "vol: An existing libvirt storage volume to use. This is specified as 'poolname/volname'". (2): `virsh help` (lines "pool-define-as", "pool-build", "pool-start", "vol-create-as", "vol-upload upload file contents to a volume"), `virsh help pool-define-as|vol-upload|vol-create-as`; https://libvirt.org/storage.html: "A pool with a type of dir provides the means to manage files within a directory … If the directory does not exist at the time the pool is defined, the build operation can be used to create it."
- Commands: `virsh help`; three `virsh help <cmd>`; `virsh pool-list --all --details`; `virsh pool-define-as lt-libvirt2 dir --target /var/lib/libvirt/images/lt-libvirt2`; `virsh pool-build lt-libvirt2`; `virsh pool-start lt-libvirt2`; `virsh vol-create-as lt-libvirt2 lt-libvirt2.qcow2 20G --format qcow2`; `virsh vol-upload lt-libvirt2.qcow2 <SCRATCH>/lt-libvirt2.qcow2 lt-libvirt2`; `virsh vol-info …`; `virsh vol-list lt-libvirt2`; `virsh pool-dumpxml libvirt`; `virsh vol-list libvirt`.
- Happened: all succeeded. `vol-info` after the upload: "Capacity: 3.00 GiB", not the 20G just asked for. `pool-list` showed `boot-scratch`, `devvm` (others') and the unexpected `libvirt` (path = my <SCRATCH>, so mine).
- Know what to do? No. Know it worked? Partly.
- Events: CON[x] storage pool and volume; LOOK[x] product help (virsh pool/vol commands); LOOK[x] product documentation (storage.html); DEC[x] where the pool's directory goes (I copied the pattern of another's pool path); OTH[x] the pools `boot-scratch` and `devvm` are others' and every pool/vol command accepts them; FB[x] capacity silently back to 3 GiB after the upload. Cause of all: REC #1.

### S4 Second `virt-install`, then virtiofs
- Command: as S3 with `--disk vol=lt-libvirt2/lt-libvirt2.qcow2`.
- Happened: "ERROR internal error: QEMU unexpectedly closed the monitor … cannot initialize fsdev 'fsdev-fs0': failed to open '<SCRATCH>/myproject': Permission denied". No fix named.
- Source for the fix (2): manual page: "Complete details at https://libvirt.org/formatdomain.html#filesystems"; there: "Since 6.2.0, type='virtiofs' is also supported. Using virtiofs requires setting up shared memory, see the guide: Virtiofs"; https://libvirt.org/kbase/virtiofs.html: "Don't forget the <memoryBacking> elements", "target dir is an arbitrary string called a mount tag", "guest# mount -t virtiofs mount_tag /mnt/mount/path". That virtiofs gets around the permission error (its helper runs as root on the system connection) is in none of these: (3) outside: asked someone. The XML had to be turned into options: `virt-install --memorybacking=?` lists `source.type`, `access.mode`; `--filesystem=?` lists `driver.type`.
- Commands: `virt-install --memorybacking=?`; third `virt-install` with `--memorybacking source.type=memfd,access.mode=shared --filesystem <SCRATCH>/myproject,myproject,driver.type=virtiofs`.
- Know what to do? No. Know it worked? See S5.
- Events: REC[x] #2 shared folder not readable by the hypervisor's user, fix had to be found; LOOK[x] product documentation (formatdomain + virtiofs guide); LOOK[x] outside: asked someone (virtiofs avoids the permission problem); LOOK[x] product help (suboption lists, to translate XML into options); CON[x] virtiofs with shared memory backing.

### S5 The machine never boots
- Happened: third run printed "Creating domain…", "Booting `Debian GNU/Linux'", then "Domain creation completed. Restarting guest." and after that "Booting `Debian GNU/Linux'" once a second, for ever (58 times in 75 s). `virsh list`: running. `virsh domifaddr`: empty.
- Tried: `virsh dumpxml`, `virsh domstate --reason` ("running (booted)"), `virsh console`; `virsh destroy` + `virsh undefine` (mine: the domain is named `lt-libvirt2` and its only disk is my volume, `virsh domblklist`); `virsh vol-download` + `cmp` (volume identical to the download); run 4 without the shared folder (same loop); `sudo tail /var/log/libvirt/qemu/lt-libvirt2.log` (nothing); `lscpu`; run 5 with `--cpu host-model` (same); `sha512sum` against Debian's `SHA512SUMS` (matches); run 6 with `--boot uefi`: boots to "localhost login:".
- Source: `--boot uefi` appears in the manual page's SEV example and nowhere as a remedy: (3) outside: asked someone / trial. No message pointed anywhere.
- Know what to do? No. Know it worked? No: "Domain creation completed" was printed for a machine that never started.
- Events: FB[x] "Domain creation completed. Restarting guest." on a boot loop; REC[x] #3 boot loop, fix had to be found; LOOK[x] outside: asked someone (UEFI); CON[x] firmware (BIOS/UEFI) and its nvram. One use of sudo (reading the log). Caveat: may be particular to this host (nested virtualisation on AMD) with this image; not established.

### S6 Undefine refuses; grow the disk
- Commands: `virsh destroy lt-libvirt2`; `virsh undefine lt-libvirt2` → "error: Requested operation is not valid: cannot undefine domain with nvram"; `virsh help undefine` (on screen from S5: "--nvram remove nvram file"); `virsh undefine lt-libvirt2 --nvram`; `virsh help vol-resize`; `virsh vol-resize lt-libvirt2.qcow2 20G lt-libvirt2`; `virsh vol-info`.
- Events: REC[x] #4 undefine with nvram, the message names the cause, the option is in the product help; LOOK[x] product help (vol-resize).

### S7 Seventh run: machine up, no network
- Command: run 7 = run 3 plus `--boot uefi`. Boots to "localhost login:". `virsh domifaddr lt-libvirt2`: empty, also after 20 s; `virsh domiflist` shows the interface; `virsh net-dhcp-leases default` has no line for its MAC.
- Cause, known to me and in no source at hand: the disk had been started once in S5 (run 6), cloud-init had set it up for that machine's network card; the new domain has another MAC. (3) outside: asked someone.
- Fix: `virsh destroy`, `virsh undefine --nvram`, `virsh vol-upload` again (capacity back to 3 GiB, old data left behind the image, so:) `virsh vol-delete`, `virsh vol-create-as`, `virsh vol-upload`, `virsh vol-resize`, `virsh vol-info`, run 8 of `virt-install` (same command as run 7). `virsh domifaddr lt-libvirt2`: one ipv4 address, ADDRESS-A.
- Know what to do? No. Know it worked? No (nothing said the network was missing).
- Events: FB[x] no network, no message; REC[x] #5 fix had to be found; LOOK[x] outside: asked someone; HID[x] the first start writes the machine's identity into the disk, and a new domain on that disk does not get a network: nothing links the two.

### S8 Get in
- Source (1): console output "Escape character is ^] (Ctrl + ])"; (2) `virsh help | grep -i addr`: "domifaddr Get network interfaces' addresses for a running domain"; (3, already open) OpenStack page: login account `debian`.
- Commands: `virsh help | grep -i addr`; `virsh domifaddr lt-libvirt2`; `ssh debian@ADDRESS-A`.
- Happened: `virt-install` leaves the person at "localhost login:", where the account has no password (only the ssh key was set). ssh works; `sudo` works without a password; root file system 20G.
- Events: FB[x] console login prompt that cannot be used; LOOK[x] product help (domifaddr); VAL[x] the address; VAL[x] the account name `debian`; ssh wrote three lines into `~/.ssh/known_hosts` (outside <SCRATCH>).

### S9 Mount the checkout
- Source (1): virtiofs guide, "guest# mount -t virtiofs mount_tag /mnt/mount/path".
- Commands (guest): `mkdir ~/myproject`; `sudo mount -t virtiofs myproject ~/myproject`; `ls -lan ~/myproject`; `id`; `git status`; `echo hello > lt-test.txt`.
- Happened: files visible, owner 20335:1001; "git: command not found"; "lt-test.txt: Permission denied" (guest user has uid 1000).
- Events: VAL[x] the mount tag `myproject` (needed again in S14).

### S10 Make the checkout writable
- Source (3): outside: asked someone (a guest account with the host's uid and gid; `useradd`'s manual is another tool's). Alternatives seen and not taken: work as root in the guest (files on the host would then belong to root), or open the checkout to everyone on the host.
- Commands (guest): `sudo cat /etc/sudoers.d/90-cloud-init-users`; `sudo groupadd -g 1001 dev`; `sudo useradd -m -u 20335 -g 1001 -s /bin/bash dev`; `sudo cp -r /home/debian/.ssh /home/dev/.ssh`; `sudo chown -R dev:dev /home/dev/.ssh`; `echo "dev ALL=(ALL) NOPASSWD:ALL" | sudo tee /etc/sudoers.d/91-dev`; `sudo umount /home/debian/myproject`; `sudo mkdir /home/dev/myproject`; `sudo chown dev:dev /home/dev/myproject`; `sudo mount -t virtiofs myproject /home/dev/myproject`; then `ssh dev@ADDRESS-A`, `echo hello > lt-test.txt`, and on the host `ls -la <SCRATCH>/myproject/lt-test.txt` → there, owner dev. **(a) reached.**
- Events: REC[x] #6 fix had to be found; LOOK[x] outside: asked someone; DEC[x] which of three ways; HID[x] the guest account's uid must equal the owner's uid on the host, nothing says so; VAL: the account is now `dev` (replaces `debian`, not counted twice).

### S11 git
- Commands (guest): `sudo apt-get update`; `sudo apt-get install -y git ca-certificates curl`; `git status` → "On branch main … Untracked files: lt-test.txt". **(b) reached.** No event (the profile knows apt; intrinsic).

### S12 Docker
- Source (3, intrinsic): https://docs.docker.com/engine/install/debian/, "Install using the apt repository": the key and repository commands, then "sudo apt install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin".
- Commands (guest): the five repository commands, `sudo apt-get update`, the install, `docker compose version` → "Docker Compose version v5.8.1"; `sudo docker run --rm hello-world` → "Hello from Docker!". **(d) reached.**
- Events: LOOK[i] outside (Docker's documentation).

### S13 Claude Code
- Source (3, intrinsic): https://code.claude.com/docs/en/setup: "curl -fsSL https://claude.ai/install.sh | bash", "run `claude --version`".
- Commands (guest): the install; `claude --version` in a new login shell → "2.1.352 (Claude Code)". The installer said "~/.local/bin is not in your PATH" and named the command; a new login shell has it. **(c) reached.**
- Events: LOOK[i] outside (Claude Code's documentation).

### S14 Leave, list, stop, start, back in
- Source (1): `virt-install`'s own text "virsh --connect qemu:///system start lt-libvirt2"; (2) `virsh help`: "list", "shutdown gracefully shutdown a domain", "start".
- Commands: `virsh help | grep …`; `virsh list --all`; `virsh shutdown lt-libvirt2` ("is being shutdown", returns at once); `virsh list --all` until "shut off"; `virsh start lt-libvirt2`; `virsh list --all`; `virsh domifaddr lt-libvirt2`; `ssh dev@ADDRESS-A`.
- Happened: back in; `~/myproject` is an empty directory, no message; `sudo mount -t virtiofs myproject ~/myproject` again; `git status`, `claude --version`, `docker compose version` work.
- `virsh list --all` on the system connection shows every user's machines (earlier in the run it showed another tester's beside mine).
- Events: LOOK[x] product help (shutdown/list); OTH[x] the list is everybody's, every command takes any name; FB[x] the share is gone after a restart, silently; REC[x] #7 mount again by hand (command known from S9; making it permanent would be a lookup outside, not done).

### S15 Remove
- How I knew each thing was mine, written before removing: domain `lt-libvirt2`: my name, made by run 8, `virsh domblklist` shows only `/var/lib/libvirt/images/lt-libvirt2/lt-libvirt2.qcow2`, `virsh dumpxml` shows my <SCRATCH>/myproject as the share and nvram `lt-libvirt2_VARS.fd`. Volume and pool `lt-libvirt2`: made in S3b/S7, path `/var/lib/libvirt/images/lt-libvirt2`. Pool `libvirt`: `virsh pool-dumpxml libvirt` gives exactly my <SCRATCH> as its path; it has no prefix of mine, so the path is the only proof. `known_hosts`: the file did not exist at the start; `ssh-keygen -F ADDRESS-A` found three lines, the file had three lines.
- Source (2): `virsh help destroy` ("--remove-logs remove domain logs"), `virsh help undefine`, `virsh help pool-delete`; storage.html: "Stopping the pool (somewhat unfortunately referred to by virsh and the API as "pool-destroy")".
- Commands: `virsh destroy lt-libvirt2 --remove-logs`; `virsh undefine lt-libvirt2 --nvram`; `virsh vol-delete lt-libvirt2.qcow2 lt-libvirt2`; `virsh pool-destroy lt-libvirt2`; `virsh pool-delete lt-libvirt2`; `virsh pool-undefine lt-libvirt2`; `virsh pool-destroy libvirt`; `virsh pool-undefine libvirt` (not `pool-delete`: that acts on the directory itself); `ssh-keygen -R ADDRESS-A` (leaves `known_hosts.old`); `rm` of `known_hosts.old`, of the then empty `known_hosts`, of `lt-test.txt` and of the downloaded image.
- Checked afterwards: `virsh list --all` (empty); `virsh pool-list --all` (`boot-scratch`, `devvm`); `virsh vol-list boot-scratch` (empty); `virsh net-list --all` (`default`); `sudo ls` of `/var/lib/libvirt/images`, `/var/lib/libvirt/qemu/nvram`, `/var/lib/libvirt/boot`, `/var/lib/libvirt/swtpm` (nothing of mine); `sudo ls /var/log/libvirt/qemu` → **`lt-libvirt2-fs0-virtiofsd.log` still there**, and `/var/log/swtpm/libvirt/qemu/lt-libvirt2-swtpm.log`; removed both with `sudo rm -f <the two full paths>`; `sudo find /var/log /var/lib/libvirt /etc/libvirt /run/libvirt -name '*lt-libvirt2*'` (nothing); `pgrep -f lt-libvirt2` (nothing); `~/.ssh` as at the start; `git status` in the checkout clean.
- Events: LOOK[x] product help (the order destroy/delete/undefine for a pool); IRR[x] `virsh undefine`; IRR[x] `virsh vol-delete`; IRR[x] `virsh pool-delete` (none has a dry run or an undo); OTH[x] pool `libvirt` carries no name of mine and sits beside others' pools; LEFT[x] the virtiofsd log; LEFT[x] the swtpm log (root's and tss's files, no `virsh` command lists or removes them; `--remove-logs` took only the machine's main log).
- Still there: one line in `virsh net-dhcp-leases default` for my machine's MAC, until it expires (about 13:25 UTC); no command removes it.

## Plain numbers

- Commands typed: about 147 (host about 111, guest about 36); `virt-install` run 8 times.
- Administrator rights on the host: 6 command lines (`sudo tail` of the log, three `sudo ls`, `sudo rm` of two logs, `sudo find`). In the guest: about 25 `sudo` commands.
- Documents opened: 10 (`virt-install --help`, its manual page, OpenStack image guide, Debian cloud images page, libvirt formatdomain, libvirt virtiofs guide, libvirt storage, `virsh help` and its subcommand pages, Docker's Debian install page, Claude Code's setup page).
- Distance: the manual page's `--import` is at line 550 of 1900, `--cloud-init` at 695, `--filesystem` at 1051, EXAMPLES at 1811.
- Packages installed on the host: none.
