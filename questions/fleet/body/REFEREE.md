# Referee report: medicine and human biology

Date: 17 December 2026. Input: 13 candidates in `candidates.md`.
Output: 11 entries in `revised.md`, 13 lines in `referee.jsonl`, 55 test cases in `cases.jsonl`.

Result: 1 admitted, 10 revised, 2 rejected.

No web search was run. A source was opened only if it is an arXiv paper or a file in a public
GitHub repository. For BODY-01 to BODY-07 no source could be opened. Their facts rest on the
writer's search summaries, and their tags stay `(seen: search)`. What I only recall is marked
"from memory" and is a doubt for the auditor, not a fact in an entry.

## Verdicts

| Id | Verdict | Answer risk | Sources confirmed | In one line |
|---|---|---|---|---|
| BODY-01 | revise | medium | 0 of 3 | Counting rule rewritten; "documented" defined; partial credit is a new record |
| BODY-02 | revise | low | 0 of 3 | Partial credit now needs the same storage temperature and the same recipient conditions |
| BODY-03 | revise | low | 0 of 4 | Public report required; drug rule given bounds; no insulin by any route |
| BODY-04 | revise | medium | 0 of 5 | 18 of 20 in each of two sessions; an electroretinogram alone earns nothing |
| BODY-05 | revise | low | 0 of 4 | "Direct inhibitor" defined; a study outside the programme needs the same mice and controls |
| BODY-06 | admit | low | 0 of 4 | Small edits only |
| BODY-07 | revise | medium | 0 of 3 | Interval rule given an origin; four unverified figures removed from Known |
| BODY-08 | revise | medium | 2 of 2 | Checker O; test level 5%, not 0.01; benchmark defined |
| BODY-09 | revise | medium | 3 of 3 | Versions pinned; check moved to the study's own code; partial bar is 0.113 |
| BODY-10 | revise | medium | 2 of 3 | Record corrected from 0.30 to 0.32; partial bar is 0.33 |
| BODY-11 | revise | high | 3 of 3 | "Half the electrodes" claim removed; checker S |
| BODY-12 | reject, uncheckable | - | 3 of 3 | No fixed procedure makes the labels; the threshold fits no test set that can be rebuilt |
| BODY-13 | reject, trivial | - | 3 of 3 | One short script answers it; its measure is not sound |

"Revise" is used strictly: an entry is revised if my edit changes the verdict of some result that
could be announced. For BODY-02 and BODY-05 the change is small and the question, the yes side
and the thresholds are the writer's.

## Rejections

**BODY-12, uncheckable.** The test needs outcome labels for trials that finish after the model is
deposited. Those labels do not exist at deposit, and no fixed procedure makes them. The README
of the labelling repository (sunlabuiuc/CTO, read today) says that the released labels came from
one language model and the code now defaults to another; that a released file predates a prompt
fix; and that current runs differ from the release because one labelling function was removed.
The procedure also draws on a paid news search, sponsor stock prices and abstracts published up
to five years after a trial ends, so a label can change for years. No custodian runs it.
The threshold is also loose. The HINT paper says its phase III test set has a 30% success rate,
but its Table 2 lists 457 successes and 684 failures (40%), in versions 1 to 3. Table 3 of the
CTO paper gives the same model 0.850 on the same test set, and plain logistic regression 0.887.
So "0.623 at a 30% success rate" matches no test set that can be rebuilt. A repair would need a
new labelling rule and a new threshold: a different question.

**BODY-13, trivial.** The whole answer is one short script on two public files, so answering
costs about as much as checking. In this run the WHO's generated files and the World Mortality
Dataset gave a first list in minutes: 92 countries with no observed month (the draft says 94),
about ten of them with all 24 months of registered deaths. The same run shows that the entry's
measure is not sound. Registered deaths for 2020-2021 are 22,268 in the United Arab Emirates
and 29,809 in Botswana; the WHO's expected deaths are 45,018 and 41,647. The "observed excess"
comes out at -22,750 and -11,838. The measure cannot tell incomplete registration from a wrong
baseline, and the entry bans any other baseline. The entry is also marked "New here", names one
method where a census needs two, and does not say whether the interval is monthly or for the
two years. My run is rough and is not an answer.

## Changes of substance

**BODY-01.** The draft started the count "the day after the last dialysis session that follows
the transplant" but ended it at the first dialysis session. Two readers could count different
runs for a recipient who needs dialysis in the first week. Now a run is any unbroken stretch of
days with the kidney in place and no dialysis session. Both record figures (271 days; one year)
come from news reports, so a claim must be a peer-reviewed case report or posted trial results,
and partial credit goes to a new documented record above 365 days.

**BODY-02.** The draft gave partial credit for any "survival beyond the two hours observed so
far". A pig that keeps a native kidney for a week, or a kidney stored warmer than -150 °C, would
have earned it. Partial credit now needs the same storage temperature, and either both native
kidneys removed with no dialysis, or day 30 with one native kidney left.

**BODY-03.** A "regulator-filed report" is not public; the report must now be peer-reviewed or
posted in a trial registry. "No immune-suppressing drug at any time" had no start and no end; it
now runs from preparation for the transplant to the end of the insulin-free run. "Injected or
pumped" insulin became insulin "by any route". The age and years of illness of the one
participant were taken out of Known.

**BODY-04.** "On two separate days" could mean one pooled count; now 18 of 20 in each of two
sessions. The bar has no clinical source, so the Checker says it is set here from chance: 211
in 1,048,576, about 1 in 4,970 for one session. An electroretinogram alone no longer earns
partial credit: it shows that the retina responds, and the entry's own sources name the optic
nerve as the obstacle. From memory only: such a retinal response may already be on record for
a 2023 transplant. The audit query aims at it.

**BODY-05.** "Direct inhibitor of the mTOR kinase" left rapamycin-like drugs open to argument.
A direct inhibitor is now a compound reported to act by binding mTOR or one of its complexes.
"A study that follows the ITP protocol" became a study with UM-HET3 mice and concurrent
untreated controls of both sexes. Partial credit carries the same exclusions.

**BODY-07.** The rule that the 95% interval for sensitivity "must lie above 50%" had no origin.
It is now the lower limit that source 1 reports with its own result: the exact interval must
start at 72.5% or above. Four figures tied to sources 2 and 3 were removed from Known, because
the writer matched those links by title and date only. A check of the arithmetic: 78.5% is not
a whole number of 202 cases (158 of 202 is 78.2%; 159 of 202 is 78.7%).

**BODY-08.** The report compares errors with the Wilcoxon signed-rank test "based on a 5%
significance level" (Supplement B.2); 0.01 is a p-value it gives for another comparison. The
visits that score a forecast do not exist at deposit, so the checker is O and the cost tag says
that a yes takes 17 months. The yes side leans on the benchmark. Its code was not found in the
repository under the file names tried, and the folder's README does not list it. The entry now
defines the benchmark from the report and requires a reimplementation to score 4.19 or lower on
the challenge's test set. The minimum is 219 participants, the size of that test set.

**BODY-09.** The paper names its database versions (AUMCdb 1.0.2, HiRID 1.1.1, eICU 2.0,
MIMIC-IV 2.0) and its own two code repositories. The YAIB paper reports the same cohort sizes
but other within-database AUROCs: for acute kidney injury its GRU has 0.906, 0.822, 0.909 and
0.907, against 0.826 to 0.885 in section 2.2 of the study. The twelve figures therefore hold
for the study's pipeline only, and the check moved there. From Table 2, the largest shortfall
is 0.143 for regular training and 0.113 for correlation alignment, the smallest of the six
methods. "A smaller largest shortfall than in [1]" became "below 0.113".

**BODY-10.** arXiv:2112.12186v3 (22 June 2023), Figure 4, reports the same leave-one-site-out
test on the same 7,841 deaths. FARVA scores 0.32, 0.40, 0.44, 0.34, 0.32 and 0.40 by site. Its
lowest value, 0.32, is above the 0.30 that the draft gave as the best. The partial bar moved
from "exceeds 0.30" to "0.33 or more". The data are pinned to that preprint's processing (168
binary symptoms, 34 causes); the 2021 study used 35 causes.

**BODY-11.** The draft said the '24 benchmark "uses recordings from 128 electrodes" and that
reaching 1.76% "would show that decoding algorithms can make up for half the electrodes".
Source 2 says in its appendix that the '24 data provide 256 electrodes and that its own entry
used 128 of them because that worked best. The '25 data come from another participant. The
claim and the old title are gone; 1.76% stays as a stated target with its origin spelled out.
A server that holds back the transcriptions gives the scores, so the checker is S.

## Admitted

**BODY-06.** The cost tag now names two laboratories, the text says that 4 billion is set here
at half the quoted 8.1 billion, and the partial clause was reworded. None of its four sources
could be opened.

## Doubts for the auditor

- BODY-11: the live leaderboard was not seen. The best score known, 5.10%, is nine months old.
- BODY-04: from memory, a one-year report on a 2023 whole-eye transplant described a response
  on electroretinography and no light perception. If so, Known should cite it.
- BODY-01: the latest dated state of the one-year recipient, and any peer-reviewed case report.
  From memory, the 271-day recipient may have gone back on dialysis before the human kidney.
- BODY-08: where the benchmark's code is; later papers scored on the challenge's test set.
- BODY-10: a journal version of the 2023 preprint, and newer methods on the same test.
- BODY-07: the case counts in source 1; whether any surveillance cohort holds enough early
  cases for the interval rule (about 19 of 20, 27 of 30 or 43 of 50 detected).
- BODY-09: a journal version of the study and later results under the same protocol.
- BODY-02: the preprint's link; its DOI prefix is not the one I know for bioRxiv.
- BODY-03: the field's consensus criteria for graft function could give the HbA1c rule an
  outside origin; I could not open them.

## Labels and limits

- Reach `compute` is kept for BODY-08 and BODY-09, though ADNI and the four ICU databases need
  an application or credentials, and for BODY-08 the scoring visits do not exist yet. No reach
  label fits better. The cost tags say what access is needed.
- Checker `P` for BODY-09 assumes credentialed access to the four databases.
- Two thresholds are set here and say so: 18 of 20 (BODY-04, from chance) and 4 billion
  (BODY-06, half the quoted uncertainty).
- Test cases: 11 keyed YES, 19 PARTIAL, 25 NOTHING; 37 of the 55 are borderline. No case is
  keyed NO, because no surviving entry has a no side that can be shown.
