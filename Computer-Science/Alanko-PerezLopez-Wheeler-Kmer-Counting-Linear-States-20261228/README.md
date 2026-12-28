# Linear reachable states and faster exact k-mer counting in deterministic Wheeler graphs

For a deterministic Wheeler graph with n≥2 vertices, the subset automaton starting from all original vertices has at most 3n−3 nonempty reachable states. Use gap sets of ordered intervals: any two disjoint or nested, by comparing words of different lengths via their suffixes. Exact all-walk k-mer counts are given by powering a linear-size labeled transition-count matrix. O(n²) construction and O(n^{log₂7} log(k+1)) arithmetic, or cubic naive, improves [CPM2026 Theorem 10](https://drops.dagstuhl.de/storage/00lipics/lipics-vol369-cpm2026/html/LIPIcs.CPM.2026.3/LIPIcs.CPM.2026.3.html)'s quartic dependence. Not optimality or bit-complexity O(log k).

[Gagie, Manzini and Sirén 2017](https://pmc.ncbi.nlm.nih.gov/articles/PMC5727778/) already prove all-state initial interval path coherence. [Bille et al. 2026](https://arxiv.org/abs/2607.01007) and earlier single-start Wheeler NFA determinization are prior, not claimed new. This all-start factor language need not itself be Wheeler, and we construct an ordinary partial DFA. No general nondeterministic claim.

[Proof](Proof.md) · [Mandatory priority and factor-language caution](Priority-Editorial.md) · [Probability cold audit](Audit-Probability.md) · [Director cold audit](Audit-Director.md). Two independent internal audits. Historical priority provisional.


**[Actual Lean 4 finite theorem](Lean/README.md):** exact 3n−3 state bound, labeled endpoint intervals, gap laminarity, distinct word cardinality and natural matrix-power counts, endpoint subsets, shared integer recurrence. Fresh independent replay 85 declarations and 170 standard-or-fewer reports; arithmetic complexity prose.
