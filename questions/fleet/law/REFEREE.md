# Referee report: Law and public rules (round two)

17 December 2026. Thirteen candidates: none admitted as written, eleven revised, two
rejected. No web search ran. Every source with an arXiv number or in a public GitHub
repository was opened and read against the entry. Sources that could not be opened keep
the writer's tag. Recall was used only to write doubts, never to add a fact or to reject.

## Verdicts

| Id | Verdict | Reason | Answer risk | Sources confirmed | Kind, checker |
|---|---|---|---|---|---|
| LAW-01 | revise | | low | 3 of 4 | record, P |
| LAW-02 | reject | not-wanted | | 1 of 4 | |
| LAW-03 | revise | | medium | 3 of 3 | all, P |
| LAW-04 | revise | | medium | 2 of 2 | census, P |
| LAW-05 | reject | trivial | | 3 of 3 | |
| LAW-06 | revise | | medium | 2 of 4 | census, T |
| LAW-07 | revise | | medium | 0 of 3 | census, T |
| LAW-08 | revise | | low | 3 of 3 | exists, P (was predict) |
| LAW-09 | revise | | high | 2 of 3 | exists, P (was predict) |
| LAW-10 | revise | | medium | 2 of 3 | record, P |
| LAW-11 | revise | | medium | 0 of 4 | exists, O |
| LAW-12 | revise | | medium | 4 of 4 | census, P |
| LAW-13 | revise | | low | 3 of 3 | exists, T |

## Rejections

**LAW-02, not-wanted.** The people named as posing it already do this in public, as daily
work. The policyengine-taxsim repository (read today) compares the two engines on 111,347
records a year for 2021 to 2025 and publishes every record. Its contributor instructions
require quoted statute or form text for each claimed cause. Since 8 December 2026 the
bundled TAXSIM is built from PolicyEngine's own copy of the source, so one team patches
both engines. The entry pins no version, and policyengine-us had seven releases dated
today: a census of one version pair is out of date within a day.

**LAW-05, trivial.** The entry's own cost tag is "minutes of computing". The answer is one
run of two short scripts over XML that already marks each reference and each status. The
check is the same run, so answering costs what checking costs. The paper named as poser
does not ask for this list.

## Changes of substance

**LAW-01.** The family is fixed by named inputs; "one or two adults" and "other inputs at
defaults" left the household structure open. Partial needs a fall above 0 and above every
earlier published fall. Checked in the repository: the 1,000-dollar step, version 2.235.2,
and take-up variables that default to true, so a rerun gives the same number.

**LAW-03.** "Every scope" replaces "every top-level scope". Inputs must pass the program's
assertions; breaking one counts as nothing. The interpreter is pinned. Found in the
prologue: the program now asserts that a room is never held in co-tenancy, so the reported
conflict is already shut out.

**LAW-04.** The date bound moved into the question, with its origin in the paper (10 of 16
comparisons arise only before 2023). The two methods are named: a witness for each item,
and a static analysis rerun by a second party for the rest. An empty list is an answer.
The checker flips the rounding rule of every scope at once.

**LAW-06.** Pinned to both texts as of 17 December 2026. Two parsers written apart must
agree. Open ranges and absent sections go to a list kept apart. Kept with doubts: it is
near a mechanical job, and nobody is on record as asking for it.

**LAW-07.** Pinned to one release point. Conduct "forbidden or required". Offences defined
only by a regulation give no row. One-team tables get nothing. No source could be opened;
Known says its figures come from search summaries.

**LAW-08.** Relabelled `exists`: the expected outputs are public, nothing is held back.
Restricted to a language model run by the benchmark's public harness with its prompt
unchanged, because the README says hand-built tax engines already do the task. Partial
bound moved from 42 to 44 cases: one leaderboard row has 89.80 percent of 49 cases. Cost
per return corrected from the leaderboard table.

**LAW-09.** Relabelled `exists`. The partial bound was wrong. The candidate's "81 with 6
abstentions, the best mix reported so far" is one row of table 3 of the paper, from the
setting with hand-written encodings that the entry rules out, and is not the best there
(87 correct). The best without them is 76 of 100 (table 2); the bound is now "more than
76". Any hand-written rules for the nine sections now count as nothing.

**LAW-10.** The instance is defined from Census files. The candidate's "data file of the
short-bursts study" was not found in the study's public repository: the run script reads
a private path and the data folder is ignored. The 33-district plans were not found
either. "All but one instance" was removed from Known: the README read says that every
2020 instance is solved and that no results are given for Hawaii.

**LAW-11.** The question now asks what the Supreme Court holds, with no date, so it is a
question of law and not a bet. Yes, No, Partial and Nothing are tied to kinds of ruling.
No source could be opened; Known says so. Two links carry a party's surname because they
are the court's own file names.

**LAW-12.** The family can now be enumerated: wages in steps of 500 euros, about 645,000
households, against about 160 billion couples before. OpenFisca-France is pinned to
177.1.9 and Mlang to its master branch of today. Fixed inputs are stated. Two harnesses
written apart replace one script.

**LAW-13.** Yes needs a text that states the ceiling for a room held in co-tenancy or
gives one article priority; before, Article 8 or 16 itself could be read as a yes. Known
corrected against the order as held in the Catala repository (90 or 75 percent in Article
8; 75 percent in Article 16).

## For the auditor

- Highest risk: LAW-09. The 76 dates from a paper last revised in February 2026.
- LAW-11: a grant of certiorari in December 2026 would already be partial progress.
- LAW-07 and LAW-06: from recall only, an official list of federal crimes may have been
  ordered by statute, and the official table of authorities may make LAW-06 a simple join.
- LAW-01: no baseline was computed; the engine could not be installed here.
- LAW-08: read today, so low risk today; the leaderboard moves within weeks.

## Trust

Most trusted: LAW-13. The poser, both texts and the test are on the page, and all three
sources were confirmed. Least trusted: LAW-06, for the reasons given above.
