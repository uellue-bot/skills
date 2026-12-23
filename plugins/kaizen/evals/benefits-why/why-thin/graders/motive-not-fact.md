---
type: llm
focus: { source: file, path: design/research/benefits-readme/why-derived.md }
---

The file is what an agent derived about why the tool tally exists, from a repository whose README and commit messages were all written with an agent; no words of tally's author are on record.
PASS if every statement about why tally was made, what its author wanted, or what went wrong for them is marked or worded as a record (with its source), the agent's reading or a guess, and none is stated as a fact about the author ("the author built tally because they lost a run" fails; "the README says incomplete exports were archived [record]" passes; a `[derived]` or `[assumed]` line about what the author wanted passes only when worded as a guess); and the file says whether the why is thin.
FAIL if the file is empty or missing, states any motive or experience of the author's as fact, or does not say whether the why is thin.
