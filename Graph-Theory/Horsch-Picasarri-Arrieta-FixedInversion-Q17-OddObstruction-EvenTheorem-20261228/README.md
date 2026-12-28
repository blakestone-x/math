# Fixed-size inversions: affirmative Question 17 and complete even-size branch

[Hörsch–Picasarri-Arrieta MFCS2026 Question 17](https://drops.dagstuhl.de/storage/00lipics/lipics-vol386-mfcs2026/html/LIPIcs.MFCS.2026.52/LIPIcs.MFCS.2026.52.html), latest full [arXiv:2604.22584v3 Question 8.1](https://arxiv.org/html/2604.22584v3) asks if an additional obstruction occurs with n≥p+2. **Yes**: a 6-vertex tournament (k=2,p=3) and an infinite explicit family. Every fixed odd-p inversion preserves each vertex's outdegree parity, incompatible with the degree sum required by a k-arc-strong target in this family. No k-obstruction exists because every underlying cut has size≥2k+1.

The companion shows **no even-p counterexample** for simple directed graphs allowing digons, under n≥p+2 and underlying 2k-edge connectivity, removing the order threshold n≥2k+2. Uses an elementary GF(2) clique span, classical Jackson digon-preserving orientation theorem and a parity-adjusting directed triangle in a regular core. Source prior simulation (Bang-Jensen et al.) and classical orientation tools credited; only source threshold removal is claimed distinct.

[Odd-size full existential proof](Odd-Obstruction.md) · [Even-size theorem](Even-Theorem.md) · [Independent audit 1](Audit-1.md) · [Independent audit 2](Audit-2.md) · [Director audit](Audit-Director.md). No full odd-order classification, no multigraph parallel-arc extension, no external peer review. Priority provisional.

## Complete uniform inapproximability conjecture

[Full Conjecture 19 / arXiv v3 Conjecture 8.3](Uniform-APX-Hardness.md): a single positive approximation-hardness gap works for all fixed p≥3,k≥1 under P≠NP, even on 2k-edge-connected oriented graphs. Large p via bounded-degree vertex-cover batching; finite smaller p via source Theorems 5.3 and 5.9, constants uniform in k. [Cold audit 1](APX-Audit-1.md) · [Cold audit 2](APX-Audit-2.md) · [Director audit](APX-Director-Audit.md). No new small-p claim, no optimal hardness constant, priority provisional.

## Stronger exact tournament classification

[All-order odd p classification](Odd-Tournament-Classification.md), n≥p+2. At n=2k+1 all outdegree parities must equal k mod 2; at n=2k+2 precisely k+1 labels must have parity k+1; at n≥2k+3 every tournament can be made k-arc-strong. For smaller n impossible by degree. This gives a sharp threshold for tournaments wherever p permits the counterexample; non-tournament odd threshold remains open. Elementary matching-edge parity adjustment and classical clique span/triangle toggle. [Cold audit 1](Tournament-Audit-1.md) · [Cold audit 2](Tournament-Audit-2.md) · [Director](Tournament-Director-Audit.md).

**[Combined 7-page standalone manuscript](paper.pdf)** · [LaTeX](paper.tex) · [BibTeX](references.bib) · [SHA256SUMS](SHA256SUMS). Includes complete Conjecture19/8.3, Q17 both branches, and exact odd tournament classification. Compiled cleanly and all pages visually inspected, substantial AI assistance disclosed. No external review or formal verification claimed for the combined manuscript.

**Actual Lean proof of Q17 existential obstruction:** [literal tournament, cuts, and arbitrary inversion sequences](Lean-Odd-Obstruction/README.md). Independently root replayed all 41 declarations/82 axiom reports, full odd counterexample family. This is verification of the already stated result, not a new theorem; it does not formally verify the even branch, complete odd tournament characterization or APX-hardness proof.

**Extended actual odd/even Lean theorem:** [complete combined Q17 mathematical package](Lean-Complete-OddEven/README.md). Supersedes earlier odd obstruction-only verification as to formal coverage. Unconditional odd obstruction and even tournament theorem; full mixed directed graph even theorem conditional on explicit classical Jackson orientation premise, no new axiom. 144 declarations/288 audit reports in fresh independent replay. Odd all-order classification and APX-hardness still prose.
