# Notes: molecules and cells

## (a) Existing lists, blind tests, benchmarks and prizes with written criteria

- **CASP (Critical Assessment of Structure Prediction)** — https://predictioncenter.org/casp16/ — biennial blind test; targets are withheld until structures are released. Scores by GDT_TS, lDDT, TM-score, interface measures. CASP16 added nucleic acids, protein-ligand pose and affinity, and conformational ensembles as separate categories, each with its own assessment paper. The nucleic-acid and ensemble assessments are the two that still report outright failures, so both became entries (CELL-09, CELL-10).
- **CASP16 nucleic acid assessment** — bioRxiv 2025.05.06.652459 — 1 DNA and 35 RNA monomers, 11 RNA multimers, 18 hybrids, 5 RNA-ligand targets. Checks RNA fold and ligand-pocket geometry. States that deep learning has not yet raised RNA accuracy markedly.
- **CASP16 ensemble assessment** — bioRxiv 2025.09.02.673835 — targets with two experimentally determined states; TM-score above 0.75 against each reference is its success line. No multi-conformational RNA case succeeded.
- **CASP16 protein-ligand assessment** — https://pmc.ncbi.nlm.nih.gov/articles/PMC12750038/ — pharmaceutical pose and affinity prediction, scored against withheld crystal structures.
- **CAFA (Critical Assessment of Function Annotation)** — fifth round assessed in bioRxiv 2026.04.27.716980; the Kaggle round used a weighted F-measure (top entries about 0.57-0.58). Checks GO-term prediction against annotations that appear after submission. Looked at it; see (b) for why no entry.
- **CAGI (Critical Assessment of Genome Interpretation)** — blind variant-effect challenges with experimental or clinical ground truth held back by challenge providers. Not used; see (b).
- **ProteinGym** — https://github.com/OATML-Markslab/ProteinGym — 217 DMS substitution assays (~2.7M missense variants), 74 indel assays, plus clinical sets. Ships `proteingym/performance_DMS_benchmarks.py`, which aggregates with corrections for assays per family and for function group, so a flat mean is not the official number. Official best zero-shot aggregated Spearman today: 0.518 (VenusREM; AIDO Protein-RAG 16B), over 97 listed models. Became CELL-04.
- **cobilab/HumanGenome** — https://github.com/cobilab/HumanGenome — reference-free lossless compression of T2T-CHM13 v2.0 (3,117,292,120 symbols), ranked by compressed bytes with a replication script per entry. Current head: JARVIS3, 538,155,679 bytes, 1.381 bits per symbol. Became CELL-03. This is the cleanest `compute`/`P` checker I found in the field: an existing public ranking with per-entry reproduction scripts.
- **Ahlmann-Eltze et al. perturbation benchmark** — Nature Methods 2025, code and splits public — mean and linear baselines against seven deep models on Perturb-seq, unseen-gene splits. Became CELL-05; a calibration-based rebuttal (bioRxiv 2025.10.20.683304) keeps it live.
- **Bits to Binders competition** — Mol. Syst. Biol. 2026, doi 10.1038/s44320-026-00246-1 — 12,000 designed 80-residue CD20 minibinders from many teams, pooled proliferation assay, 707 hits, team hit rates 0.6% to 38.4%. Became CELL-13 as a ranking task.
- **Open Problems in Single-Cell Analysis** — community benchmark suite with scoring scripts for perturbation and multimodal tasks; overlaps CELL-05, not cited separately.
- **PURE system self-regeneration programme** — not a formal prize, but its own papers state a numeric target (synthesis capacity is about tenfold short of non-degenerative self-regeneration), which is what makes CELL-06 checkable.

## (b) Ideas dropped, and why

- **CAFA Fmax as a record entry** — dropped: the Kaggle leaderboard is frozen and not re-scorable by an outsider, and the published scores mix a Kaggle weighted F-measure with Fmax from different setups, so no single number could be stated with an origin.
- **CAGI variant-effect challenge entry** — dropped: the ground truth for each round is held by the challenge provider and not public, so a reader cannot check a claim between rounds. Fails "cheap to check".
- **"Can a designed binder pipeline hit 25% on five new targets"** — dropped: PXDesign already reports 17-82% nanomolar hit rates on six of seven targets, so the threshold may already be met; reported rates are not comparable across filtering and binding definitions. Replaced by CELL-13, which uses one fixed assay.
- **AlphaFold-style "is the protein folding problem solved"** — dropped: settled by definition disputes, not by a test.
- **Minimal genome size record (fewer than 473 genes)** — dropped: "gene" counts depend on annotation, and the growth condition changes the answer; could not be bounded in 60 words without a second question.
- **Predicting antibiotic resistance from genome sequence** — dropped: belongs more to a clinical or public-health field, and the public benchmarks disagree on label definitions.
- **Horizontal gene transfer rate in a named community** — dropped: no checker that another group could rerun.
- **Laboratory evolution: predicting which mutations fix in a replay of the long-term evolution experiment** — dropped for now: attractive and `compute`-attackable, but I could not confirm in this run that a pre-registered prediction format exists, and the held-out generations are not clean.
- **Ribosome assembly in vitro from purified parts at 37 C** — dropped: overlaps CELL-06 and the published state was unclear to me within the time.
- **Protein structure of a named "dark" family (e.g. DUF)** — dropped: predicted structures exist for nearly all of them, so the question collapses to function, which CELL-01 and CELL-11 already carry.
- **Genome-scale metabolic model predicting growth on unseen carbon sources** — dropped as a near-duplicate of CELL-02, which is the sharper version (deposited predictions, named naive comparator).
- **Whether a synthetic cell can divide without any protein from a natural cell** — dropped: "without any protein from a natural cell" could not be made checkable without a long definition.
- **Mirror-image (D-amino acid) life** — dropped: the interesting version sits close to the standard's harm exclusion, and the benign version (a mirror polymerase) is a narrower duplicate of CELL-07's logic.
- **scRNA-seq foundation model beating PCA on cell-type transfer** — dropped: close to CELL-05 and the public splits are contested in the same way.
- **Number of essential genes shared by all free-living bacteria** — dropped: the answer moves with the species list, which is a choice, not a measurement.

## Notes on sources

Two routes were available from this machine: raw.githubusercontent.com and the arXiv dataset bucket. CELL-03 and CELL-04 rest on files fetched from GitHub today and are marked `(seen: page)`. Everything else is `(seen: search)`: the numbers come from search summaries that quoted the papers, and a referee should re-open the primary papers for CELL-01 (the 62-gene count), CELL-08 (the 10^5 figure) and CELL-12 (the 1.14 and 4.60 hour doubling times) before admitting those entries.
