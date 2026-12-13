# Two successive pins with explicit density losses

Use [the prefix proof](theorem.md) after the unrestricted extraction with $s=16$. We have $m=n/q$, $q\ll L=\log(2n)$, $X=Bq^4\ll n^{4/11}$, and
$$
\frac{X^{11/8}L^{7/4}}{q^{1/4}\sqrt n}=o(1).
\tag{P1}
$$
For a set $P$ of $m$ test sites, $r$ distinct owners $i\in P$ and direct frames $h_i$ with $h_i(i)=0$, we have $D_i\subseteq h_i(P)$ satisfying
$$
\sum_i |D_i|\gg rm,\qquad
\eta=\max(1,|\bigcup_i D_i|/m)\ll\min(Xr/n,\sqrt X).
\tag{P2}
$$
The gap bound of the prefix proof holds on $P$. For each planar $v$, let $P_v$ consist of the sites on positive-radius circles about $v$ containing more than $t=n^{499/1000}$ sites of $P$ each. We know $\sup_v|P_v|=o(m)$ by [concentration.md](concentration.md). These are simultaneous hypotheses.

## 1. Trimming before either pin

For each $w$, group the $r$ frames by $v=h_i^{-1}w$. Any two distinct classes of size at least two, even at different $w$, share at most one index: distinct direct isometries cannot agree at two points. Call a class large if it has more than $2\sqrt r$ members. There are finitely many such classes as each has an index pair specific to it. Their total membership is at most $2r$ by the argument of [1682, pinning §2](../rare-distance-cube-root-growth-1682/pinning.md): if their number is $c$ and total membership $M$, then $M^2/r\le M+c^2$ and $c\le M/(2\sqrt r)$.

As there, freeze these classes. Set $D_i$ empty when $i$ is in more than a sufficiently large fixed constant $C_0$ of the large classes; at most $2r/C_0$ indices are lost. For each other $i$ and each large class $(w,v)$ containing it, delete $\{w\}\cup h_i(P_v)$ from $D_i$. This costs $o(m)$ per such index. Thus after trimming, $\sum_i|D_i|\ge d_0 rm$ for a fixed $0<d_0\le1$ and the same upper bound $m\eta$ on the union.

In **any** subfamily all of whose trimmed sets contain the same point $x$, every inverse class has size at most
$$
R=2\sqrt r+t.
\tag{P3}
$$
For an originally small class use $2\sqrt r$. For an originally large one, $x=w$ cannot survive. At $x\ne w$, the preimages $h_i^{-1}x$ are distinct since the inverse frames already agree at $w$. They lie on the same positive-radius circle about $v$ of radius $|x-w|$, which cannot have more than $t$ sites of $P$ if any of them survive. The bound (P3) keeps the **original** small-class term; here $t$ need not dominate $\sqrt r$.

## 2. Density-sensitive choice of a pin

Suppose a current family consists of $a$ of the frames and sets $A_i\subseteq h_i(P)$ with total mass at least $dam$, $0<d\le1$, and union size at most $Em$ for $E\ge1$. This section's $d$ is a density, not the original degree scale. For any $U$ in that union, let $W(U)$ be the set of ordered pairs of elements of $U$ occurring together in some $A_i$. Then
$$
|W(U)|\ll\sqrt{n|U|^3 L}.
\tag{P4}
$$
Indeed their lengths occur in the original distance list of size at most $n$, by applying $h_i^{-1}$. By [Guth and Katz, Proposition 2.2, arXiv:1011.4105v3, p. 5](https://arxiv.org/pdf/1011.4105v3#page=5) on $U$, the number of ordered equal nonzero distance comparisons is $O(|U|^3\log(2|U|))$ for $|U|\ge2$. Adding $|U|^2$ for zero length and applying Cauchy–Schwarz gives (P4) since $|U|\le n^2$. Smaller cases are immediate.

Let $\ell_x$ count the current sets containing $x$. Discard points with $\ell_x<da/(2E)$, losing at most $dam/2$ incidences. Group the other points by powers of two $\nu\ge1$ with $a/(2\nu)<\ell_x\le a/\nu$. Each nonempty class has $\nu\le 2E/d$. Some class $U$ has
$$
p=\frac{\sum_{x\in U}\ell_x}{am}\gg d u^{1/10},
\qquad u=\nu d/E\le2,\qquad p\nu m\le |U|<2p\nu m .
\tag{P5}
$$
Indeed the mass fractions sum to at least $d/2$ while the sum of $u^{1/10}$ over these dyadic scales is bounded by an absolute geometric series.

Restrict the sets to $U$. For $x\in U$ put $S_x=\sum_{i:x\in A_i}|A_i\cap U|$. We have $\sum_{x\in U} S_x=\sum_i |A_i\cap U|^2\ge p^2 a m^2$. Points with $S_x\ge(p/2)\ell_x m$ account for at least half that lower bound, since the other points contribute at most $(p/2)m\sum_{x\in U}\ell_x$. As $S_x\le am/\nu$, there are at least $p^2\nu m/2$ good points. Choose one whose row of $W(U)$ has at most
$$
O\left(\frac{\sqrt{n(p\nu m)^3 L}}{p^2\nu m}\right)
= O\left(m\sqrt{\nu q L/p}\right)
$$
entries, by (P4). Keep just the indices containing this $x$, with sets $A_i\cap U$. Every point in their union is in that row. Thus the new number of frames $a'$, density lower bound $d'$ and union parameter $E'$ satisfy
$$
a'\ge a/(2\nu),\qquad d'=p/2,\qquad
1\le E'\ll\sqrt{\nu qL/p}.
\tag{P6}
$$
The choice of pin and density control use the same subfamily. Original test sites remain all of $P$.

## 3. Iterating with no hidden dyadic logarithms

Start at $(a_0,d_0,E_0)=(r,d_0,\eta)$ and apply (P5)–(P6) twice, with parameters $\nu_j,p_j,u_j$ and outputs $a_j,d_j,E_j$ for $j=1,2$. The two chosen points need not be distinct. Even if the first pin is deleted from some sets during the second restriction, all final **indices** still belonged to its first subfamily, so (P3) persists.

For $z\in\{1/2,1,2\}$,
$$
\begin{aligned}
d_2^{-4}E_2^2 a_2^{-z}
&\ll (qL)r^{-z}\nu_1^z\nu_2^{1+z}p_2^{-5}\\
&\ll (qL)^{(3+z)/2} r^{-z}\eta^{(1+3z)/2}
  u_1^{(27z-3)/20}u_2^{z+1/2}\\
&\ll (qL)^{(3+z)/2}r^{-z}\eta^{(1+3z)/2}\\
&\ll (qL)^{(3+z)/2} n^{-z}X^{(1+5z)/4}.
\end{aligned}
\tag{P7}
$$
To check the second line, $\nu_2=u_2 E_1/d_1\ll u_2\sqrt{\nu_1 qL}\,p_1^{-3/2}$, $p_2\gg p_1u_2^{1/10}$, $\nu_1\asymp u_1\eta$ and $p_1\gg u_1^{1/10}$. Thus the power of $p_1$ before substituting is $-(13+3z)/2$. Both resulting $u_j$ exponents are positive, and $u_j\le2$. The last line uses $r\gg n\eta/X$, $\eta\ll\sqrt X$.

## 4. The final frame comparison

For the final sets $A_i$ on the $a_2$ indices count
$$
N_{yk}=\#\{i:h_i y\in A_i\cap A_k\},\qquad y\in P .
$$
By Cauchy–Schwarz on their union and then on the $ma_2$ entries,
$$
\sum_{y,k}N_{yk}=\sum_{i,k}|A_i\cap A_k|
\ge d_2^2 a_2^2 m/E_2,\quad
\sum_{y,k}N_{yk}^2\ge d_2^4 a_2^3m/E_2^2.
$$
Apply the upper estimate of [1664, frames §2 through (F4)](../rare-distance-thirteen-forty-eighths-growth-1664/frames.md#2-a-rectangular-estimate-with-a-class-cap-rather-than-a-circle-cap), as transferred in [1682, pinning §4](../rare-distance-cube-root-growth-1682/pinning.md). Its inputs are direct frames with distinct owners, the bound $O(B)$ on fixed displacements at gaps at least $2B+2$, and a cap on all inverse classes, here $R$ from (P3). The upper estimate does not use a density assumption: for fixed $i,j,k$, the count is bounded by sites of $P$ mapped into $P$ by $h_k^{-1}h_i h_j^{-1}h_k$, using injectivity in $y$. Its own class split is made at $2\sqrt{a_2}$, not $2\sqrt r$. After division by $a_2^3 m$ the comparison gives
$$
1\ll d_2^{-4} E_2^2
\left(\frac B{a_2}+\sqrt{\frac B{a_2}}+
\frac{R^2}{a_2^2}+\frac{m^{1/6}\sqrt R}{a_2}\right).
\tag{P8}
$$

Use $B=X/q^4$, $q\ll L$, $X\ll n^{4/11}$. By (P7) the contributions are bounded up to constants as follows.

* The first is at most $L^2 X^{5/2}/(n q^2)\ll L^2 n^{-1/11}$.
* The second is at most $X^{11/8}L^{7/4}/(q^{1/4}\sqrt n)=o(1)$ by (P1).
* For the third use $R^2\ll r+t^2$. For the $r$ part take the penultimate line of (P7) at $z=2$ and multiply by $r$, giving at most $(qL)^{5/2}r^{-1}\eta^{7/2}\ll(qL)^{5/2} X^{9/4}/n$. For $t^2$ use the last line, giving at most $(qL)^{5/2} X^{11/4}t^2/n^2$. Together these are $O(L^5(n^{-2/11}+n^{-1/500}))$.
* For the last use $R\ll\sqrt n$, so $m^{1/6}\sqrt R\ll n^{5/12}$. The result is $O((qL)^2 X^{3/2}n^{-7/12})=O(L^4 n^{-5/132})$.

All four terms vanish. This contradicts (P8).
