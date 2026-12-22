# Load indicators

What a task asks of the person doing it, counted from what can be observed. An agent reads a manual in a second and holds any number of values in mind, so its own sense of effort says nothing about a person's; studies of agents estimating felt workload found them to under-rate text tasks and to overlook small frictions. So an agent does not rate effort: it counts the events below, by these rules, and a person rates where a rating is wanted. Used by `benefits` (what a product spares its user, compared with what they would do without it) and by `hallway-test` (its load mode: a tester does the task for real and counts).

The vocabulary is the field's: the events are the manual's examples of mental demand in NASA-TLX ("thinking, deciding, calculating, remembering, looking, searching"); most indicators are named after the cognitive dimension of notations they show (Green, Blackwell, Petre); the two questions per step are those of the streamlined cognitive walkthrough (Spencer). The counting is this plugin's own addition and is not NASA-TLX; sources, their limits and the first four counted runs: https://github.com/uellue/skills/blob/main/design/research/benefits-why/ (`methods.md`, `runs/load/`; not in an installed plugin).

## Before counting

- **The profile.** Who does the task, written down first, from the stakeholder record: what they know, what they have, what they have never done. A concept counts only against a profile; without a record, ask one question (who does this first, what do they already know?) and mark the profile "not on record".
- **The task and its end.** One task with an end the person would recognise ("logged in to a new machine that has my checkout"), not a tour of features. Where the task is done to reach a goal (isolation, a backup, a reproducible result), name the goal: a step can reach the end and undo the goal.
- **What was prepared.** What someone else set up before the run (packages, groups, settings): name it, and say that it is not counted.
- **The steps.** Each action the person takes, in order, with its source: the text followed, the help, or the run itself.

## Per step

Answer both, as the profile would:

- Will they know what to do at this step? (A no: a decision without a default, a missing concept, or a lookup.)
- Having done it, will they know it worked and that they are getting on? (A no: feedback missing or misleading.)

Then count each event once, at the step where it occurs; a command repeated unchanged counts once:

| Indicator | Count one for each | Dimension |
|---|---|---|
| Decision without a default | choice the person must make before going on, where nothing proposes an answer that fits the task (a value in an example made for something else is not a default) | premature commitment |
| Concept the step needs | term or idea without which the step cannot be done, that the profile lacks and the text or output at hand does not explain | closeness of mapping, abstraction |
| Lookup | time the answer is not in what the person has in front of them; say where it was found: the product's help, its documentation, or outside it (a search, another product's manual, asking someone; what the tester knew and no reachable source gave is "outside: asked someone", listed apart) | role-expressiveness, visibility |
| Value to carry | value from an earlier step needed later that nothing shows again (a name, an address, an id, a path) | hard mental operations |
| Hidden dependency | setting in one place that only works with a setting in another, with no link between them | hidden dependencies |
| Feedback missing or misleading | step after which nothing shows whether it worked, a message that alarms and means nothing, a success message for what did not succeed, or a thing made without a word | progressive evaluation |
| Recovery | error the person has to understand and undo or repair before going on; say whether the message named the fix or the fix had to be found | error-proneness |
| Irreversible step | step that cannot be tried or undone (no dry run, no undo) and can damage something; a removal the task asks for is intrinsic unless it can take what is not the person's | provisionality |
| Something of others in reach | step at which the person can act on what is not theirs (another user's machines, a shared service, a shared store) and must tell it apart themselves; not counted, only noted, where the tool marks the person's own and acts on it unless told otherwise | error-proneness |
| Goal undone | step that reaches the task's end by giving up what the task was for (the isolation, the backup, the reproducibility), where nothing the person reads on the way says so; where a text they are sent to warns, note the warning and count the decision it leaves them with | (this plugin's own) |
| Left behind | thing made on the person's behalf that they did not ask for and that no command of the product lists or removes; the search for it is not a lookup, since nothing gives the person a reason to start one | (this plugin's own) |

Also note, as plain numbers: commands typed, uses of administrator rights, documents opened, and for a text how far the section the task needs is from its start. And list, apart from the count, the **terms in the text** that the profile does not know and that no step needs: they are findings against the text, not load of the task.

Mark each counted event **intrinsic** (the task itself asks it: choosing a name for one's machine, reading another product's documentation because the task is to install that product) or **extraneous** (the tool or the text causes it). Only extraneous events are findings. One cause often gives several events (a file the tool leaves behind: a lookup, a missing message, a removal by hand): count each event, and name the cause on each, so that the report can also say how many causes there are.

## Reporting

- A table per task: steps, then each indicator's count, extraneous in brackets, the events listed with their step and cause; then the plain numbers and the terms in the text. Never one sum: the indicators trade off against each other and nothing supports weights.
- **A soft scale, by rule, not by feeling**, per task, from extraneous events only, to compare two ways of doing the same thing: *heavy* when it needs a lookup outside the product's own help and documentation, a concept the step needs, a recovery whose fix had to be found, or a goal undone; *moderate* when it needs none of those but a decision without a default, more than two values to carry, a hidden dependency, something of others in reach, or something left behind; *light* otherwise. The rule is this plugin's and rests on little: one person's remark that having to search or ask how something works is what makes a task strenuous, and eight counted runs of one task in four ways (two testers each): the rule was changed after the first four, and the levels of the second four agreed with it, while single counts differed by up to a factor of three between two testers of the same way. So the level and the kinds of event carry; a single count does not. Say so where the scale is shown, and replace the level with the person's own rating when they give one.
- The counts are a lower bound: an agent takes the short path and knows the field from training, so its lookups and missing concepts are under-counted. The brief names what the tester must treat as unknown (the profile) and has it use a command only after finding it in a source the person could reach; the record says that this pretence is weak.
- An end reached only in name (a version printed by a tool that cannot run) is reported as such, with what the real thing would take counted on paper.
- Counts from reading a text (on paper) and counts from a real run are kept apart and labelled.
