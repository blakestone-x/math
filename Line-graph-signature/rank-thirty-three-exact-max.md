# Exact line-graph adjacency signature maximum at cyclomatic number 33

**Theorem.** Among finite connected simple graphs with cyclomatic number 33, the maximum adjacency signature of the line graph is **17**. This establishes the rank-33 case of Paone–Paone Conjecture 5.4.

Apply the [cubic expansion and bridge separator](forest-bounds.tex), as in the [rank-31 proof](rank-thirty-one-exact-max.md). A bridge splits the expansion into positive ranks of opposite parity. The proven bounds at smaller ranks, including the [new rank-32 maximum](rank-thirty-two-exact-max.md), sum to 17 across the two bridge sides.

For a bridge-free expansion, compression leaves a simple connected bridgeless graph of degrees two and three with represented rank $1+O/2+R=33$. As before, it suffices to find fifteen acyclic matching edges, giving $s(L(G))\le33-1-15=17$.

- If $O=0$, the graph is a 32-cycle; pair thirty consecutive vertices.
- If $R=0$, the graph is cubic of order 64 and size 96, so [Fürst–Rautenbach](https://arxiv.org/abs/1710.10076) gives at least sixteen acyclic edges.
- Otherwise, if a degree-two unit can be shortcut while retaining simplicity, this drops its represented cubic-expansion rank to 32. The [rank-32 constructive matching result](rank-thirty-two-exact-max.md) supplies fifteen acyclic edges. If the shortcut was selected as a matching edge, restore the unit matched to one endpoint and omit the other; if not, maintain the existing selected endpoints and drop the shortcut adjacency. Either lift preserves the matching size and induced-forest condition.
- If every unit has a direct companion link between its two neighbors, the [certified odd-step chain analysis](rank-twenty-seven-exact-max.md) rules out returning chains and the isolated triple-bundle case. A direct-plus-one-unit doubled bundle takes the [rank-drop-two local replacement](rank-nineteen-exact-max.md#bridge-free-cubic-expansions-and-the-rank-19-unit-witness). The [rank-31 constructive fourteen-edge result](rank-thirty-one-exact-max.md) applies to the child; restoration gains one.

For attainment, use the sixteen-module amplifier: an initial pentagon followed by sixteen linked square–pentagon modules. It has 149 vertices and 181 edges, hence cyclomatic number 33. The line graph's inertia is $(99,0,82)$, giving signature 17. The [rational congruence](rank33-witness/verify_rank33_witness.py) and [independent exact polynomial](rank33-witness/verify_rank33_witness_charpoly.py) programs construct the graph separately and agree on these counts. Both [rational](rank33-witness/rational.txt) and [polynomial](rank33-witness/polynomial.txt) replay receipts are included. The coefficient stream has SHA-256 `d50ed112021e37a415f110e28e133de4e397df323ed37ca3637c47bb97fd2996`.
