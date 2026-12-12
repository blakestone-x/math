# An effective biclique transfer for rare planar distances

Let $A$ consist of $n$ distinct planar points. A positive distance is **rare** if it occurs on at most $n$ unordered pairs. Let $F_J$ be the graph consisting of the pairs at the $J$ largest distinct distances, when these exist.

**Theorem.** For every integer $K\ge1$,
$$
n\ge 2^{1296}K^{14}
\quad\Longrightarrow\quad
\text{more than }K\text{ distances are rare}.
\tag{1}
$$
The exponent here is for an **evaluated** bound. The [quarter-power theorem of batch 1640](../rare-distance-quarter-power-growth-1640/theorem.md) gives a stronger asymptotic exponent with unevaluated constants; the [six-distance theorem of batch 1603](../effective-six-longest-two-layers-1603/theorem.md) gives a smaller threshold for $K=1$. This is not a resolution for all finite sizes, a formal verification or a novelty claim.

We prove a transfer in which the only free geometric parameter is a bound on products of the two part sizes of bicliques.

**Biclique transfer.** Suppose at most $n/128$ distances are rare. Let $16\le D\le J\le M$ with $J$ an integer. Assume that whenever $U,V\subseteq A$ each have at least two points and every cross pair belongs to $F_J$,
$$
|U|\,|V|\le 2^{15}M^2.
\tag{2}
$$
If $F_J$ is defined, then
$$
n\ge 2^{1240}M^{20}/D^{16}
\quad\Longrightarrow\quad
e(F_J)<15Dn/16 .
\tag{3}
$$
In particular every set with at most $K$ rare distances and $n\ge 2^{1240}(16K)^4$ must contain a top-$16K$ biclique with both parts of size at least two and
$$
|U|\,|V|>2^{-109}n^{1/10}(16K)^{8/5}.
\tag{4}
$$
All cardinalities in (2) and (4) count points, not edges of a pruned graph.

[The elementary crossing estimate](occupancy.md#1-crossings) gives (2) with $M=J^{3/2}$. Taking $J=D=16K$ in (3) gives (1): more than $K$ rare distances is automatic if there are more than $n/128$, while otherwise at most $K$ rare distances would force $e(F_J)>15Jn/16$. The prefix exists since $t$ positive distances allow at most $2t^2+2$ points by fixing two centers and intersecting circles. For (4), use $D=J=16K$ and $M=(2^{-1240}nJ^{16})^{1/20}\ge J$ to force a violation of (2).

Using instead $M=O(J\log(2J))$ by [Mathialagan, Theorems 1.3–1.4](https://arxiv.org/pdf/1912.01883#page=2), as explained in [batch 1640, selection §1](../rare-distance-quarter-power-growth-1640/selection.md), allows $D=\max(16,2^{1240/16}M^{5/4}n^{-1/16})$ in (3) whenever this is at most $J$. No constant from those theorems is used in (1)–(4).

## Proof of the transfer

Suppose the numerical hypothesis of (3) holds but $e(F_J)\ge15Dn/16$. In particular $n\ge2^{1240}M^4$ and there are at most $n$ distance values including zero, since the nonrare positive values consume more than $n$ pairs each. Put
$$
R=2^{16}n^{3/4}.
$$
By [the occupancy proof](occupancy.md) every irreducible noncircular conic has at most $R$ sites. The union of all circles with more than $R$ sites has at most $2^{10}n^{11/12}$ sites.

Write $d_*$ for the shortest length in the top $J$ and $\mathscr D$ for the diameter. We have $d_*\ge\mathscr D/2$. Otherwise the $2J$ circles with those radii about the diameter endpoints would cover $A$ by the triangle inequality. They cover at most $2JR+2^{10}n^{11/12}<n$ sites by the preceding estimates and $n\ge2^{1240}J^4$.

[The selection argument](selection.md) produces $4\le d\le2^{38} M$, an integer $B\ge4$, a set $P$ of $m$ owners with $q=n/m$, and disjoint ordered triples in $A$ indexed by their first sites $p\in P$. They satisfy
$$
q\le 2^{36}\sqrt{dM}/D,\qquad
B\le 2^{21}M^2/d,\qquad
Bq^4\le 2^{203} M^5/D^4\le 2^{-107}n^{1/4}.
\tag{5}
$$
Indeed the exponent $203$ is $21+4\cdot36+38$. No nonzero quadratic or linear polynomial has more than $R$ zeros on $P$. In a fixed order of $P$, any one displacement occurs on at most $4B$ ordered pairs of index gap at least $2B+2$. For at least $m^2/2$ ordered pairs $(p,z)\in P^2$, the three distances from the triple of $p$ to $z$ have ranks spanning at most $2^{16}q\sqrt B$ in the ordered list of all realized distances, zero included. Record those ordered triples of distances.

[The evaluated frame bound](frames.md) shows that these conditions contradict one another. This proves (3).

## Dependencies and reproduction

The proof uses only the circle cap from [batch 1596, §2](../effective-normalized-frames-and-ring-energy-1596/theorem.md), the elementary bin and protected degree facts from [batch 1603, layers §1](../effective-six-longest-two-layers-1603/layers.md), and specified geometric arguments of [batch 1640](../rare-distance-quarter-power-growth-1640/theorem.md) with constants derived here. It does not use the asymptotic conclusion of batch 1640. The present proof gives a direct sweep for the hereditary bound, packs only active disk columns, and treats the required degree-two occupancy estimates by an explicit intersection calculation. These steps avoid importing unevaluated constants from halfspace incidence, low-crossing matching and algebraic-curve theorems.

For historical context, see [Mehta's Lean proof of divergence](https://github.com/dwijm12/erdos-132/tree/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean) and [Davis's rate argument](https://itsdavis.com/solved-conjectures/results/erdos-132-rare-distances/rate/).

**Reproduction.** Run `python3 verify.py` without optimization. The exact checks exercise the constant ledger, sweep, packing, algebraic elimination and frame exponents. They are finite diagnostics, not a verification of the entire analytic proof.
