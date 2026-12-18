# Load test, real run, second tester: bare Podman (rootless)

Tester: Fable, 2026-12-18, brief `brief-tester.md`, the changed counting rules (69e82be). The tester's final report, word for word; not reviewed by a person.

# Report: way `podman2` (a container made with Podman as my own user), prefix `lt-podman2`

Real run on 2026-12-18. No `report.md` was written, as instructed; this message is the report. The log is at `/tmp/claude-20335/-opt-werkstatt-claude-home/eda6c222-d877-4050-b81e-884a4e04d069/scratchpad/load2/podman/log.md`. No private IP address appeared in any output, so none had to be replaced.

## Profile
Research software engineer; knows git, Python, shell, ssh; has run `docker run` a few times from a tutorial; never wrote a Dockerfile or set up a VM; libvirt, cloud-init, virtiofs, bridge, subuid and user namespace are unknown. Goal behind the task: an AI coding agent somewhere it cannot harm the workstation or colleagues' things.

Prepared by others, not counted: Podman 5.4.2 working without root for the account; 21 images of other work already in the account's image store (among them `docker.io/library/debian:13`, which I used and did not pull); network access.

Deviation of the harness: no terminal, so `-i` with commands on standard input stood in for `-it` and typing.

## Steps reached and not reached
| End | Result |
|---|---|
| (a) checkout available, change shows on host | reached (`--volume <SCRATCH>/myproject:/work`; probe file appeared on the host, owned by `dev`) |
| (b) `git status` inside | reached, after `apt install git` (the image has no git) |
| (c) `claude --version` | reached: `2.1.352 (Claude Code)`, after adding `~/.local/bin` to PATH |
| (d) `docker compose version` | **reached in name only**: prints `Docker Compose version v5.8.1`, but no Docker daemon can run a container |
| leave, list, stop, start, get back in | reached (`podman ps --all`, `stop`, `start`, `exec`) |
| remove everything | reached; check below |

On (d): `systemctl` fails ("System has not been booted with systemd"), and `dockerd` by hand fails with "Permission denied (you must be root)", said to root. Podman's manual offers `--privileged` and warns that it "should almost never be set as containers can easily break out of confinement". In a trial with a second, privileged container (`lt-podman2-priv`) the daemon started and pulled `hello-world`, then failed to create the container: "failed to mount ... fstype: overlay ... err: invalid argument". I found no source for that in Podman's help or manual and stopped. On paper the real thing takes at least: one more lookup outside, one more concept (overlay on overlay), making the container again with everything installed again, and accepting `--privileged`.

## Indicator table (real run; extraneous in brackets)
| Indicator | Count | Events (step, cause) |
|---|---|---|
| Decision without a default | 4 (3) | S3 which image (E, none proposed for a place to work in); S4 directory inside, `/work` (E, the help's `/var/ctrdir` is an example value); S4 container name (I); S9 privileged against the manual's warning, or no Docker (E) |
| Concept the step needs | 1 (1) | S9 why root in the container is not root: capabilities, user namespace (E) |
| Lookup | 8 (6) | Product help, all E: S4 `podman run --help` for `--volume`; S6 `podman start --help` for `--interactive --attach`; S9 `man podman-run` for `--privileged`; S10 `podman ps --help` for `--all`; S12 `podman exec --help`. Outside: S8 Claude Code setup page (I); S9 Docker's Debian install page (I); S9 Docker's daemon page for `dockerd` (E, the container has no init system) |
| Value to carry | 2 (2) | S12 `/work`, nothing shows the mount again on return (E); S13 the image list from before the start, the only way to know I fetched none (E) |
| Hidden dependency | 1 (1) | S9 Docker inside works only with an option given when the container was made (E) |
| Feedback missing or misleading | 5 (5) | S5 I am root inside and my files show as root's, unexplained; S6 leaving the shell stops the container, unsaid; S9 "you must be root" said to root; S10 `podman ps` empty although my container exists (same cause as S6); S11 warning "SIGTERM failed ... resorting to SIGKILL" after 10 s on a normal stop |
| Recovery | 6 (5) | S5 git missing (E, fix known to the profile); S7 `sudo` missing when following docs (E, fix known); S8 PATH for `claude` (I, message named the fix); S9 no systemd (E, fix had to be found); S9 `dockerd` permission denied (E, fix had to be found); S9 overlay mount failure in the privileged trial (E, fix not found) |
| Irreversible step | 1 (0) | S13 `podman rm` discards everything installed in the container, without asking (I) |
| Something of others in reach | 2 (2) | S13 `podman rm --force --all`, an example in the help, removes every container of the account; S13 images: the store is the account's, `podman rmi` takes what other work needs |
| Goal undone | 0 | `--privileged` gives up isolation, but the manual at hand says so, so by the rule it is not counted |
| Left behind | 0 | |

Causes behind the extraneous events: about 7 (no proposed image or mount point; bare image without git, sudo, curl; container lives only as long as its shell; root mapping unexplained; no init system and no privileges for a nested Docker; one store per account; the stop warning).

Plain numbers: about 55 distinct commands typed (26 on the host, 26 in the container, 3 more in the privileged trial; a repeated command counted once); administrator rights on the host 0, root inside the container throughout; 11 documents opened (`podman --help`, Introduction, `run`/`start`/`exec`/`ps`/`rm --help`, `man podman-run`, Claude Code setup, Docker install, Docker daemon). Work time: 12:13:47 to 12:17:01 UTC, about 3.5 minutes of an agent's clock, which says nothing about a person's time.

Terms in the text the profile lacks and no step needed: bind mount, pseudo-TTY, STDIN, pod, OCI, Containerfile, anonymous volume, SELinux/`z|Z`, seccomp, policy-rc.d.

## Level
**Heavy**, by the soft scale's rule: an extraneous lookup outside the product's help (Docker's daemon page), a concept the step needs, and three recoveries whose fix had to be found, all at S9. Without (d) the run would be **moderate** (decisions without a default, something of others in reach; no outside extraneous lookup, no concept). The scale is the plugin's own rule and rests on little: one person's remark and four counted runs.

## Five most costly events
- **1** S9: `docker compose version` prints but nothing can run; three recoveries in a row (no systemd, "you must be root" said to root, overlay mount failure), the last unsolved.
- **2** S9: the only documented route is `--privileged`, which the manual says to almost never set, and which can only be given at creation, so the container and all installs are made again.
- **3** S13: one image and container store per account. `podman rm --all` from the help's own example would remove others' containers, and nothing shows which images are mine.
- **4** S6/S10: the container stops when the shell is left, unsaid; `podman ps` then shows nothing, and getting back in needs a lookup.
- **5** S3/S5: no proposed image; the one chosen has no git, sudo or curl, and shows me as root owning my files without explanation.

## Questions this way made me answer that I had not expected
- Which image? `docker.io/library/debian:13`, because the workstation is Debian and I know apt.
- Where does my checkout go inside? `/work`, invented.
- Which user am I inside, and is root a problem? Root; left unanswered, nothing at hand explains it.
- Does the container survive leaving the shell? No; found out by looking with `podman ps -a`.
- How do I get back in? `podman start --interactive --attach`, later `podman exec`; two ways, the difference unexplained.
- `sudo` in the documentation I follow: drop it, I am root.
- Which shell config file for PATH? `~/.bashrc` of root in the container.
- How does a service start without systemd? `dockerd` by hand, from Docker's documentation.
- Privileged or not? Tried in a second container; not enough.
- Which images are mine to remove? None, known only from the list taken before starting.

## Cases where the counting rules were unclear
- **Recovery whose fix the profile already knows** (git missing, sudo missing): the rule offers only "message named the fix" or "fix had to be found". I counted them as recoveries, marked "fix known to the profile", and kept them out of the scale's "fix had to be found".
- **Documentation pointed to, read in order**: the Introduction of docs.podman.io counted as at hand, `podman run --help` as a lookup. The line between the two is thin when the brief names help, manual and documentation all as the start.
- **Lookup that belongs to a recovery**: counted both (the recovery and the lookup that found its fix), per "count each event, name the cause".
- **Goal undone where the manual warns**: `--privileged` not counted because the text at hand says so. Also not counted: the checkout mounted writable with `.git/hooks` (the task asks for it in every way), and the container's default network reach, which I did not examine and nothing at hand mentions.
- **Intrinsic or extraneous for the PATH recovery**: marked intrinsic (Claude Code's installer on any fresh account), though the bare root account of the image causes it.
- **An avoided event**: curl is missing in the image too; I installed it early because Docker's page was already open. Not counted; on paper recovery +1.
- **Left behind**: had I pulled the image, it would stay after `podman rm`. `podman images` lists it and `podman rmi` removes it, so by the rule it is not "left behind", though nothing ties it to my container.
- **Something of others in reach at a step I did not take wrongly**: counted at the removal step once per kind (containers, images), not per command.
- **Harness artefact**: without a terminal, `podman exec ... bash` did not read `~/.bashrc` and `claude` was not found; not counted.
- **Commands typed**: probes I ran for the measurement (`whoami`, `id`, `ls -ld`) are in the number; a person might type fewer.

## Left behind
Nothing. Checked: `podman ps --all` empty; `podman volume ls` empty; `podman pod ls` empty; `podman network ls` shows only the default `podman`; `podman images` shows the same 21 images as before, none dangling; `git status --short` in `myproject` clean; the scratch folder holds only `myproject` and `log.md`; `~/.local/bin/claude` on the host unchanged (link of 14 December); no `lt-podman2*` in `/tmp` or `/var/tmp`; no `sudo` and no package installed on the host.
