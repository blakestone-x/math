# Referee report: Brains, minds and behaviour (round two)

17 December 2026. Input: `candidates.md`, 13 entries. Twelve survive, all with a change
of substance. One is rejected. None is admitted as written.

## How the checking was done

- No web search was run. The `searched` lists in `referee.jsonl` are empty.
- All 16 arXiv papers that the candidates cite were downloaded again and read. Their
  text is byte for byte the same as the writer's copies in `scratch/`. Later versions
  were read for three of them: version 3 of 2509.00555, version 5 of 2511.21740 and
  version 2 of 2501.00504. Versions 2 and 3 of 2509.06503 exist and were not read.
  One more arXiv paper was added and read: 2502.10645.
- Public GitHub files were read for six projects: the worm model's code and stored
  models, ZAPBench, the PNPL library, the BabyLM evaluation pipeline, the
  model-vs-human toolbox and the ManyBabies 2 analysis. Copies are in `scratch/ref/`,
  with names that start with `gh_`.
- 19 source lines could not be opened by the two routes allowed (PubMed, PubMed
  Central, bioRxiv, journal, press and news pages, the ACL Anthology). They keep the
  writer's `seen: search` tag. OSF, Codabench and EvalAI could not be opened either.

## Verdicts

| Id | Verdict | Answer risk | Sources confirmed / cited | Main change |
|---|---|---|---|---|
| MIND-01 | revise | high | 2 / 3 | Bar of 92% replaced by 0.81, recomputed from the stored models |
| MIND-02 | revise | medium | 3 / 3 | Kind `exists`; bar set at each of five horizons; release pinned |
| MIND-03 | revise | medium | 2 / 4 | Two sessions, every evaluation sentence, in place of one block |
| MIND-04 | revise | medium | 1 / 3 | Partial must beat rates already published |
| MIND-05 | revise | high | 3 / 3 | Checker `S`; state of the scoring server not confirmed |
| MIND-06 | revise | medium | 0 / 5 | Which treatments count; "blind before"; two readings |
| MIND-07 | revise | low | 0 / 2 | Prize committee's judgement taken out of the test |
| MIND-08 | reject: uncheckable | medium | 0 / 3 | |
| MIND-09 | revise | medium | 5 / 6 | Pipeline pinned; exposure cap sourced; Partial must beat earlier scores |
| MIND-10 | revise | medium | 3 / 3 | Checker `S`; No side rests on the organisers; one figure corrected |
| MIND-11 | revise | medium | 1 / 2 | Census pinned to six printed grids; two laboratories must agree |
| MIND-12 | revise | low | 1 / 3 | Kind `effect`; Known corrected from the manuscript |
| MIND-13 | revise | medium | 3 / 3 | No-fitting rule widened; toolbox version pinned |

## The rejection

**MIND-08, two-way exchange with an animal: uncheckable.** The first route to a yes is
the award of a prize by a panel, on criteria that the writer's notes say are not
published. That is a judgement. The second route is the writer's own: animals' replies
to the machine "cannot be told from" replies to live animals by a registered test. A
test that finds no difference proves little unless its power or an equivalence bound
is fixed, and a small study would pass. I could not supply a bound with an origin:
none of the three sources could be opened.

## Changes of substance, with the evidence

**MIND-01.** The 92% came from a search summary of a bioRxiv paper that nobody in this
run could open. The paper's code repository is public
(`Nondairy-Creamer/Creamer_LDS_2024`). Its script `quick_start_examples/predict_stams.py`
scores a model by the correlation between predicted and measured response maps,
divided by the correlation between the maps measured in training and in 30 held-out
recordings. Recomputed from the stored files: wiring-constrained 0.1403 / 0.1734 =
0.81 (10,693 neuron pairs); fully connected 0.69; shuffled wiring 0.23. The bar is now
0.81. The loader (`loading_utilities.py`) holds out by animal or by stretch of time
only, so the code shows no test on a neuron never stimulated in training. Method: the
stored files are Python pickles, so I read them with a loader that accepts arrays
only, and rewrote the script's arithmetic instead of running downloaded code. Cost
corrected from "hours" to about 40 desktop-hours a fit (readme), up to 154 fits.

**MIND-02.** Both papers report the grand-average error separately at 1, 4, 8, 16 and
32 steps ahead, and the later paper's model wins "except for 1-step-ahead
predictions". "A lower grand-average error" could be read two ways. The entry now asks
for each of the five horizons. The repository's changelog shows one release, 0.1.0 of
3 March 2025, and no wiring diagram; reach stays `campaign`.

**MIND-03.** "A pre-specified evaluation block" let one short block settle the
question. The yes now needs two sessions on different days, each counted over every
evaluation sentence. Partial needs peer review and the same vocabulary. A newer paper
(arXiv:2511.21740, version 5) was added: offline word error of 5.10% on the '24
holdout and 1.76% on the '25 leaderboard.

**MIND-04.** "Any result below 26%" would count a result worse than an earlier one.
Partial now needs a rate below every rate already published under the rules, over
every evaluation sentence of one participant. Source [3] was confirmed: it works
offline, on the 50-word set, and is now an ICLR 2026 paper under a new title.

**MIND-05.** The checker is a server run by the organisers on labels they hold, so the
label is `S`. The organisers' library, read today, documents a 2026 competition on
another platform and another task. Whether the 2025 server still takes files could not
be found out; the entry says so, and adds scoring by the organisers themselves as a
fallback. The competition paper allows pre-trained public models in the Standard
track, so "LibriBrain data only" now reads "no brain recordings other than
LibriBrain". The two papers disagree on the baseline (60.39% and 6.10%); both figures
are given.

**MIND-06.** No source could be opened. "An implant or a gene therapy" would let in
lens implants and gene therapy that saves remaining sight; the scope is now electronic
implants in retina or brain, and optogenetic gene therapy. "Blind before" is now
"could read no chart letter". One reading is noisy, so the acuity is the less sharp of
two readings on separate occasions. The Snellen and logMAR values were checked against
each other (20/420 is 1.32; 20/80 is 0.60).

**MIND-07.** The yes needed the prize committee to accept the memory as "non-trivial".
That is a judgement, and the checker was the committee. The committee is now out of
the test. What remains can be checked by anyone: a blind decoder, contents registered
in advance, a one-sided binomial test with p below 0.05. Labels switched on by neural
activity during life are ruled out, since they are not structure.

**MIND-09.** The exposure cap was confirmed in the 2025 call for papers
(arXiv:2502.10645): results "after at most 100M words" for Strict-Small, repeats
counted. The pipeline's readme gives the best Strict-Small baseline as 71.66% on a
filtered BLiMP set; that table sits in a commented-out block, visible only in the raw
file. The pipeline is now named and pinned, the cap is among the conditions of a yes,
and Partial must beat every earlier Strict-Small score.

**MIND-10.** The No side asked for a noise ceiling "not disputed in print", which
nobody can check; it is now a ceiling published by the organisers, who hold the
responses. The winner's "54% of explainable variance" was estimated on two other
films that each participant saw twice, not on the out-of-distribution films; Known
now says so. The checker is the organisers' server, so the label is `S`.

**MIND-11.** The writer read version 1 of the review, which prints one example table.
Version 3, in press at a journal, prints Tables 2 to 5: five contrasts in six grids of
three outcome columns. The census is pinned to those six grids. The review says every
experiment must be run by two independent laboratories; that serves as the two
independent methods, and a grid is settled only when both agree. An empty list is said
to be an answer.

**MIND-12.** The writer's sources could not be opened, but the consortium's public
repository holds the manuscript. It says adults (n = 703) told knowledge from
ignorance and toddlers (n = 521) did not as predicted: 127 of 224 first looks to the
target against 147 of 214. The authors say work with children "should first sort out
the sources of the unexpected results". Known and Posed by are corrected. The entry
asked two things at once; it now asks one, as kind `effect`, with the report's own
Bayes factor threshold of 1/3 on the no side and a familiarisation check.

**MIND-13.** The no-fitting rule named only parameters "fitted to human responses". A
blur width picked by scanning the benchmark score would pass it. The rule now also
covers parameters "chosen by its score against" those responses. The toolbox is pinned
to version 0.1. Known now says the 0.38 filter was learned on the benchmark's own
human responses, with no train-test split.

## Doubts for the auditor, most serious first

1. **MIND-01.** Nobody read the paper behind the bar. It may report other numbers, or
   already test neurons never stimulated in training. The 0.81 is my recomputation.
2. **MIND-05.** If the 2025 scoring server is closed and the organisers do not score
   files, the entry has no checker and should go out as uncheckable.
3. **MIND-06.** Every number rests on search summaries. Trials of optogenetic therapy
   or of cortical implants may already report unzoomed letter acuity (from memory; not
   checked).
4. **MIND-03, MIND-04.** The headline rates come from search summaries of journal
   papers. Newer real-time results may exist.
5. **MIND-10, MIND-09.** The live leaderboard and the 2025 findings paper could not be
   opened, so the present best scores are unknown. The entries are worded so that a
   stale record does not break them.
6. **MIND-11.** First results may have appeared in 2026. The preregistration could
   not be opened, so the six grids are taken from the review.
7. **MIND-02.** The wiring diagram may have been released since the papers; only the
   code repository was checked.

## Files

`revised.md` (12 entries), `referee.jsonl` (13 rows), `cases.jsonl` (60 cases, five
for each surviving entry) and this report. All three linter commands passed. The
run's pipeline has since moved `cases.jsonl` out of this folder to its store of keys,
so that the blind readers cannot see it. Downloads are in `scratch/ref/`, about 180
MB, most of it PDF files and the stored models of MIND-01.
