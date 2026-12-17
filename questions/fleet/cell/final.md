# Repaired and audited entries: molecules and cells

## CELL-01 · Biochemical function for the unassigned essential genes of syn3A

`kind: census` `reach: lab` `checker: L` `cost: weeks per gene, many labs`

**Question.** Of the protein-coding genes of the synthetic bacterium JCVI-syn3A that the 2019 metabolic reconstruction classes as essential or quasi-essential while leaving biochemical function unclear, which catalytic or binding activity does each gene product carry out?

**Counts as an answer.** The complete list: for each such gene, a named activity (substrate and product, or binding partner), measured by two methods of different principle that agree, plus loss or fall of that activity when the gene is deleted, depleted or disrupted, since most of these genes cannot be deleted outright. Partial: each gene so assigned, with both kinds of measurement, is progress. An empty list is not an answer. A gene later called dispensable stays on the list and must still be assigned.

**Checker.** Two laboratories report the same activity for the gene product by methods of different principle, each with a rate or dissociation constant, together with the deletion, depletion or disruption test; a curator records each assigned gene against the 2019 classification [1]. Weeks of bench work per gene, no new instrument.

**Known.** The 2019 reconstruction reports 30 genes of syn3A that are essential and have no known function, and states that this should drive a search for mechanisms beyond metabolism [1][2]. About a fifth of the genome's genes are of unclear function, the smallest share among syn3A, M. pneumoniae and E. coli, though published counts of that fifth differ [1][2]. Quasi-essential genes were those whose disrupted cells were outgrown in long competition experiments [1].

**Posed by.** The minimal-cell programme treats an essential gene with no assigned activity as an unfinished part of the cell [1]. Sharpened here: the list is fixed to the 2019 essential and quasi-essential genes of unclear function, and each item needs an activity by two methods plus a gene-level test.

**Why it matters.** Whole-cell simulation, and any claim that a genome is accounted for part by part, stops at these genes.

**Status.** Open as of 2026-12-17. Searched: "JCVI-syn3A essential genes unknown function 2026"; "minimal bacterial proteome complete functional characterization". Nearest result: a metabolite damage-and-repair study is reported to assign activities to some unknown-function genes of this organism, one of them JCVISYN3A_0400 as 5-formyl-THF cyclo-ligase; the paper, its date and whether those genes sit on the 2019 list are unconfirmed here.

**Sources.**
1. Breuer, M. et al. Essential metabolism for a minimal cell. eLife 8:e36842, 2019. https://elifesciences.org/articles/36842 (seen: search)
2. Thornburg, Z. et al. Toward the complete functional characterization of a minimal bacterial proteome. J. Phys. Chem. B 126(36):6820, 2022. https://pmc.ncbi.nlm.nih.gov/articles/PMC9483919/ (seen: search)

## CELL-04 · Zero-shot variant effects above 0.556 Spearman on ProteinGym

`kind: record` `reach: compute` `checker: P` `cost: GPU days, then minutes to score`

**Question.** What is the highest aggregated Spearman correlation on the 217 deep mutational scanning assays of the ProteinGym substitution benchmark reachable by a predictor that uses no measurement from the assay it is scored on?

**Counts as an answer.** The end of this record is a determination of the measurement-noise ceiling of the 217 assays, which the benchmark does not publish, together with a predictor scoring at or above that ceiling. Partial: per-variant scores for all 217 assays, posted with the code or weights behind them, that the aggregation script scores above 0.556, the highest value yet reported under it; a score above 0.556 but below a determined ceiling stays partial, however close. Above 0.518 but not above 0.556 is not progress. No credit for a flat mean, nor for labelled variants from the scored assay.

**Checker.** `proteingym/performance_DMS_benchmarks.py` from the benchmark repository, run on the claimant's score files for all 217 assays. It corrects for assays per protein family and for function group, so its number is not the arithmetic average across assays [1]. Minutes on a laptop once the scores exist.

**Known.** The official zero-shot substitution table, read today, lists 97 models, headed by AIDO Protein-RAG (16B) and VenusREM at 0.518, with ProSST (K=2048) third at 0.507 [1]. A preprint of 19 November 2026 reports VenusREM2, a ProSST ensemble with a retrieval harness, at 0.556 on the same aggregation, not on the official table [2].

**Posed by.** The benchmark was built to rank such predictors and keeps the table and the aggregation script for that purpose [1]. Sharpened here: the bar is the best reported score rather than the table's best, and scores must be posted for all 217 assays.

**Why it matters.** Clinical variant interpretation and protein engineering both lean on these models; the number says how far a predictor gets with no labels.

**Status.** Open as of 2026-12-17. Searched: "ProteinGym leaderboard best Spearman DMS substitutions 2026"; "zero-shot variant effect prediction state of the art Spearman". Read: the summary table and the repository README, and the preprint, all today [1][2]. Nearest result: 0.556, self-reported in that preprint [2].

**Sources.**
1. ProteinGym. Summary_performance_DMS_substitutions_Spearman.csv and README.md, OATML-Markslab, fetched 17 December 2026. https://raw.githubusercontent.com/OATML-Markslab/ProteinGym/main/benchmarks/DMS_zero_shot/substitutions/Spearman/Summary_performance_DMS_substitutions_Spearman.csv (seen: page)
2. Tan, Y., Tian, Q., Sun, G. et al. A general harness for protein foundation model fitness prediction. arXiv:2609.34654v2, 19 November 2026. https://storage.googleapis.com/arxiv-dataset/arxiv/arxiv/pdf/2609/2609.34654v2.pdf (seen: page)

## CELL-07 · An RNA that multiplies copies of itself

`kind: exists` `reach: lab` `checker: L` `cost: one lab, one to three years`

**Question.** Is there a single RNA sequence that, supplied only with nucleoside triphosphates or oligonucleotides no longer than a quarter of its length, a buffer and a salt, catalyses synthesis of full-length copies of itself and of its complement, so that full-length molecules of that sequence rise at least tenfold above the amount supplied at the start?

**Counts as an answer.** Yes: sequencing and gel quantification showing a tenfold rise in full-length molecules of the starting sequence, the pooled product's polymerase activity per unit of that sequence no lower than the input's, with no protein enzyme and no added primer-extension machinery, replicated by a second laboratory. Tenfold is more than three doublings, so it cannot come from one round of copying what was supplied. No: cannot be shown. Partial: a smaller rise, or a tenfold rise from supplied fragments longer than a quarter of the sequence.

**Checker.** Deep sequencing of the product pool and gel quantification of full-length product against the input amount, plus a polymerase assay on gel-purified full-length product, by a laboratory other than the claimant's. Standard molecular biology; months per attempt.

**Known.** A 2025 paper is reported to show a polymerase ribozyme that, from trinucleotide substrates, replicates both strands of a double-stranded RNA exponentially, including a fragment of the ribozyme itself; it was not read in this run [3]. QT45, a 45-nucleotide polymerase ribozyme from random pools, copies its complement at 94.1% per-nucleotide fidelity and makes a copy of itself, both at about 0.2% yield in 72 days [1]. The tC19Z work states that replicating an active polymerase ribozyme remains unsolved [2].

**Posed by.** The RNA-world literature poses self-replication as its central missing demonstration, and the fidelity paper states it is unsolved [1][2]. Sharpened here: the tenfold rise in full-length molecules, the limit on supplied fragments, and the activity-per-unit test.

**Why it matters.** Origin-of-life models assume a replicator of this kind; no chemistry has yet produced one.

**Status.** Open as of 2026-12-17. Searched: "polymerase ribozyme self-replication exponential amplification 2026"; "ribozyme copies itself yield Science 2026". Nearest result: the reported trinucleotide work, whose substrates sit inside this entry's quarter-length limit, replicates a fragment of the ribozyme rather than full-length copies of the whole active sequence [3].

**Sources.**
1. A small polymerase ribozyme that can synthesize itself and its complementary strand. Science, 2026. https://www.science.org/doi/10.1126/science.adt2760 (seen: search)
2. A polymerase ribozyme increases copying fidelity through pyrophosphate-mediated RNA repair. PNAS, 2026. https://www.pnas.org/doi/10.1073/pnas.2606892123 (seen: search)
3. Attwater, J. et al. Trinucleotide substrates (short title as reported). Nature Chemistry, 2025. doi:10.1038/s41557-025-01830-y (seen: search)

## CELL-10 · Both conformational states of an RNA, predicted blind

`kind: predict` `reach: compute` `checker: S` `cost: GPU days per target`

**Question.** In predictions deposited before the structures are public, is there a method that models an RNA with two experimentally determined conformational states, the two states differing from each other at TM-score below 0.75, so that each state is matched by a submitted model at TM-score above 0.75?

**Counts as an answer.** Yes: two deposited models, one matching each released reference state above 0.75, on an RNA target whose two reference states differ from each other below 0.75. No: cannot be shown. Partial: one state above 0.75 and the other between 0.45 and 0.75, on such a target. No credit for a protein or hybrid target, nor for a pair of reference states that match each other above 0.75, since one model would then answer for both.

**Checker.** The custodian of the withheld structures, a CASP-style assessment, computes TM-score for the deposited models against both released references and between the two references. Minutes to score; it needs a blind round or a timestamped deposit before release.

**Known.** The CASP16 ensemble experiment found at least one group above TM-score 0.75 for both reference states on five targets, but three RNA targets and several oligomeric RNA states stayed below it, no multi-conformational RNA case was predicted successfully, and no group modelled the interfaces of both states well [1]. CASP added the ensemble category for this purpose [2]. A later round has since run, with mean RNA scores near 0.62 and no two-state RNA target reported; its official results were not read in this run.

**Posed by.** The CASP16 ensemble assessors name multi-state RNA as the category with no successes [1]. Sharpened here: the 0.75 line is required of the two reference states as well, and the yes side is restricted to RNA.

**Why it matters.** Riboswitches and ribozymes work by switching between states; a single predicted structure cannot describe them.

**Status.** Open as of 2026-12-17. Searched: "CASP16 alternative conformational states RNA TM-score 0.75"; "multi-state RNA structure prediction blind assessment 2026". Nearest result: the CASP16 ensemble assessment, in which no multi-conformational RNA target was predicted successfully [1]; the later round's own results are unread here.

**Sources.**
1. Modeling alternative conformational states in CASP16. bioRxiv 2025.09.02.673835, 2025. https://pmc.ncbi.nlm.nih.gov/articles/PMC12901538/ (seen: search)
2. New prediction categories in CASP15. Proteins, 2023. https://www.ncbi.nlm.nih.gov/pmc/articles/PMC10713864/ (seen: search)

## CELL-12 · Restoring wild-type growth to the 57-codon Escherichia coli

`kind: exists` `reach: lab` `checker: L` `cost: one lab, one to three years`

**Question.** Is there a strain descended from Syn57, still without every annotated occurrence of its seven reassigned codons, whose doubling time in 2xYT medium is at most 28% above that of its parent measured in the same experiment?

**Counts as an answer.** Yes: growth curves in 2xYT for the strain and its parent side by side giving an increase of at most 28%, plus sequencing showing none of the seven codons at any annotated coding position, reproduced by a second laboratory from the deposited strain. The 28% is the smallest penalty the Syn57 paper reports for an earlier recoding effort; Syn57 itself doubles in 4.60 hours against its parent's 1.14, a 303% increase [1]. No: cannot be shown. Partial: any descendant whose 2xYT increase is under 303% with the same codon check, including one inside 28% that no second laboratory repeated.

**Checker.** Side-by-side growth curves in 2xYT and whole-genome sequencing of the deposited strain, scored by a script that counts occurrences of the seven codons in annotated coding sequences. Days of work for a laboratory that holds the strain.

**Known.** Syn57 is a 4-million-base-pair synthetic E. coli genome with more than 101,000 codon changes, from which all annotated occurrences of seven codons were removed; it is published as Science 390(6771):eady4368 [1][3]. The paper reports 4.60 hours doubling against 1.14 hours for the parent in 2xYT, and cites penalties of 73-153% for Syn61 delta 3 and 28% for a 2016 recoding effort [1]. A 2026 study used multi-omics-guided evolution to reduce recoding defects [2].

**Posed by.** The Syn57 authors and the recoding-limits study both name the fitness cost of recoding as the obstacle to using the freed codons [1][2]. Sharpened here: the bound comes from the smallest penalty that paper reports, and the parent is measured in the same experiment.

**Why it matters.** Freed codons are the route to multi-site non-canonical amino acids, and a fourfold growth cost blocks their use.

**Status.** Open as of 2026-12-17. Searched: "Syn57 doubling time wild type MDS42 recoded genome"; "probing the limits of genetic recoding multi-omics evolution 2026". Nearest result: evolution experiments that reduce recoding defects, with no strain reported at parent growth rates [2].

**Sources.**
1. Robertson, W.E., Rehm, F.B.H. et al. Escherichia coli with a 57-codon genetic code. bioRxiv 2025.05.02.651837, 2025; published as Science 390(6771):eady4368. https://www.biorxiv.org/content/10.1101/2025.05.02.651837.full.pdf (seen: search)
2. Probing the limits of genetic recoding using multi-omics-guided evolution. Nature Communications, 2026. https://www.nature.com/articles/s41467-026-74300-9 (seen: search)
3. MRC Laboratory of Molecular Biology. Syn57 represents a new chapter in the genetic code of life. 2025. https://mrclmb.ac.uk/?p=11438 (seen: search)
