# Open questions: molecules and cells

## CELL-01 · Biochemical function for the unassigned essential genes of syn3A

`kind: census` `reach: lab` `checker: L` `cost: weeks per gene, many labs`

**Question.** Of the 62 protein-coding genes of the synthetic bacterium JCVI-syn3A that the 2019 annotation classes as essential or quasi-essential while leaving their biochemical function unclear, which catalytic or binding activity does each gene product carry out?

**Counts as an answer.** The complete list: for each of the 62 genes, a named activity (substrate and product, or binding partner) measured on the purified product or in situ, together with loss of that activity in a strain lacking the gene. Partial: each gene so assigned, with both measurements, is progress. Reclassifying a gene as dispensable under the 2019 growth conditions does not remove it from the list; it must still be assigned.

**Checker.** Two independent laboratories each report the named activity with a rate or dissociation constant, and the complementation test. Peer review plus one replication per gene. Cost: weeks of bench work per gene, no new instrument.

**Known.** The 2019 annotation of syn3A found about 91 of 452 protein-coding genes with unclear function: 30 essential, 32 quasi-essential, 29 dispensable [1]. A 2022 survey of the same proteome still lists gene 0604, needed for normal division, as functionally unknown [2]. Structure-based prediction has proposed functions for many, without assay confirmation [2].

**Posed by.** The minimal-cell programme itself states that a cell cannot be said to be built until every essential part is accounted for [1][2]. Sharpened here: the count is fixed to the 62 essential and quasi-essential unclear genes, and each item needs an activity plus a complementation test.

**Why it matters.** Whole-cell simulation, and any claim that a genome is understood part by part, stops at these genes.

**Status.** Open as of 2026-12-17. Searched: "JCVI-syn3A essential genes unknown function 2026"; "minimal bacterial proteome complete functional characterization". Nearest result: structure-based function predictions for most unknowns, unconfirmed at the bench [2].

**Sources.**
1. Breuer, M. et al. Essential metabolism for a minimal cell. eLife 8:e36842, 2019. https://elifesciences.org/articles/36842 (seen: search)
2. Thornburg, Z. et al. Toward the complete functional characterization of a minimal bacterial proteome. J. Phys. Chem. B 126(36):6820, 2022. https://pmc.ncbi.nlm.nih.gov/articles/PMC9483919/ (seen: search)

## CELL-02 · A whole-cell model of syn3A that predicts knockout growth blind

`kind: predict` `reach: lab` `checker: L` `cost: one lab-year plus compute`

**Question.** Is there a simulation of JCVI-syn3A whose parameters are fixed and published before the measurements, which predicts the doubling time of single-gene deletion strains for at least 50 of the 452 protein-coding genes with a median absolute error at most half that of the predictor "every deletion strain doubles at the wild-type rate"?

**Counts as an answer.** Yes: a deposited, timestamped prediction file covering the 50 or more genes, followed by growth-curve measurements that give the model at most half the naive predictor's median absolute error on the same genes, with non-viable deletions scored by a rule stated in the prediction file. No: cannot be shown. Partial: the same comparison met on 20 to 49 genes, or met on 50 genes with parameters refitted after the measurements.

**Checker.** Compare the timestamped prediction file with growth curves in the medium named in it; the two median absolute errors are computed by a short script on the deposited numbers. One laboratory builds the deletion strains and measures; cost is a lab-year and routine culture work.

**Known.** The kinetic whole-cell model of syn3A reproduces the measured wild-type growth rate, with parameters drawn from single-molecule data and databases [1]. A 2025 extension simulates the full cell cycle in four dimensions and matches measured replication-origin ratios [2]. Neither reports blind doubling-time predictions for deletion strains.

**Posed by.** The whole-cell modelling programme states that the test of such a model is prediction of phenotype from genotype [1][2]. Sharpened here: the gene count, the naive comparator, and the requirement that predictions be deposited before the measurements.

**Why it matters.** It is the first test that separates a fitted simulation of one cell from a model that predicts what an unbuilt strain will do.

**Status.** Open as of 2026-12-17. Searched: "whole-cell model JCVI-syn3A predicts growth gene knockout"; "minimal cell simulation knockout doubling time prediction". Nearest result: a 4D whole-cell simulation of the cell cycle, with no deletion-strain predictions [2].

**Sources.**
1. Thornburg, Z. et al. Fundamental behaviors emerge from simulations of a living minimal cell. Cell 185(2):345, 2022. https://www.cell.com/cell/fulltext/S0092-8674(21)01488-4 (seen: search)
2. Bringing the genetically minimal cell to life on a computer in 4D. bioRxiv 2025.06.10.658899, 2025. https://www.biorxiv.org/content/10.1101/2025.06.10.658899v1.full (seen: search)

## CELL-03 · The human genome below 538,155,679 bytes

`kind: record` `reach: compute` `checker: P` `cost: hours on one machine, 30 GB RAM`

**Question.** What is the smallest size, in bytes, to which the 3,117,292,120 DNA symbols of the human assembly T2T-CHM13 v2.0 can be compressed losslessly and without any external reference sequence, under the rules of the cobilab/HumanGenome benchmark?

**Counts as an answer.** The end of this record is a proof of a lower bound matching the best size; none is expected. Partial: any reference-free compressor whose output on that exact sequence is smaller than 538,155,679 bytes and which decompresses to a bit-identical file, with a replication script. No partial credit for a smaller size obtained with a reference genome, a different assembly, or lossy handling of ambiguity codes.

**Checker.** Run the claimant's replication script on the published chm13v2.0 FASTA, then decompress and compare checksums with the source file, as the benchmark repository does for every listed entry. One machine, hours of CPU and up to about 30 GB of RAM.

**Known.** The benchmark's leading entry is JARVIS3 at 538,155,679 bytes, 1.381 bits per symbol, against a 2-bit baseline of about 779 million bytes; the second JARVIS3 run took 641 minutes and 13.7 GB; GeCo3 reaches 1.425 bits per symbol [1]. A 2026 genomic language model reports 1.47 bits per base on the same assembly [2].

**Posed by.** The benchmark repository poses the question in its title and maintains the ranking [1]. Sharpened here: the byte target, the reference-free rule, and the checksum test are stated as the condition for partial progress.

**Why it matters.** The compressed size is a measure of how much structure in a human genome any model has captured, checkable in hours.

**Status.** Open as of 2026-12-17. Searched: "DNA sequence compression benchmark bits per base human genome 2026"; "JARVIS3 T2T CHM13 compression". Nearest result: the repository's own table, headed by 1.381 bits per symbol [1].

**Sources.**
1. cobilab/HumanGenome. How compressible is a human genome sequence? Benchmark table for T2T-CHM13 v2.0. https://raw.githubusercontent.com/cobilab/HumanGenome/master/README.md (seen: page)
2. DNA compression with genomic language models: tokenization, benchmarking, and an information-content map. bioRxiv 2026.06.10.731316, 2026. https://www.biorxiv.org/content/10.64898/2026.06.10.731316v1 (seen: search)

## CELL-04 · Zero-shot variant effects above 0.518 Spearman on ProteinGym

`kind: record` `reach: compute` `checker: P` `cost: GPU days, then minutes to score`

**Question.** What is the highest aggregated Spearman correlation attainable on the 217 deep mutational scanning assays of the ProteinGym substitution benchmark by a predictor that sees no measurement from the assay it is scored on?

**Counts as an answer.** The end of this record is a determination of the ceiling set by the assays' own measurement noise, which the benchmark does not yet publish. Partial: any entry accepted into the official leaderboard with an aggregated Spearman above 0.518, scored by the benchmark's own aggregation script. No partial credit for a flat average over assays, nor for a score obtained with any labelled variant from the scored assay.

**Checker.** `proteingym/performance_DMS_benchmarks.py` in the benchmark repository, run on the claimant's per-variant scores for all 217 assays; it corrects for assays per protein family and for function group, so a flat mean does not count. Minutes on a laptop once the scores exist.

**Known.** The official zero-shot substitution table, 97 models, is headed by VenusREM and AIDO Protein-RAG (16B), both at 0.518; ProSST follows at 0.507 [1]. Two 2026 preprints report 0.551 and 0.556 under the same aggregation, not yet listed on the official table [2].

**Posed by.** The benchmark was built to rank such predictors and keeps the leaderboard and the aggregation script for that purpose [1]. Sharpened here: the current official number, the exclusion of flat averaging, and the statement of what would end the record.

**Why it matters.** Clinical variant interpretation and protein engineering both draw on these models; the number says how far an unlabelled predictor gets.

**Status.** Open as of 2026-12-17. Searched: "ProteinGym leaderboard best Spearman DMS substitutions 2026"; "zero-shot variant effect prediction state of the art Spearman". Nearest result: the official summary table fetched today, best value 0.518 [1].

**Sources.**
1. ProteinGym. Summary_performance_DMS_substitutions_Spearman.csv and README, OATML-Markslab. https://raw.githubusercontent.com/OATML-Markslab/ProteinGym/main/benchmarks/DMS_zero_shot/substitutions/Spearman/Summary_performance_DMS_substitutions_Spearman.csv (seen: page)
2. A general harness for protein foundation model fitness prediction. arXiv:2609.34654, 2026. https://arxiv.org/pdf/2609.34654 (seen: search)

## CELL-05 · Beating a linear baseline on unseen gene perturbations

`kind: predict` `reach: compute` `checker: P` `cost: GPU days`

**Question.** On the Perturb-seq datasets and the held-out gene splits used by Ahlmann-Eltze and colleagues, is there a model that predicts the transcriptome change caused by perturbing a gene absent from its training set, scoring above both their mean predictor and their linear predictor on every one of their datasets under the metric reported in that paper?

**Counts as an answer.** Yes: predictions for the published splits, scored by the authors' released code, beating both baselines on every dataset in that paper. No: a proof or an agreed argument that no such model exists is not expected, so a no cannot be shown. Partial: beating both baselines on some but not all of the datasets, or on all of them under a different metric with the metric change stated and justified.

**Checker.** The authors' public analysis code and data splits, rerun on the claimant's predictions, plus the same run on the two baselines. A scoring script on public data; GPU time to train, minutes to score.

**Known.** Five foundation models and two other deep models failed to beat the mean or linear predictor on unseen genes in Nature Methods in 2025 [1]. An October 2025 preprint argues that under calibrated metrics most of those models do beat the mean, control and linear baselines, placing the disagreement on the metric rather than the models [2].

**Posed by.** Ahlmann-Eltze, Huber and Anders pose it as the test their baselines were built for [1], and the 2025 preprint disputes the verdict [2]. Sharpened here: the splits, the datasets and the metric are pinned to the published paper, and "every dataset" is required.

**Why it matters.** Perturbation prediction is the stated purpose of several cell foundation models and of screens designed from their output.

**Status.** Open as of 2026-12-17. Searched: "deep learning gene perturbation prediction linear baseline unseen genes"; "Perturb-seq benchmark foundation model outperform mean baseline 2026". Nearest result: a preprint claiming the baselines are beaten once metrics are calibrated, contested and not yet peer reviewed [2].

**Sources.**
1. Ahlmann-Eltze, C., Huber, W., Anders, S. Deep-learning-based gene perturbation effect prediction does not yet outperform simple linear baselines. Nature Methods, 2025. https://www.nature.com/articles/s41592-025-02772-6 (seen: search)
2. Deep learning-based genetic perturbation models do not underperform baselines under calibrated evaluation. bioRxiv 2025.10.20.683304, 2025. https://www.biorxiv.org/content/10.1101/2025.10.20.683304v1.full.pdf (seen: search)

## CELL-06 · A cell-free system that sustains its own protein supply

`kind: exists` `reach: lab` `checker: L` `cost: one lab, one to two years`

**Question.** Is there a reconstituted cell-free transcription-translation reaction that, held in a chemostat or serial dilution at a fixed dilution rate, synthesises all 36 non-ribosomal proteins of the PURE system fast enough that each stays at or above its starting concentration for at least ten volume turnovers?

**Counts as an answer.** Yes: quantification of all 36 proteins, by mass spectrometry or labelled gel, at the start and after ten turnovers, each at or above its starting level, with translation activity maintained. No: cannot be shown. Partial: the same demonstration for a named subset, with the number of proteins and the turnovers reached both reported; ribosomal proteins and ribosomal RNA stay outside this question.

**Checker.** Absolute quantification of the 36 proteins before and after, plus a reporter translation assay on the final reaction, repeated by a second laboratory from the same published recipe. Standard proteomics and gel work; reagents are commercial.

**Known.** All 36 non-ribosomal PURE proteins have been synthesised individually, and simultaneously in one reaction, and the purified products reconstitute a working PURE system [1]. The authors state that synthesis capacity remains about one order of magnitude below the threshold for non-degenerative self-regeneration [1]. Earlier chemostat work sustained up to 7 proteins [2].

**Posed by.** The PURE self-regeneration programme names sustained regeneration of all non-ribosomal proteins as its next step and the tenfold capacity gap as the obstacle [1][2]. Sharpened here: the chemostat condition, the ten turnovers, and the exclusion of ribosome components.

**Why it matters.** A reaction that replaces its own catalysts is the step between a one-shot cell-free extract and a synthetic cell that divides.

**Status.** Open as of 2026-12-17. Searched: "PURE system self-regeneration 36 proteins 2026"; "cell-free sustained self-regeneration chemostat PURE". Nearest result: all 36 proteins made in one reaction, with capacity still tenfold short of self-regeneration [1].

**Sources.**
1. PURE makes PURE: reconstitution of the PURE cell-free system from self-synthesized proteins. Nature Communications, 2026. https://www.nature.com/articles/s41467-026-73337-0 (seen: search)
2. Towards self-regeneration: exploring the limits of protein synthesis in the PURE cell-free transcription-translation system. bioRxiv 2024.04.03.587879, 2024. https://www.biorxiv.org/content/10.1101/2024.04.03.587879v1.full (seen: search)

## CELL-07 · An RNA that multiplies copies of itself

`kind: exists` `reach: lab` `checker: L` `cost: one lab, one to three years`

**Question.** Is there a single RNA sequence that, given only nucleoside triphosphates or short oligonucleotides, a buffer and a salt, catalyses synthesis of full-length copies of itself and of its complement such that the number of catalytically active molecules of that sequence rises at least tenfold over the amount supplied at the start?

**Counts as an answer.** Yes: sequencing and activity assay showing at least a tenfold rise in active full-length molecules of the starting sequence, with no protein enzyme and no added primer-extension machinery, replicated by a second laboratory. No: cannot be shown. Partial: a lower fold rise, or a tenfold rise where the copies are assembled from supplied fragments longer than a quarter of the sequence.

**Checker.** Deep sequencing of the product pool plus a polymerase assay on gel-purified full-length product, compared with the input amount, by a laboratory other than the claimant's. Standard molecular biology; months per attempt.

**Known.** QT45, a 45-nucleotide polymerase ribozyme found in random pools, copies its complement at 94.1% per-nucleotide fidelity and makes a copy of itself, both at about 0.2% yield in 72 days [1]. Work on the larger tC19Z ribozyme raises copying accuracy by pyrophosphate-mediated repair and states that replicating an active polymerase ribozyme remains unsolved [2].

**Posed by.** The RNA-world literature poses self-replication as its central missing demonstration, and the tC19Z fidelity paper states it is unsolved [1][2]. Sharpened here: the tenfold rise in active molecules, the input restriction, and the fragment-length limit on partial credit.

**Why it matters.** Origin-of-life models assume a replicator of this kind; no chemistry has yet produced one.

**Status.** Open as of 2026-12-17. Searched: "polymerase ribozyme self-replication exponential amplification 2026"; "ribozyme copies itself yield Science 2026". Nearest result: QT45 self-copying at about 0.2% yield over 72 days, far short of net multiplication [1].

**Sources.**
1. A small polymerase ribozyme that can synthesize itself and its complementary strand. Science, 2026. https://www.science.org/doi/10.1126/science.adt2760 (seen: search)
2. A polymerase ribozyme increases copying fidelity through pyrophosphate-mediated RNA repair. PNAS, 2026. https://www.pnas.org/doi/10.1073/pnas.2606892123 (seen: search)

## CELL-08 · A designed enzyme at natural rates on a reaction nature lacks

`kind: exists` `reach: lab` `checker: L` `cost: one lab, about a year`

**Question.** Is there a protein whose backbone and active site were generated computationally rather than taken from a natural catalyst that reaches k_cat/K_M of at least 10^5 M^-1 s^-1 on a reaction for which no natural enzyme is known, after at most two rounds of laboratory evolution from the computational design?

**Counts as an answer.** Yes: steady-state kinetics on the purified protein giving k_cat/K_M at or above 10^5 M^-1 s^-1, the design and evolution history deposited, and the reaction stated with a search showing no natural enzyme for it; reproduced by a second laboratory on protein it expressed itself. No: cannot be shown. Partial: a new highest k_cat/K_M under the same conditions, or reaching 10^5 with more than two rounds of evolution.

**Checker.** Steady-state kinetics by the standard assay for the reaction, on protein purified by a laboratory other than the claimant's from the deposited sequence. Weeks of bench work; no special instrument.

**Known.** A 2026 review places natural enzymes at k_cat/K_M near 10^5 M^-1 s^-1 and says designs are now approaching that range [1]. A zero-shot designed bi-zinc phosphatase reaches up to about 1500 M^-1 s^-1 with rate enhancement near 3x10^13, and about 1 M^-1 s^-1 on the diester [2]. A metal-free Kemp eliminase needed two rounds of evolution [1].

**Posed by.** The de novo enzyme design literature states the gap to natural catalysts as its outstanding problem [1][2]. Sharpened here: the 10^5 figure taken from the review, the two-round limit, the new-to-nature condition, and independent expression.

**Why it matters.** Industrial biocatalysis and carbon-neutral chemistry wait on designed catalysts that work at the rates evolved ones do.

**Status.** Open as of 2026-12-17. Searched: "de novo designed enzyme kcat/KM natural enzymes gap 2026"; "zero-shot de novo metalloenzyme catalytic rate record". Nearest result: a designed bi-zinc phosphatase at about 1500 M^-1 s^-1, two orders below the target [2].

**Sources.**
1. De novo enzyme design: controlling structure to design function. Curr. Opin. Struct. Biol., 2026. https://www.sciencedirect.com/science/article/pii/S0959440X26000345 (seen: search)
2. Zero-shot de novo design of a metalloenzyme. Science, 2026. https://www.science.org/doi/10.1126/science.aej3009 (seen: search)

## CELL-09 · A template-free RNA enzyme modelled with its active site right

`kind: predict` `reach: compute` `checker: P` `cost: GPU days per target`

**Question.** In a prediction deposited before the experimental structure is public, is there a method that models a natural catalytic or ligand-binding RNA of at least 100 nucleotides, having no homologous experimental structure, to within 10 Angstrom all-atom RMSD while also placing the active-site and ligand contacts correctly?

**Counts as an answer.** Yes: a timestamped deposited model meeting both the 10 Angstrom RMSD bound and the contact criterion, assessed by the structure provider or a blind assessment, on a target whose homology search before deposition returned no experimental structure. No: cannot be shown. Partial: meeting the RMSD bound without the contacts, or meeting both on a target of 50 to 99 nucleotides.

**Checker.** The assessment's own superposition and contact scripts, run on the deposited model against the released coordinates, with the homology search recorded. Minutes to score once the structure is released; a CASP-style round or a pre-release deposit is required.

**Known.** In CASP16 the RNA enzyme target R1288 was one of two nucleic-acid-ligand failures: no model within 10 Angstrom RMSD placed the active site and ligand contacts correctly [1]. The assessors state that deep learning has not yet produced a marked rise in RNA prediction accuracy, and that success tracked template availability [1][2].

**Posed by.** The CASP16 nucleic-acid assessors name template-free RNA and its ligand pockets as the unsolved case [1], and the structure providers agree on functional relevance [2]. Sharpened here: the length bound, the 10 Angstrom figure taken from R1288, and the pre-release deposit rule.

**Why it matters.** RNA drug targets and ribozyme engineering both need pocket geometry, which sequence alone has not yet given.

**Status.** Open as of 2026-12-17. Searched: "CASP16 nucleic acid assessment RNA ligand unsolved targets"; "template-free RNA structure prediction active site accuracy 2026". Nearest result: R1288, where no submitted model got the active site right [1].

**Sources.**
1. Assessment of nucleic acid structure prediction in CASP16. bioRxiv 2025.05.06.652459, 2025. https://www.biorxiv.org/content/10.1101/2025.05.06.652459v2.full (seen: search)
2. Functional relevance of CASP16 nucleic acid predictions as evaluated by structure providers. Proteins, 2025. https://pmc.ncbi.nlm.nih.gov/articles/PMC12191101/ (seen: search)

## CELL-10 · Both conformational states of an RNA, predicted blind

`kind: predict` `reach: compute` `checker: P` `cost: GPU days per target`

**Question.** In a prediction deposited before the structures are public, is there a method that models an RNA known to adopt two distinct experimentally determined conformational states so that each state is matched by a submitted model at TM-score above 0.75?

**Counts as an answer.** Yes: two deposited models, one matching each reference state at TM-score above 0.75, on a multi-state RNA target of a blind assessment or deposited before release. No: cannot be shown. Partial: one state above 0.75 and the other between 0.45 and 0.75, or both states above 0.75 for a protein or protein-nucleic-acid target rather than an RNA.

**Checker.** The assessment's TM-score computation against both released reference structures, on the deposited model set. Minutes to score; requires a blind round or a timestamped pre-release deposit.

**Known.** The CASP16 ensemble experiment found at least one group reaching best TM-score above 0.75 for both reference states on five targets, but three RNA targets and several oligomeric RNA states stayed below 0.75, with no multi-conformational RNA case predicted successfully; no group modelled the interfaces of both states well [1]. Accuracy was lower than for single-state targets [1].

**Posed by.** The CASP16 ensemble assessors name multi-state RNA as the category with no successes [1], and the CASP organisers introduced the ensemble category for this purpose [2]. Sharpened here: the 0.75 threshold taken from that assessment, and the restriction of the yes side to RNA.

**Why it matters.** Riboswitches and ribozymes work by switching between states; a single predicted structure cannot describe them.

**Status.** Open as of 2026-12-17. Searched: "CASP16 alternative conformational states RNA TM-score 0.75"; "multi-state RNA structure prediction blind assessment 2026". Nearest result: the CASP16 ensemble assessment, where no multi-conformational RNA target was predicted successfully [1].

**Sources.**
1. Modeling alternative conformational states in CASP16. bioRxiv 2025.09.02.673835, 2025. https://pmc.ncbi.nlm.nih.gov/articles/PMC12901538/ (seen: search)
2. New prediction categories in CASP15. Proteins, 2023. https://www.ncbi.nlm.nih.gov/pmc/articles/PMC10713864/ (seen: search)

## CELL-11 · Experimental function for the y-ome of Escherichia coli K-12

`kind: census` `reach: lab` `checker: L` `cost: many labs, a decade`

**Question.** Which of the Escherichia coli K-12 MG1655 genes that the 2019 y-ome analysis placed in the set lacking experimental evidence of function, about 35% of the genome, have since been given a function supported by a direct experiment on the gene product or on a strain altered at that gene?

**Counts as an answer.** The complete list, each entry naming the gene, the assigned activity or process, and the experiment. Partial: each gene so assigned is progress, counted against the published y-ome membership list. Annotation transferred from a homolog, or inferred from expression correlation or a structure prediction alone, does not count as an entry; it may be listed separately as a proposal.

**Checker.** For each gene, a curator checks the cited paper against the y-ome membership list and records whether the experiment acts on the product or on an altered strain. Reading time per gene; the bench work is the expensive part.

**Known.** The y-ome was defined in 2019 as the roughly 35% of E. coli genes without experimental evidence of function, and a 2025 review repeats that about 35% remain wholly or partly uncharacterised [1]. A 2025 study of K-12 reports 95 genes, about 2%, with no annotation at all and 1403 of 4403, about 31.8%, annotated only by homology [2].

**Posed by.** The 2025 review on proteins of unknown function poses closing the y-ome as the field's standing task [1]; the y-ome itself was defined to make it countable. Sharpened here: the fixed membership list and the rule that homology or expression evidence does not close an entry.

**Why it matters.** E. coli is the reference organism for metabolic models and for strain engineering; a third of its genes carry no tested function.

**Status.** Open as of 2026-12-17. Searched: "y-ome E. coli genes unknown function 2026"; "hypothetical proteins Escherichia coli K-12 annotation fraction". Nearest result: a 2025 machine-learning annotation of K-12 hypothetical proteins, proposing rather than testing functions [2].

**Sources.**
1. Integrated approaches for discovery and functional annotation of proteins of unknown function. Trends Biochem. Sci., 2025. https://www.cell.com/trends/biochemical-sciences/fulltext/S0968-0004(25)00265-8 (seen: search)
2. Deciphering the proteome of Escherichia coli K-12: integrating transcriptomics and machine learning to annotate hypothetical proteins. Comput. Struct. Biotechnol. J., 2025. https://www.sciencedirect.com/science/article/pii/S2001037025003009 (seen: search)

## CELL-12 · Restoring wild-type growth to the 57-codon Escherichia coli

`kind: exists` `reach: lab` `checker: L` `cost: one lab, one to three years`

**Question.** Is there a strain descended from Syn57, keeping the removal of all annotated occurrences of its seven reassigned codons across the whole synthetic genome, whose doubling time in 2xYT medium is at most 1.37 hours, that is within 20% of the 1.14 hours reported for its parent MDS42?

**Counts as an answer.** Yes: growth curves in 2xYT giving a doubling time at or below 1.37 hours, plus whole-genome sequencing showing that none of the seven codons has returned at any annotated coding position, reproduced by a second laboratory from the deposited strain. No: cannot be shown. Partial: any doubling time below the 4.60 hours reported for Syn57 under the same codon-absence check.

**Checker.** Growth curves in 2xYT and whole-genome sequencing of the deposited strain, scored by a script that counts occurrences of the seven codons in annotated coding sequences. Days of work for a laboratory that has the strain.

**Known.** Syn57 is a 4-million-base-pair synthetic E. coli genome with over 100,000 codon changes, in which all annotated occurrences of seven codons were removed [1]. Reported doubling times are 4.60 plus or minus 0.31 hours for Syn57 against 1.14 plus or minus 0.03 hours for the parent in 2xYT, about fourfold slower [1]. A 2026 study used multi-omics-guided evolution to reduce recoding defects [2].

**Posed by.** The Syn57 authors and the recoding-limits study both name the fitness cost of recoding as the obstacle to using the freed codons [1][2]. Sharpened here: the 20% band around the published parent doubling time, the medium, and the sequencing check.

**Why it matters.** Freed codons are the route to multi-site non-canonical amino acids and virus-resistant hosts, and a fourfold growth cost blocks their use.

**Status.** Open as of 2026-12-17. Searched: "Syn57 doubling time wild type MDS42 recoded genome"; "probing the limits of genetic recoding multi-omics evolution 2026". Nearest result: evolution experiments reducing recoding defects, with no strain reported at parent growth rates [2].

**Sources.**
1. Escherichia coli with a 57-codon genetic code. bioRxiv 2025.05.02.651837, 2025. https://www.biorxiv.org/content/10.1101/2025.05.02.651837.full.pdf (seen: search)
2. Probing the limits of genetic recoding using multi-omics-guided evolution. Nature Communications, 2026. https://www.nature.com/articles/s41467-026-74300-9 (seen: search)

## CELL-13 · Picking the binders out of the Bits to Binders designs

`kind: predict` `reach: compute` `checker: P` `cost: GPU hours, then minutes to score`

**Question.** Using the 12,000 CD20-targeting 80-residue minibinder sequences of the Bits to Binders competition and their pooled proliferation-assay outcomes, is there a method that, trained without any of those outcomes, ranks the designs so that its top 1,200 contain at least 212 of the 707 scored hits, three times what random ordering gives?

**Counts as an answer.** Yes: a ranking of all 12,000 sequences, produced by a method whose training data excludes the competition outcomes, in which the top 1,200 hold 212 or more of the 707 hits. No: cannot be shown. Partial: a top-1,200 count between 106 and 211, that is between 1.5 and 3 times random. No partial credit for a ranking that used any of the released outcomes in fitting.

**Checker.** Count the hits among the claimant's top 1,200 against the competition's released sequence-outcome table, with a statement of the method's training data. Minutes on a laptop; the cost is the modelling.

**Known.** The competition collected 12,000 designs against human CD20 from many teams, with team hit rates from 0.6% to 38.4%, and reports 707 of 12,000 in the pooled proliferation assay as a likely upper bound [1]. Reported minibinder hit rates elsewhere span single digits to tens of percent and are not comparable across filters [2].

**Posed by.** The competition authors present the dataset as a resource for scoring design and prediction methods [1]. New here as a stated prediction task: the top-1,200 cut, the 212 threshold from three times random, and the no-outcome training rule are set in this entry.

**Why it matters.** Design pipelines spend most of their cost on synthesis; a ranking that triples the hit rate changes how many designs get made.

**Status.** Open as of 2026-12-17. Searched: "Bits to Binders 12000 CAR-T designs CD20 hit rate dataset"; "designed minibinder hit rate prediction benchmark 2026". Nearest result: the competition paper itself, which reports hit rates by team but no prediction benchmark [1].

**Sources.**
1. Validation and analysis of 12,000 AI-driven CAR-T designs in the Bits to Binders competition. Mol. Syst. Biol., 2026. https://link.springer.com/article/10.1038/s44320-026-00246-1 (seen: search)
2. Latent-X: an atom-level frontier model for de novo protein binder design. arXiv:2507.19375, 2025. https://arxiv.org/pdf/2507.19375 (seen: search)
