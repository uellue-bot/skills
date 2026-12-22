# Field test of the kaizen skill `benefits` (run v5), on the README of sparseconverter

Written by an agent (Claude Opus 5.5, the session) on 2026-12-22; not reviewed by a person. Skill: `plugins/kaizen/skills/benefits/SKILL.md` at kaizen 0.6.1-dev.6, commit 4816c81 (text id 62f7dce6). Project: sparseconverter at 4fa675d, branch `readme-benefits-2`. Full argumentation, maintainer unreachable (notes left), everything on paper: nothing of the project was run.

## Per step

Costs are estimates: sub-agent token totals from the harness, priced at an assumed list price of about $0.70 per 100k tokens for Opus and Fable (mostly input) and $0.45 for Sonnet; prices were not looked up. The session's own share is estimated, not measured (`usage.py` found no transcript for the run).

| Step | By | Minutes | Tokens | Est. cost | Notes |
|---|---|---|---|---|---|
| 0 Version check, form, reading the skill | session | 3 | - | - | `version.py` printed "benefits current" although the skill says it is silent when all is well |
| 1 Frame | session | 3 | - | - | changelog moves to CHANGELOG.md; install, licence, help added |
| 2 Inventory | Opus sub-agent | 4 | 119k | $0.85 | 67 rows, 11 areas; found the disabled fallback, unused dependency, wrong-exception guard |
| 3 Why | session | 5 | - | - | thin: first-hand words cover only "no longer needed" |
| 4 Readers | session | 2 | - | - | |
| 5 Product statement + variants | session + Opus sub-agent | 4 | 91k | $0.65 | lists agreed; the statement's "12 CPU formats" error was caught only in step 8 |
| 6 Round with the maintainer | - | 1 | - | - | not held; questions to the top of the hand-over |
| 7 What it spares | Opus sub-agent | 6 | 104k | $0.75 | on paper; read SciPy, sparse, NumPy docs; found event E1 (input returned as is) |
| 8 Arguments + blind check | session; Opus and Sonnet sub-agents | 6 | 105k + 114k | $0.75 + $0.50 | both: 0.4 not true; 10 doubts corrected |
| 9 Outline, coverage, changelog move | session | 3 | - | - | |
| 10 Draft + session check | Fable sub-agent; session | 5 | 118k | $0.85 | 774 words, first screen 213 |
| 11 Fact checks + rework | Opus and Sonnet sub-agents; Fable sub-agent | 8 | 119k + 118k + 104k | $0.85 + $0.55 + $0.75 | 14 findings applied; 794 words |
| 12 First reader + correction | Opus sub-agent; Fable sub-agent | 3 | 43k + 45k | $0.30 + $0.30 | 1 sentence not understood, 2 in part |
| 13 Hand-over, record | session | 5 | - | - | |
| Session itself | Opus 5.5 | - | - | about $6-10 | |
| **Total** | | about 40 | about 1.08M in sub-agents | **about $14-18** (assumed prices; good within a factor of two) | ceiling $40, stop at $30: not reached |

## Where the skill was unclear or wrong, and what was decided

1. **`version.py` is not silent when all is well**: it printed "kaizen 0.6.1-dev.6, commit 4816c81: benefits current". The skill says it is silent. Passed on; harmless.
2. **The person's identity among several authors.** The notes come from "the owner"; two maintainers wrote commits and the old README. The skill counts "a text they wrote themselves" as `[answered]`, but gives no rule when it is unknown which author the person is. Decided: all their texts are `[record]` from a text a person wrote (they may still carry motives), not `[answered]`.
3. **The reader who lives in the before is mis-specified for a converter library.** The rule "give that reader only the knowledge the product's first steps cannot do without ... and nothing of the tools the product replaces or drives" produced a NumPy-only reader. The first reader in that role answered "probably not for me": correct for that profile, but it means the comparison of step 12 cannot pass for a library whose readers by definition already hold several array types. Followed as written; recorded as the most important finding.
4. **"What is kept" vs report files.** The skill puts derived files in the repository; the harness of this run blocked writing a findings file into the scratch folder ("subagents should return findings as text"), so the session's check findings went into the rework brief instead. Not a fault of the skill, but its steps ("Done when the findings are listed beside the draft") assume files can be written freely.
5. **The ledger line** ("one line into the project's ledger under `## Skill friction`") requires creating `design/kaizen.md`, which the ledger template says needs asking whether the repository is public. Without the person this cannot be done. Decided: not created; the line is below, for the maintainer to place.
6. **Length rules conflict with the fact checks.** "Within about twice the length of the text it replaces" and the maintainer's "should be short" pull one way; the fact-checker brief ("the body names every other variant", every claim scoped) pulls the other. The rework brief caps at draft + a tenth but has no rule for when findings add more than cuts remove. Result: 794 words against an outline target of 650 and 625 before. Decided: keep what the checks asked for, put the length on top of the hand-over.
7. **"Main axis" is a judgment the skill leaves unnamed.** For a library with 16 formats, the session chose "CuPy installed or not" as the main axis, not the format; nothing in the skill helps choose, and the fact checkers then demanded `strict` and unsupported formats in the body as "every other variant".
8. **Row 0's error survived step 5.** The variants sub-agent and the session agreed on "12 CPU formats" (it is 11 plus the identifier `cuda`); only both blind argument checkers caught it. The variants brief's "compare lists" does not compare counts.
9. **The product statement's purpose sentence** came out as a description of what the product does plus the maintainer's point; the skill's "a sentence a stranger could repeat" was not met in one sentence.
10. **Dropping steps was not needed**: cost stayed well under the ceiling. Small-product guidance ("the inventory is a list of areas") was ignored by the inventory sub-agent (67 rows), at small cost.
11. **First reader re-run.** The skill says a first reader run again after correction is a fresh one; it does not say whether one is required. Not run again (the corrections were small); the counts above are the only ones.
12. The private-data check the skill asks for before committing `why.md` does not exist in this project; the files were searched for personal names by hand.

## Ledger line (for `design/kaizen.md`, `## Skill friction`, not created)

- 2026-12-22, benefits: the before-reader rule (nothing of the tools the product drives) gives a library converter a reader who is not its audience; the first reader then answers "not for me".
