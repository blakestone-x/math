# An evaluated quarter-power bound for rare planar distances

For a set of $n$ distinct points in the Euclidean plane, a positive distance is **rare** when it occurs on at most $n$ unordered pairs. All logarithms below have base two.

**Theorem.** For every integer $K\ge1$,
$$
n\ge 2^{1776}K^4\big(\log_2(32K)\big)^{20}
\quad\Longrightarrow\quad
\text{more than }K\text{ distances are rare}.
\tag{1}
$$

This makes the **same asymptotic order** as [batch 1640](../rare-distance-quarter-power-growth-1640/theorem.md) effective, not a larger exponent. It is complementary to the evaluated $2^{1296}K^{14}$ threshold in [batch 1651](../effective-rare-distance-biclique-transfer-1651/theorem.md); one may take the smaller of the two. At $K=1$, (1) requires $2^{1776}\cdot5^{20}$ points, **worse** than the separate sufficient condition $n\ge10^{182}$ of [batch 1603](../effective-six-longest-two-layers-1603/theorem.md). Nothing here settles the first Erdős–Pach question at every finite size, and no priority, formal verification or external review is asserted.

## Input and proof

[The evaluated biclique transfer, batch 1651 (2)–(3)](../effective-rare-distance-biclique-transfer-1651/theorem.md) is used in exactly the following form. Let $F_J$ consist of all pairs at the top $J$ distinct distances. Assume at most $n/128$ rare distances, $F_J$ defined and $16\le D\le J\le M$. If every biclique in $F_J$ with at least two vertices in each part has part-size product at most $2^{15}M^2$, then
$$
n\ge2^{1240}M^{20}/D^{16}\quad\Longrightarrow\quad e(F_J)<15Dn/16 .
\tag{2}
$$
The frozen source theorem for this input has SHA-256
`9393846909ffcceb73e0a2ab9706a5395a52d8745b77b40fc3f50fc8ba03706c`.

Here we evaluate the previously free parameter $M$ at the logarithmic scale. [The bipartite estimate](bicliques.md) proves that any two disjoint planar sets of sizes $a,b\ge2$ with at most $J$ different cross distances satisfy
$$
ab\le2^{66}J^2\big(\log_2(2J)\big)^2.
\tag{3}
$$
This is an explicit version of a consequence of [Mathialagan's Theorems 1.3 and 1.4](https://arxiv.org/pdf/1912.01883#page=2), not an improvement to their asymptotic order. We use the Elekes–Sharir motion lines in both orientations as in that work. A direct quadratic coefficient argument controls concentration even for very unbalanced part sizes. For [the rich-point bound](lines.md) we combine one polynomial partition with Kollár's multiplicity estimate on the exceptional lines, keeping track of the dependence on their number. No hidden constant from a point-line or distance theorem enters (3).

Take
$$
D=J=16K,\qquad M=2^{26}J\log_2(2J).
$$
If at most $K$ distances are rare, then $K\le n/128$ under (1), and the prefix exists (with $t$ positive distances, two centers give $n\le2t^2+2$). By (3) the product bound in (2) holds because $15+2\cdot26=67\ge66$. Also
$$
2^{1240}M^{20}/J^{16}
=2^{1760}J^4\big(\log_2(2J)\big)^{20}
=2^{1776}K^4\big(\log_2(32K)\big)^{20}.
$$
But at least $J-K=15J/16$ of the top distances are nonrare and each contributes more than $n$ edges, contrary to (2). This proves (1).

As a lower estimate, for integers $n\ge2$ with $x=n^{1/4}/(2^{444}(\log_2 n)^5)\ge1$, the number of rare distances is **greater than $x$**. Indeed take $K=\lfloor x\rfloor$ and use $32K\le n$. The implication is one-way; this inverse estimate deliberately weakens the logarithm.

**Reproduction.** Run `python3 verify.py` without optimization. The checker tests the coefficient dichotomy, ordered motion parametrization, exceptional line bounds, partition and incidence constants, dyadic summation and transfer exponents with exact arithmetic. It does not certify the cited geometric theorems or replace a proof audit.
