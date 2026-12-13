# Two uniform shell estimates at the larger prefix scale

Assume the ordered pool and notation of [theorem, §1](theorem.md#1-the-ordered-pool). For a point $u$ let $P_u(g)$ denote all sites of $P$ on positive-radius circles about $u$ each carrying more than $n^g$ sites of $P$.

**Lemma.** At the exact powers
$$
\alpha=10001/20000,\qquad G=257/500,\qquad C=133/250,\qquad
\lambda_*=39/5000
$$
we have, uniformly in $u$,
$$
|P_u(G)|=o(n/L^6),\qquad
|P_u(C)|=o(n^{1-\lambda_*}).
\tag{S1}
$$
The second estimate, not merely a little-oh of $n$, will pay for a polynomial number of centers.

## 1. The two shell sizes

We use the **argument**, not the numerical conclusion, of [1738, §§1–5](../uniform-radial-shell-weighted-circles-1738/theorem.md). A violation of either estimate along a subsequence picks one center per set. Split the relevant circles into dyadic occupancy bands $(U,2U]$ beginning at $n^g$, $g=G$ or $C$. The number of bands is $O(L)$. Some band carries a subset of $m'$ sites with
$$
m'\gg n/L^7\quad(g=G),\qquad
m'\gg n^{1-\lambda_*}/L\quad(g=C).
$$
The center is not in this subset. Rebuild the groups and parts in its inherited order, retaining the original support information. The uniform line, circle, steep-degree, distance-list and long-gap bounds in theorem §1 hold for this subsequence as required. Put
$$
\lambda=0\ \text{or}\ \lambda_*\ \text{respectively},\qquad
q'=n/m'\le n^{\lambda+o(1)},\qquad
X'=B(q')^4\le n^{x+o(1)},\qquad x=\alpha+4\lambda.
$$
Use the following exponents, written as terminating decimals for exact rationals, with $\zeta$ the exponent of the part size $s'=\lceil n^\zeta\rceil$ and $n^{\rho_-}\le U\ll n^{\rho_+}$:
$$
\begin{array}{c|c|c|c|c}
g&\lambda&\zeta&\rho_-&\rho_+\\ \hline
.514&0&.080&.514&.570\\
.514&0&.270&.570&.750\\
.532&.0078&.109&.532&.570\\
.532&.0078&.285&.570&.750
\end{array}
$$
At $U=n^{.570}$ use the lower range. The upper end follows from the circle bound in theorem §1. In all rows $B=o(m')$, $s'\to\infty$ and $s'=o(B)$, since $B\gg n^{2/5}$. The number of supporting radii is at most $k=m'/U$. As $s'=o(n^{\rho_-})$, the curve weights in the radial and nonradial arguments of 1738 are bounded in total by $n^3$ and $n^2$, respectively, eventually.

## 2. Substitution with the actual size loss

Here are the bounds needed to run that argument with $m'$ smaller than $n$ by up to a power. All power displays omit $o(1)$. Set $\varepsilon=1/50000$.

**Radial extraction.** If the radial-line parts dominate, 1738 §2 uses rank telescoping on the lines through $u$, then erases cross-shape records, needing
$$
B^2(q')^4/(s'n)=o(1).
$$
Its $r=O(m')$ normalized frames carry total mass $\gg rm'$ and have relative union parameter
$$
\eta\ll\min(X' r/(ns'),\sqrt{X'/s'}).
$$
The repeated-direction pruning of 1738 §3 needs $\eta B/m'=o(1)$ and $\eta B/r=o(1)$. Removing equal centers in §4 needs $U\eta/r=o(1)$. Together these require negativity of
$$
\alpha+x-\zeta-1,\qquad
\alpha+(x-\zeta)/2-1+\lambda,\qquad
\rho_++x-1-\zeta .
\tag{S2}
$$
Indeed extraction and the second pruning condition have the same upper power. As in 1738, the large absolute constant in the pruning is chosen first so its reciprocal costs only a small fixed fraction of the mass.

**Radial opposite circles.** The resulting weighted circle estimate, 1738 (7), has total weight at most $r^2k$, maximum weight $O(U\eta)$ and normalization factor $\eta/(r^2m')$. The first term cubed, second term raised to the eleventh power, and last two terms are bounded up to constants by
$$
\frac{(X'/s')^3}{q'nU},\qquad
n^{33\varepsilon}\frac{(X'/s')^{17/2}}{(q')^4 U^7},\qquad
U(X'/(ns'))^2,\qquad \sqrt{X'/s'}/U.
$$
For the first two, the bounds before using the two caps are proportional to $\eta^4 m'/(r^2 U)$ and $n^{33\varepsilon}\eta^{13}(m')^4/(r^4U^7)$. Substitute $\eta/r\ll X'/(ns')$ and then $\eta\ll\sqrt{X'/s'}$. In particular the **net** powers of $q'$ are positive, $11$ and $30$; no lower bound on $q'$ is used in their denominators. Thus the four upper powers are
$$
3(x-\zeta)-1-\lambda-\rho_-,\qquad
33\varepsilon+\tfrac{17}2(x-\zeta)-4\lambda-7\rho_-,\qquad
\rho_++2(x-\zeta)-2,\qquad
(x-\zeta)/2-\rho_- .
\tag{S3}
$$

**Nonradial ellipses.** Otherwise use 1738 §5. Here $M\asymp m's'$ ordered pairs yield $\gg Mm'$ incidences at
$V\ll nq'\sqrt{Bs'}$ record points. The same common weak radius order, including ties, bounds an ellipse's weight by $4U$ and total weight by $Mk$. After division by $Mm'$ the terms
$$
V^{2/3}(Mk)^{2/3} U^{1/3},\qquad
n^{2\varepsilon} V^{1/2}(Mk)^{7/8} U^{1/8},\qquad VU,\qquad Mk
$$
have respective upper powers
$$
(x-\rho_-)/3,\qquad
(2+6\lambda+2\alpha+\zeta-6\rho_-)/8+2\varepsilon,\qquad
\rho_+-1+(\alpha-\zeta)/2+3\lambda,\qquad
-\rho_- .
\tag{S4}
$$
For example the first term after cubing and division by $(Mm')^3$ is $O(B(q')^4/U)$. These estimates all use $m'=n/q'$ before bounding $q'$.

In the four rows of §1, the maxima of (S2), (S3), (S4), in that order, are
$$
\begin{array}{c|rrr}
\zeta&\max{\rm(S2)}&\max{\rm(S3)}&\max{\rm(S4)}\\ \hline
.080&-199/20000&-5383/200000&-179/400000\\
.270&-399/20000&-18199/40000&-7479/400000\\
.109&-31/4000&-33083/200000&-1/4000\\
.285&-3/800&-143/320&-4389/400000
\end{array}
$$
Thus both branches give the same contradictions as in 1738, proving (S1). There is no summation over centers here: each contradiction permits an arbitrary sequence of centers.
