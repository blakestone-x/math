# Law and public rules: notes for round one

Date: 17 December 2026. The fleet's shared web-search budget ran out after eight
searches from this desk; three more went through near the end (for LAW-06, LAW-11
and LAW-12). Everything else was read directly from arXiv and from public GitHub
repositories. Every entry whose Status lists a query as "not run" still needs a
referee's search for openness; LAW-01, LAW-09 and LAW-10 need it most.

## (a) Existing lists, blind tests, benchmarks and prizes found

Rules written as programs (each is a checker: run it on a stated input)

- PolicyEngine US, https://github.com/PolicyEngine/policyengine-us : open model of US federal and state taxes and benefits; version 2.235.2 on the main branch today. Has its own `cliff_gap` and `is_on_cliff` variables; the step is 1,000 dollars.
- policyengine-taxsim, https://github.com/PolicyEngine/policyengine-taxsim : emulator of TAXSIM-35 with record-by-record comparison at a 15-dollar tolerance and a dashboard by state and year. This is the existing cross-check; it reports match rates, not which side the statute supports.
- TAXSIM-35 (NBER), https://taxsim.nber.org/taxsim35 : the long-standing reference tax calculator; documents state law through 2021.
- Atlanta Fed Policy Rules Database, https://github.com/Research-Division/policy-rules-database : R code and parameters for the major federal and state assistance programs, taxes and credits; a technical manual states each program's rules.
- Catala, https://github.com/CatalaLang/catala and catala-examples : statutes encoded next to their text (French family benefits, French housing benefits, parts of the US tax code). The interpreter raises a conflict error when two provisions apply and disagree, so a conflict is checkable by one run.
- CUTECat (arXiv:2410.18212): concolic tester for Catala; analysed the rental case of French housing benefits, one conflict found.
- Date-rounding analysis for Catala with Mopsa (arXiv:2403.08935): finds date comparisons whose result depends on the rounding of month addition.
- Mlang, https://github.com/MLanguage/mlang : compiler for the French tax administration's published M source code of the income tax; passes the administration's private tests for 2018 to 2021 incomes.
- OpenFisca-France, https://github.com/openfisca/openfisca-france : independent open model of French taxes and benefits.
- OpenFisca combine-calculators, https://github.com/openfisca/combine-calculators : experimental comparison of the M code, OpenFisca and the online calculator on a simulated population; no result table in its README.
- IRS Direct File, https://github.com/IRS-Public/direct-file : the US tax agency's own filing logic for tax year 2024 (the Fact Graph), with test scenarios.

Statute books as structured text

- United States Code in USLM XML; schema and user guide at https://github.com/usgpo/uslm : provisions carry identifiers, references carry `href` paths, sections carry a status (`repealed`, `omitted`, `transferred`, ...).
- eCFR bulk XML; user guide at https://github.com/usgpo/bulk-data : each part has an `AUTH` (authority) element.
- "Law smells" (arXiv:2110.11984): a taxonomy of drafting defects with detectors for five of them, run on the US Code. The nearest thing in the field to a list of open problems in debugging statutes.

Benchmarks with answer keys

- TaxCalcBench, https://github.com/column-tax/tax-calc-bench : 50 federal and state returns for tax year 2025 from PDF inputs; strict score means every evaluated line exact; public scorer and leaderboard; a written rule against searching for the test cases.
- SARA (arXiv:2005.05257): nine US tax-code sections, with entailment cases and 100 numerical tax cases, plus hand-written Prolog encodings.
- LegalBench (arXiv:2308.11462), https://github.com/HazyResearch/legalbench : 162 tasks of legal reasoning with answer keys; includes SARA.
- BLT (arXiv:2311.09693): basic legal text handling tests. Opened only at the title; not used.
- COLIEE: yearly blind competition on case-law retrieval and on entailment for Japanese Civil Code bar-exam questions. Named in the SARA literature; this year's results could not be looked up.

Counts, courts and inventories

- "Count the Code" (Heritage Foundation and Mercatus Center): algorithmic estimate of 5,199 crimes in the 2019 US Code.
- Executive Order 14294 (May 2025): agencies must report their criminal regulatory offences; the Justice Department reported 62.
- Duke Center for Firearms Law, "SCOTUS Gun Watch": weekly list of Second Amendment petitions at the Supreme Court. A court's docket is the checker for questions of reach `campaign`.
- A general model of Supreme Court outcomes (arXiv:1612.03473): 70.2 percent of case outcomes and 71.9 percent of votes, 1816 to 2015, the standing baseline for prediction of that court.

Redistricting

- Short bursts (arXiv:2011.02288) with public data at https://github.com/vrdi/shortbursts-gingles : heuristic maxima for majority-minority districts.
- Minimum county splits, https://github.com/maralshahmizad/Political-Districting-to-Minimize-County-Splits : provably minimal plans for 2020 congressional and legislative instances.

No prize with written criteria was found for this field.

## (b) Ideas dropped

- Prediction of Supreme Court outcomes above the 70.2 percent baseline: could not look up 2025 and 2026 results, and crowd forecasts are said to beat the model; no safe threshold.
- Minimum county splits for the one instance said to be unsolved: the search summary says "all but one" but the instance could not be identified.
- Automatic application of amending acts to the US Code (reproduce the next release point by program): no published baseline found before the search budget ran out; the House's comparison tooling could not be confirmed.
- Finding tax-minimising strategies by machine ("loophole search"): its main use could be to defeat a tax law; outside the field's extra rules.
- IRS Direct File against PolicyEngine on a family of returns: same shape as LAW-02 and LAW-12; kept the two with better documentation.
- Largest marriage penalty under a pinned engine: same shape as LAW-01.
- Marginal rates above 100 percent in the UK and France (PolicyEngine UK, OpenFisca-France): same shape as LAW-01; no time to pin versions.
- Undefined or conflicting definitions in the US Code ("term overloading" in the law-smells taxonomy): no mechanical definition that two readers would apply the same way.
- Provisions that can never apply (dead law): the same problem; one-off duties that have been performed are not defects.
- Sunset dates already passed in the Code: the status attribute and published tables of expired authorisations already answer it.
- Drafting errors in recent tax acts that await technical corrections: a count from official explanations, answered by reading one document.
- Non-positive-law titles whose Code text differs from the Statutes at Large: examples are known, a full census has no cheap checker.
- Dangling legal bases in EU law (acts in force whose basis is repealed) and unapplied amendments on the UK legislation site: nothing could be confirmed without search.
- Pending references to the EU Court of Justice on machine learning and copyright: status in December 2026 could not be checked.
- Language versions of an EU regulation that impose different duties: checker is a panel of translators, and no source was at hand.
- Apportionment paradoxes: pure mathematics.
- Monotonicity failures in ranked-choice elections with public ballots: belongs to another field, and a census has been published.
- LegalBench tasks below a stated accuracy: no current scores could be read.
- COLIEE statute-entailment accuracy: this year's results could not be read.
- Legal time as enacted against the time-zone database: nobody found who is waiting for it.
- Building-code clauses that can be turned into checkable rules: no agreed test of "can be turned".
