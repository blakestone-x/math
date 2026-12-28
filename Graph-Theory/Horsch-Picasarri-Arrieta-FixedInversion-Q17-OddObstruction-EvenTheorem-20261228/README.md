# Fixed-size inversions: affirmative Question 17 and complete even-size branch

[Hörsch–Picasarri-Arrieta MFCS2026 Question 17](https://drops.dagstuhl.de/storage/00lipics/lipics-vol386-mfcs2026/html/LIPIcs.MFCS.2026.52/LIPIcs.MFCS.2026.52.html), latest full [arXiv:2604.22584v3 Question 8.1](https://arxiv.org/html/2604.22584v3) asks if an additional obstruction occurs with n≥p+2. **Yes**: a 6-vertex tournament (k=2,p=3) and an infinite explicit family. Every fixed odd-p inversion preserves each vertex's outdegree parity, incompatible with the degree sum required by a k-arc-strong target in this family. No k-obstruction exists because every underlying cut has size≥2k+1.

The companion shows **no even-p counterexample** for simple directed graphs allowing digons, under n≥p+2 and underlying 2k-edge connectivity, removing the order threshold n≥2k+2. Uses an elementary GF(2) clique span, classical Jackson digon-preserving orientation theorem and a parity-adjusting directed triangle in a regular core. Source prior simulation (Bang-Jensen et al.) and classical orientation tools credited; only source threshold removal is claimed distinct.

[Odd-size full existential proof](Odd-Obstruction.md) · [Even-size theorem](Even-Theorem.md) · [Independent audit 1](Audit-1.md) · [Independent audit 2](Audit-2.md) · [Director audit](Audit-Director.md). No full odd-order classification, no multigraph parallel-arc extension, no external peer review. Priority provisional.

## Complete uniform inapproximability conjecture

[Full Conjecture 19 / arXiv v3 Conjecture 8.3](Uniform-APX-Hardness.md): a single positive approximation-hardness gap works for all fixed p≥3,k≥1 under P≠NP, even on 2k-edge-connected oriented graphs. Large p via bounded-degree vertex-cover batching; finite smaller p via source Theorems 5.3 and 5.9, constants uniform in k. [Cold audit 1](APX-Audit-1.md) · [Cold audit 2](APX-Audit-2.md) · [Director audit](APX-Director-Audit.md). No new small-p claim, no optimal hardness constant, priority provisional.
