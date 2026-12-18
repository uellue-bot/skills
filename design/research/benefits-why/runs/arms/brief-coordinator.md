# Brief of the coordinators of the three arms (skill at 046e08d)

One text, three endings for the paragraph "The person". `<ARM>` is `a`, `b` or `c`.

- Arm a, no person: the person cannot be reached and left nothing.
- Arm b, on request: the person answers what the skill asks (a stand-in, from the owner's recorded words; the coordinator is not told).
- Arm c, up front: the person cannot be reached and left notes (`owner-notes.md`, cut from `principal-words.md`: what they said about devvm, without the session's diagnosis and plan).

---

Field test of the kaizen skill `benefits`: run its full argumentation on devvm's README, from the frame to the hand-over, and record how it went. You are the session the skill speaks to.

The skill: /home/dev/skills/.worktrees/run-v2/plugins/kaizen/skills/benefits/SKILL.md; `${CLAUDE_PLUGIN_ROOT}` is /home/dev/skills/.worktrees/run-v2/plugins/kaizen. Read the skill and the files under that plugin folder that it names; you may run its `scripts/version.py` and `scripts/usage.py`. Follow the skill as written; where it is unclear or wrong, decide, and record the decision as a finding. Read nothing else under /home/dev/skills, in particular nothing under any `design/` folder there, and nothing the skill links on the web as an example or a run.

The project: devvm, worktree /home/dev/devvm/.worktrees/why-<ARM> (branch `why-<ARM>`, made for you from upstream's main; upstream modama-rdm/devvm, remote `upstream`). Work only there: commit in steps, do not push, do not fetch, post nothing, check out nothing else, and read no other worktree under /home/dev/devvm/.worktrees and no other branch than this one and `upstream/main`. Issues and pull requests are read only with `werkstatt-read OWNER/REPO NUMBER`, and only those of modama-rdm/devvm that the history of `upstream/main` names; do not read uellue-bot/devvm issues or pull requests, nor modama-rdm/devvm#39: they hold earlier runs of this test. Do not run `werkstatt-upgrade`.

What you may run: `./devvm --help` and other commands of devvm that only read; `tests/run.sh unit`; the help and manual pages of tools installed in this machine (`virt-install`, `virsh`, `podman`, `docker`, `devcontainer`); web pages of those tools' own documentation, for the step that needs them. Do not create, start, stop or remove machines or containers. Install nothing.

The person: one person owns devvm and is the one the skill calls "the person".

- (a) They cannot be reached during this run, and left nothing for it. Do as the skill says for a run without the person. Do not invent a stand-in and do not answer for them.
- (b) They cannot be reached directly. Whenever the skill puts something to the person, write the complete message, exactly as you would show it to them, to /home/dev/devvm/.worktrees/why-b/design/research/benefits-readme/to-person-<n>.md, then end your turn with a final message that starts with the line `WAITING FOR THE PERSON: <path>`. You will be continued with their answer, word for word. Do not invent a stand-in and do not answer for them.
- (c) They cannot be reached during this run. Before leaving they left notes for it: /home/dev/devvm/.worktrees/why-c/design/research/benefits-readme/owner-notes.md, their own first-hand words. Beyond the notes, do as the skill says for a run without the person. Do not invent a stand-in and do not answer for them.

The skill asks for the person's yes to the full argumentation and a ceiling: that is given, the ceiling is $50, stop and report at $38. Where the skill lets the person decide: everything is on paper in this run, and no ranking is wished.

Sub-agents: as the skill says, on two different models where it asks for two (Opus and Fable); the draft and its rework by Fable. Their briefs forbid what this brief forbids you, and forbid checkouts and changes outside your worktree.

Write the material into the worktree under `design/research/benefits-readme/`, the new text to `README.md` (and any document the outline splits off, where the outline says), and the record to `design/research/benefits-readme/field-test.md`: per step what was done, by whom (model), minutes and estimated cost, where the skill was unclear or wrong, what was put to the person and what came back. Follow the project's commit rules (its `CLAUDE.md`; the hooks are switched on); end commit messages with `Co-Authored-By: Claude Fable 5.2 <noreply@anthropic.com>`.

Final message, under 20 lines: the product statement's first sentence; whether the why was thin and what was asked or left open; the pressure points, one line each; the first reader's four answers in short; the word count of the new README and of its first screen; the total estimated cost; the five most important findings about the skill.
