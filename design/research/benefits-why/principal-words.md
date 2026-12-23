# The principal's words on why the benefits runs missed the point

Said at the terminal on 2026-12-18, in the agent machine `werkstatt-dev`, after the rerun of the `benefits` skill on devvm's README (record: `design/research/benefits-readme/` on `uellue-bot/devvm`, branch `readme-benefits-2`). Kept verbatim, typing included. They are a source for the changes to `benefits`, `hallway-test` and `requirements` that follow, and they hold the reasons for devvm that the skill did not find.

**Keep this file out of any blind run of the skill on devvm, Werkstatt or this repository:** it holds what such a run is to find or ask for by itself. A brief for a blind run names the repository under test and the plugin, not this folder.

## The diagnosis

"The deeper issue is, I think, that Claude finds it difficult to infer why someone would want to use skills, werkstatt and devvm. I looked at the intermediate files that were generated for devvm, and it really doesn't capture why I created it and why I work on it and use it. That comes together with some encounters where Claude proposed solutions that are difficult and strenuous for humans, and also having no "native" clue on how to write and structure a README."

"My line of thinking (please challenge!) is that Claude is working a bit like a human autist or psychopath, but on an extreme level. It boils down to not being able to experience some parts of "being humans" or not having some subsystem that "just work" and give signals for the brain to work on. It feels like LLMs in general are all thinking and logic, but no actual feelings, desires, ... So LLMs learn to "mask" and respond to some cues in ways they learned to be appropriate, but without quite going to the bottom of it. In particular no empathy, meaning being able to feel for oneself what another person is feeling. That means when exposed to something unfamiliar, they have a hard time to predict how that will make a human feel."

## Why devvm and Werkstatt exist

"For that reason the attempts on the README all focused on "reasonable reasons". However, they didn't capture why to do it with devvm and not straight libvirt, docker, podman, devcontainer, ... For me the reason was that I found these tools to general and actually too capable. That means I need to know and understand what I want from them, how to use them for the purpose of working on code reasonably safely, etc. Also, once I worked with Claude more I found the chat interface not very suitable to work on code, and I also found it socially inappropriate to have an agent act under my name and identity. Hence the idea to give you your own account. Also, I found it tedious to worry about permissions, limitations etc. I wanted to create sth where I could let you work freely without having to constantly worry about maintaining barriers and enforcing rules. I could go on, but I think you understand what I mean."

On whether that settles the reason for the container backends: "well, it is not complete yet what I wrote here."

"I think devvm is actually a good case because it became VERY technical, but there's a strong reason to do it like this -- in particular being able to drive libvirt, podman and docker with just one command, passing in a GPU "just like this", and enrolling sth that let's you get started with development right off the bat."

## What to build

"Now, I don't think we can give you a full emotional experience here and now. But I DO think we can build sth that is a lot better at masking. That is also important for the hallway test to identify things that are frustrating. In particular, we need a measure of cognitive load. The whole point of building tools is to make things achievable with less effort and more enjoyment than before."

"to cite the layer concept here, in this chat we are working on an outer layer with the goal to develop a skill that produces better human facing text. The need is clear -- default behavior was not cutting it, and it is an experience many people share. At the same time, good READMEs resp. generally "publicity material" and documentation are really pivotal for a project's success. At the moment, we have a huge discrepancy between capability to develop code and to write about said code. Solving this will unburden human developers by quite a bit. That is us here, cooking the skill."

"In the inner layers we have the skill prototype under test. It will then interact with me (or with you acting as the user). From the outer layer we observe, diagnose, test, adjust until we are happy with the skill."

"we need to think about a good test setup where we can let the skill run unaware."

"We can also consider doing a better job tracking the "why" when working e.g. with the requirements skill. I think that might have gotten a bit too technical, and we should include more questions on the problem we are trying to solve, and how and why we want to improve things. For humans these things are intuitive and implicit, but for the agent to be effective they need to be explicit in the context since they don't have the same intuitive understanding"

## The session's answer, in short

Not reviewed by a person. The session (Fable) agreed with the observation and put the cause more narrowly: the agent pays no cost for effort, tedium or social exposure, so it does not notice them; and the skill starts from an inventory of features, so it never asks what the person did before and what wore them down. A motive is a fact about the person: it is asked for or found in the history and marked as inferred, never guessed and presented as theirs. Proposed: a short interview on the switch before any statements; a comparison with the alternative, done by an agent; a measure of cognitive load that counts (decisions without a default, concepts to know beforehand, things to remember across steps, lookups, error recoveries, irreversible steps) and is calibrated against the person's own ratings. The principal: "Generally, I do like your reasoning here, I think it brings good ideas to the table. Let's see how that will go!"

## The rule for the why, and the rating of strain

On whether the skill should work with no person at all: "Let me put it like this, it SHOULD try to find this on its own from everything it can capture, similar to the retconning of requirements in general. But if it notices that it is unclear, never really made explicit, etc, it should point that out and do a short interview. That goes then into the requirements in the "why" section. Also, one should highlight that the "why" section might be short in size, but of pivotal importance for the whole project so that agents don't overlook it in the huge pile of technicalities."

On the proposed goal and boundary conditions (a text after which a reader knows what the thing is, what they would otherwise have to do and why its author built it this way; the why as a record of its own in the person's words, not put to a vote of raters; one short round of questions; no guessed motive presented as the author's; blind inner runs with a stand-in holding the person's answers; pull request descriptions stay cheap): "great, let's run with this!"

On rating about five tasks for strain as a calibration: "oof that strikes my laziness. Why don't you rate it on a soft scale? I can already tell you that I'd have to google it or ask an agent how that works. devvm is essentially these answers combined and "crystallized" as a tool I can reuse."

On writing the reasons down once for the stand-in: "a bit of a chicken egg problem! Probably best we chat a bit about this as a preparation, so that you are aware of the picture here in the outer layer and we can look together with the same information at what the skill does. We can then judge how much of that info from me it needs."

## The conversation on the why (2026-12-18)

The session asked about moments, not reasons. Each question is given in short, then the answer verbatim. A colleague's name in the last answer is replaced by "[a colleague]".

**How did you let an agent work on code before devvm?**

"I was running it "bare metal" in VSCode, to my shame. Also started with GitHub Copilot and locally hosted Qwen, which was a dumpster fire. I then moved to devcontainer. There I was limited by it being a container while I wanted to work on modama, which needs docker compose and does "many things". I felt that the environment would be come so warped that one couldn't properly judge what was going on. With devcontainers I didn't like that one had to edit a dense configuration file, and that it didn't have all the necessary commands to manage the life cycle of a devcontainer. I needed docker ps to figure out what was running, docker commands to shut down stuff and prune, and got confused with all the hashes of all the containers running at that time, not only mine. Also, I was afraid to accidentally misidentify a container and kill an active service or disrupt someone's work. With some experience of bare metal agents, I realized that one really has to surround it with barriers so that one can let it loose and not watch everything it does. That means having anything out of reach that could cause more damage than what one is willing to absorbe."

**Was there a moment when you said "enough, I'll build something"?**

"that was me looking at how to set up VMs with libvirt, like my colleague did. I said I just want "some VM that works", my repo and its dependencies, Claude, and tools to manage the VM life cycle. Specifically, devvm started out as a script to bring up a VM that can run modama. Then I realized that pretty much everyone may want to have sth. Since it is also my mission to be a pathfinder for the rest of the institute and make sure we all work reasonably safely, I realized that pretty much everyone will run bare metal agents unless we show people a very easy path to run them in isolation without needing to be an IT systems engineer. So, essentially, "install this thing from there, then follow the instructions and you'll have a working VM where you can go ham with Claude in no time"."

**"Too general and too capable": what did you not know, what did you fear getting wrong?**

"I do like Docker and in particular Docker Compose for running services. However, there one really has to think what one wants in it, how to run it. Docker Compose only works well if you work on one compose file in one place. Having multiple around so that all kinds of containers run everywhere gets messy quickly. I don't like docker ps because all of the opaque hashes. I like human compatible names to know what is what! I remember doing some work with libvirt before, but only through a GUI tool (what was that called again?). It kinda worked, but was still a lot to do until sth was running. That GUI was not a good option on remote systems that I mostly reach via shell. With libvirt one has to figure out how to reach into the VM, how to get files in and out etc. I wanted sth that is a dedicated tool for getting the isolated environment up to work on some repo, have Claude, and the least amount of fuss -- it should "just work". Also, targeted at novice users, i.e. passing hallway test without needing to read up on virtualization on Linux."

The GUI tool: "yes, it was virt-manager indeed, thx!"

**When a VM, when a container, and what would be lost with only one?**

"VM: If I need a different kernel for testing, need full root with all capabilities (--privileged essentially), sth that best mimicks the bare metal layer of a machine as a test environment. Container if I want to go easy on RAM, and to use the host GPU without binding it exclusively to my VM but keep sharing it with users. Also, to make agent isolation available to people without special groups or root privileges. I'm not sure how far that actually works, but "rootless container" sounds right as a tagline!"

Checked by the session on modama-rdm/devvm main (f9c3479): `--backend podman` runs as the user without root (README, "Machines in containers"; `tests/e2e/containers.sh` runs it on real Podman); Docker needs the group `docker`.

**An agent acting under your name: when did that become uncomfortable?**

"just posting sth that I copied from a chat window, that wasn't written in the words I'd use, and that I didn't understand just felt wrong. The concept of a "meat proxy" just also hurts my pride -- I want to be me, and not an LLM. But I am fine with an LLM doing work for me, and have no issue to admit that I only understand half of it, but it looks sane at a glance, passes tests and works when I try it, so LGTM! However, I would feel bad to pretend I'd understand it. Keeping the two clearly separated keeps everything "right", "in balance", "at peace with itself" in a way. You know, like a mathematical proof that just reduces to "True"."

**What did the worrying about barriers look like before Werkstatt?**

"the uneasy feeling to have given permission, but knowing that now a LOT of things are in reach. Also, I saw Qwen using my colleague's Conda environment when I told it to look for the right conda environment to use. Just a whole mess. Also knowing that mere instructions are a weak safeguard, and maintaining barriers just needs a proper protection domain enforced by battle-hardened code and not sth vibe coded in the last week."

**devvm gives the isolated machine: what was still missing, that Werkstatt became a project of its own?**

"It was the integration with GitHub that was missing. Realizing that an IDE is simply not the right tool anymore. I played around in Modama with the work on AI search, and lost track in the chat about everything what was going on. We ended up building a "wish.com" issue tracker. Then I said, "why not use a proper, proven issue tracker plus code review and development workflow tool", of which GitHub is one that I already used a lot before. Together with the separate bot identity that is what set Werkstatt in motion. Also, I realized that for kaizen to work one needs some way to send issues to other projects that one isn't working on right now, and to also park ideas where they wouldn't get lost. Only the ledger in the repo started feeling out of place, and the proper place would be the issue tracker."

**What was working with an agent like before the kaizen plugin?**

"Working "bare metal" with an agent did work OK, but I'd have to apply my domain knowledge on product management and development processes myself. Sicne not everyone has that background, I saw this as a way to, first, make my life easier so I don't have to drive this process by hand all the time, but can say "do the kaizen thing on that idea". Also, I am hoping that it will help colleagues do get it right the first time without needing to know WHY this works -- it should just work like ~*magic*~! Also, I see the capabilities of agents to improve their own prompts as a key towards rapid improvement. We are doing this here right now! That's the debrief skill and the heart of kaizen, why the agent and I picked that name."

**Who reads the README, and what do they do in the ten minutes after?**

"A colleague who works with agents, in principle, got uncomfortable after realizing what could happen (see our FMEA...), but also not ready to become a containerization and virtualization expert. I hand them the link to devvm and werkstatt, they're like "Bin ich schon drin? Das war ja einfach!" and they work happily ever after with an appropriate level of protection. [A colleague], btw, is already using an older version of devvm and seems quite happy with it!"

## The session's picture, and the principal's corrections

The session summarized the answers per project (devvm, Werkstatt, kaizen) and named as the common thread: "the person should need to know less, worry less and pretend nothing". The principal:

On the picture: "I should say, in the debrief I also learn what works and what doesn't. Goes in all directions. This is happening right here right now: Identified an issue, identify the root cause, work on a fundamental improvement that won't just produce one better README, but improve all that will follow."

On the common thread: "I think that's the core. I'm not sure if I'd use exactly these words in a README, but it really hits the core of it."

## After the first runs (2026-12-22, at the terminal, word for word)

On how fast the work used up the allowance: "It looks like you burned through tokens rather quickly? did you do repetitions of tests?" and, after the answer: "Ok, please continue with this in mind! I don't have time for a big review now (still on vacation), just quick unblocking and perhaps steering."

On what the work is about: "From what I understood, this work has now several axes: Focus the README more on "why" and the parts important and relevant for end users. Extract "why" from everything you can gather, same as retconning other requirements. Obtain better info from the principal on "why". Measure cognitive load and usability from an end user perspective and compare with the next best alternative to determine distinguishing factors." And: "IMO the cognitive load and usability can also be a good optimization target in hallway tests, right? It is already doing that to some degree, this could make it even better and more targeted than the "impatient reader" current implementation."

On the two hallway modes (item 36): "I guess it is too early to call. Let's keep them as alternatives and open an issue to compare them later. For now let's focus on writing better documentation automatically, since that was one of the big gaps in what we had before. Code generation was good, but as you could see the README was another story and needs work, which we are doing here now." (uellue-bot/skills#54)

On other documents: "Also, what we do here can also apply to other documents: Pitches, proposals, papers, etc. I'd say we first make the READMEs work well, and once we are happy with that we see if and how one can cover the others." Trials (item 37): "I'll name documents when I'm back, do the first two points". (uellue-bot/skills#55)

On sparseconverter: "Also, you already got the point that the sparseconverter README should be short. The entire point of this package is to hide quite a bit of complexity behind a simple, slim interface so that for the user it "just works" and they don't need to know about all the bugs and work-arounds necessary to make that work across all kinds of formats and library versions."

On ranking off by default (item 33): "yes for now, we revisit in more detail later".

On no ledger file in devvm (item 34): "Yes I think we can try migrating to issues".

On "mere instructions are a weak safeguard" (item 38): "That is more sth "working with agents" in skills, but belongs in both devvm and werkstatt why it is built that way -- externally enforced barriers instead. So important for both "why this and not just bare metal plus tool's own safeguards"."

On which draft is closer (item 31), between the first run's (uellue-bot/devvm#60) and the one from notes up front (uellue-bot/devvm#64): "on first glance I prefer [the first run's README at ffca259]. The other one shows some commands with no reason why -- pretty unclear".

What these became: 33 and 36 stand as they are in the skill; 38 a line in step 3 of `benefits-full.md` (relying on what the tools in use bring themselves is always among the alternatives); 31 a line in the drafter's brief (no commands on the first screen without what each does for the reader); the sparseconverter remark a rule in step 9 (what a product hides stays hidden in its text); 34 an issue to try keeping the ledger in the tracker.

On which working files go into the repository (2026-12-22): "Btw one should also review what of the working files goes into the Git checkout. I'd say everything that helps the agent update the README in the future and prevent duplicate work. However, we must make sure that secondary, intermediate material is not later interpreted as primary source, and we also don't want bloat and confusion." What it became: the paragraph "What is kept" in `benefits-full.md` (the person's words, what the session derived with a line saying so, the hand-over; everything else stays in the scratch folder).

On quoting the principal in a public README (item 39, 2026-12-22): "39 as you see fit, whatever you thinknworks best!" What it became (the session's choice): the README states the reasons in its own voice and quotes nobody; the person's words stay in `why.md`. In the drafter's brief; applied to uellue-bot/devvm#65 in 2ef16d0.

On the ceiling (2026-12-22, at about $400 spent by estimate): "lets raise the limit to 1000". The working ceiling is $1000 from here.

On a third test case (item 45, 2026-12-23): to the session's question "Want me to run the benefits skill on Werkstatt's README, as a draft pull request on uellue-bot/werkstatt?": "45 yes please, that's a good preparation!" What it became: a run on a branch `readme-why` of `uellue-bot/werkstatt`, from upstream's main, with the principal's words on Werkstatt as notes up front.
