# Exact line-graph adjacency signature maximum at cyclomatic number 31

**Theorem.** Among all finite connected simple graphs of cyclomatic number $31$, the maximum of the adjacency signature of the line graph is **16**. This verifies the rank-31 case of Paone–Paone Conjecture 5.4, not the full conjecture.

## Upper bound

Apply the [cubic expansion and bridge separator](forest-bounds.tex) as in the [rank-29 odd-step proof](rank-twenty-nine-exact-max.md). If the expansion has a bridge, the two sides have positive ranks $a,b$ with $a+b=31$, so one is even and one is odd. By the established upper bounds at smaller ranks, including the new [rank-30 theorem](rank-thirty-exact-max.md), the signatures on those two sides are bounded by $\lceil a/2\rceil$ and $\lceil b/2\rceil$, summing to 16. The bridge separator gives the same upper bound for the original graph.

Otherwise work in the simple bridgeless compressed unit graph of minimum degree two and maximum degree three, with $1+O/2+R=31$, where $O$ is the number of ordinary cubic vertices and $R$ the number of degree-two units. It is sufficient to find fourteen acyclic matching edges: the cubic-expansion forest inequality then gives $s(L(G))\le31-1-14=16$.

- If $O=0$, the unit graph is a 30-cycle. Pair 28 consecutive vertices, whose induced graph is a path.
- If $R=0$, the cubic graph has 60 vertices and 90 edges, so the [Fürst–Rautenbach acyclic-matching bound](https://arxiv.org/abs/1710.10076) supplies at least fifteen matching edges, more than needed.
- In the mixed case, a unit removable by shortcutting while preserving simplicity reduces the represented cubic-expansion rank by one, though it preserves the ordinary cyclomatic number of the unit graph itself. The resulting simple bridgeless unit graph represents rank 30, and the constructive proof there gives fourteen acyclic matching edges. To restore the unit, if the shortcut was unmatched keep the same matching (the shortcut edge is removed in the induced graph). If it was matched, use one original endpoint and the restored unit instead, omitting the other original endpoint; this only adds a leaf to a subforest.
- If no unit is removable, the [same odd-step chain analysis](rank-twenty-seven-exact-max.md) excludes returning chains and an isolated triple bundle; some doubled bundle has one direct link and one single-unit link. Apply the [certified doubled-bundle replacement](rank-nineteen-exact-max.md#bridge-free-cubic-expansions-and-the-rank-19-unit-witness), choosing its local form by adjacency of the exterior endpoints. It drops the rank to 29. The [rank-29 constructive bound](rank-twenty-nine-exact-max.md) provides thirteen acyclic matching edges, and the local lift gains one.

This exhausts the compressed cases and proves the upper bound.

## Attainment

Take the fifteen-module amplifier (a pentagon followed by fifteen linked square–pentagon modules). It has 140 vertices and 170 edges, giving cyclomatic number $170-140+1=31$. Its line graph has inertia $(93,0,77)$, giving signature 16. Two exact programs construct the graph separately and certify the inertia, one by rational congruence and one by computing the exact characteristic polynomial and applying sign-variation root counts to its real roots.

```sh
cd rank31-witness
python3 verify_rank31_witness.py
python3 verify_rank31_witness_charpoly.py
```

The [rational](rank31-witness/rational.txt) and [polynomial](rank31-witness/polynomial.txt) receipts agree. The coefficient stream has SHA-256 `9944a57bdf4dab99eb05acdb5eb8e55a649a92bd7e9ecd83284ddb984a9e07c8`.
