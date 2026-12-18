# Established methods for the switch interview and the counted cognitive-load measure

Research of 2026-12-18. Not reviewed by a person.

## For people

- The interview we plan already exists: the jobs-to-be-done **switch interview** (Moesta, Spiek), with a **timeline** and four **forces of progress** (push, pull, anxiety, habit). Adopt its terms and its two probing questions; a four-question version, one per force plus the first thought, is our own shortening and has no published validation.
- For the load measure, the field offers three things that fit together: the **cognitive walkthrough** gives the per-step questions and the explicit user profile; the **cognitive dimensions of notations** give names for most of our counts (premature commitment, hidden dependencies, hard mental operations, error-proneness, viscosity, provisionality, progressive evaluation); **NASA-TLX** gives six subscale names, but it is by definition a self-report.
- The literature warns against having an agent put a number on perceived effort. One 2026 preprint finds agent TLX scores correlate with human scores but under-rate text tasks and rank sources of load in the opposite order to humans; one small study finds human observers also diverge from self-ratings on hard tasks. Counting observable events, as planned, avoids this; report the counts as counts, not as "TLX".
- I found no published, validated counted proxy for the cognitive load of command-line tools or of getting-started guides. "Time to first call" is an industry metric, measured in time, defined by vendors.
- What I could not verify is listed at the end.

## For agents

How to read the sources below: "fetched" means the page or PDF was opened in this session and the quoted words were read in it. PDF text was extracted with a small script, so line breaks and some spaces in quotes were normalised; nothing else was changed. "Secondary" means the claim comes from a source other than the original paper. A search snippet alone is marked as such.

---

## 1. Switch interview and forces of progress (jobs to be done)

**What it is.** A one-to-one interview with someone who recently switched to a new solution, walked through in time order to reconstruct how the decision happened. The authors' site says "We created the switch interview" and credits Bob Moesta and Chris Spiek; it says the theory "grew out of work by Clayton Christensen and Bob Moesta in the 1990s" and that Moesta and Spiek developed the four-forces model "as part of the Jobs-to-be-Done interviewing method". No year is given for the forces model.

**Forces (exact wording, the-four-forces page).**
- Push: "The push is the problem with the current situation."
- Pull: "The pull is the magnetism of the new way."
- Anxiety: "Anxiety is the fear of the unknown."
- Habit: "Habit is the comfortable inertia of what people already know and do."
- Rule: "Push + Pull > Anxiety + Habit" (then the switch happens).
- Statements to listen for, as the page gives them: "the old one finally died on me" (push), "I'd seen a friend using it" (pull), "I wasn't sure it'd be worth it" (anxiety), "I'd used the same thing for years" (habit).

**Timeline.** Stages as labelled on the site: First Thought, Passive Looking, Event 1, Active Looking, Event 2, Decision/Purchase, then consumption. The switch-interview page words it as "first thought, passive looking, an event, active looking, another event, decision, purchase". Stage descriptions on the timeline page are prose; my paraphrase: first thought is the first sense that something different may be needed and is usually earlier than people report; passive looking is casual and without urgency; event 1 turns "I should look into this" into "I need to do something about this"; active looking is shopping with trade-offs; event 2 is the last trigger, often a deadline.

**Questions (exact, from the pages fetched).**
- "When did you first start thinking about this?"
- "What happened next?" and the repeated prompt "and then what happened?"
- "Where were you?" / "Who was with you?" / "What did you do right after?"
- "what was going on before that?" (to push back to the true first thought)
- "What was going on in your life when you started thinking about this?" (struggling-moment page)
- Moesta, in the Intercom interview: "why was today the day they signed up for this product?"
- The switch-interview page warns against asking for the forces directly ("what were the forces?"): they are read out of the story afterwards.

**Related term.** The struggling moment: "the moment someone realizes: this isn't working, and I need to do something about it."

**What to adopt.** The four force names as the headings under which the interview's result is filed; "struggling moment" for what the README skill missed; the timeline's "first thought" and the backward probe; the rule of asking for events and circumstances, not for reasons or features. For an author interviewed about their own tool, "purchase" becomes "the day you started building or using it".

**How short.** The canonical question set is in a gated cheat sheet and a paid course; I did not open them. The site states no interview length and no number of interviews. A short version (first thought, what you did before, what finally made you act, what nearly stopped you, what you still do the old way) is our construction: each force and the first thought get one question, but no source validates that length.

**Limits.** The method is practitioner knowledge published by its proponents; I found no peer-reviewed validation. It relies on recall, and the site itself says people report a first thought that is later than the true one. It was designed for buyers; applying it to the author of the tool (who is both the customer and the supplier) is our adaptation. The forces describe one person's decision, not a market.

**Sources (all fetched).**
- https://jobstobedone.org/switch-interview/
- https://jobstobedone.org/the-four-forces/
- https://jobstobedone.org/the-timeline/
- https://jobstobedone.org/the-struggling-moment/
- https://jobstobedone.org/ and https://jobstobedone.org/learn/ (credits, one-line definitions)
- https://www.intercom.com/blog/podcasts/bob-moesta-on-unpacking-customer-motivations-with-jobs-to-be-done (Moesta's own words; its introduction says he pioneered the framework "in the mid 90's" with Christensen)

---

## 2. NASA-TLX

**What it is.** A multi-dimensional subjective workload rating by the person who did the task, developed at NASA Ames (Hart and Staveland, 1988). The manual: "an overall workload score based on a weighted average of ratings on six subscales: Mental Demands, Physical Demands, Temporal Demands, Own Performance, Effort, and Frustration." It adds: "Three dimensions relate to the demands imposed on the subject (Mental, Physical, and Temporal Demands) and three to the interaction of a subject with the task (Effort, Frustration, and Performance)."

**Subscale definitions (exact, manual v1.0, Appendix A; the PDF is a scan, OCR errors corrected by me in obvious places).**
- Mental Demand (Low/High): "How much mental and perceptual activity was required (e.g., thinking, deciding, calculating, remembering, looking, searching, etc.)? Was the task easy or demanding, simple or complex, exacting or forgiving?"
- Physical Demand (Low/High): "How much physical activity was required (e.g., pushing, pulling, turning, controlling, activating, etc.)? Was the task easy or demanding, slow or brisk, slack or strenuous, restful or laborious?"
- Temporal Demand (Low/High): "How much time pressure did you feel due to the rate or pace at which the tasks or task elements occurred? Was the pace slow and leisurely or rapid and frantic?"
- Performance (good/poor): "How successful do you think you were in accomplishing the goals of the task set by the experimenter (or yourself)? How satisfied were you with your performance in accomplishing these goals?"
- Effort (Low/High): "How hard did you have to work (mentally and physically) to accomplish your level of performance?"
- Frustration Level (Low/High): "How insecure, discouraged, irritated, stressed and annoyed versus secure, gratified, content, relaxed and complacent did you feel during the task?"

**Scale and weighting.** Each subscale is marked on a line with 21 gradations (reported as 0 to 100 in steps of 5; this range is from Wikipedia, secondary). The weighted score uses 15 pairwise comparisons of the subscales per task type.

**Raw TLX.** Hart (2006), exact: "The former has been referred to as Raw TLX (RTLX) and has gained some popularity because it is simpler to apply; the ratings are simply averaged or added to create an estimate of overall workload. In the 29 studies in which RTLX was compared to the original version, it was found to be either more sensitive (Hendy, Hamilton, & Landry, 1993), less sensitive (Liu & Wickens, 1994), or equally sensitive (Byers, Bittner, Hill, 1989), so it seems you can take your pick." She also names analysing the subscales one by one as common, and their "diagnostic value" as a strength.

**Observer instead of participant.**
- Neither the manual nor Hart (2006) contains the word "observer" in the text I extracted; the instrument is defined for the operator.
- Hale and Long (2017), HFES proceedings, pp. 1486-1487, tested it directly with pairs who rated each other. Abstract, exact: "Significant differences in rating were found for the high difficulty but not the low difficulty task, with the medium difficulty task in between." So observers matched self-ratings only where the task was easy. Abstract only (via Crossref); a two-page paper, sample size not seen.

**LLM instead of participant.**
- Kuo, Cai, Morris and Terry, "Synthetic TLX: Forecasting Human Workload Using Agent Simulation" (arXiv 2609.12273, September 2026, preprint). 162 human participants over three tasks (email drafting, website navigation, conversation with an agent), each in a baseline, an "intrinsic" and an "extraneous" load condition, Raw TLX; agents on Gemini 3.1 Pro with four prompting strategies (AI or human persona, crossed with observing or actively simulating the task).
- Findings, exact: "agent estimates align with human scores particularly when prompted with a human persona and active task simulation. However, agents and humans diverge in the sources of workload they are sensitive to."
- Details that matter to us: alignment is a Pearson correlation over 54 group means per task, not per person (the coefficient values were lost in my text extraction; not verified). Both humans and agents rated the harder conditions above baseline, but between the intrinsic and the extraneous condition "the direction of the difference ... reverses between humans and agents" in two of three tasks. For the text-based tasks "the agents consistently underestimate human workload across all conditions, regardless of the prompting strategy." The agents "overlooked the interface friction of having item titles appear only on hover". The authors' advice: use an agent "as diagnostic support rather than an exhaustive audit". The inversion was replicated for one task with Claude Opus 5 and GPT 5.5.
- Other work that the search turned up but I did not open (snippets only, not verified): WELLA, arXiv 2502.00022, a fine-tuned model estimating operator workload; a PHM Society paper predicting TLX from features of real users in mixed reality.

**What to adopt.** The six subscale names as a checklist of where load comes from, of which Mental Demand, Effort and Frustration are the ones a hallway test of a command-line tool can speak to; the manual's own list under Mental Demand ("thinking, deciding, calculating, remembering, looking, searching") maps one to one onto our counts and is a citable justification for them. The Raw variant, if a person ever rates.

**Limits.** It measures perceived workload after the fact; ratings are relative within a study, and Hart (2006) names context effects (ratings of one task depend on the tasks rated beside it). An agent's "TLX" is not NASA-TLX: say "counted load indicators" and keep the TLX name for human self-ratings.

**Sources.**
- Manual v1.0 (fetched, scan): https://ntrs.nasa.gov/api/citations/20000021487/downloads/20000021487.pdf
- Hart, S. G. (2006), "NASA-Task Load Index (NASA-TLX); 20 Years Later" (fetched from the Internet Archive, because NASA's host timed out): https://web.archive.org/web/2023/https://humansystems.arc.nasa.gov/groups/tlx/downloads/HFES_2006_Paper.pdf ; original location https://humansystems.arc.nasa.gov/publications/HFES_2006_Paper.pdf (not reachable)
- Hale and Long (2017), abstract via Crossref (fetched): https://api.crossref.org/works/10.1177/1541931213601856
- Synthetic TLX (fetched, HTML full text): https://arxiv.org/html/2609.12273v1 ; abstract https://arxiv.org/abs/2609.12273
- Overview, secondary (fetched): https://en.wikipedia.org/wiki/NASA-TLX

---

## 3. Cognitive walkthrough and the streamlined variant

**What it is.** An inspection method without users: evaluators take one task and its correct sequence of actions and ask, for each action, whether a first-time user would plausibly take it. It originated with Lewis, Polson, Wharton and Rieman (1990) for "walk-up-and-use" interfaces; the practitioner's guide is Wharton, Rieman, Lewis and Polson (1994).

**Inputs (Lewis and Rieman's textbook, chapter 4; my summary of their four items).** A description or prototype of the interface; a task description; a complete written list of the correct actions, made before the walkthrough; a statement of who the users are and what experience they bring.

**Questions per step (exact, Lewis and Rieman).**
- "Will users be trying to produce whatever effect the action has?"
- "Will users see the control (button, menu, switch, etc.) for the action?"
- "Once users find the control, will they recognize that it produces the effect they want?"
- "After the action is taken, will users understand the feedback they get, so they can go on to the next action with confidence?"

Wharton et al. (1994, p. 106), as quoted by the Usability Body of Knowledge (secondary): "Will the user try to achieve the right effect?" / "Will the user notice that the correct action is available?" / "Will the user associate the correct action with the effect that the user is trying to achieve?" / "If the correct action is performed, will the user see that progress is being made toward the solution of the task?"

**Streamlined variant.** Spencer (2000), CHI 2000, pp. 353-359, cut it to two questions, quoted by the same secondary source:
- "Will the user know what to do at this step?"
- "If the user does the right thing, will she know that she did the right thing and is making progress toward the goal?"
Ground rules (Wikipedia, secondary): no designing, no defending a design, no debating cognitive theory, the usability specialist leads.

**What it assumes about the user.** A stated user profile; first use without training; a user who has the task's goal and explores guided by the interface's prompts and feedback. The evaluator judges whether a "credible story" can be told for each action. It evaluates the given correct sequence only: an evaluator who explores to find the actions is, by the authors' words in paraphrase, not doing the walkthrough.

**What to adopt.** Spencer's two questions as the per-step record of the hallway test: a "no" to the first is a missing default or a missing prior concept, a "no" to the second is missing feedback. The written user profile as a required input, which is where "concepts one must know beforehand" belong: a concept counts only if the profile does not already hold it. Note the difference: our hallway test lets the agent explore from the documentation, which the walkthrough excludes; the two are complementary, and the kaizen walk-through skill is the nearer relative of this method.

**Limits (Lewis and Rieman; Usability BoK).** "a tool for developing the interface, not for validating it"; it "does not test real users on the system"; no estimate of frequency or severity; results depend on the evaluators; each task is judged alone, so inconsistencies across tasks are missed; the streamlined variant has little published validation.

**Sources.**
- Lewis and Rieman, Task-Centered User Interface Design, chapter 4 (fetched, the authors' own text): https://hcibib.org/tcuid/chap-4.html
- Usability Body of Knowledge (fetched, secondary): http://usabilitybok.org/print/cognitive-walkthrough/
- Wikipedia (fetched, secondary, for references and ground rules): https://en.wikipedia.org/wiki/Cognitive_walkthrough
- Spencer (2000), doi:10.1145/332040.332456, and Wharton et al. (1994): originals not opened (ACM returned 403; the 1994 chapter is in a book).

---

## 4. Cognitive dimensions of notations

**What it is.** A vocabulary for the usability of notations and the tools used to edit them, begun by T. R. G. Green (1989) and set out by Green and Petre (1996); the tutorial is Green and Blackwell (1998), the reference chapter Blackwell and Green (2003, in Carroll's HCI Models, Theories and Frameworks). The authors insist it is not a scoring method: "Cognitive dimensions are 'discussion tools'. They give names to concepts that their users may only have half-formulated".

**The dimensions (exact one-line definitions, Blackwell and Green chapter, draft 4-3).**
- "Viscosity: resistance to change." With "repetition viscosity, many actions of the same type" and "knock-on viscosity, where further actions are required to restore consistency."
- "Visibility: ability to view components easily."
- "Premature commitment: constraints on the order of doing things."
- "Hidden dependencies: important links between entities are not visible."
- "Role-expressiveness: the purpose of an entity is readily inferred."
- "Error-proneness: the notation invites mistakes and the system gives little protection."
- "Abstraction: types and availability of abstraction mechanisms."
- "Secondary notation: extra information in means other than formal syntax."
- "Closeness of mapping: closeness of representation to domain."
- "Consistency: similar semantics are expressed in similar syntactic forms."
- "Diffuseness: verbosity of language."
- "Hard mental operations: high demand on cognitive resources." With: "making inordinate demands on working memory, or requiring deeply nested goal structures."
- "Provisionality: degree of commitment to actions or marks."
- "Progressive evaluation: work-to-date can be checked at any time."

That is fourteen. The tutorial treats six in depth and adds "juxtaposability" to visibility; a search snippet says the 1996 paper listed thirteen (not verified against the paper).

**Activities.** A dimension is good or bad only for an activity. The tutorial's four: incrementation, transcription, modification, exploratory design. A first use of a command-line tool following a README is mostly transcription and incrementation; editing a configuration later is modification, where the tutorial rates hidden dependencies "harmful".

**Which apply to command-line tools and configuration files.** No published analysis of command-line tools or configuration files with this framework turned up in my search; the mapping below is my own reading of the definitions.

| Our planned count | Dimension | Reading for a CLI or configuration file |
|---|---|---|
| decisions with no default | premature commitment | a choice forced before the user can know its consequences (the chapter's example: "being forced to declare identifiers too soon") |
| things to remember across steps | hard mental operations; visibility and juxtaposability | a value from step 2 needed in step 5 that the tool does not show again |
| concepts one must know beforehand | closeness of mapping; abstraction ("Systems that allow many abstractions are potentially difficult to learn") | terms of the tool that are not terms of the user's task |
| lookups in documentation | role-expressiveness; visibility; consistency | the purpose of a flag or key cannot be inferred from its name or from `--help` |
| error recoveries | error-proneness; progressive evaluation | the notation invites the slip, and nothing lets the user check before running |
| irreversible steps | provisionality; premature commitment | no dry run, no undo |
| settings that affect each other | hidden dependencies | a key in one file, an environment variable, a flag: the link is not visible at either end |
| effort to change one's mind later | viscosity (repetition, knock-on) | one change of name needs edits in several places |

**Adaptation for developers.** Clarke (Microsoft) rewrote the dimensions for API usability: Abstraction Level, Learning Style, Working Framework, Work-Step Unit, Progressive Evaluation, Premature Commitment, Penetrability, API Elaboration, API Viscosity, Consistency, Role Expressiveness, Domain Correspondence. Two of his ideas transfer: describing each observed problem in terms of the dimensions, and a profile per persona that states the "ideal 'measurement' of each dimension for that persona", so that the same tool is judged differently for different users. "Working Framework" (how much one must keep in mind) and "Work-Step Unit" (how much is done per step) are close to two of our counts; his position paper gives only the names, the definitions are in his blog series, which I did not open.

**What to adopt.** The dimension names as the labels of our counts, with the authors' one-line definitions, instead of new terms; the rule that each finding names its dimension; the activity types to say which kind of use was tested.

**Limits.** Not a metric: the framework gives no numbers and no thresholds, and the authors say "no proper analysis of trade-offs exists"; improving one dimension usually worsens another (abstractions lower viscosity and raise hidden dependencies). The dimensions describe the notation and its environment, not the documentation around it. Counting occurrences per dimension is our addition.

**Sources (fetched, PDFs read as extracted text).**
- Green and Blackwell (1998), tutorial: https://www.cl.cam.ac.uk/~afb21/CognitiveDimensions/CDtutorial.pdf
- Blackwell and Green, "Notational Systems – the Cognitive Dimensions of Notations framework", draft 4-3: https://www.cl.cam.ac.uk/~afb21/publications/CarrollChapter.pdf
- Clarke, "Describing and Measuring API Usability with the Cognitive Dimensions" (2005 workshop position paper): https://www.cl.cam.ac.uk/~afb21/CognitiveDimensions/workshop2005/Clarke_position_paper.pdf
- Green and Petre (1996), J. Visual Languages and Computing 7, 131-174: cited by all three, not opened.

---

## 5. Brief checks

### Keystroke-Level Model and GOMS

Card, Moran and Newell (1980) predict the time an expert needs for a routine task by listing operators and adding their times: K keystroke, P point, H home hands, D draw, M mental preparation (1.35 s), R system response. Rules say where an M is placed (before each command, not inside an argument string that forms one unit). It is the classic precedent for counting instead of asking. Its limits rule it out as our measure: expert users, error-free execution, routine tasks, execution time only, no learning; the M operator lumps all thinking into one constant. What transfers is the idea of an operator list with placement rules: our counts need the same, a written rule for when a "decision" or a "lookup" is counted, so that two runs count alike.
Source (fetched, secondary): https://en.wikipedia.org/wiki/Keystroke-level_model . Original, Communications of the ACM 23(7), 396-410, doi:10.1145/358886.358895: not opened. The wider GOMS family (John and Kieras) was not looked up.

### Counted proxies for developer tools and documentation

- "Time to first call" (also "time to first hello world"): an industry metric. Postman's definition, exact: "the time taken between a new user generating their auth credentials to making their first successful call to your API." Start and end points differ between vendors (sign-up, landing on the documentation, credentials). It is elapsed time measured by telemetry, not a count, and has no academic validation that I found. An agent's wall-clock time is not a human's, so only the definition of the end point ("first successful call", our "first useful result") transfers. Source (fetched): https://blog.postman.com/how-to-craft-a-great-measurable-developer-experience-for-your-apis/ (Ankit Sobti, 1 March 2024). Targets such as "under 5 minutes" appeared in search snippets from vendor pages only: not verified.
- Salerno, Treude and Thongtanunam (arXiv 2404.14637) observed 24 sessions of novices installing development tools; the main obstacles in the abstract: "unclear documentation, such as installation instructions" and "inadequate feedback during the installation process"; participants turned to "non-official documentation". This supports counting lookups outside the official documentation and steps without feedback. Abstract only. Source (fetched): https://arxiv.org/abs/2404.14637
- Cognitive load theory (Sweller 1988; Chandler and Sweller 1991) supplies the split the Synthetic TLX paper uses: intrinsic load (inherent in the task) against extraneous load (caused by presentation). It fits our reports: a count is only a finding where the load is extraneous. Its own literature says measures of the load types disagree (DeLeeuw and Mayer 2008). Source (fetched, secondary): https://en.wikipedia.org/wiki/Cognitive_load ; originals not opened.
- I found no published measure that counts steps or concepts in getting-started guides and relates the count to human effort.

### Can LLMs predict human-perceived effort or usability problems?

- For: Zhong, McDonald and Hsieh (arXiv 2507.02306, preprint): a multimodal-LLM heuristic evaluation found "73% and 77% of usability issues" in two apps against "57% and 63%" for five experienced evaluators; it "struggled with recognizing some UI components and design conventions" and with violations across screens. Abstract only. https://arxiv.org/abs/2507.02306
- Against: Guerino et al. (INTERACT 2025; arXiv 2506.16345): "only 21.2% of the issues identified by human experts were also identified by GPT-4o", "despite it found 27 new issues". Abstract only. https://arxiv.org/abs/2506.16345
- Mixed, on effort: Synthetic TLX, section 2 above: correlation of means, underestimation on text tasks, reversed ranking of intrinsic against extraneous load, friction overlooked.
- Both heuristic-evaluation studies compare an LLM with expert inspectors, not with observed users, and concern graphical interfaces; neither covers command-line tools. UXAgent (arXiv 2504.09407), an agent-based simulation of usability tests, appeared in search snippets, where its authors are quoted as noting that agents take "the most optimized path with the least action steps" while humans do not: not opened, not verified.

---

## What fits our plan

**(a) The interview with the author.**
- Call it a switch interview and file its result under the four forces: push (what was wrong with the old way), pull (what the new way promised), anxiety (what nearly stopped the switch, and what would stop a reader), habit (what kept, and still keeps, the old way in use). Add "struggling moment" and "first thought" from the same source.
- Ask for the story in time order and for circumstances, with the source's wording: "When did you first start thinking about this?", "what was going on before that?", "and then what happened?". Do not ask "why is the tool better" or for the forces by name: the method's own warning matches our failure, a text argued from features.
- For a README, anxiety and habit are the forces a feature list never covers; the source calls anxiety the one you "can't feature your way past".
- Say in the skill that the short form is our shortening, and that the author is recalling: probe once behind the first answer.

**(b) The counted measure.**
- Name it by what it is, for example "load indicators (counted)", and state that it is not NASA-TLX. Cite the manual's Mental Demand wording ("thinking, deciding, calculating, remembering, looking, searching") as the reason these events are counted.
- Label each count with its cognitive dimension (table in section 4) and keep the authors' definitions. Add two counts the dimensions suggest and we had not listed: hidden dependencies, and steps without a way to check progress (progressive evaluation).
- Record per step Spencer's two questions, and require a written user profile before the run; "concepts one must know beforehand" is only countable against that profile.
- Write counting rules as the Keystroke-Level Model does for its M operator, so that counts are repeatable; report them per task and per step, never summed into one score: the dimensions trade off against each other, and no source supports weights.
- Mark each counted item as intrinsic to the task or extraneous (caused by the tool or its text); only the second is a finding.

**What the literature warns about.**
- An agent's estimate of felt effort is unreliable in exactly the direction that matters to us: text-based tasks are under-rated and small frictions are overlooked. Do not ask the agent for a rating; if one is wanted, a human gives it.
- Agents take the short path; a human wanders. Counts from an agent run are a lower bound, and lookups in particular will be under-counted when the agent already knows the tool's domain from training. The profile should say what the agent must pretend not to know, and the report should say that this pretence is weak.
- Inspection methods find different problems than tests with users, give no severity or frequency, and are meant for improving a design, not for declaring it good.
- Cognitive dimensions and the forces are vocabularies, not validated scales. Any number we attach is ours and should be presented as such.
- The evidence on LLMs is a handful of preprints and abstracts from 2025 and 2026, on graphical interfaces, with contradictory results; nothing on command-line tools.

## Not verified

- Spencer (2000): the original paper (ACM, 403). The two questions and the page numbers come from the Usability Body of Knowledge and Wikipedia.
- Wharton, Rieman, Lewis and Polson (1994) and Lewis et al. (1990): originals not opened; the 1994 questions are quoted from the Usability Body of Knowledge.
- Hart and Staveland (1988): original chapter not opened; definitions are from the NASA manual. NASA's own TLX pages were unreachable; Hart (2006) was read in an Internet Archive copy.
- The 0-100 range in steps of 5 and the description of the weighting: Wikipedia only.
- Hale and Long (2017): abstract only; design details and sample size unknown.
- Synthetic TLX: the correlation and error values (lost in extraction), the limitations section as a whole; it is a preprint, and I did not check for a peer-reviewed version.
- Zhong et al., Guerino et al., Salerno et al.: abstracts only. WELLA, the PHM Society paper, UXAgent, Steinmacher et al. (2015): search snippets only.
- Green and Petre (1996) and Green (1989): not opened; whether the 1996 paper lists thirteen or fourteen dimensions.
- Clarke's definitions of his twelve dimensions (only the names were in the paper fetched).
- Card, Moran and Newell (1980): original not opened; operator times and limits are from Wikipedia. GOMS beyond the Keystroke-Level Model was not looked up.
- Sweller (1988), Chandler and Sweller (1991), DeLeeuw and Mayer (2008): cited from Wikipedia.
- The canonical switch-interview question set (gated cheat sheet, paid course), any recommended interview length or number of interviews, the year the forces model was first published, and the books by Christensen and by Moesta: not opened.
- Benchmarks for "time to first hello world" (for example "under 5 minutes", "under 30 minutes"): vendor pages seen in search snippets only.
- Whether any published work applies cognitive dimensions to command-line tools or configuration files: one search found none; that is not proof of absence.
