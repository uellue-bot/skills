# Review of the requirements and hallway-test changes (Sonnet)

Derived by an agent, 2026-12-22, at hallway-load 7673618, brief `brief-review-2.md`; not a source. The reviewer's final report, word for word; not reviewed by a person.

Review of `requirements-why` (one commit) and `hallway-load` (two commits), read-only. Nothing was changed. `python3 -B -m unittest tests.test_lint` passes (23 tests).

FINDINGS, by weight

1. Neither change is in the changelog, README or glossary.
   - `plugins/kaizen/references/changelog.md` (top section, 0.6.1) has only the benefits entry. Neither the demand section as "the why" nor the load mode has a line. The file's own rule is that it lists what a project adopts or changes. For the load mode and the why-first interview the entry can say "nothing to adopt", as the benefits entry does.
   - `README.md:42` (requirements) does not say the demand section is the why, asked first. `README.md:45` (hallway-test) lists the modes (behaviour, by eye, diagnosis, impatient user, documents) but not load.
   - `GLOSSARY.md:206` ("Behaviour mode") says the other modes are "by eye, diagnosis, hint-following and documents", so load is missing.
   - `GLOSSARY.md:111-112` (Load indicator) and `GLOSSARY.md:108` (What it spares) name only `benefits`. `load-indicators.md:3` now names two users.
   - `GLOSSARY.md:104` ("The why") already covers "in requirements, the demand section". Add "the why" to the demand definition if one exists.
   - Fix: one changelog entry, one clause in each of the two README lines, and the glossary edits above.

2. A rule in `requirements/SKILL.md` contradicts the new one.
   - Line 31 (new): "Ask for moments, not for reasons; probe once".
   - The next habit, "Need before solution" (about line 32), still says "ask why until the need appears (five whys)".
   - An agent can read the two as opposed. Fix: scope the old rule: "Need before solution, in sections 2 and later (not for 1.1 to 1.4, where the why-first habit holds): when an answer names a solution …".

3. Rule conflict: "however small the project" (`requirements/SKILL.md:31`) against the playbook's small change (`playbook/SKILL.md:53`).
   - The small path has "a need note of five lines" and "no full requirements form".
   - The habit says section 1 is "asked first and in full, however small".
   - Fix: "however small the project, once requirements are written; on the playbook's small path the need note's three questions stand in for it".

4. The five questions are not defined.
   - `requirements/SKILL.md:19` says "ask the five questions of 'The why first'". That habit (line 31) is a bold bullet, not a heading, and it lists the questions in one running sentence.
   - `benefits-full.md:31-39` (step 6) holds the same interview as a bulleted list, which is clearer. The two lists differ: step 6 has a sixth, variants-only question that the habit omits. The wording also differs ("Who else is it for, and what should they be able to do ten minutes after finding it?" against "who else it is for").
   - Fix: number the five in the habit and say "same as `benefits-full.md` step 6, without its variants question". Better, point to one place.

5. Simulated stakeholder: the why is not covered.
   - `requirements/SKILL.md:20` allows a simulated stakeholder, marked `[assumed]`. The new text asks for moments "word for word" and "in the person's words".
   - An agent playing a persona would invent a why.
   - Fix: add "A simulated stakeholder does not supply section 1: leave 1.1 to 1.4 `[unknown]`".

6. The load brief and the impatient mode conflict.
   - `load-brief.md` tells the tester to search the product's documentation and to "open the source".
   - `hallway-test/SKILL.md:19` says a `Read` outside the skim invalidates a hint-following run.
   - The text says load is "added to any mode", but the brief does not say what happens with that mode.
   - Fix: in `load-brief.md` notes or in the skill bullet, "with hint-following, its read rules hold and source (2) is not available; say so in the record". Or take hint-following out of "any mode".

7. `hallway-test/SKILL.md:20` (Load bullet), minor.
   - It sits mid-list and is not a mode in the sense of item 8 ("The mode (above), with your lean"), which gives leans for three modes only. Add "load: when the person asks what the task costs them".
   - Item 9 (cost) says nothing of load's multiplier ("per way", "twice, two models"), though the notes in `load-brief.md` say it. Add "(one tester per way)" to the cost statement.

8. Test budget margin.
   - The `hallway-test` body is about 2,633 words against the new 2,650 budget (my count). It is tight, and the per-skill dictionary `BODY_BUDGETS` is introduced for one skill. This is acceptable with the stated reason.
   - `requirements-questions.md` is 1,134 of 1,200 words.

WHAT I CHECKED, in order
- Both diffs, then `hallway-test/SKILL.md` whole, `load-indicators.md` whole, `load-brief.md` whole, and the demand section and interview habits of `requirements/SKILL.md`.
- `benefits-full.md` steps 3, 6 and 7. They agree with the new demand section: the demand section stays the home of the why, the short interview is the same, and 1.2 is cited. The load-brief note on "the requirements' section 1.2" is consistent.
- `playbook` small path, the README skill lines, the glossary entries, the changelog head, and the budgets in `tests/test_lint.py`.
- `load-brief.md` content. It gives the profile, task, goal, what was prepared, source levels, a log and a report structure. It names no expected result. The conditional goal clause ("a step that reaches the end and gives that up is an event") hints at what to look for, but only when a goal exists. That is acceptable. `<path>` and `<scratch directory>` are placeholders the session fills.
- References all resolve: `load-indicators.md`, `load-brief.md`, requirements 1.1 to 1.4, 2.5, 2.6, 2.10.

NOT CHECKED
- Whether `scripts/version.py` accepts the new text ids `de40585e` and `881a7c45`. I did not verify the hashes.
- `design/research/benefits-why/` (excluded by the brief).
- Behaviour with a real sub-agent.
- The other skills' use of the demand section numbering outside the files named.
