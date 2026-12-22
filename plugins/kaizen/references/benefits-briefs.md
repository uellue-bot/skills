# Briefs for a benefits argumentation

The briefs the `benefits` skill gives its sub-agents in the full argumentation (`${CLAUDE_PLUGIN_ROOT}/references/benefits-full.md`). Fill in the angle brackets; keep each filled brief next to its output. Every brief starts with the rules that hold for all sub-agents of the run, written once by the session: what may be read (of the research folder only the files the brief names; key files are kept in the session's scratch folder, outside the repository), what may be run, that the sub-agent writes only the file its brief names and changes nothing else, and what the project's own rules add. Running a command's help runs the repository's code: say in the brief what may be run and where, and that nothing is installed without the person's word; where it cannot be run, the help is read from the code and the output says so. Two sub-agents doing the same step are each told: "Another agent does the same task independently; you will not see each other's work. Do not name yourself, your model or a number for your output in it."

## Inventory

Make an inventory of what <product> offers, as the first step of a benefits argumentation for <text>. Sources, in this order of authority: the code and what it installs or places, the commands' help (<run it as … | read it from the code>), the tests (their bodies); then <the specifications and design records>; then <the current text>, which may be out of date or wrong: a list of what to verify, not a source of the product's shape. Where a text and the code differ, the code holds; list the difference.

Take the areas and the product's shape from the code and the help, not from the current text's headings. Look for variants where code shows them: options with a fixed set of values, optional dependencies and extras, entry points and plugin registries, branches on a platform or a tool found at run time, settings files and environment variables, a matrix in the continuous integration. Say which code you read in full and which only in part; a variant may sit in the part you did not read, so search the rest for the places above.

Write <file>. Start with "Sources read": which code you read in full, which behaviour you took from a text, what was not run. Then one row per item a reader would notice (a command, an option, a property, a safeguard, a default, a habit the product enforces, a document they get), grouped by area. Per row: a short name; what it does for its user in one plain sentence (no internal names); its state (built on the default branch, specified but not built, only a proposal, or "documented, not verified" where only a text backs it); its scope (all, or the variants, platforms or configurations it holds for, in the product's words; "all" only where the code or a test shows it for each); its source (file and line or section).

End with a table per area: when it last changed, the size of the change that introduced it (files, lines, tests), and the reason its commit, issue or specification gives, quoted, or "none recorded". Read the history as far as <the last 12 months | the whole history>; where the repository has no reachable tracker, the commit messages are the record. Completeness over polish. Final message: rows per area, per state and per scope; the variants found, per axis; the differences between text and code.

## Variants

List what <product> is made of at the top level, from its code alone: <the repository>, without reading <the current text, the documentation, the research folder with the inventory>. (One sub-agent has this brief; the session compares its list with the product statement.) Every axis along which it comes in variants (backends, modes, editions, platforms, guests, plans), each with its values, the default and where the code chooses (`file:line`); and every top-level command or entry point with one line on what it does. Look where the inventory brief says variants show. Write <file>. Final message: the axes with their values.

## Walker

Compare doing one task with <product> and without it. The task: <the readers' first task, with the end the reader would recognise, and the goal it serves>. The person doing it: <the reader who lives in the before, as the person confirmed them: what they know, what they have, what they have never done>. Read `load-indicators.md` (<path>) and count as it says.

For each of these ways without the product: <the alternatives the why names>, write the steps this person takes to reach the task's end, from that tool's own documentation or help (name the page or command for every step; <what may be fetched or run>); do not write steps from memory, and where you could not find a step's source, say so. Include what the person has to find out before the first step. Then the same task with <product>, from <its help and code, and the inventory, whose rows and scopes you cite>; of <the current text> read only its section on limits, so that a limit it already states is not reported as hidden, counted by the same rules: where the product itself adds an event (a question it asks before its text explains the term, a default that makes a later step fail), list it apart, with its source.

Write <file>: per way, the steps with their sources and the two questions per step, then the indicator table; then one table with a row per question the task poses (which image, how to log in, how to get files in, what to remove afterwards, …): the question; how each way without the product meets it; how <product> settles it (a default, a command, a check), with the source and the variants it holds for, or "not settled"; the indicator. Word each question as that person would ask it, without a term of any of the tools. Label everything "on paper" or "run". Final message: the indicator table per way, the five rows where the product removes most, and the events the product adds.

## Argument checker

Check the arguments in <file>. Read <the readers> and put yourself in each reader's place; open <the inventory> and the code to check each claim. For every row:
- true: yes, or doubt when the argument claims more than the code gives, also when it states for the whole product what holds for one variant or only by default (say why in a few words, with `file:line`);
- recognised: would the named reader recognise the situation as theirs: yes, unclear, no;
- duplicate-of: the earlier id that makes essentially the same argument for the same reader.

Do not rate how compelling a row is: the rows are what a person said mattered or what was counted. For rows marked "ranked" only (where the session added a ranking), also rate, as the named reader would feel reading it: compelling 0 to 3 (0 shrug, 1 nice, 2 a real reason, 3 a reason to try it today) and relevance 0 to 3 (how often and how much the scenario matters in that reader's work). You pay no cost for effort, tedium or worry, and a reader does: where an argument is about effort saved, rate what the reader is spared, not how hard the task would be for you.

Write <file> as a table: id, true, recognised, duplicate-of, compelling, relevance, note (at most 12 words). Every id once. Final message: the rows you doubt, each with its source.

## Writer of statements (only with a ranking)

Write benefit statements for <product>, for what <the arguments so far> do not cover. Read <the inventory>, <the readers>, <the why>, <the glossary>. The desires: <the list from desires.md>. For each inventory item not yet covered, at most 3 statements and about <40> in all, none for items a reader rarely meets, each for one reader and desire where a good story exists, holding for the item's scope (name the variant where it is not "all"), in the form `<reader> achieves <desire> through <feature> in <specific scenario> because <specific argument>`. Skip combinations without a good story. The scenario is a moment in that reader's day; the argument says why the feature delivers the desire there, checkable against the item's source. Give every variant its statements, the non-default ones too. Mostly gains; fear only for a big, obvious risk, named once and paired with how <product> avoids it. Mark statements about items only specified or proposed. Write <file> as a table: item, reader, desire, statement, state, scope, source. Final message: the count per reader and per variant.

## Drafter

Write <text> for <product>. Read <the product statement>, <the why>, <what it spares>, <the readers>, <the arguments with the pressure points>, <the outline>, <the inventory>, <the glossary>, and <the current text> as a source of examples and of facts the inventory confirms. Write the text anew.

Write for <the reader who lives in the before>: someone who does this the old way or not at all, and knows what <their profile> knows. A term they do not know is explained where it first appears or left out of the first screen.

The first screen is the text before the second heading, at most about 300 words (where that does not hold, the explanations of the variants move to the body first; "by default" and the reader's own questions stay), in this order: what <product> is and what it is for, as the product statement says it, its variants named once in that sentence; whom it is for; what that reader does today without it and what of that the product takes off them, from the why and the first rows of what it spares, each with the mechanism; then where the first steps start. Commands appear on the first screen only with what each does for the reader said beside it; a block of commands without that reason belongs to the first steps, not here. A claim that holds for the default says "by default"; the body carries each claim's scope. No term of another tool on the first screen (no command, option or file name of the alternatives), and none of this product's own terms that the reader does not know, unless explained in the same sentence.

After it, the sections of the outline, in its order; detail grows downward, and a reader can stop after each section with something whole. Where the text compares with the alternatives (what it spares), word each row as the reader's question and what they would have to do, not as the other tools' commands: the reader has never used them. Where the outline moves reference material to a document of its own, do as the outline says for it (written anew, or moved and corrected) and link it.

State no motive of the author's that the why does not carry as `[answered]`, `[relayed]` or `[record]`: use those lines in their sense, and where the text says why the product exists, keep to them. A `[derived]` line may appear as what the product does and what that spares, never as what its author wanted.

It does what the frame lists: <the list>. Facts, commands and links come from the inventory and the code, not from memory and not from the current text alone. Only built items read as available. The project checks the text with <its checks, or "nothing">. The tone: <the tone section of the skill, pasted>. Examples are real; output only from a source or as a marked sketch. Write <file>, and beside it <notes file> with each fact of the current text you left out and why. Final message: word count, headings, which pressure points the first screen carries.

## Rework of the draft

Turn <the draft> into <text>. The person's remarks: <quotes, or "none">; the findings: <the session's check and the fact checks; later, the first reader's>. Keep the first screen within its length: where a finding asks for a scope there, say "by default" and let the body carry the rest. Keep its pressure points and examples; change what the remarks and findings ask. The tone: <the tone section, pasted>. Check commands, paths and links against <the code>; nothing only specified reads as available; sketches stay marked. Reread the first screen against <the product statement> and <the why>, then the whole as <the reader who lives in the before>. Write <file>. Final message: word count, what you corrected, what you could not check.

## Fact checker

Fact-check <text> (<commit>) against the code and documents of <the repository> (<the folders>); the text it replaces is <old version>.
- First list for yourself, from the code, the variants the product comes in; then check the text: the first screen names the variants of the product's main axis (the one the product statement names first) once, and the body names every other; do not ask for more variants on the first screen. Compare your list with <the product statement> and report a difference in either direction.
- Check every command, option, path, output sketch and link.
- Trace every claim of what a mechanism does or prevents to the code or a specification, not to another text.
- For every sentence about what the product does, outside sections named after one variant, say for which variants it holds and whether the sentence or its heading says so.
- For every sentence that says why the product exists, what its author wanted or whom it is for, find the line of <the why> it rests on and that line's marker; a motive with no `[answered]`, `[relayed]` or `[record]` line behind it is a finding.
- For every sentence about what a reader would do without the product, find its row in <what it spares> and that row's source.
- Nothing only specified or proposed reads as built. Everything the old text told its readers that is still true is there or was dropped on purpose (<the notes file>).

Known open points: <list>. Do not judge tone. Final message: each finding with the quoted line, what is wrong, the source (`file:line`) and a corrected wording; separately, questions about the code itself; what you checked and found correct; what you could not check; then passages that are true but look irrelevant to the readers, each with one line on why, as suggestions.

## First reader

You are <the reader who lives in the before, as the person confirmed them: who they are, what they know, what they have never done>. Someone sent you a link. Read only <the first screen: the text before the second heading> of <file>, once, and answer in your own words, before reading on: **1** what is this; **2** is it for someone like you, and how can you tell; **3** what would you do today without it, and what would that cost you; **4** what would you do next. Note every term you did not know.

Then read on to <the first steps> and go through them without running anything: per step, will you know what to do, and will you know it worked; count the load indicators as `load-indicators.md` (<path>) says, against what you know. Do not read <the research folder> or the code. Mark each event as caused by the text (a term not explained, a step out of order, a missing line) or by the product (a question it asks, a default); only the first can be mended in the text. Final message: your four answers; the unknown terms, those of the first screen first; the indicator table for the first steps with each event and its cause; where you would have stopped reading, and why.
