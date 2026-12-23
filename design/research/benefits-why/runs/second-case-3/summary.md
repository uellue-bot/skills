# Second test case, third run: the changed rule for a library's reader (2026-12-23)

Written by the session (Fable) in the agent machine `werkstatt-dev`; not reviewed by a person. Nothing of the package was run, and nothing was posted to its project.

## For people

The skill at 6057332 ran its full argumentation on sparseconverter's README again, with the owner's remark as the only note and nobody to ask (about $24 by the run's estimate, 40 minutes). The question was whether the changed rule for a library's first reader gives a reader inside the audience.

- **It does.** The first reader said "for me: yes, it describes my function"; in the run before, with the old rule, the reader said "probably not for me". A fresh second reader after the correction answered the same. The run still calls the rule's reader unlikely (someone who needs a converter for sparse arrays and knows no sparse library) and named it as an assumption on top of its hand-over.
- **The README** has 703 words (the current one 625, the run before 794, the first attempt 2,903), a first screen of 201. `README-draft.md` beside this file.
- **It names one library bug** as its example of what the package hides (a SciPy matrix with a position stored twice or out of order, read wrongly by some versions of pydata `sparse`). The run before named none. Whether one example serves the owner's point ("they don't need to know about all the bugs") or goes against it is theirs to say.
- **The example's printed output is not verified**: nothing of the package was run, in this run as in the others.
- **Length against the reader**: the rule that a rework keeps the draft's length made the correction cut three true sentences, and the second reader then missed one of them. A short text leaves the rule little room.
- **Sentences not understood**: 10 on the reworked text, 6 by a fresh reader on the corrected one. Different readers, so an indication.

## For agents

- Brief: `brief-run-v7.md`; the run's record with ten findings: `field-test.md`; its hand-over: `hand-over.md`. The branch `readme-benefits-3` (a28bcbc) lives only in this machine's scratch folder, a worktree of the read-only clone.
- The run's deviations: its reader brief also asked for places past the first steps; it fixed one wording itself after the correction; it inserted one file header with a replacement command; it wrote no ledger into the third party's repository.
- Open for the skill, not applied: a correction after the first reader against the length rule (the run's F3); how many places a reader cannot follow past the first steps (F10); whose words commit messages are where a project has several maintainers (the run's fifth finding).
