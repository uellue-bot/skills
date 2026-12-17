---
name: benefits
description: Write text people read so that it says why they should care, matter-of-fact and true. A single pass for every pull request description, issue text and release notes and for an edited section; on the person's yes, a full benefits argumentation for a new or reworked README, public documentation or pitch as a whole (what the product is, derived from its code and history, matched against its stakeholders' desires and fears, arguments rated blind, every claim and its scope checked against the code). Use it whenever the user wants a README, documentation or a pitch written or reworked, asks why anyone would use this or wants the benefits brought out, says a text "reads like marketing", or a pull request description, issue text or release notes are to be written.
---

# Benefits argumentation

Text id `40fbe4cc`: first run `python3 ${CLAUDE_PLUGIN_ROOT}/scripts/version.py benefits 40fbe4cc` as it stands and pass on what it prints, if anything (it is silent when all is well; if it fails, carry on).

A reader looks first for whether a text concerns them. This skill puts the reasons that matter to them where they look first, without selling. It first says what the product is as a whole (the **product statement**, derived from the code and its history); then it matches what the product offers against what its stakeholders desire and fear, keeps the arguments that independent raters find compelling, relevant and true (the **pressure points**), and describes what the product does and what each mechanism is for, so that the reader draws the conclusion. Every claim carries its **scope** (the whole product, or the variants it holds for) and is traced to the code. The ranking picks what persuades; it never decides what the product is.

Use plain words with the person: explain a term of this plugin the first time you use it with them, as `${CLAUDE_PLUGIN_ROOT}/references/words.md` does; keep a message to about fifteen lines, one step or question at a time; number items as bold labels (`- **7**`, never `7.`), one sequence across messages, never restarting while any is open.

## Which form

- **Single pass**, the default: a pull request description, an issue text, release notes, and an edit of a section of a README or documentation. Cheap: one writer, no blind writers, raters or drafts. A pull request description is not a job for an agency.
- **Full argumentation**: a new or reworked README, public documentation or pitch as a whole, and only on the person's yes. Propose it in one line with its estimate in minutes and dollars at list price, and agree a ceiling (standing instructions). Two field tests with two drafters measured about $18 for a README of 12,000 words and $34 for one of 4,700 with a second round. After each step, compare the spend with the ceiling and stop with a quarter left.

Say which form you take, in one line.

**Who writes.** A README, documentation, a pull request description and release notes (not a commit message) are written by Fable (a Claude model) unless the person says otherwise, through one sub-agent when the session runs another model; an issue text by the session. Where the session cannot choose models, say so.

**Blind**, in the full argumentation: the statement writers, the raters and the fact checkers are two sub-agents each, never the session (it knows the person's preferences), on two models where the session can choose, since two models see different things; one writer is Fable. Each is told only that another agent does the same task independently, unseen, and names neither itself nor its model in its output. One draft, by Fable. Key files stay out of every folder a sub-agent reads until the step they hide is done. The record names each blind sub-agent's model.

## The tone

It holds in both forms, and the drafter's brief carries it:

- The text's subject is the product as the product statement describes it. A benefit that holds for one variant names that variant as its subject or condition ("With the default backend, …"); the first screen says which variants exist before it says what one of them gives.
- Describe what the product does and what each mechanism is for, in the third person: "The machine gets none of the host's credentials, so that a session that is tricked cannot act as its owner." Each benefit is the purpose or effect of a mechanism, shown with its example.
- "You" only in steps the reader follows (installing, first steps).
- Plain claims, each with its basis: speed, security or privacy only with the mechanism or measurement behind it; "ensure", "guarantee", "never", "always" and superlatives only where the code makes them true (Google's style guide, "Avoid excessive claims"); no rhetorical questions or calls to action.
- Mostly gains. Fear only for a big, obvious risk, paired with how the product avoids it.
- Show, don't tell: real commands and examples, checked against the code; output only from a source, or as a sketch marked as such.
- Only what is built reads as available; what is specified is named as coming, and a proposal stays out.
- A pressure point is struck by what comes first, by the choice of word, by the example, and sometimes plainly; never all of them on one line.

## Where the information comes from

Every step reads sources, never memory, in this order of authority: the code, behaviour observed by running it, and passing tests decide; specifications and design records say what is intended; the current text and other documentation may be out of date or wrong, and point to what to look up. Where they differ, the code holds; record the difference. Note who wrote each text, from what the repository shows (a `Co-Authored-By` trailer, a "not reviewed by a person" mark, the record's own sources): a text an agent wrote and nobody reviewed is not the person's words, priorities or list of readers.

Derive from the material first; ask the person only what it does not answer (step 4). Assume none of this plugin's records: where a stakeholder record, requirements or a glossary is missing, work from code, help, tests and history alone; a record without the person's marked decisions is material to verify. The lists are examples: ask in the frame which other sources exist (support tickets, user surveys, a funder's call), and name in each output what was read.

- **The inventory**: the code, the commands' help (run it), the tests; then the specifications and design records; then the current text, as a list of what to verify; open and merged issues and pull requests, for state and for the reason of a change.
- **Weight and reasons**: the git log since the current text's opening last changed (which changes were large), and for each large change its issue, pull request and specification sources, for why it was made and for whom.
- **The stakeholders**: the stakeholder record, requirements and test records, threads from real users, the records of the large changes, the person's words, quoted.
- **The fact checks**: the code and the specifications, never another text; the tests; the help; the product statement and the scopes.
- **A single pass**: the diff, the issue it serves, the commit log, the review findings.

## Full argumentation

Each step's output is a file in the project's research folder (`design/research/benefits-<text>/`, or where the playbook placed `design/`) or the session's scratch folder, said which before the first; the briefs are in `${CLAUDE_PLUGIN_ROOT}/references/benefits-briefs.md`, the list of desires in `${CLAUDE_PLUGIN_ROOT}/references/desires.md`. Keep each brief next to its output, so the run can be repeated.

1. **Frame.** The text, its readers, where it appears, whether it is public, and a length limit (for a replacement, at most the old text's length unless the frame says why). If a text exists, list what it does as a text (installing, first steps, options, updating, licence, contact): the new one does these too. Its facts go into the inventory to be verified; its opening, order and account of the product are not carried over. Done when the person confirmed the frame and the ceiling.
2. **Inventory**, by a sub-agent with the inventory brief: areas from the code and the help, not the current text's headings; per row state, scope and source; per area its weight (last change, size of the introducing change, its reason quoted). Done when every row has a state, a scope and a source, and every area a weight.
3. **Product statement.** One paragraph, by the session: what the product is in a sentence a stranger could repeat; its variants (backends, modes, editions, platforms, plans), which is the default, and what each offers that the others do not; what it is not. Each sentence names its source (a commit, a specification section, a help text, a test). List where it differs from the current text, the repository's description and the stakeholder record, with the commit that explains it. It is not rated; no later step contradicts it. Done when every sentence has a source and every difference is listed.
4. **Stakeholders and open questions.** From the stakeholder record (`design/stakeholders.md`) where one exists, its provenance noted; for a public text add the first visitor, who has not yet decided to read on. For each variant and large or recent area, take the reader and their reason from the change's records, marked "derived" with the source; with no record, derive the whole list so. What the material left open (sources that contradict each other or say nothing) goes to the person in one round, each question naming what was read; without the person, on top of the hand-over, the derived answers standing. Done when every variant and large area has a reader or is recorded as having none.
5. **Statements**, by two blind writers, from the inventory, the stakeholders and the list of desires, in the form `<stakeholder> achieves <desire> through <feature> in <scenario> because <argument>`: at most 3 per item, about 150 per writer. Merge them into one wording, numbered (S001 …) in shuffled order, with a key file of who wrote which. Done when the merged file and the key exist.
6. **Ratings**, by two blind raters: compelling 0 to 3, relevance 0 to 3, true yes or doubt, duplicate-of. Each rater's score is compelling × relevance; rank by the lower of the two. Leave out items not built and every statement either rater doubts; of a duplicate group, the earliest id stays. The top 10 to 12 are the pressure points; a tie at the cut stays whole up to 15, else goes to the body. **Disputed** (one rater at 6 or more, the other at 4 or less) goes into the body. List each pressure point with its scope, beside the areas' weights: a large or recent area without one, or a variant none holds for, gets the second round. Done when the person has seen the product statement, the pressure points and the disputed ones, or, without the person, they are on top of the hand-over.
7. **A second round**, at most one, for a desire the person cares about that scored low, or an area or variant from step 6: 6 to 12 statements with the second-round briefs, mixed with anchors (first-round statements, their desire hidden) under fresh ids, and compared with the anchors' scores in the same round. What still scores low stays out, and the record says so; the product statement stays on the first screen either way. Done when it is in the pressure points or recorded as left out.
8. **Draft**, by Fable with the drafter brief, written anew; the current text is a source of facts and examples only. The session checks the first screen against the product statement; per pressure point, the paragraph that strikes it or "not used, because"; the tone; the length; the project's checks on the text. The person reads the draft with these findings; Fable reworks it with their remarks, and the session checks again. Done when the person accepted the reworked text.
9. **Fact checks**, by two blind checkers with the fact-checker brief: commands, paths and links; each claim traced to the code or a specification; for each sentence about the product, the variants it holds for; nothing only specified reading as built; nothing still true of the old text lost unless dropped on purpose. Check each finding against the source before applying it. A question about the code, not the text, becomes an issue text, posted only as the project's rules allow. Done when every finding is applied, answered or filed.
10. **Hand-over.** On top, to confirm first: the product statement with its differences to the old text, the derived readers, the open questions. Then the text; where each pressure point is struck; the findings and what became of each; the passages the person may drop; what was not checked; the models; the cost per step. Publishing it is the person's act.

A worked example of the skill's first version: https://github.com/uellue/skills/tree/main/design/research/benefits-werkstatt-readme (not in an installed plugin).

## Single pass

1. **Inventory and readers.** The branch's log and diff against its base, the issue it serves, what is only specified around it; the readers: reviewers, users of the change, the agents working on it next.
2. **Write**, in the tone above, as the standing instructions' part for people: first one sentence on what the change is as a whole, including what it changes for people it was not made for (a default, an interface, a removal); then what changes for whom and why they should care, a proposal the person may reorder or cut; then why it was done this way, with the alternative not taken where there was one; then the changes grouped by area, from the log and the diff, so that nothing is left out; size is not importance. The issue line (`Refs` or `Closes`) as the standing instructions say. An issue text says what was observed, whom it affects, what is asked and the code it concerns; done when each is there. Release notes are short and on point: first what changes for users, from the commits since the last release; done when every commit is accounted for.
3. **Check each claim against the diff**: what the description says the change does, the diff does; anything only specified reads as not in this change. Done when every sentence about behaviour points to a hunk or names a source.

**A draft someone else wrote**: a README or public documentation gets the two blind fact checkers of step 9 on the person's word; anything else, or without that word, the session checks it alone, with the same checks and the tone's lines. For a README or documentation, first derive the product statement (step 3), and check the draft's first screen against it and each sentence's scope. Each finding with a corrected wording.

## Prior art

The Value Proposition Canvas (desires are gains, fears are pains), features–advantages–benefits (the statement's shape) and message testing (the raters check truth against the code instead of belief); sources in the worked example's `prior-art.md`.

## Rules

- No claim without a source in the inventory, the diff or the code; a figure without a source is left out.
- The person judges the draft and decides what is published; nothing is posted or pushed without their word.
- After a full argumentation, or when something in this skill did not fit, one line into the project's ledger under `## Skill friction`: what did not fit, or that nothing did. If the file is new, announce it first (playbook, Rules).
- Offer the debrief in one line (`/kaizen:debrief`) when a full argumentation ends or this was the skill's first use in the project.
