Research of 2026-12-18. Not reviewed by a person.

# README conventions: structure, first screen, length, statement of need

## For people

**What the sources agree on.** A README is read top to bottom by someone deciding whether to stay. The sources put the same things first, in nearly the same order: the name, one sentence on what it is, why it exists and for whom (the problem, the audience, the relation to alternatives), then one small example of use, then installation, then links to everything else. Reference material (API, configuration, several tutorials, long installation variants) belongs in separate documentation that the README links to.

**What this means for the drafter's brief.**

- The opening must state the problem the tool solves, for whom, and how it relates to what the reader would use otherwise. JOSS, pyOpenSci, Write the Docs, GitHub, 18F, The Turing Way and Make a README all ask for this; the empirical study by Prana et al. found that it is what READMEs most often lack (a "Why" section in 25.7% of files, against 97.0% for "What").
- Order by how fast the reader can decide to leave ("cognitive funneling", Art of README; "less detailed to more detailed", perlmodstyle).
- Keep it short and split when it grows: GitHub, Art of README, pyOpenSci, Write the Docs and Google say so in plain words. Make a README is the one dissent ("too long is better than too short"), and even it says to move content to other documentation instead of cutting it.
- No source I read prescribes a number of lines or words for a README. The only hard numbers are Standard Readme's (short description under 120 characters; table of contents required from 100 lines) and pyOpenSci's (description of 1 to 3 sentences, or 2 to 4 in its checklist).
- The popularity studies are correlational and say that popular repositories have longer, more structured READMEs; they do not test what a first-time visitor needs and do not support "longer is better" as a rule.

**Limits.** Art of README was read from a Web Archive snapshot (the live repository URL returned 404 to my fetch). Diátaxis does not mention READMEs; the mapping in section 1.5 is my inference. No dedicated README guide of the Software Sustainability Institute was found. Details in section (e).

The fetched copies of all pages and papers are in `/tmp/claude-20335/-opt-werkstatt-claude-home/eda6c222-d877-4050-b81e-884a4e04d069/scratchpad/readme-src/` (erased with the scratchpad).

---

## For agents: the detail

All quotes below were copied from the fetched text (curl, then HTML stripped or `pdftotext`), not from a model's summary of the page. "Fetched" names the URL that returned the text.

### 1. Conventions and specifications

#### 1.1 Standard Readme (Richard Litt), `spec.md`

Fetched: https://raw.githubusercontent.com/RichardLitt/standard-readme/main/spec.md

A lintable specification, "designed for open source libraries". It fixes the order: "Sections must appear in order given below. Optional sections may be omitted." The order is: Title, Banner, Badges, Short Description, Long Description, Table of Contents, Security, Background, Install, Usage, Extra Sections, API, Maintainers, Thanks, Contributing, License. Required are Title, Short Description, Table of Contents (see below), Install, Usage, Contributing, License.

Key rules, quoted:

- Short Description: "Must be less than 120 characters." "Must be on its own line." "Must not have its own title."
- Long Description (optional): "Cover the main reasons for building the repository." "If too long, consider moving to the [Background](#background) section."
- Table of Contents: "**Status:** Required; optional for READMEs shorter than 100 lines."
- Background (optional): "Cover motivation." "Cover abstract dependencies." "Cover intellectual provenance: A `See Also` section is also fitting."
- API: "If using an external API generator (like go-doc, js-doc, or so on), point to an external `API.md` file. This can be the only item in the section, if present."
- License: "Must be last section."

It quotes perlmodstyle on the first screen (see 3.1). Note that motivation has two places: briefly in the Long Description before the table of contents, at length in Background, which stands before Install.

#### 1.2 Make a README (Danny Guo), makeareadme.com

Fetched: https://www.makeareadme.com/

A template plus "Suggestions for a good README". The template's order is: name, one-sentence description, Installation, Usage, Contributing, License. The suggestion list adds Badges, Visuals, Support, Roadmap, Authors and acknowledgment, Project status. It denies that there is a standard: "Not all of the suggestions here will make sense for every project, so it's really up to the developers what information should be included in the README."

Key rules, quoted:

- Description: "Let people know what your project can do specifically. Provide context and add a link to any reference visitors might be unfamiliar with. A list of Features or a Background subsection can also be added here. If there are alternatives to your project, this is a good place to list differentiating factors."
- Usage: "It's helpful to have inline the smallest example of usage that you can demonstrate, while providing links to more sophisticated examples if they are too long to reasonably include in the README."
- Length: "Also keep in mind that while a README can be too long and detailed, too long is better than too short. If you think your README is too long, consider utilizing another form of documentation rather than cutting out information."
- Project status: "If you have run out of energy or time for your project, put a note at the top of the README saying that development has slowed down or stopped completely."

Note for the brief: this source's description rule starts with "what your project can do", which is the opening the brief wants to avoid; its sentence on alternatives is the part that supports the brief.

#### 1.3 Art of README (Kira, @hackergrrl)

Fetched: https://web.archive.org/web/20260614151030/https://github.com/hackergrrl/art-of-readme (Web Archive snapshot of the repository page; `https://github.com/hackergrrl/art-of-readme` and its raw README returned 404 to my fetch on 2026-12-18).

An essay written for Node modules ("Despite being focused on Node, the author contends that its lessons apply equally well to other programming ecosystems"). It gives the reader's job, an order of "key elements", and the reason for the order.

Key rules, quoted:

- The job: "A README is a module consumer's first -- and maybe only -- look into your creation. The consumer wants a module to fulfill their need, so you must explain exactly what need your module fills, and how effectively it does so." Then: "tell them what it is (with context)", "show them what it looks like in action", "show them how they use it", "tell them any other relevant details".
- Brevity: "The ideal README is as short as it can be without being any shorter. Detailed documentation is good -- make separate pages for it! -- but keep your README succinct."
- Order of key elements: Name, One-liner, Usage, API, Installation, License. On Installation: "if I've read this far down, then I'm sold on trying out the module."
- Cognitive funneling: "The ordering presented here is lovingly referred to as "cognitive funneling," and can be imagined as a funnel held upright, where the widest end contains the broadest more pertinent details, and moving deeper down into the funnel presents more specific details that are pertinent for only a reader who is interested enough in your work to have reached that deeply in the document. Finally, the bottom can be reserved for details only for those intrigued by the deeper context of the work (background, credits, biblio, etc.)."
- The principle behind the order: "the ordering of these key elements should be decided by how quickly they let someone 'short circuit' and bail on your module." And: "your job [...] isn't to "sell" people on your work. It's to let them evaluate what your creation does as objectively as possible, and decide whether it meets their needs or not".
- Background and alternatives: "Consider including a Background section if your module depends on important but not widely known abstractions or other ecosystems. [...] This is also a great place to explain the module's motivation if similar modules already exist on npm."
- Checklist (in its order): "One-liner explaining the purpose of the module", "Necessary background context & links", "Potentially unfamiliar terms link to informative sources", "Clear, runnable example of usage", "Installation instructions", "Extensive API documentation", "Performs cognitive funneling", "Caveats and limitations mentioned up-front", "Doesn't rely on images to relay critical information", "License".
- Badges: "Be judicious in your use of badges. [...] They add visual noise to your README".

#### 1.4 GitHub's documentation, "About the repository README file"

Fetched: https://docs.github.com/en/repositories/managing-your-repositorys-settings-and-features/customizing-your-repository/about-readmes

Describes, does not specify. The page's lead: "You can add a README file to your repository to tell other people why your project is useful, what they can do with your project, and how they can use it." The list: "README files typically include information on: What the project does / Why the project is useful / How users can get started with the project / Where users can get help with your project / Who maintains and contributes to the project".

On length and splitting: "A README should only contain information necessary for developers to get started using and contributing to your project. Longer documentation is best suited for wikis." Technical limit: "any content beyond 500 KiB will be truncated." GitHub generates a table of contents itself ("Outline" menu), which weakens the case for a hand-written one on GitHub.

GitHub's Open Source Guides ("Starting an Open Source Project", fetched https://opensource.guide/starting-a-project/) repeat the list as questions: "What does this project do? / Why is this project useful? / How do I get started? / Where can I get more help, if I need it?" and add: "READMEs do more than explain how to use your project. They also explain why your project matters, and what your users can do with it." Also: "If you don't want to accept contributions, or your project is not yet ready for production, write this information down."

#### 1.5 Diátaxis (Daniele Procida)

Fetched: https://diataxis.fr/start-here/ , https://diataxis.fr/ , https://diataxis.fr/map/ , https://diataxis.fr/searchindex.js

Diátaxis does not mention READMEs: the site's search index holds no occurrence of "readme". It defines four kinds of documentation "that respond to four different needs": "tutorials, how-to guides, reference and explanation", and warns: "Crossing or blurring the boundaries described in the map is at the heart of a vast number of problems in documentation."

The following mapping of README parts is my inference from its definitions, not a statement of the source:

- Why the tool exists, what the reader would do without it, comparison with alternatives: explanation ("Explanatory guides provide context and background. [...] helps answer the question why?").
- Quick start: closest to a tutorial ("the user does something, under the guidance of an instructor"), in the smallest form.
- Installation and "how to do X" recipes: how-to guides ("addresses a real-world goal or problem, by providing practical directions").
- API, command-line options, configuration tables: reference ("accurate, complete, reliable information, free of distraction and interpretation").

What Diátaxis does support directly is the rule for keeping the practical parts free of long explanation: "give the learner the most minimal explanation ("Here, we use HTTPS because it's safer") and then link to an in-depth article [...] for when the user is ready for it." Read with the mapping above, a README is a landing page that holds a little of each kind and links to the rest; a README that carries full reference is the mixing that Diátaxis names as a cause of problems.

#### 1.6 Write the Docs, "How to write software documentation" (the beginner's guide)

Fetched: https://www.writethedocs.org/guide/writing/beginners-guide-to-docs/

Gives the reasons people do not use a project and a README template. "Good documentation solves a few common reasons people won't use your code: They don't know why your project exists or how it meets their needs. / They can't find how to install your code. / They can't see how to use your code." The section "Show what problem your code solves" says: "clearly state what your project does and why."

The order of its content sections: problem solved, small code example, link to code and issue tracker, support, how to contribute, installation, license. The README template's order: name, one sentence of the form "$project solves the problem of ...", a code example, Features, Installation, Contribute, Support, License. On installation: "Keep your install instructions to a couple of lines for the basic case. Link to a page with more information and any caveats." On scope: "Give users the information they need, but not too much." On the README: "Your project's README is often the first time users interact with your project."

#### 1.7 Google's documentation guide, "READMEs"

Fetched: https://google.github.io/styleguide/docguide/READMEs.html (this is the Markdown documentation guide in `google/styleguide`; I did not fetch a README page of the separate "Google developer documentation style guide" at developers.google.com and cannot say whether it has one).

A short page about READMEs of code directories. "A README is a short summary of the contents of a directory." "README files provide critical information for people browsing your code, especially first-time users." Minimum: "At a minimum, your `README.md` file should contain a link to your user- and/or team-facing documentation." Every package-level README "should include or point to": "What is in this package or library and what's it used for." "Points of contact." "Status of whether this package or library is deprecated, or not for general release, etc." "How to use the package or library. Examples include sample code, copyable `bazel` commands, etc." "Links to relevant documentation". The words "include or point to" make the README an index where fuller documentation exists.

#### 1.8 18F Open Source Guide, "Making READMEs readable"

Fetched: https://raw.githubusercontent.com/18F/open-source-guide/18f-pages/pages/making-readmes-readable.md

Defines the README as "a document that is intended to explain, at first glance, what a project does and how to install or test the code." Recommends sections in this order: a description of what the project is for; instructions for how to develop, use and test the code; how people can help; licensing; contact. The description "should answer a short list of basic questions": "**What is this repo or project?** (You can reuse the repo description you used earlier because this section doesn't have to be long.) / **How does it work?** / **Who will use this repo or project?** / **What is the goal of this project?**" Its example adds a fifth question, "How can your organization benefit from using Midas?". It recommends "separating the sections for using a project versus developing for it" and testing the instructions on someone who has never set the project up. Overflow: "Any other information that you'd like to share with users can go in the Wiki section of your repository."

#### 1.9 Research software

**JOSS, review criteria.** Fetched: https://joss.readthedocs.io/en/latest/review_criteria.html . Under "Documentation": "There should be sufficient documentation for you, the reviewer to understand the core functionality of the software under review. A high-level overview of this documentation should be included in a `README` file (or equivalent). There should be:" followed by "A statement of need", "Installation instructions", "Example usage", "API documentation", "Community guidelines". The documentation's statement of need: "The authors should clearly state what problems the software is designed to solve, who the target audience is, and its relation to other work." Example usage: "The authors should include examples of how to use the software (ideally to solve real-world analysis problems)." More under section 4.

**JOSS, paper format.** Fetched: https://joss.readthedocs.io/en/latest/paper.html . The paper keeps need and reference apart: "software documentation such as API (Application Programming Interface) functionality should not be in the paper and instead should be outlined in the software documentation."

**The Turing Way, "Landing Page - README File".** Fetched: https://book.the-turing-way.org/project-design/pd-overview/project-repo/project-repo-readme . "your README file should cover: What you are doing, for whom, and why. / What makes your project special and exciting. / How to get started. / Where to find key resources." On load: "provides all the useful information without overwhelming your contributors." It passes on three lessons and attributes them to Hao Ye's workshop (Zenodo, DOI 10.5281/ZENODO.4647391 as printed on the page; the workshop material itself not fetched): "Know your users and what they need / Get users doing powerful things quickly / Watch out for jargon!" Its own README is described as: name, badges, "One sentence each providing project vision, goal and target audience", table of contents, then sections.

**pyOpenSci Python Package Guide, "README File Guidelines and Resources".** Fetched: https://www.pyopensci.org/python-package-guide/documentation/repository-files/readme-file-best-practices.html . An ordered list ("listed from top to bottom"): package name; badges; short description; installation instructions; additional setup; brief demonstration; descriptive links to documentation and tutorials; community section; citation. Description: "At the top of your README file you should have a short, easy-to-understand, 1-3 sentence description of what your package does. [...] The language in this description should use less technical terms so that a variety of users with varying scientific (and development) backgrounds can understand it." Ecosystem: "it's useful to let users know how your package fits within the broader scientific Python package ecosystem. If there are other similar packages or complementary package mentions them here in 1-2 sentences." Its checklist says "Easy-to-understand explanation (2-4 sentences) of what your tool does" and "Context for how the tool fits into the broader ecosystem". Splitting: see section 3. An editor asks for a revision before review if the README does not meet the checklist.

**Lee, "Ten simple rules for documenting scientific software".** PLOS Computational Biology, 20 December 2018, DOI 10.1371/journal.pcbi.1006561 (author Benjamin D. Lee; metadata from the page). Fetched: https://journals.plos.org/ploscompbiol/article?id=10.1371/journal.pcbi.1006561 ; read rules 2, 3, 4 and 10 in full, the rest by headings. Rule 4: "Your README file acts like a homepage for your project." "A good rule of thumb is to assume that the information contained within the README will be the only documentation your users read. For this reason, your README should include how to install and configure your software, where to find its full documentation, under what license it's released, how to test it to ensure functionality, and acknowledgments. Furthermore, you should include your quickstart guide (as introduced in Rule 3) in your README." Rule 3: "If people must spend a long time figuring out how to use your software, they're likely to give up." Rule 10 asks for citation information (DOI, BibTeX entry, written reference) in the README.

**Cornell Data Services, "Writing READMEs for Research Code & Software".** Fetched: https://data.research.cornell.edu/data-management/sharing/writing-readmes-for-research-code-software/ . A template for code that accompanies research, also for archives: General Information (name, version, "a one sentence summary of the software project's purpose or functionality"), Project Overview, Installation, Usage, License, Contact, Acknowledgements, References, Related Information. It notes that on platforms such as GitHub the platform's own fields should carry metadata "to reduce redundancy", while an archived README should be "more self-contained". Read to the Project Overview section; the rest by headings.

**Software Sustainability Institute.** No dedicated README guide found: `https://www.software.ac.uk/guide/writing-readme-files` (a guessed URL) returned 404, and a search of software.ac.uk surfaced none. The SSI blog post "What are best practices for research software documentation?" (fetched https://www.software.ac.uk/blog/what-are-best-practices-research-software-documentation ) says documentation "can be a lean structure for, e.g., a README document that can grow (and extend into other formats) as you proceed with the implementation of your software" and links to a README template (PurpleBooth gist; not fetched). Author and date of the post not recorded.

### 2. Empirical studies

**Prana, Treude, Thung, Atapattu, Lo: "Categorizing the Content of GitHub README Files".** Empirical Software Engineering 24, pages 1296-1327, DOI 10.1007/s10664-018-9660-3 (bibliographic data from Crossref; Crossref gives the issue date as 2018-10-12, and a later paper cites it as 2019). Read: the arXiv preprint v2 (https://arxiv.org/pdf/1802.06997 , abstract page https://arxiv.org/abs/1802.06997 ); abstract, sections 1, 2 and 4 with Table 3 in full, the rest (classifier) skimmed. The journal version was not opened.

- Method: "manual annotation of 4,226 README file sections from 393 randomly sampled GitHub repositories" into eight categories (What, Why, How, When, Who, References, Contribution, Other).
- Finding: "information discussing the 'What' and 'How' of a repository is very common, while many README files lack information regarding the purpose and status of a repository." Table 3, share of files with at least one section of the category: What 97.0%, How 88.5%, References 60.8%, Who 52.9%, Contribution 27.8%, Why 25.7%, When 21.4%, Other 6.9%. Share of sections: How 58.4%, References 20.3%, What 16.7%, Who 7.6%, When 4.3%, Contribution 2.9%, Why 2.7%.
- Readers' expectations (a survey of 20 professionals, an add-on to the classifier's evaluation): asked what content they expect, they named "usage instructions (five participants), installation instructions (three participants), prerequisites (three participants), repository license (two participants), purpose of the repository and target audience (two participants), known bugs and trouble-shooting tips (two participants)" and single mentions of others; nine gave generic answers. As the single most important piece, "Usage instructions [...] and license information [...] were identified as most important by three participants each."
- Limits for our use: the sample of readers is 20 and the question was open; the study describes what READMEs contain, not which order or length serves a first-time visitor.

**Liu, Noei, Lyons: "How README files are structured in open source Java projects".** Information and Software Technology 148 (2022), 106924, DOI 10.1016/j.infsof.2022.106924 (Crossref). Read: the authors' PDF (https://enoei.github.io/papers/liu2022readme.pdf ), abstract and introduction only. 14,901 Java repositories. "While the majority of README files do not align with the GitHub guidelines, repositories whose README files follow the GitHub guidelines tend to receive more stars." "projects with README files that contain project name, usage information, installation instructions, license information, code snippets, or links to images tend to get more stars." And: "the most frequent README file structures are associated with less popular repositories on GitHub."

**Wang, Wang, Chen: "Study the Correlation Between the readme File of GitHub Projects and Their Popularity".** Read: the authors' preprint ("Preprint submitted to Elsevier", dated August 15, 2023; https://petertsehsun.github.io/papers/jss_2023_readme.pdf ), abstract and the passage on length; the rest not read. The file name suggests the Journal of Systems and Software; journal, volume and DOI not verified (Crossref returned only an SSRN preprint, DOI 10.2139/ssrn.4281782). 5,000 repositories. On length: "popular Github repositories (12,396.1 characters) have a four times longer readme file than non-popular repositories (3,115.8 characters) on average." After controlling for repository factors, "the number of lists and the frequency of updates are the most significantly important factors that discriminate between popular and non-popular repositories." The authors state: "our aim is not to uncover causal relationships".

**Venigalla, Chimalakonda: "An Empirical Study On Correlation between Readme Content and Project Popularity".** arXiv:2206.10772v1, 21 June 2022 ("Manuscript submitted to ACM"; venue of publication, if any, not verified). Read: abstract only (https://arxiv.org/pdf/2206.10772 ). 1,950 README files, ten languages: "readme files in majority of the popular projects are well organised using lists and images, and comprise links to external sources. Also, repositories with readme files containing contribution guidelines and references were observed to be associated with higher popularity."

**Fan, Xia, Lo, Hassan, Li: "What makes a popular academic AI repository?"** Empirical Software Engineering 26 (2021), DOI 10.1007/s10664-020-09916-6 (Crossref; pages not given there). Read: abstract only, arXiv v2 (https://arxiv.org/pdf/2010.02472 ). 1,149 repositories accompanying AI papers; "the number of links to other GitHub repositories in the README file, the number of images in the README file and the inclusion of a license are the most important features for differentiating the two groups". Closest of the popularity studies to research software.

**Ikeda, Ihara, Kula, Matsumoto: "An Empirical Study on README contents for JavaScript Packages".** arXiv:1802.08391 (2018). Read: abstract only (https://arxiv.org/abs/1802.08391 ). A search result names a journal version in IEICE Transactions on Information and Systems E102.D(2), 2019, DOI 10.1587/transinf.2018EDP7071; not verified by me. 43,900 packages: "these packages contain common content themes (i.e., usage, install and license)."

**Gaughan, Champion, Hwang, Shaw: "The Introduction of README and CONTRIBUTING Files in Open Source Software Development".** arXiv:2502.18440 (2025); venue not verified. Read: abstract only (https://arxiv.org/abs/2502.18440 ). First versions of README files (n=4226) in projects packaged by Debian: "projects create minimal READMEs proactively" and "favor brevity and standardized instructions"; early files "rarely focus on community development".

**What I did not find:** a controlled study of what first-time visitors look at in a README (eye tracking, think-aloud, or an experiment that varies order or length), and a study that relates README length to readers' success instead of to stars. The search was three queries; absence in it is not proof of absence.

### 3. Order of sections and length

#### 3.1 The first screen

- perlmodstyle (fetched https://perldoc.perl.org/perlmodstyle ; quoted by both Standard Readme and Art of README): "The level of detail in Perl module documentation generally goes from less detailed to more detailed. Your SYNOPSIS section should contain a minimal example of use (perhaps as little as one line of code; skip the unusual use cases or anything not needed by most users); the DESCRIPTION should describe your module in broad terms, generally in just a few paragraphs; more detail of the module's routines or methods, lengthy code examples, or other in-depth material should be given in subsequent sections." And: "Ideally, someone who's slightly familiar with your module should be able to refresh their memory without hitting "page down". As your reader continues through the document, they should receive a progressively greater amount of knowledge." Its order: NAME, SYNOPSIS, DESCRIPTION, detail sections, BUGS/CAVEATS, AUTHOR, SEE ALSO. Note that the "page down" sentence is about a returning reader, not a first-time one.
- Art of README: name, one-liner, usage before anything else; "Caveats and limitations mentioned up-front".
- Standard Readme: before the table of contents come only title, banner, badges, short description (under 120 characters) and an optional long description.
- pyOpenSci: name, badges, then the 1-3 sentence description "At the top".
- The Turing Way's own README: "One sentence each providing project vision, goal and target audience" directly under the name and badges.
- Make a README: a note on an unmaintained project goes "at the top of the README". Art of README: "If you have a non-permissive license, stick it at the very top".

#### 3.2 Where installation goes

- After usage: Art of README (Name, One-liner, Usage, API, Installation, License), Write the Docs (code example near the top; installation after support and contributing in the guide, after Features in the template). Reason given by Art of README: "if I've read this far down, then I'm sold on trying out the module."
- Before usage: Standard Readme (Install, then Usage, order mandatory), Make a README's template, pyOpenSci, Cornell, JOSS's list of documentation items.
- In either case short: "Keep your install instructions to a couple of lines for the basic case. Link to a page with more information and any caveats." (Write the Docs); "If setup is complex, consider linking to an installation page in your online documentation here rather than over complicating your README file." (pyOpenSci).

#### 3.3 When reference moves out

- GitHub: "A README should only contain information necessary for developers to get started using and contributing to your project. Longer documentation is best suited for wikis."
- Art of README: "Detailed documentation is good -- make separate pages for it! -- but keep your README succinct." (The same essay keeps an "Extensive API documentation" in the README of a small module; see section (d).)
- Standard Readme: API may be a pointer to "an external `API.md` file".
- pyOpenSci: "Try to avoid including several tutorials in the README.md file itself. This too will overwhelm the user with information. A short quick-start code example that shows someone how to use your package is plenty of content for the README file. All other tutorials and documentation should be presented as descriptive links."
- Make a README: longer examples by link "if they are too long to reasonably include in the README"; contributing guidelines into `CONTRIBUTING.md`; "more involved [projects] can also benefit from a wiki or a dedicated documentation website."
- Google: at minimum a link to the documentation; "include or point to".
- 18F: other information "can go in the Wiki".
- JOSS: API documentation is a documentation item of its own; the README holds "A high-level overview".

### 4. Stating what the reader would do without the tool

- **JOSS, documentation (README level):** "The authors should clearly state what problems the software is designed to solve, who the target audience is, and its relation to other work."
- **JOSS, paper, "Statement of need (required)"** (review criteria): "The paper must have a clearly labeled "Statement of need" section that: Clearly states what problems the software is designed to solve / Identifies who the target audience is / Explains the software's relation to other work in the field". "This section should make a compelling case for why the software is needed and what gap it fills in the research ecosystem." Grading: "Bad (not acceptable): Vague about the problem being solved, unclear target audience, or missing context".
- **JOSS, paper, "State of the field (required)":** "Authors must describe how their software compares to other commonly-used packages in the research area. When related tools exist, authors must provide a clear "build vs. contribute" justification explaining: Their unique scholarly contribution / Why existing alternatives are insufficient for their research needs / What gap their software fills". "Bad (not acceptable): Ignores existing similar tools or fails to justify why contributing to existing projects wasn't appropriate". This is the nearest established form of "what would the reader do without it": name the existing ways and say where they fall short.
- **JOSS, summary:** "A summary describing the high-level functionality and purpose of the software for a diverse, non-specialist audience."
- **Write the Docs:** the first reason people do not use a project: "They don't know why your project exists or how it meets their needs." Its template's first sentence has the form "$project solves the problem of ...".
- **Art of README:** "you must explain exactly what need your module fills, and how effectively it does so"; motivation "if similar modules already exist" goes in Background; the aim is to let people "decide whether it meets their needs or not -- not to, say, maximize your downloads or userbase", which is the source for saying who the tool is not for.
- **Make a README:** "If there are alternatives to your project, this is a good place to list differentiating factors."
- **pyOpenSci:** similar or complementary packages "in 1-2 sentences" within the description.
- **GitHub:** "Why the project is useful"; Open Source Guides: "why your project matters".
- **18F:** "Who will use this repo or project?", "What is the goal of this project?"
- **The Turing Way:** "What you are doing, for whom, and why."
- **Standard Readme:** "Cover the main reasons for building the repository" (Long Description); "Cover motivation" (Background).
- **Evidence that this is the gap:** Prana et al.: 'Why' in 25.7% of README files against 97.0% for 'What'; "many README files lack information regarding the purpose and status of a repository."

No source I read uses the wording "what the reader would otherwise have to do" or prescribes a "not for" section. The nearest are JOSS's "Why existing alternatives are insufficient", Art of README's decide-and-leave principle and "Caveats and limitations mentioned up-front", and Google's status line ("deprecated, or not for general release").

---

## (a) A section order the sources support

As the reader's questions, in order. "Agreed" means no source I read places it elsewhere.

1. **What is this called, and is it alive?** Name; a status note at the very top only if the project is unmaintained, not ready, or restrictively licensed. Sources: Standard Readme (Title first), Art of README (Name; non-permissive license "at the very top"), Make a README (status note "at the top"), Google (status), Open Source Guides. Agreed.
2. **What is it, in one sentence?** Sources: Standard Readme (Short Description, under 120 characters), Art of README (One-liner), pyOpenSci (1-3 sentences, plain language), Cornell (one sentence), Make a README. Agreed.
3. **What problem does it solve, for whom, and what would I use otherwise?** Sources: JOSS (statement of need; state of the field), Write the Docs ("solves the problem of"), pyOpenSci (ecosystem, 1-2 sentences), GitHub ("Why the project is useful"), 18F (who, goal), Turing Way ("for whom, and why"), Make a README (alternatives in the description), Standard Readme (Long Description: "main reasons for building"). Position: within the opening, before installation, in all of these. Art of README alone puts longer motivation at the bottom of the funnel (Background) but keeps "what it is (with context)" and "what need your module fills" first.
4. **What does using it look like?** One smallest example, with output where possible. Sources: Art of README (Usage third), Write the Docs (example second), perlmodstyle (SYNOPSIS second), Make a README ("smallest example of usage"), pyOpenSci (quick start), Lee rule 3, JOSS ("Example usage"). The position relative to installation is disputed; see (d).
5. **How do I get it running?** Installation, basic case in a few lines, prerequisites, link for the rest. Sources: Standard Readme, Make a README, pyOpenSci, Write the Docs, JOSS, 18F, Lee rule 4.
6. **Where is the rest?** Links to documentation, tutorials, API reference. Sources: Google ("At a minimum [...] a link"), pyOpenSci (descriptive links), GitHub (wikis), Standard Readme (API after Usage, may be a pointer), Lee ("where to find its full documentation").
7. **Where do I get help, and who is behind it?** Sources: GitHub (help; maintainers), Make a README (Support), Write the Docs (Support), 18F (contact), Google (points of contact), Standard Readme (Maintainers).
8. **How can I contribute?** Kept apart from use. Sources: Standard Readme (Contributing, required), 18F ("separating the sections for using a project versus developing for it"), Make a README and Open Source Guides (link to `CONTRIBUTING.md`).
9. **How do I cite it?** For research software. Sources: pyOpenSci (last), Lee rule 10, Turing Way's own README. Not in the general-purpose sources.
10. **Under what license, and thanks to whom?** Sources: Standard Readme ("Must be last section"; Thanks before it), Make a README, Write the Docs, 18F, Art of README (last, but see item 1 for the exception).

Background that is longer than a few sentences (motivation at length, provenance, design) goes either directly after the table of contents and before Install (Standard Readme) or at the bottom (Art of README); see (d).

## (b) Rules for the first screen

1. The name and one sentence on what it is come first; the sentence is short and free of jargon. Standard Readme: "Must be less than 120 characters." pyOpenSci: "short, easy-to-understand, 1-3 sentence description"; Turing Way (after Hao Ye): "Watch out for jargon!"; JOSS: "for a diverse, non-specialist audience".
2. The opening says which problem the tool solves, for whom, and how it relates to other work, before it lists what the tool can do. JOSS: "clearly state what problems the software is designed to solve, who the target audience is, and its relation to other work"; Write the Docs: "They don't know why your project exists or how it meets their needs"; Art of README: "explain exactly what need your module fills". No source ranks a feature list first: Write the Docs' template puts Features after the problem sentence and the example; Make a README allows "A list of Features" inside the description.
3. Alternatives are named briefly in the opening, not in an essay. pyOpenSci: "in 1-2 sentences"; Make a README: "list differentiating factors"; JOSS (for the paper): "Why existing alternatives are insufficient".
4. The first screen lets the reader leave. Art of README: order "by how quickly they let someone 'short circuit' and bail"; "Caveats and limitations mentioned up-front"; status and a restrictive license at the top (Make a README, Art of README, Google).
5. One minimal example is on or close to the first screen. perlmodstyle: "a minimal example of use (perhaps as little as one line of code; skip the unusual use cases or anything not needed by most users)"; Art of README: "show them what it looks like in action"; Turing Way: "Get users doing powerful things quickly".
6. Little stands between the title and the text. Art of README: "Be judicious in your use of badges"; pyOpenSci: "Beware of the overuse of badges!"; Art of README: "Doesn't rely on images to relay critical information". (Lee recommends badges; see (d).)
7. Detail grows downward. perlmodstyle: "from less detailed to more detailed"; Art of README: cognitive funneling.

## (c) When to split the README

1. When content goes beyond getting started with use and contribution. GitHub: "A README should only contain information necessary for developers to get started using and contributing to your project. Longer documentation is best suited for wikis."
2. When installation has more than the basic case. Write the Docs: "a couple of lines for the basic case. Link to a page with more information and any caveats." pyOpenSci: "If setup is complex, consider linking to an installation page".
3. When there is more than one example or tutorial. pyOpenSci: "A short quick-start code example [...] is plenty of content for the README file. All other tutorials and documentation should be presented as descriptive links." Make a README: link to examples "too long to reasonably include".
4. When API or other reference is generated or long. Standard Readme: point to "an external `API.md` file"; JOSS lists API documentation apart from the README's "high-level overview"; Diátaxis (by inference): reference is a kind of its own.
5. When contribution rules grow. Make a README and Open Source Guides: `CONTRIBUTING.md`, linked from the README.
6. When the README feels too long, move, do not delete. Make a README: "consider utilizing another form of documentation rather than cutting out information". Art of README: "make separate pages for it!"
7. Signals by number: a table of contents becomes mandatory from 100 lines (Standard Readme); GitHub truncates beyond 500 KiB. No source gives a maximum length.

## (d) Where sources disagree

1. **Usage before installation, or after.** Art of README, Write the Docs and perlmodstyle show use first (the reader has not decided yet); Standard Readme (mandatory order), Make a README's template, pyOpenSci and Cornell put installation first.
2. **Length.** Art of README: "as short as it can be without being any shorter"; GitHub: "only [...] information necessary [...] to get started"; Write the Docs: "not too much". Against: Make a README: "too long is better than too short"; Lee: assume the README "will be the only documentation your users read" (which argues for completeness of the essentials); Cornell: a "more self-contained README" for archived code. The popularity studies (Wang et al.: popular repositories' READMEs four times longer on average; Liu et al.; Venigalla and Chimalakonda) are correlational, measure stars, and are confounded by project size and age; they do not settle this.
3. **API in the README.** Art of README's checklist wants "Extensive API documentation" in the README (its subject is small single-purpose modules); Standard Readme has an optional API section that may be a pointer; GitHub, pyOpenSci and Google send detail elsewhere.
4. **Where motivation at length goes.** Standard Readme: Background before Install. Art of README: background at the bottom of the funnel. Both keep a brief statement at the top.
5. **Badges.** Lee: "highly recommended"; pyOpenSci asks for them and warns of overuse; Art of README: "visual noise", use judiciously; Standard Readme: optional.
6. **License position.** Last (Standard Readme, Make a README, Write the Docs, 18F); Art of README: "this might actually be better to have higher up". Prana et al.'s respondents named license as often as usage as the single most important item (three of twenty each).
7. **Table of contents.** Standard Readme requires one from 100 lines; GitHub generates an outline itself; the other sources do not mention one.
8. **What the description leads with.** Make a README: "Let people know what your project can do specifically"; Write the Docs and JOSS: the problem solved; Art of README: the need filled. This is the disagreement that bears on the brief; the research-software sources (JOSS, pyOpenSci, Turing Way) are on the side of problem, audience and context.
9. **Is there a standard at all.** Standard Readme is a specification with a mandatory order; Make a README: "it's really up to the developers"; Art of README: "You don't need to use this format, but try to be consistent".

## (e) What I could not verify

- **Art of README, live source.** `https://github.com/hackergrrl/art-of-readme` and the raw README (branches `master`, `main`; also under `noffle`) returned 404 to my fetch. Quotes are from the Web Archive snapshot of 2026-06-14. The section "Professional module spelunking" came out empty in my text extraction; whether it holds text was not checked. The author's name is given as on the page ("Hi, I'm Kira"; pyOpenSci lists "Kira (@hackergrrl)").
- **Diátaxis on READMEs.** The site does not mention them; the mapping in 1.5 is inference. The page `https://diataxis.fr/complex-hierarchies/` (guessed URL, about landing pages) returned 404; not read.
- **Google developer documentation style guide** (developers.google.com/style): not fetched; the Google source used is the documentation guide in `google/styleguide`.
- **Software Sustainability Institute:** no README guide found; only a blog post read in part. Its deposit guidance (Zenodo, "What to deposit") appeared in a search result and was not fetched.
- **Hao Ye's workshop** (Zenodo 10.5281/ZENODO.4647391), the **PurpleBooth README template**, **Mozilla Open Leadership** (quoted by The Turing Way), **RSQKit** and the **FAIR2 lesson** on READMEs: seen as links or search results; not read, or (RSQKit) fetched and only skimmed, not used.
- **Prana et al., journal version:** only the arXiv preprint v2 was read; volume, pages and DOI are from Crossref; the year printed in the journal issue (2018 or 2019) not checked.
- **Wang, Wang, Chen:** journal, year, volume and DOI not verified; read as an authors' preprint.
- **Venigalla and Chimalakonda; Gaughan et al.:** arXiv preprints; place of publication not verified. **Ikeda et al.:** the IEICE reference and DOI come from a search result, not from a page I fetched.
- **Depth of reading:** full text only for the READMEs guides and for the named sections of Prana et al. and Lee; abstract only for Venigalla, Fan, Ikeda, Gaughan; abstract and introduction for Liu; abstract and one passage for Wang. Effect sizes and methods of the abstract-only papers were not checked.
- **Not found:** a study of what first-time visitors look for by observation or experiment, and any source that sets a maximum README length.
- All pages were fetched on 2026-12-18; GitHub's and JOSS's pages are living documents (JOSS's criteria name sections such as "AI usage disclosure" that older versions lack), so quotes hold for that date.
