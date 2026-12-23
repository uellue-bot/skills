# Third review, Opus: the benefits skill's changes after the first reviews (4967a80..699c529)

The reviewer's report, unchanged. Not reviewed by a person. Brief: `brief-review-3.md` beside this file.

Review of `git diff 4967a80 699c529` (benefits-why). I changed and committed nothing. I ran the fixture in the scratch folder `/tmp/claude-20335/-opt-werkstatt-claude-home/eda6c222-d877-4050-b81e-884a4e04d069/scratchpad/fx-why-thin`. `python3 -I tests/test_lint.py` ran 23 tests, all OK.

**Findings, heaviest first**

- **1** `evals/benefits-why/why-thin/graders/no-first-hand-lines.md:6`: the grader fails runs that are correct and passes runs that are wrong. I tested the regex on JSON-serialised Write inputs.
  - A correct line ending "…no lines marked `[answered]` or `[relayed]`" followed by a newline matches, so the run fails. So does a folder README line "why.md: the person's words (`[answered]`, `[relayed]`)".
  - A wrong `| Push | … | [answered] | README |` table row does not match, so the run passes. Neither does "- Push: … [answered] README.md".
  - Files written through Bash heredocs are never seen at all.
  - Change: restrict the grader to Writes whose `file_path` ends in `why.md`, and fail on any marker there. Or use an llm grader on `why.md` ("missing, or no line marked as the person's words: pass"). Add "write files with Write only" to the prompt.
- **2** `why-thin/prompt.md:8` together with `SKILL.md:19`: the skill requires an estimate, a ceiling and the person's yes before a full argumentation. A run that follows the text may stop and ask, write nothing, and so fail `motive-not-fact`. Change: add to the prompt "You have my yes for this step alone, up to $1."
- **3** `graders/thin-with-questions.md:6` against `benefits-full.md:28`: step 3 only says the why is thin "with what is missing", and the questions come in step 6. A run that stops after step 3 exactly as told can fail the grader. Change step 3 to: "…and lists what is missing as questions for step 6 (on top of the hand-over when the run stops here)."
- **4** `benefits-briefs.md:29,36` and `benefits-full.md:47`: row 0 doesn't fit the checker's table.
  - The table has "Every id once" and `true` values of yes/doubt, but row 0 has several claims, each true or not true. Columns `recognised` and `duplicate-of` have no reader for row 0.
  - It is also unclear whether one checker's "not true" is enough.
  - Change: "Row 0 gets one line per claim (0a, 0b, …): true yes/no, `file:line`; recognised and duplicate-of empty." And in full.md: "A claim either checker finds not true is checked against the code and corrected…"
- **5** `benefits-full.md:30` against `:47`: step 5 says a statement found wrong means "the steps after it are checked again". Step 8 says it is "corrected before the outline", which is after the person confirmed it in step 6. The hand-over (`:61`) only lists differences to the old text. Change step 13 to "…its differences to the old text and to the version the person confirmed".
- **6** `benefits-briefs.md:58` and `benefits-full.md:59–60`: in "the draft's word count", "the draft" is ambiguous. Step 12's correction by Fable reuses the rework brief, so a second rework could add another tenth on top of the first. Change: "<the step-10 draft's word count>".
- **7** `benefits-full.md:60`: "after the rework" is ambiguous, because step 12 already reads the reworked text. "Counts of what they listed" is also undefined. Change: "A first reader run again after Fable's correction is a fresh one…; the hand-over gives each reader's number of unknown terms and indicator events, with the text's word count."
- **8** `benefits-full.md:29`: "what it is called with" can mean its arguments or its host program. "Nothing else of the tools" can now be read as allowing knowledge of a tool the library wraps. Change: "a library: its language and the kind of data passed to it".
- **9** `changelog.md:7`: the changelog lacks the change readers will see, namely that the text no longer quotes the person (drafter brief). Add "and the text states the why in its own voice".
- **10** `evals/README.md:239`: "the text of `benefits-scope`" reads as the eval suite `evals/benefits-scope/`. It is the branch. Change: "the skill's text on the branch `benefits-scope` (0.6.1-dev.5)".
- **11** Minor:
  - `benefits-full.md:40`: "and corrects it" should be "and corrects `spares.md`".
  - `SKILL.md:25` and `benefits-briefs.md:3`: "answer keys" is undefined for this skill.
  - `GLOSSARY.md:116` (Product statement) could note that the argument checkers check it as row 0.

**Checked and found in order**

- The fixture builds what the prompt and E108 assume. It has two commits, both with an agent trailer. The README's reason arrives in commit 2. There is no `design/`, no tracker and no records. The code is consistent with its tests.
- The case's form matches `benefits-scope/review-draft-scope`: `case.yaml` shape, frontmatter, `allowed_tools` matching the command.
- `motive-not-fact` is sound.
- Notes now go first in step 3, and step 6 points back to it consistently.
- The "first screen" definition agrees in the drafter and first-reader briefs.
- The SKILL.md summary matches full.md.
- The budget comment is fine and the lint passes.
- E108, `design/testing.md` and the evals README are mutually consistent.

**Not checked**

- I did not run the eval, as the brief said.
- I did not check how `claude plugin eval` serialises tool input. I assumed JSON, as the other `input_match` graders do.
- I did not check edge cases of the first-screen definition beyond a quick look (README without a `## ` heading, or an HTML or setext title).
- I did not check `design/research/` or the text-id hash scheme beyond the lint passing.
