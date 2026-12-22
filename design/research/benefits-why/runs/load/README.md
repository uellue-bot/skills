# Four counted runs of one task: what a person is asked, with and without devvm

Not reviewed by a person. Runs of 2026-12-18 in the agent machine `werkstatt-dev`, one tester each (Opus), brief `brief-tester.md`, counting rules: the first version of `plugins/kaizen/references/load-indicators.md` (commit f81bc62). Reports and logs: `<way>-report.md`, `<way>-log.md` (the test machines' private addresses are replaced in the copies).

## For people

The task: get a shell in an isolated place where an AI coding agent can work on a checkout (the checkout shared, `git status` working, Claude Code installed, Docker Compose usable), then find what is running, stop it, start it, get back in, and remove everything without touching what belongs to others. The person: a research software engineer who uses git, Python, a shell and ssh, and has never set up a virtual machine or written a container file.

| | bare libvirt | bare Podman | devcontainer | devvm |
|---|---|---|---|---|
| Commands typed (about) | 105 | 33 | 20, and 28 removals | 30 |
| Uses of administrator rights | 6 | 0 | 0 | 0 |
| Decisions without a default (extraneous) | 10 (6) | 4 (3) | 4 (3) | 2 (1) |
| Concepts needed and not explained | 13 | 2 | 5 | 0 that a step needed; 3 in the README's opening |
| Lookups: in the tool's own help or documentation / outside it | 7 / 9 | 4 / 2 | 3 / 4 | 2 / 0 |
| Recoveries from an error | 6 | 3 | 2 | 0 |
| Things of other users in reach | 5 | 1 | 3 | 2 |
| The isolation weakened on the way | yes: the shared folder's server runs as root | yes, for Compose: the host's socket | yes: the container runs privileged | no |
| Left behind that no command removes | log lines, leases | none | none after 28 removals by hand | host-key and lock files |
| Level by the first rule | heavy | heavy | heavy | heavy |
| Level by the changed rule | heavy | heavy | heavy | moderate |

What the runs show:

- **The principal's account is reproduced.** With a devcontainer, the tool ends at starting and entering; finding, stopping and removing are plain Docker on a daemon shared by all users, where the container had a random name. With libvirt, the person has to answer thirteen things they have no word for; the default way to share a folder broke git on the host. With Podman, the container stopped silently with its shell.
- **Each of the three ways without devvm gave up part of the isolation to finish the task**, and nothing on screen said so. No indicator covered that; the changed rules add "goal undone".
- **With devvm no command had to be looked up outside its own text and nothing failed.** What the person no longer decides: which system image, how to install it unattended, which user and password, how to find the machine's address, how to share a folder with the right owner, how to get in, what the machine is called.
- **The first rule could not tell devvm from the others**: three terms in the README's opening that no step needs made it "heavy". The changed rule counts a concept only where a step needs it, takes the level from extraneous events only and grades recoveries. It was changed after seeing these four runs, so it fits them by construction; a run of another task has to show whether it holds.
- **Findings about devvm**, for its tracker: `devvm ls` lists other users' machines and `-n NAME` reaches them; `destroy` leaves host-key and lock files in the shared pool and does not say so; `setup` asks whether machines are agent machines by default long before the README explains the term, and a yes breaks the shared checkout; the README has no section on removing devvm; the section a newcomer needs starts at line 979 of 1236.

## The second testers

The same task and brief again, one tester per way on another model (Fable), with the changed counting rules (69e82be); none saw the first runs. Reports and logs: `<way>-2-report.md`, `<way>-2-log.md`. Each cell: first tester / second tester; extraneous events in brackets where the testers gave them.

| | bare libvirt | bare Podman | devcontainer | devvm |
|---|---|---|---|---|
| Level by the changed rule | heavy / heavy | heavy / heavy | heavy / heavy | moderate (the session's re-reading) / moderate |
| Commands typed (about) | 105 / 147 | 33 / 55 | 48 / 46 | 30 / 24 |
| Decisions without a default | 10 (6) / 7 (6) | 4 (3) / 4 (3) | 4 (3) / 3 (2) | 2 (1) / 1 (0) |
| Concepts a step needs | 13 / 4 | 2 / 1 | 5 / 2 | 0 / 0 |
| Lookups outside the tool's own help and documentation | 9 / 8 | 2 / 3 | 4 / 6 | 0 / 0 |
| Recoveries | 6 / 7 | 3 / 6 | 2 / 3 | 0 / 0 |
| Things of others in reach | 5 / 3 | 1 / 2 | 3 / 2 | 2 / 0 |
| Goal undone | counted as irreversible / on paper only | not counted / 0 (the manual warns) | counted as a concept / 1 | 0 / 0 |
| Left behind | log lines / 2 log files | 0 / 0 | 0 after 28 removals / 4, and build cache | host-key and lock files / the same 4 files |

- **The level agrees in all four ways, and so do the causes** each tester names as most costly. The second devvm tester reached "moderate" by the changed rule without knowing that the session expected it.
- **The counts differ by up to a factor of three** (concepts with libvirt: 13 against 4), because the testers took different routes (an unattended install against a ready image) and pushed differently far (Docker inside the Podman container). The counts say where the load is and of what kind; they are not a measurement to two digits.
- **What the testers decided differently, for the next version of the rules:** whether others' things are "in reach" when the tool marks one's own and acts on it by default (devvm: 2 against 0); whether a goal is undone when the text at hand warns (Podman's `--privileged`); how to count a search the tool gives no reason to start (devvm's leftover files); knowledge the tester had and could not source ("asked someone": four of the second libvirt tester's six outside lookups); a removal the task asks for, counted as irreversible or not.
- **With devvm, neither tester had an error to repair or a source outside its README and output to open.** Both found the same two faults: `destroy` reports the machine as removed and leaves four files in the shared pool, a private host key among them; no way to remove devvm is documented (`install.sh --help` installs again).
- A possible fault of the bare-libvirt way that neither tester verified: on the system connection the shared folder's helper runs as root, so root in the guest may be able to write root-owned files into the checkout on the host.

## Two more runs of devvm, following the first blind run's README

The same task and brief, with the README that the changed skill's first run wrote (devvm branch `why-pilot`, ffca259) in place of main's; testers on Opus (`devvm-3a-`) and Fable (`devvm-3b-`), third version of the rules. The set-up step was on paper in both, since the site settings existed.

| | main's README (first / second tester) | the first run's README (3a / 3b) |
|---|---|---|
| Level | moderate / moderate | moderate / moderate |
| Commands typed on the host (about) | 30 / 24 | 20 / 13 |
| Lookups outside the tool's own help and documentation | 0 / 0 | 0 / 0 |
| Recoveries | 0 / 0 | 0 / 0 |
| Documents opened | README | README / README and `docs/reference.md` |
| Line where the first steps start | 979 of 1236 (the newcomer's section) | 57 of 414 |
| Left behind | the 4 files | the 4 files / and lines in virt-install's log |

- **The shorter text loses nothing a tester needed**: both reached every end in about five minutes without leaving the README (one opened the reference to look for an uninstall and found none).
- **The level stays "moderate" for a reason no text removes**: `destroy` leaves four files. Without them the first tester would have rated "light".
- **The set-up question** about agent machines is met on paper in both: the new README says in bold which answer its path needs; the default at the prompt is still the other one.
- New cases the rules do not decide, from the two reports: a prompt whose default contradicts the text's own path; a default that does more than asked (`setup-dev` installs three add-ons of other authors); a lookup that finds nothing; "left behind" per thing or per cause; removing the product itself.

## For agents

- The testers could not write `report.md` (the harness refuses report files from sub-agents); the reports here are their final messages, word for word, extracted from the task records.
- The testers' lists of cases the rules did not decide (nine, eight, nine and seven cases) are at the end of each report; the changed rules answer them: a concept counts only where a step needs it; an example's value is a default only if it fits; a repeated command counts once; one cause with several events is named on each; a task's own outside lookup is intrinsic; a recovery says whether the message named the fix; "goal undone" and "left behind" are new; what was prepared beforehand is named and not counted.
- Weaknesses: one run per way and one model; the tester knows the tools and only pretends not to; a terminal was missing (questions that `create` and `destroy` ask at a terminal were not met); the libvirt run's figures include a second attempt after the first way of sharing failed; commands typed are the testers' own estimates.
- All four cleaned up; checked by the session afterwards: no domains, no containers of theirs, the session's folders back to their permissions.

## The run following the full run's README (2026-12-22)

`devvm-5e-report.md`, `devvm-5e-log.md`: a newcomer's profile following the README that the skill wrote alone at its reviewed state (uellue-bot/devvm#66, why-e 0d140a9), on a real machine, Opus. Every goal reached from the section "A first machine" in order; no lookup outside the README, no recovery; 5 extraneous events from 4 causes, all in devvm and none in the text (what `destroy` leaves in the shared pool; the Claude installer's PATH note; lines in a shared virt-install log); level moderate. The same level and the same main cause as run 4a on the hand-reworked draft (uellue-bot/devvm#65). The run used the host's existing settings file and ssh key, so a first `devvm setup` and a missing key were met on paper only; without a key the tester puts the level at heavy. One run, one model. The first line of the log was edited by the session only to replace an address.
