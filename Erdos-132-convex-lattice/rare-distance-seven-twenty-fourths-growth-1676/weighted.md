# A weighted overlap graph for small and large frame classes

We work in the residual branch of [the prefix proof](theorem.md). To make the argument portable we specify exactly what we use.

* $P$ is an ordered set of $m=n/q$ sites of a planar set $A$ with at most $n$ realized distances including zero. A fixed displacement occurs on at most $O(B)$ ordered pairs at index gap at least $2B+2$. Every circle contains at most $R=O(n^{2/3})$ sites of $P$.
* Let $t=n^{29/48}$. For any planar $v$, let $P_v$ consist of the sites of $P$ on circles **centered at $v$** containing more than $t$ sites of $P$ each. We have $\sup_v |P_v|=o(m)$. We will use also
$$
\sum_v |P_v|\le 2m.
\tag{W1}
$$
Indeed all these circles form a finite family (each determined by three sites). If their total site count is $W$ and their number $c$, Cauchy–Schwarz on the $m$ sites gives $W^2/m\le W+2c^2$ by two-circle intersection. Since $c\le W/t$ and $t^2/m\to\infty$, this gives (W1).
* For $r$ owners $i\in I\subset P$ take direct isometries $h_i(x)=A_i(x-i)$, with $A_i$ rotations. There are sets $D_i\subseteq h_i(P)$ satisfying
$$
\sum_i |D_i|\gg rm,\qquad
|\bigcup_i D_i|\ll\min(Bq^3r,\ n q\sqrt B).
\tag{W2}
$$
Put $X=Bq^4=o(n^{7/24})$, and suppose $q\ll X^{1/5}$. These and the other properties are simultaneous, not conclusions about separately chosen samples.

We show that these hypotheses are impossible along an unbounded sequence.

## 1. Classes and a single trimming step

For an input $w$ in the normalized plane, partition the $r$ indices by equal $v_i=h_i^{-1}w$. Distinct members $i,j$ of one class correspond exactly to $h_i h_j^{-1}$ being a nonidentity rotation about $w$; no pair belongs to classes together at two different $w$. Every class lies on the circle centered at $v_i$ of radius $|w|$ in the owner plane, and its size is at most $R$ (for $w=0$ all sizes are one).

Call a class **large** if it has more than $2\sqrt r$ members. Let $W_w$ be the sum of sizes of large classes at $w$. Then
$$
\sum_w W_w\le 2r.
\tag{W3}
$$
Indeed two distinct nonsingleton classes share at most one index, so for their large-class total $W'$ and number $c'$ we have $(W')^2/r\le W'+(c')^2$ and $c'\le W'/(2\sqrt r)$.

We also use that the number of ordered distinct pairs in common classes of sizes in $[u,2u)$, summed across $w$, is
$$
O(r^2/u),\qquad 2\le u\le 2\sqrt r.
\tag{W4}
$$
This follows from the real-line projection of [batch 1640, incidences §3](../rare-distance-quarter-power-growth-1640/incidences.md#3-a-bound-on-small-inverse-frame-classes): the graph $v=h_i^{-1}w$ is a complex line with unit-modulus slope, and the argument there turns these into real lines while preserving distinct intersections. The number of classes of size at least $u$ is $O(r^2/u^3+r/u)$ by the planar rich-line estimate there. Multiply by $4u^2$ and use $u^2\le4r$.

Freeze this classification for the rest of the proof. By (W3), after setting $D_i=\varnothing$ at indices in more than a sufficiently large **constant** $C_0$ of the large classes, we still have $\sum_i|D_i|\gg rm$: at most $2r/C_0$ indices were affected and each contributes at most $m$. For each other $i$ and each large class containing it at $w$, remove $h_i(P_{v_i})$ from $D_i$, where $v_i=h_i^{-1}w$. This costs $o(m)$ at each such index, uniformly. Thus (W2) still holds. We do not reclassify classes after trimming and **make no further deletions from the $D_i$**.

## 2. Co-occurring test pairs

Write $D_*=\bigcup_i D_i$ after trimming and put $\eta=\max(1,|D_*|/m)$. From (W2),
$$
1\le\eta\ll\sqrt X,\qquad
r\gg n\eta/X .
\tag{W5}
$$
Indeed $|D_*|\gg m$ and $|D_*|/m\ll\min(Xr/n,\sqrt X)$.

For a planar set $Z$ of $N\ge2$ distinct sites the number of ordered equal-length comparisons in $Z^2$ is $O(N^3\log(2N))$ by [Guth and Katz, Proposition 2.2, arXiv:1011.4105v3, p. 5](https://arxiv.org/pdf/1011.4105v3#page=5) for nonzero lengths, adding $N^2$ zero-length comparisons. For clarity, it also follows directly from [batch 1656, lines (L1)](../evaluated-quarter-power-rare-distances-1656/lines.md) and [its motion-line proof](../evaluated-quarter-power-rare-distances-1656/bicliques.md): take all $N^2$ ordered motion lines for $Z\times Z$, including self-lines just once. A plane contains at most $N$, a quadric at most $4N$ by the same coefficient dichotomy (at the sole exceptional pin trivially use $N$ choices), and a parameter point at most $N$. For nonzero lengths, the unique direct motion taking the first ordered segment to the second is either a translation, contributing at most $N^3$ comparisons in total, or a rotation. Counting ordered line pairs for rotations dyadically using (L1) costs $O(N^3\log(2N))$. Zero lengths add at most $N^2$.

Any pair of normalized sites occurring together in some $D_i$ realizes a distance in $A$. By Cauchy–Schwarz and this energy bound on $D_*$ there are at most
$$
O\left(\sqrt{n |D_*|^3\log n}\right)
=O\left(m^2\eta^{3/2}\sqrt{q\log n}\right)
$$
possible ordered pairs of this type. Here $|D_*|\le rm\le n^2$. Count the multiplicity of each such pair in the sets $D_i$. The sum of multiplicities is $\sum_i |D_i|^2\gg rm^2$. Consequently
$$
\sum_{i,k\in I}|D_i\cap D_k|^2\gg
\frac{r^2m^2}{\eta^{3/2}\sqrt{q\log n}} .
\tag{W6}
$$
It is essential that the energy bound was applied to the normalized **union** while the list of allowed lengths came from $A$.

From the positive overlaps take one dyadic size interval $[\tau m,2\tau m)$, $0<\tau\le1$, carrying at least a constant times $1/\log(2m)$ of (W6). There are at most $1+\lfloor\log_2 m\rfloor$ choices by starting at one and doubling. For each $k$ let its neighbors be the $i$ with overlap in this interval. Take one dyadic class of **positive** column degrees $[d,2d)$, costing at most another factor $O(\log(2r))$. Denote the selected column set by $K$, its cardinality by $b$, and its fixed neighbor sets by $N_k$. We thus have
$$
bd\tau^2\gg r^2/A_0,\qquad
A_0=\eta^{3/2}q^{1/2}(\log(2n))^{5/2},\qquad
1\le b,d\le r.
\tag{W7}
$$
Only $k$ must lie in $K$; no row-degree condition is used. All bounds below use **the same graph** with edges $i\in N_k$, including a diagonal edge if it qualifies.

For $z\in P,\ k\in K$ let $N_{zk}$ count $i\in N_k$ with $h_i z\in D_i\cap D_k$. Summing over $z$ gives at least $d\tau m$ per $k$. Thus
$$
S=\sum_{k\in K,z\in P}N_{zk}^2\ge b d^2\tau^2 m .
\tag{W8}
$$
A contribution from $i,j,z,k$ maps $h_k^{-1} h_j z$ into $P$ by $h_k^{-1}h_i h_j^{-1}h_k$, with inputs in $P$ injective in $z$. Both images $h_i z,h_j z$ lie in the trimmed $D_k$.

## 3. Translations and large source classes

For $A_i=A_j$ the translation contribution is $O(Br^2m)$, by ignoring the graph restrictions. Indeed for $U\subseteq P$ its displacement multiplicities have squared sum $O(B|U|^2)$: pairs with index gap at least $2B+2$ have multiplicity $O(B)$, and the remaining $O(B|U|)$ pairs have multiplicity at most $|U|$. At fixed $k$ and rotation matrix $A$, apply Cauchy–Schwarz to the counts in $\{i:A_i=A\}$ and $P$ with translation vector $A_k^{-1}A(j-i)$. Sum over $A,k$.

For a nontranslation let $w$ be the center of $h_i h_j^{-1}$. First consider source pairs $i,j$ in a common **large** class at $w$. Fix $k,i,w$ and vary $z,j$. For a fixed $z$ with $h_i z\ne w$, the values $h_j z$ lie on the circle about $w$ through $h_i z$ and are distinct as $j$ varies: equal angles about $w$ with fixed $h_i$ would determine the same $h_j$. At $h_i z=w$ there is only one possible $z$ and at most $R$ choices of $j$.

Write $v_k=h_k^{-1}w$. If $h_k^{-1}h_i z\notin P_{v_k}$ and $h_i z\ne w$, that output circle has at most $t$ sites of $h_k(P)$, so at most $t$ choices of $j$. These ordinary contributions, including the single exceptional $z$ just noted, cost
$$
O(bd(mt+R))=O(bdmt).
\tag{W9}
$$
Indeed for each $k$ there are fewer than $2d$ source indices $i$, and an $i$ contributing a record belongs to at most $C_0$ large classes. We have $R\le m$ after replacing it by the actual maximum circle count if needed.

In the remaining case $h_k^{-1}h_i z\in P_{v_k}$, so $k$ cannot itself be in a large class at this $w$: if it were, its trimmed $D_k$ would forbid the output. For fixed $i,k,w$ there are at most $|P_{v_k}|$ choices of $z$ by injectivity, and at most $R$ choices of $j$. For fixed $w$ the sum of $|P_{v_k}|$ over all $k$ in small classes is at most $2\sqrt r\sum_v|P_v|\le4m\sqrt r$ by (W1). Summing over the $W_w$ eligible large-class source indices $i$ and using (W3) bounds this cost by
$$
O(mRr^{3/2}).
\tag{W10}
$$

## 4. Small source classes and a reversal of the four-cycle count

Now $i,j$ are distinct members of a common **small** class at $w$. If $k$ is in a large class at $w$, there are at most $2d$ choices of $i$ in $N_k$ and at most $2\sqrt r$ choices of $j$ for each $i$. Thus (W3) bounds the cost, even allowing all $m$ tests, by
$$
O(m d r^{3/2}).
\tag{W11}
$$

For the remaining case fix $i,j$ and their unique $w$. Put
$$
K_{ij}=\{k\in K:i,j\in N_k,\ k\text{ in a small class at }w\},
\qquad a_{ij}=|K_{ij}|.
$$
Let $E_{ij}$ count ordered distinct $k,l\in K_{ij}$ in the same class at $w$. For each $k\in K_{ij}$ take $F_k$ to be the set of inputs of $P$ mapped into $P$ by $h_k^{-1}h_i h_j^{-1}h_k$. The possible contribution of this fixed $i,j$ is at most $Z_{ij}=\sum_{k\in K_{ij}}|F_k|$. Cauchy–Schwarz on the inputs gives
$$
Z_{ij}^2/m\le\sum_{k,l\in K_{ij}}|F_k\cap F_l|
\ll B a_{ij}^2 + Bm(a_{ij}+E_{ij}).
$$
For image pairs at gap at least $2B+2$, their displacement for fixed $k,l$ does not depend on the input since all conjugates have the same rotation angle. This gives the first term. For shorter gaps, at a fixed input weight each output by the number of $k$ giving it. Different centers yield different outputs at the common nonzero angle, hence the sum of squared weights is at most $a_{ij}+E_{ij}$. Each output has $O(B)$ short-gap neighbors including itself, so twice-product at most sum-of-squares gives the second term. Since $a_{ij}\le r\le m$,
$$
Z_{ij}\ll m\sqrt B\,(\sqrt{a_{ij}}+\sqrt{E_{ij}}).
$$
We have $\sum_{i,j} a_{ij}\le4bd^2$ and hence $\sum_{i,j}\sqrt{a_{ij}}\le 2rd\sqrt b$.

For the other sum, take dyadic classes of sizes $[u,2u)$ for the source pair and $[v,2v)$ for the column pair, $2\le u,v\le2\sqrt r$. Use **full original class sizes**, not cardinalities of intersections with $K_{ij}$. Restrict to small classes within the last interval. Write $E_{ij}(v)$ for the restricted column-pair count. Two bounds hold on the same sum:
$$
\sum_{i,j\text{ at scale }u} E_{ij}(v)
\ll \min(v b d^2,\ d u r^2/v).
\tag{W12}
$$
For the first, each $k$ has fewer than $2v$ possible partners $l$, and use the bound on $\sum a_{ij}$. For the second reverse the count. By (W4) there are $O(r^2/v)$ ordered pairs $k,l$ in a common class of this size across all $w$. Each distinct pair fixes $w$. Since $i,j$ must both lie in $N_k\cap N_l$, there are at most $2d$ choices for $i$ and at most $2u$ choices for $j$ in its class at that $w$. No new column or test selection is made in the reversal.

By Cauchy–Schwarz and (W4) for the source pairs,
$$
\sum_{i,j\text{ at scale }u}\sqrt{E_{ij}(v)}
\ll\min\left(rd\sqrt b\sqrt{v/u},\ r^2\sqrt{d/v}\right).
$$
For dyadic $v$, the sum of this minimum is bounded by a constant times the geometric mean of its two coefficients, $r^{3/2} d^{3/4}b^{1/4}u^{-1/4}$, by summing two geometric series on either side of their crossing. The dyadic sum of $u^{-1/4}$ is bounded. Using $\sqrt{\sum_v E_{ij}(v)}\le\sum_v\sqrt{E_{ij}(v)}$ we obtain
$$
\sum_{i,j} Z_{ij}\ll m\sqrt B\,r^{3/2} d^{3/4}b^{1/4}.
\tag{W13}
$$
Here $rd\sqrt b$ is absorbed since $bd\le r^2$. There is no logarithmic loss in (W12)–(W13).

## 5. Contradiction with losses accounted for

Divide the five upper bounds (translations, (W9), (W10), (W11), (W13), respectively) by the lower bound in (W8). We have $d\tau^2\gg r/A_0$ and $bd^2\tau^2\gg r^3/A_0^2$ by (W7), since $b\le r$. Thus the ratios are at most constant multiples of
$$
\frac{B A_0^2}{r},\qquad
\frac{t A_0}{r},\qquad
\frac{R A_0^2}{r^{3/2}},\qquad
\frac{A_0}{\sqrt r},\qquad
\sqrt{\frac{B}{r}}\, A_0^{5/4}.
\tag{W14}
$$
For the last ratio use the identity
$$
\frac{\sqrt B\,r^{3/2}d^{3/4} b^{1/4}}{b d^2\tau^2}
=\sqrt{\frac Br}
\left(\frac{r^2}{bd\tau^2}\right)^{5/4}
\left(\frac br\right)^{1/2}\tau^{1/2}.
$$
Put $L=\log(2n)$. Substitute (W5), $A_0=\eta^{3/2}q^{1/2}L^{5/2}$, $t=n^{29/48}$, $R\ll n^{2/3}$, $B=X/q^4$ and $1\le q\ll X^{1/5}$. In order the bounds in (W14) are at most constant multiples of
$$
\frac{X^3 L^5}{n},\qquad
\frac{X^{27/20} L^{5/2}}{n^{19/48}},\qquad
\frac{X^{49/20} L^5}{n^{5/6}},\qquad
\frac{X^{11/10} L^{5/2}}{n^{1/2}},\qquad
\frac{X^{27/16} L^{25/8}}{n^{1/2}}.
\tag{W15}
$$
For example the last is first bounded by $X\eta^{11/8}q^{-11/8}L^{25/8}/\sqrt n$; the second by $X\eta^{1/2}q^{1/2} L^{5/2}/n^{19/48}$. At $X\ll n^{7/24}$ the net powers of $n$ are
$$
-1/8,\qquad -1/480,\qquad -19/160,\qquad -43/240,\qquad -1/128 .
$$
Every power is strictly negative, absorbing even the two dyadic losses of (W7) and the logarithmic energy loss. Thus (W8) is impossible.
