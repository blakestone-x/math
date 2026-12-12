# Using distinct distances inside the short cells

**Asymptotic addendum to the grid and arc estimate for Erdős–Pach #132.** Let $r(n)$ be the minimum number of positive distances occurring on at most $n$ unordered pairs among $n$ distinct planar points. We use §§1–4 of [the companion grid-and-arc proof](theorem.md) (in particular the shared-support contraction and linear layer estimate), but change the way the grid controls the active set. This does **not** replace its explicit numerical threshold.

Suppose every $u$-point planar set has at most $D u^\beta$ unit pairs, for fixed $D>0$ and $1<\beta\le4/3$. Put $b=\beta-1$ and $\lambda=b\log_2 3$. Then
$$
r(n)=\Omega_{D,\beta}\left(
\frac{(\log n)^{1/\lambda}}{(\log\log n)^{1+1/\lambda}}
\right).
$$

**Proof.** Suppose there are at most $K\ge1$ rare distances, and use the notation of the companion proof. At the sizes below the number of distances exceeds $K$ by the two-anchor bound $n\le2t^2+2$ for $t$ distances. Thus the smallest rich length $\delta$ exists. There are more than $n$ pairs at this length. Write $m$ for the number of their endpoints, counting each site only once.

Choose the translated grid of side $2\sqrt2\,\delta$ as in §1, capturing more than $9n/16$ such pairs within squares. In every one of the sixteen half-open subcells per square, all internal distances are strictly below $\delta$, and there are at most $K$ distinct positive distances there. Let $u$ count endpoints in one subcell. For $u\ge2$, using two of them as anchors gives $u\le2K^2+2$. By [Guth and Katz, Theorem 1.1](https://arxiv.org/pdf/1011.4105v3#page=1), a planar set of $u$ distinct points determines $\gg u/\log u$ distances. This applies after any rescaling, with no separation or position hypothesis. Decreasing the constant covers any bounded range $u\ge2$ (and counting zero if needed changes the upper count from $K$ to at most $K+1\le2K$). Consequently
$$
u\ll K\log u \le K\log(2K^2+2)\ll K\log(2K).
$$
The resulting bound also holds for $u=0,1$ without using the theorem. Thus each original square contains $m_i\le C K\log(2K)$ endpoints with an absolute $C$. Applying the unit-pair bound at scale $\delta$ gives
$$
9n/16<D\sum_i m_i^{1+b}
\le D\,m\,(C K\log(2K))^b,
\qquad m>c n (K\log(2K))^{-b}
$$
for $c=9/(16 D C^b)>0$.

Take $L=\lceil 2+2(K\log(2K))^b/c\rceil$. Then $m>2n/L$, exactly the input needed in §3. All band estimates there require only $L\le J$, preserved by $J=[L(6\cdot46656 I+K+3)]^3$. With $I_0=3$ and $M=\lceil\log_2 L\rceil$, the recurrence in §4 gives
$$
\log I_M\ll_{D,\beta} 3^M\log(2K)
\ll_{D,\beta} K^\lambda(\log(2K))^{1+\lambda}.
$$
Indeed $\log I_{t+1}\le3\log I_t+O_{D,\beta}(\log(2K))$ and $3^M\le3L^{\log_2 3}$. Thus all thresholds $n\ge2^{51000}J^{27000}$ hold, and the same contradiction follows, whenever $\log n\ge C_{D,\beta}K^\lambda(\log(2K))^{1+\lambda}$. For $y=\log n$ large, choose $K$ to be the floor of $c' y^{1/\lambda}/(\log y)^{1+1/\lambda}$ for a sufficiently small fixed $c'>0$: then $\log(2K)\le(1+1/\lambda)\log y$, so the condition is met. This proves the assertion.

**Two choices of input.** The [Ágoston–Pálvölgyi bound, Theorem 1](https://arxiv.org/pdf/2006.06285v3#page=1) allows $\beta=4/3$, giving exponent $3/\log_2 3$ on $\log n$ with the displayed log-log denominator. [OpenAI's planar unit-distance theorem](https://github.com/openai/math/blob/231fff3d84657fd4e36282e32c099d048bbe6b68/lean/OAI/Geometry/UnitDistances/Main.lean#L126-L136) supplies $1\le\beta<4/3$ for [unordered Euclidean unit pairs](https://github.com/openai/math/blob/231fff3d84657fd4e36282e32c099d048bbe6b68/lean/OAI/Geometry/UnitDistances/Basic.lean#L3-L25). Increasing $\beta$ strictly above 1 if needed, we get $1/\lambda>3/\log_2 3$. Absorbing the denominator with any smaller positive saving yields
$$
r(n)=\Omega((\log n)^{3/\log_2 3+\eta})\qquad\text{for some }\eta>0 .
$$
Here $3/\log_2 3\approx1.893$. This final rate uses both external theorems and does not specify a numerical $\eta$. This is a classical deduction, not an independently formalized proof or an all-sizes resolution.

