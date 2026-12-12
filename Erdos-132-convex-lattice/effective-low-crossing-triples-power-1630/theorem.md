# A quantitative upper bound for the longest distances using low-crossing triples and conic overlaps

Let $A$ consist of $n$ distinct points of the Euclidean plane. A positive distance is **rare** if it occurs on at most $n$ unordered pairs in $A$. Write $F_J$ for the graph of pairs at the $J$ largest distinct distances and $L=\log(2J)$.

**Theorem.** If at most $n/128$ distances are rare, then for $2\le J\le n^{1/6}$,
$$
e(F_J)\ll n+n^{23/24}(J L)^{5/4}.
\tag{1}
$$
In particular, if $J\to\infty$ and $J=o(n^{1/6}/(\log n)^5)$ then $e(F_J)=o(Jn)$ and all but $o(J)$ of the $J$ largest distances are rare. For $2\le J\le n^{1/30}/\log n$, at most $O(1)$ of those distances are nonrare.

**Corollary.** Without any hypothesis on the number of rare distances, every set of $n$ distinct planar points has
$$
\Omega\left(\frac{n^{1/6}}{(\log n)^5}\right)
$$
rare distances.

The implicit constants are absolute but not evaluated. These are asymptotic claims, not a solution at every finite size, a formal proof, or a priority claim. The hypothesis on total rarity in (1) is significant: regular polygons can have order $Jn$ edges in the longest prefix.

[Dwij Mehta's Lean development](https://github.com/dwijm12/erdos-132/tree/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean) establishes divergence and supplies the sparse-anchor and long-arc methods. See also [Cinna Davis's power estimate](https://itsdavis.com/solved-conjectures/results/erdos-132-rare-distances/rate/). We use [normalized frames and the circle estimate of batch 1596](../effective-normalized-frames-and-ring-energy-1596/theorem.md), together with the standard extreme-layer observation. The additional ingredients are a local version of low-crossing matchings, a three-distance overlap test for congruence, and a circle count across rotation angles. We do not need a list of pinned lengths, a rigidity classification, a no-cross lemma, or any condition on the shortest distance.

## Proof

Suppose (1) fails along a sequence on which the ratio of the left side to the stated right side tends to infinity. The top $J$ distances exist: $t$ positive distances allow at most $2t^2+2$ sites by two-circle intersection. By [the hereditary bound](selection.md#1-a-hereditary-bound), $e(F_J)\ll nJL$ and hence $J\to\infty$. Put $D=e(F_J)/n$. Our assumptions imply
$$
D\to\infty,\qquad
\frac{D\,n^{1/24}}{(J L)^{5/4}}\to\infty.
\tag{2}
$$

By [the selection lemma](selection.md) there is a degree scale $2\le d\ll JL$ and a set $P$ of $m$ owners in at most $J$ strictly convex layers, with
$$
m\ge n/q,\qquad q\ll\frac{\sqrt{d J L}}D,\qquad
B\ll\frac{(JL)^2}d .
\tag{3}
$$
Here $q,B\ge1$. The owners come with disjoint ordered triples $(p,u_p,v_p)$ in $A$. For all but $O(mB)$ ordered pairs $(p,z)\in P^2$ the pair is called usable. For each test site $z\in P$, any disk centered at $z$ splits at most $O(\sqrt B)$ triples with $(p,z)$ usable. A disk splits a triple if it contains some but not all its sites.

There are $O(n)$ distances including zero: each nonrare distance consumes more than $n$ unordered pairs. Rank all these distinct values in increasing order. For a usable $(p,z)$ let $w(p,z)$ be the difference between the largest and smallest ranks of the three distances from the triple to $z$. At a fixed $z$ each unit of this difference means one disk, with radius between successive ranked values, splits the triple. Thus
$$
\sum_{\text{usable }(p,z)} w(p,z)\ll m n\sqrt B.
$$
We have $m/B\to\infty$ since $q\ll JL$, $B\ll (JL)^2$ and $n\ge J^6$. Hence at least $m^2/2$ ordered pairs are usable and have $w(p,z)\le C q\sqrt B$ for a sufficiently large absolute $C$, by Markov's inequality.

Record for each of these pairs the ordered vector
$$
(|p-z|,\ |u_p-z|,\ |v_p-z|).
$$
There are at most $O(n B q^2)$ possibilities: the first distance has $O(n)$ options, and the other two ranks are within $Cq\sqrt B$ of its rank. The support is therefore at most $Tm$ for some $T\ll B q^3$, $T\ge1$. By (3),
$$
Tq\ll B q^4\ll \frac{d(JL)^4}{D^4}\ll\frac{(JL)^5}{D^4}=o(n^{1/6})
$$
by (2). But the [three-distance frame obstruction](conics.md) proves that this much mass on this small a support is impossible. This proves (1).

Every nonrare distance contributes more than $n$ edges. Divide (1) by $n$ to obtain the prefix assertions, noting that $J\le n^{1/30}/\log n$ makes $n^{-1/24}(JL)^{5/4}$ bounded. For the corollary suppose there are at most $n/128$ rare distances; otherwise the assertion is immediate. Take $J=\lfloor c n^{1/6}/(\log n)^5\rfloor$ for a sufficiently small fixed $c>0$. Then $1/J=o(1)$ and $n^{-1/24}J^{1/4} L^{5/4}=O(c^{1/4})$, so (1) yields fewer than $J/2$ nonrare distances in the prefix for all sufficiently large $n$.

**Reproduction.** Run `python3 verify.py` for exact finite checks of the sweep, ordering, rank, conic, translation and exponent calculations. They do not verify the entire proof or the cited theorems.
