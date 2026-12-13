# A concentration recursion using the normalized circles

Use the ordered pool $Y$ of [the prefix proof](theorem.md), with $\alpha=4/11$. For a center $v$ and $u>0$, let $Y_v(u)$ be the sites on positive-radius circles centered at $v$ having more than $u$ sites of $Y$ each. Our goal is
$$
\sup_v |Y_v(n^{499/1000})|=o(|Y|).
\tag{C1}
$$
All counts for this statement are on the original pool $Y$, not a successively thinned pool.

## 1. One implication

Suppose uniformly in $v$ that $|Y_v(C n^\rho)|=o(|Y|)$ for a fixed $C>0$. If the same conclusion fails at $n^\gamma$ for $\gamma<\rho$, pass to a subsequence and choose centers $v$ realizing a positive fraction there. Taking only the sites on shells of $Y$-occupancy in $(n^\gamma,Cn^\rho]$ leaves a subset $Y'$ of a fixed positive proportion. It lies on $k\le n^{1-\gamma}$ circles each containing at most $R_0=Cn^\rho$ sites of $Y'$.

Use [the concentric extraction](theorem.md#3-rank-records-and-selection-of-a-common-shape) with $s=\lceil n^\sigma\rceil$. For clarity, the required shared-record cap there is $C_*=O(k)$ by [1682 §3](../rare-distance-cube-root-growth-1682/theorem.md#3-the-extraction-used-on-restrictions-of-the-pool). In the collinear case a line meets at most $2k$ sites. A quadratic not containing a supporting circle meets at most $4k$. If the quadratic locus is a circle and more than $2k$ records are common, both the test circle and its image under the comparison similarity must be supporting circles, because each realized record requires a distinct test in each. Both centers equal $v$. The reciprocal-radius comparison in the cited argument gives opposite strict radius orders, impossible under the common weak order. This bound concerns **actual** test records and is independent of the unrestricted aggregate lemma.

We use $\alpha+\sigma-\gamma<0$, so $Xs C_*/n=o(1)$ as required for (5) of the prefix proof. By (6) there, with $U=\bigcup_i D_i$ and $m=|P|$,
$$
\sum_i|D_i|\gg rm,\qquad |U|\le m\eta,\qquad
\eta\ll \min(Xsr/n,\sqrt{Xs}),\qquad X\ll n^\alpha.
\tag{C2}
$$
Each $D_i$ is supported on the circles centered at $w_i=h_i(v)$ with radii in the same list of $k$ positive values. Each center occurs at most $R=\lceil 16R_0/s^2\rceil\ll n^{\rho-2\sigma}$ times, using $\rho-2\sigma\ge0$.

## 2. The weighted circle incidence count

For $a$ planar points and $b$ distinct positive-radius circles we use
$$
I\ll_\varepsilon a^{2/3}b^{2/3}
+a^{6/11}b^{9/11+\varepsilon}+a+b
\tag{C3}
$$
with $\varepsilon=1/5000$. This follows from [Sharir and Zahl, *Cutting Algebraic Curves into Pseudo-segments and Applications*, Theorem 1.3, §3.2, arXiv:1604.07877v1, p. 14](https://arxiv.org/pdf/1604.07877v1#page=14) ([journal version](https://doi.org/10.1016/j.jcta.2017.02.006)). The family of arbitrary circles has dimension three, degree two and bounded complexity, explicitly noted on p. 13. Distinct circles do not share any irreducible component. The authors' family dimension parameter is 3 here, unrelated to our integer $s$.

For $1\le j\le R$ use just the centers appearing at least $j$ times. Let $b_j$ be the number of circles formed by these centers and the $k$ radii. Each of these lists is a **set** of distinct circles: equal radii at different centers and different radii at one center produce different circles. We have $\sum_j b_j=rk$ and $b_j\le n^2$. For each center $w$, every $D_i$ with $w_i=w$ is supported on its list. Consequently $\sum_i|D_i|$ is bounded above by the sum of the incidences of $U$ with the lists over $j$, counting the required center multiplicities. Zero-size lists cause no problem.

Use $b_j^\varepsilon\le n^{2\varepsilon}$ for positive $b_j$ and $\sum_j b_j^\beta\le R^{1-\beta}(rk)^\beta$ for $0<\beta<1$. Applying (C3) and dividing by $rm$ in (C2), we obtain
$$
1\ll
\left(\frac Rr\frac{\eta^2 k^2}{m}\right)^{1/3}
+n^{2\varepsilon}\left(\frac{R^2}{r^2}\frac{\eta^6 k^9}{m^5}\right)^{1/11}
+\frac{R\eta}{r}+\frac{k}{m}.
\tag{C4}
$$
No estimate replaces the number of distinct centers by $r/R$; $R$ is an upper bound on multiplicity, not an assertion of uniform multiplicity.

## 3. Four strict transfers

In (C4) use $\eta/r\ll Xs/n$, $\eta\ll\sqrt{Xs}$, $m\gg n/L$ and $k\le n^{1-\gamma}$. The cube of the first term, the eleventh power of the second, and the third are bounded respectively by
$$
O\left(L n^{\rho+3\alpha/2-\sigma/2-2\gamma}\right),\qquad
O\left(L^5 n^{2\rho+4\alpha+2-9\gamma+22\varepsilon}\right),\qquad
O\left(n^{\rho+\alpha-\sigma-1}\right).
$$
Indeed $R\eta^2/r\ll R(Xs)^{3/2}/n$ and $R^2\eta^6/r^2\ll R^2(Xs)^4/n^2$. The fourth term is $O(Ln^{-\gamma})$. The following exponents are exact; decimals in the first three columns are finite rational numbers. The remaining columns give **110000 times** the exponents for (5), the cube, the eleventh power and the third term.

| $\rho$ | $\gamma$ | $\sigma$ | selection | cube | eleventh | third |
|---:|---:|---:|---:|---:|---:|---:|
| .75 | .60 | .21 | −2900 | −1050 | −48516 | −10600 |
| .60 | .54 | .15 | −2900 | −1050 | −22116 | −20500 |
| .54 | .51 | .14 | −700 | −500 | −5616 | −26000 |
| .51 | .499 | .125 | −1140 | −555 | −1326 | −27650 |

In all cases $\rho-2\sigma>0$, $\sigma<1/4$ and $\gamma>0$. Thus each row contradicts (C4) when the corresponding conclusion fails. Start with the circle cap $C'n^{3/4}$ for $Y$ from its construction. After the first row the upper-threshold constant can be taken as one. This proves (C1), without needing a fixed center that works across different restrictions.
