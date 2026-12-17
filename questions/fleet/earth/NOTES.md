# Notes for the Earth, climate and living systems entries (round one)

Date of work: 2026-12-17. `seen: page` in the candidates means the paper or file was
downloaded into `scratch/` and read; everything else came from search summaries.

**Limit met during the work.** The web-search budget shared by the fleet ran out
part-way through. Twenty-two searches ran. Entries EARTH-01, EARTH-02, EARTH-12 and
EARTH-13 have two status queries that ran. The other nine have one query that ran
and one that was sent but not run; each Status paragraph says so. A referee should
rerun those second queries first.

## (a) Existing lists, blind tests, benchmarks and prizes found

- CSEP, Collaboratory for the Study of Earthquake Predictability. https://cseptesting.org/ . Prospective and retrospective tests of earthquake forecasts; consistency tests on simulated daily forecasts. (Named in arXiv:2410.08226, read.)
- EarthquakeNPP. https://github.com/ss15859/EarthquakeNPP . Public Californian catalogues with fixed chronological splits, a reference ETAS model and scoring scripts (log-likelihood and CSEP tests). Used as the checker of EARTH-01.
- AI Weather Quest, ECMWF. https://aiweatherquest.ecmwf.int/ . Real-time weekly quintile forecasts of 2 m temperature, sea-level pressure and precipitation at weeks 3 and 4, scored by ranked probability skill score against ERA5T; continuing beyond its first year. (Protocol read in arXiv:2607.05100; site itself not opened.) Checker of EARTH-05.
- Sea Ice Outlook, Sea Ice Prediction Network. Yearly real-time forecasts of September Arctic sea-ice extent since 2008, assessed against trend and damped-anomaly benchmarks. https://repository.library.noaa.gov/view/noaa/52647 . Checker of EARTH-06.
- NEON Ecological Forecasting Challenge, Ecological Forecasting Initiative. Real-time forecasts of phenology (daily camera greenness, 47 sites), water temperature, dissolved oxygen and other targets; only predictions of the future are accepted; baselines and scoring are automated. https://github.com/eco4cast/neon4cast-docs/blob/main/Phenology.qmd and https://github.com/eco4cast/neon4cast-ci (both read). Checker of EARTH-10.
- CAMELS-US 531-basin streamflow benchmark, with cross-validation across basins for ungauged prediction. Code: https://github.com/kratzert/lstm_for_pub . Checker of EARTH-07.
- IMBIE, Ice sheet Mass Balance Inter-comparison Exercise. https://essd.copernicus.org/articles/15/1597/2023/ . Reconciles 50 satellite estimates of ice-sheet mass balance by three techniques; East Antarctica 3 ± 15 Gt per year for 1992-2020.
- Global Carbon Budget 2025. https://essd.copernicus.org/articles/18/3211/2026/ . Yearly closure test of the carbon budget; reports a budget imbalance (−1.7 GtC per year for 2024); the ocean sink is estimated both with ocean biogeochemistry models and with fCO2-based products, and a discrepancy between methods on the mean ocean sink is listed as unresolved.
- Earth's energy imbalance, satellites against models: Bimpiri, Hocking and Mauritsen, Earth System Dynamics 17, 877, 2026. https://esd.copernicus.org/articles/17/877/2026/ . Compares CERES with 30 models for 2001-2025.
- Beyond EPICA Oldest Ice. https://meetingorganizer.copernicus.org/EGU26/EGU26-13891.html . An ice core reaching 1.2 million years; first coarse CO2 record across the Mid-Pleistocene Transition shown at a 2026 meeting. A measurement campaign that acts as a checker for one question (see dropped ideas).
- Known to the writer but not looked up in this run, so no link is given and nothing in the candidates rests on them: WeatherBench 2 (medium-range weather scores), ChaosBench and ClimSim (machine-learning climate benchmarks), the global GEAR1 earthquake forecast used as a CSEP reference, the list "Twenty-three unsolved problems in hydrology", the list of 100 fundamental ecological questions, the NHC yearly verification of hurricane forecasts, the IRI plume of El Niño forecasts.
- No prize with written criteria was found for this field in the searches that ran.

## (b) Ideas dropped

- Equilibrium climate sensitivity to within 1 K: settled by assessment panels, not by a checker; EARTH-08 takes one concrete constraint on it instead.
- Sign and size of the cloud feedback: no search ran; no cheap checker in view.
- Sign of the East Antarctic mass balance: only the combined IMBIE value was confirmed; values by technique were not, and the tolerance had no origin.
- Trend of the Atlantic overturning at 26.5°N: needs a longer mooring record; reads as a forecast.
- Sea-level budget closure after 2016: no search ran; present state unknown to the writer.
- Ocean carbon sink, models against fCO2 products: the 2025 budget was found, the two numbers were not confirmed.
- Energy imbalance trend, models against CERES: a 2026 paper finds models low but "barely within the range of uncertainty"; no clean pass or fail.
- Glacial CO2 before the Mid-Pleistocene Transition: first data already presented in 2026, so an answer may be months away; thresholds from blue-ice and boron records could not be confirmed.
- El Niño across the spring barrier: many hindcast claims (one of 20 months' lead) that are prone to leakage; no standing prospective referee was confirmed.
- Hurricane intensity error record: no search ran.
- Medium-range weather record on WeatherBench 2: leaderboard numbers not confirmed.
- Number of species on Earth; number of prokaryote taxa: turns on the definition of a species; no cheap checker.
- Mid-Holocene warmer or cooler than pre-industrial: no search ran.
- Density of the deep-mantle provinces; rotation of the inner core: no search ran; the second seems partly answered.
- Younger Dryas impact: no agreed decisive measurement.
- Tropical Pacific sea-surface-temperature gradient trend in model ensembles: needs one agreed index; some ensembles may already contain the observed trend.
- C4 rice; perennial wheat at 80% of annual yield: overlap with EARTH-13; not searched.
- Insect decline; trend of local species richness: the dispute is about how sites were chosen, which computation does not settle.
- Evolutionary rescue of a wild vertebrate: criteria for "rescue" too loose to referee.
- Earthquake b-value traffic light: overlaps with EARTH-01.
- Radiative forcing of the 2020 shipping-fuel rule: every estimate depends on a model; weak checker.
- Carbon export by the ocean's biological pump to within 1 PgC per year: no cheap checker.
- Shortest program for the Mauna Loa CO2 record or a station-temperature table: no league or checker exists yet; it would have to be built before the entry could be honest.
