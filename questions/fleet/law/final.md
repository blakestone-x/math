# Law and public rules: entries corrected after the search audit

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
