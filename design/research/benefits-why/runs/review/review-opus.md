# Review of `benefits-why` at 8372afe, reviewer on Opus

Brief: `brief-review.md`; the reviewer's final message, word for word; not reviewed by a person.

Review of `benefits-why` (benefits-scope..HEAD), as an agent that has to follow these texts and as their maintainer. Paths are relative to /home/dev/skills/.worktrees/benefits-why. "V" means I checked it in the text or by a command; "I" means I inferred it. Findings are ordered by how much harm they could do in a run.

**Invented motives, and derived material later read as a source**
- **1** (V) benefits-full.md:7-8 against step 3 (:18-28). Line 7 says the three kinds of file are "never mixed in one file", and line 8 files `why.md` as "the person's words ... a source". Step 3 then writes `[derived]` and `[assumed]` lines into that same `why.md`. A later run that reuses `why.md` (:14, "a why that an earlier run left ... is reused") gets the session's guesses filed as a source. Fix: keep `[derived]`/`[assumed]` lines in a separate derived file (for example `why-derived.md`), or have line 8 say that only the `[answered]` and `[relayed]` lines of `why.md` are a source.
- **2** (V) benefits-full.md:28 defines `[record]` as "any other text, with its source and who wrote it". Step 8 (:44) makes every `[record]` line a fixed argument that is never rated. The drafter brief (briefs:52) and the fact checker (briefs:67) accept `[record]` as the basis for an author's motive. So a design record that an agent wrote and nobody reviewed, or an earlier run's derived `arguments.md`, can end up in the text as the author's motive. That contradicts SKILL.md:45 ("a text an agent wrote and nobody reviewed is not the person's words") and benefits-full.md:9. Fix: allow only `[answered]`/`[relayed]` lines, plus `[record]` lines from a text a person wrote, as a motive; let other `[record]` lines into the text only as what the product does. Also have step 3 exclude this skill's own derived files.
- **3** (I) briefs:7, the inventory brief, reads "<the specifications and design records>", which rank above the current text. Nothing excludes an earlier run's derived files in `design/research/benefits-<text>/`, or a file like `design/research/benefits-why/principal-words.md` (its own header asks to be kept out of blind runs). Fix: the shared header (briefs:3) should exclude `design/research/benefits-*/` unless the brief names a file.
- **4** (I) benefits-full.md:8 and :41 commit the person's answers to `why.md` word for word. Nothing says to check those answers for third parties' names or private details before committing, although principal-words.md:49 had to replace a colleague's name. Fix: one clause in step 6 or in "What is kept" saying to run the project's private-data check on `why.md` before committing it.

**Contradictions that change cost or behaviour**
- **5** (V) benefits-full.md:49 adds a ranking "only on the person's wish, **or when a large product leaves areas with no argument**". SKILL.md:58 says "a ranking only on the person's wish", and the owner's answer to item 33 was "ranking off by default" (principal-words.md:111). The second condition starts two writers of about 40 statements each, plus ratings, without the person's yes. Fix: drop that condition, or make it a question in the hand-over.
- **6** (V) benefits-full.md:14 says "Opus for every sub-agent but the drafter and the rework". SKILL.md:25 asks for the blind pairs "on two models where the session can choose" and says "one writer is Fable". The two cannot both hold. Fix: one rule in SKILL.md, for example "one of each blind pair on Opus, the other on a second model; Opus where only one model is available".
- **7** (V) SKILL.md:58 says "a first reader who sees only the first screen". Step 12 (:62) and the first-reader brief (briefs:77) read on to the end of the first steps (commit acc15ae). Fix SKILL.md:58.
- **8** (V) benefits-full.md:12 says "Steps 1 to 4 need only the repository and may run side by side". Step 4 takes "for whom" from step 3's `why.md` (:31). Fix: say "steps 1 to 3 may run side by side; step 4 needs step 3".
- **9** (V) benefits-full.md:42 runs the comparison "for real ... (the hallway test's load mode)", and load-indicators.md:3 says the indicators are "Used by `hallway-test`". There is no such mode: `grep -rl load plugins/kaizen/skills/hallway-test/` finds nothing. The owner put that decision off (item 36, uellue-bot/skills#54). Fix: remove both mentions, or name what a run for real means here.
- **10** (V) desires.md:11 points to "(the full argumentation, steps 4 and 8)". The why is step 3 (or step 6 for answers); step 4 is the readers. Fix: "steps 3 and 8".
- **11** (V) The variants on the first screen are specified three different ways:
  - drafter brief (briefs:48): "its variants named once in that sentence", meaning all variants;
  - fact checker (briefs:63): only "the variants of the product's main axis", the rest in the body;
  - step 11 (:61): "the variants are named once".
  Fix: the fact checker's version in all three places.
- **12** (V) The glossary's "Benefits argumentation" still opens with "matched against its stakeholders' desires and fears, item by item". Under the new procedure, desires are used only with a ranking. SKILL.md:70 still says "the raters check truth". Fix: reword both to match the new procedure.

**Instructions an agent cannot carry out as written**
- **13** (V) The argument checker (briefs:34) rates "rows marked 'ranked'", but step 8 never tells the session to mark them. Steps 1, 2 and 5 say "Done when the file exists" without naming the file, while `why.md`, `readers.md`, `spares.md`, `arguments.md` and `outline.md` are named.
- **14** (I) Step 12's "Done when the first reader's four answers match" cannot be checked after Fable's correction, because no second first reader is run. Fix: say "or the corrections are listed", or allow one rerun within the ceiling.
- **15** (V) "What is kept" (:12) says "Said to the person before the first file is written". In the run without the person (:41), nobody is there to tell. Fix: add "or on top of the hand-over".
- **16** (V) Who writes the requirements' demand section is unclear: SKILL.md:47 says the answers "belong in" it, :8 says "the lines belong in" it, and :41 says the session "offer[s] them for" it. Editing a record the person decided needs their word. Fix: "offer" in all three places.

**What does and does not match the owner's words**
- Matches: the why derived first, then a short interview (:39); "short but pivotal", put in the demand section; the soft scale (:43); "ranking off by default", apart from finding 5; nothing left behind that hides what the product hides (:109); no commands without a reason (:117); what goes into the checkout (:121).
- **17** (I) The owner said "first make the READMEs work well" for other documents (:107). The description and step 1 still offer a pitch and public documentation, with an outline built only for READMEs (step 9). Fix: say that it is tried on READMEs only, or ask the owner.

**What could be cut from benefits-full.md (3,367 words)**
- **18** (V) Passages that repeat a brief nearly word for word: step 7 (:42, from "Then one row per question") repeats the walker brief (briefs:23-25); step 12 (:62, the first half) repeats the first-reader brief (briefs:75-77); step 11's sentence on the first screen (:61) repeats briefs:48 and :58; step 6's "Without the person" (:41) repeats SKILL.md:58 and step 13; step 3's "headings are those of the switch interview" (:28) repeats SKILL.md:70.
- History an agent does not need: "8 of 88 statements joined ..." (:49); "In the first run with that list it had seventeen entries ..." (:62); "in every run so far the derived reader knew too much" (:31, the rule is enough); the worked-example links (:65); desires.md:11 from "That was the procedure's mistake".
- A case met only in the plugin's own tests: the `[stand-in]` marker (:28).
- Rough saving: 400-600 words.

**The lint test's change** (`python3 -m unittest tests.test_lint`: 23 tests, OK)
- **19** (V) test_lint.py:39 says load-indicators.md "grew", but the file is new in this change. It also says "two skills read them", which is false today (finding 9).
- **20** (V) The comment's "the rater's check of fixed arguments" names a brief that is now called "Argument checker".
- **21** (V) The changelog budget went from 1500 to 1550 (it was 1435 words, now 1527) with no reason in the comment. The comment beside it says to split the changelog per minor version "when it outgrows this".
- **22** (V) benefits-full.md sits at 3,367 of 3,500 words and the briefs at 2,636 of 2,700, so the budgets track the text rather than limit it. The comment's "moved out of the body" justifies only about 350 words: the SKILL.md file went from 2,634 to 2,284 words. The remaining growth of about 3,000 words is new procedure. The 2,700 for the briefs is justified by four new briefs (Variants, Walker, Argument checker, First reader). For 3,500, ask for the cuts above first.

**Terms**
- **23** (V) These recur but are not in GLOSSARY.md: "first reader", "the reader who lives in the before" (a term coined in the session, used about 8 times), "frame", "walker", "argument checker", "short interview". "NASA-TLX" is listed under Avoid but is used in load-indicators.md:5; it is cited there as a source, which is acceptable. I found no spelling errors. British spelling ("recognise", "licence") is consistent throughout.

Not read or checked: the rest of `design/research/benefits-why/` (excluded by the brief), the eval suites, the whole `./check.sh` (only the lint test was run), and whether `version.py --stamp` is current beyond test_text_ids_current passing.
