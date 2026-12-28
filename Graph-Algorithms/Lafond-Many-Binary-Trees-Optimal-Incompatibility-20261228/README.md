# Many binary phylogenetic trees: optimal deterministic incompatibility graph algorithm

For k fully binary rooted trees on the same n labeled leaves, all incompatibility edges between node occurrences can be enumerated in deterministic O(nk+d) time and space where d is the output edge count. Equivalent result for unrooted binary trees by rooting at a fixed taxon. This is the complete binary same-leaf-set subclass of [Lafond's WABI2026 many-tree question, §3.5](https://drops.dagstuhl.de/storage/00lipics/lipics-vol390-wabi2026/html/LIPIcs.WABI.2026.25/LIPIcs.WABI.2026.25.html). **General multifurcating or different-leaf-set many-tree problem remains open in this work.**

The proof combines reference-tree interval representations charged to actual crossing edges, deterministic suffix-array cluster deduplication, binary maximal-laminar charging of missing clusters, and output-sized contraction around common clusters. The source's pair algorithm, LCA preprocessing, fixed-leaf rooting and related Owen–Provan common-split preprocessing are credited. No probabilistic hashing. Standard integer word-RAM assumptions stated explicitly. Two independent internal cold audits and director reconstruction; novelty provisional, no external peer review/Lean claim.

[Complete proof](Proof.md) · [Independent audit 1](Audit-1.md) · [Director audit](Audit-Director.md). Second independent audit appended to the proof.

## Two substantial follow-ups

- [Fixed identical full arity q≥2](Fixed-Arity.md): exact optimal deterministic O_q(nk+d) extends beyond binary to all common fixed full arities, using subtree leaf counts modulo q−1. [Cold audit](Fixed-Arity-Audit.md); the second audit is appended. All trees must share arity and leaf set; unrestricted varying branching remains open.
- [Sharp random-tree incompatibility density](Random-Density.md): for the source's ideal fair independent-bit conditioned nonempty recursive splits, E D_n=(n/2)(log₂ n)^2+O(n log n), and same L¹ error. Fixed biased Patricia splits give entropy coefficient 1/(2H(p)H(q)) under n(log n)^2 scaling. [Independent audit 1](Random-Density-Audit-1.md) · [Independent audit 2](Random-Density-Audit-2.md). This answers the source §4.2 expected-density side question for its own ideal recursive law, not uniform tree shapes or biological simulation.
