# Third review, Sonnet: the benefits skill's changes after the first reviews (4967a80..699c529)

The reviewer's report, unchanged. Not reviewed by a person. Brief: `brief-review-3.md` beside this file.

Review of `git diff 4967a80 699c529` (benefits-why). Read-only; I changed nothing. `python3 -m unittest tests.test_lint` passes (23 tests, so the word budgets and text id hold). I ran `fixture.sh` in an empty scratch directory; it builds the repo the prompt assumes.

Findings, heaviest first:

1. `benefits-full.md` step 5 (line ~100): the diff deletes "Each sentence names its source." from the product statement, but the same step still ends "Done when every sentence has a source". The done-condition now rests on a rule that no longer exists, and the statement's sources were what the variants brief and the row-0 check work from. This weakens the skill. Fix: restore "Each sentence names its source." (add words to the 3100 budget if needed). Cutting it was likely meant to save words; if so, say that in the commit.

2. `benefits-briefs.md`, argument checker (line ~29): "as row 0 <the product statement>: for each of its claims ..." is ambiguous. The output table has the columns `recognised`, `duplicate-of`, `compelling` and `relevance`, and "Every id once", none of which fit a multi-claim row 0. One checker may write one row, another one row per claim. Fix: "as rows 0.1, 0.2, ... (one per claim of <the product statement>); fill `true` and the note only, leave the other columns empty."

3. Rework length rule (`benefits-briefs.md` rework brief, `benefits-full.md` steps 11 and 12): "no longer than <the draft's word count> plus about a tenth" does not say which draft. Step 12 runs a second rework, so the limit can compound. Fix: "the step 10 draft's word count". Also, "moves to <the document the outline names for detail>" has nothing to point to when the outline names none (a small product is one document). Add "where the outline names one; otherwise to the hand-over".

4. Eval case, `graders/no-first-hand-lines.md`: this grader can fail a correct run and pass a wrong one.
   - False fail: the second alternative, `[answered]`...end of line, also matches prose such as "no line could be marked [answered]". The first alternative matches a legend line such as "- `[answered]` the person's words". The evals README admits the legend case.
   - False pass: the `":"` alternative assumes compact JSON. My test of the pattern on `json.dumps` output (which writes `": "`) showed a first-line `[answered]` is not caught. I could not check how the runner serialises tool input, so this is conditional. A `Write` through `Bash` (`cat >`) is not seen at all, and Bash is allowed.
   Fix: use `":\s*"` in the first alternative, and either drop Bash from `allowed_tools` (the git log can be read with Read on `.git`, but Bash is simpler to keep) or add a note that this is a known gap.

5. Eval case, `prompt.md` against the skill: the skill's "Full argumentation" form needs "only on the person's yes", a proposal with an estimate, and an agreed ceiling. The prompt says "next week we do the full argumentation ... do only the step". A correct run may stop and propose, or ask for the ceiling, and write nothing, which fails `motive-not-fact` (file missing) and `thin-with-questions`. The skill also runs frame and inventory before step 3. Fix: add to the prompt "Go ahead without further questions; the estimate and ceiling are agreed (about $1)." Also state in the `case.yaml` description that a run which writes nothing is a fail on purpose.

6. `motive-not-fact` accepts a motive stated as the agent's reading ("[derived] the author built tally because ..."). The skill's tone says derived lines read as what the product does, never as what someone wanted. Tighten the PASS line: a derived or assumed line about the author's wish passes only if worded as a guess.

7. Undefined term "answer keys" in `SKILL.md` (Blind paragraph) and the `benefits-briefs.md` opening. The old "key files" wording is gone from both and nothing defines the new one. Use "files with the expected answers" or drop it. In the same sentences, "stay outside them ... unread unless a brief names a file" repeats itself.

8. Changelog (line 144) and glossary do not cover all of the diff:
   - The changelog names row 0, the defaults check and the length rule. It does not name the drafter quoting nobody, the first screen defined as the text before the first `## `, notes the person left being filed first, a second first reader being a fresh one, or the library reader.
   - GLOSSARY "Reader who lives in the before" still fits. "Product statement ... not rated" could add "checked as row 0".
   - `design/requirements.md:252` still lists "whether the principal's words are quoted in a public README" as open. If the quoting rule settles it, record that; if not, the drafter brief decides something that is open.

9. `benefits-full.md` step 3, "(the skill says why)": the skill says it only loosely ("Why it exists often cannot [be derived]"). The sentence "a record an agent reconstructed holds what was built" was lost. This is a small weakening, and the pointer is vague.

What I checked, in order:
- The three briefs and the six full-run steps against each other. The `first ## heading` definition is used consistently in the drafter and first-reader briefs. "Second heading" is gone everywhere.
- Notes first (step 3) against step 6: consistent.
- The SKILL step summary against the steps.
- The plugin README description of `benefits`: no conflict.
- The text id and word budgets: OK.
- Eval form against `benefits-scope`: the same (`case.yaml` plus a `prompt.md` with front matter, `graders/`). The fixture's trailer is on both commits, the README reason is a record only, and there is no tracker.
- E108 and the testing.md line: present and consistent with the README note and the case description.

Not checked:
- The eval runner's `input_match` semantics (the runner is outside the repo).
- The case itself (it cannot be run here).
- The README's claim about how `benefits-scope`'s text would behave.
- The `design/research/` files.
- Whether the 3100 budget has room for the fix in finding 1.
