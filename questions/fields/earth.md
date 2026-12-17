# Earth, climate and living systems

12 open questions, admitted under [the standard](../STANDARD.md). "Open" means: as far as the recorded searches found on the date given in each entry.

## EARTH-01 · A forecast model that beats ETAS on the EarthquakeNPP benchmark

`kind: predict` `reach: compute` `checker: P` `cost: GPU-days for likelihoods; machine-years for simulations`

**Question.** Is there an earthquake forecasting model that scores a higher test-set temporal log-likelihood and a higher test-set spatial log-likelihood than the benchmark's ETAS model on every observed dataset of the EarthquakeNPP benchmark (ComCat_25, SCEDC_20, SCEDC_25, SCEDC_30, SaltonSea_10, SanJac_10, WHITE_06), under its fixed chronological train-test splits, with the repository as it stood on 17 December 2026?

**Counts as an answer.** Yes: code and weights that, under the repository's scripts, exceed ETAS on both log-likelihoods on all seven datasets (mean over seeds 0-2), whose 24-hour forecasts, 10,000 simulations per test day, reach at least ETAS's published daily pass rates [1] in the number, spatial and pseudo-likelihood consistency tests on the five catalogues so tested. Nothing dated inside a test period may enter training. No: cannot be shown. Partial, by the same scripts and seeds, whatever the simulation tests show: both likelihoods beaten on four or more datasets, or one likelihood on all seven. Anything short of the partial rung earns nothing.

**Checker.** Clone the EarthquakeNPP repository [3], add the model, and run its log-likelihood evaluation and its consistency tests (`run_pycsep_tests.py`, pyCSEP 0.6.3) on ComCat_25, SCEDC_20, SaltonSea_10, SanJac_10 and WHITE_06; compare pass rates with Table 2 of [1], version 3. A model with no random element is trained once. Hybrids that contain ETAS count. Likelihood scoring takes minutes; the simulation tests take machine-years in total, about three for ETAS itself by the timings in [1].

**Known.** In the benchmark paper (version 3, March 2026) none of five neural point processes outperformed ETAS: ETAS led all of them in spatial log-likelihood, while in temporal log-likelihood some came level or marginally ahead, except at the higher SCEDC magnitude thresholds [1]. In the consistency tests ETAS passed on 86.6% to 97.6% of test days, ahead of both neural models tested on every catalogue [1]. A 2026 preprint reports a model fed with ETAS-derived features that has the highest temporal likelihood on five benchmark catalogues at their lowest cutoffs; it uses times and magnitudes only, with no spatial likelihood [2].

**Posed by.** Stockman, Lawson and Werner, who built the benchmark to test whether neural models can replace ETAS in operational forecasting [1]. Sharpened here: both likelihoods, all seven observed datasets and the consistency tests, as one pass-or-fail condition with fixed seeds and the published ETAS pass rates as the bar.

**Why it matters.** Agencies that issue aftershock forecasts still rely on ETAS, a low-dimensional parametric model; a pass would justify changing it, and repeated failure bounds what catalogues alone contain.

**Status.** Open as of 2026-12-17. Searched: "EarthquakeNPP benchmark neural point process ETAS log-likelihood datasets"; "neural point process outperforms ETAS spatial log-likelihood earthquake forecasting 2026". Read: the benchmark paper (version 3), the repository's README files and the 2026 preprint (version 2) [1][2][3]. Nearest result: a time-and-magnitude hybrid that wins on temporal likelihood only [2].

**Sources.**
1. Stockman S, Lawson D, Werner M. EarthquakeNPP: A Benchmark for Earthquake Forecasting with Neural Point Processes. Transactions on Machine Learning Research, March 2026. Version 3. arXiv:2410.08226 (seen: page)
2. Xiong T, Zhao Z, Li Y, Liu W, Ashkenazy Y, Zhang Y. Scaling-law-informed neural point processes for earthquake sequence forecasting. Preprint, version 2, November 2026. arXiv:2608.18791 (seen: page)
3. EarthquakeNPP repository: README, Experiments/README.md, Experiments/ETAS/README.md and environment.yml, branch main as read on 17 December 2026. https://github.com/ss15859/EarthquakeNPP (seen: page)

*Vetting.* Referee: revised; risk that an answer already exists judged medium; audit search on 2026-12-17, "neural point process beats ETAS spatial log-likelihood EarthquakeNPP benchmark": nothing newer found. Sources: the referee opened and confirmed 2 of 3. Wording: two blind readers agreed with the referee's key on 5 of 5 test cases, on 1 of those differing only over which of the two no-credit labels the entry implies; the entry was updated after the search audit, and a third reader then agreed on 5 of 5.

## EARTH-02 · Does the two-hour precursor of large earthquakes replicate?

`kind: effect` `reach: campaign` `checker: P` `cost: a decade or more of waiting (estimate); days of computing`

**Question.** Does the rise in stacked high-rate GPS displacement that Bletery and Nocquet reported in 2023 for the two hours before earthquakes of magnitude 7 and above reappear, with their published method, selection rules and parameters unchanged, in a stack over all qualifying earthquakes of magnitude 7 and above that occurred after the last event of their catalogue?

**Counts as an answer.** A test counts only if its event rule, cutoff date, number of random draws (at least 1,000) and code were publicly deposited and timestamped before the stack was computed. Statistic: the stack's mean over the final two hours. Null: stacks at the same stations ending at random earthquake-free times. Yes: 90 or more new earthquakes and the statistic above the null's 99th percentile. No: 90 or more and below its 95th percentile. Partial: any other outcome of such a test, including either result on fewer than 90. A test not deposited in advance, or with a changed method, earns nothing.

**Checker.** Anyone can rerun the deposited code on the public high-rate GPS time series: project each station's displacement on the direction expected from slip at the hypocentre, stack over the new events, and repeat for the random earthquake-free times. Days on a workstation. The wait is for the earthquakes: the 2023 study used 90, and a test of that size needs as many new ones.

**Known.** The 2023 study stacked 48 hours of high-rate GPS displacements, 3,026 station records in all, before 90 earthquakes of magnitude 7 and above and found a roughly two-hour exponential acceleration of slip [1]. Critics attributed it to common-mode network noise, arguing that the main causes of high-rate GPS noise affect large areas at once [3]. In 2025 the authors confirmed that common-mode filtering removes the signal, argued that filtering may also remove a real tectonic signal, and put the chance that noise produces it well below 1% [2].

**Posed by.** Bletery and Nocquet, who wrote that others should confirm or refute the precursory phase [2]. Sharpened here: an out-of-sample stack deposited in advance, the 99th percentile from the authors' 1% noise estimate, 1,000 draws so that it rests on ten of them, and 90 events, the original sample size.

**Why it matters.** A real precursory phase would turn short-term warning of great earthquakes into a question of instrument density; a null closes the best-known recent claim.

**Status.** Open as of 2026-12-17. Searched: "Bletery Nocquet precursory phase of slow slip before large earthquakes GPS stack reanalysis noise"; "precursory slip GPS stack large earthquakes independent test replication 2026". Nearest result: the authors' own reassessment [2]; no independent replication on later earthquakes was found.

**Sources.**
1. Bletery Q, Nocquet J-M. Study in Science, 2023, as described in the news release. https://www.eurekalert.org/news-releases/995803 (seen: search)
2. Bletery Q, Nocquet J-M. Do large earthquakes start with a precursory phase of slow slip? Seismica, 2025. https://seismica.library.mcgill.ca/article/view/1383 (seen: search)
3. Earthquake Insights. Earthquake precursors? Not so fast. Independent commentary. https://earthquakeinsights.substack.com/p/earthquake-precursors-not-so-fast (seen: search)

*Vetting.* Referee: revised; risk that an answer already exists judged low; audit search on 2026-12-17, "independent replication precursory slip stacked GPS before magnitude 7 earthquakes": nothing newer found. Sources: the referee opened and confirmed 0 of 3. Wording: two blind readers agreed with the referee's key on 5 of 5 test cases.

## EARTH-03 · Thermal conductivity of iron at the top of Earth's core

`kind: value` `reach: lab` `checker: L` `cost: two high-pressure labs, about a year each`

**Question.** What is the thermal conductivity of pure hexagonal close-packed iron at 136 GPa and 4,000 K, the conditions near Earth's core-mantle boundary, to within 20 W/m/K?

**Counts as an answer.** Yes: two determinations from different laboratories, one a direct heat-transport measurement, one converted from measured electrical resistivity with a Lorenz number measured or computed for those conditions, not the ideal value, each at 136 GPa and 4,000 K with uncertainty at most ±20 W/m/K, whose central values differ by at most 20 W/m/K. An extrapolated value counts only if the extrapolation is stated and its error inside the quoted uncertainty. Partial: the same agreement between two laboratories using one route. Two routes from one laboratory earn nothing. There is no "no" side. Anything short of the partial rung earns nothing.

**Checker.** Laser-heated diamond-anvil-cell laboratories: heat-pulse measurements across a foil for the direct route, four-probe resistivity for the electrical route. A claimed value is checked by another laboratory repeating either route on its own samples; about a year of work each.

**Known.** In 2016 a heat-pulse measurement gave 33±7 W/m/K near the core-mantle boundary, while 2016 and 2019 resistivity measurements implied about 226 W/m/K with the ideal Lorenz number, a factor of about 6 apart [1]. A 2020 resistivity study, measured to about 3,000 K and extrapolated to 4,000 K, with a computed non-ideal Lorenz number, obtained about 100±10 W/m/K at 136 GPa and 4,000 K [1]. A conference abstract reports a direct 60-80 W/m/K at 135 GPa and 3,000 K [4]. High values imply an inner core younger than about 0.7 billion years, the 2020 value 1.0 to 1.3 billion [1][2].

**Posed by.** Zhang and co-authors, who call the 2016 results "dramatically contradictory" [1]; a Nature commentary set out the same conflict [3]. Sharpened here: one pressure and temperature, two routes that must agree, and a tolerance of 20 W/m/K, twice the ±10 stated for the 2020 value.

**Why it matters.** The value sets how fast the core cools, hence the age of the inner core and what has powered the geodynamo through Earth history.

**Status.** Open as of 2026-12-17. Searched: "thermal conductivity of iron at Earth's core conditions experiments disagree Konôpková Ohta inner core age 2025". Not run: "thermal conductivity hcp iron core-mantle boundary new measurement 2025 2026 diamond anvil cell". Read: the 2020 preprint [1]. Audited 2026-12-17: an EGU abstract reports 60-80 W/m/K direct at 3,000 K, not 4,000 K, with no paired resistivity determination [4]; short of the bar. Nearest result: [4].

**Sources.**
1. Zhang Y, Hou M, et al. Reconciliation of experiments and theory on transport properties of iron and the geodynamo. Preprint, version 1, 2020. arXiv:2004.12035 (seen: page)
2. Physics Today. Experiments relating to Earth's inner core raise questions about its age. https://physicstoday.aip.org/news/experiments-relating-to-earths-inner-core-raise-questions-about-its-age (seen: search)
3. Dobson D. Commentary in Nature, 2016, accepted manuscript. https://discovery-pp.ucl.ac.uk/id/eprint/1519560/1/Dobson_Accepted%20manuscript%20Dobson%20Nature%202016.pdf (seen: search)
4. Edmund E, et al. Abstract reporting thermal conductivity of hcp iron to 135 GPa and 3,000 K from in situ X-ray sample-geometry measurements. EGU25-6140, listing updated 8 January 2026. https://meetingorganizer.copernicus.org/EGU25/EGU25-6140.html (seen: search)

*Vetting.* Referee: revised; risk that an answer already exists judged medium; audit search on 2026-12-17, "thermal conductivity of iron at core-mantle boundary conditions new measurement 2026": a newer result was reported and the entry was updated (An EGU abstract by Edmund and co-authors (EGU25-6140, listing updated 8 January 2026) is reported to present new data on the thermal conductivity of hcp iron up to 135 GPa and 3,000 K from in situ X-ray sample-geometry measurements, revising the direct value upward to between 60 and 80 W/m/K; the entry's Known cites only the 2016 heat-pulse value of 33 plus or minus 7 W/m/K for the direct route, so this narrows its stated factor-of-6 gap and should enter Known. Reported from the search summary only. It does not meet the bar: a conference abstract, stated at 3,000 K rather than 4,000 K, with no paired resistivity determination from a second laboratory and a 20 W/m/K-wide range rather than a central value with uncertainty). Sources: the referee opened and confirmed 1 of 3. Wording: two blind readers agreed with the referee's key on 5 of 5 test cases, on 2 of those differing only over which of the two no-credit labels the entry implies; the entry was updated after the search audit, and a third reader then agreed on 5 of 5.

## EARTH-04 · Where in the Deccan lava pile does the Chicxulub impact fall?

`kind: value` `reach: lab` `checker: L` `cost: two geochronology labs, about a year`

**Question.** At what level of the Deccan Traps lava pile, stated as a named formation and a height within it, does the time of the Chicxulub impact fall?

**Counts as an answer.** Yes, by dating: uranium-lead and argon-argon dates on the lava pile, each compared with the impact's age measured by the same method, give 95% intervals for the impact's stratigraphic height that overlap, each interval spanning at most two adjacent formations. Yes, by ejecta: an iridium anomaly with shocked quartz or impact spherules, in a sediment layer between flows of named formations, confirmed on that layer by a second laboratory. Partial: both methods' central estimates in one formation without meeting the dating conditions; or such an ejecta find awaiting confirmation. An iridium anomaly alone earns nothing. There is no "no" side.

**Checker.** A geochronology laboratory re-dates splits of the same samples by its own method, and a second laboratory repeats the ejecta analysis on the same layer. Both are standard measurements; months of work per laboratory.

**Known.** In 2019 a uranium-lead study reported four eruptive pulses of roughly 100,000 years each, beginning tens of thousands of years before the impact, while an argon-argon study found that most of the lava erupted after the extinction [1][3]. A 2021 reanalysis with one statistical method found that the datasets agree on total duration, that the argon-argon data do not support the pulses, and that the two place the impact at different stratigraphic positions, beyond their uncertainties [2].

**Posed by.** Schoene and co-authors, whose 2021 comparison identifies the stratigraphic position of the impact as a point where the two chronologies disagree [2]. Sharpened here: the answer as a formation and height, agreement of the two methods at 95% within two formations, and ejecta in the pile as a second route.

**Why it matters.** Whether volcanism, impact or both drove the end-Cretaceous extinction turns on how much lava erupted before the impact.

**Status.** Open as of 2026-12-17. Searched: "Deccan Traps eruption timing Chicxulub U-Pb versus Ar-Ar Schoene Sprain disagreement resolved". Not run: "Deccan Traps Chicxulub impact position in lava stratigraphy new geochronology 2025 2026". Nearest result: the 2021 reanalysis [2].

**Sources.**
1. Science News. Dueling dates for a huge eruption reignite the debate over dinosaurs' death. 2019. https://www.sciencenews.org/article/dueling-dates-volcanic-eruption-debate-dinosaurs-death (seen: search)
2. Schoene B, et al. An evaluation of Deccan Traps eruption rates using geochronologic data. Geochronology 3, 181, 2021. https://gchron.copernicus.org/articles/3/181/2021/ (seen: search)
3. U-Pb constraints on pulsed eruption of the Deccan Traps across the end-Cretaceous mass extinction. Science, 2019. https://www.osti.gov/pages/biblio/1497969-pb-constraints-pulsed-eruption-deccan-traps-across-end-cretaceous-mass-extinction (seen: search)

*Vetting.* Referee: revised; risk that an answer already exists judged medium; audit search on 2026-12-17, "Deccan Traps stratigraphic level of Chicxulub impact new geochronology 2026": nothing newer found. Sources: the referee opened and confirmed 0 of 3. Wording: two blind readers agreed with the referee's key on 5 of 5 test cases.

## EARTH-05 · A learned forecast that beats the physical model at weeks 3 and 4

`kind: predict` `reach: compute` `checker: O` `cost: a year of weekly forecasts, scored by ECMWF`

**Question.** Is there a forecasting system, using no dynamical-model forecast in training or at forecast time, that scores a higher ranked probability skill score than ECMWF's Integrated Forecasting System for each of 2 m temperature, mean sea-level pressure and total precipitation, at both week 3 and week 4, over 52 consecutive weekly forecasts in the AI Weather Quest?

**Counts as an answer.** Yes: real-time submissions to the Quest on 52 consecutive weekly start dates whose score exceeds, by any margin, that of the Integrated Forecasting System for the same dates in all six variable-lead combinations. Scores are period-aggregated as the Quest does: ranked probability scores averaged over the dates, then one skill score against climatology. The system's released code or description must show that no dynamical-model forecast enters training or forecasting; analyses and reanalyses may. No: cannot be shown. Partial, for such a system: all six over at least 26 consecutive dates, or five of six over 52. No credit for reforecasts.

**Checker.** ECMWF's AI Weather Quest: forecasts are submitted weekly before the target period and scored against the ERA5T reanalysis with the functions of its public package (AI-WQ-package 3.32), which the package says ECMWF's own evaluation uses [4]; leaderboards are public [2][3]. The 52-date aggregate is recomputed with that package. The no-dynamical-forecast condition is checked by reading the system's released code or description.

**Known.** Over 29 weeks (mid-August 2025 to mid-February 2026) a reanalysis-trained model scored, averaged over the three variables, about level with the Integrated Forecasting System; the latter had the highest score for 2 m temperature at both leads among the three systems compared, another learned model led for precipitation [1]. ECMWF's mid-year analysis found many of the strongest entries combining machine learning with dynamical forecasts, and surpassing climatology at 3-4 weeks still challenging [2]. Its first competition year is reported complete, led at both periods and both leads by the post-processing entry MicroDuet [5]; the Quest ran on past it [4].

**Posed by.** ECMWF, which runs the Quest as a continuing real-time benchmark of sub-seasonal prediction [2][3]. Sharpened here: the six-way comparison with the operational physical model, a full year, and the exclusion of dynamical forecasts from training as well as from forecasting.

**Why it matters.** Farmers, water managers and energy planners act on week 3-4 outlooks; weather services must decide whether learned models can replace physical ones at this range.

**Status.** Open as of 2026-12-17. Searched: "ECMWF AI Weather Quest sub-seasonal competition results RPSS weeks 3 4 2026". Not run: "AI Weather Quest week 4 precipitation RPSS leaderboard 2026 climatology". Read: the preprint and the Quest package documentation [1][4]. Audited 2026-12-17: the first year's period-aggregated results reported, short of the bar: no RPSS values, no comparison with the Integrated Forecasting System, and a post-processing leader that the no-dynamical-forecast condition excludes [5].

**Sources.**
1. Schloer J, Tietsche S, Roberts C, et al. AIFS-SUBS: Extending Data-Driven Forecasting to Sub-Seasonal Timescales. Preprint, version 1, July 2026. arXiv:2607.05100 (seen: page)
2. ECMWF Newsletter 187. AI Weather Quest at mid-year: global participation and first insights. https://www.ecmwf.int/en/newsletter/187/news/ai-weather-quest-mid-year-global-participation-and-first-insights (seen: search)
3. ECMWF science blog. The AI Weather Quest: spotlighting the best of machine learning sub-seasonal prediction. 2026. https://www.ecmwf.int/en/about/media-centre/science-blog/2026/ai-weather-quest-2026 (seen: search)
4. ECMWF. AI-WQ-package, version 3.32: README and the documentation pages on forecast evaluation and forecast submission, branch master as read on 17 December 2026. https://github.com/ecmwf/ai-weather-quest (seen: page)
5. ECMWF forum. DJF period evaluation completed: full period-aggregated results, open data release. Forum post on the Quest's first competition year. https://forum.ecmwf.int/t/djf-period-evaluation-completed-full-period-aggregated-results-open-data-release/14792 (seen: search)

*Vetting.* Referee: revised; risk that an answer already exists judged high; audit search on 2026-12-17, "AI Weather Quest first year leaderboard results ranked probability skill score IFS": a newer result was reported and the entry was updated (The Quest's first competition year is reported complete, with period-aggregated results and an open data release for the SON 2025 and DJF 2025/26 periods, and with the post-processing model MicroDuet (team MicroEnsemble) reported as the consistent leaderboard leader across both periods and both leads; a press release (https://www.eurekalert.org/news-releases/1119902) reportedly places MicroEnsemble first, with a China-based team second at week 3 and third at week 4. Reported from the search summary only, and it does not meet the entry's bar: no RPSS values and no per-variable, per-lead comparison against the Integrated Forecasting System were returned, and a post-processing entry uses dynamical forecasts and so is excluded by the no-dynamical-forecast condition. Known should record the completed first year and its leader; the 52-date six-way comparison is still unresolved). Sources: the referee opened and confirmed 1 of 4. Wording: two blind readers agreed with the referee's key on 5 of 5 test cases.

## EARTH-06 · September Arctic sea ice from July: beat damped persistence

`kind: predict` `reach: compute` `checker: O` `cost: 15 Julys of real-time forecasts; past years count`

**Question.** Is there a forecasting method whose forecasts of September mean Arctic sea-ice extent, issued in July, have a lower root-mean-square error than a damped-anomaly persistence forecast over at least 15 consecutive years of real-time submissions to the Sea Ice Outlook?

**Counts as an answer.** Yes: the July entries of one contributor name in 15 or more consecutive Outlook years (the length of the 2008-2022 assessment), every change of method dated, with a lower root-mean-square error, by any margin, than that assessment's damped-anomaly benchmark [1] recomputed for those years from data available before each July deadline. Both are scored against the observed extent in the Outlook's post-season reports. Years already forecast count. No: cannot be shown. Partial: the same for the Outlook's multi-model median instead of one contributor. No credit for hindcasts or fewer than 15 years. Anything that meets neither of these earns nothing.

**Checker.** The Sea Ice Prediction Network collects each year's submissions before the season and reports the observed extent afterwards. The comparison with the damped-anomaly benchmark is a short computation on that archive, as in the 2008-2022 assessment [1]. Fifteen yearly forecasts are needed; a contributor present since the Outlook's early years may already have them.

**Known.** Over 2008-2022 the multi-model median forecast initialised in June (RMSE 0.48 million km²) was slightly more skilful than a damped-anomaly forecast; those initialised in July and August (0.52 and 0.36 million km²) did not beat it. Individual methods scored below the median, and real-time skill was lower than retrospective forecasts had suggested [1]. A retrospective multi-model comparison for 2001-2020 reported detrended correlations of 0.79 to 0.99, depending on start month [2].

**Posed by.** The Sea Ice Outlook and its assessment by Blanchard-Wrigglesworth, Bushuk, Bitz, Meier and Bhatt [1]. Sharpened here: one contributor, the July issue, 15 real-time years, and the damped-anomaly forecast as the bar.

**Why it matters.** Arctic shipping, coastal communities and wildlife managers plan the summer season on these forecasts.

**Status.** Open as of 2026-12-17. Searched: "Sea Ice Outlook September Arctic sea ice extent forecast skill versus linear trend damped persistence benchmark 2008-2022". Not run: "Sea Ice Outlook 2026 post-season report September extent forecast skill damped anomaly benchmark". Nearest result: [1].

**Sources.**
1. Blanchard-Wrigglesworth E, Bushuk M, Bitz C, Meier W, Bhatt U. Paper on the 2008-2022 Sea Ice Outlook forecasts. Geophysical Research Letters, 2023. Repository copies returned by the search: https://repository.library.noaa.gov/view/noaa/52647 and https://par.nsf.gov/servlets/purl/10403816 (seen: search)
2. Predicting September Arctic sea ice: a multimodel seasonal skill comparison. https://par.nsf.gov/biblio/10534901-predicting-september-arctic-sea-ice-multimodel-seasonal-skill-comparison (seen: search)

*Vetting.* Referee: revised; risk that an answer already exists judged medium; audit search on 2026-12-17, "Sea Ice Outlook July September extent forecast skill damped anomaly benchmark": nothing newer found. Sources: the referee opened and confirmed 0 of 2. Wording: two blind readers agreed with the referee's key on 5 of 5 test cases, on 1 of those differing only over which of the two no-credit labels the entry implies; the entry was updated after the search audit, and a third reader then agreed on 5 of 5.

## EARTH-07 · Streamflow in ungauged basins: the CAMELS-US record

`kind: record` `reach: compute` `checker: P` `cost: GPU-days to train, minutes to score`

**Question.** What is the highest median Nash-Sutcliffe efficiency of daily streamflow, over the 531 CAMELS-US basins of the 2019 benchmark [1], reached by a model that predicts each basin without any streamflow observation from that basin (cross-validation across basins)?

**Counts as an answer.** The end is a median of at least 0.76, the best value an ensemble reached in [1] when every basin's own record was used in training. Partial: a median above 0.726, the highest reported so far [3]. Either needs all 531 basins; random cross-validation across basins with at least 5 folds; one declared scoring period of at least ten water years, the same for every basin; no streamflow observation of a held-out basin in training, tuning or model input; and fold assignments, code and per-basin scores published. A median of 0.726 or less, or a subset of basins, earns nothing.

**Checker.** Recompute the Nash-Sutcliffe efficiency for each basin from the submitted simulated series and the public CAMELS-US observations, confirm from the code and fold files that no fold was trained on its own test basins, and take the median. Minutes on a laptop once predictions are posted; retraining takes GPU-days.

**Known.** One network trained on all 531 basins and tested on the same basins in another ten-year period gave ensemble medians of 0.76 with catchment attributes as plain inputs and 0.74 in its entity-aware variant [1]. For basins withheld from training, the reference value is 0.69 [3], from a study that used 12-fold cross-validation across basins [2]. A 2026 preprint reports 0.726 with 5-fold cross-validation over the same 531 basins [3].

**Posed by.** The hydrologists' problem of prediction in ungauged basins, as benchmarked on CAMELS-US by Kratzert and co-authors [2]. Sharpened here: the fixed list of 531 basins, the median as the statistic, a scoring period of ten water years as in [1], and the best gauged-basin score of [1] as the end.

**Why it matters.** Most rivers have no gauge; flood and water-supply forecasts there depend on models that transfer from gauged basins.

**Status.** Open as of 2026-12-17. Searched: "CAMELS 531 basins LSTM benchmark median NSE prediction in ungauged basins record". Not run: "prediction in ungauged basins CAMELS-US median NSE state of the art 2026 cross-validation". A 2025 preprint reported at about 0.79 median, above the 0.76 end, could not be opened [4]: it may already be answered and this run could not tell. Its folds, basins, period and inputs would settle it.

**Sources.**
1. Kratzert F, Klotz D, Shalev G, Klambauer G, Hochreiter S, Nearing G. Benchmarking a Catchment-Aware Long Short-Term Memory Network (LSTM) for Large-Scale Hydrological Modeling. Preprint, 2019, versions 1 and 2 (version 2 carries the title Towards Learning Universal, Regional, and Local Hydrological Behaviors via Machine-Learning Applied to Large-Sample Datasets). arXiv:1907.08456 (seen: page)
2. Long Short-Term Memory networks for Prediction in Ungauged Basins, code for a 2019 Water Resources Research paper: README, main.py and train_pub.sh, branch master as read on 17 December 2026. https://github.com/kratzert/lstm_for_pub (seen: page)
3. Preprint on streamflow prediction for the 531 CAMELS-US basins. EGUsphere, 2026. https://egusphere.copernicus.org/preprints/2026/egusphere-2026-1965/ (seen: search)
4. Preprint ensembling a differentiable process model (delta-HBV) with LSTMs, reported at a median Nash-Sutcliffe efficiency of about 0.79 on the CAMELS ungauged-basin test and about 0.70 on the ungauged-region test; the search summary warns that the setup is not directly comparable. EGUsphere, 2025. https://egusphere.copernicus.org/preprints/2025/egusphere-2025-483/egusphere-2025-483.pdf (seen: search)

*Vetting.* Referee: revised; risk that an answer already exists judged high; audit search on 2026-12-17, "ungauged basin streamflow CAMELS median NSE cross validation state of the art 2026": unclear (The search confirmed the already-cited 0.726 median NSE of egusphere-2026-1965 (5-fold cross-validation over the same 531 CAMELS-US basins, reported as improving on a 0.69 state of the art), but also reported a 2025 preprint ensembling a differentiable process model (delta-HBV) with LSTMs at a median NSE of about 0.79 for the ungauged-basin test and about 0.70 for the ungauged-region test on CAMELS, which the entry does not cite and which would sit above its 0.76 end. Reported from the summary only, which itself warns the setup is not directly comparable; egusphere is not one of the two permitted hosts, so I could not open it. I did fetch arXiv:2606.02791 by the permitted route and it is not a candidate (671 CAMELS gauges scored against NOAA National Water Model retrospective simulations, normalized NSE). What would settle it: whether that 2025 preprint uses all 531 basins, random cross-validation with at least 5 folds, one declared scoring period of at least ten water years common to every basin, no held-out basin streamflow in training, tuning or input, and published fold assignments, code and per-basin scores). Sources: the referee opened and confirmed 1 of 3. Wording: two blind readers agreed with the referee's key on 5 of 5 test cases.

## EARTH-08 · How much colder was the Last Glacial Maximum?

`kind: value` `reach: compute` `checker: P` `cost: weeks of analysis, given both groups' code and priors`

**Question.** By how much was global mean surface air temperature at the Last Glacial Maximum lower than in the pre-industrial period, to within 0.5 °C?

**Counts as an answer.** Yes: two reconstructions by groups sharing no author, with priors from different climate models, public proxy data, prior fields and code, for the same glacial interval and baseline, central estimates at most 0.5 °C apart, each moving at most 0.5 °C when rerun with the other's prior. Partial: a rerun of one published reconstruction in which one named change (prior, proxy set or proxy calibration) moves its central estimate by more than 0.8 °C, half the gap between the published 6.1 and 4.5 °C, towards the other value. There is no "no" side. Anything meeting neither of these earns nothing.

**Checker.** Rerun the reconstructions' public code and proxy compilations with the priors exchanged and compare the global means. Priors count as different only if they share no climate model, versions of one model counting as the same model. A baseline of the last 4,000 years, as in [1], counts as pre-industrial if both reconstructions use it. A paleoclimate group, or any analyst with the public files, can do it in weeks.

**Known.** A data-assimilation reconstruction that combines sea-surface-temperature proxies with an isotope-enabled model ensemble gives a cooling of 6.1 °C (95% interval 5.7 to 6.5) between 23,000 to 19,000 years ago and the last 4,000 years [1][3]. Its later versions give 5.4 °C (4.9 to 5.9) after adding prior simulations with a colder baseline, and 5.9 °C (5.5 to 6.4) after removing them; all its priors are versions of one climate model [3]. Another reconstruction gives 4.5 ± 0.9 °C, which its authors call "substantially less cold", attributing the difference mainly to the choice of prior [2].

**Posed by.** Annan and co-authors, who set their result against that of Tierney and co-authors and name the prior as the main cause [2]. Sharpened here: a prior-exchange test between independent groups and a tolerance of 0.5 °C, about the half-width of the tighter published interval [1].

**Why it matters.** Glacial cooling is a main observational constraint on climate sensitivity; 1.6 °C of disagreement passes straight into that estimate.

**Status.** Open as of 2026-12-17. Searched: "Last Glacial Maximum global mean cooling estimates disagree Tierney 6.1 Annan 4.5 Osman 7.0 reconciliation". Not run: "Last Glacial Maximum global mean temperature new reconstruction 2025 2026 prior sensitivity data assimilation". Audited 2026-12-17: an abstract reports a new data-assimilation reconstruction [4], the LGMR a further product, neither with a global mean; not settled without those means on this interval and baseline. Nearest result: [2].

**Sources.**
1. Tierney J, et al. Glacial cooling and climate sensitivity revisited. Nature, 2020. https://doi.org/10.1038/s41586-020-2617-x (seen: search)
2. Annan J, et al. Reconstruction of surface temperature at the Last Glacial Maximum. Climate of the Past 18, 1883, 2022. https://cp.copernicus.org/articles/18/1883/2022/cp-18-1883-2022.pdf (seen: search)
3. Tierney J. lgmDA, data and results of the Last Glacial Maximum data assimilation: README (branch master) and the README files of versions 2.0 (8 August 2021) and 2.1 (7 February 2022), as read on 17 December 2026. https://github.com/jesstierney/lgmDA (seen: page)
4. Cooper. Abstract on a coupled atmosphere-ocean data assimilation spanning the Last Glacial Maximum, combining observational and dynamical constraints; the listing carries no numbers. EGU26-13274. https://meetingorganizer.copernicus.org/EGU26/EGU26-13274.html (seen: search)

*Vetting.* Referee: revised; risk that an answer already exists judged medium; audit search on 2026-12-17, "Last Glacial Maximum global mean cooling new reconstruction prior sensitivity 2026": unclear (No 2026 paper with a cooling figure was returned, but an EGU 2026 abstract by Cooper (EGU26-13274) is reported to describe a new coupled atmosphere-ocean data-assimilation reconstruction spanning the Last Glacial Maximum, combining observational and dynamical constraints, with no numbers in the listing; the search also confirmed that Osman and co-authors' proxy-constrained LGM-to-present product (the LGMR) exists as a further reconstruction the entry's Known nowhere mentions, though no cooling value for it was returned. Both are reported from the summary only, and neither shows the prior-exchange test the bar requires. What would settle it: the global-mean cooling, 95% interval, glacial interval, baseline and prior climate model of the Cooper reconstruction once published, and the LGMR's global mean on the entry's interval and baseline). Sources: the referee opened and confirmed 1 of 3. Wording: two blind readers agreed with the referee's key on 5 of 5 test cases, on 3 of those differing only over which of the two no-credit labels the entry implies; the entry was updated after the search audit, and a third reader then agreed on 5 of 5.

## EARTH-10 · A spring leaf-out forecast that beats the calendar

`kind: predict` `reach: compute` `checker: O` `cost: two springs of daily forecasts, scored automatically`

**Question.** Is there a forecasting model for spring canopy greenness (gcc_90, from tower cameras) at the deciduous broadleaf forest sites of the NEON Ecological Forecasting Challenge whose real-time forecasts have a lower mean continuous ranked probability score, over all those sites and all horizons from 1 to 30 days for a whole spring, than the challenge's day-of-year `climatology` model?

**Counts as an answer.** Yes: forecasts under one model identifier, submitted before the dates covered, with a lower mean score than `climatology` over every deciduous broadleaf site, target date 1 February to 30 June, horizon 1 to 30 days for which it has a score, in two consecutive springs with the same code (refitting by that code allowed). A missing forecast voids the spring. Past rounds count. No: cannot be shown. Partial: the same in at least one spring, or in two consecutive springs for horizons of 1 to 7 days only. No credit for hindcasts. Anything short of the partial rung earns nothing.

**Checker.** The challenge's standing infrastructure: it accepts only predictions of the future at the time of submission, generates baseline forecasts, among them `climatology` (the mean of past observations for each site and day of year), and scores every submission by the continuous ranked probability score, lower being better, against the camera observations as they arrive [3][4][5][6]. The means over the stated sites, dates and horizons are a short computation on its score files.

**Known.** In the analysed spring round, 18 models, including a persistence null and a day-of-year-mean null, made 192,536 predictions for eight deciduous broadleaf sites. The models based on the day-of-year historical mean had the highest predictive skill over the challenge period; skill was highest at short lead times and at sites that greened up earlier [1][2]. The challenge now lists 15 deciduous broadleaf forest sites and accepts daily forecasts at least 30 days ahead [3]; its own `climatology` baseline forecasts 35 days ahead from the mean of past observations for each site and day of year [6].

**Posed by.** The Ecological Forecasting Initiative's challenge, which scores every entry against null models, and the analysis of its phenology round by Wheeler and co-authors [1]. Sharpened here: one named null, a whole spring (1 February to 30 June, set here), all sites, complete coverage, and a repeat the next year.

**Why it matters.** Leaf-out timing drives carbon uptake, frost damage and pollen seasons; ecologists need to know whether process knowledge beats a calendar.

**Status.** Open as of 2026-12-17. Searched: "NEON Ecological Forecasting Challenge synthesis forecasts versus climatology null model skill horizon". Not run: "NEON phenology forecasting challenge gcc_90 PhenoCam 35 days ahead CRPS day-of-year mean null model Wheeler 2024". Read: the challenge's documentation and baseline code [3][4][5][6]. Nearest result: the null model won the analysed round [1]; later rounds were not examined.

**Sources.**
1. Wheeler K, et al. Predicting spring phenology in deciduous broadleaf forests: NEON phenology forecasting community challenge. 2024. https://repository.library.noaa.gov/view/noaa/61954 (seen: search)
2. Pacific Northwest National Laboratory. Publication record for the same paper, April 2024. https://www.pnnl.gov/publications/predicting-spring-phenology-deciduous-broadleaf-forests-neon-phenology-forecasting (seen: search)
3. NEON Ecological Forecasting Challenge documentation. Theme: Phenology. Branch main as read on 17 December 2026. https://github.com/eco4cast/neon4cast-docs/blob/main/Phenology.qmd (seen: page)
4. NEON Ecological Forecasting Challenge cyberinfrastructure, README, branch main as read on 17 December 2026. https://github.com/eco4cast/neon4cast-ci (seen: page)
5. NEON Ecological Forecasting Challenge documentation. How did my forecast perform? Branch main as read on 17 December 2026. https://github.com/eco4cast/neon4cast-docs/blob/main/Evaluation.qmd (seen: page)
6. NEON Ecological Forecasting Challenge cyberinfrastructure. Baseline script phenology_climatology.R, branch main as read on 17 December 2026. https://github.com/eco4cast/neon4cast-ci/blob/main/baseline_models/models/phenology_climatology.R (seen: page)

*Vetting.* Referee: revised; risk that an answer already exists judged high; audit search on 2026-12-17, "NEON ecological forecasting challenge phenology forecast beats climatology baseline skill": nothing newer found. Sources: the referee opened and confirmed 1 of 6. Wording: two blind readers agreed with the referee's key on 5 of 5 test cases, on 1 of those differing only over which of the two no-credit labels the entry implies; the entry was updated after the search audit, and a third reader then agreed on 5 of 5.

## EARTH-11 · Growth of an organism above 122 °C

`kind: exists` `reach: lab` `checker: L` `cost: two labs, months each`

**Question.** Is there an organism whose cell number increases in culture at a temperature above 122 °C, at any pressure?

**Counts as an answer.** Yes: a culture held above 122 °C, with the temperature measured inside the vessel and its uncertainty smaller than the margin claimed above 122 °C, in which cell number increases through two successive transfers into fresh medium at that temperature, with sterile and killed-cell controls, reproduced by a second laboratory from the deposited strain. No: cannot be shown; the question stays open until a yes. Partial: the same result not yet reproduced by a second laboratory. No credit for survival without growth. Anything short of the partial rung earns nothing, whether or not a second laboratory reproduced it.

**Checker.** A second microbiology laboratory with high-pressure, high-temperature culture vessels regrows the deposited strain at the claimed temperature and counts cells against sterile controls. Months of work; few laboratories have the vessels, but the methods are standard.

**Known.** The record is 122 °C. Methanopyrus kandleri strain 116 grew up to 116 °C at 0.4 MPa and up to 122 °C at 20 MPa [1][2]. The previous reproducible record was 113 °C, set in 1997 by Pyrolobus fumarii [1]. Reference pages still give 122 °C as the highest growth temperature [3].

**Posed by.** The JAMSTEC-led team whose 2008 report presents the result as an extension of the temperature maximum for cell proliferation [1][2]. Sharpened here: growth shown by serial transfer, any pressure allowed, and replication from a deposited strain.

**Why it matters.** The limit sets how deep the biosphere reaches into crust and sediment, and which environments on other worlds are searched for life.

**Status.** Open as of 2026-12-17. Searched: "upper temperature limit of life 122 °C Methanopyrus kandleri strain 116 record still stands". Not run: "hyperthermophile growth above 122 °C new record 2025 2026". Nearest result: 122 °C, from 2008 [2].

**Sources.**
1. JAMSTEC. Press release, 29 July 2008. https://www.jamstec.go.jp/e/about/press_release/20080729/index.html (seen: search)
2. Abstract of the 2008 paper on strain 116. PNAS 105, 10949. https://ui.adsabs.harvard.edu/abs/2008PNAS..10510949T/abstract (seen: search)
3. Wikipedia. Methanopyrus. https://en.wikipedia.org/wiki/Methanopyrus (seen: search)

*Vetting.* Referee: kept as written; risk that an answer already exists judged low; audit search on 2026-12-17, "highest temperature at which an organism grows record above 122 C": nothing newer found. Sources: the referee opened and confirmed 0 of 3. Wording: two blind readers agreed with the referee's key on 5 of 5 test cases, on 2 of those differing only over which of the two no-credit labels the entry implies; the entry was updated after the search audit, and a third reader then agreed on 5 of 5.

## EARTH-12 · A plant whose own cells fix atmospheric nitrogen

`kind: exists` `reach: lab` `checker: L` `cost: one lab, weeks, with 15N2 gas`

**Question.** Is there a land plant carrying nitrogenase genes in its own nuclear, mitochondrial or plastid genome that, grown free of nitrogen-fixing microbes, incorporates nitrogen from N2 gas into its tissue at a rate above that of its untransformed parent line?

**Counts as an answer.** Yes: a transgenic line, grown as whole plants under sterile conditions and tested free of nitrogen-fixing microbes, whose tissue gains more 15N from 15N2 gas than the untransformed parent, by more than twice the standard error of the difference, in each of three independent experiments, repeated by a second laboratory on seed of the same line. No: cannot be shown. Partial: that result without the second laboratory; a complete nitrogenase (Fe protein and MoFe protein) isolated from plant tissue that reduces substrate in vitro; or acetylene reduction by the sterile-grown plant without the 15N test. Single active components earn nothing.

**Checker.** A second plant laboratory grows the seed under sterile conditions, exposes plants to 15N2, and measures 15N enrichment by isotope-ratio mass spectrometry against the parent line, with culture and sequencing tests for contaminating bacteria. A plant that houses a nitrogen-fixing microbe or a transplanted nitrogen-fixing organelle does not count: the genes must sit in the plant's own genomes. Weeks; standard methods.

**Known.** Single components work: the nitrogenase Fe protein expressed in rice and targeted to mitochondria was active [1], and NifB variants made in plant mitochondria and chloroplasts supported cofactor synthesis in vitro [2]. A NifH variant purified from yeast met the Fe protein's functional requirements, but was less active in tobacco [5]. Sixteen Nif proteins were expressed in plant mitochondria, four of them together [3]. NifD is cleaved in plant mitochondria and is insoluble; a degradation-resistant NifD-NifK fusion kept its function when assayed in E. coli [4]. The searches found no report of an active complete enzyme in a plant.

**Posed by.** The groups engineering nitrogenase into cereals, who present each component as a step towards crops that fix nitrogen [1][2]. Sharpened here: 15N2 incorporation in a sterile-grown plant as the test, and the complete enzyme in vitro as the named partial result.

**Why it matters.** Cereal growers and regions short of fertiliser: synthetic nitrogen is a major cost and energy input of grain production.

**Status.** Open as of 2026-12-17. Searched: "functional nitrogenase expressed in plant cells cereal engineering nif genes mitochondria progress 2025 2026"; "nitrogenase activity in plant organelle 2025 NifDK assembly plant mitochondria eukaryotic nitrogenase first active". Nearest result: active Fe protein in rice [1].

**Sources.**
1. Functional expression of the nitrogenase Fe protein in transgenic rice. Communications Biology, 2022. https://www.ncbi.nlm.nih.gov/pmc/articles/PMC9534833/ (seen: search)
2. Functional Nitrogenase Cofactor Maturase NifB in Mitochondria and Chloroplasts of Nicotiana benthamiana. 2022. https://www.ncbi.nlm.nih.gov/pmc/articles/PMC9239050/ (seen: search)
3. Expression of 16 Nitrogenase Proteins within the Plant Mitochondrial Matrix. 2017. https://www.ncbi.nlm.nih.gov/pmc/articles/PMC5334340/ (seen: search)
4. Engineering a functional NifDK polyprotein resistant to mitochondrial degradation. bioRxiv preprint. https://www.biorxiv.org/content/10.1101/755116.full.pdf (seen: search)
5. A NifH variant from Hydrogenobacter thermophilus that met the functional requirements of the nitrogenase Fe protein when purified from yeast but was less active in tobacco leaves, with mitochondrial iron-sulfur cluster availability named as the bottleneck. Communications Biology, 2021. https://www.ncbi.nlm.nih.gov/pmc/articles/PMC7782807/ (seen: search)

*Vetting.* Referee: revised; risk that an answer already exists judged medium; audit search on 2026-12-17, "functional nitrogenase in transgenic plant 15N2 nitrogen fixation plant mitochondria": nothing newer found. Sources: the referee opened and confirmed 0 of 4. Wording: two blind readers agreed with the referee's key on 5 of 5 test cases.

## EARTH-13 · Engineered photosynthesis that raises seed yield across seasons

`kind: exists` `reach: campaign` `checker: O` `cost: field trials, two seasons, two sites or more`

**Question.** Is there a line of a grain or oilseed food crop, changed only in genes whose protein products act in light capture, photoprotection, carbon fixation (including CO2 concentration) or photorespiration, whose seed yield per hectare exceeds that of its unchanged parent line in replicated field plots across at least two growing seasons and at least two sites?

**Counts as an answer.** Yes: a peer-reviewed report of randomised, replicated field plots in which the changed line's seed yield per hectare exceeds the parent's, with a 95% confidence interval above zero, in a combined analysis of four or more site-seasons covering at least two seasons and two sites, every site-season grown being reported. The developers' own trials count. A selectable marker gene is allowed; a changed regulator, such as a transcription factor, is not. No: cannot be shown. Partial: the same within one season or at one site, or for biomass instead of seed yield. Anything that meets neither of these earns nothing.

**Checker.** The claim is read against the report's yields for every site-season. The parent may be the untransformed cultivar or null segregants of the same cross, grown in the same trial. An independent group or a public variety-trial network can then grow the deposited seed beside the parent line in randomised plots and weigh the harvest. One further season at two sites; the rules for field release of transgenic plants apply.

**Known.** Soybean carrying the three-gene VPZ construct, which speeds recovery from photoprotection: in replicated field trials five lines yielded more seed, on average 24.5% more than the wild type, with seed protein unchanged; the authors wrote that repeatability across environments remained to be determined [1][2]. Tobacco with a photorespiratory bypass gained 20% and 24% biomass in two seasons, which is biomass in a non-food crop [3].

**Posed by.** The RIPE project, whose soybean report leaves repeatability across environments open [1][2]. Sharpened here: seed yield, two seasons and two sites as the least that tests repeatability, the gene classes that count, and reporting of every trial.

**Why it matters.** Breeders and funders of food-security research need to know whether photosynthesis engineering carries over from one good season to farmers' fields.

**Status.** Open as of 2026-12-17. Searched: "engineered photosynthesis crop yield multi-year multi-location field trial soybean VPZ RIPE 2025 result seed yield"; "photosynthesis engineering field trial yield increase not replicated across years Khaipho-Burch 2023 Nature criteria yield claims". Nearest result: the soybean gain of 2022 [1].

**Sources.**
1. RIPE project paper on VPZ soybean field trials. Science, 2022. doi:10.1126/science.adc9831 (seen: search)
2. University of Illinois. RIPE researchers prove bioengineering better photosynthesis increases yields in food crops for the first time ever. News release, 2022. https://www.aces.illinois.edu/node/1532 (seen: search)
3. Field study of a synthetic photorespiratory bypass in tobacco. https://pmc.ncbi.nlm.nih.gov/articles/PMC7745124 (seen: search)

*Vetting.* Referee: revised; risk that an answer already exists judged medium; audit search on 2026-12-17, "engineered photosynthesis crop seed yield multi-year multi-site field trial 2026": nothing newer found. Sources: the referee opened and confirmed 0 of 3. Wording: two blind readers agreed with the referee's key on 5 of 5 test cases, on 1 of those differing only over which of the two no-credit labels the entry implies; the entry was updated after the search audit, and a third reader then agreed on 5 of 5.
