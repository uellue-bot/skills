# Review of the requirements and hallway-test changes (Opus)

Derived by an agent, 2026-12-22, at hallway-load 7673618, brief `brief-review-2.md`; not a source. The reviewer's final report, word for word; not reviewed by a person.

## Review: requirements-why and hallway-load (read-only)

Findings, most important first:

- **1** `plugins/kaizen/skills/hallway-test/SKILL.md:20` against `plugins/kaizen/references/load-brief.md:3`. The skill says load mode is "added to any mode above". "Above" takes in by eye and diagnosis, and leaves out documents, which is listed below it on line 21. The brief says "(behaviour, hint-following or documents)", and its terminal note (line 25) assumes by eye can be combined. An agent will pick the wrong set. Fix: name the same modes in both places, e.g. "added to the behaviour, hint-following, by-eye or documents mode".
- **2** `load-brief.md:12` against `plugins/kaizen/references/impatient-brief.md:9,15`. Load source (2) has the tester "go and search" the product's documentation. Hint-following forbids that: reading the docs is allowed only as a logged break through `skim.py` or `sed -n`, and an unallowed `Read` makes the run invalid. If both are combined, the tester breaks one brief or the other. Fix: one sentence in `load-brief.md`: "With hint-following, (2) is a break as that brief allows it."
- **3** `hallway-test/SKILL.md:61`. The load-mode reporting line is indented under step 5 ("If a walk-through preceded the test"), so it reads as applying only when a walk-through came first. Fix: make it a numbered step of its own, or attach it to step 2 (the record).
- **4** `load-brief.md:23` against `plugins/kaizen/references/benefits-full.md:40` and the walker brief in `benefits-briefs.md:23-25`. Both describe counting each alternative for real. Benefits says a real run is "the walker's brief with its commands executed". The hallway skill says load-brief. Their source rules differ (walker: that tool's own documentation, nothing from memory; load-brief: three levels, with "outside: asked someone") and so do the outputs (walker: a table of questions the task poses). The same comparison yields different records depending on which skill runs it. Fix: in benefits-full step 7, "run for real: the hallway test's load mode (`load-brief.md`)", or state why the two differ.
- **5** `load-brief.md:12`. For the runs "without the tool" in line 23, "the product's own help" has no product. Fix: "the help or documentation of the tool this way uses".
- **6** `plugins/kaizen/skills/requirements/SKILL.md:27` against `:31`. Line 27 says the demand "usually settles first … otherwise follow what the answers unblock". Line 31 says "asked first and in full, however small the project". "In full" can also be read as asking all five questions even where the record already answers them, against lines 19 and 25 (draft from the record, ask for corrections). Fix on line 27: "the demand (1.1 to 1.4) is settled first (see 'The why first')". On line 31: "drafted from the record, then asked first where it has no line in the person's words".
- **7** `requirements/SKILL.md:31` and `requirements-questions.md:7` against `SKILL.md:32`. "Ask for moments, not for reasons" collides with "Need before solution … ask why" (five whys) and with 1.2's "why is that inadequate?". An agent can follow either. Fix: "In section 1 ask for moments; the five whys are for an answer that names a solution."
- **8** `requirements/SKILL.md:19`. The old text had record-based reconstruction ask the questionnaire's 1.2 and 1.3 questions explicitly (figures for time and cost saved). The new text sends the agent only to the five why questions, and only when 1.1 to 1.4 have no first-hand line at all. A demand section that is partly first-hand now gets no prompt for the 1.3 figures, which weakens the old behaviour. Fix: "…ask the five questions first, then 1.2 and 1.3 from the questionnaire where they are still open."
- **9** Promised but not mentioned elsewhere:
  - the glossary's "Behaviour mode" entry (`GLOSSARY.md:206`) lists the other modes without load;
  - "Load indicator" and "What it spares" (`:108`, `:112`) name only `benefits`;
  - the README's hallway-test line (`README.md:45`) has no load mode, and its requirements line (`:42`) has no why-first;
  - the changelog has no entry. Its rule leaves out skill-internal changes, but the dev.5 and dev.6 entries list such changes as "nothing to adopt". The requirements template's heading also changed ("1. Demand: the why", plus a "Read this section first" line), which existing `design/requirements.md` files may want to adopt.
- **10** `tests/test_lint.py`. Two comments are wrong:
  - lines 21-22 say "the two paragraphs left in the body", but the change is one bullet plus one sub-line;
  - lines 44-46 still say the counting rules are read by "one skill …, benefits", which commit 7673618 made untrue.
- **11** `hallway-test/SKILL.md:43` (item 9, cost). There is no estimate for load mode, although it multiplies testers (one per way, two models when the counts are to be relied on). Fix: one clause, "load mode: one tester per way, twice when relied on; a guess, said to be one".

Does `load-brief.md` give a sub-agent what it needs without leaking the result? It does not suggest expected counts or levels. The goal clause names an indicator, not an outcome. Testers are not told of each other. Two gaps: points 2 and 5, and "within a few minutes" in line 12 is vague for an agent.

What I checked, in this order:
- both diffs, and every changed file read whole;
- `benefits-full.md` (all steps), `benefits-briefs.md` (walker), `impatient-brief.md`;
- the glossary entries, the changelog, the README skill lines, the playbook mentions;
- `tests/test_lint.py`: `python3 -m unittest tests.test_lint` gave "Ran 23 tests … OK". Word counts: hallway body 2633 of a 2650 budget, requirements body 2444 of 2500, `requirements-questions.md` 1134 of 1200, `load-indicators.md` 1401 of 1450, `load-brief.md` 643;
- `version.py` for both skills: "hallway-test current", "requirements current".

Not checked:
- `tester-brief.md`, `visual-brief.md`, `diagnosis-brief.md` (only for whether load can be combined with them);
- `words.md`, and anything under `design/research/benefits-why/`;
- `./check.sh` and pre-commit;
- whether the "five questions" match the switch-interview literature;
- any live run of load mode.
