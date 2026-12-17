# Notes for the BODY entries (medicine and human biology), round one

Date of work: 17 December 2026.

## How the sources were seen

- `(seen: page)` means the paper or file was downloaded and read in this run, by one
  of the two routes that work from this machine (arXiv PDFs, raw GitHub files). The
  downloads are in `scratch/`.
- `(seen: search)` means a web search returned the link with a summary that supports
  the claim. Where the summary did not say which link carried which number, the
  attribution is by title and date only. This applies to BODY-05 sources 1 and 2 and
  to BODY-07 sources 2 and 3; a referee should confirm these first.
- The shared web-search quota ran out early. 11 searches were performed in all. Each
  Status paragraph says which of its queries were run and which were not. BODY-09,
  BODY-10, BODY-12 and BODY-13 had no web search at all: their openness rests only on
  the papers read, and they need the referee's search most.
- No other website could be opened from this machine.

## (a) Existing lists, blind tests, benchmarks and prizes found

Opened in this run:

- TADPOLE challenge. https://github.com/noxtoby/TADPOLE and arXiv:2002.03419.
  Prospective forecasts of diagnosis, ADAS-Cog13 score and ventricle volume for ADNI
  participants, scored on visits made after the deadline; evaluation scripts public.
- Brain-to-Text Benchmark '24. https://github.com/fwillett/speechBCI and
  arXiv:2412.17227. Word error rate on 1,200 held-out sentences decoded from
  intracortical recordings; evaluation server with hidden transcriptions.
- Brain-to-Text '25. https://github.com/Neuroprosthetics-Lab/nejm-brain-to-text. The
  same test for a second participant with 256 electrodes; hidden test labels.
- Yet Another ICU Benchmark (YAIB). https://github.com/rvandewater/YAIB and
  arXiv:2306.05109. Fixed cohorts and tasks (ICU mortality, acute kidney injury,
  sepsis, kidney function) across MIMIC-III/IV, eICU, HiRID and AUMCdb.
- EHRSHOT. https://github.com/som-shahlab/ehrshot-benchmark and arXiv:2307.02028.
  Few-shot evaluation of pretrained models on 15 classification tasks in longitudinal
  health records from one health system.
- Trial Outcome Prediction benchmark (HINT). arXiv:2102.04252 and
  https://github.com/futianfan/clinical-trial-outcome-prediction. Success or failure
  of drug trials by phase, with a split by date.
- Clinical Trial Outcome (CTO) dataset. arXiv:2406.10292. Automatically derived
  outcome labels for about 479,000 trials.
- TrialBench. arXiv:2407.00631. Trial datasets for several prediction tasks.
- Therapeutics Data Commons. https://github.com/mims-harvard/TDC. Datasets with fixed
  splits, metrics and leaderboards for therapeutics machine learning.
- PhysioNet/CinC Challenge 2019 scoring code.
  https://github.com/physionetchallenges/evaluation-2019. The utility score for early
  prediction of sepsis.
- FluSight forecast hub. https://github.com/cdcepi/FluSight-forecast-hub. Weekly
  quantile forecasts of influenza hospital admissions for each US jurisdiction, scored
  against reported admissions; a scoring rule for such quantile forecasts is described
  in arXiv:2005.12881.
- openVA. https://github.com/verbal-autopsy-software/openVA. Reference implementations
  of the cause-of-death algorithms for verbal autopsy (InterVA, InSilicoVA, NBC,
  Tariff).
- World Mortality Dataset. https://github.com/akarlinsky/world_mortality. All-cause
  deaths by week or month for 128 countries and territories.
- WHO excess mortality code and data. https://github.com/WHOexcessc19/Codebase. The
  model behind the WHO's estimates, with generated data.
- The Economist's excess-deaths model.
  https://github.com/TheEconomist/covid-19-the-economist-global-excess-deaths-model.
  Replication code for a rival set of estimates.
- International Database on Longevity and the Gerontology Research Group lists, as
  described in arXiv:2104.07843. Validated ages at death above 105 and 110.

Returned by search, not opened:

- NIA Interventions Testing Program. https://phenome.jax.org/centers/ITP. A standing
  protocol for mouse lifespan trials, with public survival data.
- OPTN/SRTR Annual Data Report. https://srtr.hrsa.gov/adr/2024/Kidney/. Registry
  figures for graft survival at fixed horizons.
- ARPA-H THEA programme. https://arpa-h.gov/explore-funding/programs/thea. A funded
  programme with a stated functional goal for whole-eye transplantation.

Recalled but not confirmed in this run (no search left), so given without links or
numbers: XPRIZE Healthspan; the DREAM challenges; the CAGI assessments of variant
interpretation; the Biomarkers of Aging Challenge. A later round should check them.

## (b) Ideas dropped

- HIV remission without a transplant: needs a current census of cases; no search left.
- Ovarian cancer screening with a mortality endpoint: only a new trial can answer it.
- Reconnecting a severed spinal cord: no decidable test with sourced thresholds found
  in the time.
- New antibiotic classes against Gram-negative bacteria: not searched; left for a
  later round.
- A cap on human lifespan and the mortality plateau: the reviews read
  (arXiv:2001.04507, arXiv:2104.07843) find a constant death rate after about age 108
  and no evidence of a cap; what remains is a dispute about data quality with no
  cheap checker.
- India's excess deaths in 2020-2021: a second estimate and a checker could not be
  sourced; BODY-13 took its place.
- A single influenza forecasting model beating the FluSight ensemble in consecutive
  seasons: may already be answered by recent season evaluations; could not check.
- Few-shot prediction of laboratory results on EHRSHOT: no threshold with an origin.
- Sepsis utility score at the unseen hospital of PhysioNet 2019: the hidden test set
  is not open for re-scoring.
- Records on Therapeutics Data Commons leaderboards (for example liver toxicity): no
  natural end and no one clearly waiting.
- Survival records for pig hearts, livers and lungs: numbers not confirmed in this
  run; one organ record is enough.
- The largest lifespan gain by any agent in the Interventions Testing Program, as a
  record: the combination results made the record value uncertain; rewritten as
  BODY-05.
- Trial outcome prediction as a retrospective record on the 2014 split: pretrained
  language models may have seen the outcomes; rewritten as BODY-12 on unfinished
  trials.
- Multi-cancer blood tests and vaccines whose trials are already running: the answer
  comes from waiting, not from work.
- Disputed public-health estimates (maternal deaths in the United States, deaths
  attributed to lead or to fine particles): not sourced in this run.
- Epigenetic-clock benchmarks: the repository file fetched held nothing usable.

## Weak points a referee should look at

- BODY-01: the one-year recipient's status after November 2026 is unknown; the record
  may have ended or grown.
- BODY-11: the 5.10% record comes from a paper revised in March 2026; the live
  leaderboard was not seen.
- BODY-12: a published model may already meet the figure on later trials; the entry
  also needs about a year of waiting after deposit.
- BODY-13: the WHO or others may already have published this comparison.
- BODY-09: the abstract and the results section of the source give different AUROC
  ranges; the entry uses the results section.
