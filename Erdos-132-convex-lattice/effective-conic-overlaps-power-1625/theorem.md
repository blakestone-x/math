# A quantitative upper bound for the longest distances using conic overlaps

Let $A$ consist of $n$ distinct points of the Euclidean plane. A positive distance is **rare** if it occurs on at most $n$ unordered pairs in $A$. Write $F_J$ for the graph of pairs at the $J$ largest distinct distances and $L=\log(2J)$.

**Theorem.** If at most $n/128$ distances are rare, then for $2\le J\le n^{1/12}$,
$$
e(F_J)\ll n L+n^{23/24}(J L)^{3/2}.
\tag{1}
$$
In particular, if $J\to\infty$ and $J=o(n^{1/12}/(\log n)^3)$ then $e(F_J)=o(Jn)$ and all but $o(J)$ of the $J$ largest distances are rare. For $2\le J\le n^{1/36}/\log n$, at most $O(\log(2J))$ of those distances are nonrare.

**Corollary.** Without any hypothesis on the number of rare distances, every set of $n$ distinct planar points has
$$
\Omega\left(\frac{n^{1/12}}{(\log n)^3}\right)
$$
rare distances.

The implicit constants are absolute but not evaluated. These are asymptotic claims, not a solution at every finite size, a formal proof, or a priority claim. The hypothesis on total rarity in (1) is significant: regular polygons can have order $Jn$ edges in the longest prefix.

[Dwij Mehta's Lean development](https://github.com/dwijm12/erdos-132/tree/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean) establishes divergence and supplies the sparse-anchor and long-arc methods. See also [Cinna Davis's power estimate](https://itsdavis.com/solved-conjectures/results/erdos-132-rare-distances/rate/). We use [normalized frames and the circle estimate of batch 1596](../effective-normalized-frames-and-ring-energy-1596/theorem.md), and the [protecting marks and direction bins of batch 1603](../effective-six-longest-two-layers-1603/layers.md). The additional ingredients are large common-neighbor blocks, a three-distance overlap test for congruence, and summation across rotation angles. We do not need a list of pinned lengths, a rigidity classification, a no-cross lemma, or any condition on the shortest distance.

## Proof

Suppose (1) fails along a sequence on which the ratio of the left side to the stated right side tends to infinity. The top $J$ distances exist: $t$ positive distances allow at most $2t^2+2$ sites by two-circle intersection. By [the geometric setup and degree bound](blocks.md#1-facing-strips), a protected interior subgraph $H$ of $F_J$ satisfies
$$
e(H)\ge e(F_J)-n-576J^4,\qquad \Delta(H)\le 2J^2.
$$
In particular $J\to\infty$. Put $D=e(H)/n$. Our assumptions imply
$$
D/L\to\infty,\qquad
\frac{D\,n^{1/24}}{(J L)^{3/2}}\to\infty.
\tag{2}
$$

The [common-neighbor block argument](blocks.md) furnishes a positive degree scale $d\ll JL$, a set $P$ of $m$ owners taken from at most $J$ strictly convex layers, and parameters $q,b\ge1$ with
$$
m\ge n/q,\qquad q\ll\frac{\sqrt{d J L}}D,\qquad b\ll\frac{(JL)^2}d .
\tag{3}
$$
Every owner $p$ has two distinct partners $u_p,v_p\in A\setminus\{p\}$ with $s_p=\max(|p-u_p|,|p-v_p|)$. All but at most $4J^2m$ ordered pairs of owners are declared usable. For any $p$ and any half-open interval of width $s_p$, at most $b$ owners $z$ satisfy
$$
(p,z)\text{ usable},\qquad s_z\ge s_p,\qquad |p-z|\text{ in the interval}.
$$
These are the only sparsity conditions needed; the owner triples may even be collinear.

By (3), $q\ll JL$, so $m/J^2\to\infty$. Put $T=576 b^2 q^3$. The crucial cancellation of the degree scale is
$$
Tq\ll \frac{(JL)^6}{D^4}=o(n^{1/6})
\tag{4}
$$
by (2). But the [conic-overlap and layered-frame argument](conics.md) proves that such owner data are impossible. This establishes (1).

Every nonrare distance contributes more than $n$ edges, so divide (1) by $n$ for the two prefix statements, noting that $J\le n^{1/36}/\log n$ makes the second term after division bounded. For the corollary one may suppose there are at most $n/128$ rare distances. Take $J=\lfloor c n^{1/12}/(\log n)^3\rfloor$ for a sufficiently small fixed $c>0$. Then $L/J=o(1)$ and $n^{-1/24}J^{1/2}L^{3/2}=O(\sqrt c)$, so (1) gives fewer than $J/2$ nonrare lengths in this prefix for all sufficiently large $n$.

**Reproduction.** Run `python3 verify.py` for exact finite checks of the selection, conic, rotation, and exponent calculations. They do not verify the complete proofs or the cited theorems.
