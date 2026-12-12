# Sharper circle and sparse-anchor bounds for rare distances

Suppose $A$ consists of $n$ planar points and at most $K\ge1$ positive distances occur on at most $n$ unordered pairs each. These are classical sharpenings of inputs in [Dwij Mehta's proof](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/README.md), using his incidence and rich-isometry arguments, not a Lean verification of the new constants.

**Circle bound.** For $q\ge1$, if $n\ge\max(128K,2^{64}q^8)$, no circle contains at least $n/q$ points of $A$.

**Sparse-anchor bound.** For $q,b\ge1$, $0\le B\le10b$ an integer, if
$$
n\ge\max(128K,2^{864}b^{48}q^{104}),
$$
there is no [Mehta chain](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/Anchors.lean#L16-L25) of $m\ge n/q$ points of $A$ with a common anchor length $s>0$ (each has some partner in $A$ at length $s$) and with at most $B$ points in each subchain of total length at most $s$.

## 1. Retain the incidence denominator

The total number of distances is at most $n/2+K$, by counting pairs. Fix a center $o$. For a positive radius $r$ let $A_r$ be the sites on the corresponding circle, and for $p\in A\setminus\{o\}$ let $\Lambda(p,r)$ be the positive distances from $p$ to $A_r$. Then $|\Lambda(p,r)|\ge(|A_r|-1)/2$ by intersections of circles.

Put $e=1/(16q)$ and $\delta=1/(128q^2)$. If two target circles $A_r,A_{r'}$ have sizes $a,a'\ge en$ and the unordered multisets $\{|p-o|,r\}$ and $\{|p'-o|,r'\}$ differ, then
$$
|\Lambda(p,r)\cap\Lambda(p',r')|\le\delta n.
$$
Use the proof of [CircleAuxCommon, lines 265–348](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/CircleAuxCommon.lean#L265-L348), replacing only its numeric comparison. For clarity, Mehta's angular decomposition bounds the intersection by five exceptional values plus eight part sizes $T$. For each, the [incidence inequality](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/CircleAuxCommon.lean#L250-L261) with [constant 16](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/ENRElem.lean#L223-L235) gives
$$
Taa'\le16\big((Paa')^{2/3}+P+aa'\big),\qquad P\le9n^2.
$$
The difference-set estimate behind $P$ applies since $n\ge4K+4$. Divide first, rather than replacing $aa'$ in the numerator by $n^2$:
$$
T\le16(81/e^2)^{1/3} n^{2/3}+160/e^2.
$$
Each term is at most $\delta n/32$ since $n\ge\max(512^3\cdot81/(e^2\delta^3),5120/(e^2\delta))$, implied by $n\ge2^{64}q^8$. Also $5\le\delta n/2$. This proves the comparison.

## 2. Use only the two largest rings as targets

Suppose there is a circle of size at least $n/q$. A radius-zero circle is impossible. List the occupied positive radii $r_1,\dots,r_h$ about its center in decreasing order of occupancy $a_i$. Thus $\sum a_i\ge n-1$ and $a_1\ge n/q$. Choose one pin $p_i\in A_{r_i}$ per radius. If $h=1$, every chord length occurs on at most $n$ pairs of ring points, and only the ring radius can gain additional pairs from the center. Thus at least $(n-2)/2-1>K$ distances are rare, impossible.

For $h\ge2$, construct at most $4q$ sets with distinct unordered radius pairs, all targets of size at least $en$, and total cardinality at least $3(n-1)/4-2q$:

* If $h\ge\lceil2q\rceil$, use $\Lambda(p_i,r_1)$ for $\lceil2q\rceil$ distinct pins. Their sizes sum to at least $n-3q/2$.
* Otherwise use all $h$ sets $\Lambda(p_i,r_1)$. They suffice if $ha_1\ge3n/2$, since $h<2q$.
* In the remaining case $a_1<3n/4$ and $a_2\ge(n-1-a_1)/(h-1)\ge n/(16q)$. Add $\Lambda(p_i,r_2)$ for $2\le i\le h$, omitting the duplicate unordered pair. The sum is at least
$$
(ha_1+(h-1)a_2-(2h-1))/2
\ge ((h-1)a_1+n-1-(2h-1))/2
\ge 3(n-1)/4-2q,
$$
since $(h-1)a_1\ge(n-1)/2$.

Pairwise intersections cost at most $(4q)^2\delta n/2=n/16$ in the lower bound for the union. Thus the number of distances exceeds $n/2+K$ since $n\ge128\max(q,K)$, a contradiction.

## 3. Sum the large domains by rotation center

Let $P$ be a set of $m$ points in strictly convex position. By [Mehta's translation lemma](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/AnchorsAux3.lean#L167-L171), any nonzero translation takes at most two points of $P$ into $P$. Suppose a finite set $S$ of $l\ge zm$ distinct direct isometries each takes at least $zm$ points of $P$ into $P$, where $0<z\le1$ and $m\ge64z^{-8}$. We show some circle contains at least $z^6m/16$ points of $P$.

Write $D_g=\{u\in P: gu\in P\}$. For $h\in S,y\in P$ let $N(h,y)$ count $g\in S$ with $g^{-1}y\in D_h$. Then
$$
\sum_{h,y}N(h,y)=\sum_{g,h}|D_g\cap D_h|\ge z^2 m l^2
$$
by Cauchy–Schwarz on the point multiplicities in the domains. Applying it again gives $\sum N(h,y)^2\ge z^4ml^3$. Terms with the same $g$ twice contribute at most $ml^2\le z^4ml^3/2$. Hence there exist distinct $g,g'\in S$ such that, for $k=(g')^{-1}g$ and $F_h=\{u\in D_h:ku\in D_h\}$,
$$
\sum_h |F_h|\ge z^4ml/2 .
$$
Indeed every shared image $y$ counted for that pair and $h$ contributes a distinct $u=g^{-1}y$. A nonzero translation $k$ would give $|F_h|\le2$, impossible. Thus $k$ is a nonidentity rotation about some $w$.

Keep $h$ with $|F_h|\ge z^4m/4$. Their total is at least $z^4ml/4$. For each distinct center $v=hw$ among them, let $U_v$ consist of the points of $P$ mapped into $P$ by rotation about $v$ through the angle of $k$. Since $h F_h\subseteq U_v$, each such set has size at least $z^4m/4$. For distinct $v,v'$ the rotations differ by a fixed nonzero displacement, so $|U_v\cap U_{v'}|\le2$ by the translation lemma applied to the images.

Write $r$ for the number of these centers and $H=\sum_v|U_v|$. Cauchy–Schwarz on membership counts gives
$$
H^2/m\le H+2r^2,\qquad r\le4H/(z^4m).
$$
Since $m\ge64z^{-8}$ we have $2r^2\le H^2/(2m)$, hence $H\le2m$. If $f$ is the largest number of retained maps sending $w$ to a single center, then $z^4ml/4\le fH$. Therefore $f\ge z^4l/8$.

For the $f$ maps sharing that center, count domain points other than $w$. Some fixed $u\ne w$ occurs in at least $f(zm-1)/m\ge fz/2$ domains. Its images are distinct because direct isometries agreeing on two distinct points coincide. They lie on a common circle, giving at least $z^6m/16$ points as claimed.

## 4. Consequence for sparse anchors

Assume such a chain exists and let $P$ be its set of points, in strictly convex position. Take $c=1/q$, $T=\lceil12(4B+1)q\rceil\le493bq$, and $z=c/(72T)$. By [Mehta's rich-isometry lemma](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/AnchorsAux6.lean#L60-L108), applied with $n\ge2K+1$, $m\ge8$, there are at least $zm$ direct isometries with at least $zm$ hits each. This is the intermediate statement before his circle extraction; the hits count equals the domain count by injectivity.

Now $z^{-1}\le2^{16}bq^2$, so $m\ge n/q\ge64z^{-8}$. Section 3 produces a circle with at least $n/q'$ points for $q'=16qz^{-6}\le2^{100}b^6q^{13}$. But $2^{64}(q')^8\le2^{864}b^{48}q^{104}\le n$, contradicting the circle bound. No assumptions beyond the displayed chain and rarity conditions are needed.

Run **python3 verify.py** for the numerical envelopes. It does not recheck the geometry or formalize these changes.

