# Possible-color frequency bounds for the N17 five-deficit C7 extension

This supplement starts with the [34 necessary diameter-anchor profiles](../c7-five-deficit-extension-filter/README.md) and keeps **26 profiles on 15 words**. It uses both the seven common-distance frequencies and the diameter upper count for an Erdős–Pach #132 counterexample of order 17. It is not a pure-core obstruction and makes no assertion that a remaining profile is realizable.

Use the same candidate slots, core enclosures and exact necessary compatibility graph as the diameter-anchor filter. At each prospective pair record the set of permitted labels rather than just whether that set is empty. The pair's actual physical label, if realized, is always included. Labels from a slot to the two diameter anchors are the prescribed ones, not an interval superset. Thus ambiguous labels are counted as possibilities; they are never assumed to occur.

A candidate with two forced diameter edges to the core is discarded. If it were a physical point \(X\), it would be strictly extreme, like the seven diameter-cycle vertices, and so insert into their convex circular order. For a diameter \(XY\) to a core vertex, the five edges of the cycle path after deleting \(Y\) are disjoint from \(XY\) and cross it properly. The six path vertices therefore alternate between its two sides and divide 3+3. After inserting \(X\), this determines \(Y\) uniquely in the convex order. A second core neighbor at distance one is impossible.

During a clique branch let \(R\) denote the slots already selected, \(S\) the current set of candidate slots, and \(k=10-|R|\) the number still required. For any common color \(c\), let \(f(c)\) be the number of core-core, selected-core and selected-selected pairs that permit \(c\). This is an upper bound, possibly attained by inconsistent choices, for the pairs of that color before selecting the remaining slots. For \(i\in S\) let \(u_i(c)\) bound its \(c\)-pairs to the core and \(R\), and let \(d_i(c)\) count its possible \(c\)-neighbors among \(S\). If a completion exists, its final \(c\)-pair count is at most
\[
 f(c)+\tfrac12
 \sum_{\text{top }k\text{ scores over }i\in S}
 \left(2u_i(c)+\min\{k-1,d_i(c)\}\right).
\]
The second term counts each possible pair between future slots twice before division, even if other pairs compete for its color. A bound below 18 for any common color rules out that branch. At a full ten-slot selection it suffices for our **necessary** filter that all individual upper counts reach 18; no simultaneous realizability is claimed.

For diameter pairs keep the opposite inequality: count only pairs whose permitted set is the singleton diameter. With \(k\) slots left, add the \(k\) smallest possible counts of forced diameter edges back to the core and \(R\), omitting all remaining slot-slot pairs. This is a lower bound for total diameters. If it exceeds 10, the branch is impossible. Branching and coloring otherwise stay unchanged, and exhausting the work cap never produces a rejection.

## Replay

The standalone Python 3 checker verifies the exact 34-row input digest and visits 9,812 boxes at a cap of 800 boxes/depth 36 per row. It excludes eight profiles and keeps 26 on 15 words, with optional-gap counts \(1,11,5,9\) in gaps 2 through 5. The improvement includes the increased bounded interval effort as well as the additional extension checks. Pass --profiles to print the canonical exact list.
