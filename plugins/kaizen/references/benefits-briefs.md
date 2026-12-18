# Briefs for a benefits argumentation

The briefs the `benefits` skill gives its sub-agents in the full argumentation (`${CLAUDE_PLUGIN_ROOT}/references/benefits-full.md`). Fill in the angle brackets; keep each filled brief next to its output. A sub-agent writes only the file its brief names and changes nothing else; of the research folder it reads only the files its brief names (key files are kept in the session's scratch folder, outside the repository). Running a command's help runs the repository's code: say in the brief what may be run and where, and that nothing is installed without the person's word; where it cannot be run, the help is read from the code and the output says so. Two sub-agents doing the same step are each told: "Another agent does the same task independently; you will not see each other's work. Do not name yourself, your model or a number for your output in it."

## Inventory

Make an inventory of what <product> offers, as the first step of a benefits argumentation for <text>. Sources, in this order of authority: the code and what it installs or places, the commands' help (<run it as … | read it from the code>), the tests (their bodies); then <the specifications and design records>; then <the current text>, which may be out of date or wrong: a list of what to verify, not a source of the product's shape. Where a text and the code differ, the code holds; list the difference.

Take the areas and the product's shape from the code and the help, not from the current text's headings. Look for variants where code shows them: options with a fixed set of values, optional dependencies and extras, entry points and plugin registries, branches on a platform or a tool found at run time, settings files and environment variables, a matrix in the continuous integration. Say which code you read in full and which only in part; a variant may sit in the part you did not read, so search the rest for the places above.

Write <file>. Start with "Sources read": which code you read in full, which behaviour you took from a text, what was not run. Then one row per item a reader would notice (a command, an option, a property, a safeguard, a default, a habit the product enforces, a document they get), grouped by area. Per row: a short name; what it does for its user in one plain sentence (no internal names); its state (built on the default branch, specified but not built, only a proposal, or "documented, not verified" where only a text backs it); its scope (all, or the variants, platforms or configurations it holds for, in the product's words; "all" only where the code or a test shows it for each); its source (file and line or section).

End with a table per area: when it last changed, the size of the change that introduced it (files, lines, tests), and the reason its commit, issue or specification gives, quoted, or "none recorded". Read the history as far as <the last 12 months | the whole history>; where the repository has no reachable tracker, the commit messages are the record. Completeness over polish. Final message: rows per area, per state and per scope; the variants found, per axis; the differences between text and code.

## Variants

List what <product> is made of at the top level, from its code alone: <the repository>, without reading <the current text, the documentation, the research folder>. Every axis along which it comes in variants (backends, modes, editions, platforms, guests, plans), each with its values, the default and where the code chooses (`file:line`); and every top-level command or entry point with one line on what it does. Look where the inventory brief says variants show. Write <file>. Final message: the axes with their values.

## Walker

Compare doing one task with <product> and without it. The task: <the readers' first task, with the end the reader would recognise>. The person doing it: <the reader who lives in the before: what they know, what they have, what they have never done>. Read `load-indicators.md` (<path>) and count as it says.

For each of these ways without the product: <the alternatives the why names>, write the steps this person takes to reach the task's end, from that tool's own documentation or help (name the page or command for every step; <what may be fetched or run>); do not write steps from memory, and where you could not find a step's source, say so. Include what the person has to find out before the first step. Then the same task with <product>, from <its help and code>, not from <the current text>.

Write <file>: per way, the steps with their sources and the two questions per step, then the indicator table; then one table with a row per question the task poses (which image, how to log in, how to get files in, what to remove afterwards, …): the question; how each way without the product meets it; how <product> settles it (a default, a command, a check), with the source and the variants it holds for, or "not settled"; the indicator. Label everything "on paper" or "run". Final message: the indicator table per way, and the five rows where the product removes most.

## Writer of statements

Write benefit statements for <product>, for what <the arguments so far> do not cover. Read <the inventory>, <the readers>, <the why>, <the glossary>. The desires: <the list from desires.md>. For each inventory item not yet covered, at most 3 statements and about <80> in all, none for items a reader rarely meets, each for one reader and desire where a good story exists, holding for the item's scope (name the variant where it is not "all"), in the form `<reader> achieves <desire> through <feature> in <specific scenario> because <specific argument>`. Skip combinations without a good story. The scenario is a moment in that reader's day; the argument says why the feature delivers the desire there, checkable against the item's source. Give every variant its statements, the non-default ones too. Mostly gains; fear only for a big, obvious risk, named once and paired with how <product> avoids it. Mark statements about items only specified or proposed. Write <file> as a table: item, reader, desire, statement, state, scope, source. Final message: the count per reader and per variant.

## Rater

Check and rate the arguments in <file>. Read <the readers> and put yourself in each reader's place; open <the inventory> and the code where you need to check a claim. For every row:
- true: yes, or doubt when the argument claims more than the inventory or the code gives, also when it states for the whole product what holds for one variant (say why in a few words);
- recognised: would the named reader recognise the situation as theirs: yes, unclear, no;
- duplicate-of: the earlier id that makes essentially the same argument for the same reader.

For rows marked "ranked" only, also, as the named reader would feel reading it: compelling 0 to 3 (0 shrug, 1 nice, 2 a real reason, 3 a reason to try it today) and relevance 0 to 3 (how often and how much the scenario matters in that reader's work). Do not rate rows marked "fixed" for how compelling they are: they are what a person said mattered or what was counted. You pay no cost for effort, tedium or worry, and a reader does: where an argument is about effort saved, rate what the reader is spared, not how hard the task would be for you.

Write <file> as a table: id, true, recognised, duplicate-of, compelling, relevance, note (at most 12 words). Every id once.

## Drafter

Write <text> for <product>. Read <the product statement>, <the why>, <what it spares>, <the readers>, <the arguments with the pressure points>, <the outline>, <the inventory>, <the glossary>, and <the current text> as a source of examples and of facts the inventory confirms. Write the text anew.

Write for <the reader who lives in the before>: someone who does this the old way or not at all, and knows what <their profile> knows. A term they do not know is explained where it first appears or left out of the first screen.

The first screen, in this order and in few words: what <product> is, as the product statement says it, its variants named in a sentence; whom it is for; what that reader does today without it and what of that the product takes off them, from the why and the first rows of what it spares, each with the mechanism; then how to try it, or where that starts. After it, the sections of the outline, in its order. Where the outline moves reference material to a document of its own, write that document too and link it.

State no motive of the author's that the why does not carry as `[answered]` or `[record]`: use those lines in their sense, and where the text says why the product exists, keep to them. A `[derived]` line may appear as what the product does and what that spares, never as what its author wanted.

It does what the frame lists: <the list>. Facts, commands and links come from the inventory and the code, not from memory and not from the current text alone. Only built items read as available. The project checks the text with <its checks, or "nothing">. The tone: <the tone section of the skill, pasted>. Examples are real; output only from a source or as a marked sketch. Write <file>, and beside it <notes file> with each fact of the current text you left out and why. Final message: word count, headings, which pressure points the first screen carries.

## Rework of the draft

Turn <the draft> into <text>. The person's remarks: <quotes, or "none">; the findings: <the session's check, the fact checks, the first reader>. Keep its pressure points and examples; change what the remarks and findings ask. The tone: <the tone section, pasted>. Check commands, paths and links against <the code>; nothing only specified reads as available; sketches stay marked. Reread the first screen against <the product statement> and <the why>, then the whole as <the reader who lives in the before>. Write <file>. Final message: word count, what you corrected, what you could not check.

## Fact checker

Fact-check <text> (<commit>) against the code and documents of <the repository> (<the folders>); the text it replaces is <old version>.
- First list for yourself, from the code, the variants the product comes in; then check the first screen: a reader who stops there knows which variants exist. Compare your list with <the product statement> and report a difference in either direction.
- Check every command, option, path, output sketch and link.
- Trace every claim of what a mechanism does or prevents to the code or a specification, not to another text.
- For every sentence about what the product does, outside sections named after one variant, say for which variants it holds and whether the sentence or its heading says so.
- For every sentence that says why the product exists, what its author wanted or whom it is for, find the line of <the why> it rests on and that line's marker; a motive with no `[answered]` or `[record]` line behind it is a finding.
- For every sentence about what a reader would do without the product, find its row in <what it spares> and that row's source.
- Nothing only specified or proposed reads as built. Everything the old text told its readers that is still true is there or was dropped on purpose (<the notes file>).

Known open points: <list>. Do not judge tone. Final message: each finding with the quoted line, what is wrong, the source (`file:line`) and a corrected wording; separately, questions about the code itself; what you checked and found correct; what you could not check; then passages that are true but look irrelevant to the readers, each with one line on why, as suggestions.

## First reader

You are <the reader who lives in the before: who they are, what they know, what they have never done>. Someone sent you a link. Read only <the first screen: the text up to …> of <file>, once, and answer in your own words, before reading on: **1** what is this; **2** is it for someone like you, and how can you tell; **3** what would you do today without it, and what would that cost you; **4** what would you do next. Note every term you did not know.

Then read on to <the first steps> and go through them without running anything: per step, will you know what to do, and will you know it worked; count the load indicators as `load-indicators.md` (<path>) says, against what you know. Do not read <the research folder> or the code. Final message: your four answers; the unknown terms; the indicator table for the first steps with each event; where you would have stopped reading, and why.
