Review two small changes to a plugin of agent skills (the kaizen plugin), read-only. Do not run `werkstatt-upgrade`. Do not change, commit or push anything. Do not read GitHub issues or pull requests. Do not read anything under `design/research/benefits-why/` except where named below.

The checkout: `/home/dev/skills/.worktrees/hallway-load` (branch `hallway-load`). Three branches are stacked: `benefits-why` (already reviewed, not your subject), then `requirements-why` (one commit), then `hallway-load` (two commits).

Your subject:

1. `git diff benefits-why requirements-why` — the `requirements` skill: its demand section becomes "the why", asked first and as events ("what happened", not "why did you"). Files: `plugins/kaizen/skills/requirements/SKILL.md`, `plugins/kaizen/references/requirements-questions.md`.
2. `git diff requirements-why hallway-load` — the `hallway-test` skill gains a "load mode": a fresh sub-agent does one task and counts events that cost a person effort, by the rules in `plugins/kaizen/references/load-indicators.md` (which the `benefits` skill also uses). Files: `plugins/kaizen/skills/hallway-test/SKILL.md`, `plugins/kaizen/references/load-brief.md`, `plugins/kaizen/references/load-indicators.md`.

Read each changed file whole, not only the diff, and the files they point to as far as needed (`plugins/kaizen/references/benefits-full.md` steps 3, 6 and 7 use the same demand section and the same counting rules; `GLOSSARY.md`; `plugins/kaizen/references/changelog.md`; `tests/test_lint.py` for the word budgets).

What the owner asked for, as background (their words): the requirements should capture "why I created it and why I work on it and use it", derived first from everything available, and where it is unclear "a short interview. That goes then into the requirements in the 'why' section", which "might be short in size, but of pivotal importance for the whole project so that agents don't overlook it in the huge pile of technicalities". And: cognitive load and usability "can also be a good optimization target in hallway tests"; the existing mode (an impatient reader) and the new one stay side by side as alternatives for now.

Look for:
- an agent following the text would do the wrong thing, or two places say different things (between these files, and against `benefits-full.md`, the glossary, the changelog, the README's description of the skills);
- a reference that leads nowhere (a file, a step number, a term not defined);
- a rule that cannot be followed as written, or that an agent would read two ways;
- something the diff promises that the changelog, the glossary or the README does not mention, or the reverse;
- text added that nothing needs (speculative generality), and anything that weakens what the skill did before the change;
- whether the load mode's brief (`load-brief.md`) gives a sub-agent everything it needs and nothing that tells it the expected result.

Do not judge style beyond clarity. Do not propose features.

Final message, at most 600 words: findings ordered by weight, each with `file:line`, what is wrong, why it matters, and a concrete wording or change; then what you checked and found in order; then what you did not check.
