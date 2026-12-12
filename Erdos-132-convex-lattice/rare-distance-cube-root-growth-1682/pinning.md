# Co-occurrence, a single normalized pin, and the rectangular estimate

The setup is as in [the prefix proof](theorem.md). Every set $D_i$ below is contained in $h_i(P)$, where $P\subseteq A$ has $m=n/q$ sites, $h_i$ is a direct isometry and the $r$ indices $i$ are distinct sites of $P$ with $h_i(i)=0$. Assume
$$
\sum_i |D_i|\gg rm,\qquad
\max(1,|\bigcup_i D_i|/m)\le \eta .
$$
We use $L=\log(2n)$. Section 1 applies without any concentration or ordering hypothesis.

## 1. Normalized pairs

For any subset $U\subseteq\bigcup_i D_i$ let
$$
W(U)=\{(x,y)\in U^2:\text{ some }D_i\text{ contains both }x,y\}.
$$
For each such pair its distance occurs in $A$: apply that frame's $h_i^{-1}$. The list of all distances in $A$ including zero has cardinality at most $n$. By [Guth and Katz, Proposition 2.2, arXiv:1011.4105v3, p. 5](https://arxiv.org/pdf/1011.4105v3#page=5) the number of ordered equal nonzero distance comparisons on $U$ is $O(|U|^3\log(2|U|))$ for $|U|\ge2$. The additional zero-length term is $|U|^2$, and $|U|\le rm\le n^2$. Thus Cauchy–Schwarz on the distance list gives
$$
|W(U)|\ll \sqrt{n|U|^3 L}.
\tag{P1}
$$
The cases of at most one point are immediate. The energy bound is on $U$ itself, not on $A$.

For $U=\bigcup_i D_i$, count the multiplicity of each ordered pair in $W(U)$, i.e. the number of indices containing both entries. The sum is $\sum_i|D_i|^2\gg rm^2$, and the sum of squares of the multiplicities equals $\sum_{i,j}|D_i\cap D_j|^2$. Hence
$$
\sum_{i,j}|D_i\cap D_j|^2\gg
\frac{r^2m^2}{\eta^{3/2}\sqrt{qL}}.
\tag{P2}
$$
This is the input to (9) of the prefix proof. Below, instead of using (P2) on the final pool, we select a single row of (P1).

## 2. Capping every inverse class surviving a pin

Now use the unrestricted final extraction of the prefix proof, with $s=16$. Thus
$$
\eta\ll\min(Xr/n,\sqrt X),\quad X=Bq^4=o(n^{1/3}),
\qquad q=o(n^{1/15}),\quad \frac{X^{3/2}L}{q\sqrt n}=o(1).
\tag{P3}
$$
Take $\eta$ equal to the maximum in the setup before trimming, so this upper bound follows from (7). Also $m\asymp N=|Y_0|$. By (10), with $t=n^{1/12}\sqrt N/L$, for any planar $v$ the set $P_v$ of sites of $P$ on positive-radius circles about $v$ with more than $t$ sites of $P$ each has size $o(m)$ uniformly in $v$.

At each normalized input $w$ partition the indices by the value $v=h_i^{-1}w$. A pair of distinct indices is in one class together at most once over all $w$, since two distinct direct isometries cannot agree at two points. Only finitely many classes have more than one element. Call a class **large** when it has more than $2\sqrt r$ members. Their total membership is at most $2r$: any two distinct large classes intersect in at most one index, so Cauchy–Schwarz on the $r$ indices gives
$$
M^2/r\le M+c^2,\qquad c\le M/(2\sqrt r)
$$
for the total membership $M$ and number $c$ of such classes.

Freeze this classification. Set $D_i=\varnothing$ when $i$ belongs to more than a sufficiently large fixed constant $C_0$ of these large classes. At most $2r/C_0$ indices are affected, each costing at most $m$ sites. For every other $i$, for every original large class $(w,v)$ containing it, delete
$$
\{w\}\ \cup\ h_i(P_v)
$$
from $D_i$. This costs $o(m)$ per remaining index, uniformly. Write $D_i$ for the resulting sets. We still have $\sum_i|D_i|\ge c_0 rm$ for some fixed $0<c_0\le1$, with the same support upper bound $m\eta$.

**For every $x$ in the trimmed union**, let $I_x=\{i:x\in D_i\}$. Every inverse class restricted to $I_x$ has size at most $t$. For an originally small class use $2\sqrt r\le2\sqrt N\le t$ eventually. For an originally large class $(w,v)$, if $x=w$ the restriction is empty. If $x\ne w$, the preimages $h_i^{-1}x$ for its surviving indices are distinct: equality would give agreement at $w$ and $x$. They are on the same positive-radius circle about $v$ of radius $|x-w|$. This circle cannot contain more than $t$ sites of $P$ if any survive, by the deletion of $h_i(P_v)$. This argument is simultaneous over all classes; it does not require that a frame avoid the exceptional sites at every planar center.

## 3. Choosing the pin without another logarithm

Write $\ell_x=|I_x|$. Disregard points with $\ell_x<c_0r/(2\eta)$, losing at most $c_0rm/2$ incidences. Group the other points into dyadic classes $U$ indexed by $\nu=1,2,4,\ldots$ with
$$
r/(2\nu)<\ell_x\le r/\nu.
$$
Each nonempty class has $\nu\le 2\eta/c_0$. Define $p=p_\nu$ by $\sum_{x\in U}\ell_x=p rm$. Since $\sum p_\nu\ge c_0/2$ while $\sum_{\nu\le 2\eta/c_0}(\nu/\eta)^{1/5}$ is bounded by a constant depending only on $c_0$ (sum over powers of two), some such class satisfies
$$
p\gg(\nu/\eta)^{1/5},\qquad p\nu m\le |U|<2p\nu m.
\tag{P4}
$$

Use this single $U$ and put $A_i=D_i\cap U$, so $\sum_i|A_i|=p rm$. For $x\in U$ put $S_x=\sum_{i\in I_x}|A_i|$. Then
$$
\sum_{x\in U} S_x=\sum_i|A_i|^2\ge p^2rm^2 .
$$
Points satisfying $S_x\ge (p/2)\ell_x m$ account for at least $p^2rm^2/2$ of this sum, since the others contribute at most $(p/2)m\sum_{x\in U}\ell_x$. As $S_x\le rm/\nu$, there are at least $p^2\nu m/2$ such points. By (P1) and (P4), among them choose $x$ whose number of co-occurring points in $U$ is
$$
\ll \frac{\sqrt{n(p\nu m)^3 L}}{p^2\nu m}
=m\sqrt{\nu q L/p}.
$$
With $r'=|I_x|$ and $\omega=\sqrt{\nu q L/p}$ we therefore have, simultaneously,
$$
r'\gg r/\eta\gg n/X,\qquad
\sum_{i\in I_x}|A_i|\ge(p/2)r'm,\qquad
\left|\bigcup_{i\in I_x} A_i\right|\ll m\omega,\qquad
p^{-4}\omega^2\ll\eta q L.
\tag{P5}
$$
Indeed every point of the restricted union co-occurs with $x$; the first estimate uses (P3), and the last follows from $p^{-5}\nu\ll\eta$. We keep $P$ itself as the set of possible **original tests**. There is no requirement that a preimage test also be a retained frame index.

## 4. Applying the rectangular estimate

The estimate of [1664, frames §2, through (F4)](../rare-distance-thirteen-forty-eighths-growth-1664/frames.md#2-a-rectangular-estimate-with-a-class-cap-rather-than-a-circle-cap) uses only the displacement bound at gaps at least $2B+2$, the direct frames with distinct preimages of zero, and an inverse-class cap. For clarity we give the exact transfer with a possibly small density $p$. Use the frame set $I_x$, cap $t$, and $A_i$ from (P5). Let
$$
N_{zk}=\#\{i\in I_x:h_i z\in A_i\cap A_k\}
\quad (z\in P,\ k\in I_x).
$$
First sum intersections by Cauchy–Schwarz on the restricted union, then square the counts on the $mr'$ entries:
$$
\sum_{z,k}N_{zk}=\sum_{i,k\in I_x}|A_i\cap A_k|
\gg p^2(r')^2m/\omega,\qquad
\sum_{z,k} N_{zk}^2\gg p^4(r')^3m/\omega^2 .
$$
The upper calculation in the cited proof of (F4) has no mass parameter: it counts conjugated motions mapping sites of $P$ to $P$. With $r'$ indices, its four terms for the last sum are bounded up to absolute constants by
$$
B(r')^2m,\qquad
m\sqrt B\,(r')^{5/2},\qquad
mt^2 r',\qquad
m^{7/6}(r')^2\sqrt t .
$$
In that calculation the split into small and large classes is made afresh at $2\sqrt{r'}$; the cap $t$ proved in §2 applies to **all** its classes independent of this split. Comparing with the lower bound gives
$$
1\ll p^{-4}\omega^2\left(
\frac B{r'}+\sqrt{\frac B{r'}}+\frac{t^2}{(r')^2}+
\frac{m^{1/6}\sqrt t}{r'}\right).
$$
By (P3) and (P5), the prefactor is $O(\sqrt X q L)$ and $r'\gg n/X$. Use $B=X/q^4$, $m=n/q$ and $t\ll n^{7/12}/(\sqrt q L)$. The resulting right side is at most a constant times
$$
\frac{X^{5/2} L}{n q^3}
+\frac{X^{3/2} L}{q\sqrt n}
+\frac{X^{5/2}}{n^{5/6}L}
+\frac{X^{3/2}q^{7/12}\sqrt L}{n^{13/24}} .
\tag{P6}
$$
The first is $O(n^{-1/6}L)$, the second tends to zero by (P3), the third is $O(1/L)$, and the last is $O(n^{-1/360}\sqrt L)$ since $1/2+7/180-13/24=-1/360$. This contradiction proves the required pinned estimate.
