# Beyond READMEs: what the benefits procedure would need for a pitch, a proposal and a paper

A proposal, not a change to the skill (uellue-bot/skills#55). Research by a sub-agent (Opus) on 2026-12-22, its final report word for word below; not reviewed by a person. The sub-agent fetched every source it cites; the session that commissioned it did not open them itself, so check a quote at its source before relying on it. Its own list of what it could not verify is at the end. The trials on real documents wait for the principal to name them.

Report: what the README procedure needs for a pitch, a proposal and a paper

Every source below was fetched on 2026-12-22 with curl or WebFetch. All quotes come from the fetched text. Nothing was written to the repository. Raw copies are in /tmp/claude-20335/-opt-werkstatt-claude-home/eda6c222-d877-4050-b81e-884a4e04d069/scratchpad/genres/ (erased with the scratchpad).

Sources
- [HC] DARPA, "Heilmeier Catechism", undated, https://www.darpa.mil/about/heilmeier-catechism
- [YC] Michael Seibel, "How to Pitch Your Company", Y Combinator blog, 2016-07-19, https://www.ycombinator.com/blog/how-to-pitch-your-company/
- [SQ] Team Sequoia, "Writing a Business Plan", Sequoia Capital, date unclear, https://www.sequoiacap.com/article/writing-a-business-plan/
- [D1] DFG form 54.01 (09/26), Proposal Preparation Instructions, Project Proposals, https://www.dfg.de/formulare/54_01/54_01_en.pdf
- [D2] DFG form 10.20 (09/26), General Guidelines for Reviews, https://www.dfg.de/formulare/10_20/10_20_en.pdf
- [D3] DFG form 10.206 (09/26), Guidelines for the Review of Research Grants, https://www.dfg.de/resource/blob/167422/10-206-en.pdf
- [D4] DFG, "Review criteria and quality assurance", https://www.dfg.de/en/research-funding/proposal-funding-process/decision-making-process/review-criteria
- [HE] European Commission, Horizon Europe application form (HE RIA and IA), V5.1, 22.01.2026, https://ec.europa.eu/info/funding-tenders/opportunities/docs/2021-2027/horizon/temp-form/af/af_he-ria-ia_en.pdf
- [N2] NSF, PAPPG NSF 24-1, Chapter II, https://www.nsf.gov/policies/pappg/24-1/ch-2-proposal-preparation
- [N3] NSF, PAPPG NSF 24-1, Chapter III, https://www.nsf.gov/policies/pappg/24-1/ch-3-proposal-processing-review. The index page https://www.nsf.gov/policies/pappg calls 24-1 the current version.
- [SS] Helmholtz Association, "Project Call – ScienceServe: Boosting Research Software at Helmholtz", 2026, https://www.helmholtz.de/assets/helmholtz_gemeinschaft/user_upload/Ausschreibungen/2026/01_ScienceServe_Call_for_Proposals_2026.pdf
- [BC] Bourne and Chalupa, "Ten Simple Rules for Getting Grants", PLoS Comput Biol 2(2):e12, 2006, https://doi.org/10.1371/journal.pcbi.0020012
- [JO] JOSS, "JOSS Paper Format" (a living page), https://joss.readthedocs.io/en/latest/paper.html
- [MK] Mensh and Kording, "Ten simple rules for structuring papers", PLoS Comput Biol 13(9):e1005619, 2017, https://doi.org/10.1371/journal.pcbi.1005619
- [NS] Nature, "How to construct a Nature summary paragraph", Nature guide to authors (September 2019), https://www.nature.com/documents/nature-summary-paragraph.pdf
- [NM] Nature Methods, content types, https://www.nature.com/nmeth/content
- [PC] PLOS Computational Biology, submission guidelines (Methods and Software Submissions), https://journals.plos.org/ploscompbiol/s/submission-guidelines

A. Pitch

1. Who reads it and what they decide. Investors decide whether to engage and whether to invest. [YC] gives the criterion: "Once I understand what you're working on it's all about making me believe that it's plausible that you can succeed", and he values "progress than genius ideas". For a research programme, DARPA uses the Heilmeier questions "to assess and think through every proposed research program" [HC].

2. What replaces the README's parts, and in what order.
- Opening: all three agree on one plain sentence. [HC]: "What are you trying to do? Articulate your objectives using absolutely no jargon." [SQ]: "define your company in a single declarative sentence." [YC]: "Start with the name of your company and what it does."
- The "before": here the guides disagree. [YC] says "There's no need to set up the problem, you can just get to the point." [SQ] puts Problem second: "How is this addressed today and what are the shortcomings to current solutions." [HC] asks second: "How is it done today, and what are the limits of current practice?"
- Claim: [HC] "What is new in your approach and why do you think it will be successful?" [SQ] "Why now?" [YC] "What's your unique insight?"
- Evidence: [YC] "What's your progress?", which he places third, before the insight.
- Ask: [YC] "There's no need to dance around the ask." [HC] makes the ask concrete: risks, "How much will it cost?", "How long will it take?" and "mid-term and final 'exams'".
- Team: [SQ] puts it late. [YC] wants only a few facts about it.

3. First reader's test. [YC] has a ready-made one, "The Email Test": "Write up a two sentence explanation of what your startup does then email it to a smart friend. Ask them to explain it back to you in different words. If they ask any clarifying questions, you need to revise your pitch." The goal of the opening is "make me interested enough to ask follow-up questions."

4. What replaces the with-and-without count. [YC] keeps a walk-through: "walking me through the user path can be an effective tactic". Otherwise the comparison is the limits of current practice [HC], the shortcomings of current solutions [SQ], and "Competition / alternatives" [SQ]. [HC] adds a forward test: "If you are successful, what difference will it make?"

5. Where the author's motive goes. [SQ] has a slot for it: "Tell the story of your founders and key team members." [YC] lets it in only as evidence: the insight comes "often [from] personal experience", but "passion doesn't help here." [HC] has no place for motive; "Who cares?" is about who benefits.

B. Research or funding proposal

1. Who reads it, what they decide, and by which criteria.
- DFG: reviewers, then the review boards, "finally by the Joint Committee" [D4]. The main criteria are "Quality of the project / Objectives and work programme / Applicants' qualifications / Work and research environment" [D2]. The review questions for research grants include "originality and the anticipated contribution to knowledge gain" and "clear working hypotheses" [D3]. The review "should not exceed two pages" [D3].
- NSF: two criteria, Intellectual Merit and Broader Impacts. Reviewers ask, among other things: "To what extent do the proposed activities suggest and explore creative, original, or potentially transformative concepts?" and "Does the plan incorporate a mechanism to assess success?" [N3].
- Horizon Europe: three criteria. Excellence: "Clarity and pertinence of the project's objectives, and the extent to which the proposed work is ambitious, and goes beyond the state of the art." Impact: "Credibility of the pathways". Implementation: "Quality and effectiveness of the work plan" [HE].
- Helmholtz ScienceServe, a call for research software: "an independent expert panel ... without oral presentations" ranks the proposals [SS]. Its seven criteria include "Scientific Relevance" with "proven demand from the research community" and "Project Soundness" [SS].

2. What replaces the README's parts, and in what order.
- DFG: "1 Starting point: State of the art and preliminary work", then "2 Objectives and work programme" [D1].
- Horizon Europe: objectives first. "1.1 Objectives and ambition" contains how the project "goes beyond the state-of-the-art"; then 1.2 Methodology, 2 Impact, 3 Implementation [HE].
- NSF: the reviewer's sequence is "what they want to do, why they want to do it, how they plan to do it, how they will know if they succeed, and what benefits could accrue" [N2].
- The disagreement: DFG opens with the "before" (the state of the art), Horizon Europe with the claim (the objectives).
- The call itself is a "before" here. [HE] assesses only "to the extent that the proposed work is within the scope of the work programme topic". [BC] Rule 3: "Respond Specifically to the Request."
- The ask is the work plan and budget. DFG: "The tasks to be performed within the work programme should correspond to the funds requested" [D1].

3. First reader's test.
- Horizon Europe abstract: it should give "a clear understanding of the objectives of the proposal, how they will be achieved, and their relevance to the Work Programme" [HE].
- NSF Project Summary: overview, intellectual merit and broader impacts; "understandable to a broad audience within the scientific domain. It should not be an abstract of the proposal" [N2].
- DFG: the state of the art "must be concise and understandable without referring to additional literature" [D1]. Note that DFG forms 54.01 and 10.20 give no rule for the proposal summary itself.
- [BC]: "not all the reviewers will be experts in your discipline."

4. What replaces the with-and-without count.
- A positioning against the state of the art. DFG: "in what areas you intend to make a unique, innovative, promising contribution" [D1].
- Horizon Europe: "illustrate the advance by referring to products and services already available on the market", and Technology Readiness Level "distinguishing the start and by the end of the project" [HE].
- ScienceServe is the closest to a counted before and after: "reviewers will assess both the current maturity level of the software and the anticipated progress achievable" [SS].
- Preliminary results: [BC] "provide some tantalizing preliminary result". Against this, DFG tells reviewers that "preliminary work specific to the project cannot necessarily be expected" at early career stages [D2].
- Success measures: "measurable and verifiable" objectives [HE]; Heilmeier's "exams" [HC].

5. Where the author's motive goes. The criteria assess the project and the applicant's qualifications, not motive [D2, D3]. DFG excludes "non-scientific criteria" [D2]. Own preliminary work and track record belong under qualifications, and DFG requires marking "whenever you are referring to your own work" [D1]. [BC] allows motive as colour: "Historical perspectives, human interest, and humor can all be used judiciously", and "Feel passionate about what you are writing". That is my inference: no funder text I read asks for personal motive.

C. Scientific paper, especially about software or a method

1. Who reads it, what they decide, and by which criteria. Editors and reviewers decide on publication, and readers decide whether to read on.
- Nature Methods Articles need "strong validation data to demonstrate performance, reproducibility, general applicability, and potential for discovering new biology" [NM].
- A PLOS Computational Biology Methods cover letter answers: "What is the major innovation in the paper, compared with the state of the art of the field? Why is the innovation substantial and relevant? What is the concrete method being put forth and what is its intended user community? How has the method been validated? How is the method being made available?" [PC].
- PLOS software must be "widely adopted, or have the promise of wide adoption", and reproducibility on deposited data is "a prerequisite for publication" [PC].
- JOSS: see the existing readme-conventions.md file. The paper itself has "750-1750 words" [JO].

2. What replaces the README's parts, and in what order. Mensh and Kording [MK] give the scheme for all of them: "context-content-conclusion". Their introduction is "progressively more specific paragraphs that culminate in a clear exposition of what is lacking", followed by what the paper does. The section orders differ by journal:
- Nature Methods: "Introduction (without heading) / Results / Discussion / Online Methods" [NM].
- PLOS software: Abstract, Introduction ("the problem addressed ... and of its novelty"), Design and Implementation, Results, then "Availability and Future Directions" [PC].
- JOSS: "Summary, Statement of need, State of the field, Software design, Research impact statement" [JO].
- Where they differ: Nature Methods puts the methods last, while PLOS and JOSS put design before results. JOSS's evidence must be "compelling and specific, not aspirational" [JO]. [MK] also notes that a news-style order "presenting the most exciting content first" serves impatient readers, and that their scheme serves patient ones.
- There is no ask. Its nearest stand-in is availability and future work [PC].

3. First reader's test.
- [MK] Rule 5: "The abstract is, for most readers, the only part of the paper that will be read." Rule 1: success means readers "can still describe the main contribution of your paper to their colleagues a year after reading it."
- Nature's template [NS]: field, background, "One sentence clearly stating the general problem", the main result with "here we show", then its meaning "in direct comparison to what was thought to be the case previously".
- JOSS: the summary is "for a non-specialist reader. Avoid jargon" [JO].

4. What replaces the with-and-without count.
- The gap [MK Rule 6] and comparison with prior knowledge [NS].
- JOSS: "a clear 'build vs. contribute' justification ... why existing alternatives are insufficient" [JO].
- Validation and benchmarking [NM, PC]. Nature Methods has an article type, Analysis, made only of "comprehensive performance comparisons of established, related methods or tools" [NM].
- Limitations go in the discussion [MK Rule 8].

5. Where the author's motive goes. No paper guide I read asks for personal motive. It is recast as the gap: the reader "must first be made to care about the problem" [MK]. For a method or software paper, the "build vs. contribute" justification [JO] and the PLOS cover letter [PC] are where the author's reasons enter, as arguments rather than history. This is my inference.

What carries over unchanged, what needs another form, what does not apply

Unchanged:
- Step 2, one sentence on what it is. Every pitch guide asks for it, and paper guides ask for the "Rule of One" [MK].
- Step 4, arguments checked against facts. Reviewers grade evidence and validation explicitly.
- Step 6, the first-reader test. [YC]'s Email Test is the same test as the procedure's.

Another form:
- Step 3, the with-and-without walk-through. It becomes a state-of-the-art positioning (gap, beyond state of the art, build vs. contribute), a before/after on a named scale (Technology Readiness Level, ScienceServe maturity), or benchmarks. A pitch can keep a short user-path walk-through [YC].
- Step 5, the outline. It comes from the funder's template or the journal's format, and the template's order binds. The reader's questions become the stated criteria: write to them section by section.
- Step 1, the author's motive. In a proposal it is translated into objectives, fit to the call and qualifications. In a paper it becomes the gap and the justification. Only a pitch has a place for the story itself [SQ], and even there [YC] rejects passion as an argument.
- The ask. Pitch: explicit. Proposal: work plan, budget and success measures. Paper: availability, at most.

Does not apply:
- The README's install-and-use section.
- A narrative of "what was feared" in a paper. No source asks for it.

Not verified
- Gopen and Swan, "The Science of Scientific Writing": the page did not load and was not read.
- The Stripe Atlas pitching guide: fetched but not read.
- Horizon Europe: who evaluates, the scoring and the thresholds were not read; only the application form was.
- The ERC criteria were not checked.
- NSF supplements 26-200 and 26-202 were not read; whether they change the merit review was not checked.
- The DFG FAQ for reviewers did not render, so the criteria come from forms 10.20 and 10.206 only.
- Other Helmholtz instruments (programme-oriented funding, investigator groups): their criteria were not read.
- Sequoia: the page metadata shows 2026-12-18, which is probably an update date. The original date is unknown.
- The Nature summary template is for Nature. Whether Nature Methods applies it was not checked.
- Microscopy journals (Ultramicroscopy, Microscopy and Microanalysis): their author and reviewer guidelines were not checked.
