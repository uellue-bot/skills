Review a small change to a plugin of agent skills (the kaizen plugin), read-only. Do not run `werkstatt-upgrade`. Do not change, commit or push anything. Do not read GitHub issues or pull requests. Do not read anything under `design/research/` except where named below.

The checkout: `/home/dev/skills/.worktrees/benefits-why` (branch `benefits-why`).

Your subject: `git diff 4967a80 699c529 -- plugins tests design/examples.md design/testing.md` (about 200 added lines, most of them an eval case). It is what changed in the `benefits` skill after an earlier review, from two full runs of the skill on real projects:

1. The drafter's brief: the text states the why in its own voice and quotes nobody, unless the person asked to be quoted (`plugins/kaizen/references/benefits-briefs.md`).
2. Findings of a full run on a command-line tool: the product statement is checked by the argument checkers as row 0, not rated; the session checks each default and each "event the product adds" against the code before step 8; "first screen" is defined; a rework keeps the text's length; a second first reader is a fresh one with the same brief; notes the person left are filed first (`plugins/kaizen/references/benefits-full.md`, `benefits-briefs.md`, `plugins/kaizen/skills/benefits/SKILL.md`).
3. Findings of a full run on a small library: step 4 "Readers" says what a first reader of a library may be assumed to know (`benefits-full.md`).
4. An eval case `plugins/kaizen/evals/benefits-why/why-thin/` (fixture, prompt, three graders), its line in `design/examples.md` (E108) and `design/testing.md`, and the note in `plugins/kaizen/evals/README.md`. The case has not been run: the eval runner in this machine has no login. Do not try to run it.

Read each changed file whole, not only the diff, and what it points to as far as needed (`GLOSSARY.md`; `plugins/kaizen/references/changelog.md`; `plugins/kaizen/references/load-indicators.md` is on a later branch and may be absent here; other eval cases under `plugins/kaizen/evals/` for the form a case takes; `tests/test_lint.py` for the word budgets).

Look for:
- an agent following the text would do the wrong thing, or two places say different things (between these files, and against the glossary, the changelog, the README's description of the skill);
- a reference that leads nowhere (a file, a step number, a term not defined);
- a rule that cannot be followed as written, or that an agent would read two ways;
- something the diff changes that the changelog, the glossary or the README should mention and does not;
- text added that nothing needs, and anything that weakens what the skill did before the change;
- the eval case: does the fixture build what the prompt assumes (read `fixture.sh` line by line; you may run it with `bash` only inside a new empty directory under your scratch space, if it takes a target directory; otherwise read only); could a correct run fail a grader, or a wrong run pass all three; does the case follow the form of the other cases.

Do not judge style beyond clarity. Do not propose features.

Final message, at most 600 words: findings ordered by weight, each with `file:line`, what is wrong, why it matters, and a concrete wording or change; then what you checked and found in order; then what you did not check.
