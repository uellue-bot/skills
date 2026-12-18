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
