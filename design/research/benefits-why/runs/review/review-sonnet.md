# Review of `benefits-why` at 8372afe, reviewer on Sonnet

Brief: `brief-review.md`; the reviewer's final message, word for word; not reviewed by a person.

Review of `benefits-why` against `benefits-scope`. Findings run from most to least damage in a run. I read the files you listed in full, plus the diffs of GLOSSARY, README, desires, lint, changelog and plugin.json. I ran `python3 -m unittest tests.test_lint` (23 tests, OK). "Verified" means I checked it in the text; "infer" means it is my reading.

1. Dangling reference: "the hallway test's load mode". benefits-full.md:42 (step 7) says "run for real on the person's yes (the hallway test's load mode)". load-indicators.md:3 says "Used by `hallway-test`". `grep -i load plugins/kaizen/skills/hallway-test/` finds nothing, so the mode does not exist. An agent that gets the person's yes has nothing to run. Verified. Fix: cut the clause and say "run for real = the walker brief with commands executed", or add the mode to the hallway skill.

2. Cost estimate cannot be made at the point it is asked for. SKILL.md:19 says to propose the full form "with its estimate in minutes and dollars… from the size of the code and the number of variants". benefits-full.md:14 says the run cost $40 to $50, half of it before any text existed. The variants are known only after step 5, so the estimate rests on a number nobody has. The real run broke the default $20 ceiling from the standing instructions. The thinning order and "stop with a quarter left" are good. Two gaps remain (infer):
   - There is no instruction to ask for a ceiling above $20 when the estimate says so.
   - "Session's own spend, about four tenths" is not measurable by the agent in a session.
   Fix: give a size-based table (lines of code and number of variants to dollars) from the runs, or state "the estimate is wrong by a factor of two".

3. Derived material can be read later as the person's words, in three places (infer, from verified text):
   - benefits-full.md:7-9 puts `why.md` in the repository under "the person's words". But `why.md` also holds `[derived]`, `[assumed]`, `[record]` and `[stand-in]` lines (:28). A file kept as "a source" mixes the two kinds the paragraph says are "never mixed in one file". A later run reading `why.md` as a source takes `[assumed]` lines as fact. Fix: two files (`why-answered.md`, `why-derived.md`), or state that only `[answered]` and `[relayed]` lines in it are source.
   - `[stand-in]` answers (:28) sit in `why.md` with the same markers as real ones; they are only "besides" marked. Nothing says to exclude them from the repository. Fix: keep stand-in files out of the repository.
   - The step 8 "fixed" rule (:44) fixes "every first-hand, relayed and record line". `[record]` includes unreviewed agent texts, which the SKILL.md:45 rule calls "not the person's words". Fixed arguments are then exempt from the blind vote (:49), so a `[record]` line written by an agent skips the only check. The skill's own principal-words record shows the same text is called "not reviewed by a person". Fix: fix only `[answered]` and `[relayed]`; let `[record]` lines go through the checkers.

4. The motive rule in the single pass is weaker than in the full form. SKILL.md:37 and benefits-briefs.md:52 and :67 name `[answered]`, `[relayed]` and `[record]` as allowed sources. A single-pass description has no `why.md`, and the step 2 and 3 text says "the issue's or the person's words". For an issue written by an agent, "the issue's words" is a derived source. Fix: say in step 3 that an issue or commit with an agent trailer counts as `[record]`, not as the person's words. SKILL.md:45 says this only in general.

5. Blind sub-agents see what they should not (verified):
   - SKILL.md:25 names the blind steps as argument checkers, fact checkers and ranking writers. The walker (step 7) and the first reader (step 12) are also blind in effect, but are not in this list, so "tell each it works independently" and "key files in scratch" do not clearly apply to them. The walker brief tells it to read the inventory and `load-indicators.md`; the first reader brief says "Do not read the research folder or the code", but its path is a file the session passes in, so the instruction rests on trust only.
   - The Variants brief says "without reading the research folder", but benefits-briefs.md:3 says only the files a brief names may be read, and the principal-words file says to keep itself out of blind runs. The skill never tells the session to keep the repository's `design/research/benefits-<text>/` of an earlier run out of a later blind run. Yet "What is kept" now puts exactly that folder into the repository. A later run's inventory and variants sub-agents can read the previous `why.md` and arguments. Fix: the Inventory brief's "what may be read" must exclude that folder, and the rule belongs in SKILL.md "Blind".

6. "Done when" that cannot be checked:
   - Step 3: "the file says whether the why is thin". The thin test (:30) needs "first-hand words say… what its point is for that person". Whether a sentence does that is the session's judgement, and the session is the one marked as biased. Acceptable, but say so.
   - Step 12: "Done when the first reader's four answers match, or the difference is on top of the hand-over". This always passes. Fine as a soft gate; it should say "match" means the session's comparison.
   - Step 11 is an unfinished sentence: "by a sub-agent that did not write the draft's checks where the session itself runs Fable". Hard to parse (the session checks the draft in step 10, a sub-agent reworks); it should say "the rework is done by a sub-agent, not the session, when the session is itself Fable".

7. Order and marker problems:
   - desires.md:11 cites "the full argumentation, steps 4 and 8". The why is step 3, readers are step 4. Should be steps 3 and 8. Verified wrong.
   - Step 12 refers to "the first screen only", but the brief calls it "the text before the second heading", while SKILL.md says the first screen is at most 300 words and the draft brief says the same; the rework (:61) says "the screen stays short". Three definitions; they agree in meaning, but one place should own it.
   - Step 5 variants sub-agent: the step says it runs "without the inventory or the session's list", but it is spawned after step 2 and in the same step as the statement. Fine. Step 6 says "the one place where 'one question at a time' does not hold", yet SKILL.md:14 sets "one step or question at a time" with no exception. A reader of SKILL.md alone meets the contradiction. Add "(except step 6)" there.
   - "Thirteen steps" claim (SKILL.md:58) matches the file: 13 steps. Fine. The list in :58 omits "inventory brief" differences; fine.

8. Contradictions between files (verified):
   - SKILL.md:25 says "One draft, by Fable"; benefits-full.md:61 has a rework "by a sub-agent that did not write the draft's checks". Only a wording clash; the Glossary entry still lists "one draft" which matches.
   - README.md for the skill says "read by a first reader who knows no more than a newcomer"; benefits-full.md step 4 says that reader gets "only the knowledge the product's first steps cannot do without". Consistent.
   - SKILL.md:77 and :78 and benefits-full.md:7-12: the skill says nothing is kept except the three kinds; the Rules (:77) add a ledger line in "the project's ledger under `## Skill friction`". Another file in the repository. Compatible, but `README.md` in the folder plus ledger plus hand-over is three places.
   - Term "first screen" vs "first-reader": the brief gives the reader the whole first steps. The load indicators count against "the reader who lives in the before". Consistent.
   - Marker `[stand-in]` is defined once (:28); fine. The five markers are defined once in full.md and re-listed in the glossary and briefs (as `[answered]`, `[relayed]`, `[record]` only). Not a conflict.

9. Where the text departs from the owner's words:
   - Not asked for: the "$40 to $50" and step-by-step thinning plus a second reviewer. The owner said "I don't have time for a big review now… just quick unblocking" and asked about burning tokens. The full run is about $40 to $50 with no cheaper path. A small-product path is only in a paragraph (:14), not a step list. Propose a "light full form": steps 1, 3, 5, 6, 10 only, with its cost.
   - Not asked for: the NASA-TLX discussion, the Value Proposition Canvas, and the ranking path (:49) with 88 statements. The owner said the ranking is "off by default… revisit later". It is off by default, but its full machinery (the writer brief, the "ranked" columns, the desires file) is kept in every run's context. The owner agreed to keep it.
   - Missing: the owner said "Highlight that the why section might be short in size but of pivotal importance… so that agents don't overlook it". The skill says the answers "belong in the requirements' demand section, short and read first", but does not tell the drafter to mark it, or the requirements skill to do so. Verified: nothing in `benefits` tells the agent how to make it stand out.
   - Missing: the owner's "other documents" (pitches, papers) is deferred; the skill still lists "pitch" as a full-form target (description, SKILL.md:19) and the walker task is defined for READMEs only ("the frame's first steps"). A pitch run has no "smallest real use". Either drop "pitch" from the full form until the owner says, or say "a pitch is untested".
   - Owner's "keep as alternatives, hallway modes": the skill's description claims cognitive load as the hallway test's mode; see 1.

10. Cuts (benefits-full.md, about 3,400 words; budget 3,500):
   - :14 "In the first runs on a tool of 6,000 lines with a 12,000-word README… four tenths of the whole in the first runs": run history. Keep one sentence with the range.
   - :49 "in the first run with this step, 8 of 88 statements joined and none reached the first screen": history. Cut.
   - :62 "In the first run with that list it had seventeen entries in a text whose opening had passed": history; the instruction after it stands alone.
   - :31 "in every run so far the derived reader knew too much until the person corrected it": keep the rule, cut the history.
   - :59 the "What a product hides stays hidden" paragraph repeats the owner's sparseconverter remark at length, and is partly repeated in the Drafter brief; keep two sentences.
   - :63 the closing link line duplicates SKILL.md:70 ("Sources: …"); cut one.
   - :5 and :1-3 repeat SKILL.md's second paragraph ("reasonable and beside the point") and its first. Cut either one.
   - The step 6 interview and the principal-words file overlap: bullets are fine; the long run-ins about notes are not.
   - Cases nobody met: "Without the person" appears in SKILL.md:58, full.md:41 and the Rules; "A draft someone else wrote" (SKILL.md:66) is a second workflow, and the "pitch" form. The writer brief (benefits-briefs.md:38-40) serves a path the owner turned off.
   Estimated saving: about 300 to 400 words from benefits-full.md alone.

11. Lint test (tests/test_lint.py, lines 30-42):
   - The tests pass, but the comments do not justify the numbers. `changelog.md` 1500 to 1550 has no comment of its own; the comment above it describes the changelog's growth but not this raise. `benefits-full.md` 3500 and `benefits-briefs.md` 2700 are justified by "steps moved out of the body", which explains the new file, not the 100-word headroom over the actual size (3,367 and 2,636). It is a tripwire, so the headroom is fine, but the comment should say so.
   - The comment says "the briefs gained four (variants, walker, first reader, the rater's check of fixed arguments)". The file has three new briefs (Variants, Walker, First reader). The fourth ("the rater's check of fixed arguments") does not exist; the Argument checker brief now says it does not rate those rows. The comment is stale. Verified.
   - "Raised from … " comments for `load-indicators.md` say "(two indicators, the cause per event, …)": two new indicators were "Goal undone" and "Left behind"; correct.
   - Budget note: `REFERENCE_MAX_WORDS` comment says "the questionnaire (962) is the largest", now false. Both new files are far larger. Update.
   - The 3,500-word reference loads in full on every full run, ahead of the SKILL.md body: budgets should be reviewed as one run's total (SKILL 2,284 plus references about 7,700 words), not per file. Infer.

12. Spelling, grammar and glossary:
   - "Avoid" terms in use: "scenario" appears in benefits-full.md ("in a specific scenario" in the Writer brief at benefits-briefs.md:40 and the Fact checker "scope"). The glossary lists "scenario (unqualified)" under Avoid for several entries. Use "situation" or "moment".
   - "rationale", "motivation" and "mission" (Avoid for "the why"): not found in the changed files. Good.
   - "value proposition" is Avoid, but "Value Proposition Canvas" is a method name; fine.
   - New terms that are not in the glossary: "motive" (used in the skill and briefs for what the glossary calls the why's lines), "stand-in", "first reader", "walker", "drafter", "short interview", "single pass", "hand-over" (defined in the standing instructions). "Stand-in" and "first reader" should have glossary entries or be avoided.
   - "benefit statement": the glossary's Pressure point still mentions it for the ranked case; the Writer brief uses it. Consistent.
   - SKILL.md:12 "An agent pays no cost for effort, tedium or worry": fine. SKILL.md:36 "without mocking it": fine.
   - Typo-level: benefits-full.md:12 "Said to the person before the first file is written." (fragment); :61 the unfinished "by a sub-agent that did not write the draft's checks where …" (see 6); :9 "valid for that commit, not a source" lacks a verb for what "a later run" does if the commit differs; desires.md:11 steps (see 7).
   - README for the plugin's `benefits` entry is one very long list item; the glossary's Benefits argumentation entry still says "item by item … stakeholders' desires and fears" though the run now starts from the why. Mild.

Not read or checked: I did not read the rest of `design/research/benefits-why/` or any GitHub issue; I did not run the skill or the evals, only `tests.test_lint`; I did not read words.md beyond the benefits entry (line 26, which is consistent), the hallway-test or requirements skills in full, or the version stamp check (`version.py --stamp`).
