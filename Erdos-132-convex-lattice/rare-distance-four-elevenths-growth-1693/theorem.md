# Two normalized pins and a four-elevenths bound for rare distances

A **rare** distance in a set $A$ of $n$ distinct planar sites is a positive distance realized by at least one and at most $n$ unordered pairs. Let $F_J$ be the graph of all pairs at the $J$ largest distinct distances when these exist. Write
$$
L=\log(2n),\qquad f(n)=n^{4/11}/L^{67/11}.
$$

**Theorem.** Along every sequence of such sets with at most $n/128$ rare distances and integers $J\to\infty$, $J=o(f(n))$, one has
$$
e(F_J)=o(nJ).
\tag{1}
$$
In particular, all but $o(J)$ of these $J$ distances are rare.

**Corollary.** Without any hypothesis on the number of rare distances, every set of $n$ distinct planar sites has $\Omega(f(n))$ rare distances.

These are asymptotic statements with unevaluated absolute constants, not an all-size solution of [Erdős–Pach #132](https://www.erdosproblems.com/132). For background see [Mehta's Lean proof of qualitative growth](https://github.com/dwijm12/erdos-132/tree/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean), [Davis's power bound](https://itsdavis.com/solved-conjectures/results/erdos-132-rare-distances/rate/), and [batch 1656](../evaluated-quarter-power-rare-distances-1656/theorem.md) for explicit cutoffs. No priority, formal verification or external review is asserted.

## 1. What the two pins need

The starting point is [batch 1682](../rare-distance-cube-root-growth-1682/theorem.md), at [03f04870](https://github.com/blakestone-x/math/commit/03f048705d333cf21d211adaca8ee8404180365b). We use its pool construction, rank-width estimates and method of pinning, not its numerically specialized contradiction hypotheses at the new scale. Three changes interact:

* In a concentric subproblem we count the normalized sites against **all the circles carrying their frames**, using the planar point–circle incidence theorem with center multiplicities. Four successive restrictions exclude a positive fraction on circles of occupancy above $n^{499/1000}$ at any one center. See [concentration.md](concentration.md).
* On the unrestricted pool, bound the **sum** of noncircular collisions rather than their maximum. No three noncollinear ordered shapes have collinear quadratic record maps. For large shape classes, the finite isometry stabilizer of a noncircular conic gives a second way of counting. Circular exceptions at each triple have just one possible center, so the concentration estimate applies. See [conics.md](conics.md).
* Two successive normalized pins shrink the frame support, with density losses controlled by geometric sums. The inverse-class cap retains the size of the original small classes as a separate term: $n^{499/1000}$ need not exceed $2\sqrt r$ for the original number $r$ of frames. See [pins.md](pins.md).

## 2. The contradiction sequence and common pool

If (1) fails, restrict to a sequence with
$$
D=e(F_J)/n\ge cJ
$$
for some fixed $c>0$. We can assume $J\ge n^{1/4}$, since the bound (1) of [1682](../rare-distance-cube-root-growth-1682/theorem.md) divided by $nJ$ tends to zero when $J\to\infty$ and $J<n^{1/4}$. Set
$$
H=J\log(2J),\qquad \alpha=4/11 .
$$
We have $D\to\infty$, $D\ll H$ by the hereditary bound [1640 (S2)](../rare-distance-quarter-power-growth-1640/selection.md), and $H/D\ll L$. Total rarity implies at most $n$ different distances including zero, for large $n$.

Use the pool construction [1682 §2](../rare-distance-cube-root-growth-1682/theorem.md#2-preparing-the-pool), with these size checks. The common-sector degree selection gives $D/8\le d\ll H$ and $\gg nD/\sqrt{dH}$ sites; it uses $D\to\infty$ and the hereditary estimate. Delete all sites on circles with more than $C'n^{3/4}$ original sites. This costs $O(n^{11/12})=o(nD/H)$ by [1640, incidences §2](../rare-distance-quarter-power-growth-1640/incidences.md), since $H/D\ll L$. Median supports still use all the original long witnesses. The top-$J$ biclique bound [1640 (S1)](../rare-distance-quarter-power-growth-1640/selection.md) and trimming high undirected violation degrees give a pool $Y$ in horizontal lexicographic order with
$$
|Y|\gg nD/\sqrt{dH},\qquad B\asymp H^2/d
\tag{2}
$$
for an integer maximum violation-degree bound $B$, which includes steep pairs. In particular
$$
n^{1/4}\ll H\ll B\ll JL^2\ll n^\alpha,\qquad
|Y|\gg n/L,\qquad B=o(|Y|).
$$
By [1640 (S3)](../rare-distance-quarter-power-growth-1640/selection.md), in any ordered subsequence every line contains $O(B)$ sites and a given displacement occurs only $O(B)$ times on ordered pairs with index gap at least $2B+2$. No deletion at the earlier $n^{2/3}$ heavy threshold and no choice of a global center are required.

## 3. Rank records and selection of a common shape

We spell out the transfer of [1682 §3](../rare-distance-cube-root-growth-1682/theorem.md#3-the-extraction-used-on-restrictions-of-the-pool). In each application use a subset $Y'\subseteq Y$ of at least a fixed positive fraction, preserving the order and rebuilding the consecutive groups. All ranks and original long witnesses remain those of $A$. The integer partner parameter satisfies
$$
16\le s\le 2^{-18}B.
$$
For the concentric restrictions it is $\lceil n^\sigma\rceil$ with $\sigma\le 21/100<1/4$; for the unrestricted pool it is 16.

The active-column proof and Hamming packing of [1664, selection §§2–4](../rare-distance-thirteen-forty-eighths-growth-1664/selection.md) apply unchanged. Indeed $B=o(|Y'|)$, the steep bound persists and $256\sqrt{s/B}\le 1/2$. Consecutive groups of size $B$ lose fewer than $B$ sites at the end; after discarding small packing parts at most $B/100$ further sites per group are lost. Reserve $\lfloor a/8\rfloor$ owners per remaining part of size $a\ge s$. The set $P$ of owners has
$$
m=|P|\asymp |Y'|\asymp |Y|,\quad
q=n/m\ll\sqrt{dH}/D\ll L,\qquad X=Bq^4\ll H^5/D^4\ll JL^5\ll n^\alpha.
\tag{3}
$$
All these are local to the application. A further bound preserving a power of $q$ is
$$
\frac{X^{11/8}L^{7/4}}{q^{1/4}\sqrt n}=o(1).
\tag{4}
$$
Indeed
$$
X^{11/8}q^{-1/4}=B^{11/8}q^{21/4}
\ll\frac{d^{5/4}H^{43/8}}{D^{21/4}}
\ll\frac{H^{53/8}}{D^{21/4}}
\ll J^{11/8}L^{53/8},
$$
so the left side of (4) is $O((J/f(n))^{11/8})$.

Assign each owner $i$ two ordered partners $u_i,b_i$ from its part, keeping all triples disjoint. Write $h_i$ for the direct isometry taking $i$ to the origin and $u_i$ to the positive horizontal axis. If $Y'$ lies on $k$ positive-radius circles about $v$, each containing at most $R_0$ sites of $Y'$, impose capacity $\lceil16R_0/s^2\rceil$ on each label
$$
(|u_i-i|,h_i(b_i),h_i(v)).
$$
As $i\ne v$, the label determines the ordered partners at fixed $i$. There are at least $a^2/4$ available pairs even after the prior assignments, and at most $s^2/16$ saturated labels at that owner radius, as in 1682 §3. In the unrestricted extraction no quota is imposed.

As there, at most $mB=o(m^2)$ ordered owner-test pairs in $P^2$ are unusable due to steep relations, and usable rank widths sum to $O(mn\sqrt{Bs})$. At least $m^2/2$ pairs therefore have rank width $O(q\sqrt{Bs})$. On concentric restrictions retain one common weak order between $|i-v|$ and $|z-v|$ for owner $i$ and test $z$, losing at most half. In the unrestricted application instead delete some tests as specified in [conics.md](conics.md), losing $o(m)$ tests per owner. Record the three ordered distances to each triple for the retained tests, counting distinct records once per owner. These have total mass $\gg m^2$ as each record has at most two preimages per owner, and union size at most $Tm$, where $T\ll Bs q^3$ by the first rank and the width bound. In particular $T/m\ll Xs/n$.

An ordered shape is an ordered triple up to all Euclidean isometries, reflections included. Suppose that the sum over ordered pairs of owners of different shapes of their shared record counts is $O(m^2 C_*)$, and
$$
Xs C_*/n=o(1).
\tag{5}
$$
Then assigning each record to one of its most frequent shapes costs $o(m^2)$ mass: if a record has $a$ owners with largest shape count $b$, the number of cross-shape ordered pairs is at least $a(a-b)$, so total erasures are $O(\sqrt{Tm\cdot m^2 C_*})$. The remaining supports are disjoint between shapes. Dropping shapes of support greater than a sufficiently large constant times $T$ times their owner count leaves $\gg m^2$ mass. Some shape retains $\gg m$ records per owner on average. Keep one of the at most two normalized orientations carrying at least half the mass of this shape; it retains a comparable number of owners since each contributes at most $m$ records.

We obtain $r$ owners in $I\subseteq P$, direct frames $h_i$ and normalized test sets $D_i\subseteq h_i(P)$ such that
$$
\sum_{i\in I}|D_i|\gg rm,\qquad
\eta=\max(1,|\bigcup_i D_i|/m)\ll
\min(Xs r/n,\sqrt{Xs}).
\tag{6}
$$
The first support bound uses the selected shape's $O(Tr)$ records. The other uses the first two distances, which alone give at most two possible images once the ordered shape and orientation are fixed, hence $O(nq\sqrt{Bs})$ images. Dividing by $m$ gives (6). On concentric restrictions, the other two label coordinates being fixed, at most $\lceil16R_0/s^2\rceil$ owners can have any one value of $h_i(v)$.

## 4. Putting the estimates together

First apply the [concentration argument](concentration.md) to $Y$. It uses only concentric restrictions in §3, where the existing shared-record cap $C_*=O(k)$ of 1682 §3 applies. It shows that at each planar center the sites of $Y$ on circles about that center with more than
$$
t=n^{499/1000}
$$
sites of $Y$ each form a set of size $o(|Y|)$, uniformly in the center.

Now take the unrestricted extraction $Y'=Y$, $s=16$. The same uniform statement holds with $P$ in place of $Y$, since $P\subseteq Y$ and $m\asymp |Y|$. After deleting the exceptional test sites at the circumcenter of each noncollinear owner triple, the [aggregate collision lemma](conics.md) gives
$$
C_*=O(B+\sqrt m+t).
$$
This satisfies (5), since $X\ll n^{4/11}$, $B\ll n^{4/11}$ and $t\le\sqrt n$. We therefore have (6) on this extraction. Applying the [two-pin estimate](pins.md) with its simultaneous hypotheses (2)–(4), (6) and the uniform concentration bound yields the contradiction. This proves (1).

Each nonrare length contributes more than $n$ pairs, proving the prefix assertion. If the corollary failed there would be a sequence with $K=o(f(n))$ rare distances. It would eventually have $K\le n/128$. Take $J=\max(2K+2,\lceil n^{1/4}\rceil)$. This is $o(f(n))$, and the prefix exists for large $n$: $d'$ positive distances allow at most $2(d')^2+2$ sites by fixing two centers. At least half of the prefix is nonrare, contradicting (1).

**Reproduction.** Run `python3 verify.py` without optimization. It checks exact collision, concentration and pinning identities in finite examples, and the rational exponent ledger. These are diagnostics, not a proof of the analytic estimates or their external inputs.
