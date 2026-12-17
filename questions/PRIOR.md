# Prior work: what already exists

Checked on 17 December 2026. This file says what was found, where, and how firmly it is known.

## How to read this file

Every fact carries a link and one of two tags.

- `(page)`: the paper or file was opened and read in this run.
- `(search)`: a web search returned the link with a summary that supports the fact. The page itself was not opened.

Most websites could not be opened from the machine used. Only arXiv papers and files in public GitHub repositories could. So most of this file is `(search)`. A `(search)` fact can be wrong in detail. Where a summary quoted a page, the quotation is the summary's, not checked against the page.

**Opened and read in this run**

| What | How much was read |
|---|---|
| OpenFrontiers, arXiv:2610.37739v1 | Main text (pages 1 to 8), Tables 1 to 3, Appendix B with Table 6, the sample record in the last appendix |
| Apodex Discovery, arXiv:2608.11341v1 | Abstract, contents, section 2, Table 1, Appendix A (Tables 14 and 15), conclusion. The paper has 85 pages; the rest was not read |
| Open Quantum Problems, `README.md` of its GitHub repository | Roughly the first 15,000 of its 32,000 characters, and its list of related projects |
| Open Quantum Problems, `CONTRIBUTING.md` | All |
| OpenProblemBench, arXiv:2610.11118v1 | Abstract, introduction, related work, section 3, the comparison table, Table 8 |
| Helbing, arXiv:1208.3883v1 | First two pages |
| Abstracts only | arXiv:2508.17580v1 (UQ), 2610.16733v1 (TheoPhysEval), 2610.21767v1 (PhysClosureBench), 2611.24114v1 (VNN-COMP 2026), 2308.15560v2 (WeatherBench 2), 2308.14920v3 (Matbench Discovery), 2005.12881v2 (interval scores), 2310.13357v1 (M6), 2605.22878v2 (SciAtlas) |

**Not opened.** The Scientific Challenge Atlas's own pages. The essay that criticises it. Every other website named below.

**The search allowance ran out** after 53 queries. Section 7 lists what was searched without result and what was never searched.

---

## 1. Registries and collections of open problems

### 1a. Registries built as registries

| Name | Year | Who | Size | Fields | What an entry contains | Does it state how an answer is checked? | Link, how known |
|---|---|---|---|---|---|---|---|
| Scientific Challenge Atlas | 2026 | MICDE at the University of Michigan. Listed collaborators: OpenAI, Los Alamos National Laboratory, Argonne National Laboratory | Four cards, according to one critic's essay. The search summaries of the Atlas's own pages gave no count | Theoretical high-energy physics (same essay). The essay reports placeholders "Materials: coming soon" and "Biology: no problems yet" | A question, an answer shape, a verification path. A LaTeX template is provided | Yes, by rule. Problems with no plausible verification path are excluded. Problems that need new measurement are outside | https://micde.umich.edu/?p=50520 and https://micde.umich.edu/?p=50490 (search). Size and fields: https://akmaier.substack.com/p/if-you-have-a-hammer-what-the-scientific (search) |
| OpenFrontiers | Oct 2026 | J. Yao, R. Wang, T. Zhang, University of Illinois Urbana-Champaign | 12,151 problem records from 62 source collections, plus 4,751 catalogue items without statements | Mathematics 11,349 (93.4%). Of the other 802: physics 339, computer science 285, machine learning 70, at most 36 in each remaining field | Verbatim statement, field, MSC 2020 codes, status, source and licence, references, provenance, quality flags, Lean 4 attachment, partial-progress context | No, for the corpus. Yes, for a benchmark of 200 mathematics problems, each with a Lean 4 statement graded by two Lean checkers | arXiv:2610.37739 (page). Data: https://huggingface.co/collections/FlippyDora/openfrontiers (address as printed in the abstract; not opened) |
| Apodex Discovery and its benchmark TRACES | Aug 2026 | Apodex (technical report, B. Wang and 28 others) | A "registry of 423 high-value real-world problems", of which the paper prints 20. TRACES itself: 17 executable environments, 218 episodes | Ten industry domains. Of the 20 printed: 12 healthcare and life sciences, 3 frontier-model R&D, 2 software and internet, 1 each finance, agriculture, construction | Four columns: the question, what the solver must do, how the answer is checked, the buyer | Yes. Every candidate had to have "a measurable verification rubric" and "at least one runnable input–output instance". The verifiers are hidden and run by the benchmark's owner | arXiv:2608.11341 (page). Site: discovery.apodex.com (as printed; not opened) |
| Open Quantum Problems ("Open Problems in Quantum Mechanics for AI Agents") | 2026 | One maintainer (J.-P. Bruneton, as cited in OpenFrontiers) | 259 active entries: 78 open, 109 improved, 72 claimed solved, none marked solved. Separately, 52 priority and 21 secondary questions "suggested by AI" | Quantum theory, "fourteen areas" from spectral theory to quantum gravity | Statement; definition with one reference; Lean formulation when available; progress; claimed solution; what remains open; evidence; references; a "horizon" label | Partly, per entry. Entries labelled *sharp* have a defined resolution criterion: "a proof or counterexample settles the full stated target". Entries labelled *incremental*, *programme* or *conceptual* do not. For the whole catalogue there is a written procedure for checking a claimed answer (see 1.5) | https://raw.githubusercontent.com/jpbruneton/open_quantum_problems/main/README.md and `CONTRIBUTING.md` in the same place (page). Site: https://openquantumproblems.com/ (not opened) |
| OpenProblemBench | Oct 2026 | Z. Li and six others (University of Science and Technology of China; Institute of Theoretical Physics, Chinese Academy of Sciences; others) | 82 problems | 46 mathematics, 36 theoretical physics (21 of them statistical mechanics and integrable models) | Objective, context, assumptions, known progress, "the conditions that a resolution must satisfy" | In words, yes. In practice four AI evaluator models judge each submission with no reference solution. The authors write that a validation release "should use blinded domain experts" | arXiv:2610.11118 (page) |
| UQ ("Unsolved Questions") | Aug 2025 | F. Nie, K. Z. Liu and others (Stanford and three more universities) | 500 questions | Unanswered Stack Exchange questions "from CS theory and math to sci-fi and history" | The question as it was posted | No test per question. Language-model "validators" screen answers; people then verify on an open platform | arXiv:2508.17580 (page, abstract). https://uq.stanford.edu (not opened) |
| Fundamental Development Gap Map v1.0 | Year not found | Convergent Research is credited on the map's about page | Count not found. The page says it "is not comprehensive at all" | Browsable by field | An R&D gap, paired with "foundational capabilities" that could close it. Example gap: predictive ADME-Tox models | No. It lists things to build, not questions with a test | https://notion-db-prototype.netlify.app/about (search). The address is a prototype site; that it is the official map was not confirmed |
| IQOQI Vienna list of open quantum problems; QIQCOP Zoo | Not checked | Not checked | Not checked | Quantum information | Not opened | Not checked | https://oqp.iqoqi.oeaw.ac.at/ and https://qiqc-op.com/ (known only as links in the Open Quantum Problems README, which is `page`) |

**Mathematics, for scale.** Records that OpenFrontiers took from mathematics lists: TheoremDB 3,909; AIM Problem Lists 3,470; ICM Conjectures 2,898; Erdős Problems 634; Formal Conjectures 459 (arXiv:2610.37739, Table 6, page). The Atlas's page is summarised as saying that the Erdős Problems site lists 1,217 problems, 555 of them marked solved, as of 24 July 2026 (https://micde.umich.edu/?p=50490, search). The two Erdős numbers count different things and were not reconciled here.

### 1b. Lists of questions that fields have published

Only the Helbing paper was opened. "No" in the last column means: the search summaries describe a list of questions or goals, and none mentions a test for an answer.

| Name | Year | Who | Size | Fields | What an entry is | Answer check stated? | Link, how known |
|---|---|---|---|---|---|---|---|
| Wikipedia, "Lists of unsolved problems" | Ongoing | Volunteers | Not counted. OpenFrontiers took 2 to 7 records from each of 13 of these lists | Astronomy, biology, chemistry, geoscience, medicine, neuroscience, physics, mathematics, statistics, computer science, information theory. Older copies also list economics, fair division, linguistics, philosophy | A named problem with a short description | No | https://en.wikipedia.org/wiki/Lists_of_unsolved_problems (search). Record counts: arXiv:2610.37739, Table 6 (page) |
| Science, "What Don't We Know?" | 1 July 2005 | The journal Science, for its 125th anniversary | 125 questions; 25 treated in depth, 100 grouped by discipline | All of science | One question | No | https://www.eurekalert.org/news-releases/630081 ; copy of the list at https://faculty.cc.gatech.edu/~turk/science_125 (search) |
| "125 questions: Exploration and discovery" | 10 April 2021 | Shanghai Jiao Tong University with Science/AAAS, as a sponsored supplement | 125 questions | Topics include mathematical sciences, chemistry, medicine and health, biology, astronomy, physics | One question. The booklet opens with "What makes prime numbers so special?" | No | https://ioo.sjtu.edu.cn/en/index_news/4361.html (search) |
| NCI Provocative Questions | Rounds up to 2020 found | US National Cancer Institute | 12 questions in the 2017/2018 round | Cancer research | One question, e.g. "PQ1: What molecular mechanisms influence disease penetrance in individuals who inherit a cancer susceptibility gene?" | No. The questions were topics for grant calls. NCI now lists the initiative under past programs | https://grants.nih.gov/grants/guide/rfa-files/RFA-CA-18-021.html ; https://www.cancer.gov/about-nci/organization/cssi/research/past-programs (search). No 2026 round was found |
| "Outstanding Questions" boxes in Trends review journals | Ongoing | Cell Press | 3 to 5 questions per review, according to a third-party blog | Not confirmed | A question at the end of a review | No | https://manusights.com/blog/trends-in-molecular-medicine-formatting-requirements (search; weak: not a Cell Press page) |
| Twenty-three unsolved problems in hydrology (UPH) | 2019 | Blöschl and co-authors; 230 scientists took part | 23 | Hydrology | One question, chosen by public consultation and two workshops | No | DOI 10.1080/02626667.2019.1620507 (search) |
| "Hard Problems in Social Science" | 10 April 2010 | Harvard symposium, 12 invited experts; modelled on Hilbert's list | Over 30 problems posed | Psychology, economics, political science, sociology, philosophy | A problem nominated by an expert; the public then ranked them by importance and difficulty | No | https://harvardmagazine.com/2010/04/social-sciences-hard-problems (search) |
| Grand Challenges for Engineering | 2008 | US National Academy of Engineering | 14 | Engineering | A goal, e.g. make solar energy economical; provide energy from fusion | No. The committee chose not to rank them | https://www.nationalacademies.org/news/2008/02/21-centurys-grand-engineering-challenges-unveiled (search) |
| "Identification of 100 fundamental ecological questions" | 2013 | Sutherland and co-authors, Journal of Ecology | 100, cut down from 754 questions sent in by 388 participants | Ecology | One question, chosen by rounds of voting | No | https://nature.berkeley.edu/beislab/BeissingerLab/publications/Sutherland_etal_2013_JEcology.pdf (search) |
| "One hundred questions of importance to the conservation of global biological diversity" | 2009 | Sutherland and co-authors, Conservation Biology | 100 | Conservation | One question | No. A later reassessment checked which questions were still gaps | Same search as the row above (search; known only from later papers that cite it) |
| James Lind Alliance Priority Setting Partnerships | Since 2004 | James Lind Alliance, a non-profit initiative | A "Top 10" per partnership. One 2015-era paper says "over 30" partnerships; no current count found | Effects of treatments, by condition | An "uncertainty": an unanswered question about the effect of a treatment, ranked by patients, carers and clinicians | The open status is checked: in one partnership all 31 questions were confirmed unanswered against current research evidence. No answer test | https://www.bristol.ac.uk/primaryhealthcare/researchthemes/jla-advanced-heart-failure-psp/priority-setting-partnerships/ (search) |
| "Accelerating Scientific Discovery by Formulating Grand Scientific Challenges" | 2012 | D. Helbing, ETH Zurich, for the FuturICT project | A list in the paper; not counted here | Social and economic sciences | A question | No. The paper grants that many such challenges "will not have an exact mathematical answer". It proposes rewards from a jury "according to the progress made", and an open platform where anyone can post challenges | arXiv:1208.3883 (page, first two pages) |
| Reports on circuit splits | 2025 and 2026 | US Congressional Research Service | "Nearly 100" splits that emerged or widened in 2025 and remained unresolved | US federal law | A question of law on which appeals courts disagree | Not stated as such. The Supreme Court or Congress can settle each one | https://www.everycrsreport.com/reports/R49042.html (search) |

### 1.1 The Scientific Challenge Atlas, exactly

All of this rests on search summaries. No Atlas page was opened.

- **What it is.** A public registry of open scientific questions that reasoning and computation could settle from existing data and theory, with no new experiment. Its stated hypothesis, as a summary quotes it: "a meaningful fraction of important, unsolved problems in science are limited by our ability to reason and compute." https://micde.umich.edu/?p=50490 (search)
- **Rule for inclusion.** Problems are sorted into three regimes. Regime A is pure reasoning over existing data. Regime B is also inside the atlas. Regime C is "measurement-limited": existing data underdetermines the answer, or the models are not trustworthy enough. Regime C is outside. Problems with no plausible verification path are excluded. https://micde.umich.edu/?p=50520 (search)
- **Format.** Every entry has a stated question, an answer shape and a verification path. A LaTeX template exists: https://micde.umich.edu/wp-content/uploads/2026/08/scientific-challenge-atlas-problem-template.tex (search; the template was not opened, so its exact fields are not known here).
- **Model.** The Erdős problems site. https://micde.umich.edu/?p=50490 (search)
- **Who.** The University of Michigan, OpenAI, Los Alamos National Laboratory and Argonne National Laboratory are listed. One summary gave only the first three. Other institutions are invited to contact the team. https://micde.umich.edu/?p=50520 (search)
- **Open to submissions.** Yes, according to the critic's essay: any researcher may submit a problem with the template, and a solver may send a solution package (write-up, code, data, certificates) by email. https://akmaier.substack.com/p/if-you-have-a-hammer-what-the-scientific (search)
- **Size and fields today.** The only count found is the critic's: four cards, all in theoretical high-energy physics, from four institutions, "against a stated ambition of thousands". Four searches aimed at the Atlas's own pages returned no count and no list of entries.
- **Press.** Science ran a news article, "What science problem should AI tackle next? A new 'challenge atlas' offers answers": https://www.science.org/content/article/what-science-problem-should-ai-tackle-next-new-challenge-atlas-offers-answers (search; title and one line only). The University of Michigan's own announcement: https://record.umich.edu/articles/u-m-researchers-help-launch-national-initiative-to-demonstrate-ais-potential-for-scientific-discovery/ (search).

### 1.2 The critique of the Atlas

"If You Have a Hammer: What the Scientific Challenge Atlas Leaves in the Dark" is an essay on Substack: https://akmaier.substack.com/p/if-you-have-a-hammer-what-the-scientific (search; not opened; two of four searches returned it; the author's name was not in the results). It is one writer's opinion, not reviewed work. It argues, as two search summaries report it:

1. The Atlas is a "hammer-and-nail" chart. It shows how far AI can push existing methods. It does not show where new tools could open new ground.
2. The rule that every entry needs a verification path works in mathematics, where a proof checks itself. It works badly in materials science and biology, where checking usually means a measurement. In the essay's words as summarised, the rule "leads straight back into Regime C the moment the Atlas leaves physics and mathematics".
3. The evidence offered: four cards, all theoretical physics; materials "coming soon"; biology "no problems yet".
4. The remedy proposed: a third axis for the cost of measurement (laboratory time, telescope hours, synthesis of a material) and for how AI might lower that cost.

Why it matters here: the essay names as missing what this list's labels `lab`, `campaign`, `L` and `O` are for.

### 1.3 OpenFrontiers, exactly

Source: arXiv:2610.37739v1, 27 October 2026 (page).

- **Size.** 12,151 problem records from 62 contributing source collections (71 registered), in 10 top-level fields and 32 sub-fields, snapshot of 10 October 2026. The records are not deduplicated. A further 4,751 "catalogue items" are pointers without statements.
- **Fields.** Mathematics 11,349 (93.4%). The other 802 are "mostly physics (339), computer science (285) and machine learning (70), with at most 36 records in each remaining field". The paper does not name all ten fields in the parts read.
- **Where the non-mathematics comes from.** Open Quantum Problems (114 records) and small lists on quantum computing and control. The sources in Table 6 that are plainly about the life, earth and social sciences are Wikipedia lists: astronomy 5, biology 5, geoscience 4, neuroscience 4, chemistry 3, economics 2. That is 23 records. One more source, "Open Problems in Mathematical Biology", gives 4. One source of 34 records, "Community consensus", is not explained in the parts read.
- **Status.** Open 6,162 (50.7%); unassessed 5,591 (46.0%); partially solved 354 (2.9%); solved, disputed, withdrawn 41, 2, 1. The paper is plain about what "open" means: "an open record has not been verified to be open". The label repeats the source's claim on a stored date.
- **Format.** One schema: verbatim statement, field, MSC 2020 codes, status, source and licence wording, references, provenance, quality flags, Lean 4 attachments, partial-progress context.
- **Checking.** 1,946 records (16.0%) carry a Lean 4 statement; 1,562 of those are flagged as containing a placeholder. No record carries an accepted proof. The sample record in the appendix has fields for a proof and for a Lean proof, both empty. It has no field for what would count as an answer or who would check it.
- **Benchmark.** OpenFrontiers-Bench: 200 mathematics problems with reviewed Lean 4 statements, 110 resolved in 2026 and 90 still open. Grading is by two independent Lean checkers, with no model as judge. For 55 of the 110 resolved problems, the solution materials credit an AI system with the key mathematics.
- **Rule for inclusion.** A source is registered, fetched and normalised; uncertain items are labelled unassessed, not open.
- **Hosted.** A Hugging Face collection (address above). **Open to submissions:** not stated in the parts read.

### 1.4 Apodex Discovery and TRACES, exactly

Source: arXiv:2608.11341v1, 11 August 2026, a company technical report (page).

- **How the list was made.** The team scored 561 industries in 16 sectors, chose 10 domains, wrote 423 candidate questions, and published 20. The 20 are in Table 15, "The twenty-question registry". The 423 are not printed in the parts read.
- **Rule for inclusion.** Each candidate had to specify a concrete objective and output artifact, intermediate tasks, "a measurable verification rubric", "at least one runnable input–output instance", a source of data or experimental feedback, "a path from the solver's attempt to an externally verifiable outcome", and "both a consequential impact and an identifiable user, customer, or beneficiary". "Questions whose success conditions ultimately reduced to unstructured expert judgment were rejected."
- **What an entry is.** A task for an AI system, not a question from a field's literature. Examples from Table 15: rank drug-repurposing candidates using only evidence before a cutoff, checked by "enrichment of the top-K against post-cutoff clinical and real-world success"; predict crop-yield shortfalls sixty days ahead, checked by "the official report, when it lands"; generate structural layouts, checked by an "automated code-compliance check".
- **Two settings.** Retrospective: the outcome is known and hidden from the solver. Prospective, called "discovery challenges": "no authoritative answer exists when the evaluation begins". The first discovery challenge ranks compounds for a Parkinson's-disease model; the top candidates go to a single-cell survival assay "whose outcome does not yet exist".
- **TRACES today.** "Seventeen executable environments spanning 218 episodes across biomedicine, clinical translation, and frontier-model engineering, all with hidden verifiers". Table 1 lists the tasks: capsid design for adeno-associated virus, drug repurposing (100 episodes), clinical-trial reporting, data for language models, training and systems for language models.
- **Hosted.** discovery.apodex.com. **Open to submissions of problems:** not described in the parts read. The paper invites others to test their systems.

### 1.5 Open Quantum Problems: the nearest thing to this list's standard

Source: the repository's `README.md` and `CONTRIBUTING.md` (page). It is quantum theory only, and its checker is proof and calculation. But its rules are close to this list's.

- **Rule for inclusion.** "Every entry is anchored in the published literature": a paper states the question as open, or the question is a precise formulation that grows out of published work. A question posed only in a personal repository is out of scope.
- **How a claimed answer is checked.** Four checks are written down. Sources: every cited work is read in full. Statement match: "a special case, a variant or a conditional result is recorded as progress, not as a solution". Proofs and computations: "We reread the argument and rerun the scripts and certificates that come with it"; Lean builds are not rerun. Priority: "We search the literature and public repositories for earlier answers."
- **Status.** A full resolution that has not been independently assessed is "Claimed solved, never Solved".
- **Who checks.** The maintainer, who decides what is merged. The README says the literature reviews are carried out with AI models and curated by the maintainer.
- **Open to submissions.** Yes, by GitHub issue or pull request; new problems must quote the passage where the question is posed.
- **It also lists its neighbours:** the QIQCOP Zoo, the IQOQI Vienna list, Formal Conjectures, and OpenFrontiers, whose project site it gives as https://openfrontiers.vercel.app/ (not opened).

### 1.6 Nearby work that is not a registry of open questions

- **Benchmarks with known answers.** TheoPhysEval: 50 unpublished research-level problems in theoretical physics "with verifiable answers", which an expert could solve "in about a day or less" (arXiv:2610.16733, page, abstract). PhysClosureBench: 50 expert-verified research tasks in strong-field and attosecond physics, scored by rubric (arXiv:2610.21767, page, abstract). These test systems on problems whose answers the authors hold.
- **Mathematics lists that accept only machine-checked answers.** FrontierMath: Open Problems and OEIS Open "pose actually open questions but accept only machine-checked answers" (arXiv:2610.37739, related work, page). HorizonMath "contains 113 predominantly unsolved problems across mathematical and mathematical-science domains", answered by objects that pass numerical and construction checks (arXiv:2610.11118, related work, page).
- **A lead not followed.** Apodex says it cross-checked its domains against "the scientific and technological challenge areas identified by the U.S. Government Genesis Mission" (arXiv:2608.11341, page). One search returned a news item on those challenges: https://www.aip.org/fyi/doe-prepares-scientific-challenges-for-genesis-mission (search, title only). Whether they form a list of questions with tests was not checked.
- **Same name, different thing.** SciAtlas is a knowledge graph of the literature for AI research tools (arXiv:2605.22878v2, page, abstract). "ATLAS" is a benchmark of hard science questions (arXiv:2511.14366, search, title only). Neither is the Scientific Challenge Atlas.

---

## 2. Checkers that fields have already built

A checker here means: someone other than the claimant scores the claim, by a rule fixed in advance. The fields are this list's ten folders.

| Field | Name | What is scored | How | Link, how known |
|---|---|---|---|---|
| cell | CASP | Predicted protein structures | Every two years. Double-blind: predictors do not know the structures; independent assessors do not know who predicted | https://pmc.ncbi.nlm.nih.gov/articles/PMC5897042 (search) |
| cell | CAPRI | Predicted structures of protein complexes | Blind prediction before the experimental structure is published; fixed CAPRI criteria; joint rounds with CASP. Running since 2001 | https://www.ebi.ac.uk/pdbe/complex-pred/capri/casp-capri (search) |
| cell | CAFA | Predicted protein function (Gene Ontology terms) | Predictions are filed for proteins with no experimental annotation. They are scored later on the proteins that gain annotations. First round: 48,298 proteins issued, 866 scored. Organisers may not officially evaluate their own methods | https://link.springer.com/article/10.1186/s13059-019-1835-8 ; https://pubmed.ncbi.nlm.nih.gov/23630983/ (search) |
| cell, body | CAGI | Predicted effect of genetic variants | Blind predictions of phenotype from genetic data, judged by independent assessors. Five rounds, 50 challenges, 738 submissions in ten years | https://pubmed.ncbi.nlm.nih.gov/38389099/ (search) |
| cell, matter | CACHE | Computational hit-finding: which small molecules bind a protein target | Predicted compounds are bought or made, then tested centrally in an experimental hub under standard conditions. Two rounds per challenge. All data made public | https://pubmed.ncbi.nlm.nih.gov/35783295/ (search) |
| matter | CCDC blind test of crystal structure prediction | Predicted crystal structures of organic molecules | The 7th test ran from October 2020 to September 2022: seven target systems, 28 groups, 142 researchers. Results in Acta Crystallographica B, 2024, in two parts | https://ccdc.cam.ac.uk/Community/initiatives/cspblindtests/csp-blind-test-7 ; https://www.ncbi.nlm.nih.gov/pmc/articles/PMC11789160/ (search) |
| matter | SAMPL | Predicted hydration free energies, host–guest binding, log D, pKa | Community blind challenges designed around one modelling problem at a time | https://en.wikipedia.org/wiki/SAMPL_Challenge (search) |
| matter, body | D3R Grand Challenges | Predicted ligand poses and binding affinities | Blind challenges on datasets donated by drug companies. Split off from SAMPL in 2015–2016 | https://pmc.ncbi.nlm.nih.gov/articles/PMC5767197 (search) |
| matter | Matbench Discovery | Machine-learned energy models as filters for stable inorganic crystals | Public leaderboard; models ranked by F1 score on a test set. The reference is computed (density functional theory), not measured | arXiv:2308.14920 (page, abstract; that the reference is computed comes from a search summary) |
| matter | Proof, and Lean where available | Claims in mathematical and theoretical physics | See Open Quantum Problems and OpenProblemBench in section 1 | Section 1 |
| earth | CSEP | Earthquake forecasts | "Fully prospective tests", with fixed statistical tests and authoritative catalogues, at four testing centres; more than 400 models and versions under test by 2018. A ten-year set of next-day forecasts for California is published | https://www.ncbi.nlm.nih.gov/pmc/articles/PMC12391313/ ; https://link.springer.com/doi/10.1007/s00024-010-0081-5 (search) |
| earth | WeatherBench 2 | Global weather forecasts, 1 to 14 days | Open evaluation code, public ground-truth data, headline scores, a website updated with new models | arXiv:2308.15560 (page, abstract) |
| earth | WMO Lead Centre for Deterministic NWP Verification | Operational weather forecasts of national centres | Set up by the WMO Congress in 2011 and run by ECMWF. It collects and displays scores. Each centre computes its own scores under WMO rules | https://wmolcdnv.ecmwf.int (search) |
| earth, cell | NEON Ecological Forecasting Challenge | Forecasts of ecological measurements at field sites | Forecasts are filed before the data are collected, then scored with proper scoring rules. More than 82 million forecasts across 81 sites since 2021 | https://pubs.usgs.gov/publication/70242019 (search) |
| body | CDC FluSight | Forecasts of influenza burden | Scored mainly by relative weighted interval score against a baseline; season reports published | https://www.cdc.gov/flu-forecasting/evaluation/2024-2025-report.html (search) |
| body | COVID-19 Forecast Hub | Forecasts of cases, hospitalisations, deaths | Interval forecasts scored by the weighted interval score, "a proper score" | arXiv:2005.12881 (page, abstract) |
| body | Reproducibility Project: Cancer Biology | Published preclinical cancer findings | Independent replication. Of 193 experiments from 53 papers, 50 experiments from 23 papers could be repeated | https://www.wikipedia.org/wiki/Reproducibility_Project (search) |
| mind | Reproducibility Project: Psychology | Published findings in psychology | 100 studies replicated; 36% of replications gave a significant result | https://www.wikipedia.org/wiki/Reproducibility_Project ; https://osf.io/EZcUj/wiki/home (search) |
| mind | Adversarial collaboration on theories of consciousness | Opposed predictions of two theories (integrated information; global neuronal workspace) | Design, predictions and their interpretation were registered in advance by the rival camps and a neutral consortium. 256 participants; three recording methods. Published in Nature in 2025 | https://pubmed.ncbi.nlm.nih.gov/40307561/ (search) |
| mind | Brain-Score | How well a model predicts recorded neural responses and behaviour | Open platform with a leaderboard | https://github.com/brain-score/core (search) |
| code | SV-COMP | Software verifiers on verification tasks for C and Java | 15th edition in 2026: 61 verifiers and 16 validators for C. Tasks are in a public Git repository. Points for correct results, penalties for wrong ones. Results archived | https://sv-comp.sosy-lab.org/2026/benchmarks.php ; https://zenodo.org/records/19736446 (search) |
| code | SAT Competition | SAT solvers | In the main track of 2026 every solver must write out a proof of unsatisfiability, which is then checked | https://satcompetition.github.io/2026/output.html (search) |
| code | SMT-COMP | SMT solvers | Yearly; solvers are entered by pull request; written rules | https://smt-comp.github.io/2026/rules.pdf (search) |
| code | VNN-COMP | Verifiers of neural networks | 7th edition in 2026. Standard formats; the organisers run all tools on the same hardware | arXiv:2611.24114 (page, abstract) |
| built | Sandia Fracture Challenge | Predictions of when and how a metal part tears | Blind: in 2012, 13 teams predicted before anyone, the experimenters included, knew the outcome. Third round: 21 predictions from 14 institutions for an additively manufactured part. Now continued as the Structural Reliability Partnership | https://link.springer.com/doi/10.1007/s10704-013-9904-6 ; https://www.osti.gov/servlets/purl/1567813 (search) |
| built | PEER blind prediction contests | Predicted response of structures on a shaking table | Entrants predict before the test. Contests in 2018, 2019, 2022 and 2025; the 2025 one covered 29 masonry model structures | https://peer.berkeley.edu/taxonomy/term/52 (search) |
| society | M competitions (Makridakis) | Forecasts of time series; in M6, of 100 traded assets | M4 held back the outcomes to score forecasts. M6 used "live evaluation on real data" | arXiv:2310.13357 (page, abstract); https://arxiv.org/pdf/2102.04879 (search) |
| society | Fragile Families Challenge | Predictions of six life outcomes at age 15 from data up to age 9 | 160 teams; scored on a wave of data not yet public. The best predictions were only slightly better than a simple baseline | https://pubmed.ncbi.nlm.nih.gov/32229555/ (search) |
| society | Forecasting sites and markets | Dated yes/no and numeric questions | Section 4 | Section 4 |
| past | Vesuvius Challenge review | Readings of text inside sealed papyrus scrolls | A review team of technical experts and papyrologists judged submissions for the 2023 prize | https://scrollprize.org/grand_prize (search) |
| law | COLIEE | Systems that retrieve law and judge legal entailment | Yearly competition. Statute tasks use Japanese bar exam questions with known answers; case-law tasks use Federal Court of Canada cases | https://www.ncbi.nlm.nih.gov/pmc/articles/PMC11026282/ (search) |
| law | FantasySCOTUS | Predictions of US Supreme Court decisions | A public tournament, scored when the Court rules. Its founders report 80.8% accuracy at case level in simulations; no independent test was found | arXiv:1712.03846 (search) |

---

## 3. Prizes with written criteria, outside mathematics

All `(search)`. No prize page was opened.

| Prize | Field | What must be shown | Who judges | Money and status | Link |
|---|---|---|---|---|---|
| Vesuvius Challenge, 2023 Grand Prize | past | Read four passages of text from inside two intact scrolls | Review team of technical experts and papyrologists | $700,000, awarded February 2024. The winning entry showed 15 partial columns of one scroll | https://scrollprize.org/grand_prize |
| Vesuvius Challenge, 2027 Grand Prize | past | Fully unroll and make readable one of 13 eligible scrolls, with a reproducible pipeline and open-source code. Deadline 25 June 2027 | Not found | One source says US$800,000, another $1M. The prize page lists an open pool of $2,140,000 | https://scrollprize.org/prizes ; https://scrollprize.substack.com/p/a-new-1m-grand-prize-for-2027 |
| Hutter Prize | code | Compress a fixed 1 GB file of English Wikipedia (enwik9) better than the record | A program run under written rules | Pays in proportion to the improvement; smallest claim 5,000 euros; fund 500,000 euros. Described as current | https://hutter1.net/prize/hrules.htm |
| XPRIZE Healthspan | body | A treatment of at most one year that restores muscle, cognitive and immune function by at least 10 years in people aged 50 to 80 | Judges; rubric not found | $101M over 7 years. Grand prize tied to the size of the gain: $61M for 10 years, $71M for 15, $81M for 20. Finalist judging in 2026 | https://www.xprize.org/prizes/healthspan |
| XPRIZE Quantum Applications | matter, code | Quantum algorithms usable on real-world problems | Not found | $5M over 3 years. Listed as active | https://www.xprize.org/prizes |
| XPRIZE Carbon Removal | earth, built | Not found in the summaries | Not found | $100M. Ran from Earth Day 2021 to Earth Week 2025. Closed | https://www.xprize.org/prizes |
| Longitude Prize on AMR | body | A point-of-care test that guides antibiotic use. The prize FAQ, as summarised, names a 30-minute time to result | A Prize Advisory Panel | £8m. Won on 12 June 2024 by a test for urinary infections reported as taking 45 minutes. How the panel squared that with the 30-minute criterion was not found | https://amr.longitudeprize.org ; https://www.cidrap.umn.edu/antimicrobial-stewardship/rapid-test-urinary-tract-infections-wins-longitude-prize |
| Evolution 2.0 Prize | cell | Chemicals that organise themselves into a code | Not found | Up to $10 million: $100,000 on discovery, the rest if patentable. Listed as open through 17 November 2026, a date now past; current status not found | https://www.herox.com/evolution2.0 |
| Tamil Nadu prize for the Indus script | past | Decipher the script "to the satisfaction of archaeological experts" | Experts, not named. No submission process, deadline or panel was found | $1 million, announced January 2025 | https://scroll.in/latest/1077596/tamil-nadu-announces-1-million-prize-for-deciphering-indus-valley-civilisation-script |

What the prizes teach about wording:

- The Hutter Prize and XPRIZE Healthspan both pay for partial progress on a stated scale. That is the same idea as "Partial" in this list's standard.
- The Indus prize shows the weak form: the criterion is the satisfaction of unnamed experts.
- The Longitude Prize shows a risk: a number in the criteria (30 minutes) and a winner reported at a different number (45 minutes). The explanation may exist; it was not found.
- The Vesuvius Challenge published a rubric for a later prize ("2024 Grand Prize doubled to $200,000; rubric available": https://scrollprize.substack.com/p/2024-grand-prize-doubled-to-200000, search, title only).

---

## 4. Platforms that write resolution criteria for a living

All `(search)`.

| Platform | Who decides | What its rules say about wording | Link |
|---|---|---|---|
| Metaculus | Its admins only | Criteria should leave little room for discretion. The template separates resolution criteria, sources and optional fine print. Dates must be absolute. Name a fallback source. Do not make a question depend on another question. The headline must not claim more or less than the criteria. If the criteria are not met unambiguously, the question "resolves ambiguously" | https://www.metaculus.com/question-writing/ ; https://www.metaculus.com/help/question-checklist/ |
| Polymarket | An outside oracle (UMA): a proposed outcome stands after about 2 hours if nobody disputes it; a dispute takes 4 to 6 days. The platform can also issue clarifications | Traders are told to read the resolution source, the end date and how edge cases are handled. Commentators' summary: the title describes the question, but the rules define how it resolves. Known disputes turned on one word, such as whether an outfit was a "suit" | https://docs.polymarket.com/concepts/resolution.md ; https://blogs.law.ox.ac.uk/node/52416 |
| Kalshi | The company; a committee of its board reviews contested outcomes | Central rulebook; little formal appeal for users | https://defirate.com/prediction-markets/how-contracts-settle/ |

One more source, an essay on "Types of specification problems in forecasting", advises planning for the unexpected, for example a fallback if the named source disappears: https://forum.nunosempere.com/posts/2WyhfryGmETCjgyHc/types-of-specification-problems-in-forecasting (search).

**What this list can learn from them.**

1. The title and the criteria drift apart. Check that an entry's Question and its "Counts as an answer" say the same thing.
2. Name the source of truth, and a fallback.
3. Use absolute references: a date, a version, an edition, a commit.
4. Keep an explicit outcome for "the text does not decide". The standard's `UNCLEAR` verdict is that.
5. Say who decides. Each platform names one resolver. An entry's Checker paragraph should do the same.
6. Decide edge cases before they happen. The standard's five test cases, two of them borderline, do this.

**Where the model stops.** These platforms ask about dated events. This list refuses forecasts. Their craft transfers; their questions do not.

---

## 5. What none of these do

It has not all been done. But more has been done than a quick look suggests. Each point below says what exists and what does not.

**5.1 The three-part template is not new.** The Scientific Challenge Atlas already asks for a question, an answer shape and a verification path, and excludes what has no verification path (1.1, search). Apodex requires a verification rubric and rejects questions that end in unstructured expert judgment (1.4, page). OpenProblemBench items state "the conditions that a resolution must satisfy" (page). Open Quantum Problems marks which entries have a defined resolution criterion (page). The standard already says the template is the Atlas's. That is right.

**5.2 Outside mathematics and theoretical physics, no registry found gives open questions with a stated answer test.** The evidence:

- OpenFrontiers is 93.4% mathematics. No field other than mathematics, physics, computer science and machine learning has more than 36 records. The sources plainly about biology, chemistry, geoscience, neuroscience, astronomy and economics are Wikipedia lists, 23 records in all, with no answer test (page).
- The Atlas has four cards in theoretical high-energy physics, on the critic's count (search).
- Open Quantum Problems (259 entries) and OpenProblemBench (36 physics problems) are quantum theory and mathematical physics, checked by proof or calculation (page).
- The lists that do cover biology, medicine, earth science, engineering and social science (table 1b) are lists of questions or goals. None of the summaries mentions a test for an answer.

**5.3 No registry found takes questions that need a laboratory or a field campaign and says by what protocol an answer is checked.** The Atlas excludes them by rule (Regime C). The one published critique says that this is the gap (1.2). Apodex comes nearest: its "discovery challenges" end in a wet-lab assay. But it has published one such challenge; its entries are tasks for AI systems with a named buyer; its verifiers are hidden and held by the company; and 403 of its 423 questions are not printed in the parts read (1.4, page).

**5.4 Checkers exist without registries; registries exist without checkers.** Section 2 lists about thirty blind tests and standing benchmarks. Each scores one kind of prediction, round by round. None keeps a standing list of open questions. Table 1b lists thirteen sets of questions. None names a checker. Nothing found joins the two outside mathematics. A list that points each question to an existing checker would join them.

**5.5 No registry found tests the wording of an entry with readers who did not write it.** The nearest things found: OpenFrontiers had two reviewers check each of its 200 Lean statements, one for fidelity and one attacking the formal meaning, and says these reviews were run by AI agents (page). Open Quantum Problems ran formulation reviews and labels each entry sharp, incremental, programme or conceptual (page). Metaculus has an approval checklist (search). No description was found of a test in which independent readers must agree on verdicts for announced results. This is an absence in what was read, not a proof that nobody does it. The Atlas's template and review process were not opened.

**5.6 No registry found covers law, history or engineering artifacts in this form.** For law, the searches found reports on circuit splits and a competition on bar exam questions with known answers. For history, they found two prizes. For engineering, they found goals (the NAE list) and blind prediction contests, not open questions with tests.

**5.7 Four things the standard does that others already do, and should not be claimed as new.**

- Dating and hedging the word "open". OpenFrontiers labels 46.0% of its records "unassessed" and says an open record "has not been verified to be open". Open Quantum Problems keeps "claimed solved" apart from solved, and searches the literature for earlier answers before it accepts one. The James Lind Alliance checks each question against current evidence before ranking it.
- Taking questions from the field's own literature. Open Quantum Problems requires it. OpenProblemBench and OpenFrontiers do the same by construction.
- Saying who wants the answer. Apodex requires "an identifiable user, customer, or beneficiary". The James Lind Alliance asks patients and clinicians.
- Naming partial progress. Open Quantum Problems: "A proof in a subclass or a solution to one listed subproblem is partial progress unless that restricted question is the entry's explicit target." The Hutter Prize and XPRIZE Healthspan pay on a scale.

**5.8 The idea itself is old.** Helbing proposed in 2012 to write Hilbert-style problems for the social sciences, to post them on an open platform and to reward progress (arXiv:1208.3883, page). Harvard held a "hard problems" symposium for social science in 2010. Hydrology chose 23 problems in 2019. What these lacked was the checker.

**In one sentence.** As far as 53 searches, six documents read in whole or in part and nine abstracts show on 17 December 2026, what is not found elsewhere is the combination: questions beyond mathematics and theoretical physics, including ones that need a laboratory, a campaign, a statute or a source text; each with two-sided answer criteria and a named checker with its cost; each admitted only after independent readers agree on test cases.

---

## 6. Fields without a checker

"Found" means found in this run. The searches were few; see section 7 before reading an absence as a fact about the world.

| Field folder | Blind test or benchmark found | Prize found | What is missing |
|---|---|---|---|
| cell | CASP, CAPRI, CAFA, CAGI, CACHE | Evolution 2.0 | Checkers cover structure, function, variants and binding. None found for open questions of mechanism or of ecology beyond forecasting |
| matter | Crystal structure blind test, SAMPL, D3R, Matbench Discovery; proof for theoretical physics | XPRIZE Quantum Applications | Nothing found for experimental physics, for synthesis or for measured material properties. These were not searched by name |
| body | FluSight, COVID-19 Forecast Hub, replication in cancer biology, CAGI | XPRIZE Healthspan, Longitude Prize | The clinical trial as a checker was not searched. The question lists (NCI, James Lind Alliance) name no checker |
| mind | Replication in psychology, one adversarial collaboration, Brain-Score | None | One pre-registered contest between two theories. No standing blind test of theories found |
| earth | CSEP, WeatherBench 2, WMO verification, NEON forecasting | XPRIZE Carbon Removal (closed) | Forecasting is well covered. The 23 hydrology problems have no checker. Nothing found for geology or climate attribution; not searched by name |
| code | SV-COMP, SAT Competition, SMT-COMP, VNN-COMP | Hutter Prize | The best-covered field. Checkers are programs and proofs |
| built | Sandia Fracture Challenge, PEER blind prediction contests | None | Two areas only: fracture and seismic response. The 14 NAE goals have no checker |
| society | M competitions, Fragile Families Challenge, forecasting sites | None | All found checkers score predictions. None found for causal or structural claims in economics. No list of open problems in economics found beyond Wikipedia's |
| past | Vesuvius Challenge review team | Vesuvius Challenge; Indus script prize | One working checker, for one corpus. The Indus prize has no stated procedure. Nothing else found for history, archaeology or linguistics |
| law | COLIEE (known answers), FantasySCOTUS (predicting rulings) | None | **No blind test, no benchmark and no prize found for open questions of law.** The only checker of an open legal question found is a court |

**Fields where nothing of all three kinds was found:** law, for open questions as such. **Fields with one checker or one prize only:** past (history, archaeology, linguistics) and mind (theory testing). **Fields with checkers for prediction but none found for explanation:** society, earth, body.

---

## 7. Limits of this search

**Searched by name, nothing returned.** These may exist; the search did not confirm them, so they are not in the tables.

- The CASC theorem-prover competition and the TPTP library.
- DREAM Challenges (biomedicine).
- A Hilbert-style list for neuroscience ("23 problems in systems neuroscience") and a list of 23 mathematical challenges from DARPA.
- The Michelson Prize.
- The Algonauts challenge; the Many Labs replications.
- Details of DARPA's SCORE programme. Only its existence as a programme on the reproducibility of social science was confirmed: https://repository.essex.ac.uk/42891/1/SCOREreproducibility.fullmanuscript.pdf (search).
- Blind radiocarbon comparisons between laboratories.
- The AIAA Drag Prediction Workshop; blind contests on the E-Defense shaking table.
- NIST AM-Bench. It was named in one summary as a benchmark for additive manufacturing; no detail was found.
- The Open Catalyst challenge.
- A curated list of open legal questions, such as a law review's list of current circuit splits.
- A current count of James Lind Alliance partnerships; the size and year of the Convergent Research gap map.
- A written rule from Cell Press on "Outstanding Questions" boxes.

**Never searched,** because the allowance ran out: the prize rules of the Clay Mathematics Institute for its physics-related problems; Kaggle and similar hosts; trial registration as a checker in medicine; blind challenges in astronomy and cosmology; particle physics; chemistry reaction prediction; linguistics shared tasks; a fresh count for the Erdős Problems site.

**What rests on one weak source.**

- The Atlas's size and fields (four cards, theoretical high-energy physics) rest on one critical essay, known through two search summaries.
- The critique's argument rests on the same two summaries. The essay was not opened.
- The "3 to 5 Outstanding Questions" figure rests on a consultancy blog.
- The Convergent gap map was found only at a prototype address.

**Work notes.** Queries, downloads and extracted text are in `questions/fleet/librarian/` (`notes.md`, and `scratch/` for the files).
