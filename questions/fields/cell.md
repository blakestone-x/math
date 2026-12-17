# Molecules and cells

10 open questions, admitted under [the standard](../STANDARD.md). "Open" means: as far as the recorded searches found on the date given in each entry.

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

*Vetting.* Referee: revised; risk that an answer already exists judged low; audit search on 2026-12-17, "JCVI-syn3A essential genes of unknown function assigned biochemical activity 2026": unclear (Reported: a minimal-genome study of metabolite damage and repair links essential repair systems to several enzymes previously of unknown function and reports experimental validation for some, naming JCVISYN3A_0400 as carrying 5-formyl-THF cyclo-ligase activity; the search did not name that paper or its date, nor whether those genes sit on the 2019 essential or quasi-essential unclear-function list, so it may or may not be partial progress the entry omits. What would settle it: identifying that paper and checking its assigned genes against the 2019 classification, and whether each assignment has two methods of different principle plus a gene-level test. The search otherwise corroborates source [2] as reported, about 90 of 452 protein-coding genes unannotated and all 30 essential unclear-function genes examined, and found no 2026 work assigning these activities). Sources: the referee opened and confirmed 0 of 2. Wording: two blind readers agreed with the referee's key on 5 of 5 test cases.

## CELL-02 · A whole-cell model of syn3A that predicts knockout growth blind

`kind: predict` `reach: lab` `checker: L` `cost: one lab-year plus compute`

**Question.** Is there a simulation of JCVI-syn3A, its parameters fixed and published before the measurements, that predicts the doubling time of single-gene deletion strains for at least 50 of the 452 protein-coding genes with a median absolute error at most half that of the predictor "every deletion strain doubles at the wild-type rate"?

**Counts as an answer.** Yes: a deposited timestamped file naming 50 or more genes, a predicted doubling time in minutes for each, the growth medium, and one cap in minutes for non-viable strains; then growth curves; then a median absolute error over those genes at most half the naive predictor's, both predictors scored under that same cap. No: cannot be shown. Partial: the same comparison on 20 to 49 genes, or on 50 or more with parameters refitted after the measurements.

**Checker.** Compare the timestamped file with the growth curves in the medium it names; a short script computes the two median absolute errors from the deposited numbers under the file's own cap. One laboratory builds the deletion strains and measures: a lab-year of routine culture work.

**Known.** The kinetic whole-cell model of syn3A reproduces the measured wild-type growth rate, with parameters drawn from single-molecule data and databases [1]. A 2025 extension simulates the full cell cycle in four dimensions and matches measured replication-origin ratios [2]. Neither reports blind doubling-time predictions for deletion strains [1][2].

**Posed by.** The whole-cell modelling programme states that the test of such a model is prediction of phenotype from genotype [1][2]. Sharpened here: the gene count, the naive comparator, one cap for non-viable strains applied to both predictors, and deposition before measurement.

**Why it matters.** It separates a simulation fitted to one cell from a model that says what an unbuilt strain will do.

**Status.** Open as of 2026-12-17. Searched: "whole-cell model JCVI-syn3A predicts growth gene knockout"; "minimal cell simulation knockout doubling time prediction". Nearest result: a four-dimensional whole-cell simulation of the cell cycle, with no deletion-strain predictions [2].

**Sources.**
1. Thornburg, Z. et al. Fundamental behaviors emerge from simulations of a living minimal cell. Cell 185(2):345, 2022. https://www.cell.com/cell/fulltext/S0092-8674(21)01488-4 (seen: search)
2. Bringing the genetically minimal cell to life on a computer in 4D. bioRxiv 2025.06.10.658899, 2025. https://www.biorxiv.org/content/10.1101/2025.06.10.658899v1.full (seen: search)

*Vetting.* Referee: revised; risk that an answer already exists judged low; audit search on 2026-12-17, "whole-cell model minimal cell blind prediction deletion strain doubling time": nothing newer found. Sources: the referee opened and confirmed 0 of 2. Wording: two blind readers agreed with the referee's key on 5 of 5 test cases.

## CELL-03 · The human genome below 538,155,679 bytes

`kind: record` `reach: compute` `checker: P` `cost: hours on one machine, 30 GB RAM`

**Question.** What is the smallest compressed size, in bytes, of the 3,117,292,120-symbol ACGT-only file built from the T2T-CHM13 v2.0 assembly by the filter in the cobilab/HumanGenome replication scripts, with no external reference sequence?

**Counts as an answer.** The end of this record is a proof of a lower bound that meets the best size; none is expected. Partial: output on that exact file under 538,155,679 bytes that decompresses to a file `cmp` reports as identical, with a replication script of the benchmark's form. The size counted is every file needed to decompress, not the decompressor's source. No partial credit for a reference genome, another assembly, or an input file built by another filter.

**Checker.** Run the claimant's script: build the file from chm13v2.0.fa.gz with `seqtk seq -U` and `tr -d -c "ACGT"`, compress, decompress, and `cmp` the result against it, as Run56.sh does for the second-ranked run [2]. One machine, hours of CPU, up to about 30 GB of RAM.

**Known.** The benchmark ranks 56 runs on this file: JARVIS3 first at 538,155,679 bytes (1.381 bits per symbol), with no replication script listed; a second JARVIS3 run at 539,129,963 bytes, 641 minutes, 13.7 GB; GeCo3 best at 555,412,871 (1.425); bzip2 -9 at 752,793,986; a 2-bit baseline of 779,323,017 [1]. Every ranked run but the first carries a script [1][2].

**Posed by.** The benchmark repository asks the question in its title and keeps the ranking by lowest bytes, which it calls a Kolmogorov complexity approximation [1]. Sharpened here: the exact input file, the byte target, the reference-free rule and the `cmp` test.

**Why it matters.** The size measures how much structure in a human genome a model has captured, and anyone can check a claim in hours.

**Status.** Open as of 2026-12-17. Searched: "DNA sequence compression benchmark bits per base human genome 2026"; "JARVIS3 T2T CHM13 compression". Read: the benchmark's README.md and scripts/Run56.sh, fetched today [1][2]. Nearest result: nothing in the table below 538,155,679 bytes, and that entry has no script, so the best replicated size is 539,129,963 [1].

**Sources.**
1. cobilab/HumanGenome. How compressible is a human genome sequence? README.md, fetched 17 December 2026. https://raw.githubusercontent.com/cobilab/HumanGenome/master/README.md (seen: page)
2. cobilab/HumanGenome. scripts/Run56.sh, the replication script of the 539,129,963-byte JARVIS3 run, fetched 17 December 2026. https://raw.githubusercontent.com/cobilab/HumanGenome/master/scripts/Run56.sh (seen: page)

*Vetting.* Referee: revised; risk that an answer already exists judged medium; audit search on 2026-12-17, "human genome compression below 538155679 bytes T2T-CHM13 reference-free record": nothing newer found. Sources: the referee opened and confirmed 2 of 2. Wording: two blind readers agreed with the referee's key on 5 of 5 test cases.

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

*Vetting.* Referee: revised; risk that an answer already exists judged high; audit search on 2026-12-17, "ProteinGym zero-shot substitution leaderboard aggregated Spearman above 0.556": nothing newer found. Sources: the referee opened and confirmed 2 of 2. Wording: two blind readers agreed with the referee's key on 4 of 5 test cases; the entry was repaired once, and a third reader then agreed on 5 of 5.

## CELL-05 · Beating a linear baseline on unseen gene perturbations

`kind: predict` `reach: compute` `checker: P` `cost: GPU days`

**Question.** On the Perturb-seq data and held-out single-gene splits of Ahlmann-Eltze, Huber and Anders, is there a model that predicts the transcriptome change of perturbing a gene absent from its training data and scores above both their mean predictor and their linear predictor on every dataset of that paper, under its released scoring code?

**Counts as an answer.** Yes: predictions for the published splits, scored by that code with the metric the code computes, above both baselines on every dataset of the paper, with the same code rerun on the two baselines. No: cannot be shown, so the question stays open until a yes. Partial: above both baselines under that code on some but not all of the datasets. No credit for a score computed under another metric, another split, or a rewritten baseline.

**Checker.** The authors' public analysis code, data splits and baseline scripts, from the paper's repository and its archived copy, rerun on the claimant's predictions [1]. A scoring script on public data: GPU time to train, minutes to score.

**Known.** The paper reports that deep-learning-based predictions of gene perturbation effects do not yet outperform simple linear baselines, in Nature Methods in 2025 [1][2]. Its notebooks, per-method benchmark scripts and software environments are public, and the code is archived under a DOI [1].

**Posed by.** Ahlmann-Eltze, Huber and Anders pose it as the test their baselines were built for [2]. Sharpened here: the splits, the baselines and the scoring code are pinned to that paper's release, and every dataset in it must be beaten.

**Why it matters.** Perturbation prediction is the stated purpose of several cell foundation models and of the screens designed from their output.

**Status.** Open as of 2026-12-17. Searched: "deep learning gene perturbation prediction linear baseline unseen genes"; "Perturb-seq benchmark foundation model outperform mean baseline 2026". Read: the paper's code repository README today [1]. Nearest result: 2026 preprints report small gains on unseen-gene splits of single screens, not above both baselines on every dataset under this code.

**Sources.**
1. Code repository for the paper, README.md fetched 17 December 2026; it gives the citation, the Zenodo archive doi:10.5281/zenodo.14832393 and the contents of the benchmark folder. https://raw.githubusercontent.com/const-ae/linear_perturbation_prediction-Paper/main/README.md (seen: page)
2. Ahlmann-Eltze, C., Huber, W., Anders, S. Deep learning-based predictions of gene perturbation effects do not yet outperform simple linear baselines. Nature Methods, 2025. doi:10.1038/s41592-025-02772-6 (seen: search)

*Vetting.* Referee: revised; risk that an answer already exists judged medium; audit search on 2026-12-17, "model beats mean and linear baselines unseen gene Perturb-seq every dataset": nothing newer found. Sources: the referee opened and confirmed 1 of 2. Wording: two blind readers agreed with the referee's key on 5 of 5 test cases.

## CELL-06 · A cell-free system that sustains its own protein supply

`kind: exists` `reach: lab` `checker: L` `cost: one lab, one to two years`

**Question.** Is there a reconstituted cell-free transcription-translation reaction that, held in a chemostat or by serial dilution at a fixed dilution rate, makes all 36 non-ribosomal proteins of the PURE system fast enough that each stays at or above its starting concentration for at least ten volume turnovers?

**Counts as an answer.** Yes: absolute amounts of all 36 proteins at the start and after ten turnovers, each at or above its starting amount, with reporter yield per hour at the end at or above the yield at the start. Ten turnovers leave under 0.005% of the protein supplied at the start, so what is measured is protein the reaction made. No: cannot be shown. Partial: the same with fewer proteins or fewer turnovers, both counts reported. Ribosomal proteins and ribosomal RNA stay outside this question.

**Checker.** Absolute quantification of the 36 proteins before and after, by mass spectrometry or labelled gel, plus a reporter translation assay on the final reaction, repeated by a second laboratory from the published recipe. Standard proteomics and gel work; commercial reagents.

**Known.** All 36 non-ribosomal PURE proteins have been synthesised individually, and together in one reaction, and the purified products reconstitute a working PURE system [1]. The authors state that synthesis capacity remains about one order of magnitude below the threshold for non-degenerative self-regeneration [1]. Earlier chemostat work sustained up to 7 proteins [2].

**Posed by.** The PURE self-regeneration programme names sustained regeneration of all non-ribosomal proteins as its next step and the tenfold capacity gap as the obstacle [1][2]. Sharpened here: the chemostat condition, ten turnovers with the dilution arithmetic behind them, the end-point reporter yield, and the exclusion of ribosome components.

**Why it matters.** A reaction that replaces its own catalysts is the step between a one-shot cell-free extract and a synthetic cell that divides.

**Status.** Open as of 2026-12-17. Searched: "PURE system self-regeneration 36 proteins 2026"; "cell-free sustained self-regeneration chemostat PURE". Nearest result: all 36 proteins made in one reaction, with capacity still about tenfold short of self-regeneration [1].

**Sources.**
1. PURE makes PURE: reconstitution of the PURE cell-free system from self-synthesized proteins. Nature Communications, 2026. https://www.nature.com/articles/s41467-026-73337-0 (seen: search)
2. Towards self-regeneration: exploring the limits of protein synthesis in the PURE cell-free transcription-translation system. bioRxiv 2024.04.03.587879, 2024. https://www.biorxiv.org/content/10.1101/2024.04.03.587879v1.full (seen: search)

*Vetting.* Referee: revised; risk that an answer already exists judged low; audit search on 2026-12-17, "PURE system sustained self-regeneration all 36 proteins chemostat turnovers": nothing newer found. Sources: the referee opened and confirmed 0 of 2. Wording: two blind readers agreed with the referee's key on 5 of 5 test cases.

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

*Vetting.* Referee: revised; risk that an answer already exists judged medium; audit search on 2026-12-17, "ribozyme net amplification tenfold self-replication without protein enzyme 2026": a newer result was reported and the entry was updated (Reported: a Nature Chemistry 2025 paper on trinucleotide substrates (s41557-025-01830-y, Attwater and colleagues) achieved exponential replication of both plus and minus strands of double-stranded RNA, including a fragment of the polymerase ribozyme itself, using pH and freeze-thaw cycling. The entry's Known cites only QT45 and the tC19Z fidelity work and calls 0.2 percent yield the nearest result, so it understates how far net multiplication has reached; triplet substrates are well inside the quarter-length limit, and the gap left is full-length copies of the whole sequence rather than a fragment). Sources: the referee opened and confirmed 0 of 2. Wording: two blind readers agreed with the referee's key on 5 of 5 test cases.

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

*Vetting.* Referee: revised; risk that an answer already exists judged medium; audit search on 2026-12-17, "blind prediction two conformational states RNA TM-score 0.75 CASP17": unclear (Reported: CASP17 has run, and a Stanford and NVIDIA project page reports mean RNA TM-scores of about 0.62 for its post-CASP model against 0.49 for Protenix and 0.40 for AlphaFold 3, on a self-published page with no two-state target and no 0.75 figure; the entry's Known rests on CASP16 only. What would settle it: the official CASP17 results and ensemble-category assessment, showing whether CASP17 had an RNA target with two reference states below 0.75 of each other and how the submitted models scored against both). Sources: the referee opened and confirmed 0 of 2. Wording: two blind readers agreed with the referee's key on 5 of 5 test cases.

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

*Vetting.* Referee: revised; risk that an answer already exists judged medium; audit search on 2026-12-17, "Syn57 descendant evolved doubling time near parent recoded codons": nothing newer found. Sources: the referee opened and confirmed 0 of 3. Wording: two blind readers agreed with the referee's key on 4 of 5 test cases; the entry was repaired once, and a third reader then agreed on 5 of 5.

## CELL-13 · Picking the binders out of the Bits to Binders designs

`kind: predict` `reach: compute` `checker: P` `cost: GPU hours, then minutes to score`

**Question.** Using the 12,000 CD20-targeting 80-residue minibinder sequences of the Bits to Binders competition and its released outcome table, is there a method whose code and weights were public before that table appeared and whose ranking of the designs puts at least 212 of the 707 hits in its top 1,200, three times what random ordering gives?

**Counts as an answer.** Yes: a ranking of all 12,000 sequences by a method whose code and weights carry a public release date earlier than the outcome table's, holding 212 or more of the 707 hits in its top 1,200. No: cannot be shown. Partial: a top-1,200 count between 106 and 211, between 1.5 and 3 times random. No credit for a method first released after the table, nor for a ranking fitted on any of the released outcomes.

**Checker.** Count the hits among the claimant's top 1,200 against the competition's released sequence-outcome table, and compare the release dates of the method's code and weights with the table's. Minutes on a laptop; the cost is the modelling.

**Known.** The competition collected 12,000 designs against human CD20 from many teams, with team hit rates from 0.6% to 38.4%, and reports 707 of the 12,000 as hits in the pooled proliferation assay, which it treats as a likely upper bound [1]. A 2025 report gives minibinder hit rates of 10-64% for one design method, counting a hit as a design with measurable binding [2].

**Posed by.** The competition authors present the dataset as a resource for scoring design and prediction methods [1]. New here as a prediction task: the top-1,200 cut, the 212 threshold from three times random, and the release-date rule in place of a promise not to train on the outcomes.

**Why it matters.** Design pipelines spend most of their cost on synthesis; a ranking that triples the hit rate changes how many designs get made.

**Status.** Open as of 2026-12-17. Searched: "Bits to Binders 12000 CAR-T designs CD20 hit rate dataset"; "designed minibinder hit rate prediction benchmark 2026". Read: the 2025 minibinder report [2]. Nearest result: the competition paper itself, which reports hit rates by team and no prediction benchmark [1].

**Sources.**
1. Validation and analysis of 12,000 AI-driven CAR-T designs in the Bits to Binders competition. Mol. Syst. Biol., 2026. https://link.springer.com/article/10.1038/s44320-026-00246-1 (seen: search)
2. Latent Labs Team. Latent-X: an atom-level frontier model for de novo protein binder design. arXiv:2507.19375v1, 25 July 2025. https://storage.googleapis.com/arxiv-dataset/arxiv/arxiv/pdf/2507/2507.19375v1.pdf (seen: page)

*Vetting.* Referee: revised; risk that an answer already exists judged low; audit search on 2026-12-17, "Bits to Binders competition CD20 minibinder designs released sequence-outcome dataset prediction benchmark hits": nothing newer found. Sources: the referee opened and confirmed 1 of 2. Wording: two blind readers agreed with the referee's key on 5 of 5 test cases.
