# Field test of the `benefits` skill on the sparseconverter README

Written by the session (an agent, Opus) on 2026-12-23. Not reviewed by a person.

## For people

The `benefits` skill (kaizen 0.6.1-dev.6, commit 6057332, text id `ca220f11`; `version.py` printed "benefits current") ran its full argumentation, all thirteen steps, on the README of sparseconverter, without the maintainer, from notes they left. Everything was on paper: nothing of the project was run. Result: a new `README.md` (703 words, first screen 201; old: 625 words, first screen 22), the changelog moved to `CHANGELOG.md`, the material in this folder, and `hand-over.md`. Estimated cost: about $24 at list price (sub-agents $14.45, measured; the session's own share estimated by the skill's rule of four tenths), under the $30 stop. Wall clock about 40 minutes.

The five findings about the skill that matter most:
- **1** The two blind argument checkers paid off before any text existed: both found the product statement overclaiming in four places (16 formats only with CuPy; "reshaping" is flattening only; dtype handling only for CuPy sparse; "CuPy imported only when asked" false where CuPy is installed). Without them the first screen would have carried all four.
- **2** The fact checks and the first reader find different things: fact checks found ten errors of truth and scope; the first reader found ten sentences a newcomer cannot follow, none of which the fact checks flagged. Both steps are needed, as the skill says.
- **3** The skill's length rules pull against the first reader. Rework "within the draft's length" and a person who wants a short README make every clarification a cut elsewhere: the correction after the first reader had to drop three true sentences to stay under its limit, and the second reader then missed one of them (the install line's dependencies). The skill does not say which wins.
- **4** The rule for "the reader who lives in the before" (only what the first steps cannot do without; nothing of the tools the product wraps) makes an unlikely reader here: someone who needs a sparse-format converter but knows no sparse library. It made the text explain more, which the reader checks valued, but nobody confirmed this reader, and the skill gives no way to check the rule's choice without the person.
- **5** Without the person, step 6 and the motive rules worked as intended: the notes were filed as `[answered]`, nothing else was quoted as the maintainer's, and the thin why went to the top of the hand-over. But the skill has no rule for whose words a maintainer's commit messages and old README are when "the person" is one of two maintainers and the notes do not say which: the session filed them as `[record]` from a person, which the tone rules then allow as motive. This was a judgement call.

## Steps

Minutes are the sub-agents' own durations, or the session's estimate for its own steps. Cost at assumed list prices per million tokens: Opus 5 in / 25 out / 0.50 cache read / 6.25 cache write; Sonnet 3 / 15 / 0.30 / 3.75; Fable priced as Opus (its price was not looked up). Computed from each sub-agent's transcript with the plugin's `usage.py`. The session's own cost was not measured (a sub-agent cannot read its own transcript by the means given); the skill's estimate of four tenths of the whole is used for the total.

| Step | Done by (model) | Minutes | Cost | What was done; where the skill was unclear or wrong |
|---|---|---|---|---|
| 0 Version check, reading the skill | session (Opus) | 3 | session | `version.py` printed a line although the skill says it is "silent when all is well". |
| 1 Frame | session | 3 | session | README is also the PyPI long description (`pyproject.toml`), so "which version the reader gets" has two answers; the skill's frame handled it. |
| 2 Inventory | sub-agent (Opus) | 3.7 | $1.97 | 77 rows in 11 areas. The skill says the inventory of a small product is "a list of areas"; the brief template still asks for rows; the session asked for rows without padding. |
| 3 The why | session | 5 | session | Owner notes filed as `[answered]`. Unclear: whose words are commit messages and the old README when there are two maintainers and the notes do not say which one wrote them (finding 5). Decided: `[record]` from a text a person wrote. |
| 4 Readers | session | 3 | session | Finding 4. |
| 5 Product statement + variants | session; variants sub-agent (Opus) | 1.2 (+3) | $0.86 | Lists agreed. The statement was later corrected by step 8's checks, as the skill foresees. Which axis is "main" was a choice (libraries, not with/without CuPy); the skill says only "the one the statement names first". |
| 6 Round with the person | not held | 0 | – | Notes answered interview question 5 and the length; the rest is on top of the hand-over. Worked as written. |
| 7 What it spares | walker sub-agent (Opus), web: docs.scipy.org, sparse.pydata.org | 4.8 | $1.69 | On paper. Session corrected one row (a test's xfail was read as a failing conversion; it is the test helper's limit). The walker found a product question (E5: caller's CSR changed in place). Choosing "the readers' first task" for a library is the session's call, as the skill says. |
| 8 Arguments + two blind checks | session; checkers Opus and Sonnet | 2.4 / 1.9 (+5) | $1.28 + $0.70 | Finding 1. Both agreed on every doubt; Opus added detail (scope of `make_like` strictness), Sonnet one unsettled point (dtype set membership). The brief template had to be filled with "no ranked rows". The session had first left the checkers' models named in `arguments.md`, which they read; removed before launch. |
| 9 Outline, moving the changelog | session | 4 | session | "After moving, run the project's whole check": impossible in this run (nothing may be run); recorded. |
| 10 Draft | Fable | 3.9 | $1.71 | 737 words, longer than the old README despite the moved changelog. The drafter used an inline replacement script once (said so). |
| 11 Fact checks + rework | checkers Opus and Sonnet; rework Fable | 4.0 / 2.9 / 2.8 | $1.87 + $1.10 + $1.09 | Ten findings, six from both. Rework to 654 words. The rework added a link from memory; the session fetched and kept it (CuPy's install page), which also showed a product question (the `cupy` extra is the source package). |
| 12 First reader, correction, second reader | reader Opus; correction Fable; reader Opus | 1.2 / 4.5 / 1.1 | $0.43 + $1.33 + $0.42 | 10 then 6 sentences not understood; answers matched both times. The brief asks the reader only up to the first steps; this run's task wanted the count for the whole text, so the brief added "read the rest once" (a deviation). The session itself fixed one wording of the correction (`result_type` "smallest that holds its values" was not exact). |
| 13 Hand-over | session | 6 | session | `hand-over.md`. |
| Sum | | about 40 wall clock | $14.45 sub-agents; about $24 in all (estimate) | |

## Where the skill was unclear or wrong (all findings)

- **F1** Blind argument checks before the outline: valuable (finding 1 above).
- **F2** Fact checks and first reader complement each other (finding 2).
- **F3** Length rules against the first reader (finding 3). Proposal: say that a correction after the first reader may exceed the rework limit by what the reader's places need, or that the cut lines go to the hand-over as reader questions.
- **F4** The before-reader rule (finding 4). Proposal: when the person cannot confirm the reader, name the rule's reader as an assumption on top of the hand-over (done here) and let the first reader's answer 2 ("is it for someone like you") test it.
- **F5** Authorship of records with several maintainers (finding 5). Proposal: a line on what to do when the notes' author is not identified among several committers.
- **F6** `version.py` prints on success, contrary to the skill's text.
- **F7** "What is kept" places `why.md` (the person's words) and the derived files in one folder with `README.md` listing kinds; clear. But it says "the project's check for private data runs" on `why.md`: this project has none; nothing says what to do then. Done: checked by eye for third parties' names; none.
- **F8** The skill says after a full argumentation to write one line to the project's ledger (`design/kaizen.md`) under `## Skill friction`, announcing a new file first. The project has no ledger and the person could not be asked; the session did not create one in a third-party project. The line is here instead: "benefits: rework length limit and first-reader corrections conflict; before-reader rule picks an unlikely reader without the person; authorship of records among several maintainers undefined."
- **F9** Step 9 asks to run the project's whole check after moving a document; step 10 asks for "the project's checks on the text". With nothing runnable, both were skipped and recorded; the skill could say what a run without execution does.
- **F10** Step 12's first-reader brief reads only to the end of the first steps; the number of sentences a reader cannot follow in the rest is not measured by the skill. Added here; it found four of the ten places past the first steps.
- **F11** The skill's cost model (session about four tenths of the whole) cannot be checked from inside a sub-agent; the ceiling was enforced on the estimate only.
- **F12** Step 7: "Each event the product itself adds goes into the text where the reader meets it": the walker's E1 (no install line) was an event of the old text, not the product; the skill does not separate the two. Handled by adding the install line.

## Not checked

Nothing of the project was run (by the run's rules): not the example, the tests, pre-commit, or the claims marked "not verified" in the hand-over. No GitHub issues or pull requests were read. The skill's linked examples and design folders were not read.
