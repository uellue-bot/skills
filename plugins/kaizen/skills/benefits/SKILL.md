---
name: benefits
description: Write text people read so that it says why they should care, matter-of-fact and true. A single pass for every pull request description, issue text and release notes and for an edited section; on the person's yes, a full benefits argumentation for a new or reworked README, public documentation or pitch as a whole (what the product is, from its code; why it exists, derived, then asked for where the record is thin; what it spares its user, counted; every claim checked against the code). Use it whenever the user wants a README, documentation or a pitch written or reworked, asks why anyone would use this or wants the benefits brought out, says a text "reads like marketing", or a pull request description, issue text or release notes are to be written.
---

# Benefits argumentation

Text id `ca220f11`: first run `python3 ${CLAUDE_PLUGIN_ROOT}/scripts/version.py benefits ca220f11` as it stands and pass on what it prints, if anything (it is silent when all is well; if it fails, carry on).

A reader looks first for whether a text concerns them. This skill puts the reasons that matter to them where they look first, without selling. It fixes three things before it selects anything: what the product is as a whole (the **product statement**, from the code); why it exists (the **why**: what people did before it, what wore them down, whom it is for, in their own words where those are on record); and **what it spares** (what a reader would have to know, decide and do without it, counted). The arguments a text carries (the **pressure points**) come from these, and the text describes what the product does and what each mechanism is for, so that the reader draws the conclusion. Every claim carries its **scope** (the whole product, or the variants it holds for) and is traced to the code.

An agent pays no cost for effort, tedium or worry, and does not notice them unless it looks: left to itself it argues from what a product can do, and gives reasons that are reasonable and beside the point. People build a tool to know less, decide less and watch less. So this skill asks what came before, counts what is spared, and treats a motive as a fact about a person: found in their words or asked for, never guessed and presented as theirs.

Use plain words with the person: explain a term of this plugin the first time you use it with them, as `${CLAUDE_PLUGIN_ROOT}/references/words.md` does; keep a message to about fifteen lines, one step or question at a time; number items as bold labels (`- **7**`, never `7.`), one sequence across messages, never restarting while any is open.

## Which form

- **Single pass**, the default: a pull request description, an issue text, release notes, and an edit of a section of a README or documentation. Cheap: one writer, no blind writers, raters or drafts. A pull request description is not a job for an agency.
- **Full argumentation**: a new or reworked README, public documentation or pitch as a whole, and only on the person's yes. Propose it in one line with its estimate in minutes and dollars at list price, as a range, said to be good within a factor of two; the estimate is yours, from the size of the code and the number of variants. Agree a ceiling (standing instructions); where the estimate exceeds the standing default ceiling, ask for a higher one before starting. It has been tried on READMEs only: for other documents (documentation as a whole, a pitch), say so before starting. Its steps: `${CLAUDE_PLUGIN_ROOT}/references/benefits-full.md`; read it before starting.

Say which form you take, in one line.

**Who writes.** A README, documentation, a pull request description and release notes (not a commit message) are written by Fable (a Claude model) unless the person says otherwise, through one sub-agent when the session runs another model; an issue text by the session. Where the session cannot choose models, say so.

**Blind**, in the full argumentation: the argument checkers and the fact checkers (and, with a ranking, the writers of benefit statements) are two sub-agents each, never the session (it knows the person's preferences). Each is told only that another agent does the same task independently, unseen, and names neither itself nor its model in its output. Each brief names the files its sub-agent may read; the session's own notes, files holding what a blind run is to find, and earlier runs stay outside them: its notes in its scratch folder, and `design/research/benefits-*/` of earlier runs unread unless a brief names a file. The record names each blind sub-agent's model.

**Models**, in the full argumentation, where the session can choose: Fable for the draft and its rework; each blind pair on two different models (two models see different things), neither of which needs to be Fable; Opus for every other sub-agent.

## The tone

It holds in both forms, and the drafter's brief carries it:

- The text's subject is the product as the product statement describes it. A benefit that holds for one variant names that variant as its subject or condition ("With the default backend, …"); the first screen names the variants of the product's main axis before it says what one of them gives.
- Describe what the product does and what each mechanism is for, in the third person: "The machine gets none of the host's credentials, so that a session that is tricked cannot act as its owner." Each benefit is the purpose or effect of a mechanism, shown with its example.
- "You" only in steps the reader follows (installing, first steps).
- Plain claims, each with its basis: speed, security or privacy only with the mechanism or measurement behind it; "ensure", "guarantee", "never", "always" and superlatives only where the code makes them true (Google's style guide, "Avoid excessive claims"); no rhetorical questions or calls to action.
- Mostly gains. Fear only for a big, obvious risk, paired with how the product avoids it.
- Say what the reader does today without the product, plainly and without mocking it, and what of that the product takes off them: the decision it has made, the step it does, the thing it keeps out of reach.
- Why the product exists and what its author wanted is said only from the why's `[answered]` and `[relayed]` lines and its `[record]` lines from a text a person wrote. Any other line, and what the session derived, reads as what the product does, never as what someone wanted.
- Write for the reader who knows least among those the text is for: a term they do not know is explained where it first appears, or kept off the first screen.
- Show, don't tell: real commands and examples, checked against the code; output only from a source, or as a sketch marked as such.
- Only what is built reads as available; what is specified is named as coming, and a proposal stays out.
- A pressure point is struck by what comes first, by the choice of word, by the example, and sometimes plainly; never all of them on one line.

## Where the information comes from

Every step reads sources, never memory, in this order of authority: the code, behaviour observed by running it, and passing tests decide; specifications and design records say what is intended; the current text and other documentation may be out of date or wrong, and point to what to look up. Where they differ, the code holds; record the difference. Note who wrote each text, from what the repository shows (a `Co-Authored-By` trailer, a "not reviewed by a person" mark, the record's own sources): a text an agent wrote and nobody reviewed is not the person's words, priorities or list of readers.

Derive from the material first; ask the person only what it does not answer, in one round. What a product is can be derived from its code. Why it exists often cannot: the reasons were obvious to the person and never written down. Where the why is thin, say so and ask, in the short interview of the full argumentation's step 6; the session offers the answers for the requirements' demand section and writes there only with the person's word. There they are short and read first. Assume none of this plugin's records: where a stakeholder record, requirements or a glossary is missing, work from code, help, tests and history alone; a record without the person's marked decisions (the requirements' `[answered]`) is material to verify, and so is a text of unknown authorship. Ask in the round which other sources exist (support tickets, user surveys, a funder's call), and name in each output what was read.

- **The inventory**: the code, the commands' help (run it), the tests; then the specifications and design records; then the current text, as a list of what to verify; open and merged issues and pull requests, for state and for the reason of a change.
- **Weight and reasons**: the git log (which changes were large: files, lines, tests), and for each large change its issue, pull request and specification sources, for why it was made and for whom; without a tracker, the commit messages.
- **The why and the readers**: the person's words, quoted; the requirements' demand section; the stakeholder record; test records and threads from real users; the records of the large changes.
- **What it spares**: the alternatives' own documentation and help, named per step; the product's help and code.
- **The fact checks**: the code and the specifications, never another text; the tests; the help; the product statement, the scopes and the why's markers.
- **A single pass**: the diff, the issue it serves, the commit log, the review findings.

## Full argumentation

Thirteen steps, in `${CLAUDE_PLUGIN_ROOT}/references/benefits-full.md`: frame; inventory; the why, derived and marked; readers; the product statement, with the variants listed a second time, blind, and checked with the arguments; one round with the person (confirm the product statement, the frame and the readers; the short interview where the why is thin); what it spares, the task walked with and without the product and counted (`${CLAUDE_PLUGIN_ROOT}/references/load-indicators.md`), its defaults checked against the code; arguments, the person's reasons and the counted ones fixed, each checked blind for truth and scope, a ranking only on the person's wish; outline and coverage in both directions; one draft by Fable; two blind fact checks and the rework, within the draft's length; a first reader who reads the first screen first and then on to the end of the first steps; hand-over. The person is asked once, early, and reads the text at the end. Without the person, the run derives what it can, states no motive of its author's, and puts the unanswered questions on top of the hand-over.

## Single pass

1. **Inventory and readers.** The branch's log and diff against its base, the issue it serves, what is only specified around it; the readers: reviewers, users of the change, the agents working on it next.
2. **Write**, in the tone above, as the standing instructions' part for people: first one sentence on what the change is as a whole, including what it changes for people it was not made for (a default, an interface, a removal); then what changes for whom and why they should care (what they had to do before the change and no longer have to, where that is so), a proposal the person may reorder or cut; then why it was done this way, from the issue's or the person's words, with the alternative not taken where there was one; then the changes grouped by area, from the log and the diff, so that nothing is left out; size is not importance. The issue line (`Refs` or `Closes`) as the standing instructions say. An issue text says what was observed, whom it affects, what is asked and the code it concerns; done when each is there. Release notes are short and on point: first what changes for users, from the commits since the last release; done when every commit is accounted for.
3. **Check each claim against the diff**: what the description says the change does, the diff does; a change to one variant says so and does not read as a change to the product; anything only specified reads as not in this change; a reason given is the issue's or the person's, not one made up for the text; an issue or commit with an agent's trailer counts as a record, not as the person's words. Done when every sentence about behaviour points to a hunk or names a source.

**A draft someone else wrote**: a README or public documentation gets the two blind fact checkers of the full argumentation on the person's word; anything else, or without that word, the session checks it alone, with the same checks and the tone's lines. For a README or documentation, first list the product's variants and top-level commands from the code (the variants brief; no inventory is needed for this), and check the draft's first screen against the list and each sentence's scope; then check each sentence that gives a motive of the author's for a source in the person's words. Each finding with a corrected wording.

## Prior art

The switch interview of jobs to be done (Moesta, Spiek: the forces push, pull, anxiety and habit, read out of what happened; the short form here is this plugin's own); the cognitive walkthrough and the cognitive dimensions of notations for what is counted (`load-indicators.md`); the Value Proposition Canvas (desires are gains, fears are pains), features–advantages–benefits (the statement's shape) and message testing (the argument checkers check truth against the code instead of belief). Sources: the worked example's `prior-art.md`, and `design/research/benefits-why/methods.md` in the plugin's repository.

## Rules

- No claim without a source in the inventory, the diff or the code; a figure without a source is left out.
- No motive without a source in a person's words; an agent's estimate of how strenuous something feels is not a source, a count is.
- The person judges the draft and decides what is published; nothing is posted or pushed without their word.
- After a full argumentation, or when something in this skill did not fit, one line into the project's ledger under `## Skill friction`: what did not fit, or that nothing did. If the file is new, announce it first (playbook, Rules).
- Offer the debrief in one line (`/kaizen:debrief`) when a full argumentation ends or this was the skill's first use in the project.
