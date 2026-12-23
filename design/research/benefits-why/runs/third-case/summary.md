# Third test case: Werkstatt's README (2026-12-23)

Written by the session (Fable) in the agent machine `werkstatt-dev`; not reviewed by a person. The principal agreed to the case on 2026-12-23 (`principal-words.md`, item 45).

## For people

The skill at e53aa2f ran its full argumentation on Werkstatt's README, with the principal's recorded words on Werkstatt as notes up front and nobody to ask. The result is the draft pull request uellue-bot/werkstatt#144. The run cost about $36 by its own estimate and took about 50 minutes. Its record with 22 findings about the skill is in that branch: `design/research/benefits-readme/field-test.md`; its hand-over with nine points for the principal: `hand-over.md` beside it.

What the case showed that devvm and the small library had not:

- **The why was not thin.** With the notes, the run found the before, the push, whom it is for and the point for them, and wrote a section of reasons in the README's own voice. This is the first run where the skill did not have to say "thin".
- **Which version the reader gets.** The skill checks the text against the default branch. Werkstatt's README tells the reader to install the release, which is 35 commits behind and lacks much of what the text describes. The skill has no step that asks. A fact check after the run listed the differences.
- **Moved text can be read by a test.** The run moved the section on updating to `docs/`; a test took its commands from the README and failed. The run did not see it, since it ran only the project's fast check. The session moved the test's source and ran the whole check.
- **A fact check after the run still found something**: one wrong command, nine claims with too wide a scope, and nine things dropped from the old README without a word, two of them install notes that keep a reader from a mistake. The run's own two fact checkers had made 27 single findings before; its reworks drifted (added advice without a source, grew past the length rule).
- **The second blind checker**: in the argument check both checkers doubted the same fourteen rows; in the fact check each found serious points the other missed. One run, so an indication for the later pass on cost, not a rule.
- **Both first readers** recognised themselves and could say what the product is; both would stop at the same step, the packages and group change for virtual machines. That is the product's step, and devvm's.

## For agents

- Brief of the run: `brief-run-w.md` beside this file; of the fact check after it: `brief-factcheck-w.md`. Frozen skill: worktree `run-v6` at e53aa2f.
- The session's corrections on the branch: fb48fe6 (the test's source), ce4f251 (the fact check's findings; not read by a reader since). `./check.sh` at ce4f251: "check.sh: all parts passed", 1097 tests, none skipped.
- Findings of the run the session takes up for the skill (the run's numbers): F13 which version the reader gets; F7 the walker may read the current text's install and first steps; F11 and F17 single findings and what a rework adds; and from the session, the whole check after text was moved. Not taken up now: F12 (one checker in the argument check; for the pass on cost), F9 (a price table).
