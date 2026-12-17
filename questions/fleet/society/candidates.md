# Economics and society: candidate questions (round one)

## SOCIETY-01 · Exchange rates: beating the random walk after publication

`kind: predict` `reach: compute` `checker: P` `cost: minutes of computing; the wait is the test window`

**Question.** Is there a model, fully specified in a public document (article, working paper or code repository), whose one-month-ahead point forecasts of the month-end exchange rates of nine major currencies against the US dollar have lower pooled mean squared error than the no-change forecast, over at least 100 consecutive months that all fall after that document's date?

**Counts as an answer.** Yes: forecasts for EUR, JPY, GBP, CHF, CAD, AUD, NZD, SEK and NOK against USD, from public code and data available at each forecast date, parameters re-estimated only by the published rule; pooled squared error of log rates below the no-change forecast, equal accuracy rejected at the 5% level (one-sided Diebold-Mariano test on monthly pooled loss differences), and lower error for at least five pairs. No: cannot be shown; a failed window leaves the question open. Partial: the same on fewer than 100 months, for density forecasts only, for period-average rates, or at another horizon.

**Checker.** Anyone with the model's code: take month-end rates from FRED, the public source used in [2], rerun the forecasts month by month and compare squared errors with the no-change forecast. Minutes of computing. The 100 months is the shortest out-of-sample window reported in [2]. The cost is the waiting, unless the model was published before September 2018.

**Known.** Meese and Rogoff (1983) reported that no economic model systematically beat the random walk, and Rossi (2013) confirmed it thirty years on, both as summarised in [2]. A 2025 Federal Reserve working paper that tests ridge regression with random Fourier features on eight dollar pairs concludes that the puzzle persists [1]. Fan, Maneesoonthorn and Song (2025) report predictive distributions superior to the random walk for the pound on a 2000-2017 window, which precedes their paper [2]. A 2025 Reserve Bank of Australia paper rejects the random walk for period-average rates in real-time data [3].

**Posed by.** Meese and Rogoff (1983), restated by Rossi (2013), as cited in [2]. Sharpened here: the nine pairs, the one-month horizon, the pooled test, and the rule that the whole test window must come after the model's publication.

**Why it matters.** Central banks, exporters and investors hedge on exchange-rate forecasts; a yes would end a forty-year negative result of international economics.

**Status.** Open as of 2026-12-17. Searched: "exchange rate forecasting random walk out-of-sample Meese-Rogoff puzzle 2025 survey still holds". Refused by the search quota, not run: "exchange rate model beats random walk post-publication sample". Nearest result: gains for density forecasts and for period averages, none on a window after publication [2][3].

**Sources.**
1. Kilić. Working paper testing ridge regression with random Fourier features against the random walk for dollar exchange rates. Finance and Economics Discussion Series 2025-089, Federal Reserve Board, 2025. https://www.federalreserve.gov/econres/feds/files/2025089pap.pdf (seen: search)
2. Fan, Maneesoonthorn, Song. A New Perspective of the Meese-Rogoff Puzzle: Application of Sparse Dynamic Shrinkage. Preprint, 2025. arXiv:2507.14408 (seen: page)
3. Reserve Bank of Australia. Forecasts of Period-average Exchange Rates: Insights from Real-time Daily Data. Research Discussion Paper 2025-09. https://www.rba.gov.au/publications/rdp/2025/2025-09/full.html (seen: search)

## SOCIETY-02 · Equity premium: a predictor that beats the historical mean

`kind: predict` `reach: compute` `checker: P` `cost: minutes of computing; the wait is the test window`

**Question.** Does any of the 46 predictor variables examined by Goyal, Welch and Zafirov (2024) forecast the excess return of the US stock market, as that study defines it, with lower mean squared error than the prevailing historical mean, on data from January 2022 onward, which that study did not use?

**Counts as an answer.** Yes: for one of the 46 variables, forecasts built recursively as in the study, at the frequency it used for that variable, on every period from January 2022 to the latest available, give a positive out-of-sample R-squared against the prevailing mean, with equal accuracy rejected by the Clark-West test at 0.05 divided by 46 (a Bonferroni correction for the 46 candidates). No: cannot be shown; each further year without a qualifying variable is evidence only. Partial: a positive out-of-sample R-squared over the whole window that does not pass the corrected test.

**Checker.** Anyone: rebuild each variable from the study's definitions and public market data, run the recursive regressions, compute the statistic. Minutes of computing. The window must start in January 2022 and run to the latest data, so the end date cannot be chosen.

**Known.** The study tested 29 variables from 26 papers published after 2008, plus the 17 of the original Goyal and Welch study, with data to the end of 2021. More than a third of the new variables lost statistical significance even in sample; of those that kept it, about half performed poorly out of sample; only a small number did reasonably well on both counts [1][2].

**Posed by.** Goyal and Welch (2008) and the 2024 re-examination with Zafirov [1]. Sharpened here: the closed list of 46, a window the study could not have used, and a correction for testing 46 variables at once.

**Why it matters.** Pension funds and asset allocators time markets on these variables, and textbooks teach that expected returns move predictably with them.

**Status.** Open as of 2026-12-17. Searched: "Goyal Welch Zafirov A Comprehensive 2022 Look at the Empirical Performance of Equity Premium Prediction findings out-of-sample". Refused by the search quota, not run: "equity premium prediction out-of-sample after 2021 new evidence". Nearest result: the 2024 study itself, whose data stop in 2021 [1].

**Sources.**
1. Goyal, Welch, Zafirov. A Comprehensive 2022 Look at the Empirical Performance of Equity Premium Prediction. Review of Financial Studies 37(11), 3490-3557, 2024. https://ideas.repec.org/a/oup/rfinst/v37y2024i11p3490-3557..html (seen: search)
2. Swiss Finance Institute. Publication page for the same paper, with abstract. https://sfi.ch/en/publications/a-comprehensive-2022-look-at-the-empirical-performance-of-equity-premium-prediction (seen: search)

## SOCIETY-03 · Conflict deaths: beating the simple benchmarks twice

`kind: predict` `reach: compute` `checker: P` `cost: one scoring run per window on public data`

**Question.** Is there a model whose probabilistic forecasts of monthly state-based conflict fatalities per country, as counted by the Uppsala Conflict Data Program, score ahead of all four country-level benchmark models of the 2023/24 VIEWS prediction challenge on all three of its metrics, in two successive 12-month windows that begin after the forecasts are deposited?

**Counts as an answer.** Yes: forecasts by one unchanged model specification for every country-month in the challenge's format (samples from a predictive distribution), deposited publicly before each window opens; lower mean CRPS, lower ignorance score and lower mean interval score than each of the four benchmarks (all zeros; last value with Poisson spread; the values of the last 12 months; a 240-month global bootstrap) in both windows. No: cannot be shown. Partial: every benchmark beaten on every metric in one future window; or in both windows on CRPS alone.

**Checker.** The challenge's public evaluation code [3], run on the Uppsala fatality counts for the window, with the benchmarks regenerated from the organisers' definitions [1]. One scoring run of minutes; anyone can repeat it once the counts for the window are released.

**Known.** On the retrospective windows 2018-2023 the strongest country-level benchmark, the values of the previous 12 months, scored CRPS 49.36, ignorance 0.65 and interval score 873.53 [1]. In the interim evaluation the lowest CRPS was 44.86, and only two submitted models beat all four benchmarks on all three metrics [2]. The organisers note that scores vary considerably between years and that one year gives limited data [1]. The one future window scored so far ran from July 2024 to June 2025 [1]; its final evaluation was not found.

**Posed by.** The VIEWS team at Uppsala University and the Peace Research Institute Oslo, who set the challenge and its benchmarks [1]. Sharpened here: every benchmark, every metric, country level, and two future windows because single-year scores are unstable.

**Why it matters.** United Nations bodies and governments feed such forecasts into early-warning dashboards [1]; a model that cannot beat "the same as last year" adds nothing to them.

**Status.** Open as of 2026-12-17. Searched: "VIEWS prediction challenge 2023/24 fatalities armed conflict uncertainty results benchmark models CRPS true future evaluation"; "VIEWS prediction challenge 2023/24 final results true future window July 2024 June 2025 models outperform benchmarks". Nearest result: interim scores on 2018-2023 [2]; only one future window has been run.

**Sources.**
1. Hegre, Vesco, Colaresi and others. The 2023/24 VIEWS Prediction Challenge: Predicting the Number of Fatalities in Armed Conflict, with Uncertainty. Preprint, July 2024. arXiv:2407.11045 (seen: page)
2. Randahl, Vegelius. Forecasting Densities of Fatalities from State-based Conflicts using Observed Markov Models. Preprint, October 2024. arXiv:2410.12374 (seen: page)
3. Peace Research Institute Oslo. Evaluation functions and replication data for the prediction challenge. https://raw.githubusercontent.com/prio-data/prediction_competition_2023/main/README.md (seen: page)

## SOCIETY-04 · Predicting school grades at 15 from the first nine years of life

`kind: record` `reach: compute` `checker: P` `cost: one scoring run on the Challenge's holdout set`

**Question.** What is the highest out-of-sample R-squared achievable for grade point average at age 15 on the 1,591 held-out families of the Fragile Families Challenge, by a model fitted only to the Challenge's 2,121 training families and its background data from birth to age 9?

**Counts as an answer.** The end of this record would be a demonstrated ceiling that the best score meets, for example the share of variance that remains after measurement error in reported grades is removed; none is expected soon. Partial: any holdout R-squared above 0.19 under the Challenge's rule (squared error rescaled so that predicting the training mean scores zero and perfect prediction scores one), from code that never used holdout outcomes in fitting. No partial credit for scores on other samples or other outcomes.

**Checker.** The Challenge's scoring rule [1] applied once to the holdout outcomes by whoever holds them, as the organisers at Princeton University did for the 160 teams. The claimant supplies predictions for the holdout families and the code that made them. One scoring pass, seconds of computing.

**Known.** In the Challenge, 160 teams predicted six outcomes; half the sample was given for training, one eighth gave instant feedback and three eighths (1,591 families) were held out [2]. The highest holdout R-squared for grade point average was 0.19, and predictability was also low for the other five outcomes [1]. A 2023 follow-up, built on interviews with 40 of the families, argues that low predictability should be expected in many such tasks even with complex algorithms and large datasets [1].

**Posed by.** Salganik and co-authors, who ran the Challenge and published its result as a measured limit of predictability [2]. Sharpened here: one outcome, the fixed split, and the Challenge's top score as the bar to pass.

**Why it matters.** Schools, courts and child-welfare agencies use risk scores built on this kind of data; the ceiling says how much such scores can know.

**Status.** Open as of 2026-12-17. Searched: "Fragile Families Challenge predictability life outcomes R-squared holdout benchmark follow-up 2024 2025 Future of Families why hard to predict"; "PreFer data challenge predicting fertility LISS CBS results 2025 best F1 score holdout". Nearest result: 0.19 from the Challenge itself [1]; no later score on the same holdout was found.

**Sources.**
1. Lundberg, Brown-Weinstock, Clampet-Lundquist and others. The origins of unpredictability in life trajectory prediction tasks. Preprint, October 2023. arXiv:2310.12871 (seen: page)
2. Salganik and others. Measuring the predictability of life outcomes with a scientific mass collaboration. Proceedings of the National Academy of Sciences, 2020. https://pmc.ncbi.nlm.nih.gov/articles/PMC7165437 (seen: search)

## SOCIETY-05 · The yearly risk of death at ages 114 and over

`kind: value` `reach: campaign` `checker: P` `cost: one model fit; the cost is validating more records`

**Question.** Among people whose ages are validated under the procedures of the International Database on Longevity, what is the probability that a person alive at an exact age of 114 years or more dies within the following year, to within 0.05?

**Counts as an answer.** An estimate pooled over all validated person-years begun at ages 114 and above, from records collected under a documented sampling scheme, with truncation and censoring handled as in [2], whose 95% confidence interval has a half-width of at most 0.05; that tolerance is just above the half-width of 0.04 published for ages above 108 [1]. An interval overlapping the published 0.46-0.54 means the plateau continues; one wholly above it means risk rises again; one wholly below, that it falls. Partial: any interval for ages 114 and over narrower than the previous narrowest.

**Checker.** Anyone: download the database and estimate the one-year death probability for the age band with the public R package named in [2]; minutes of computing. At a risk near one half, a half-width of 0.05 needs about 385 validated person-years lived above 114 (binomial arithmetic), so the cost lies in validating more records, country by country.

**Known.** Fits to Italian and French records find a constant hazard above age 108: 0.69 per year (95% interval 0.62-0.77) and 0.71 (0.66-0.76), a one-year survival chance of about one half [1]. In 2019 the database held 860 validated people who had reached 110 [1]. A 2021 review finds an exponential model consistent with the data above 109, notes that other models are also compatible, and puts the lower 95% limit for any cap on lifespan near 130 years [2]. Barbi and co-authors reported a plateau above 105 in Italian data [3].

**Posed by.** The 2021 review, which calls plateauing "a central issue": does the force of mortality become constant, or keep increasing [2]. Sharpened here: one age band deep in the tail, one number, and a tolerance taken from the published interval.

**Why it matters.** Whether lifespan has a practical cap turns on this number; demographers, pension actuaries and biologists of ageing extrapolate from it.

**Status.** Open as of 2026-12-17. Searched: "mortality plateau supercentenarians International Database on Longevity constant hazard after 108 Belzile limit human lifespan 2024 2025". Refused by the search quota, not run: "supercentenarian mortality plateau new analysis validated data". Nearest result: pooled estimates for ages above 108 to 110 [1][2]; none for 114 and over alone.

**Sources.**
1. Belzile, Davison, Rootzén, Zholud. Human mortality at extreme age. Preprint, October 2020. arXiv:2001.04507 (seen: page)
2. Belzile, Davison, Gampe, Rootzén, Zholud. Is there a cap on longevity? A statistical review. Preprint, April 2021. arXiv:2104.07843 (seen: page)
3. Barbi and others. The plateau of human mortality: demography of longevity pioneers. Science, 2018. https://pmc.ncbi.nlm.nih.gov/articles/PMC6457902 (seen: search)

## SOCIETY-06 · An AI tutor that matches a human tutor on an external test

`kind: exists` `reach: campaign` `checker: O` `cost: one three-arm school trial, about a school year`

**Question.** Is there an AI tutoring system, with no person reviewing its messages, that raises pupils' scores on an externally set standardized test by at least as much as one-to-one human tutoring of the same subject and duration, in a preregistered randomized trial in which the human-tutored arm itself outscores the untutored control?

**Counts as an answer.** Yes: a preregistered school trial with three randomized arms (AI tutor, one-to-one human tutor, usual teaching); the outcome a standardized test not written by the tutoring provider; the human arm above control at the 5% level; the AI arm above control at the 5% level with a point estimate at least as large as the human arm's; and the same pattern in a second trial run by a different team. No: cannot be shown. Partial: one such trial; or equality on measures set by the tutoring platform, as already reported [1][2].

**Checker.** The trial itself, with registration before enrolment, test administration by the schools or an outside body, and analysis by the registered plan; a reader checks the registration and the three arm means. A second team must repeat it. About one school year and several hundred pupils per trial.

**Known.** In a 2025 exploratory trial (165 pupils, five UK schools) an AI tutor whose messages were supervised by human tutors did at least as well as human tutors on the platform's measures: 66.2% against 60.7% on later problems [1]. A 2026 trial in ten UK schools (1,179 pupils) found AI and human tutoring similar on follow-up questions, but neither moved a broad standardized test after ten weeks [2]. An online study of 2,383 adults reports equivalent gains on GRE questions [3]. Human tutoring averages 0.37 standard deviations in a meta-analysis [4].

**Posed by.** Bloom (1984), who asked for teaching methods as effective as one-to-one tutoring [5]; the 2025 trial's authors restate it as support both effective and scalable [1]. Sharpened here: head-to-head arms, an external test, no human in the loop, a second trial.

**Why it matters.** School systems are buying AI tutors now, while human tutoring, the best-evidenced remedy for lost learning, costs too much to reach every pupil.

**Status.** Open as of 2026-12-17. Searched: "Bloom two sigma problem tutoring at scale randomized trial 2025 effect size standard deviations Kraft Schueler Falken meta-analysis large-scale"; "AI tutor versus human tutor randomized controlled trial 2026 head-to-head learning gains". Nearest result: the 2026 UK trial, where neither arm moved the standardized test [2].

**Sources.**
1. LearnLM Team, Google and Eedi. AI tutoring can safely and effectively support students: An exploratory RCT in UK classrooms. Preprint, 2025. arXiv:2512.23633 (seen: page)
2. News report on the 2026 Eedi and Google DeepMind tutoring trial: 5 things you should know about new AI tutor study. https://www.wsbtv.com/news/5-things-you-should/6MNALY4B5A3IPNXW5B5BMTAB7Q/ (seen: search)
3. Northcutt, Hasmani, Feng and others. StudentBench: AI and human tutoring yield equivalent GRE learning gains. Preprint, September 2026. arXiv:2609.28470 (seen: page)
4. Nickow, Oreopoulos, Quan. Meta-analysis of tutoring experiments. NBER Working Paper 27476, 2020. https://www.nber.org/papers/w27476.pdf (seen: search)
5. Von Hippel. Two-Sigma Tutoring: Separating Science Fiction from Science Fact. Education Next, 2024. https://www.educationnext.org/two-sigma-tutoring-separating-science-fiction-from-science-fact/ (seen: search)

## SOCIETY-07 · What a 12-year basic income leaves behind in rural Kenya

`kind: value` `reach: campaign` `checker: O` `cost: one endline survey of an existing experiment`

**Question.** In GiveDirectly's randomized basic-income experiment in two Kenyan counties, what is the difference in monthly household consumption between villages in the 12-year monthly-transfer arm and control villages, in the first survey round held after the last transfer of that arm?

**Counts as an answer.** The intention-to-treat estimate with its 95% confidence interval from that round, by original village assignment, under an analysis plan fixed before the data are seen. It settles whether the interval excludes zero and in which direction. Only this experiment can supply the number; there is no second determination. Partial: the same contrast from an interim round held while transfers continue, as in the 2023 paper [1]. No partial credit for non-randomized comparisons.

**Checker.** The experiment's own endline survey, analysed by a plan made public before the data are seen; readers check the plan against the report, and a data release lets others recompute the estimate. One survey round of the existing sample.

**Known.** The experiment has four arms: monthly payments of $22.50 promised for 12 years, the same payments for two years, a lump sum, and control [2]. The 2023 working paper reports that communities receiving a basic income saw economic expansion, with more enterprises and higher revenues and net revenues [1]. Press coverage reports net business revenues 80% higher for lump-sum recipients, and quotes one author asking whether effects persist [2].

**Posed by.** The study's authors, Banerjee, Faye, Krueger, Niehaus and Suri, whose 2023 paper is titled as short-term results from a long-term experiment [1]. Sharpened here: one outcome, one contrast, one survey round.

**Why it matters.** Governments and donors choosing between monthly basic income and one-off grants are waiting for evidence on what a long commitment changes.

**Status.** Open as of 2026-12-17. Searched: "GiveDirectly Kenya universal basic income 12-year study long-term arm results Banerjee Faye Krueger Niehaus Suri registered endline". Refused by the search quota, not run: "GiveDirectly Kenya basic income pre-analysis plan endline". Nearest result: the 2023 short-term results [1].

**Sources.**
1. Banerjee, Faye, Krueger, Niehaus, Suri. Universal Basic Income: Short-Term Results from a Long-Term Experiment in Kenya. Working paper, September 2023. https://conference.nber.org/conf_papers/f192616.pdf (seen: search)
2. National Public Radio. It's one of the biggest experiments in fighting global poverty. Now the results are in. 7 December 2023. https://www.npr.org/sections/goatsandsoda/2023/12/07/1217478771/its-one-of-the-biggest-experiments-in-fighting-global-poverty-now-the-results-ar (seen: search)

## SOCIETY-08 · Later child outcomes of a monthly cash gift from birth

`kind: value` `reach: campaign` `checker: O` `cost: one more wave of an existing trial of 1,000 families`

**Question.** In the Baby's First Years trial, which randomized about 1,000 US mothers with incomes below the poverty line to a monthly cash gift of $333 or $20 from their child's birth, what is the effect of the larger gift on each of the four preregistered primary child outcomes at the first wave after age 4?

**Counts as an answer.** Intention-to-treat estimates in standard-deviation units with 95% intervals for language, executive function, social-emotional problems and high-frequency brain activity, from the first wave after age 4 that measures them, under a plan registered before the data were seen and with that plan's adjustment for multiple outcomes. An adjusted interval that excludes zero counts as an effect. Four intervals that include zero, on at least the 891 families of the age-4 wave, count as a second null. Partial: effects on secondary or unregistered outcomes only.

**Checker.** A later wave of the same trial, analysed by its registered plan; readers compare the report with the registration. The trial's team must run the assessments; nobody else has the randomized families.

**Known.** After the first four years (n = 891) the trial found no statistically significant impact on the four preregistered primary outcomes or on three secondary outcomes [1]. A companion paper reports no gain in maternal mental health, body mass index or reported child health [2]. Among possible explanations, the authors list that early cash support may not affect children's outcomes until later in their lives [1].

**Posed by.** The trial's investigators, in their age-4 report [1]. Sharpened here: the same four outcomes, a later wave, a registered plan, and a stated rule for what counts as a second null.

**Why it matters.** Legislatures deciding on child allowances cite this trial; a delayed effect and a lasting null lead to different budgets.

**Status.** Open as of 2026-12-17. Searched: "Baby's First Years cash transfer age 4 preregistered results child development follow-up age 6 age 8 wave". Refused by the search quota, not run: "Baby's First Years age 6 data collection". Nearest result: the age-4 null on all four outcomes [1].

**Sources.**
1. Baby's First Years study team. Report of the trial's preregistered outcomes after four years. NBER Working Paper 33844, 2025. https://www.nber.org/papers/w33844 (seen: search)
2. Companion randomized-trial report from the same study on maternal and child health outcomes. JAMA Pediatrics. https://jamanetwork.com/journals/jamapediatrics/fullarticle/2834896 (seen: search)

## SOCIETY-09 · Machines that predict replication as well as expert crowds

`kind: predict` `reach: compute` `checker: O` `cost: about 100 new preregistered replications`

**Question.** Is there an automated method that, given only a published social-science paper, predicts whether its main claim will replicate at least as accurately as the best human forecasting method of the SCORE programme, on preregistered replications completed after the predictions were deposited?

**Counts as an answer.** Yes: predictions for at least 100 claims chosen by the replication programme, about the number pooled in the earlier prediction-market studies [3], deposited publicly before any replication result exists; accuracy of at least 78%, the best human rate reported by SCORE [1]; a claim counts as replicated when the replication reaches its preregistered significance level with the same pattern as the original, the criterion SCORE used most. No: cannot be shown. Partial: accuracy from 73%, the earlier market rate [3], up to 78%; or 78% on replications already public when the method was built.

**Checker.** A replication programme independent of the claimant runs the preregistered replications after the predictions are deposited; scoring is then a count that anyone can repeat. The replications are the cost: months of work per claim for the teams that run them.

**Known.** SCORE reported in 2026 that 49% of 164 papers replicated by the significance criterion, with replication effect sizes about half the originals; its human methods, repliCATS and Replication Markets, reached 76% and 78% by their best metric, and machine predictions gave weaker evidence than earlier studies had suggested [1][2]. Earlier prediction markets called 73% of 103 replication outcomes correctly [3].

**Posed by.** The SCORE programme, funded by DARPA and coordinated by the Center for Open Science, which tested human and machine predictions of replication [1][2]. Sharpened here: the bar is the best human rate, on results that did not exist when the predictions were made.

**Why it matters.** Journals, funders and policy analysts cannot replicate everything; a cheap, accurate predictor would tell them which findings to trust or to recheck.

**Status.** Open as of 2026-12-17. Searched: "SCORE project replication results 2025 2026 social behavioral sciences replication rate prediction algorithms accuracy Center for Open Science". Refused by the search quota, not run: "machine learning predict replication outcomes accuracy versus prediction markets 2026". Nearest result: SCORE's own machine predictions, weaker than its human methods [2].

**Sources.**
1. Center for Open Science. Large-Scale Collaboration Releases New Findings on Research Credibility. News release, 2026. https://www.cos.io/about/news/large-scale-collaboration-releases-new-findings-on-research-credibility (seen: search)
2. News release on the SCORE papers in Nature, 2026. https://www.eurekalert.org/news-releases/1121267 (seen: search)
3. Gordon, Viganola, Dreber, Johannesson, Pfeiffer. Predicting replicability: analysis of survey and prediction market data from large-scale forecasting projects. Preprint, 2021. arXiv:2102.00517 (seen: page)

## SOCIETY-10 · Does a small fine for lateness increase lateness?

`kind: value` `reach: campaign` `checker: O` `cost: one field experiment across day-care centres, months`

**Question.** When day-care centres introduce a small fixed fine for parents who collect their children more than ten minutes late, by what factor does the number of late collections change relative to centres without a fine, in a preregistered field experiment that assigns centres at random?

**Counts as an answer.** The ratio of late collections in fined to unfined centres, with a 95% confidence interval, from a field experiment that randomizes centres, registers its analysis before data collection and reports power of at least 90% against half the increase reported in 2000 [1]. Interval wholly above 1: the original direction holds. Interval wholly below 1: reversed. Interval that includes 1 and excludes half the original increase: not replicated. Partial: surveys with hypothetical scenarios, or field data without random assignment.

**Checker.** The experiment's registration and its attendance logs: a reader checks that the analysis matches the registered plan and recomputes the ratio from the released counts. Running it takes the cooperation of a few dozen centres for some months.

**Known.** Gneezy and Rustichini (2000) introduced a fine for arriving more than ten minutes late in some Israeli day-care centres, keeping four others as controls; late collections rose in the fined centres and did not fall after the fine was removed [1]. A later replication with scenario surveys on an online labour platform, not a field experiment, did not reproduce the result: respondents anticipated less lateness under a fine [2]. No preregistered field replication was found.

**Posed by.** New here as a registered field test. The 2000 result is a standard reference on fines and social norms [1], and its only replication found so far was a survey whose authors note it is not a field experiment [2].

**Why it matters.** Regulators, schools and employers set small fines expecting less of the fined behaviour; this result says they may get more.

**Status.** Open as of 2026-12-17. Searched: "Gneezy Rustichini A Fine is a Price preregistered replication daycare late pickup". Refused by the search quota, not run: "day-care fine experiment field replication randomized late pickup fee". Nearest result: the survey replication, which did not reproduce the effect [2].

**Sources.**
1. Gneezy, Rustichini. A Fine is a Price. Journal of Legal Studies 29(1), 1-17, 2000. https://ideas.repec.org/a/ucp/jlstud/v29y2000i1p1-17.html (seen: search)
2. Metcalf, Satterthwaite, Stoddard, Dillbary. Is a Fine Still a Price? Replication as Robustness. Conference paper, 2019. https://www.sioe.org/conference/2019/program/paper/2365-is-a-fine-still-a-price-replication-as-robustness (seen: search)

## SOCIETY-11 · Do reading scores fall over the summer after first grade?

`kind: value` `reach: campaign` `checker: O` `cost: two test sittings on two tests for a national sample`

**Question.** By how much does the average reading score of US children change between the last day of first grade and the first day of second grade, measured on each of two different vertically scaled reading tests taken by the same children?

**Counts as an answer.** The mean change with a 95% interval on each test, for a probability sample of US children, with scores projected to the last and first school days by a rule registered in advance. Both intervals below zero: loss. Both above zero: gain. Intervals of opposite sign, each excluding zero: the answer depends on the test. Otherwise unsettled. Partial: a single-test result of this design; or two existing datasets brought to the same sign by re-analysis with public code.

**Checker.** A study with registered design and released scores; readers recompute the two mean changes. Two sittings of two tests for a national sample, comparable to one round of a federal cohort study. Existing vendor data cannot serve as the checker because they cannot be shared [1].

**Known.** A 2023 replication study compared the federal ECLS-K:2011 cohort with test data from NWEA and Renaissance and found that most summer-learning patterns did not generalize beyond a single test [1]. The federal cohort shows learning slowing but not dropping over the summers after kindergarten and first grade, while MAP Growth and i-Ready data show drops [2]. Two artefacts are named: scales that spread with age, and different tests in spring and autumn [1][2].

**Posed by.** Workman, von Hippel and Merry (2023) [1], and a Brookings review titled as the question of whether summer learning loss is real [2]. Sharpened here: one grade, one subject, exact dates, and two tests on the same children.

**Why it matters.** School districts fund summer programmes on the premise that children lose ground each summer; the premise rests on results that disagree.

**Status.** Open as of 2026-12-17. Searched: "summer learning loss fail to replicate Workman von Hippel Merry ECLS-K NWEA MAP disagreement test scaling". Refused by the search quota, not run: "summer learning loss first grade new national study two tests". Nearest result: the 2023 comparison, which leaves the datasets in disagreement [1][2].

**Sources.**
1. Workman, von Hippel, Merry. Findings on summer learning loss often fail to replicate, even in recent data. Sociological Science 10, 251-285, 2023. https://sociologicalscience.com/download/vol_10/march/SocSci_v10_251to285.pdf (seen: search)
2. Brookings Institution. Is summer learning loss real, and does it widen test score gaps by family income? 2023. https://www.brookings.edu/articles/is-summer-learning-loss-real-and-does-it-widen-test-score-gaps-by-family-income (seen: search)

## SOCIETY-12 · A machine forecaster ahead of the superforecaster median

`kind: predict` `reach: compute` `checker: P` `cost: the benchmark's own scoring; months of waiting`

**Question.** Does any automated forecasting system, with no person in the loop, score ahead of the superforecaster median on the ForecastBench tournament leaderboard, on at least 200 questions that both answered before resolution, with a bootstrapped pairwise p-value below 0.05?

**Counts as an answer.** Yes: the benchmark's published scores show the system ahead of the superforecaster median on the same questions, all resolved after both sets of forecasts were submitted; at least 200 questions, the size of the human comparison set in the benchmark's first round [1]; p below 0.05 by the bootstrap over questions that the leaderboard reports [1]. No: cannot be shown. Partial: a system ranked above the superforecaster median without p below 0.05; or the full result on one question type only.

**Checker.** The benchmark itself: questions about future events are generated automatically, forecasts are collected before the answers exist, and scores with the pairwise bootstrap appear on the public leaderboard [1]. Checking costs nothing; resolution takes months.

**Known.** In the first round the superforecaster median had a Brier score of 0.096 on 200 questions, against 0.122 for the top language model, p below 0.001 [1]. The benchmark's institute later reported a gap of 0.017 Brier points, with superforecasters still first, and projected parity from a trend line for November 2026 (95% interval January 2026 to November 2027) [2]. A 2026 critique reports superforecasters first on the tournament board, 80.3 against 75.8 on market questions [3]. Reviews in 2026 disagree on whether parity has been reached [4].

**Posed by.** The Forecasting Research Institute, which built the benchmark to compare machine and expert human forecasters [1]. Sharpened here: a lead with a stated test, not parity, on one named board with a minimum number of shared questions.

**Why it matters.** Governments and firms pay for panels of expert forecasters; a yes means software can stand in for the best of them on such questions.

**Status.** Open as of 2026-12-17. Searched: "ForecastBench leaderboard 2026 superforecasters versus LLM difficulty-adjusted Brier score parity". Refused by the search quota, not run: "ForecastBench tournament leaderboard December 2026 superforecaster median rank". Nearest result: mid-2026 claims of parity on preliminary boards, disputed; superforecasters still first on the tournament board [3][4].

**Sources.**
1. Karger, Bastani, Yueh-Han, Jacobs, Halawi, Zhang, Tetlock. ForecastBench: A Dynamic Benchmark of AI Forecasting Capabilities. ICLR 2025. arXiv:2409.19839 (seen: page)
2. Forecasting Research Institute. LLMs Are Closing the Gap on Human Superforecasters. https://forecastingresearch.substack.com/p/llms-are-closing-the-gap-on-human (seen: search)
3. Good Judgment. What ForecastBench Doesn't Measure (Yet). 2026. https://goodjudgment.substack.com/p/what-forecastbench-doesnt-measure (seen: search)
4. AI forecasting in 2026: what 11 analyses say. LessWrong post, 2026. https://www.lesswrong.com/posts/a82q6yd8zKpYk56cF/ai-forecasting-in-2026-what-11-analyses-say (seen: search)
