# Notes: materials, chemistry and energy (round one, 17 December 2026)

## Limits of this round

- The shared web-search budget ran out after 26 successful searches. Eight entries
  (01, 03, 04, 09, 10, 11, 12, 13) therefore record one search that ran and one query
  that was written but refused; their Status lines say so. A referee should run those
  second queries first.
- Sources marked `seen: page` were downloaded (arXiv PDFs, GitHub files) into
  `scratch/` and read. Everything else is `seen: search`: the link and the facts come
  from a search result summary, and the page itself was not opened.
- Three numbers were computed here and are marked as such in the entries: 19 kJ/mol
  (RT ln(1/x) at 298 K, 420 ppm) and 310 kJ/mol (7 GJ per tonne) in MATTER-07;
  0.66 hartree (642 + 14 millihartree) in MATTER-10; −19.2 kcal/mol (−80.3 kJ/mol) in
  MATTER-11.

## Source attributions to double-check

- MATTER-02: two Physics World articles came back; which one carries the remark that a
  conductivity measurement is still needed (source 2) and which covers the disputed
  reflectance claim (source 3) was inferred from the summary.
- MATTER-04, source 1: the goal sentence (500 Wh/kg, 1,000 cycles) was in the search
  summary; it may sit on the PNNL news page of 28 June 2021
  (https://www.pnnl.gov/news-media/longer-lived-lithium-metal-battery-marks-step-forward-electric-vehicles)
  and not on the INL page.
- MATTER-05, source 2: the 1 A/cm², 71% result was in the summary; the link is one of
  two returned (the other is https://pmc.ncbi.nlm.nih.gov/articles/PMC9926485). A 2019
  AIChE talk (paper 557a) states the REFUEL efficiency bar as ">86%", a different
  metric from the 60% of the 2017 abstract; the entry uses the 2017 wording.
- MATTER-08, source 6: "ITER is designed for a ratio near 10" came from the summary;
  the page may be the World Economic Forum explainer
  (https://www.weforum.org/stories/energy-transition/nuclear-fusion-science-explained/).
- MATTER-10: the entry fixes the sector as 113 electrons and spin projection 3/2, so
  that an unrestricted wavefunction gives a valid upper end. The published lower bound
  [2] is described there as the "S = 3/2 ground-state problem"; whether it also holds
  for the whole spin-projection sector was not checked, so the 0.66 hartree baseline
  is approximate.
- MATTER-11: the definition of interaction energy (monomers frozen as in the dimer)
  is the usual convention for this benchmark geometry and was written from that
  convention, not copied from [1] or [2].
- MATTER-12: no per-target results of the seventh blind test were read. "Partial" is
  defined relative to the best single submission in the published reports, which the
  referee should look up.

## (a) Existing lists, blind tests, benchmarks and written targets found

- CCDC crystal structure prediction blind tests (seven so far): predicted crystal structures against unpublished experimental ones, by COMPACK overlay. https://ccdc.cam.ac.uk/Community/initiatives/cspblindtests/csp-blind-test-7
- Matbench v0.1: 13 materials-property tasks with fixed folds and a scoring package; three or four have measured targets (band gap, metallicity, glass formation, steel yield strength). https://matbench.materialsproject.org/ and https://github.com/materialsproject/matbench
- JARVIS-Leaderboard (NIST): benchmarks for machine learning, electronic structure and force fields, some against experiment. https://pages.nist.gov/jarvis_leaderboard
- Matbench Discovery: machine-learned prediction of crystal stability, scored against calculated energies (link returned by search, not examined). https://perssongroup.lbl.gov/papers/Riebesell_et_al-2025-Nature_Machine_Intelligence.pdf
- GNoME data release: 381,000 predicted stable crystals, later more than 520,000 within 1 meV/atom of the hull; a list to test, not a checker. https://github.com/google-deepmind/materials_discovery
- FeMo-cofactor active-space model, public integral file: the de facto benchmark for quantum-chemistry resource estimates. https://github.com/zhendongli2008/Active-space-model-for-FeMoco
- US Department of Energy technical targets for PEM electrolysis: status and target tables (current density, voltage, degradation, lifetime, metal loading). https://www.energy.gov/eere/fuelcells/technical-targets-proton-exchange-membrane-electrolysis
- ARPA-E REFUEL programme targets for electrochemical ammonia (current density, coulombic and energy efficiency). https://aiche.org/conferences/aiche-annual-meeting/2017/proceeding/paper/618e-future-ammonia-production-improvement-haber-bosch-process-or-elecrochemical-synthesis
- Battery500 consortium goal (500 Wh/kg, 1,000 cycles). https://inl.gov/?p=2381
- ISOS stability protocols for perovskite cells and an ISOS stability contest (2025), in which cells were validated at several institutions under ISOS-L-3 at 85 °C. https://actu.epfl.ch/news/pv-lab-wins-international-pv-stability-contest-in
- IEC 61215 module qualification, and the perovskite-specific IEC TS 63624-1 named as emerging, per a review on outdoor stability. https://pubs.rsc.org/en/content/articlehtml/2026/cs/d5cs01085c
- JRC one-year outdoor test of perovskite modules at Ispra (June 2024 to June 2025). https://publications.jrc.ec.europa.eu/repository/handle/JRC145431
- National Ignition Facility gain records as the written measure of inertial fusion gain. https://annual.llnl.gov/sites/annual/files/2026-02/llnlannual25-3-national-ignition-facility.pdf
- libra-toolbox, the open-source analysis code of the BABY and LIBRA tritium experiments, named in arXiv:2509.26174.
- Not looked up before the budget ran out, so no link: the certified solar-cell efficiency tables and chart, the carbon-removal prize rules, the hydrogen-storage targets, the SAMPL and solubility blind challenges.

## (b) Ideas dropped

- Thermoelectric figure of merit of 2 or more near 300 K: search found values of about 1 to 1.3 and no agreed record or cross-laboratory protocol; no sourced origin for the threshold.
- Perovskite solar cell lifetime (outdoor degradation against silicon, or hours under ISOS-L-3): the numbers that would give the threshold an origin (field degradation rate of silicon, what the IEC sequence demands) could not be sourced before the budget ran out; makers may already claim IEC 61215 passes.
- Single-junction efficiency against the detailed-balance limit: neither the limit nor the standing gallium arsenide record was confirmed in this run. A January 2026 claim of 27.87% for a perovskite cell was found (https://www.pv-magazine.com/2026/01/28/chinese-startup-claims-record-breaking-27-87-efficiency-for-single-junction-perovskite-solar-cell/).
- Carbon dioxide to ethylene at industrial current density: facts found (cells usually under 200 h; one stack 1,000 h at 50% faradaic efficiency and 10 A total), but no single target set with an origin.
- Desalination energy against the thermodynamic minimum: judged largely answered for seawater reverse osmosis; not searched.
- Inertial fusion wall-plug gain of one: a second fusion-gain entry; wall-plug accounting not sourced.
- How many of the GNoME crystals have been made (census by computation): the count needs a licensed database, or a public one whose deposit dates were not verified; two 2026 preprints already set GNoME against the experimental record (arXiv:2606.30967, arXiv:2612.09417). A sampled-synthesis version has no clean "no" side.
- Nickelate, or predicted hydride, superconductors at ambient pressure: narrower siblings of MATTER-01.
- Hydrogen storage material at the Department of Energy system targets: targets not looked up.
- Solid electrolyte conductivity record: no threshold with an origin.
- Direct methane to methanol beyond the selectivity-conversion limit: not searched.
- Oxygen-reduction catalysts without platinum-group metals: overlaps MATTER-06.
- Enzymatic breakdown of crystalline PET: belongs with the biology writers.
- Battery cycle-life prediction from early cycles on a public dataset: current best score not verified.
- Reaction-outcome and yield prediction benchmarks: no single agreed held-out test found.
- Melting point and density maximum of water from first principles: "first principles" is hard to bound, and the checker costs as much as the answer.
- Spin gap of herbertsmithite; quantised anomalous Hall effect at higher temperature: no existing checker found, weak tie to materials and energy use.
- Matbench Discovery and catalyst leaderboards as record questions: targets are calculated, not measured, and any threshold would be arbitrary.
- Predicting the measured breeding ratio of the next LIBRA stage by neutron transport before it is measured: too narrow.
