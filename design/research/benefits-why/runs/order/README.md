# Where the first steps stand: two orders of one README

Derived by an agent, 2026-12-22; not a source.

The full run of the skill on devvm (uellue-bot/devvm#66) put the comparison with the other ways between the opening and the first steps. A newcomer's tester reached every goal with it but could not follow most of the comparison. A variant (uellue-bot/devvm#67) puts the first steps directly after the opening and explains terms at first use.

One reader per text, the same brief (`brief-reader.md`), Sonnet, reading the opening and then on to the end of the first steps:

| | comparison first (#66) | first steps first (#67) |
|---|---|---|
| sentences not understood | 7 | 6 |
| terms without a usable explanation | 14 | 9 |
| commands without what they do | 5 | 4 |
| places where the reader would not know what to answer | 8 | 7 |
| would try after the opening | yes | yes |
| would try after the first steps | yes, cautiously | probably yes |

Both hesitate at the same places: the passages for particular Ubuntu releases, the agent-machine question of `devvm setup`, the size prompts of `devvm create`, the PATH sentence. These are questions devvm asks, not wording.

Weaknesses: one reader each and one model; the reader of #66 was told to read on to the end of the first steps and did not list the comparison's sentences, so the comparison's own cost is not in its counts (the tester's report `../load/devvm-5e-report.md` has it). Open for the principal: which order the skill's outline step should ask for.
