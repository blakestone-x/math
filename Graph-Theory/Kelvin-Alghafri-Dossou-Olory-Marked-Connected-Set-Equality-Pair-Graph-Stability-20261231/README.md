# Equality and stability for marked connected induced sets

The lower bound proposed in Alghafri–Dossou-Olory Conjecture 51 is already known. This manuscript addresses **when equality holds**, quantitative proximity to equality, and exact counting for bounded pair surplus, also with general hitting constraints.

Construct an auxiliary graph on the unmarked vertices: two vertices are adjacent exactly when deleting both preserves connectedness and all hitting constraints. The lower bound is attained if and only if this graph is a balanced disjoint union of paths. This permits exact polynomial-time recognition of equality without counting exponentially many subsets. A deficit of `delta` permits at most `2 delta` auxiliary-graph edge edits to reach this path forest. Bounded pair surplus gives an XP exact counting algorithm (not FPT).

The proof uses the new interval property of every removable set: after contracting its connected complement, classical st-ordering gives an order in which every contiguous interval is removable.

**Prior:** [Alghafri–Dossou-Olory](https://arxiv.org/abs/2612.00029v1), [TruReturing's exact Conjecture 51 proof record](https://the-omega-institute.github.io/trureturing-mdbook/Problems/alghafri-dossou-olory-2026-conjecture-51.html), [AFTD's bound and cardinality refinement](https://rainwangphy.github.io/aftd-platform/d/two_connected_marked_connected_set_balanced_gap_bound/), and [Gadagkar's pair-hitting bound](https://aixiv.online/abs/2612.03516) are explicitly credited. The global cut-vertex chain conjecture also has a separate claimed prior proof; it is not our result. Classical st-numbering is due to Lempel–Even–Cederbaum and Even–Tarjan.

The supplementary checker enumerates all labeled 2-connected graphs of orders 3–6, then all nonempty marked sets, testing the no-hitting specialization. Run with Node.js as `node checker.js`. It is an independent diagnostic of the proved criterion, not a substitute for the proof.
