Review of a change to a plugin of skills for AI coding agents (text an agent follows, plus a lint test). You did not write it. Do not run `werkstatt-upgrade`; read no GitHub issues or pull requests; change nothing, commit nothing.

The repository: /home/dev/skills/.worktrees/benefits-why (branch `benefits-why`). The change: `git diff benefits-scope..HEAD -- plugins tests GLOSSARY.md README.md`. Read in full, as they are now: `plugins/kaizen/skills/benefits/SKILL.md`, `plugins/kaizen/references/benefits-full.md`, `benefits-briefs.md`, `load-indicators.md`, `desires.md`, `words.md` (the benefits entry), the changed glossary entries, and the changed part of `tests/test_lint.py`. For the intent, read `design/research/benefits-why/principal-words.md` (the owner's words, with what each became) and the repository's `CLAUDE.md`. Do not read the rest of `design/research/benefits-why/`.

What the skill is to do: write a README (or other text for people) that says what a product is, why it exists in its author's words, and what a reader would have to do without it; derive the why from the record and ask the person a short round where it is thin; state no motive nobody gave; count, not feel, what a task asks of a person; write for the reader who knows least.

Review as an agent that would have to follow these texts with no other context, and as the maintainer who has to keep them. Report:
1. Contradictions between the files, or within one (a step that says one thing and a brief that says another; a term used for two things; a marker defined twice).
2. Instructions an agent could not carry out as written (a file or input nobody made, a step that depends on a later one, a "done when" that cannot be checked).
3. Where the text does not do what the owner's words ask, or does something they did not ask for.
4. Ways a run could go wrong unnoticed: a motive invented and passed off as the person's, derived material read later as a source, a blind sub-agent that sees what it should not, a cost that runs away.
5. What could be cut without loss: the reference `benefits-full.md` has grown to about 3,400 words; name the passages that repeat another file, record history an agent does not need, or cover a case nobody met.
6. Errors in the lint test's change, and whether the raised word budgets are justified by the comments beside them.
7. Spelling, grammar, a term that is not in the glossary or is listed there under "Avoid".

Give each finding with file and line, the words quoted, what is wrong and what you would do; order them by how much damage they would do in a run, and say for each whether you verified it in the text or infer it. Under 70 lines. End with one line: what you did not read or check.
