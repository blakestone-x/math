# Many binary phylogenetic trees: optimal deterministic incompatibility graph algorithm

For k fully binary rooted trees on the same n labeled leaves, all incompatibility edges between node occurrences can be enumerated in deterministic O(nk+d) time and space where d is the output edge count. Equivalent result for unrooted binary trees by rooting at a fixed taxon. This is the complete binary same-leaf-set subclass of [Lafond's WABI2026 many-tree question, §3.5](https://drops.dagstuhl.de/storage/00lipics/lipics-vol390-wabi2026/html/LIPIcs.WABI.2026.25/LIPIcs.WABI.2026.25.html). **General multifurcating or different-leaf-set many-tree problem remains open in this work.**

The proof combines reference-tree interval representations charged to actual crossing edges, deterministic suffix-array cluster deduplication, binary maximal-laminar charging of missing clusters, and output-sized contraction around common clusters. The source's pair algorithm, LCA preprocessing, fixed-leaf rooting and related Owen–Provan common-split preprocessing are credited. No probabilistic hashing. Standard integer word-RAM assumptions stated explicitly. Two independent internal cold audits and director reconstruction; novelty provisional, no external peer review/Lean claim.

[Complete proof](Proof.md) · [Independent audit 1](Audit-1.md) · [Director audit](Audit-Director.md). Second independent audit appended to the proof.

## Two substantial follow-ups

- [Fixed identical full arity q≥2](Fixed-Arity.md): exact optimal deterministic O_q(nk+d) extends beyond binary to all common fixed full arities, using subtree leaf counts modulo q−1. [Cold audit](Fixed-Arity-Audit.md); the second audit is appended. All trees must share arity and leaf set; unrestricted varying branching remains open.
- [Sharp random-tree incompatibility density](Random-Density.md): for the source's ideal fair independent-bit conditioned nonempty recursive splits, E D_n=(n/2)(log₂ n)^2+O(n log n), and same L¹ error. Fixed biased Patricia splits give entropy coefficient 1/(2H(p)H(q)) under n(log n)^2 scaling. [Independent audit 1](Random-Density-Audit-1.md) · [Independent audit 2](Random-Density-Audit-2.md). This answers the source §4.2 expected-density side question for its own ideal recursive law, not uniform tree shapes or biological simulation.

## General branching barrier and broader stochastic phases

- [Height-two BMM conditional barrier](BMM-Barrier.md): exact transfer to Lafond's unrestricted tree question; O(nk+d) would imply quadratic Boolean matrix multiplication, a truly subcubic combinatorial algorithm contradicts the conventional combinatorial BMM conjecture. Balanced height-two class equivalent up to two BMM calls. Classical genomic conflict graph/BMM precedence Asano–Rosselló–Valiente and Bafna et al. credited. [Audit](BMM-Audit.md); no unconditional impossibility.
- [IID random split environments](Random-Environment.md): entropy law with Yule–Harding coefficient 2 and Aldous beta>−1. [Audit](Random-Environment-Audit.md); fixed split probabilities already in earlier proof.
- [Uniform PDA cladogram law](PDA-Expectation.md): E D_n~(2/√π)n^{3/2}log n, a different expectation scaling from Yule. [Audit](PDA-Audit.md). Classical clade enumeration credited; no typical-concentration or all beta≤−1 claim.

Each proof was independently internally audited twice and reconstructed by the director. Their priorities remain provisional. **[Complete standalone 11-page manuscript](manuscript.pdf)** · [LaTeX](manuscript.tex) · [SHA256SUMS](SHA256SUMS). Includes the fixed-arity algorithm, the BMM conditional barrier and all audited random density/entropy/PDA results. Two clean compile passes, all pages inspected.
