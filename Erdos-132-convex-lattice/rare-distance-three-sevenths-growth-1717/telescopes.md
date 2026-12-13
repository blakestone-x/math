# Telescoping rank spans on a line and the shell cap

Use [theorem (2)](theorem.md) with $P\subseteq Y$, $m=|P|\gg n/L^3$, $q=n/m$, $X=Bq^4$. Rebuild the groups and local parts of [1712, placements §1](../rare-distance-forty-one-over-102-growth-1712/placements.md) on $P$ with $16\le s\le 2^{-18}B$, $s\to\infty$. In a full consecutive group $b$ of $B$ sites let $c_b$ count the active disk columns. A column is a test in $P$ and a cut between successive original distance ranks; it is active if both bits occur at group sites not steep to that test. The packing gives
$$
\sum_b c_b\ll nm,\qquad
\text{disagreements per pair in one local part}\ \ll\sqrt{s/B}\ c_b
\tag{T1}
$$
on active columns. Each part has size in $[s,2s)$ and the number per group is at most $B/s$. Their total size is $\gg m$. The test set is all of $P$.

## 1. Consecutive triples on two halves

Suppose parts with at least half their sites on a chosen line contain $\gg m$ sites in total. The line can differ from one part to the next. In each such part order the chosen line's sites along that line, split into two consecutive halves with sizes differing by at most one, and use the ordered triples of consecutive sites **within** each half. There are $M\asymp m$ distinct placements. They need not be disjoint.

For each test $z$ and each such part, distances from $z$ are monotone on at least one whole half. Indeed squared distance along the line has its unique minimum at the projection of $z$ and is monotone on either side. The two closed intervals spanned by the halves are disjoint, so one avoids that minimum in its interior. Choose one monotone half and keep only its triples at this test. Each half supplies $\gg s$ triples, so we retain $\gg Mm$ placement-test incidences before exclusions.

Exclude the test for that part when steep to either endpoint of the chosen half. There are at most $4B$ exceptional tests per part, even though the choice depends on the test, by counting steep neighbors of the four fixed endpoints. Each costs $O(s)$ incidences, a total $O(mB)=o(Mm)$. No condition on steepness to interior sites is needed.

For a remaining test, let $r_1,\ldots,r_j$ be the monotone distance ranks on its chosen half. The sum of the triple widths on the half is
$$
\sum_{i=1}^{j-2}|r_{i+2}-r_i|\le 2|r_j-r_1|.
$$
Each unit of the endpoint rank difference is a disagreement in an active column because the endpoints are not steep to the test. Sum this over tests, using both possible halves and (T1). Each part costs $O(\sqrt{s/B}\ c_b)$. Hence the total width is
$$
O\left(\sum_b\frac Bs\sqrt{s/B}\ c_b\right)
=O(mn\sqrt{B/s}).
$$
It follows that $\gg Mm$ incidences have width $O(q\sqrt{B/s})$. Each distinct triple record allows at most two tests per placement, so we have $\gg Mm$ records with placement multiplicity, supported on at most
$$
V\ll n q^2 B/s
$$
ordered rank triples.

## 2. Extracting the frame family

For two noncongruent ordered collinear triples there are at most $O(B)$ shared records by [1712, placements §3](../rare-distance-forty-one-over-102-growth-1712/placements.md). This uses only the collinear equation in the two squared-distance differences and the line cap in $P$, not how tests were chosen. Assume
$$
B^2 q^4/(sn)=o(1).
\tag{T2}
$$
Then $VB/m^2=o(1)$. Assign each record to one of its most frequent ordered shapes and erase it on the others. As in [1712, placements §2](../rare-distance-forty-one-over-102-growth-1712/placements.md), a record with $a$ placements and largest shape count $b$ makes at least $a(a-b)$ ordered cross-shape pairs. Cauchy–Schwarz bounds total erasures by $O(\sqrt{V M^2 B})=o(Mm)$. Supports now separate by shape. Dropping shapes whose support exceeds a sufficiently large constant times $V/M$ times their placement count removes an arbitrarily small fraction of the placements. Some remaining shape retains $\gg m$ records per placement on average.

Normalize each of its $r$ placements by a direct isometry $g_i$ sending the first anchor to zero and the second to the positive horizontal axis. The third anchor is fixed too, by ordered collinearity. The distinct placements give distinct isometries with $g_i^{-1}(0)\in P$. Take $D_i\subseteq g_i(P)$ to be the images of the retained tests. Each record now permits at most two normalized images, so the union has size $O(Vr/M)$. The first two ranks alone bound it by $O(nq\sqrt{B/s})$. Thus
$$
r=O(m),\qquad \sum_i |D_i|\gg rm,\qquad
\eta=\max(1,|\bigcup_i D_i|/m)\ll
\min\left(\frac{Xr}{ns},\sqrt{X/s}\right).
\tag{T3}
$$
In fact $V/(Mm)\ll X/(ns)$ and $nq\sqrt{B/s}/m=\sqrt{X/s}$. As before, the maximum with one is harmless by the mass bound.

## 3. Uniform shell estimate

For $v\in\mathbb R^2$ write $Y_v$ for the sites of $Y$ on positive-radius circles centered at $v$ with more than $t=2\sqrt n$ sites of $Y$ each. We prove
$$
\sup_v |Y_v|=o(n/L^2).
\tag{T4}
$$
Otherwise choose violating centers along a subsequence and take a dyadic range of occupancies $(T,2T]$, $T=2^j t$, $j\ge0$, whose sites have number $m\gg n/L^3$. There are only $O(L)$ nonempty ranges. Use those sites as $P$; then $q\ll L^3$, $X\ll n^\alpha L^6$, and $P$ is on $k\le m/T$ such circles. In particular $v\notin P$ and $T\le C'n^{3/4}$. Use $s=\lceil n^\zeta\rceil$ with
$$
\zeta=
\begin{cases}
1/10,&T\le n^{3/5},\\
1/5,&T>n^{3/5}.
\end{cases}
$$
Both choices are admissible by (2). For powers write $\rho_-,\rho_+$ for $(1/2,3/5)$ or $(3/5,3/4)$ respectively, so $n^{\rho_-}\le T\ll n^{\rho_+}$. The change of size for high $T$ is important for the point term in the lifted count.

**Radial case.** If parts with at least half their sites on a line through $v$ carry at least half the covered sites, use §§1–2 on these lines. Condition (T2) holds since $2\alpha-\zeta-1<0$. All $w_i=g_i(v)$ are on the horizontal axis. Every one occurs at most $2T$ times: its owner lies on the original circle about $v$ of radius $|w_i|$, and the images of the owner and $v$ fix the direct frame. Every $D_i$ lies on circles about $w_i$ of radii from the same $k$ values.

Lift $(x,y)$ to $(x,x^2+y^2)$, with at most two preimages. The supporting circles give lines with distinct center-radius labels exactly as in [1712, concentration §2](../rare-distance-forty-one-over-102-growth-1712/concentration.md). Their total weight is $rk$ and each weight at most $2T$. The weighted point–line estimate on the lifted normalized union, divided by $rm$, gives
$$
1\ll\left(\frac{T\eta^2k^2}{rm}\right)^{1/3}+
\frac{T\eta}{r}+\frac{k}{m}.
$$
Using $k\le m/T$ and **both** bounds in (T3), the cube of the first term is
$$
O\left(\frac{(X/s)^{3/2}}{qT}\right).
$$
The second term is $O(TX/(ns))$. Their powers before logarithms are at most $3(\alpha-\zeta)/2-\rho_-$ and $\rho_++\alpha-1-\zeta$, respectively. For both ranges these are negative. Also $k/m\le1/T=o(1)$.

**Nonradial case.** Otherwise the remaining parts supply $M\asymp ms$ ordered pairs noncollinear with $v$, since at least half the sites of such a part are off the radial line of any first anchor. For these pairs use [1712, concentration §§3–4](../rare-distance-forty-one-over-102-growth-1712/concentration.md) unchanged: keep the original narrow pair records, of width $O(q\sqrt{Bs})$, then one weak order between test and owner radii. There are $\gg Mm$ incidences on $V\ll nq\sqrt{Bs}$ distinct points in squared-distance coordinates. Each placement and test radius gives at most one copy of a nondegenerate ellipse in the four-dimensional family there. Each point on it comes from at most one such test for that placement and radius. The order resolves the reciprocal radius choice including ties, hence an ellipse has weight at most $4T$. The total weight is at most $Mk\le n^2$ eventually. By the weighted four-dimensional estimate [1712, conics (Q1)](../rare-distance-forty-one-over-102-growth-1712/conics.md),
$$
1\ll \frac{V^{2/3}(Mk)^{2/3}T^{1/3}
+n^{2\varepsilon}V^{1/2}(Mk)^{7/8}T^{1/8}
+VT+Mk}{Mm}
$$
with $\varepsilon=1/5000$. After substituting $k\le m/T$, the respective powers before logarithms are at most
$$
(\alpha-\rho_-)/3,\quad
(2+2\alpha+\zeta-6\rho_-)/8+2\varepsilon,\quad
\rho_+-1+(\alpha-\zeta)/2,\quad -\rho_-.
$$
They are strictly negative for both ranges. This also gives a contradiction, proving (T4).
