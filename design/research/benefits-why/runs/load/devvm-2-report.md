# Load test, real run, second tester: devvm (default backend, upstream main f9c3479)

Tester: Fable, 2026-12-18, brief `brief-tester.md`, the changed counting rules (69e82be). The tester's final report, word for word; not reviewed by a person.

# Load count: devvm, started from its README (prefix lt-devvm2)

Real run on 2026-12-18, 12:13:47 to 12:19:16 UTC. Not reviewed by a person. `report.md` was not written, as instructed; this message is the report. Log: `/tmp/claude-20335/-opt-werkstatt-claude-home/eda6c222-d877-4050-b81e-884a4e04d069/scratchpad/load2/devvm/log.md`

## Result in short

- Every end of the task was reached, with no error to repair and no source outside devvm's README and output.
- Level by the soft scale's rule: **moderate**. The one thing that decides it: `devvm destroy` leaves four files of the machine in the pool, one of them a private host key, and says nothing. (The rule is the plugin's own and rests on little: one person's remark and four counted runs.)
- If finding those files is counted as an outside lookup, the level is heavy; see unclear case 1.

## Profile

Research software engineer: git, Python, shell and ssh as a user, a few `docker run`. Never set up a VM; libvirt, cloud-init, virtiofs, bridge, subuid and user namespace unknown. Wants an AI coding agent where it cannot harm the workstation. Profile from the brief, not from a stakeholder record.

Prepared by the administrator and not counted: libvirt, Podman, Docker; groups `libvirt` and `docker`; `~/.config/devvm/site.env` (pool, SSH key, size 2 cores / 4096 MB / 20 GB); the Debian base image was already in the pool, so create downloaded nothing. `~/.local/bin/devvm` did not exist at the start.

## Steps

| # | Step | Source | Reached |
|---|---|---|---|
| 1 | `git clone`, `install.sh` | README l.64-70, at hand | yes |
| 2 | `devvm setup` | README l.70, l.95-111 | on paper only (site.env must not change) |
| 3 | `devvm use lt-devvm2-myproject` | README l.416-417, at hand | yes |
| 4 | `devvm create` (2 min) | README l.171 | yes |
| 5 | `devvm setup-dev` (80 s) | create's output | yes |
| 6 | `devvm ssh`: files shared both ways, `git status`, `claude --version` 2.1.352, `docker compose version` 2.26.1-4 | create's output | (a) (b) (c) (d) all yes |
| 7 | `devvm ls`, `devvm status` | README l.170, l.202 | yes |
| 8 | `devvm stop`, `devvm start`, `devvm ssh` | README l.195 | yes |
| 9 | `devvm destroy` | README l.175 | yes |
| 10 | the rest: `devvm use --clear`, probe file, four pool files, the `devvm` link | README l.418; otherwise by hand | yes |

Not reached: nothing. No terminal in this run: I ran `devvm ssh 'CMD'` where a person works in the shell, and `destroy -y` where devvm asks; neither is counted.

## Indicator table (real run; extraneous in brackets)

| Indicator | Count | Events |
|---|---|---|
| Decision without a default | 1 (0) | step 3: the machine's name. devvm has a default (`myproject-main`); the brief's prefix forbids it. Intrinsic to this test. |
| Concept the step needs | 0 (0) | |
| Lookup | 2 (2) | step 10: where the machine's leftover files are (product: destroy's question names the pool, README l.386 mentions a host key file). Step 10: how to uninstall devvm (product help, nothing found; done from shell knowledge). |
| Value to carry | 0 (0) | |
| Hidden dependency | 0 (0) | |
| Feedback missing or misleading | 2 (2) | step 9: "Destroyed …: the disk and 1 snapshot(s) are removed" while four files stay. Step 10: `install.sh --help` prints no help and runs the install again. |
| Recovery | 0 (0) | |
| Irreversible step | 1 (0) | step 9: destroy; devvm asks and names the VM and disk. Intrinsic. |
| Something of others in reach | 0 (0) | see unclear case 2 |
| Goal undone | 0 (0) | see unclear case 3 |
| Left behind | 1 (1) | step 9/10: `lt-devvm2-myproject.create.lock`, `.hostkey`, `.hostkey.pub`, `.snapshots.lock` in the pool; no devvm command lists or removes them. |

Two causes give all five extraneous events: destroy keeps the machine's lock and host key files (3 events); no uninstall is documented (2 events).

On paper, kept apart (step 2, `devvm setup`): 1 lookup, extraneous. Setup asks whether VMs are agent machines by default; "agent machine" is explained only at README l.816. A person who came for an AI agent may say yes, and such a machine shares nothing, which would end (a). Whether the prompt offers a default I could not see.

Plain numbers:
- Commands typed: about 24 (17 on the host, 7 in the VM).
- Administrator rights in the task: 0. One no-op `sudo -n true` slipped into my final check.
- Documents opened: 1 (README) plus the command list `devvm`.
- Distance in the README (1236 lines): install l.62, usage l.167, naming l.416, Claude Code l.979. The intro links the last, and create prints the next commands.
- Minutes of work: about 6 at the machine, 3.5 of them waiting. A person's time is mostly reading; I read about 550 lines.

Terms in the text the profile does not know and no step needed: libvirt/KVM, virt-install, qemu-img, setfacl, virtiofsd, cloud-init, NAT network, nftables, bridge, AppArmor, memfd, qcow2, subuid/subgid, agent machine, enrolment.

## Questions this way made me answer, unexpected

- Where to clone devvm: the README gives `~/.local/share/devvm`; I used the scratch folder, by the brief.
- Pool folder, SSH key, agent machines by default, account (setup, on paper): the administrator had answered them.
- The machine's name: default from repository and branch; I set my own with `devvm use`.
- Cores, memory, disk: offered from site.env; taken.
- Which parts `setup-dev` installs: the default, all. That also puts two plugins, Node.js, OpenSpec and screenshot tools in the VM; the first output line says so.
- Whether a writable shared checkout is acceptable for an agent: README l.283-301 warns and names the alternative. Accepted, since the task asks for shared files.
- Confirming destroy: yes.

Not asked at all: which image, which user, how to get in, which address.

## Unclear counting cases

- **1** A lookup for something left behind that the person would never go looking for. I found the four files only because the brief demands an end check. Counted as a product lookup, because destroy's question shows the pool path. Counted as "outside: asked someone", it makes the level heavy. The rules do not say how to count a search that the tool gives no reason to start.
- **2** "Something of others in reach" when the tool marks one's own. `devvm ls` listed another tester's machine (`lt-libvirt2`), and `-n NAME` would address it. But `*` marks mine and every command acts on mine by default. Counted 0; the rule's "must tell it apart themselves" could also be read as 1.
- **3** "Goal undone" when the task itself asks for the weakening. The shared writable checkout lets code in the VM reach the host. The text at hand says so and the task demands it, so 0.
- **4** A lookup that finds nothing (uninstall) and is settled from the profile's general knowledge: counted as a product lookup, not outside.
- **5** A decision forced by the test's own limits (the prefix): counted intrinsic; without the brief it would be 0.
- **6** Events on paper beside a real run of the same task (setup): kept out of the table. So the level ignores what may be the hardest question for this profile.
- **7** Things installed unasked inside the machine: not "left behind" as written, since the machine's removal takes them. Not counted.
- **8** Prompts a terminal would show and this run did not (size, destroy): counted as having defaults, from the README's description, not from seeing them.

## Left behind

Nothing of mine outside the scratch folder. I removed the four pool files and the link `~/.local/bin/devvm` by hand, each identified by my machine's name or by pointing into my clone.

Checked: the pool folder, libvirt's machines, virtiofsd and QEMU processes, Docker and Podman containers, images, volumes and networks, a `find` for `*lt-devvm2*` under home, `/var/lib/libvirt`, `/etc` and `/var/tmp`, and `~/.config/devvm` (both files unchanged).

One trace remains: `virsh vol-list devvm` still names six `lt-devvm2-myproject.*` entries whose files no longer exist. It is libvirt's remembered listing of the shared pool; a refresh of that pool clears it. I did not refresh it, since the pool is shared.

In the scratch folder remain the clone `devvm/`, `myproject/` (clean), `create.out`, `setup-dev.out` and `log.md`.

## Five most costly events

- **1** Left behind: four files per destroyed machine in the pool, a private host key among them; nothing lists or removes them.
- **2** Feedback misleading: destroy's message reads as complete.
- **3** Lookup: finding those files, with no reason given to look.
- **4** On paper: setup's question about agent machines, whose explanation is 700 lines further down and whose tempting answer breaks the task.
- **5** Lookup and misleading feedback: no uninstall is documented, and `install.sh --help` installs again.

Private addresses are replaced by ADDRESS-A in the log and in `create.out`.
