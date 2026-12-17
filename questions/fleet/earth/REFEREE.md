# Referee report: Earth, climate and living systems (EARTH-01 to EARTH-13)

The referee of this field was cut off by a usage limit before it wrote its report: the
twelve surviving entries in `revised.md` and the sixty test cases in `cases.jsonl` are
its own work, while the verdict table below, the audit fields in `referee.jsonl` and
the reason given for the one rejection were reconstructed afterwards, by a second
hand, from the candidate and revised texts, with a few of the sources opened again to
check the numbers the revision changed.

## Verdicts

| Id | Verdict | Reason | Answer risk | Sources checked / confirmed |
|---|---|---|---|---|
| EARTH-01 | revise | | medium | 3 / 2 |
| EARTH-02 | revise | | low | 3 / 0 |
| EARTH-03 | revise | | medium | 3 / 1 |
| EARTH-04 | revise | | medium | 3 / 0 |
| EARTH-05 | revise | | high | 4 / 1 |
| EARTH-06 | revise | | medium | 2 / 0 |
| EARTH-07 | revise | | high | 3 / 1 |
| EARTH-08 | revise | | medium | 3 / 1 |
| EARTH-09 | reject | uncheckable | | 2 / 0 |
| EARTH-10 | revise | | high | 6 / 1 |
| EARTH-11 | admit | | low | 3 / 0 |
| EARTH-12 | revise | | medium | 4 / 0 |
| EARTH-13 | revise | | medium | 3 / 0 |

One admitted, eleven revised, one rejected. Sources counted are those cited by the
entry in its final wording. The sources marked confirmed were opened again while this
report was written, by the two routes the run allows; the referee's own reading is
recorded in each entry's Status paragraph and is not counted here.

## The rejection

**EARTH-09, global terrestrial gross primary production, 120 or 157 PgC per year:
`uncheckable`.** The referee's own evidence was lost, so this reason is a later
reading of the candidate against the standard. The entry's checker has the groups
that keep the tracer and satellite products recompute their own numbers, and then
"a community assessment such as the Global Carbon Budget acts as referee": no
custodian, no procedure and no program, so whether three estimates agree within
10 PgC per year would be settled by a body's judgement, and checking would cost what
answering costs. A second weakness, not the reason given: both sources are
bibliographic records of one 2024 paper, neither openable by this run's two routes,
and the satellite-driven figure of about 120 PgC per year carries no source of its
own under "Known".

## Changes of substance

**A soft bar made numerical.** EARTH-01 replaced "at least as many consistency tests
as ETAS" with a daily pass rate at least ETAS's published one in three named tests on
the five catalogues the benchmark tests, fixed the seeds at 0, 1 and 2 and restated
the cost as machine-years. EARTH-07 moved the end of the record from a median of 0.74
to at least 0.76, the gauged-basin ensemble median of the 2019 benchmark. EARTH-08
re-anchored its partial threshold at 0.8 °C, half the published gap. EARTH-12 now asks
the 15N gain to exceed twice the standard error of the difference.

**Who may check, and on what.** EARTH-03 bars two routes from one laboratory and bars
the ideal Lorenz number. EARTH-08 requires two groups sharing no author and priors
sharing no climate model. EARTH-04 split the two yes routes and now wants an iridium
anomaly together with shocked quartz or spherules, where the candidate took any one of
the three. EARTH-13 names the control (untransformed cultivar or null segregants in
the same trial) and excludes changed regulators. EARTH-12 excludes a housed microbe or
a transplanted nitrogen-fixing organelle.

**Scores and baselines pinned to the service that runs them.** EARTH-05 spells out the
Quest's own aggregation and adds its package at version 3.32; EARTH-10 drops the
candidate's fallback of computing the null itself and uses the challenge's own
`climatology` baseline and continuous ranked probability score, over a stated spring
window with complete coverage; EARTH-06 makes the unit one contributor's filed July
entries and has the damped-anomaly benchmark recomputed from data available before
each July deadline.

**Labels and leakage.** EARTH-02 became `effect` and `campaign`, since the test waits
on 90 new magnitude-7 earthquakes, and now counts only if the event rule, cutoff date,
draw count and code were deposited and timestamped before the stack was computed.
EARTH-01 and EARTH-07 added rules that nothing from a test period or a held-out basin
may enter training.

**Dates and versions.** The repository, package, preprint and dataset versions behind
EARTH-01, EARTH-03, EARTH-05, EARTH-07, EARTH-08 and EARTH-10 are now pinned by
version or by the date they were read, and the eight surviving entries that had a
second search query which never ran rewrote it as `Not run:`.

**EARTH-11 alone changed in no substance:** the temperature uncertainty must be
smaller than "the margin claimed above 122 °C" rather than "the margin claimed", and
its unrun query was relabelled.

## Left open for the auditor

The highest answer risk sits where a public record exists and was not read: the AI
Weather Quest leaderboard for the completed first year (EARTH-05), the score files of
the NEON challenge rounds after the one analysed in 2024 (EARTH-10), and the current
state of the CAMELS-US ungauged-basin record, whose nearest value of 0.726 is known
from a search summary only (EARTH-07). One doubt from the texts themselves: the search
query recorded in EARTH-08 names a third published cooling of about 7 °C that appears
nowhere in that entry's "Known".
