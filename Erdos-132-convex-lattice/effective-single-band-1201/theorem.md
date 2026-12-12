# A single-band cutoff for two rare planar distances

**Theorem.** Every set of $n\ge 10^{320000}$ distinct points in the Euclidean plane determines at least two positive distances each occurring on at most $n$ unordered pairs.

This is a sufficient threshold, not a prediction of the first possible counterexample. It leaves the intermediate finite range unresolved. It is a classical argument using [Dwij Mehta's work on Erdős–Pach #132](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/README.md) (commit `83ad87b6d1ca47cb606b9518ca75f7042833d17f`), not a new Lean verification. We use his sparse-anchor and few-layer arguments with explicit numerical witnesses, but neither the deep-vertex estimate nor the iteration across bands is needed here. No priority claim is made.

## One band via the shortest and second-longest distances

Let $P$ be such a set, $J=10^{30}$, and $B_i$ the union of the first $i$ extreme-vertex layers obtained by successively taking the vertices of the remaining convex hull. There are at least $J$ distinct distances: with $t$ distances, two fixed points pin the remaining points to at most $2t^2$ intersections of pairs of circles, and $n>2J^2+2$.

Suppose there is only one rare distance. By Hopf–Pannwitz the diameter is rare, so every other distance is rich, occurring on more than $n$ unordered pairs. We also use [Vesztergombi's second-distance theorem](https://doi.org/10.1016/0012-365X(87)90027-6), *Discrete Mathematics* 67 (1987), 191–198, theorem on p. 192: in any planar set of $m$ points the second-largest distinct distance has multiplicity at most $3m/2$. Both bounds are also recorded in [Morić and Pritchard, introduction](https://arxiv.org/pdf/1103.0412#page=1).

All endpoints of the top $j$ distances are in $B_j$ by [Mehta's layer lemma](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/Layers.lean#L142-L144): a point surviving a peeling step is a nontrivial convex combination of the removed vertices, one of which is strictly farther from any chosen point by strict convexity of squared distance. Thus **both** the diameter and the second-largest distance occur inside $B_2$, with their full multiplicities. Applying Vesztergombi there gives
$$
|B_2|>2n/3.
$$

Let $T$ consist of the endpoints of all minimum-distance pairs. Each point has at most six minimum-distance neighbors by angular separation of at least $60^\circ$. Since the minimum distance is rich, $|T|>n/3$. We claim
$$
|T\cap B_J|<n/(100J).
$$
Indeed, [chain selection](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/ChainSelect.lean#L68-L70) gives a chain of $m$ marked points in $T\cap B_J$ with $|T\cap B_J|\le6Jm+2J$. Each chain point has a partner in $P$ at the minimum distance. Every subchain of total length at most this distance has at most two points, since each step is at least the minimum. Hence [sparse anchors](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/Anchors.lean#L16-L26) with $K=1$, $B=2$ and $c=1/(1200J^2)$ give $m<cn$ at the threshold checked below. Now $6Jcn=n/(200J)$ and $2J\le n/(200J)$, proving the claim.

It follows that
$$
n-|B_J|\ \ge\ |T|-|T\cap B_J|>n/3-n/(100J),
\qquad |B_J\setminus B_2|<n/(100J).
$$
The match between the fractions $2/3$ and $1/3$ is what allows a single band here.

Fix any rich top-$J$ distance. Its graph on $B_J$ has more than $n$ edges. Repeatedly deleting vertices of degree at most one cannot decrease edges minus vertices. Thus its 2-core has more than $n-|B_J|$ edges ([core estimate](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/Core.lean#L133-L135)). Every core degree is below $8J$ by [Mehta's core degree lemma](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/CoreDegree.lean#L125-L127). Deleting the core points outside $B_2$ therefore leaves more than
$$
(1/3-1/(100J)-8/100)n>n/4
$$
edges per rich distance. There are $J-1$ such distances. But [Mehta's few-layer argument](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/FewAuxMain.lean#L312-L349) with $I=2$ and error $1/2$ gives at most
$$
(4 C_0 J^{2/3}+1/2)n,\qquad C_0=136048897,
$$
unordered top-$J$ pairs in $B_2$ (divide the ordered bound by two). Since $J^{2/3}=10^{20}$ and $(J-1)/4>4 C_0\cdot10^{20}+1/2$, this is impossible.

## Explicit input sizes

For completeness we give the numerical witness extraction at $K=1$. These are bounds obtained by taking the displayed witnesses inside the cited proofs, not estimates on arbitrarily chosen existential witnesses.

**Shared circle bound.** For $0<c\le1$, write $q=1/c$. A sufficient threshold in [CircleAuxMain](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/CircleAuxMain.lean#L381-L405) is $H(c)=2^{80}q^{21}$. Indeed $b=\lceil2q\rceil\le3q$, $e^{-1}=4(b+1)q\le16q^2$ and $d^{-1}=8(b+1)^2q\le128q^3$. Using [ENR constant 16](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/ENRElem.lean#L223-L236), [the intersection bound](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/CircleAuxCommon.lean#L265-L277) and [its numeric input](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/CircleAuxCommon.lean#L41-L48) give $h=(d/16)e^2/32$ and $h^{-1}\le 2^{24}q^7$. The thresholds
$$
8,\quad \lceil\max(1,81/h^3,10/h)\rceil,\quad
\lceil10/d\rceil,\quad 10+2b,\quad \lceil(7+2b)q\rceil
$$
are bounded by $H(c)$.

**Sparse anchors.** For $B\le10$ it suffices that $n\ge A(c)=2^{5000}q^{610}$. In [AnchorsAux6](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/AnchorsAux6.lean#L112-L142), $T_0=\lceil12(4B+1)q\rceil\le493q$, $z^{-1}=72T_0q\le2^{16}q^2$. For two densities $z$, [RichRot](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/RichRot.lean#L172-L187) uses
$$
g^{-1}=\max(256z^{-14},2z^{-5}+12z^{-4}+64z^{-8}+2z^{-1})\le 2^{232}q^{28}.
$$
The thresholds $H(gc)\le2^{4952}q^{609}$, $3$, $\lceil8q\rceil+1$ and $\lceil3q/g\rceil+1$ are all at most $A(c)$.

**Few layers.** For [the open-ball cover](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/FewAuxArcs.lean#L30-L81), take the 36th roots of unity: the nearest chord is at most $\pi/36<1/11$. Thus [the arc bound](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/FewAuxArcs.lean#L222-L232) uses $M_0=36\cdot81=2916$, and [its final constant](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/FewAuxMain.lean#L394-L409) is $C_0=16M_0^2+1$. With $N=2M_0=5832$ and $s=10^{20}$, the [threshold in the proof](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/FewAuxMain.lean#L332-L349) calls for
$$
H(1/(2(4NJ^2+1))),\quad H(1/(4(J+1))),\quad
5,\quad 2,\quad \lceil256N^2Js\rceil
$$
(the second circle bound is for [long edges](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/FewAuxMain.lean#L107-L113)), plus the pair bound at error $e'=1/(2(32N^2J^2+1))$. With [configuration constant 42](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/K35Classes.lean#L89-L98), [the pair bound](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/FewAuxPair.lean#L185-L194) calls [pinned blocks](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/FewAuxBad.lean#L130-L140) with $r=42J^{15}$, hence [anchor blocks](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/FewAuxBad.lean#L20-L33) with $c=e'/(r+1)$, requiring $A(c)$ for $B=1$ and the threshold 1.

All the direct densities in the few-layer and minimum-distance arguments have reciprocal at most $Q=2^{38}J^{17}$, since $(e')^{-1}\le2^{32}J^2$ and $r+1\le43J^{15}$. Thus all anchor thresholds are at most
$$
2^{5000}Q^{610}=2^{28180}\cdot10^{311100}<10^{320000}.
$$
The last inequality follows, for example, from $2^{100}<10^{31}$ and $28180<28200$. The other thresholds above are smaller. The accompanying Python replay checks the integer bounds; it does not recheck the geometric proofs or formalize this theorem.

