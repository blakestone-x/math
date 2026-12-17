# Law and public rules

11 open questions, admitted under [the standard](../STANDARD.md). "Open" means: as far as the recorded searches found on the date given in each entry.

## LAW-01 · Largest net-income drop from a pay rise in PolicyEngine US, 2026

`kind: record` `reach: compute` `checker: P` `cost: seconds per claimed household`

**Question.** Under PolicyEngine US 2.235.2 for 2026, over households of one adult or a married couple, aged 18 to 64, with zero to four children aged 0 to 17, in any state or DC, each adult earning 0 to 300,000 whole dollars of employment income, what is the largest fall in `household_net_income` when one adult earns 1,000 dollars more?

**Counts as an answer.** The family is fixed by its inputs: integer ages; everyone in one tax unit, family, SPM unit and household; the couple in one marital unit; only `age`, `employment_income` and `state_code` set. The record ends with an enumeration of the whole family, or a proof from the engine's source, rerun or checked by a second party, that no member falls further than the best exhibited. Partial: an input file in the family whose fall is above 0 and above every fall published before it for this family and version. No partial credit for other versions, years or families.

**Checker.** Anyone installs `policyengine-us==2.235.2`, builds the household from the input file, computes `household_net_income` for 2026 at the stated incomes and again with one adult's `employment_income` raised by 1,000 dollars, and subtracts. Seconds per household. A claimed end of the record is checked by rerunning the enumeration or the proof, which costs as much as the search.

**Known.** The engine defines `cliff_gap`, the income lost when a person's employment income rises by a set step, and `is_on_cliff`, true when that loss is above 0 [1]. The step is 1,000 dollars, the origin of this entry's 1,000 [2]. Version 2.235.2 was on the main branch on 17 December 2026 [2]. The Atlanta Fed's Policy Rules Database encodes the rules of the major federal and state assistance programs, taxes and credits [3]. PolicyEngine is reported to cross-check against TAXSIM and that database [4]. No maximum over a stated family was found: the record starts empty.

**Posed by.** New here. Cliffs are published one example household at a time. Asking for the maximum over a stated family under a pinned engine gives a search problem whose every claimed answer anyone can rerun.

**Why it matters.** Legislators repairing cliffs need the worst case, and the engine's maintainers need the inputs where the model is most extreme, which is where bugs hide.

**Status.** Open as of 2026-12-17. Searched: "PolicyEngine TAXSIM validation emulator state income tax match rate differences Atlanta Fed Policy Rules Database comparison". Not run: "largest benefit cliff PolicyEngine household net income falls". Read: the engine's cliff variables, version file and changelog. Nearest result: the engine's own cliff variables, with no published maximum [1].

**Sources.**
1. PolicyEngine. policyengine-us, file policyengine_us/variables/household/cliff.py, main branch, read 17 December 2026. https://raw.githubusercontent.com/PolicyEngine/policyengine-us/main/policyengine_us/variables/household/cliff.py (seen: page)
2. PolicyEngine. policyengine-us, pyproject.toml (version 2.235.2) and policyengine_us/parameters/simulation/marginal_tax_rate_delta.yaml in the same repository. https://raw.githubusercontent.com/PolicyEngine/policyengine-us/main/pyproject.toml (seen: page)
3. Federal Reserve Bank of Atlanta. Policy Rules Database, README. https://raw.githubusercontent.com/Research-Division/policy-rules-database/main/README.md (seen: page)
4. PolicyEngine. policyengine-taxsim project site. https://policyengine.github.io/policyengine-taxsim/ (seen: search)

*Vetting.* Referee: revised; risk that an answer already exists judged low; audit search on 2026-12-17, "largest benefit cliff PolicyEngine US household net income falls when earnings rise by 1,000 dollars maximum over all states 2026": nothing newer found. Sources: the referee opened and confirmed 3 of 4. Wording: two blind readers agreed with the referee's key on 5 of 5 test cases.

## LAW-03 · Can the Catala encoding of French housing benefits fail on an input

`kind: all` `reach: compute` `checker: P` `cost: seconds for a counterexample`

**Question.** Does every scope of the `aides_logement` program in the `catala-examples` repository (French housing benefits; master branch on 17 December 2026), on every well-typed input that passes the program's assertions, evaluate without a conflict error or a missing-case error, other than the reported conflict for a room held in co-tenancy?

**Counts as an answer.** No: one scope and one input file on which the Catala interpreter raises a conflict error (two rules apply and disagree) or a missing-case error (no rule applies). Yes: a solver-backed or machine-checked analysis of every scope and input that models every operation symbolically and finds no such error. Partial: a terminated path-exhaustive analysis of every scope that finds none and lists the operations it evaluated concretely. Nothing: the reported room-and-co-tenancy conflict; inputs that violate an assertion of the scope or of one it calls, whichever error comes first; other runtime errors; other versions; tests without path exhaustion.

**Checker.** For a no: run the Catala interpreter (compiler master branch of the same date, version 1.3.2 or later) on the named scope and input file and read the error. For a yes or a partial: a second party reruns the published tool on the pinned program and reads its report of the scopes covered and of the operations modelled symbolically or evaluated concretely.

**Known.** CUTECat, a concolic tester, analysed the unconstrained rental case in 6 hours 37 minutes with 186,390 tests. It found one conflict, for people sharing a bedroom with roommates, seen earlier by hand and left without a legal interpretation by the administrations asked; it found no other error in the rental case [1]. The tool evaluates month and year addition concretely, at the cost of completeness [1]. The program asserts that a room is never held in co-tenancy [3]. The first Catala study found a bug in the official family-benefits implementation [2].

**Posed by.** Goutagny, Fromherz and Monat, whose tool aims to detect all runtime errors and inconsistencies from missing or conflicting interpretations [1]. Sharpened here: every scope of one pinned program, a yes side that needs completeness, a no side of one input.

**Why it matters.** A conflict error is two provisions that both apply and disagree. The benefit agency and the drafters need each one before a claimant meets it.

**Status.** Open as of 2026-12-17. Searched: "Catala proof platform law French housing benefits conflict detection Z3 found errors statute aides au logement". Not run: "CUTECat accession logement-foyer analysis". Read: the paper [1] and the program's prologue file [3]. Nearest result: the rental case analysed, one conflict [1].

**Sources.**
1. P. Goutagny, A. Fromherz, R. Monat. CUTECat: concolic execution for computational law. Version 2, 23 January 2025. arXiv:2410.18212 (seen: page)
2. D. Merigoux, N. Chataing, J. Protzenko. Catala: a programming language for the law. arXiv:2103.03198 (seen: page)
3. Catala project. catala-examples, aides_logement/prologue.catala_fr, master branch, read 17 December 2026. https://raw.githubusercontent.com/CatalaLang/catala-examples/master/aides_logement/prologue.catala_fr (seen: page)
4. Catala project. catala, catala.opam (version 1.3.2), master branch, read 17 December 2026. https://raw.githubusercontent.com/CatalaLang/catala/master/catala.opam (seen: page)

*Vetting.* Referee: revised; risk that an answer already exists judged medium; audit search on 2026-12-17, "CUTECat Catala aides au logement conflict error all scopes accession logement-foyer complete symbolic analysis 2026": nothing newer found. Sources: the referee opened and confirmed 3 of 3. Wording: two blind readers agreed with the referee's key on 5 of 5 test cases.

## LAW-04 · French housing-benefit date tests that depend on month rounding

`kind: census` `reach: compute` `checker: P` `cost: seconds per listed comparison`

**Question.** In the `aides_logement` Catala program (France; `catala-examples` master branch on 17 December 2026), which date comparisons give different results, for some input with current date on or after 1 January 2023 that passes the program's assertions, depending on whether adding months or years to a date rounds up or down?

**Counts as an answer.** The list of such comparisons, each with its source file and line, the article it implements, and a witness: one input and two runs that differ only in the rounding mode and in which the comparison evaluates differently. Complete when a static analysis, rerun by a second party, proves every other date comparison in the program insensitive to rounding, so that the two methods agree. An empty list reached that way is an answer. Partial: each listed comparison with its witness. No partial credit for comparisons that differ only with a current date before 2023, or on other versions.

**Checker.** For each witness, run the Catala interpreter on the input with the date-rounding rule of every scope set to round up, then with every one set to round down, and compare the value of the comparison in the two traces. For completeness, rerun the named static analyser over the whole program and read which comparisons it proves insensitive. Seconds per comparison.

**Known.** Monat, Fromherz and Merigoux formalised date arithmetic, connected the Catala compiler to the Mopsa analyser and ran it on this program, then about 20,000 lines. They found issues in two date computations and, after extracting durations by hand, 16 more rounding-sensitive comparisons; 10 of the 16 arise only with a current date before 2023, the origin of this entry's date bound. Analysis across scopes was still being implemented, and the soundness of the analysis was not proved mechanically [1]. The program has changed since: its rent ceilings carry rules dated 1 October 2025 [3].

**Posed by.** Monat, Fromherz and Merigoux, who report the analysis across scopes as unfinished and hope to apply the analyser at a larger scale [1]. Sharpened here: the full list for one pinned program, a witness for each item, and a proof for the rest.

**Why it matters.** "One month after 31 January" has no single legal meaning. Each listed comparison is a place where two honest implementations can pay different amounts.

**Status.** Open as of 2026-12-17. Searched: "Catala proof platform law French housing benefits conflict detection Z3 found errors statute aides au logement". Not run: "Catala inter-scope date rounding analysis housing benefits". Read: the paper [1], whose only arXiv version is the first. Nearest result: two computations and 16 comparisons on the 2024 program, analysis across scopes unfinished [1].

**Sources.**
1. R. Monat, A. Fromherz, D. Merigoux. Formalizing date arithmetic and statically detecting ambiguities for the law. Version 1, 13 March 2024. arXiv:2403.08935 (seen: page)
2. Catala project. catala-examples, README. https://raw.githubusercontent.com/CatalaLang/catala-examples/master/README.md (seen: page)
3. Catala project. catala-examples, aides_logement/arrete_2019-09-27.catala_fr, master branch, read 17 December 2026. https://raw.githubusercontent.com/CatalaLang/catala-examples/master/aides_logement/arrete_2019-09-27.catala_fr (seen: page)

*Vetting.* Referee: revised; risk that an answer already exists judged medium; audit search on 2026-12-17, "Catala Mopsa date rounding ambiguity inter-scope analysis aides au logement rounding-sensitive comparisons complete list": nothing newer found. Sources: the referee opened and confirmed 2 of 2. Wording: two blind readers agreed with the referee's key on 5 of 5 test cases.

## LAW-06 · Federal regulations whose every cited authority is repealed

`kind: census` `reach: compute` `checker: T` `cost: about ten minutes of reading per part`

**Question.** In the eCFR bulk XML as it stands on 17 December 2026, which parts of the Code of Federal Regulations have a part-level authority statement (the `AUTH` element) that cites only sections of the United States Code, each of which has status `repealed` or `omitted` in the Code's XML release point current on that date?

**Counts as an answer.** The list of such parts, each with its authority statement, the sections parsed from it and the status of each. Complete when it covers every title and two parsers written apart produce the same list. An empty list reached that way is an answer. Partial: the two-parser list for one whole title. Listed apart, not in the answer: parts whose statement also cites a public law, an executive order or any other source, cites an open range such as "et seq.", or cites a section that is transferred, renumbered or absent. No partial credit for single examples or one-parser lists.

**Checker.** Rerun both parsers on the two XML editions and compare the lists line by line. A reader with legal training then opens each listed part and each cited section in the two editions and confirms the citation and the status; a closed range counts as every section in it. About ten minutes per part.

**Known.** Federal Register rules require a complete authority citation for each section [3]. The eCFR bulk XML holds it in an `AUTH` element, which almost every division has [1]; the Code's XML schema lists the statuses `repealed`, `omitted`, `transferred` and `renumbered` [2]. The Parallel Table of Authorities and Rules maps statutory sections to the parts they authorise, but is reported to carry no repeal status: a starting point, not the list. In 2000 the Food and Drug Administration revised four parts of 21 CFR after 21 U.S.C. 41 to 50 were repealed [4]. No list for all titles was found.

**Posed by.** New here. A part whose only cited authority is gone takes months to find by reading and minutes to confirm, and two public XML editions make the candidates computable. Nobody was found to have asked for the list.

**Why it matters.** Agencies must keep authority citations current. Each listed part cites only statute sections that are gone, so someone must say what power, if any, still supports it.

**Status.** Open as of 2026-12-17. Searched: "Code of Federal Regulations authority citation cites repealed statute list of regulations citing repealed statutory authority". Not run: "regulations whose statutory authority was repealed census eCFR". Read: the two XML user guides [1][2]; no link to the Parallel Table was found here. Nearest result: single agency notices that fix one citation each [4].

**Sources.**
1. US Government Publishing Office. eCFR XML User Guide. https://raw.githubusercontent.com/usgpo/bulk-data/main/ECFR-XML-User-Guide.md (seen: page)
2. US Government Publishing Office. USLM User Guide. https://raw.githubusercontent.com/usgpo/uslm/main/USLM-User-Guide.md (seen: page)
3. Administrative Committee of the Federal Register. 1 CFR part 21, subpart B, citations of authority. https://www.ecfr.gov/current/title-1/chapter-I/subchapter-E/part-21/subpart-B (seen: search)
4. Food and Drug Administration. Final rule revising authority citations after a repeal. Federal Register, 2 May 2000 (one of two documents of that date returned by the search; not confirmed which). https://www.govinfo.gov/content/pkg/FR-2000-05-02/pdf/00-10840.pdf (seen: search)

*Vetting.* Referee: revised; risk that an answer already exists judged medium; audit search on 2026-12-17, "list of Code of Federal Regulations parts whose authority citation cites only repealed United States Code sections": nothing newer found. Sources: the referee opened and confirmed 2 of 4. Wording: two blind readers agreed with the referee's key on 5 of 5 test cases.

## LAW-07 · The list of crimes defined by the United States Code

`kind: census` `reach: compute` `checker: T` `cost: minutes of reading per row`

**Question.** In the text of the sections of the United States Code, at the release point current on 17 December 2026, which pairs of provisions define a crime: the smallest numbered or lettered unit that states the conduct forbidden or required, and the unit that sets imprisonment or a fine on conviction for it?

**Counts as an answer.** A table of all such pairs with both citations, one row per distinct pair. Complete when two teams working apart, by any method, have each built one and every row found in only one has been kept or dropped by pointing to the text, with those decisions published. Partial: the same for one or more whole titles. A penalty for breaking only a regulation, order, permit or licence gives no row. Civil penalties, forfeiture and contempt are not crimes here. An empty table is not an answer. No partial credit for a count without rows or for a one-team table.

**Checker.** A reader with legal training checks any row in minutes by opening the two cited units in the stated release point. The second team's table is the check on completeness: the published list of rows found by only one team, each with the text that keeps or drops it, lets anyone audit the reconciliation.

**Known.** Heritage Foundation and Mercatus Center researchers ran a text algorithm over the 2019 Code and estimated 5,199 crimes; they say it cannot precisely count discrete crimes within sections, and they left regulations out [1]. Executive Order 14294 of May 2025 gave agencies 365 days to report theirs [2]; the Justice Department identified 62 of its own [3]. As reported, H.R. 2159 of the 119th Congress would require the elements, penalty and mental state of every federal criminal statutory offence, with a public index two years after enactment [4]. No list is published. All four are known from search summaries.

**Posed by.** The authors of the 2019 count, who call it an estimate [1]; the 2025 order, which asks the same of regulations [2]; and, as reported, H.R. 2159 and its companion S. 3868, which would require this list [4]. Sharpened here: a counting unit, an edition, two teams agreeing by row.

**Why it matters.** Congress itself is reported to be legislating for this list [4]; prosecutors and defence lawyers still cannot say how many federal crimes exist.

**Status.** Open as of 2026-12-17. Searched, in one call: "Count the Code number of federal crimes United States Code 5,199 Heritage Mercatus"; "Executive Order 14294 agency lists criminal regulatory offenses 2026". Nearest result: the 2019 estimate, which its authors call imprecise within sections [1]. The bill [4], its engrossed text and the committee report advancing it are reported, not read here.

**Sources.**
1. Heritage Foundation and Mercatus Center. Count the Code: quantifying federalization of criminal statutes. Heritage Foundation special report. https://www.heritage.org/crime-and-justice/report/count-the-code-quantifying-federalization-criminal-statutes (seen: search)
2. Executive Order 14294, Fighting Overcriminalization in Federal Regulations. Federal Register, 14 May 2025. https://www.federalregister.gov/documents/2025/05/14/2025-08681/fighting-overcriminalization-in-federal-regulations (seen: search)
3. US Department of Justice, Office of Legal Policy. Report under Executive Order 14294. https://www.justice.gov/olp/media/1439121/dl (seen: search)
4. H.R. 2159, Count the Crimes to Cut Act, 119th Congress, engrossed-in-House text. https://www.congress.gov/119/bills/hr2159/BILLS-119hr2159eh.pdf (seen: search)

*Vetting.* Referee: revised; risk that an answer already exists judged medium; audit search on 2026-12-17, "complete list of federal crimes in the United States Code Attorney General report Count the Crimes to Cut Act": a newer result was reported and the entry was updated (Reported: the Count the Crimes to Cut Act (H.R. 2159, 119th Congress, with Senate companion S. 3868) would make the Attorney General and agency heads report the elements, penalty and mens rea of every federal criminal statutory offence and stand up a public index two years after enactment; House Judiciary is reported to have advanced the 2025 bill, and congress.gov carries an engrossed-in-House text and House Report 119-346. No list is published, so the census is still open, but Known and Posed by omit the enactment-stage demand for exactly this list). Sources: the referee opened and confirmed 0 of 3. Wording: two blind readers agreed with the referee's key on 5 of 5 test cases.

## LAW-08 · Fifty tax returns computed with every line exact

`kind: exists` `reach: compute` `checker: P` `cost: scoring in minutes; a pass costs 35 to 135 dollars`

**Question.** Is there a language model that, run once per case by the public TaxCalcBench v2 harness with its prompt unchanged, over the 50 cases for tax year 2025 (United States federal and state returns from PDF inputs), produces returns in which every evaluated line of every case equals the expected value, without searching for or being given the expected outputs?

**Counts as an answer.** Yes: saved outputs and search logs of one pass (one model at one setting, each case attempted once) that the benchmark's scorer, with the expected outputs then in its repository, scores 100 percent on "Correct returns (strict)". A case with no return, or whose run searched for the test case, counts as incorrect; the pass stands. No: cannot be shown. Partial: such a pass with over 44 cases strictly correct. Nothing: passes attempting fewer than 50 cases; the best of several attempts; a changed prompt; added hand-written tax rules; models whose inputs or stated training data include the expected outputs.

**Checker.** The public scorer in the column-tax/tax-calc-bench repository, which also holds the harness and its prompt, compares each evaluated line with the expected return; anyone can rescore saved outputs with its `--quick-eval` option in minutes. The search rule is checked by reading the queries and opened pages saved with the run, as the maintainers do for their leaderboard [1]. A pass costs about 35 to 135 dollars, at the 0.70 to 2.70 dollars per return of the five best leaderboard rows.

**Known.** The benchmark prompts a model to calculate a return; hand-built tax engines already do this as deterministic software [1]. On the leaderboard read on 17 December 2026 the best strict score on all 50 cases was 84.00 percent, 42 cases, by two models with web search. Another had 89.80 percent of the 49 cases it finished: 44 cases, the most so far and the origin of the partial bound [1]. The expected outputs are public, with a notice against training on them [1]. The first edition, for tax year 2024, found that frontier models could not reliably calculate taxes [2].

**Posed by.** Column Tax, the maintainers, who call strict correctness the only metric that matters because the tax authority expects fully correct returns [1]. Sharpened here: a model run by the public harness, all 50 cases in one pass, and the rule on searches made part of the test.

**Why it matters.** Tax agencies and free-filing projects want to know whether a general model can stand in for a hand-written tax engine.

**Status.** Open as of 2026-12-17. Searched: "TaxCalcBench frontier models tax return calculation accuracy 2026 results strictly correct". Not run: "TaxCalcBench TY2025 100 percent strict". Read: the repository's README with its leaderboard, on that date. Nearest result: 42 of 50 cases on a complete pass, and 44 of the 49 that another model finished [1].

**Sources.**
1. Column Tax. tax-calc-bench, README with leaderboard, main branch, read 17 December 2026. https://raw.githubusercontent.com/column-tax/tax-calc-bench/main/README.md (seen: page)
2. M. R. Bock, K. Molisee, Z. Ozer, S. Shah. TaxCalcBench: evaluating frontier models on the tax calculation task. arXiv:2507.16126 (seen: page)

*Vetting.* Referee: revised; risk that an answer already exists judged low; audit search on 2026-12-17, "TaxCalcBench TY25 leaderboard 100% correct returns strict all 50 cases": nothing newer found. Sources: the referee opened and confirmed 3 of 3. Wording: two blind readers agreed with the referee's key on 5 of 5 test cases.

## LAW-09 · One hundred statutory tax cases answered to the dollar

`kind: exists` `reach: compute` `checker: P` `cost: one rerun, under an hour`

**Question.** Is there a system that, given at run time only the text of the nine United States tax-code sections of the SARA dataset and the text of each case, states the tax owed, rounded to the nearest dollar, correctly in all 100 SARA tax cases, with no abstentions?

**Counts as an answer.** Yes: code and logs, rerun by a second party, with the exact amount on all 100 tax cases. No: cannot be shown; the question stays open until a yes. Partial: more than 76 exact answers under the same rules and the same rerun, 76 being the best reported without hand-written encodings; an abstention counts as a wrong answer. Nothing: systems that hold rules written by hand for these sections (SARA's logic programs included), solved cases from the dataset, or its answer file; results on a subset of the 100; results nobody has rerun.

**Checker.** A second party reruns the submitted code on the public dataset and compares each output with the answer file by exact match after rounding to the nearest dollar, as in [1]. The code, prompts and inputs show whether hand-written rules, solved cases or answers were supplied. Under an hour.

**Known.** Jurayj, Holzenberger and Van Durme report, without hand-written encodings, at most 76 correct of 100: one model answering directly, 24 wrong, no abstentions. With SARA's hand-written statute encodings and retrieved solved cases in the prompt, their best is 87 correct, 8 wrong and 5 abstentions [1]. The dataset is by Holzenberger, Blair-Stanek and Van Durme: nine sections, and 100 numerical cases split 80 for training and 20 for test [2]. An early study found that GPT-3 performed poorly even on simple synthetic statutes [3].

**Posed by.** Holzenberger, Blair-Stanek and Van Durme, who built the dataset to test statutory reasoning [2]. Sharpened here: all 100 cases, no abstention, no use of the hand-written encodings, and a rerun by a second party.

**Why it matters.** It is the smallest public test of whether a machine can apply a statute as written; tax-help projects and legal-reasoning researchers use it.

**Status.** Open as of 2026-12-17. Searched: "SARA statutory reasoning dataset state of the art accuracy 2025 2026 large language models Blair-Stanek". Not run: "SARA tax cases 100 exact 2026". Read: version 3 of [1], dated 5 February 2026. Nearest result: 76 of 100 without the hand-written encodings [1].

**Sources.**
1. W. Jurayj, N. Holzenberger, B. Van Durme. Language models and logic programs for trustworthy tax reasoning. Version 3, 5 February 2026. arXiv:2508.21051 (seen: page)
2. N. Holzenberger, A. Blair-Stanek, B. Van Durme. A dataset for statutory reasoning in tax law entailment and question answering. arXiv:2005.05257 (seen: page)
3. A. Blair-Stanek, N. Holzenberger, B. Van Durme. Can GPT-3 perform statutory reasoning? arXiv:2302.06100 (seen: page)

*Vetting.* Referee: revised; risk that an answer already exists judged high; audit search on 2026-12-17, "SARA statutory reasoning tax cases 100 of 100 exact match large language model without gold statute encodings 2026": nothing newer found. Sources: the referee opened and confirmed 2 of 3. Wording: two blind readers agreed with the referee's key on 5 of 5 test cases.

## LAW-10 · Most majority-Black districts in a Louisiana House plan

`kind: record` `reach: compute` `checker: P` `cost: seconds per claimed plan`

**Question.** On the block groups of Louisiana in the 2010 Census, what is the largest number of districts whose non-Hispanic Black voting-age population is above half of their voting-age population, in a plan of 105 contiguous districts, each with total population within 4.5 percent of the ideal?

**Counts as an answer.** The record ends with a proof, for example an integer-programming bound rerun by another party, that no such plan has more such districts than the best exhibited. Partial: an assignment of every block group to one of 105 districts, each connected through block groups that share a boundary segment and each within the population bound, with 39 or more such districts and more than any earlier published plan; or a proved upper bound below 105 and below every earlier published bound. No partial credit for other units, census years or population bounds, or counts without the assignment file.

**Checker.** A short script loads the Census Bureau's 2010 block-group shapefile for Louisiana and the 2010 Census counts of total, voting-age and non-Hispanic Black voting-age population, checks that each district in the submitted assignment is connected and within 4.5 percent of one 105th of the state total, and counts districts above one half. Seconds. A bound is checked by rerunning the solver or reading the proof.

**Known.** Cannon, Goldbloom-Helzner, Gupta, Matthews and Suwal found plans with up to 33 such districts by short bursts, under these rules plus a compactness limit; unbiased walks reached 18 to 21, and the enacted plan had 28 [1]. Brous and Shmoys, on the same block groups, Black voting-age definition and shared-border contiguity, report more: for this instance their Figure 1 spans 33 to 38, a range read off a figure, with no plan file, no stated population-deviation parameter and public code [3]. They cite others who find more such districts at better compactness, and a framework for upper bounds [3].

**Posed by.** Cannon and co-authors, who tie the problem to the showing that plaintiffs make under the Voting Rights Act [1]. Sharpened here: their Louisiana instance as a record, defined from Census files, with the reported 38 to beat and a proof as the end.

**Why it matters.** Voting-rights cases turn on whether one more majority-minority district can be drawn. Courts and experts on both sides need the true maximum.

**Status.** Open as of 2026-12-17. Searched: "maximum number of majority-Black districts Louisiana House 105 districts 2010 block groups integer programming upper bound short bursts 33". Not run: "maximum majority-Black districts Louisiana House integer programming bound". Read: the papers [1] and [3], and the study's run script and seed plan [2]. Nearest result: a reported 33 to 38, read off a figure, no plan published [3].

**Sources.**
1. S. Cannon, A. Goldbloom-Helzner, V. Gupta, J. N. Matthews, B. Suwal. Voting rights, Markov chains, and optimization by short bursts. Version 2, 22 June 2022. arXiv:2011.02288 (seen: page)
2. Short-bursts study repository, state_experiments/sb_runs.py and state_experiments/seeds/LA_house_seed_04.json, master branch, read 17 December 2026. https://raw.githubusercontent.com/vrdi/shortbursts-gingles/master/state_experiments/sb_runs.py (seen: page)
3. D. Brous, D. Shmoys. Optimizing Districting Plans to Maximize Majority-Minority Districts via IPs and Local Search. Version 2, 4 September 2025. arXiv:2508.07446 (seen: page)

*Vetting.* Referee: revised; risk that an answer already exists judged medium; audit search on 2026-12-17, "maximum number of majority-Black districts Louisiana House 105 districts 2010 block groups integer programming upper bound short bursts 33": a newer result was reported and the entry was updated (Brous and Shmoys (arXiv:2508.07446v2, PDF opened) report column-generation and local-reoptimisation integer programming on the same 2010 Census block-group data, BVAP definition and shared-border contiguity as Cannon et al., and their Figure 1 panel 'LA State House BVAP 2010 (105 seats)' spans 33 to 38 with the dotted line at Cannon's maximum; they state every method they ran ties or outperforms short bursts except in New Mexico, and they cite Belotti, Buchanan and Ezazipour as finding more majority-Black districts than short bursts at better compactness. The entry's '33 to beat' and its claim that exact methods have only settled county splits are out of date; their population-deviation parameter was not verified here, and their code is public). Sources: the referee opened and confirmed 2 of 3. Wording: two blind readers agreed with the referee's key on 5 of 5 test cases; the entry was updated after the search audit, and a third reader then agreed on 5 of 5.

## LAW-11 · The federal felon-in-possession ban as applied, at the Supreme Court

`kind: exists` `reach: campaign` `checker: O` `cost: one Supreme Court case, a year or more`

**Question.** Does the Second Amendment forbid applying 18 U.S.C. § 922(g)(1), the United States ban on firearm possession by anyone convicted of a crime punishable by more than one year in prison, as in force in December 2026, to at least one person or class of persons it covers, as held by the Supreme Court of the United States?

**Counts as an answer.** Yes: a majority opinion of that Court holding that the Second Amendment forbids applying the provision to a party or a class. No: one holding that it may be applied to everyone it covers, or that no as-applied Second Amendment challenge to it can succeed. Partial: certiorari granted on whether the provision violates the Second Amendment as applied; or a majority opinion ordering a lower court to hear an as-applied challenge without holding any application forbidden. Nothing: an opinion upholding one application and reserving the rest; rulings on other provisions or grounds; orders without opinion; denials of certiorari; lower-court rulings.

**Checker.** The Supreme Court of the United States. Anyone reads the holding in the published opinion, or the question presented in the order granting certiorari, in under an hour; nobody can rerun it.

**Known.** Petitions for certiorari filed through November 2026 say the courts of appeals are divided on whether as-applied challenges to this provision can be heard; by one petition's count six circuits forbid them, and another says the Court has reserved the question [1][4]. One petition says that in Hemani the Court found merit in an as-applied challenge to a companion paragraph of § 922(g) [1]. A weekly tracker reported six new petitions in one week of 2026, all against this ban [2][3]. Two searches found no grant. These statements come from search summaries of advocacy documents; none was opened.

**Posed by.** The petitioners, and the courts of appeals by deciding it differently [1][2]. Sharpened here: what counts as a yes, a no, partial progress and nothing, so that a narrow ruling is not read as an answer.

**Why it matters.** Whether the ban can be enforced against a given person now depends on the circuit where that person lives; defendants, prosecutors and trial courts are waiting.

**Status.** Open as of 2026-12-17. Searched: "Supreme Court 922(g)(1) felon in possession Second Amendment as-applied circuit split certiorari granted 2026"; "Supreme Court grants certiorari felon-in-possession 922(g)(1) Second Amendment as-applied challenge granted November December 2026". Nearest result: petitions pending, the latest dated 30 November 2026; no plenary grant seen [1][3].

**Sources.**
1. Petitions for a writ of certiorari raising the question, Supreme Court of the United States, 2026 (statements are from search summaries of the set returned); one of them, No. 26-6221, filed November 2026. https://www.supremecourt.gov/DocketPDF/26/26-6221/432798/20261116095658687_Cert%20Petition-%20Agee%20-%20FINAL.pdf (seen: search)
2. Duke Center for Firearms Law. SCOTUS Gun Watch, 1 June 2026. https://firearmslaw.duke.edu/2026/06/scotus-gun-watch-6-1-2026 (seen: search)
3. Duke Center for Firearms Law. SCOTUS Gun Watch, 6 July 2026. https://firearmslaw.duke.edu/2026/07/scotus-gun-watch-7-6-2026 (seen: search)
4. Petition for a writ of certiorari, No. 26-5360, Supreme Court of the United States, filed August 2026. https://www.supremecourt.gov/DocketPDF/26/26-5360/419289/20260817153632032_Cert.Petition.Pepple.pdf (seen: search)

*Vetting.* Referee: revised; risk that an answer already exists judged medium; audit search on 2026-12-17, "Supreme Court certiorari granted 18 U.S.C. 922(g)(1) Second Amendment as-applied challenge felon in possession December 2026": nothing newer found. Sources: the referee opened and confirmed 0 of 4. Wording: two blind readers agreed with the referee's key on 5 of 5 test cases.

## LAW-12 · Where an open French tax model departs from the tax office's code

`kind: census` `reach: compute` `checker: P` `cost: hours of computing per enumeration`

**Question.** For French income tax on 2021 income, over single filers and married couples with zero to three dependent children, each adult's wages from 0 to 200,000 euros in steps of 500 and no other entry, on which households do OpenFisca-France 177.1.9 and the tax administration's M sources, run through Mlang, give net tax differing by more than one euro?

**Counts as an answer.** The households that differ, grouped by cause; for each group one input for both programs, both outputs, and the M rule and the OpenFisca formula that disagree. Complete when two enumeration harnesses written apart cover the whole family and produce the same list. An empty list reached that way is an answer. Partial: the complete two-harness result for single filers without children. Fixed inputs: adults born in 1980, children born in 2015 and not in shared custody, the lone-parent box not ticked. Nothing: samples of the family, other versions or income years, and differences of one euro or less.

**Checker.** Run both programs on each listed household: OpenFisca-France 177.1.9, and the administration's M sources for 2021 income through Mlang (master branch on 17 December 2026, with the sources it pins). Compare the net income tax after the collection threshold. Seconds per household; rerunning an enumeration of about 645,000 households is hours of computing. The one-euro tolerance allows for rounding to whole euros.

**Known.** The French tax administration publishes the M source code of its income-tax calculator; Mlang compiles it and, as of September 2022, passed all of the administration's private tests for 2018 to 2021 incomes [1][2]. OpenFisca-France is a separate open model of French taxes and benefits, at version 177.1.9 on 17 December 2026; its changelog records tests taken from the administration's online calculator and cases that diverge from it [3]. An experimental OpenFisca tool compares M, OpenFisca and the online calculator on a simulated population built from about ten common form inputs; its README gives no table of differences [4].

**Posed by.** OpenFisca contributors, by building that comparison tool and by adding tests against the administration's calculator [3][4]. Sharpened here: the official source run through Mlang, one income year, a pinned version, a family that can be enumerated, a tolerance, and a cause for every difference.

**Why it matters.** French ministries and benefit simulators rely on the open model. Where it departs from the code that issues real tax bills, someone is being told a wrong amount.

**Status.** Open as of 2026-12-17. Searched: "OpenFisca-France comparaison calculette impôts DGFiP code source M Mlang validation écarts impôt sur le revenu". Not run: "OpenFisca DGFiP écarts ménages salariés revenus 2021". Read: the three READMEs and the OpenFisca-France changelog [1][3][4]. Nearest result: an experimental comparison tool with no published table of differences [4].

**Sources.**
1. Mlang project. README and makefiles/variables.mk, master branch, read 17 December 2026. https://raw.githubusercontent.com/MLanguage/mlang/master/README.md (seen: page)
2. D. Merigoux, R. Monat, J. Protzenko. A modern compiler for the French tax code. arXiv:2011.07966 (seen: page)
3. OpenFisca. openfisca-france, README, pyproject.toml (version 177.1.9) and CHANGELOG.md, master branch, read 17 December 2026. https://raw.githubusercontent.com/openfisca/openfisca-france/master/README.md (seen: page)
4. OpenFisca. combine-calculators, README. https://raw.githubusercontent.com/openfisca/combine-calculators/master/README.md (seen: page)

*Vetting.* Referee: revised; risk that an answer already exists judged medium; audit search on 2026-12-17, "OpenFisca-France Mlang code source M DGFiP comparaison systematique ecarts impot sur le revenu salaires": nothing newer found. Sources: the referee opened and confirmed 4 of 4. Wording: two blind readers agreed with the referee's key on 5 of 5 test cases.

## LAW-13 · A rented room in a shared tenancy: which French rent ceiling

`kind: exists` `reach: compute` `checker: T` `cost: about an hour of reading`

**Question.** Is there a provision in force on 17 December 2026 that decides which rent ceiling governs French housing benefit for a tenant whose dwelling is a room and who is also a co-tenant: Article 8 (rooms) or Article 16 (co-tenants, 75 percent of the Article 7 ceilings) of the order of 27 September 2019 on the calculation of housing benefits?

**Counts as an answer.** Yes: a statute, decree or order in force on that date whose text states which ceiling applies when a room is held in co-tenancy, or says that one of the two articles applies despite or instead of the other. No: a statement published by the housing ministry or the family benefits fund that no text decides it, or an amending act adopted after that date to decide it. Partial: a court ruling, or a published instruction of the ministry or the fund, that applies one ceiling in such a case. Nothing: a reading argued from general principles alone.

**Checker.** A reader trained in French social law reads the cited provision next to Articles 7, 8 and 16 of the order and Articles D. 823-16 and D. 823-18 of the Code de la construction et de l'habitation, and confirms in about an hour whether its text states the ceiling for a room held in co-tenancy or gives one article priority.

**Known.** The authors of the Catala encoding asked the housing ministry's directorate on 23 May 2022 which scale has priority. They were told that a room shared in co-tenancy had not been considered, and their program assumes the case never occurs [1]. A concolic tester found the same conflict and reports no legal interpretation from the administrations [2]. In the text applicable from 1 October 2025, Article 8 sets room ceilings at 90 or 75 percent of the single-person ceiling and Article 16 sets co-tenants' ceilings at 75 percent of the Article 7 ceilings; neither names the other case [3].

**Posed by.** The authors of the Catala encoding, who put the question to the ministry [1], and Goutagny, Fromherz and Monat [2]. Sharpened here: the two articles, a date, and what counts as a deciding text.

**Why it matters.** The benefit fund must pay some amount to such a tenant. Two provisions give two amounts, and the program that encodes the law refuses the case.

**Status.** Open as of 2026-12-17. Searched: "Catala proof platform law French housing benefits conflict detection Z3 found errors statute aides au logement"; "plafond de loyer aide au logement chambre en colocation article 8 article 16 arrete du 27 septembre 2019". Reports disagree on the text in force: an order of 28 September 2026, or one from September 2025 [4]; the official consolidated text for that date would settle it.

**Sources.**
1. Catala project. catala-examples, aides_logement/prologue.catala_fr, comment before the assertion on rooms and co-tenancy, master branch, read 17 December 2026. https://raw.githubusercontent.com/CatalaLang/catala-examples/master/aides_logement/prologue.catala_fr (seen: page)
2. P. Goutagny, A. Fromherz, R. Monat. CUTECat: concolic execution for computational law. arXiv:2410.18212 (seen: page)
3. Catala project. catala-examples, aides_logement/arrete_2019-09-27.catala_fr, text of the order with its encoding, master branch, read 17 December 2026. https://raw.githubusercontent.com/CatalaLang/catala-examples/master/aides_logement/arrete_2019-09-27.catala_fr (seen: page)
4. Law-firm note reporting an order of 28 September 2026, published 30 September 2026, amending the order of 27 September 2019. https://kohenavocats.fr/2026/10/01/apl-1er-octobre-2026-revalorisation-montant-inchange-verifier-contester/ (seen: search)

*Vetting.* Referee: revised; risk that an answer already exists judged low; audit search on 2026-12-17, "plafond de loyer aide au logement chambre en colocation article 8 article 16 arrete du 27 septembre 2019": unclear (Nothing decides the ceiling for a room held in co-tenancy: the results give Article 10's degressivity coefficients and pre-2019 co-tenancy ceilings (75 percent in a parliamentary answer, 80 percent under a 1994 order), none naming the case, so the question stays open. Reports conflict on which text is in force: a law-firm note says an order of 28 September 2026, published 30 September 2026, amends the order of 27 September 2019, while another says the version in force still dates from September 2025, which bears on the entry's 'text applicable from 1 October 2025'. The consolidated Legifrance text of the order as in force on 17 December 2026 would settle it). Sources: the referee opened and confirmed 3 of 3. Wording: two blind readers agreed with the referee's key on 5 of 5 test cases.
