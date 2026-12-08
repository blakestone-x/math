# Rank 22: ambient pentagon transfer for all 3-edge-connected seeds

**Theorem.** Let a connected simple 3-edge-connected cubic seed have exact girth five. After any once-per-link marking by subdivisions that produces a rank-22 unit graph, the resulting graph admits an acyclic matching of ten edges. The theorem does not require cyclic four-edge connectivity and does not bound the ordinary order separately.

A pentagon is induced and has distinct exterior neighbors: a repeated neighbor would give a shorter cycle on the shorter pentagon arc. The exterior induced by deleting the pentagon is connected, because each of its components would require three or more of the five spokes. For a marked pair covered by the [clean pentagon transfer](../rank-eighteen-ordinary-twenty-girth-five.md), that earlier theorem applies with a connected, not necessarily bridgeless, exterior. It gains one edge from a replacement at fictitious rank 20. It covers two marked pentagon edges, or a marked pentagon edge and a marked spoke at either endpoint or the opposite corner. The remaining masks have at most one internal mark and obey those three spoke restrictions when it exists. There are 52 labeled masks.

## A replacement that preserves bridgelessness

Use five ordinary exterior ports, including the marked spokes inside the module. Delete the pentagon and replace it by one link between two distinct ports and by a new cubic vertex joined to the three other ports. Choose the paired ports so there is no existing direct edge between them in the ordinary exterior, and so the paired link bypasses every exterior bridge.

If there is no exterior bridge, such a nonedge exists: an exterior port has degree at most two there, out of four possible port neighbors. Otherwise cut the exterior along all bridges and form the tree of bridge blocks. Any bridge partitions the ports with at least two on each side, since restoring the pentagon makes a cut of size one plus the number of spokes on that side. Each leaf consequently has at least two ports, and a tree with three or more leaves would need at least six ports. Thus the bridge-block tree is a path. Take the ports in opposite leaf blocks. At least four different pairs are available. At most one can be joined by an exterior edge, since each such edge crosses any fixed bridge's cut of the exterior and that cut has only one edge. A chosen nonedge bypasses every exterior bridge. Each new link has an alternate path through the original connected exterior and, for a star link, another star link. The old nonbridges remain nonbridges; subdividing the links preserves this property and simplicity.

Put the same number of degree-two units on the four new links as were removed locally by the replacement, allowing more than one unit on the same link. The whole replacement has four fewer vertices and loses two in ordinary cycle rank: locally ten links on the pentagon and its spokes become four links, with no change to the unit count. Hence the fictitious rank (vertices minus ordinary cycle rank plus two) drops by two. The full [rank-20 unit matching input](../rank-twenty-exact-max.md) supplies nine edges before requiring any normalization of its subdivision lengths.

## Exact local-to-global comparison

A local profile records the set X of ports already matched in the exterior, the disjoint set Y of ports consumed by the local matching, and the local connectivity partition on selected ports. It also records the maximum number of local matching edges, excluding the edges that match X in the exterior. The local endpoint-induced graph including X must be a forest. The exterior forest for a fixed global witness induces a partition of those same selected ports. Two forests glued at common labeled vertices form a forest precisely when the bipartite incidence multigraph on their components, with one edge per common vertex (including parallel edges), is a forest. This follows by contracting each component on both sides in the separated incidence description, or from the cycle-rank identity. When the lift keeps X fixed but uses fewer ports from Y, the exterior can lose vertices and edges. Its new partition refines the restriction of the old one. Therefore a pair certified for that restricted old partition is also safe for the actual exterior.

For every residual pentagon mask and every choice of paired ports (ten choices), the checker selects one of two explicit allocations for its s removed units: all s on the paired link, or s−1 there and one on the first remaining port's star edge. It verifies that every forest-compatible exterior partition and replacement state lifts to an original pentagon state with at least one extra local edge. Independent audits reproduce each exact local profile by enumerating endpoint sets, detecting literal induced forests by adjacency counts and flood-fill, and testing perfect matchability by leaf stripping. The checker also cross-checks every used compatibility query by incidence graph traversal versus union-find.

The 520 successful rows contain 4,198,800 compatible ambient cells. Forty rows use the second allocation. The verifier audits 52 original local profiles and 90 distinct trial replacement profiles. Each successful row has exact minimum gain one. These are finite local comparisons, not counts of cubic seeds.

```sh
node check.cjs > actual.txt
head -n -1 actual.txt | cmp rows.ndjson -
tail -1 actual.txt
```

Canonical row SHA-256: `e312c7862f15182cb6e8e82ee351f95cae810c86a4bb5e697b089da6bc61b265`.
