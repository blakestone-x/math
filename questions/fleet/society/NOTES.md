# Economics and society: notes for round one

Written 2026-12-17. `candidates.md` holds 12 entries, SOCIETY-01 to SOCIETY-12.

## How the looking-up went

The shared web-search quota ran out about ten minutes into the run. 18 queries were
answered; 27 more were refused. Every fact in the entries comes from an answered
query (`seen: search`) or from a paper or file opened by `curl` from the arXiv bucket or
from raw.githubusercontent.com (`seen: page`). Where an entry had only one answered
query, its Status says so and gives the second query that was refused, so that a
referee can run it. Nothing was written from memory.

Not confirmed, and worth a referee's first searches:

- SOCIETY-03: whether the final evaluation of the July 2024 to June 2025 window is
  published, and what it shows. The organisers said a second article would be finalised
  in autumn 2025. The entry asks for two future windows, so one good window does not
  answer it.
- SOCIETY-04: whether anyone has reported a holdout R-squared above 0.19 since 2023,
  and how a researcher now gets predictions scored on the holdout.
- SOCIETY-07 and SOCIETY-08: whether a pre-analysis plan for the endline (Kenya) and a
  funded wave after age 4 (Baby's First Years) exist. The entries are worded so that
  they stand either way.
- SOCIETY-12: the state of the ForecastBench tournament board in December 2026.

## (a) Existing lists, blind tests, benchmarks and prizes found

- ForecastBench, https://www.forecastbench.org (paper: arXiv:2409.19839). Questions about
  future events, generated automatically; forecasts by language models, the public and
  superforecasters are scored after resolution; leaderboard with a bootstrapped pairwise
  test. Checks forecasting skill with no possibility of leakage.
- VIEWS prediction challenge 2023/24, https://viewsforecasting.org/research/prediction-challenge-2023/
  (arXiv:2407.11045; code https://github.com/prio-data/prediction_competition_2023;
  dashboard https://predcomp.viewsforecasting.org). 13 teams, 24 models; forecasts of
  conflict fatalities as predictive distributions; scored by CRPS, ignorance score and
  mean interval score against named benchmark models; one true-future window.
- M6 forecasting competition (arXiv:2310.13357). 226 teams; live evaluation over twelve
  submission points on 100 traded assets; scores forecasts (ranked probability score)
  and investment decisions against an equal-weight benchmark. Checks whether anyone
  beats the market consistently. A finished contest, not a standing checker.
- Fragile Families Challenge (https://pmc.ncbi.nlm.nih.gov/articles/PMC7165437;
  follow-up arXiv:2310.12871). 160 teams, six life outcomes, a holdout of 1,591
  families, score R-squared on the holdout.
- PreFer, Predicting Fertility data challenge, https://stulp.gmw.rug.nl/prefer/
  (arXiv:2402.00705). Predicts who has a child in 2021-2023 from Dutch survey (LISS) and
  register data, with holdout scoring. Ended October 2024; final results not found.
- SCORE, https://www.cos.io/score. About 3,900 claims from the social and behavioural
  sciences; replications, reproductions and robustness checks; human forecasts
  (repliCATS, Replication Markets) and machine forecasts of replication. Main papers in
  Nature, 2026.
- Pooled replication prediction markets (arXiv:2102.00517; R package pooledmaRket).
  Beliefs and outcomes for 103 replicated findings; markets were right 73% of the time.
- Goyal, Welch and Zafirov's comparison of equity-premium predictors
  (https://ideas.repec.org/a/oup/rfinst/v37y2024i11p3490-3557..html). 46 variables, one
  benchmark (the prevailing historical mean), in-sample and out-of-sample tests to 2021.
  The field's standing test for a new predictor.
- Human Fertility Database comparison of forecasting methods
  (https://pmc.ncbi.nlm.nih.gov/articles/PMC6140540). 20 methods, 162 variants, 1,096
  birth cohorts from 29 countries, scored against the naive "freeze rates" baseline.
- International Database on Longevity, www.supercentenarians.org, with the R package
  https://github.com/lbelzile/longevity. Validated lifetimes above 105 or 110 from
  national agencies with documented sampling; the data on which claims about a limit to
  lifespan are tested.
- Reproduction at scale by AI-assisted workflows: political science, three top
  journals, 384 studies (arXiv:2602.16733); economics, 4,452 replication packages from
  five journals (https://www.nber.org/papers/w35782); reproduction from the paper and
  data alone, 48 papers (arXiv:2604.21965); REPRO-Bench for agents (arXiv:2507.18901).
- StudentBench, https://studentbench.org (arXiv:2609.28470). Public platform that
  measures learning gains from AI tutors against human tutors and a control, on GRE
  questions.
- Summer-learning replication data: the federal ECLS-K:2011 cohort is public; the NWEA
  and Renaissance data used beside it cannot be shared
  (https://sociologicalscience.com/download/vol_10/march/SocSci_v10_251to285.pdf).

Not found in this run, so not listed with links: a field-wide list of open problems in
economics comparable to the mathematical ones; a prize with written criteria in this
field.

## (b) Ideas dropped

- Trend of the US top 1% income share (Piketty, Saez and Zucman against Auten and
  Splinter): the gap comes down to named treatments (underreported income, retirement
  income, government spending), but no dataset and test were found that both sides
  accept, and the field rule on politically contested questions then excludes it.
- Census of which economics replication packages reproduce: done at scale in 2026 (see
  the workflows listed above).
- Completing cohort fertility more accurately than "freeze rates": four methods already
  beat the baseline in the 2018 comparison, and the study could not be opened to fix an
  exact protocol for a post-publication test. A good candidate for round two.
- Long-run effects of school deworming in Kenya at the next follow-up: quota ran out
  before any fact could be confirmed.
- Long-run follow-up of the Tennessee pre-kindergarten lottery study: same reason.
- Record match rate for linking historical censuses against hand-linked truth: same
  reason; the name fields are licensed, not public. This was the planned entry for
  quantitative history, which the list now lacks.
- Inflation forecasts against the Survey of Professional Forecasters: same template as
  SOCIETY-01 and SOCIETY-02; dropped for spread.
- Post-publication returns of stock-market anomalies: return data are licensed, and the
  decay after publication is already measured.
- M4 and M5 accuracy records: test sets public for years, so new scores cannot be
  trusted to be out of sample.
- A second M6-style test of beating the market: needs a new live contest; no standing
  checker.
- Predicting effect sizes of unpublished survey experiments with language models:
  overlaps SOCIETY-09; not searched.
- Death toll of the 1918 influenza in India; excess deaths in recent pandemics by
  country: wide ranges but no agreed checker.
- Employment effect of minimum wages; wage effect of immigration: stand-ins for
  political disputes without a test both sides accept.
- Labour share, markups, elasticity of substitution between capital and labour:
  disagreements that are partly about definitions.
- Authenticity of the oldest validated lifespan: about a named person.
- When world population peaks; whether anyone will reach 125: forecasts.
- Election forecasting, prediction markets against polls: few independent elections,
  and partisan salience.
- Many-analyst studies (same data, many teams, scattered results): they show the
  problem but supply no checker for the underlying question.
- Income gap in summer learning: a second question; SOCIETY-11 keeps only the mean
  change.
- Machine parity with superforecasters, as opposed to a lead: parity is already claimed
  and disputed, and "parity" has no agreed test; SOCIETY-12 asks for a lead.
