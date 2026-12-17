# Economics and society

9 open questions, admitted under [the standard](../STANDARD.md). "Open" means: as far as the recorded searches found on the date given in each entry.

## SOCIETY-01 · Exchange rates: beating the random walk after publication

`kind: predict` `reach: compute` `checker: P` `cost: minutes to check; a new model must wait 100 months`

**Question.** Is there a model, fully specified in a dated public document, whose one-month-ahead point forecasts of the month-end exchange rates of nine currencies against the US dollar have lower pooled mean squared error than the no-change forecast over the first 100 month-ends after the document's date?

**Counts as an answer.** Yes: forecasts for EUR, JPY, GBP, CHF, CAD, AUD, NZD, SEK and NOK against USD, from data available at each forecast date, parameters updated only by the document's rule; over the first 100 month-ends after the document's date, pooled squared error of log rates below the no-change forecast's; equal accuracy rejected at the conventional 5% level (one-sided Diebold-Mariano test on the 100 monthly sums of loss differences); lower error for at least five pairs, a majority. No: cannot be shown; a failed model leaves the question open. Partial: every condition met except the 5% test. No other partial credit.

**Checker.** Anyone with the model's code: take each currency's last daily rate of the month from FRED, the public source used in [2], rerun the forecasts month by month and compare squared errors of log rates. The test statistic is the mean monthly loss difference over its standard error, with no lag correction, and must exceed 1.645. Minutes of computing. The 100 months is the shortest out-of-sample window in [2]. A document dated before September 2018 can be checked today.

**Known.** Meese and Rogoff (1983) claimed that no model systematically beats the random walk, and Rossi (2013) confirmed it thirty years on, both as summarised in [2]. A 2025 Federal Reserve working paper testing ridge regression with random Fourier features on eight dollar pairs concludes that the puzzle persists [1]. Fan, Maneesoonthorn and Song (2025) report predictive distributions and squared errors ahead of the random walk for the pound on a window from November 2000 to June 2017, which precedes their paper [2]. A 2025 Reserve Bank of Australia paper rejects the random walk for period-average rates in real-time data [3].

**Posed by.** Meese and Rogoff (1983), restated by Rossi (2013), as cited in [2]. Sharpened here: the nine pairs, the one-month horizon, the pooled test, and the rule that the test window is the 100 months after the model's publication.

**Why it matters.** Central banks, exporters and investors hedge on exchange-rate forecasts; a yes would end a forty-year negative result of international economics.

**Status.** Open as of 2026-12-17. Searched: "exchange rate forecasting random walk out-of-sample Meese-Rogoff puzzle 2025 survey still holds"; "exchange rate forecasting models tested on data after their publication date beat random walk one-month horizon". Read: the paper [2]. Reported: two papers beat the random walk on point forecasts, each on a window before its own publication [4]. Nearest result: none on a window after publication [2][3].

**Sources.**
1. Kilić. Working paper testing ridge regression with random Fourier features against the random walk for dollar exchange rates. Finance and Economics Discussion Series 2025-089, Federal Reserve Board, 2025. https://www.federalreserve.gov/econres/feds/files/2025089pap.pdf (seen: search)
2. Fan, Maneesoonthorn, Song. A New Perspective of the Meese-Rogoff Puzzle: Application of Sparse Dynamic Shrinkage. Preprint, July 2025. arXiv:2507.14408 (seen: page)
3. Reserve Bank of Australia. Forecasts of Period-average Exchange Rates: Insights from Real-time Daily Data. Research Discussion Paper 2025-09. https://www.rba.gov.au/publications/rdp/2025/2025-09/full.html (seen: search)
4. Darvas and co-authors. Forecasting exchange rates of major currencies with long maturity rates. Bruegel working paper 2020-02, 2020; reported to beat the random walk on twelve pairs at short and long horizons. https://wordpress.bruegel.org/wp-content/uploads/2020/04/WP-2020-02-Zsolt-Darvas-Forecasting-Exchange-Rates-of-Major-Currencies-with-Long-Maturity-Rates.pdf (seen: search)

*Vetting.* Referee: revised; risk that an answer already exists judged low; audit search on 2026-12-17, "exchange rate forecasting models tested on data after their publication date beat random walk one-month horizon": unclear (No test on a window that starts after a model's publication date was returned, so the entry's central claim stands. But two results it does not mention are reported to beat the random walk on point forecasts: a Bruegel working paper by Darvas and co-authors (2020) on twelve major pairs at short and long horizons, and a 2024 Journal of International Money and Finance article in the same line whose out-of-sample window is reported as January 1990 to January 2023, which precedes publication; Molodtsova and Papell's Taylor-rule models are also cited as successful at the one-month horizon. What would settle it: reading those papers for the currencies and horizons covered, then rerunning one dated model over the first 100 month-ends after its publication date with the nine pairs and the one-sided Diebold-Mariano test the entry specifies). Sources: the referee opened and confirmed 1 of 3. Wording: two blind readers agreed with the referee's key on 5 of 5 test cases.

## SOCIETY-03 · Conflict deaths: beating the simple benchmarks twice

`kind: predict` `reach: compute` `checker: O` `cost: two 12-month windows after deposit, then the counts`

**Question.** Is there a model whose probabilistic forecasts of monthly state-based conflict fatalities per country, as counted by the Uppsala Conflict Data Program, score ahead of all four country-level benchmark models of the 2023/24 VIEWS prediction challenge on all three of its metrics, in each of two successive 12-month windows that begin after the forecasts are deposited?

**Counts as an answer.** Yes: one model, its code unchanged between the two windows though refitted on newer data, gives forecasts for every country-month in the challenge's format, deposited publicly before each window opens; in both windows it has lower mean CRPS, lower ignorance score and lower mean interval score than each of the four benchmarks (all zeros; last value with Poisson spread; the same country's last 12 months; a 240-month global bootstrap). No: cannot be shown. Partial: every benchmark beaten on every metric in one window that began after the deposit; or every benchmark beaten on CRPS alone in two such successive windows.

**Checker.** The challenge's public evaluation code [3], as it stood on 17 December 2026, run on the final annual Uppsala counts that cover each window, with the benchmarks regenerated from the organisers' definitions [1] on the same last month of data that the model used. One scoring run of minutes per window; anyone can repeat it once the counts are published. A yes takes two years after the first deposit, plus the wait for the counts.

**Known.** On the retrospective windows 2018-2023 the strongest country-level benchmark, the same country's last 12 months, scored CRPS 49.36, ignorance 0.65 and interval score 873.53 [1]. In the interim evaluation on those windows the lowest CRPS was 44.86, and two submitted models beat all four benchmarks on all three metrics [2]. The organisers note that scores vary considerably over time and that one year gives limited data [1]. The challenge's one future window ran from July 2024 to June 2025, with forecasts due by 23 June 2024 [1]; its final evaluation was not found.

**Posed by.** The VIEWS team at Uppsala University and the Peace Research Institute Oslo, who set the challenge and its benchmarks [1]. Sharpened here: every benchmark, every metric, country level, and two future windows because single-year scores vary.

**Why it matters.** United Nations bodies and governments ask for such forecasts for early warning [1]; a model that cannot beat "the same as last year" adds nothing to them.

**Status.** Open as of 2026-12-17. Searched: "VIEWS prediction challenge 2023/24 fatalities armed conflict uncertainty results benchmark models CRPS true future evaluation"; "VIEWS prediction challenge 2023/24 final results true future window July 2024 June 2025 models outperform benchmarks". Read: [1], [2], [3]. Nearest result: interim scores on 2018-2023 [2]; only one future window has been run.

**Sources.**
1. Hegre, Vesco, Colaresi and others. The 2023/24 VIEWS Prediction Challenge: Predicting the Number of Fatalities in Armed Conflict, with Uncertainty. Preprint, July 2024. arXiv:2407.11045 (seen: page)
2. Randahl, Vegelius. Forecasting Densities of Fatalities from State-based Conflicts using Observed Markov Models. Preprint, October 2024. arXiv:2410.12374 (seen: page)
3. Peace Research Institute Oslo. Evaluation functions and replication data for the prediction challenge, README as on 17 December 2026. https://raw.githubusercontent.com/prio-data/prediction_competition_2023/main/README.md (seen: page)

*Vetting.* Referee: revised; risk that an answer already exists judged medium; audit search on 2026-12-17, "VIEWS prediction challenge 2023/24 final evaluation true future window July 2024 June 2025 models beat benchmarks": nothing newer found. Sources: the referee opened and confirmed 3 of 3. Wording: two blind readers agreed with the referee's key on 5 of 5 test cases.

## SOCIETY-05 · The yearly risk of death at ages 114 and over

`kind: value` `reach: campaign` `checker: P` `cost: minutes to fit; many years of new validated records`

**Question.** Among people whose ages are validated under the procedures of the International Database on Longevity, what is the probability that a person alive at an exact age of 114 years or more dies within the following year, pooled over those ages, to within 0.04?

**Counts as an answer.** An estimate pooled over all validated person-years begun at exact ages of 114 and above, using no data from younger ages, from records collected under a documented sampling scheme, with truncation and censoring handled as in [2], whose 95% confidence interval has a half-width of at most 0.04. That is the half-width published for all ages above 108 in Italian data [1]. One such estimate settles it; anyone can recompute it from the database. Partial: an interval that meets every condition but the half-width and is narrower than any published before it; the first one published counts.

**Checker.** Anyone: download the database (registration is free) and estimate the one-year death probability for the age band with the public R package named in [2]; minutes of computing. At a risk near one half, a half-width of 0.04 needs about 600 validated person-years begun at 114 or over (binomial arithmetic), so the cost lies in validating more records, country by country, and in waiting for them.

**Known.** Fits to Italian and French records find a constant hazard above age 108: 0.69 per year (95% interval 0.62-0.77) and 0.71 (0.66-0.76); in the Italian data the chance of surviving one more year is 0.5 (0.46-0.54) [1]. In 2019 the database held 860 people who had reached 110 [1]. A 2021 review finds remaining life after 109 exponentially distributed [2]; Barbi and others reported a plateau above 105 [3]. Assuming constant yearly death probability after 110, Lenart and others give 0.491 (0.474-0.508) from Gerontology Research Group records, not validated under [2]'s procedures, and call data after 114 too sparse [5].

**Posed by.** The 2021 review, which calls plateauing "a central issue": does the force of mortality become constant, or keep increasing [2]. Sharpened here: one age band deep in the tail, one number, and a tolerance taken from the published interval.

**Why it matters.** Whether lifespan has a practical cap turns on this number; demographers, pension actuaries and biologists of ageing extrapolate from it.

**Status.** Open as of 2026-12-17. Searched: "mortality plateau supercentenarians International Database on Longevity constant hazard after 108 Belzile limit human lifespan 2024 2025"; "annual probability of death at ages 114 and over supercentenarians confidence interval International Database on Longevity". Read: [1], [2], [4], [5]. Nearest result: 0.491 (0.474-0.508), pooled from age 110 on unvalidated records [5]; none for 114 and over alone.

**Sources.**
1. Belzile, Davison, Rootzén, Zholud. Human mortality at extreme age. Preprint, October 2020. arXiv:2001.04507 (seen: page)
2. Belzile, Davison, Gampe, Rootzén, Zholud. Is there a cap on longevity? A statistical review. Preprint, April 2021. arXiv:2104.07843 (seen: page)
3. Barbi and others. The plateau of human mortality: demography of longevity pioneers. Science, 2018. https://pmc.ncbi.nlm.nih.gov/articles/PMC6457902 (seen: search)
4. Rootzén, Zholud. Human life is unlimited - but short. Preprint, August 2017. arXiv:1708.02184 (seen: page)
5. Lenart, Aburto, Stockmarr, Vaupel. The human longevity record may hold for decades. Preprint, data as of 25 September 2017. arXiv:1809.03732 (seen: page)

*Vetting.* Referee: revised; risk that an answer already exists judged low; audit search on 2026-12-17, "annual probability of death at ages 114 and over supercentenarians confidence interval International Database on Longevity": a newer result was reported and the entry was updated (No interval for ages 114 and over was found, but the search surfaced a tail estimate the entry does not mention, and reading the paper confirms it: Lenart, Aburto, Stockmarr and Vaupel (arXiv:1809.03732, data as of 25 September 2017) report that, assuming a constant annual death probability after age 110, Gerontology Research Group data give 0.491 with a 95% interval of 0.474 to 0.508, a half-width of 0.017, and state in the same passage that data after 114 are too sparse to estimate mortality reliably and that IDL-based work covers ages 110 to 114 only. It does not meet the entry's conditions, since the data are GRG rather than IDL-validated and the estimate pools from age 110, but it is a narrower published tail interval than the 0.5 (0.46 to 0.54) the entry calls its nearest result, so Known and the nearest-result line should cite it). Sources: the referee opened and confirmed 3 of 4. Wording: two blind readers agreed with the referee's key on 5 of 5 test cases.

## SOCIETY-06 · An AI tutor that matches a human tutor on an external test

`kind: exists` `reach: campaign` `checker: O` `cost: two three-arm school trials, about a school year each`

**Question.** Is there an AI tutoring system, with no person reviewing its messages, that raises school pupils' scores on an externally set standardized test by at least as much as one-to-one human tutoring of the same subject and scheduled time, in a preregistered randomized trial in which the human-tutored arm itself outscores the untutored control?

**Counts as an answer.** Yes: a preregistered school trial with three randomized arms (AI tutor; one-to-one human tutoring, in person or online; usual teaching); outcome a standardized test not written by the provider; human arm above control at the conventional 5% level; AI arm above control at that level, its point estimate at least as large as the human arm's; and the same pattern for the same system in a second such trial by a team sharing no author with the first. No: cannot be shown. Partial: that pattern in one trial only. No partial credit for provider-set outcomes, adult learners or human-reviewed messages.

**Checker.** The trial itself: registration before enrolment, test administration by the schools or an outside body, and analysis by the registered plan; a reader checks the registration and the three arm means against the report. A second team must repeat it with the same system. About one school year and several hundred pupils per trial.

**Known.** In a 2025 exploratory trial (165 pupils, five UK secondary schools) an AI tutor whose messages were supervised by human tutors did at least as well as human tutors on the platform's measures: 66.2% against 60.7% success on later problems [1]. A 2026 trial in ten UK schools (1,179 pupils) found AI and human tutoring similar on follow-up questions, but neither moved a broad standardized test after ten weeks [2]. A study of 2,383 adults reports statistically equivalent gains on GRE questions after one-hour sessions [3]. Human tutoring averages 0.37 standard deviations in a meta-analysis [4].

**Posed by.** Bloom (1984), who asked for teaching methods as effective as one-to-one tutoring [5]; the 2025 trial's authors ask for support that is both highly effective and broadly scalable [1]. Sharpened here: head-to-head arms, an external test, no human in the loop, a second trial of the same system.

**Why it matters.** School systems are buying AI tutors now, while human tutoring, the best-evidenced remedy for lost learning, costs too much to reach every pupil.

**Status.** Open as of 2026-12-17. Searched: "Bloom two sigma problem tutoring at scale randomized trial 2025 effect size standard deviations Kraft Schueler Falken meta-analysis large-scale"; "AI tutor versus human tutor randomized controlled trial 2026 head-to-head learning gains". Read: [1], [3]. Nearest result: the 2026 UK trial, where neither arm moved the standardized test [2].

**Sources.**
1. LearnLM Team, Google and Eedi. AI tutoring can safely and effectively support students: An exploratory RCT in UK classrooms. Preprint, November 2025. arXiv:2512.23633 (seen: page)
2. News report on the 2026 Eedi and Google DeepMind tutoring trial: 5 things you should know about new AI tutor study. https://www.wsbtv.com/news/5-things-you-should/6MNALY4B5A3IPNXW5B5BMTAB7Q/ (seen: search)
3. Northcutt, Hasmani, Feng and others. StudentBench: AI and human tutoring yield equivalent GRE learning gains. Preprint, September 2026. arXiv:2609.28470 (seen: page)
4. Nickow, Oreopoulos, Quan. Meta-analysis of tutoring experiments. NBER Working Paper 27476, 2020. https://www.nber.org/papers/w27476.pdf (seen: search)
5. Von Hippel. Two-Sigma Tutoring: Separating Science Fiction from Science Fact. Education Next, 2024. https://www.educationnext.org/two-sigma-tutoring-separating-science-fiction-from-science-fact/ (seen: search)

*Vetting.* Referee: revised; risk that an answer already exists judged medium; audit search on 2026-12-17, "randomized trial AI tutor versus human tutor versus control standardized test school pupils 2026 results": nothing newer found. Sources: the referee opened and confirmed 2 of 5. Wording: two blind readers agreed with the referee's key on 5 of 5 test cases.

## SOCIETY-08 · Later child outcomes of a monthly cash gift from birth

`kind: effect` `reach: campaign` `checker: O` `cost: one more wave of an existing trial of 1,000 families`

**Question.** In the Baby's First Years trial, which randomized about 1,000 US mothers with incomes below the poverty line to a monthly cash gift of $333 or $20 from their child's birth, does the larger gift change any of the four child outcomes that were primary at age 4, at the trial's first assessment wave after age 4?

**Counts as an answer.** The four outcomes are language, executive function, social-emotional problems and high-frequency brain activity; the test uses those that the wave measures, at least one. Yes: for at least one of them, the intention-to-treat estimate, under a plan registered before the wave's data were seen, with that plan's adjustment for multiple outcomes, has a 95% interval that excludes zero. No: each has such an interval that includes zero, with at least 891 families assessed, the size of the age-4 wave [1]. Effects on other outcomes do not count. Partial: each interval includes zero with fewer than 891 families assessed.

**Checker.** A later wave of the same trial, analysed by its registered plan; readers compare the report with the registration. Only the trial's team can run the assessments, because nobody else has the randomized families; a data release would let others recompute the estimates. Whether such a wave is funded or under way was not confirmed on the date of this entry.

**Known.** After the first four years (n = 891) the trial found no statistically significant impact on the four preregistered primary outcomes or on three secondary outcomes [1]. A companion paper reports no gain in maternal mental health, body mass index or reported child health [2]. Among possible explanations, the authors list that early cash support may not affect children's outcomes until later in their lives [1].

**Posed by.** The trial's investigators, in their age-4 report [1]. Sharpened here: the same four outcomes, the next wave, a registered plan, and a stated rule for what counts as a second null.

**Why it matters.** Legislatures deciding on child allowances cite this trial; a delayed effect and a lasting null lead to different budgets.

**Status.** Open as of 2026-12-17. Searched: "Baby's First Years cash transfer age 4 preregistered results child development follow-up age 6 age 8 wave"; "Baby's First Years age 6 follow-up results cash gift child language executive function". Reported: a registered plan for assessments at ages 6 and 8, target 800 families [3]. A wave of 800 cannot meet the no side's 891 assessed, so even a complete null there is partial.

**Sources.**
1. Baby's First Years study team. Report of the trial's preregistered outcomes after four years. NBER Working Paper 33844, 2025. https://www.nber.org/papers/w33844 (seen: search)
2. Companion randomized-trial report from the same study on maternal and child health outcomes. JAMA Pediatrics. https://jamanetwork.com/journals/jamapediatrics/fullarticle/2834896 (seen: search)
3. Registered statistical analysis plan for in-person assessments at ages 6 and 8, trial NCT03593356; reported target 800 families. https://cdn.clinicaltrials.gov/large-docs/56/NCT03593356/SAP_017.pdf (seen: search)

*Vetting.* Referee: revised; risk that an answer already exists judged high; audit search on 2026-12-17, "Baby's First Years age 6 follow-up results cash gift child language executive function": unclear (No age-6 outcome results were returned; the age-4 null (n=891, NBER WP 33844) is still the latest reported result. The search did return a registered Phase 2 statistical analysis plan for in-person assessments at ages 6 and 8 (reported target 800 families, 40/60 split, language, executive functioning and socioemotional skills, with a 2026-dated plan version) and an ICPSR entry reported to list the age-6 and age-8 data collections, so the wave the entry could not confirm appears to exist. Two things would settle it: a published age-6 outcomes paper or preprint giving adjusted intervals for the four primary outcomes, and whether the wave's achieved sample reaches the entry's 891-family bar, since the reported target of 800 would leave even a complete null as partial under the current no rule). Sources: the referee opened and confirmed 0 of 2. Wording: two blind readers agreed with the referee's key on 5 of 5 test cases.

## SOCIETY-09 · Machines that predict replication as well as expert crowds

`kind: predict` `reach: campaign` `checker: O` `cost: about 100 new preregistered replications; years`

**Question.** Is there an automated method that predicts whether the main claim of a published social-science paper will replicate, at least as accurately as the best human forecasting method of the SCORE programme, on preregistered replications completed after the predictions were deposited?

**Counts as an answer.** Any credit needs yes-or-no predictions for at least 100 claims, no person judging individual claims, and a share correct above the floor: the larger of the share of those claims that replicated and the share that did not. At or below the floor, nothing counts. Yes: at least 78% correct on claims an independent replication programme chose, predictions deposited publicly before any of those replications had a result. No: cannot be shown. Partial: as for yes, but 73% to below 78% correct; or at least 78% correct on replications published before the predictions and not used to fit the method.

**Checker.** A replication programme independent of the claimant runs preregistered replications after the predictions are deposited; anyone can then repeat the count. A claim replicates when its replication reaches the preregistered significance level in the original direction. 78% is SCORE's best human rate [1]; 73% is what earlier prediction markets reached on 103 pooled claims, hence the 100 [3]. No such programme was confirmed running on the date of this entry. The replications are the cost: months of work per claim.

**Known.** SCORE reported in 2026 that 49% of 164 papers replicated by the significance criterion, with replication effect sizes about half the originals; its human methods, repliCATS and Replication Markets, reached 76% and 78% by their best metric, and machine predictions gave weaker evidence than earlier studies had suggested [1][2]. Earlier prediction markets called 75 of 103 replication outcomes correctly (73%), counting a final price of 0.50 or more as a prediction of success [3].

**Posed by.** The SCORE programme, funded by DARPA and coordinated by the Center for Open Science, which tested human and machine predictions of replication [1][2]. Sharpened here: the bar is the best human rate, on results that did not exist when the predictions were made.

**Why it matters.** Journals, funders and policy analysts cannot replicate everything; a cheap, accurate predictor would tell them which findings to trust or to recheck.

**Status.** Open as of 2026-12-17. Searched: "SCORE project replication results 2025 2026 social behavioral sciences replication rate prediction algorithms accuracy Center for Open Science". Not run: "machine learning predict replication outcomes accuracy versus prediction markets 2026". Read: [3]. Nearest result: SCORE's own machine predictions, weaker than its human methods [2].

**Sources.**
1. Center for Open Science. Large-Scale Collaboration Releases New Findings on Research Credibility. News release, 2026. https://www.cos.io/about/news/large-scale-collaboration-releases-new-findings-on-research-credibility (seen: search)
2. News release on the SCORE papers in Nature, 2026. https://www.eurekalert.org/news-releases/1121267 (seen: search)
3. Gordon, Viganola, Dreber, Johannesson, Pfeiffer. Predicting replicability: analysis of survey and prediction market data from large-scale forecasting projects. Preprint, 2021. arXiv:2102.00517 (seen: page)

*Vetting.* Referee: revised; risk that an answer already exists judged medium; audit search on 2026-12-17, "language model predictions of replication outcomes deposited before preregistered replications accuracy versus prediction markets": nothing newer found. Sources: the referee opened and confirmed 1 of 3. Wording: two blind readers agreed with the referee's key on 4 of 5 test cases; the entry was repaired once, and a third reader then agreed on 5 of 5.

## SOCIETY-10 · Does a small fine for lateness increase lateness?

`kind: effect` `reach: campaign` `checker: O` `cost: one field experiment across day-care centres, months`

**Question.** When day-care centres introduce a small fixed fine for parents who collect their children more than ten minutes late, do late collections become more frequent than in centres without a fine, in a preregistered field experiment that assigns centres at random?

**Counts as an answer.** Measure: the ratio of late collections per enrolled child, fined centres to unfined, while the fine is in force, with its 95% confidence interval; analysis registered before data collection. The fine must be no larger, as a share of the monthly fee, than in the 2000 study [1]. Yes: the interval lies wholly above 1. No: the interval includes 1 or lies below it, and its upper limit is below 1 plus half the 2000 increase (the same ratio in the 2000 study, minus 1). Partial: such an experiment whose interval meets neither rule. No partial credit for scenario surveys.

**Checker.** The experiment's registration and its attendance logs: a reader checks that the analysis matches the registered plan, takes the fine, the fee and the 2000 ratio from that study's tables [1], and recomputes the new ratio from the released counts. Half the original effect is the smallest effect that the Social Sciences Replication Project powered its replications to detect [3]. Running it takes the cooperation of a few dozen centres for some months.

**Known.** Gneezy and Rustichini (2000) introduced a fine for arriving more than ten minutes late in some Israeli day-care centres, keeping four others as controls; late collections rose in the fined centres and did not fall after the fine was removed [1]. A later replication with scenario surveys on an online labour platform, not a field experiment, did not reproduce the result: respondents anticipated less lateness under a fine [2]. The Social Sciences Replication Project gave its replications 90% power to detect half the original effect size in its second stage [3]. No preregistered field replication was found.

**Posed by.** New here as a registered field test. The 2000 result is a standard reference on fines and social norms [1], and its only replication found so far was a survey whose authors note it is not a field experiment [2].

**Why it matters.** Regulators, schools and employers set small fines expecting less of the fined behaviour; this result says they may get more.

**Status.** Open as of 2026-12-17. Searched: "Gneezy Rustichini A Fine is a Price preregistered replication daycare late pickup"; "preregistered field experiment late pickup fine day-care centres replication A Fine is a Price". Read: [3], for the power rule. Reported: a listing of a second day-care study by the same authors, same design, not preregistered [4]. Nearest result: the survey replication, which did not reproduce the effect [2].

**Sources.**
1. Gneezy, Rustichini. A Fine is a Price. Journal of Legal Studies 29(1), 1-17, 2000. https://ideas.repec.org/a/ucp/jlstud/v29y2000i1p1-17.html (seen: search)
2. Metcalf, Satterthwaite, Stoddard, Dillbary. Is a Fine Still a Price? Replication as Robustness. Conference paper, 2019. https://www.sioe.org/conference/2019/program/paper/2365-is-a-fine-still-a-price-replication-as-robustness (seen: search)
3. Gordon, Viganola, Dreber, Johannesson, Pfeiffer. Predicting replicability: analysis of survey and prediction market data from large-scale forecasting projects. Preprint, 2021. arXiv:2102.00517 (seen: page)
4. Natural Field Experiments listing, reported to be a second day-care centre study by the same authors with the same design. https://ideas.repec.org/p/feb/natura/00258.html (seen: search)

*Vetting.* Referee: revised; risk that an answer already exists judged low; audit search on 2026-12-17, "preregistered field experiment late pickup fine day-care centres replication A Fine is a Price": unclear (No preregistered field replication was returned, so the entry's claim stands, and the Metcalf and co-authors replication is confirmed as vignette surveys on MTurk that did not reproduce the result. Two things the entry does not mention came back: the original design is reported as ten Israeli day-care centres over twenty weeks, six fined and four controls, and a Natural Field Experiments listing (RePEc feb:natura:00258) is reported to be a second day-care centre study by the same authors using the same design as a follow-up to the original. Opening that record, or the paper behind it, would settle whether a second field study exists and should be in Known; it would not count as an answer, being by the same authors and not preregistered. Full texts of the 2000 paper are reachable, which would give the fine, the monthly fee and the 2000 ratio the referee asked to be written into the entry). Sources: the referee opened and confirmed 1 of 3. Wording: two blind readers agreed with the referee's key on 5 of 5 test cases.

## SOCIETY-11 · Do reading scores fall over the summer after first grade?

`kind: effect` `reach: campaign` `checker: O` `cost: a national sample tested twice on two tests; a year`

**Question.** Do the average reading scores of US children fall between the last day of first grade and the first day of second grade, when the same children are measured on two reading tests from different publishers, each scored on one scale across both grades?

**Counts as an answer.** For a national probability sample of US first-graders: the mean change on each of the two tests with its 95% confidence interval, scores projected to the last and first school days by a rule registered in advance. Yes: both intervals lie wholly below zero. No: at least one interval lies wholly above zero. Partial: such a study with any other pattern of intervals; the same registered design with one test only, or with children who are not a national probability sample; or two existing datasets brought to the same sign by re-analysis with public code.

**Checker.** A study with a registered design and released scores; readers recompute the two mean changes and their intervals. Two sittings of two tests for a national sample, comparable to one round of a federal cohort study. Existing vendor data cannot serve as the checker because they cannot be shared [1].

**Known.** A 2023 replication study compared the federal ECLS-K:2011 cohort with test data from NWEA and Renaissance and found that most summer-learning patterns did not generalize beyond a single test [1]. The federal cohort shows learning slowing but not dropping over the summers after kindergarten and first grade, while MAP Growth and i-Ready data show drops [2]. Two artefacts are named: scales that spread with age, and different tests in spring and autumn [1][2].

**Posed by.** Workman, von Hippel and Merry (2023) [1], and a Brookings review titled as the question of whether summer learning loss is real [2]. Sharpened here: one grade, one subject, exact dates, and two tests on the same children.

**Why it matters.** School districts fund summer programmes on the premise that children lose ground each summer; the premise rests on results that disagree.

**Status.** Open as of 2026-12-17. Searched: "summer learning loss fail to replicate Workman von Hippel Merry ECLS-K NWEA MAP disagreement test scaling". Not run: "summer learning loss first grade new national study two tests". Nearest result: the 2023 comparison, which leaves the datasets in disagreement [1][2].

**Sources.**
1. Workman, von Hippel, Merry. Findings on summer learning loss often fail to replicate, even in recent data. Sociological Science 10, 251-285, 2023. https://sociologicalscience.com/download/vol_10/march/SocSci_v10_251to285.pdf (seen: search)
2. Brookings Institution. Is summer learning loss real, and does it widen test score gaps by family income? 2023. https://www.brookings.edu/articles/is-summer-learning-loss-real-and-does-it-widen-test-score-gaps-by-family-income (seen: search)

*Vetting.* Referee: revised; risk that an answer already exists judged low; audit search on 2026-12-17, "summer learning loss study same children two different reading tests first grade national sample": nothing newer found. Sources: the referee opened and confirmed 0 of 2. Wording: two blind readers agreed with the referee's key on 5 of 5 test cases.

## SOCIETY-12 · A machine forecaster ahead of the superforecaster median

`kind: predict` `reach: compute` `checker: O` `cost: the benchmark scores it; months for questions to resolve`

**Question.** Does any automated forecasting system, with no person choosing or editing its forecasts, score ahead of the superforecaster median on the ForecastBench tournament leaderboard, with the leaderboard's own bootstrap comparison against superforecasters reading 0.99 or more in the system's favour?

**Counts as an answer.** Yes: in a dated edition of the tournament leaderboard file in the benchmark's public repository [3], a row other than the two human reference rows has a higher Overall score than the row "Superforecaster median forecast" and 0.99 or more in the column "p-val Supers > Forecaster?" (the share of the board's simulated leaderboards in which the row scores at least as high as that median); and its team states publicly that no person chooses or edits its forecasts. No: cannot be shown. Partial: a row with a higher Overall score than that median that fails another of these conditions.

**Checker.** The benchmark itself: questions about future events, forecasts collected before the answers exist, and scores with a question-level bootstrap of 1,999 simulated leaderboards, published nightly in a public repository [3][4]. The benchmark calls superforecasters ahead of a row when the column entry is below 0.01 [4]; 0.99 is the mirror of that rule. Checking is reading one row and the team's statement; resolution takes months.

**Known.** In the first round the superforecaster median scored 0.096 (Brier) on 200 questions against 0.122 for the top model, p below 0.001 [1]. On the leaderboard edition read here, dated 17 December 2026, the median scores 67.5 overall on 578 questions at rank 3; four rows score higher, the best 68.5 with a column entry of 0.83, the board's highest, so no row meets the bar [3][4]. The institute, which had projected parity from a trend line [2], now posts that parity is reached, as reported; the system it names has a best row of 66.9, below that median [3][5].

**Posed by.** The Forecasting Research Institute, which built the benchmark to compare machine and expert human forecasters [1]. Sharpened here: a lead by the mirror of the benchmark's own test, not parity, on one named board.

**Why it matters.** Governments and firms pay for panels of expert forecasters; a yes means software can stand in for the best of them on such questions.

**Status.** Open as of 2026-12-17. Searched: "ForecastBench leaderboard 2026 superforecasters versus LLM difficulty-adjusted Brier score parity"; "ForecastBench tournament leaderboard system beats superforecaster median statistically significant 2026". Read: the tournament leaderboard file of 17 December 2026 [3] and the leaderboard code [4]; earlier editions were not read, nor the parity post [5]. Nearest result: a row at 68.5 against 67.5, column entry 0.83 [3].

**Sources.**
1. Karger, Bastani, Yueh-Han, Jacobs, Halawi, Zhang, Tetlock. ForecastBench: A Dynamic Benchmark of AI Forecasting Capabilities. ICLR 2025. arXiv:2409.19839 (seen: page)
2. Forecasting Research Institute. LLMs Are Closing the Gap on Human Superforecasters. https://forecastingresearch.substack.com/p/llms-are-closing-the-gap-on-human (seen: search)
3. Forecasting Research Institute. ForecastBench datasets repository, tournament leaderboard file, edition of 17 December 2026, read on that date. https://raw.githubusercontent.com/forecastingresearch/forecastbench-datasets/main/leaderboards/csv/leaderboard_tournament.csv (seen: page)
4. Forecasting Research Institute. ForecastBench code, leaderboard program, as on 17 December 2026. https://raw.githubusercontent.com/forecastingresearch/forecastbench/main/src/leaderboard/main.py (seen: page)
5. Forecasting Research Institute. AI models have likely reached parity with superforecasters on ForecastBench. Post, 2026. https://forecastingresearch.substack.com/p/ai-models-have-likely-reached-parity (seen: search)

*Vetting.* Referee: revised; risk that an answer already exists judged medium; audit search on 2026-12-17, "ForecastBench tournament leaderboard system beats superforecaster median statistically significant 2026": a newer result was reported and the entry was updated (The entry's last Known sentence is out of date: it cites the institute's trend-line projection of parity, but a later Forecasting Research Institute post, AI models have likely reached parity with superforecasters on ForecastBench, is reported to claim parity reached, with several models statistically indistinguishable from superforecaster accuracy and one system reported above superforecasters on market questions for the first time. The question itself is not answered: the tournament leaderboard file read today (17 December 2026) still shows the superforecaster median at 67.5 overall on 578 questions at rank 3, four rows above it, the best 68.5 with 0.83 in 'p-val Supers > Forecaster?', the highest value on the board, so no row reaches 0.99. The institute's reported top system, Cassi-AI, sits below the median on that file (best overall 66.9), so its claim appears to rest on a different board or a different comparison). Sources: the referee opened and confirmed 3 of 4. Wording: two blind readers agreed with the referee's key on 5 of 5 test cases.
