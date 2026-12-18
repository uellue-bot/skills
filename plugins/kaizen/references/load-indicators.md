# Load indicators

What a task asks of the person doing it, counted from what can be observed. An agent reads a manual in a second and holds any number of values in mind, so its own sense of effort says nothing about a person's; studies of agents estimating felt workload found them to under-rate text tasks and to overlook small frictions. So an agent does not rate effort: it counts the events below, by these rules, and a person rates where a rating is wanted. Used by `hallway-test` (the load of using a tool or following a text) and by `benefits` (what a product spares its user, compared with what they would do without it).

The vocabulary is the field's: the events are the manual's examples of mental demand in NASA-TLX ("thinking, deciding, calculating, remembering, looking, searching"); each indicator is named after the cognitive dimension of notations it shows (Green, Blackwell, Petre); the two questions per step are those of the streamlined cognitive walkthrough (Spencer). The counting is this plugin's own addition and is not NASA-TLX; sources and their limits: https://github.com/uellue/skills/blob/main/design/research/benefits-why/methods.md (not in an installed plugin).

## Before counting

- **The profile.** Who does the task, written down first, from the stakeholder record: what they know, what they have, what they have never done. A concept counts only against a profile; without a record, ask one question (who does this first, what do they already know?) and mark the profile "not on record".
- **The task and its end.** One task with an end the person would recognise ("logged in to a new machine that has my checkout"), not a tour of features.
- **The steps.** Each action the person takes, in order, with its source: the text followed, the help, or the run itself.

## Per step

Answer both, as the profile would:

- Will they know what to do at this step? (A no: a decision without a default, a missing concept, or a lookup.)
- Having done it, will they know it worked and that they are getting on? (A no: a step without feedback.)

Then count each event once, at the step where it occurs:

| Indicator | Count one for each | Dimension |
|---|---|---|
| Decision without a default | choice the person must make before going on, where nothing proposes an answer | premature commitment |
| Concept to know beforehand | term or idea the step needs that the profile lacks and the text or output at hand does not explain | closeness of mapping, abstraction |
| Lookup | time the answer is not in what the person has in front of them; say where it was found: the product's help, its documentation, or outside it (a search, another manual, asking someone) | role-expressiveness, visibility |
| Value to carry | value from an earlier step needed later that nothing shows again (a name, an address, an id, a path) | hard mental operations |
| Hidden dependency | setting in one place that only works with a setting in another, with no link between them | hidden dependencies |
| Step without feedback | step after which nothing shows whether it worked | progressive evaluation |
| Recovery | error the person has to understand and undo or repair before going on | error-proneness |
| Irreversible step | step that cannot be tried or undone (no dry run, no undo) and can damage something | provisionality |
| Something of others in reach | step at which the person can act on what is not theirs (another user's machines, a shared service) and must tell it apart themselves | error-proneness |

Mark each counted event **intrinsic** (the task itself asks it: choosing a name for one's machine) or **extraneous** (the tool or the text causes it). Only extraneous events are findings.

## Reporting

- A table per task: steps, then each indicator's count, extraneous in brackets, and the events listed with their step. Never one sum: the indicators trade off against each other and nothing supports weights.
- **A soft scale, by rule, not by feeling**, per task, to compare two ways of doing the same thing: *heavy* when it needs a lookup outside the product's own help and documentation, a concept the profile lacks that nothing at hand explains, or a recovery; *moderate* when it needs none of those but a decision without a default, more than two values to carry, or a hidden dependency; *light* otherwise. The rule is this plugin's and rests on little: one person's remark that having to search or ask how something works is what makes a task strenuous. Say so where the scale is shown, and replace the level with the person's own rating when they give one.
- The counts are a lower bound: an agent takes the short path and knows the field from training, so its lookups and missing concepts are under-counted. The brief names what the tester must treat as unknown (the profile), and the record says that this pretence is weak.
- Counts from reading a text (on paper) and counts from a real run are kept apart and labelled.
