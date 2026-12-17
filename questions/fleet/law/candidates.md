# Law and public rules: candidate questions (round one)

Jurisdiction, text and edition are named in every entry. Where a Status line says a
query was "not run", the shared search budget had run out; those entries rest on
documents opened directly and their openness still needs a referee's search.

## LAW-01 · Largest net-income drop from a pay rise in PolicyEngine US, 2026

`kind: record` `reach: compute` `checker: P` `cost: seconds per claimed household`

**Question.** Under PolicyEngine US 2.235.2 for tax year 2026, over households of one or two adults aged 18 to 64 and at most four children in any US state, each adult earning 0 to 300,000 whole dollars of employment income and nothing else, other inputs at defaults, what is the largest fall in `household_net_income` when one adult earns 1,000 dollars more?

**Counts as an answer.** The end of the record is a search certificate for the whole family: a script, rerun by a second party, that bounds the fall for every state and the District of Columbia, every composition, integer age and whole-dollar income. Partial: any household input file whose fall exceeds the largest one published before it, with the tax and benefit variables that change listed. No partial credit for households outside the family, other years or other engine versions.

**Checker.** Anyone installs `policyengine-us==2.235.2`, loads the submitted household, computes `household_net_income` for 2026 at the stated income and at that income plus 1,000 dollars, and subtracts. Seconds per household; the certificate costs as much as the search.

**Known.** The engine defines `cliff_gap`, the income lost when employment income rises by a set step, and `is_on_cliff` [1]; the step is 1,000 dollars, which is where this entry's 1,000 comes from [2]. Version 2.235.2 was on the main branch on 17 December 2026 [2]. The Atlanta Fed's Policy Rules Database encodes the rules of the major federal and state assistance programs, taxes and credits [3]. PolicyEngine says it cross-checks against TAXSIM and that database [4]. No maximum over a stated family was found.

**Posed by.** New here. Cliffs are published one example household at a time; asking for the maximum over a stated family under a pinned engine makes a search problem whose answers anyone can rerun.

**Why it matters.** Legislators repairing cliffs need the worst case, and the engine's maintainers need the inputs where the model is most extreme, which is where bugs hide.

**Status.** Open as of 2026-12-17. Searched: "PolicyEngine TAXSIM validation emulator state income tax match rate differences Atlanta Fed Policy Rules Database comparison". Not run: "largest benefit cliff PolicyEngine household net income falls". Nearest result: the engine's own cliff variables, with no published maximum [1].

**Sources.**
1. PolicyEngine. policyengine-us, file policyengine_us/variables/household/cliff.py, main branch. https://raw.githubusercontent.com/PolicyEngine/policyengine-us/main/policyengine_us/variables/household/cliff.py (seen: page)
2. PolicyEngine. policyengine-us, pyproject.toml (version 2.235.2) and parameters/simulation/marginal_tax_rate_delta.yaml in the same repository. https://raw.githubusercontent.com/PolicyEngine/policyengine-us/main/pyproject.toml (seen: page)
3. Federal Reserve Bank of Atlanta. Policy Rules Database, README. https://raw.githubusercontent.com/Research-Division/policy-rules-database/main/README.md (seen: page)
4. PolicyEngine. policyengine-taxsim project site. https://policyengine.github.io/policyengine-taxsim/ (seen: search)

## LAW-02 · Which engine follows the statute where two tax models disagree

`kind: census` `reach: compute` `checker: T` `cost: about an hour of reading per row`

**Question.** For tax year 2021, over single and joint filers aged 40 with zero to three children aged 8 whose only income is wages of 0 to 200,000 dollars in 1,000-dollar steps, in each US state and DC, where do PolicyEngine US and TAXSIM-35 differ by over 15 dollars of state income tax, and which legal text decides each case?

**Counts as an answer.** A table with one row per group of records sharing a cause: inputs, both outputs, and the section of the state statute or the line of the 2021 state form instructions showing which engine is right, or that the text supports both readings. For joint filers one spouse earns all the wages. Complete when every record over the tolerance falls in a row. Partial: each row. No partial credit for differences listed without a legal citation.

**Checker.** Rerun both engines on the listed inputs with the public policyengine-taxsim comparison tool, which uses the same 15-dollar tolerance [1]; claims archive both outputs and both version numbers. A reader with tax training then checks each row against the cited text.

**Known.** PolicyEngine publishes a TAXSIM-35 emulator with match and mismatch reports and a dashboard by state and year [1][2]. Its README names one remaining known difference, in the state itemized deduction of eight states [1]. PolicyEngine says the two models have been cross-validated since 2021 and checked against the Atlanta Fed's database [3]. TAXSIM-35 documents state law through 2021 [4]. No table tying each remaining mismatch to a legal source was found.

**Posed by.** PolicyEngine and the maintainers of TAXSIM, by running the comparison [1][3]. Sharpened here: a fixed family of records and a legal citation for every disagreement, so that agreement between programs is tied back to the text.

**Why it matters.** Researchers treat both engines as the law. Each row is a bug report for one of them or an ambiguity for a state legislature.

**Status.** Open as of 2026-12-17. Searched: "PolicyEngine TAXSIM validation emulator state income tax match rate differences Atlanta Fed Policy Rules Database comparison". Not run: "TAXSIM PolicyEngine mismatch state statute adjudication". Nearest result: the emulator's dashboard of match rates, without legal attribution [1][2].

**Sources.**
1. PolicyEngine. policyengine-taxsim, README. https://raw.githubusercontent.com/PolicyEngine/policyengine-taxsim/main/README.md (seen: page)
2. PolicyEngine. A TAXSIM emulator using PolicyEngine US, package page. https://pypi.org/project/policyengine-taxsim/ (seen: search)
3. PolicyEngine. policyengine-taxsim project site. https://policyengine.github.io/policyengine-taxsim/ (seen: search)
4. National Bureau of Economic Research. Internet TAXSIM, version 35. https://taxsim.nber.org/taxsim35 (seen: search)

## LAW-03 · Can the Catala encoding of French housing benefits fail on an input

`kind: all` `reach: compute` `checker: P` `cost: seconds for a counterexample`

**Question.** Does every well-typed input to the `aides_logement` program in the public `catala-examples` repository (French housing benefits, Code de la construction et de l'habitation; master branch on 17 December 2026) evaluate without a conflict error or a missing-case error, other than the shared-bedroom conflict already reported for the rental case?

**Counts as an answer.** Yes: a machine-checked or solver-backed argument covering every top-level scope and every input, with no fallback to concrete evaluation for unsupported operations. No: one input file on which the Catala interpreter raises a conflict or missing-case error that is not the reported shared-bedroom conflict. Partial: an analysis that covers every top-level scope and lists exactly which operations it still evaluates concretely. Inputs rejected by the program's own assertions count as nothing. No partial credit for more generated tests alone.

**Checker.** For a counterexample: run the Catala interpreter at the stated commit on the input and read the error. For a yes: rerun the analysis tool and read its statement of which operations it models exactly.

**Known.** CUTECat, a concolic tester, analysed the unconstrained rental case in 6 hours 37 minutes and 186,390 tests. It found one conflict, for people sharing a bedroom in a shared flat, already seen by hand and left unresolved by the administrations asked; no other error in the rental case [1]. The tool evaluates unsupported operations concretely, at the cost of completeness [1]. The program now asserts that a room is never held in co-tenancy [3]. The first Catala study found a bug in the official family-benefits implementation [2].

**Posed by.** Goutagny, Fromherz and Monat, whose tool aims to detect all runtime errors and legal inconsistencies in Catala programs [1]. Sharpened here: the whole program, a yes side that needs completeness, and a no side of one input.

**Why it matters.** A conflict error is two provisions that both apply and disagree. The benefit agency and the drafters need each one before a claimant meets it.

**Status.** Open as of 2026-12-17. Searched: "Catala proof platform law French housing benefits conflict detection Z3 found errors statute aides au logement". Not run: "CUTECat accession logement-foyer analysis". Nearest result: the rental case analysed, one conflict [1].

**Sources.**
1. P. Goutagny, A. Fromherz, R. Monat. CUTECat: concolic execution for computational law. arXiv:2410.18212 (seen: page)
2. D. Merigoux, N. Chataing, J. Protzenko. Catala: a programming language for the law. arXiv:2103.03198 (seen: page)
3. Catala project. catala-examples, README and aides_logement/prologue.catala_fr. https://raw.githubusercontent.com/CatalaLang/catala-examples/master/aides_logement/prologue.catala_fr (seen: page)

## LAW-04 · French housing-benefit date tests that depend on month rounding

`kind: census` `reach: compute` `checker: P` `cost: seconds per listed comparison`

**Question.** In the same `aides_logement` Catala program (France; master branch on 17 December 2026), which date comparisons give different results for some input depending on whether adding months to a date rounds up or rounds down, counting comparisons that use durations defined in other scopes?

**Counts as an answer.** The list of comparisons, each with its source location, the article of the code it implements, and two runs on one input that differ only in rounding mode and give different outcomes; plus a sound analysis report showing that no other comparison in the program is rounding-sensitive. Partial: each new comparison with its pair of runs, beyond those already reported. No partial credit for comparisons that need a current date before 2023.

**Checker.** Run the Catala interpreter on the given input under both rounding modes and compare outputs. For completeness, rerun the static analyser the claim names over the whole program.

**Known.** Monat, Fromherz and Merigoux formalised date arithmetic, extended the Mopsa analyser to a subset of Catala and ran it on this program of about 20,000 lines. They found issues in two date computations and, after extracting durations by hand, 16 more rounding-sensitive comparisons; 10 of those arise only with a current date before 2023. Analysis across scopes was still being implemented [1].

**Posed by.** Monat, Fromherz and Merigoux, who report the analysis across scopes as unfinished [1]. Sharpened here: the full list for one pinned program, each item with a two-run witness.

**Why it matters.** "One month after 31 January" has no single legal meaning. Each listed comparison is a place where two honest implementations can pay different amounts.

**Status.** Open as of 2026-12-17. Searched: "Catala proof platform law French housing benefits conflict detection Z3 found errors statute aides au logement". Not run: "Catala inter-scope date rounding analysis housing benefits". Nearest result: two computations and 16 comparisons reported, analysis across scopes unfinished [1].

**Sources.**
1. R. Monat, A. Fromherz, D. Merigoux. Formalizing date arithmetic and statically detecting ambiguities for the law. arXiv:2403.08935 (seen: page)
2. Catala project. catala-examples, README. https://raw.githubusercontent.com/CatalaLang/catala-examples/master/README.md (seen: page)

## LAW-05 · Cross-references in the United States Code that lead nowhere

`kind: census` `reach: compute` `checker: P` `cost: minutes of computing`

**Question.** In the XML edition of the United States Code at the release point current on 17 December 2026, which references with an `href` beginning `/us/usc/` point, at section level, to an identifier that is absent from that release point, or to a section whose status is `repealed` or `omitted`?

**Counts as an answer.** A file with one line per such reference: the citing provision's identifier, the `href`, and the class (target absent; target repealed; target omitted). Complete when a second script, written without sight of the first, yields the same list on the same release point. Partial: the complete two-script list for one whole title. No partial credit for samples or for lists without the release point named.

**Checker.** Two independently written scripts parse the same XML files and their lists are compared line by line. A reader opens twenty random lines at the Law Revision Counsel's site. Minutes of computing.

**Known.** Coupette and co-authors defined "law smells", built reference graphs of the Code and detected five smells, including large reference trees; their taxonomy names dead law and overbroad references but gives no list of unresolved references [1]. Bommarito and Katz had earlier studied the Code as a network [2]. The schema gives provisions identifiers, references `href` paths, and a status that can be `repealed` or `omitted` [3].

**Posed by.** Coupette, Hartung, Beckedorf, Böther and Katz, who call smell detection a first step toward finding problematic parts of codifications by machine [1]. Sharpened here: one defect, a mechanical definition, one edition, two scripts.

**Why it matters.** The Law Revision Counsel and drafters get a worklist. A reader learns which citations in force point at text that is gone.

**Status.** Open as of 2026-12-17. Searched: "Law Smells defining and detecting problematic patterns in legal drafting United States Code Coupette future work". Not run: "United States Code dangling cross-references repealed section list". Nearest result: reference-tree statistics, no list of dead targets [1].

**Sources.**
1. C. Coupette, D. Hartung, J. Beckedorf, M. Böther, D. M. Katz. Law smells: defining and detecting problematic patterns in legal drafting. arXiv:2110.11984 (seen: page)
2. M. J. Bommarito II, D. M. Katz. A mathematical approach to the study of the United States Code. arXiv:1003.4146 (seen: page)
3. US Government Publishing Office. USLM User Guide. https://raw.githubusercontent.com/usgpo/uslm/main/USLM-User-Guide.md (seen: page)

## LAW-06 · Federal regulations whose every cited authority is repealed

`kind: census` `reach: compute` `checker: T` `cost: about ten minutes of reading per part`

**Question.** Which parts of the Code of Federal Regulations, in the eCFR bulk XML of one stated date in 2026, have an authority statement (the `AUTH` element) that cites only United States Code sections, all of which have status `repealed` or `omitted` in the Code's release point of that date?

**Counts as an answer.** The list of such parts, each with the text of its authority statement, the sections parsed from it and the status of each. Complete when it covers every title and a second parser agrees. Partial: the complete list for one whole title. Parts that also cite a public law, an executive order, or a transferred or renumbered section are excluded and listed apart. No partial credit for single examples.

**Checker.** A script extracts every `AUTH` text and the sections cited. A reader with legal training opens each listed part and each cited section and confirms the status. About ten minutes per part.

**Known.** Federal Register rules require each section to be covered by a complete citation of the authority under which it is issued [3]. The eCFR bulk XML holds that citation in an `AUTH` element [1]; the Code's XML marks sections `repealed`, `omitted`, `transferred` or `renumbered` [2]. Agencies repair citations one at a time: in 2000 the Food and Drug Administration revised the citations of four parts of 21 CFR after 21 U.S.C. 41 to 50 were repealed [4]. No list across the whole Code of Federal Regulations was found.

**Posed by.** New here. A rule whose only cited authority is gone is a defect that takes months to find by reading and minutes to confirm; two public XML editions make the candidates computable.

**Why it matters.** Agencies reviewing old rules, and anyone bound by one, need to know which rules cite no living statute.

**Status.** Open as of 2026-12-17. Searched: "Code of Federal Regulations authority citation cites repealed statute list of regulations citing repealed statutory authority". Not run: "regulations whose statutory authority was repealed census eCFR". Nearest result: single agency notices that fix one citation each [4].

**Sources.**
1. US Government Publishing Office. eCFR XML User Guide. https://raw.githubusercontent.com/usgpo/bulk-data/main/ECFR-XML-User-Guide.md (seen: page)
2. US Government Publishing Office. USLM User Guide. https://raw.githubusercontent.com/usgpo/uslm/main/USLM-User-Guide.md (seen: page)
3. Administrative Committee of the Federal Register. 1 CFR part 21, subpart B, citations of authority. https://www.ecfr.gov/current/title-1/chapter-I/subchapter-E/part-21/subpart-B (seen: search)
4. Food and Drug Administration. Final rule revising authority citations after a repeal. Federal Register, 2 May 2000 (one of two documents of that date returned by the search). https://www.govinfo.gov/content/pkg/FR-2000-05-02/pdf/00-10840.pdf (seen: search)

## LAW-07 · The list of crimes defined by the United States Code

`kind: census` `reach: compute` `checker: T` `cost: minutes of reading per row`

**Question.** Which provisions of the United States Code, at one stated release point of 2026, define a crime, where a crime is a pair: the smallest numbered or lettered unit that states prohibited conduct, and the unit that sets imprisonment or a fine on conviction for it?

**Counts as an answer.** A table of all such pairs with both citations. Complete when two teams working apart have each built a table and every row present in only one has been resolved by pointing to the text, with the resolved rows published. Partial: a two-team table for one whole title. Civil penalties, forfeiture and contempt are not crimes here. No partial credit for a count without the rows.

**Checker.** A reader with legal training checks any row in minutes by opening the two cited units. The second team's table is the check on completeness.

**Known.** Researchers at the Heritage Foundation and the Mercatus Center ran a text algorithm over the 2019 Code and estimated 5,199 crimes; they say the algorithm cannot precisely count discrete crimes within sections, and they left regulations out [1]. Executive Order 14294 of May 2025 gave agencies 365 days to report their criminal regulatory offences [2]; the Justice Department identified 62 of its own [3].

**Posed by.** The authors of the 2019 count, who present their figure as an estimate [1], and the 2025 order, which asks the same of regulations [2]. Sharpened here: a counting unit, an edition, and row-by-row agreement of two teams.

**Why it matters.** Congress, prosecutors and defence lawyers cannot say how many federal crimes exist. A checkable list is the base for any reform of them.

**Status.** Open as of 2026-12-17. Searched, in one call: "Count the Code number of federal crimes United States Code 5,199 Heritage Mercatus"; "Executive Order 14294 agency lists criminal regulatory offenses 2026". Nearest result: the 2019 estimate, which its authors call imprecise within sections [1].

**Sources.**
1. Heritage Foundation and Mercatus Center. Count the Code: quantifying federalization of criminal statutes. Heritage Foundation special report. https://www.heritage.org/crime-and-justice/report/count-the-code-quantifying-federalization-criminal-statutes (seen: search)
2. Executive Order 14294, Fighting Overcriminalization in Federal Regulations. Federal Register, 14 May 2025. https://www.federalregister.gov/documents/2025/05/14/2025-08681/fighting-overcriminalization-in-federal-regulations (seen: search)
3. US Department of Justice, Office of Legal Policy. Report under Executive Order 14294. https://www.justice.gov/olp/media/1439121/dl (seen: search)

## LAW-08 · Fifty tax returns computed with every line exact

`kind: predict` `reach: compute` `checker: P` `cost: scoring in minutes; a run costs tens of dollars`

**Question.** Can an automated system compute all 50 cases of TaxCalcBench for tax year 2025 (United States federal and state returns, from PDF inputs) so that every evaluated line of every return equals the expected value, in one run, without looking up the test cases?

**Counts as an answer.** Yes: saved outputs for all 50 cases from one run, scored 100 percent on "Correct returns (strict)" by the benchmark's scorer, with search logs that pass its rule on searches for the test case. No: cannot be shown. Partial: a strict score above 84.00 percent on a complete 50-case run. Systems that were shown the expected outputs do not count, and neither do scores on fewer than 50 cases.

**Checker.** The public scorer in the column-tax/tax-calc-bench repository compares each evaluated line with the expected return. The maintainers also read each run's search queries for lookups of the test case [1]. Scoring takes minutes; the leaderboard lists costs of about one to four dollars per return.

**Known.** On the leaderboard read on 17 December 2026 the best strict score on all 50 cases was 84.00 percent; one system reached 89.80 percent with 49 cases run, both with web search [1]. The first edition, 51 federal cases for tax year 2024, concluded that frontier models could not reliably compute returns [2]. On the older SARA tax cases a 2025 study reports 76 of 100 exact answers for direct answering [3].

**Posed by.** Column Tax, the maintainers, who call strict correctness the only metric that matters because the tax authority expects fully correct returns [1]. Sharpened here: the whole set in one run, and the rule on searches made part of the test.

**Why it matters.** Tax agencies and free-filing projects want to know whether a general system can stand in for a hand-written tax engine.

**Status.** Open as of 2026-12-17. Searched: "TaxCalcBench frontier models tax return calculation accuracy 2026 results strictly correct". Not run: "TaxCalcBench TY2025 100 percent strict". Nearest result: 84.00 percent on a complete run [1].

**Sources.**
1. Column Tax. tax-calc-bench, README with leaderboard. https://raw.githubusercontent.com/column-tax/tax-calc-bench/main/README.md (seen: page)
2. M. R. Bock, K. Molisee, Z. Ozer, S. Shah. TaxCalcBench: evaluating frontier models on the tax calculation task. arXiv:2507.16126 (seen: page)
3. W. Jurayj, N. Holzenberger, B. Van Durme. Language models and logic programs for trustworthy tax reasoning. arXiv:2508.21051 (seen: page)

## LAW-09 · One hundred statutory tax cases answered to the dollar

`kind: predict` `reach: compute` `checker: P` `cost: one rerun, under an hour`

**Question.** Can a system that receives only the text of the nine United States tax-code sections of the SARA dataset and the text of each case state the tax owed, rounded to the dollar, correctly in all 100 SARA tax cases, with no abstentions?

**Counts as an answer.** Yes: code and logs, rerun by a second party, with the exact amount on all 100 tax cases. No: cannot be shown. Partial: more than 81 exact answers with no more than 6 abstentions, the best mix reported so far. Systems given SARA's hand-written logic programs, worked examples from the dataset, or its answer file do not count.

**Checker.** Rerun the submitted code on the public dataset and compare each output with the answer file by exact match after rounding to the dollar, as in [1]. Under an hour.

**Known.** Jurayj, Holzenberger and Van Durme report 76 correct for one 2025 model answering directly, and 81 successes, 13 failures and 6 abstentions for another that translated cases into a logic program with gold examples in the prompt [1]. The dataset is by Holzenberger, Blair-Stanek and Van Durme [2]; an early study found that GPT-3 performed poorly even on simple synthetic statutes [3].

**Posed by.** Holzenberger, Blair-Stanek and Van Durme, who built the dataset to test statutory reasoning [2]. Sharpened here: all 100 cases, no abstention, and no use of the hand-written encodings.

**Why it matters.** It is the smallest public test of whether a machine can apply a statute as written; tax-help projects and legal-reasoning researchers use it.

**Status.** Open as of 2026-12-17. Searched: "SARA statutory reasoning dataset state of the art accuracy 2025 2026 large language models Blair-Stanek". Not run: "SARA tax cases 100 exact 2026". Nearest result: 81 of 100 with gold examples [1].

**Sources.**
1. W. Jurayj, N. Holzenberger, B. Van Durme. Language models and logic programs for trustworthy tax reasoning. arXiv:2508.21051 (seen: page)
2. N. Holzenberger, A. Blair-Stanek, B. Van Durme. A dataset for statutory reasoning in tax law entailment and question answering. arXiv:2005.05257 (seen: page)
3. A. Blair-Stanek, N. Holzenberger, B. Van Durme. Can GPT-3 perform statutory reasoning? arXiv:2302.06100 (seen: page)

## LAW-10 · Most majority-Black districts in a Louisiana House plan

`kind: record` `reach: compute` `checker: P` `cost: seconds per claimed plan`

**Question.** On the 2010 Census block groups of Louisiana, in the data file of the short-bursts study, what is the largest number of districts with Black voting-age population above half of voting-age population in a plan of 105 contiguous districts, each within 4.5 percent of the ideal population?

**Counts as an answer.** The end of the record is a proof, for example an integer-programming bound, that no such plan has more such districts than the best plan exhibited. Partial: an assignment of block groups to 105 districts, contiguous and within the population bound, with 34 or more such districts; or a proved upper bound lower than every bound published before it. No partial credit for plans on other units, other census years or other population bounds.

**Checker.** A short script loads the study's public Louisiana block-group file, checks the contiguity and population of each district in the submitted assignment and counts districts over one half. Seconds. A bound is checked by rerunning the solver or reading the proof.

**Known.** Cannon, Goldbloom-Helzner, Gupta, Matthews and Suwal found plans with up to 33 such districts by short bursts; unbiased walks reached 18 to 21, and the enacted House plan had 28 [1]. They note that such searches do not certify a maximum [1]. Exact methods have fixed another objective, the minimum number of county splits, for the 2020 instances of every state but Hawaii, or by a later manuscript all but one instance [2][3].

**Posed by.** Cannon and co-authors, who tie the problem to the showing that plaintiffs make under the Voting Rights Act [1]. Sharpened here: their Louisiana instance as a record, 33 to beat, a proof as the end.

**Why it matters.** Voting-rights cases turn on whether one more majority-minority district can be drawn. Courts and experts on both sides need the true maximum.

**Status.** Open as of 2026-12-17. Searched: "political districting minimize county splits Shahmizad Buchanan provably optimal all states open instances Polsby-Popper optimal tract level unsolved". Not run: "maximum majority-Black districts Louisiana House integer programming bound". Nearest result: 33 districts, no bound [1].

**Sources.**
1. S. Cannon, A. Goldbloom-Helzner, V. Gupta, J. N. Matthews, B. Suwal. Voting rights, Markov chains, and optimization by short bursts. arXiv:2011.02288 (seen: page)
2. M. Shahmizad, A. Buchanan. Political districting to minimize county splits, code and results. https://raw.githubusercontent.com/maralshahmizad/Political-Districting-to-Minimize-County-Splits/main/README.md (seen: page)
3. M. Shahmizad, A. Buchanan. Political districting to minimize county splits. Operations Research. doi:10.1287/opre.2023.0094 (seen: search)

## LAW-11 · The federal felon-in-possession ban as applied, at the Supreme Court

`kind: exists` `reach: campaign` `checker: O` `cost: one Supreme Court case, a year or more`

**Question.** Does the Second Amendment bar applying 18 U.S.C. § 922(g)(1), the United States ban on firearm possession by anyone convicted of a crime punishable by more than one year in prison, as in force in December 2026, to at least one class of such persons?

**Counts as an answer.** Yes: a merits opinion of the Supreme Court of the United States holding the provision unconstitutional as applied to a party or a class. No: a merits opinion holding it valid in all applications to persons with felony convictions. Partial: a grant of certiorari on the question. An opinion that upholds one application and reserves the others, a ruling on another paragraph of § 922(g), a decision on another ground, a denial of certiorari, and any lower-court ruling count as nothing.

**Checker.** The Supreme Court of the United States. Anyone reads the holding in the published opinion in under an hour; nobody can rerun it.

**Known.** Petitions for certiorari filed through November 2026 say the courts of appeals are divided on whether as-applied challenges to this provision can be heard; by one petition's count six circuits forbid them, and another says the Court has reserved the question [1][4]. One petition says that in Hemani the Court found merit in an as-applied challenge to a companion paragraph of § 922(g) [1]. A weekly tracker reported six new petitions in one week of 2026, all against this ban [2][3]. Two searches found no grant.

**Posed by.** The petitioners, and the courts of appeals by deciding it differently [1][2]. Sharpened here: what counts as a yes, a no and nothing, so that a narrow ruling is not read as an answer.

**Why it matters.** Whether the ban can be enforced against a given person now depends on the circuit where that person lives; defendants, prosecutors and trial courts are waiting.

**Status.** Open as of 2026-12-17. Searched: "Supreme Court 922(g)(1) felon in possession Second Amendment as-applied circuit split certiorari granted 2026"; "Supreme Court grants certiorari felon-in-possession 922(g)(1) Second Amendment as-applied challenge granted November December 2026". Nearest result: petitions pending, the latest dated 30 November 2026; no plenary grant seen [1][3].

**Sources.**
1. Petitions for a writ of certiorari raising the question, Supreme Court of the United States, 2026 (statements are from search summaries of the set returned); one of them, No. 26-6221, filed November 2026. https://www.supremecourt.gov/DocketPDF/26/26-6221/432798/20261116095658687_Cert%20Petition-%20Agee%20-%20FINAL.pdf (seen: search)
2. Duke Center for Firearms Law. SCOTUS Gun Watch, 1 June 2026. https://firearmslaw.duke.edu/2026/06/scotus-gun-watch-6-1-2026 (seen: search)
3. Duke Center for Firearms Law. SCOTUS Gun Watch, 6 July 2026. https://firearmslaw.duke.edu/2026/07/scotus-gun-watch-7-6-2026 (seen: search)
4. Petition for a writ of certiorari, No. 26-5360 (Pepple), Supreme Court of the United States, filed August 2026. https://www.supremecourt.gov/DocketPDF/26/26-5360/419289/20260817153632032_Cert.Petition.Pepple.pdf (seen: search)

## LAW-12 · Where an open French tax model departs from the tax office's code

`kind: census` `reach: compute` `checker: P` `cost: seconds per listed household`

**Question.** For French income tax on 2021 income, over households of one or two adults and at most three children whose only income is wages of 0 to 200,000 whole euros per adult, on which households do OpenFisca-France and the tax administration's published M source code, run with Mlang, differ by more than one euro?

**Counts as an answer.** The households that differ, grouped by cause; for each group one input for both programs, both outputs, both version numbers, and the M rule and the OpenFisca formula that disagree; plus the enumeration script, rerun by a second party, showing no other difference in the family. An empty list with that enumeration is a complete answer. Partial: the complete result for one adult without children. A difference caused by an input one program does not accept counts as nothing.

**Checker.** Run both programs on each listed household: OpenFisca-France at the stated version, and the administration's M sources for 2021 income through Mlang. Seconds per household; rerunning the enumeration is hours of computing. The one-euro tolerance allows for rounding to whole euros.

**Known.** The French tax administration publishes the M source code of its income-tax calculator; Mlang compiles it and passes all of the administration's private tests for 2018 to 2021 incomes as of September 2022 [1][2]. OpenFisca-France is a separate open model of French taxes and benefits [3]. An experimental OpenFisca tool compares M, OpenFisca and the online calculator on a simulated population built from about ten common form inputs; its README gives no table of differences [4].

**Posed by.** OpenFisca contributors, by building that comparison tool [4]. Sharpened here: the official source run through Mlang, one income year, an exhaustive family, a tolerance, and a cause for every difference.

**Why it matters.** French ministries and benefit simulators rely on the open model. Where it departs from the code that issues real tax bills, someone is being told a wrong amount.

**Status.** Open as of 2026-12-17. Searched: "OpenFisca-France comparaison calculette impôts DGFiP code source M Mlang validation écarts impôt sur le revenu". Not run: "OpenFisca DGFiP écarts ménages salariés revenus 2021". Nearest result: an experimental comparison tool with no published table of differences [4].

**Sources.**
1. Mlang project. README. https://raw.githubusercontent.com/MLanguage/mlang/master/README.md (seen: page)
2. D. Merigoux, R. Monat, J. Protzenko. A modern compiler for the French tax code. arXiv:2011.07966 (seen: page)
3. OpenFisca. openfisca-france, README. https://raw.githubusercontent.com/openfisca/openfisca-france/master/README.md (seen: page)
4. OpenFisca. combine-calculators, README. https://raw.githubusercontent.com/openfisca/combine-calculators/master/README.md (seen: page)

## LAW-13 · A rented room in a shared tenancy: which French rent ceiling

`kind: exists` `reach: compute` `checker: T` `cost: about an hour of reading`

**Question.** Is there a provision in force on 17 December 2026 that decides which rent ceiling governs French housing benefit for a tenant whose dwelling is a room and who is also a co-tenant: Article 8 (rooms) or Article 16 (co-tenants, 75 percent of the Article 7 ceilings) of the order of 27 September 2019 on the calculation of housing benefits?

**Counts as an answer.** Yes: the citation of a provision of the Code de la construction et de l'habitation, of that order, or of another published act in force on that date, which states which ceiling applies or excludes one of the two. No: a published statement by the housing ministry or the family benefits fund that no text decides it, or a later amending act adopted to decide it. Partial: an administrative-court ruling that applies one ceiling in such a case. A reading argued from general principles alone counts as nothing.

**Checker.** A reader trained in French social law reads the cited provision next to Articles 7, 8 and 16 of the order and Articles D. 823-16 and D. 823-18 of the code, and confirms in about an hour whether it settles the case.

**Known.** The authors of the Catala encoding asked the housing ministry's directorate on 23 May 2022 which special scale has priority. They were told that a room shared under a co-tenancy had not been considered, and their program assumes the case never occurs [1]. A concolic tester later found the same conflict by machine and reports that the administrations asked gave no interpretation [2]. Article 16 sets co-tenants' ceilings at 75 percent of the Article 7 ceilings; Article 8 sets ceilings for rooms [3].

**Posed by.** The authors of the Catala encoding, who put the question to the ministry [1], and Goutagny, Fromherz and Monat [2]. Sharpened here: the two articles, a date, and what counts as a deciding text.

**Why it matters.** The benefit fund must pay some amount to such a tenant. Two provisions give two amounts, and the program that encodes the law refuses the case.

**Status.** Open as of 2026-12-17. Searched: "Catala proof platform law French housing benefits conflict detection Z3 found errors statute aides au logement". Not run: "plafond de loyer chambre colocation aide au logement arrêté du 27 septembre 2019 article 16". Nearest result: the ministry's 2022 reply that the case had not been considered [1].

**Sources.**
1. Catala project. catala-examples, aides_logement/prologue.catala_fr, comment before the assertion on rooms and co-tenancy. https://raw.githubusercontent.com/CatalaLang/catala-examples/master/aides_logement/prologue.catala_fr (seen: page)
2. P. Goutagny, A. Fromherz, R. Monat. CUTECat: concolic execution for computational law. arXiv:2410.18212 (seen: page)
3. Catala project. catala-examples, aides_logement/arrete_2019-09-27.catala_fr, text of the order with its encoding. https://raw.githubusercontent.com/CatalaLang/catala-examples/master/aides_logement/arrete_2019-09-27.catala_fr (seen: page)
