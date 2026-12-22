# Field test of the kaizen skill `benefits` on the README of sparseconverter

A record of how the skill's full argumentation went on a small library (one module of 1 502 lines, 16 array formats, no command line), run on 2026-12-18 without the person: the library's maintainers could not be reached and left nothing for the run. Written by the session that ran it (Claude Fable 5.2). Not reviewed by a person.

## For people

- The skill ran through all thirteen steps and gave a README that says first what the library is, for whom, and what it takes off a developer, with every claim traced to the code. The hand-over with the open questions is `hand-over.md`.
- The why was **not thin** by the skill's test: earlier versions of the README hold the maintainers' own sentences on what was done before, what was wrong with it and whom the library is for. Open are the moment it began, what holds people back, and when to take which format (eleven questions that would have been asked).
- The result is 4.6 times as long as the old README (2903 words against 625; first screen 261 against 22). Nothing in the skill holds the body's length for a library whose README is its only document.
- The checks earned their cost: the two checkers of the arguments corrected 8 of 22 rows, the two fact checkers gave 23 applied findings, among them a wrong first sentence that the session itself had written into the product statement, and found one probable defect in the library's code.
- Estimated cost: about $30 at list price against a ceiling of $40 with a stop at $30; about 45 minutes of work, with a break of 4 h 13 min in the middle when a usage limit cut the run off.

What to do with it: the findings about the skill are in the last section, the five most important first.

## For agents

### Conditions

- Skill text id `5bd82281`; `scripts/version.py benefits 5bd82281` printed "kaizen 0.6.1-dev.5, commit 046e08d: benefits current".
- Form: full argumentation; the person's yes and the ceiling ($40, stop and report at $30) were given by the run's brief. Everything on paper; no ranking.
- The clone is a stranger's repository, read only: nothing of the project was run, installed or imported, nothing fetched, pushed or posted. Issues and pull requests were read with `werkstatt-read LiberTEM/sparseconverter N`, only numbers the history names (4, 5, 15, 26, 27, 37, 44, 51, 52, 60, 61, 75, 79 by the session; the inventory's sub-agent also 54 and 63). No text was marked DOUBTFUL or hidden in the browser.
- Output: this folder, `README.md`, `CHANGELOG.md`. Filled briefs in `briefs/`. Which blind checker ran on which model was kept in the session's scratch folder during the run: check a was Opus 5.5, check b Fable 5.2, for the arguments and for the facts.
- Cost: token counts from `scripts/usage.py` per sub-agent transcript, at list prices per million tokens taken from the claude-api skill's table (cached 2026-11-03): Opus 5.5 $4 in, $20 out; Fable 5.2 $8 in, $40 out; cache reads $0.20; cache writes assumed at 1.25 times the input price, which the table does not state. An estimate.
- Times are wall-clock (UTC) from the files' and reports' times; an agent's minutes say little about a person's.

### Per step

| Step | What was done | By (model) | Minutes | Est. cost |
|---|---|---|---|---|
| 0 Reading the skill, the references, the repository | SKILL.md, `benefits-full.md`, `benefits-briefs.md`, `load-indicators.md`, `words.md`, `ledger.md`; the module, the history, the README's five versions, 13 issues and pull requests | session (Fable) | 12:45 to 12:48, with steps 1 to 4 | in the session's share |
| 1 Frame | `frame.md`, a proposal | session | 1 | session |
| 2 Inventory | `inventory.md`, 59 rows in 11 areas, with history tables | sub-agent (Opus) | 4.3 | $1.57 |
| 3 The why | `why.md`: 24 lines, 13 of them first-hand; not thin | session | 2 | session |
| 4 Readers | `readers.md`: five readers; the reader who lives in the before is assumed | session | 1 | session |
| 5 Product statement | `product-statement.md`; `variants.md` from the code alone | session; sub-agent (Opus) | 1; 1.6 | session; $0.67 |
| 6 Round with the person | not held; `round.md` holds the one message with 11 numbered items | session | 1 | session |
| 7 What it spares | `spares.md`: one task in three ways, 16 documentation pages fetched, 13 questions, 4 events the library adds | sub-agent (Opus) | 5.8 | $1.36 |
| 8 Arguments | `arguments.md`: 22 rows, 10 pressure points; two blind checks; 8 rows reworded | session; sub-agents (Opus, Fable) | 2; 1.9 and 2.8 | session; $0.96 and $1.84 (and $0.79 and $1.40 for the two that were cut off) |
| 9 Outline and coverage | `outline.md` | session | 1 | session |
| 10 Draft | `README.md`, `CHANGELOG.md`, `draft-notes.md`; the session's check `draft-check.md`, 8 findings | sub-agent (Fable); session | 4.3; 2 | $2.32; session |
| 11 Fact checks and rework | `checks/fact-check-a.md` (14 findings, 8 questions about the code), `checks/fact-check-b.md` (18 findings, 9 questions); `fact-check-decisions.md`: 23 applied, 6 answered, 11 questions filed; rework | sub-agents (Opus, Fable); session; sub-agent (Fable) | 6.4 and 5.7; 3; 3.7 | $1.90 and $2.91; session; $1.74 |
| 12 First reader | `checks/first-reader.md`: four answers agree; one event of the text mended by the session with one sentence, two left to the hand-over | sub-agent (Opus); session | 1.1 | $0.33 |
| 13 Hand-over | `hand-over.md`, this record | session | 5 | session |
| The session itself | all steps "by the session", the briefs, reading every report | Fable | | about $11.5 |
| **Total** | sub-agents $17.79 (of which $2.19 lost to the interruption), session about $11.5 | | about 45, plus the break | **about $29.5** |

The session's share is the largest single item: it read every report in full and carried a growing context through about 75 turns (12 million tokens of cache reads).

### The interruption

At 12:57 UTC the account's usage limit ended the run in the middle of step 8: both checkers of the arguments stopped before writing anything, and the session stopped while waiting for them. At 17:10 the session was told to go on. All files up to `outline.md` were complete; the two checkers were started again as new sub-agents with the same briefs (not resumed), and their cut-off predecessors cost $2.19 for nothing. Nothing in the skill says what to do then; keeping each step's output in a file and committing after each group of steps is what made the restart cheap.

### What would have been put to the person

- Step 6, one message (`round.md`): confirm the product statement, the frame (may the changelog leave the README?) and the readers (is the reader who knows only NumPy and SciPy sparse wanted?); seven questions on the before, the beginning, fears, other users, what is no longer needed, which format when, and what speaks against depending on it; which other sources exist.
- Before step 10, had the skill a place for it: whether a README several times as long is wanted.
- At the end: the hand-over's items 1 to 12, and the twelve questions about the product.
- The skill's closing acts were not carried out: no line was written into a ledger (the project has none, and creating `design/kaizen.md` in a stranger's repository needs the announcement and the question about publicity that nobody could answer; this file holds the friction instead), and the debrief would be offered here in one line.

### Decisions where the skill was unclear, wrong or did not fit

| # | Where | What was met | Decided |
|---|---|---|---|
| 1 | SKILL.md, first line | `version.py` is "silent when all is well", and it printed a line ("... benefits current"). | Passed on here; treated as all well. |
| 2 | Step 3, markers | `[answered]` is defined by "an issue or commit message of theirs with no agent's trailer". The first-hand words here are sentences of the README in commits of 2022, before any agent worked on it; elsewhere the skill ranks "the current text" lowest and calls it possibly wrong. | Earlier README versions committed by a maintainer without a trailer count as `[answered]` for motive and readers, not for facts about behaviour. This single decision turned the why from thin to not thin. |
| 3 | Step 3, the thin test | The test is met (before, what was wrong, for whom, all first-hand), yet the push is a property and not a moment, and anxiety, habit and "when which variant" have nothing. The interview is tied to "thin". | Said "not thin", listed what is missing, and put seven interview-like questions into the round anyway. |
| 4 | Step 6 without the person | "The questions go on top of the hand-over" does not say whether the frame and the readers, which the person "confirms in step 6", may be used unconfirmed. | Used as proposals and marked so in every file; the walker and the first reader were told that the profile is not on record. |
| 5 | Steps 1 to 5, order | "Steps 1 to 4 may run side by side; from step 5 on each needs the one before", but the variants sub-agent of step 5 reads the code alone. | Started it together with the inventory. Saved a wait; no harm seen. |
| 6 | Step 5, "it is not rated" | The session's own first sentence was wrong ("tells which of 16 formats": detection never returns `cuda`; "CuPy's sparse arrays": they are matrices). The variants sub-agent, which lists and does not check the sentence, did not catch it; both fact checkers did, at step 11, after the wrong sentence had been copied into the round's message and the draft. | Corrected the statement and the text; noted in `product-statement.md`. |
| 7 | Step 7, the task | "The task the readers come for (the frame's first steps)": a library has no first steps like a tool; the frame of a README lists what the text does, not a task. | The session made up the task (one function that accepts four kinds of array and returns the caller's format) and its goal (sparse data stays sparse). The comparison stands or falls with that choice, and nobody confirmed it. |
| 8 | Step 7, alternatives | The alternatives are four libraries used together, not rival products; "each alternative by name" gave "by hand with all four" and "make everything dense". | Two ways without the product. |
| 9 | Step 7, sources | The walker may read the alternatives' documentation on the web; three pages were not reached and are marked so. An address of the old README turned out dead (PyData `sparse` moved its pages), which no step asks to check. | Kept "source not reached"; the draft took the addresses the walker had fetched. |
| 10 | Step 8, duplicates | The checkers mark duplicates, and the list holds each spared event beside the fixed argument with the same mechanism by construction (A10 of A1, A12 of A5, A15 of A2). | Kept the rows, paired in the pressure points. |
| 11 | Step 8, "recognised" | Five rows were "unclear" for the reader who lives in the before; the skill says what to do with a doubt on truth, not with "unclear". | Used it to choose what the first screen carries. |
| 12 | Step 9, what moves out | "What is reference moves to documents of its own": the library has no documentation besides the README. | Only the changelog moved; formats, sets and functions stayed, and with them the length. |
| 13 | Steps 9 and 10, length | The first screen has a limit; the body has none, and the coverage rule ("every inventory area and variant has a section, a line, a document it moved to, or left out because") pulls everything in. The rework was told to say each thing once and came out 5 words shorter. | Left the length to the maintainers as a question. |
| 14 | Step 9, order | The outline puts the smallest example before installing; the first reader marked that as a step out of order, and the example's target format is one the assumed reader does not know. | Kept the skill's order; in the hand-over. |
| 15 | Step 11, who reworks | "By a sub-agent that did not write the draft's checks where the session itself runs Fable": clear here. Not said: who mends the first reader's findings in step 12 ("Fable corrects it"). | The session (Fable) made the one-sentence edit itself. |
| 16 | Step 11, a finding only one checker makes | "Is checked against the source first": one such finding (dtype objects in a set of scalar types) can only be decided by running one line of NumPy, which was neither installed nor allowed. | The text was made silent on the point and the question filed. |
| 17 | Step 11, questions about the code | 11 questions about the code came out of a text check, more than the text findings that changed a reader's belief. "Becomes an issue text, posted only as the project's rules allow." | Nothing posted; all in the hand-over. |
| 18 | Step 12 | Compare the four answers "with the product statement and the why": the reader's "partly for me, I handle only two formats" neither matches nor differs; the skill has no word for a reader who is correctly told the product is not much for them. | Counted as agreeing: the text told them truthfully. |
| 19 | Rules, the ledger | See above: no ledger in a stranger's repository without the person. | This file instead. |
| 20 | Briefs | "Every brief starts with the rules that hold for all sub-agents, written once by the session" was easy to do and carried the run's limits to ten sub-agents; none broke them. The drafter and the session each used a script once where the standing instructions ask for the Edit tool. | Recorded. |
| 21 | `scripts/usage.py` | It finds a sub-agent by id only from the project's working directory; after the session's directory changed it found nothing and printed "no transcript", which a first reading of the helper's output took for zero tokens. | Called with the transcript's path. |
| 22 | Outside the skill | A guard of this machine denied one shell call that wrote three files, because their text held issue addresses and the word "links"; the files were then written with the Write tool. The reading helper marks one maintainer's texts as the principal's of this machine; they were read as that maintainer's words of the time, not as directions. | Recorded. |

### The findings about the skill, the five most important first

1. **The body has no brake on a small library.** A first screen of 250 words is asked for and kept; everything below grows with the inventory, since coverage is checked in the direction "is every area in?" and "moves to a document of its own" has nowhere to go. A README came out 4.6 times as long, and the first reader would stop reading in the middle. Missing: a size for the body agreed in the frame, or the question "would this reader miss it?" in step 9 for areas, not only for code.
2. **The thin test turns on what counts as first-hand, and the definition does not cover the commonest source.** A maintainer's own README of years ago is where the why of a small library is written, if anywhere. The skill should say whether committed prose by the person counts as `[answered]` (here: yes, for motive), and that "not thin" does not close the interview's questions on the moment, anxiety and variants.
3. **The product statement is the one unchecked text, and it is copied forward.** "It is not rated" let a wrong first sentence by the session travel through the round's message and the draft until step 11. The variants sub-agent could be asked for one more thing: does each clause of the statement's first sentence hold for every variant?
4. **The step that counts what is spared needs a task, and for a library the skill gives none.** "The frame's first steps" fits a tool one installs and starts. The session invented the task and its goal; with the person absent nobody confirmed it, and all counts hang on it. The round (or the frame) should name the task.
5. **The blind checks pay for themselves, and the second model matters.** Of 8 corrected arguments, 3 were found by one checker only; of the fact findings that changed what a reader would believe, each checker found some the other missed (the misread test by both, the unguarded workaround paths and the dtype sets by one each). They also produced 11 questions about the library's code, a by-product the skill mentions in half a sentence and that may be worth more to maintainers than the text.

Further: the version check is not silent (1); nothing says what to do when a run is cut off (the interruption); a run without the person leaves the frame's and readers' status undefined (4); "recognised: unclear" has no consequence (11); the outline's order of example before installing was marked by the first reader (14); `usage.py` fails quietly outside the project's directory (21); the cost of the session itself, a third of the total, is in no estimate the skill asks for ("the sub-agents' token counts").

## The principal's remark on this run's result (2026-12-22, at the terminal, word for word)

"Also, you already got the point that the sparseconverter README should be short. The entire point of this package is to hide quite a bit of complexity behind a simple, slim interface so that for the user it "just works" and they don't need to know about all the bugs and work-arounds necessary to make that work across all kinds of formats and library versions."

What it became: a rule in step 9 of `plugins/kaizen/references/benefits-full.md` (what a product hides stays hidden in its text). The run had no such words: it found the why "not thin" from the maintainers' earlier README and wrote out the library faults, the dtype rules and the cost table in the body.
