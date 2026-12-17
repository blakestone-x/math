# Economics and society: referee's report

Date: 2026-12-17. Twelve candidates. None admitted as written. Nine revised. Three rejected.

No web search was run in this round. Eleven arXiv papers and eleven files from public
GitHub repositories were opened and read. Sources on other hosts could not be opened;
they keep the writer's tag `(seen: search)`.

## Verdicts

| Id | Verdict | Reason or answer risk | Labels after the round | Sources confirmed |
|---|---|---|---|---|
| SOCIETY-01 | revise | risk low | predict, compute, P | 1 of 3 |
| SOCIETY-02 | reject | out-of-scope | | 0 of 2 |
| SOCIETY-03 | revise | risk medium | predict, compute, O | 3 of 3 |
| SOCIETY-04 | reject | uncheckable | | 1 of 2 |
| SOCIETY-05 | revise | risk low | value, campaign, P | 3 of 4 |
| SOCIETY-06 | revise | risk medium | exists, campaign, O | 2 of 5 |
| SOCIETY-07 | reject | uncheckable | | 0 of 2 |
| SOCIETY-08 | revise | risk high | effect, campaign, O | 0 of 2 |
| SOCIETY-09 | revise | risk medium | predict, campaign, O | 1 of 3 |
| SOCIETY-10 | revise | risk low | effect, campaign, O | 1 of 3 |
| SOCIETY-11 | revise | risk low | effect, campaign, O | 0 of 2 |
| SOCIETY-12 | revise | risk medium | predict, compute, O | 3 of 4 |

## Rejections

**SOCIETY-02, out-of-scope.** The entry asks whether one of 46 fixed, published
variables passes a test on stock returns from January 2022 "to the latest available".
Nobody can submit a method. The window has no end, so the claimant picks the day, and
a pass can later turn into a fail. That is a bet on future returns, which the standard
refuses. Neither source could be opened.

**SOCIETY-04, uncheckable.** The check needs someone who holds the holdout outcomes to
score a submission. No such service was found. The README of the Challenge's
replication repository says: "Data required to replicate results are available through
the Office of Population Research Data Archive at Princeton University". So the holdout
outcomes are given out through that archive, and the condition that the code "never
used holdout outcomes" can be checked by nobody. The writer's notes drop two other
records for the same reason. The record's end is not defined either.

**SOCIETY-07, uncheckable.** The only check is one survey round, after the last
transfer of the 12-year arm, by the one team. No source seen gives that date or shows
that such a round is planned or registered. The entry states no tolerance, and no
magnitude could be sourced to make it an `effect` question. Neither source could be
opened.

## Changes of substance

**SOCIETY-01.** The draft let the claimant choose any 100 months after publication.
The window is now the first 100 month-ends after the document's date. The test
statistic is spelled out, and partial credit is cut to one case. The 100 months come
from arXiv:2507.14408, Table 8: "2009/03 - 2017/6, in total 100 periods".

**SOCIETY-03.** Checker `P` became `O`: the forecasts are scored on counts that do not
exist yet. "One model" now means unchanged code, refitted on newer data. Scoring is
pinned to the final annual counts and to the evaluation code as on 17 December 2026.
All three sources were opened and agree with the entry.

**SOCIETY-05.** The tolerance of 0.05 had no origin. It is now 0.04, the half-width of
the published interval (0.46, 0.54) in arXiv:2001.04507. The estimate may use no data
from ages below 114. About 600 person-years are needed, by binomial arithmetic.

**SOCIETY-06.** The second trial must test the same system, and its team must share no
author with the first. Partial credit for equality on the platform's own measures is
removed: arXiv:2512.23633 already reports it (66.2% against 60.7%).

**SOCIETY-08.** Kind `value` became `effect`, with a yes rule and a no rule on the four
age-4 outcomes at the next wave. No source could be opened. The next wave is not
confirmed, and it may already have reported. This entry has the highest answer risk.

**SOCIETY-09.** Reach `compute` became `campaign`: a yes needs about 100 new
replications, and nobody is known to be running them. Accuracy must beat the share of
the commoner outcome as well as 78%. The 73% (75 of 103) is confirmed in
arXiv:2102.00517. The 78% is not confirmed.

**SOCIETY-10.** Kind `value` became `effect`. The draft asked the experiment to report
90% power; that is a claim, not a test. The half-effect bound is now in the no rule.
Its origin is the power rule of the Social Sciences Replication Project, confirmed in
arXiv:2102.00517. Partial credit for scenario surveys is removed, because one exists.
The 2000 paper could not be opened, so the bound is a rule, not yet a number.

**SOCIETY-11.** Kind `value` became `effect`. Yes: both intervals wholly below zero.
No: at least one wholly above zero. The two tests must come from different publishers.
No source could be opened.

**SOCIETY-12.** The test is now read off the benchmark's own board. The leaderboard
file updated 16 December 2026 and its code were read. The superforecaster median scores
67.5. The best row scores 68.5, with 0.83 in the column "p-val Supers > Forecaster?".
No row has 0.99. The draft's "p below 0.05" and "200 shared questions" do not match
what the board prints. Checker `P` became `O`.

## For the auditor, highest risk first

1. SOCIETY-08: results of a wave after age 4 may be published. Nothing was opened.
2. SOCIETY-12: editions of the board before 16 December 2026 were not read.
3. SOCIETY-03: the final scores of the July 2024 to June 2025 window are probably out.
4. SOCIETY-06: a three-arm school trial with an outside test may exist.
5. SOCIETY-09: check that the 78% is a share of yes-or-no calls, and whether any
   replication programme is running.
6. SOCIETY-10: read the fine, the fee and the increase from the 2000 paper's tables and
   write the bound into the entry as a number.
7. SOCIETY-01, SOCIETY-05, SOCIETY-11: low risk. For SOCIETY-11, nothing was opened.

## Test cases

Five cases for each of the nine survivors, 45 in all, 29 of them borderline. Each
"why" quotes words that stand in the entry's Question, Counts or Checker paragraph.
