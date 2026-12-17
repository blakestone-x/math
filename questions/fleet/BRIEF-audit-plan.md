# The search audit: how it is rationed

The run's allowance of web searches (200 for the whole run, shared by every agent) was
spent in round one, by the writers. It refills slowly. The audit therefore spends what
has come back, in this order:

1. Every entry whose referee judged `answer_risk: high`.
2. Then `medium`, field by field.
3. Then `low`, if anything is left.

One search per entry, never two. An auditor that is refused a search stops at once and
records every remaining entry as `not-run`. The vetting line of each published entry
says whether its audit search ran, and what it found. An entry whose audit found an
answer is moved to `ANSWERED.md` with the reference, not deleted.
