# Rare planar distances from shallow supports and three-distance records

Let $A$ consist of $n$ distinct points of the Euclidean plane. A positive distance is **rare** if it occurs on at most $n$ unordered pairs. Write $F_J$ for the graph of pairs at the $J$ largest distinct distances whenever these exist. Put $L=\log(2J)$, $H=JL$.

**Theorem.** Suppose at most $n/128$ distances are rare. For every $J\ge2$ with $F_J$ defined,
$$
e(F_J)\ll n+n^{15/16}H^{5/4}.
\tag{1}
$$
Consequently, if $J\to\infty$ and $J=o(n^{1/4}/(\log n)^5)$, all but $o(J)$ of the $J$ largest distances are rare. Among the $\lfloor n^{1/20}/\log n\rfloor$ largest distances there are only $O(1)$ nonrare ones.

**Corollary.** Every set of $n$ distinct planar points, with no hypothesis on its distances, has
$$
\Omega\left(\frac{n^{1/4}}{(\log n)^5}\right)
$$
rare distances.

The implicit constants are absolute but not evaluated. This is not a proof for every finite size, a formal verification or a priority claim. A regular polygon shows why the hypothesis on total rarity cannot simply be dropped from (1): the graph of its largest distances can have order $Jn$ edges.

[Dwij Mehta's Lean development](https://github.com/dwijm12/erdos-132/tree/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean) establishes divergence and supplies the original sparse-anchor and angular comparison methods. See also [Cinna Davis's power estimate](https://itsdavis.com/solved-conjectures/results/erdos-132-rare-distances/rate/) and the [circle and normalized-frame arguments of batch 1596](../effective-normalized-frames-and-ring-energy-1596/theorem.md). Here shallow supporting lines give a local low-crossing selection and control translation multiplicities. We remove all excessively heavy circles at once, compare ordered triples via conic overlaps, and count inverse-frame coincidences by projecting to real lines. After selecting a congruence class we use only two of the three distances to obtain a second support bound. We need no pinned-length catalogue, rigidity classification, convex-layer decomposition or shortest-distance hypothesis.

## Proof

Suppose the ratio of the left side of (1) to the stated right side tends to infinity along a sequence. Put $D=e(F_J)/n$. Thus
$$
D\to\infty,\qquad H^5/D^4=o(n^{1/4}).
\tag{2}
$$
By [the hereditary bound (S2)](selection.md#1-a-hereditary-bound), $D\ll H$ and $J\to\infty$. Consequently $H=o(n^{1/4})$ and $H/D=o(n^{1/16})$.

The [selection lemma](selection.md) gives a degree scale $2\le d\ll H$, a set $P$ of $m$ owners and parameters $q,B\ge1$ with
$$
m\ge n/q,\qquad q\ll\frac{\sqrt{dH}}D,\qquad B\ll\frac{H^2}d.
\tag{3}
$$
The owners lie on no circle in more than $R=O(n^{3/4})$ sites and on no line in more than $O(B)$ sites. There is a fixed order on them in which every fixed displacement vector occurs on at most $O(B)$ pairs of index gap at least $2B+2$. The owners come with disjoint ordered triples $(p,u_p,v_p)$ in $A$. All but $O(mB)$ ordered pairs $(p,z)\in P^2$ are declared usable. For each test site $z\in P$, any disk centered at $z$ splits at most $O(\sqrt B)$ triples with $(p,z)$ usable. Splitting means containing some but not all the sites of a triple.

There are at most $n$ distance values including zero: each nonrare distance consumes more than $n$ unordered pairs. Rank all these distinct values in increasing order. For a usable $(p,z)$ let $w(p,z)$ be the difference between the largest and smallest ranks among the three distances from the triple of $p$ to $z$. Each unit of this difference corresponds to a disk centered at $z$ with radius between successive ranked values splitting the triple. Consequently
$$
\sum_{\text{usable }(p,z)} w(p,z)\ll mn\sqrt B.
$$
Since $q\ll H/D=o(n^{1/16})$ and $B\ll H^2=o(n^{1/2})$, we have $m/B\to\infty$. At least $m^2/2$ ordered pairs are usable and have $w(p,z)\le Cq\sqrt B$ for a sufficiently large absolute $C$, by Markov's inequality.

For each of those pairs record
$$
(|p-z|,\ |u_p-z|,\ |v_p-z|).
$$
There are at most $O(nB q^2)$ possible records: the first distance has at most $n$ options, the two remaining ranks lie within $Cq\sqrt B$ of its rank. Thus the support has size at most $Tm$ for some $T\ge1$ with
$$
T\ll B q^3,\qquad
Tq\ll B q^4\ll dH^4/D^4\ll H^5/D^4=o(n^{1/4})
$$
by (2). But [the three-distance frame obstruction](conics.md) shows that (3), this support estimate and the rank-width bound are incompatible. This proves (1).

Each nonrare length contributes more than $n$ edges. Divide (1) by $n$ for the prefix assertions, noting that $H\ll n^{1/20}$ makes the second term after division bounded. To prove the corollary, assume there are at most $n/128$ rare distances; otherwise the claim is immediate. Take $J=\lfloor c n^{1/4}/(\log n)^5\rfloor$ with sufficiently small fixed $c>0$. The prefix exists for large $n$ since $t$ positive distances permit at most $2t^2+2$ sites by two-circle intersection. After division by $Jn$, the two terms of (1) are $o(1)$ and $O(c^{1/4})$ respectively. Thus fewer than $J/2$ distances of this prefix are nonrare eventually.

See the [dependency and multiplicity checks](audit-map.md) for the exact input statements and the order of the two support estimates.

**Reproduction.** Run `python3 verify.py` for exact finite checks of the order, rank, conic, translation, angle, projection and exponent arguments. The computations are diagnostic; they do not verify the entire proof or the cited theorems.
