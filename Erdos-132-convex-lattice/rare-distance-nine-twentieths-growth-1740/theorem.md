# Shape density and a nine-twentieths bound for rare distances

Let $A$ be a set of $n$ distinct points in the Euclidean plane. Call a positive distance **rare** if it occurs on at least one and at most $n$ unordered pairs of $A$. Write $K(A)$ for the number of distinct rare distances. When the $J$ largest distinct distances exist, let $F_J$ be the graph of all pairs at these distances. Put
$$
\alpha=4501/10000,\qquad L=\log(2n).
$$

**Theorem.** Along every sequence with $n\to\infty$, $K(A)\le n/128$, $J\to\infty$ and $J=O(n^\alpha)$,
$$
e(F_J)=o(nJ).
\tag{1}
$$
Thus all but $o(J)$ of the $J$ largest distances are rare.

**Corollary.** The minimum of $K(A)$ over all $n$-point planar sets, divided by $n^\alpha$, tends to infinity. In particular every such set has $\Omega(n^{9/20})$ rare distances.

This is about growth in [Erdős–Pach #132](https://www.erdosproblems.com/132). It does not settle the two-distance assertion for all finite $n\ge5$. Constants and onset are not evaluated. For prior work see [Mehta's qualitative theorem and credits](https://github.com/dwijm12/erdos-132/tree/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean) and [Davis's power bound](https://itsdavis.com/solved-conjectures/results/erdos-132-rare-distances/). This is a classical argument; there is no claim of priority, external review or formal verification.

## 1. Why control records before comparing shapes?

The [two-pin proof in batch 1732](https://github.com/blakestone-x/math/blob/0b75f9369cc8531149a7b925a4ff241bd64ee208/Erdos-132-convex-lattice/rare-distance-ten-over-23-growth-1732/theorem.md) first suppressed collisions between different shapes, then constrained a single shape. Here we keep one layer of triples with comparable shape frequencies and comparable **within-shape record frequencies**. A comparison with another shape costs the latter frequency, not its whole placement count. The two-pin estimate can already constrain the two frequencies in that layer, before there is any disjointness of the supports.

This reverses the order of the estimates and permits a one-sided incidence bound. We do not split into light and heavy shapes, require distinct owners, remove circular comparisons, or assume nondegenerate comparison loci. A line component has bounded label multiplicity by reflection.

## 2. The ordered pool

Suppose (1) fails. Pass to a subsequence with $D=e(F_J)/n\ge cJ$ for a fixed $c>0$. We may assume $J\ge n^{1/4}$ since [1732](../rare-distance-ten-over-23-growth-1732/theorem.md) handles the smaller growing prefixes. The total number of distinct distances including zero is at most $n/2+K(A)+1\le n$ eventually by counting pairs.

Set $H_0=J\log(2J)$. Use the construction of [1703, §2 and Appendix A](../rare-distance-four-elevenths-manuscript-1703/rare-distances.pdf) with the current $J$: the hereditary bound gives $D\ll H_0$, $D\to\infty$, $H_0/D\ll L$, and deletion of heavily occupied circles costs $O(n^{11/12})=o(nD/H_0)$. All original long witnesses are kept available for the support test. For some degree scale $D/8\le d\ll H_0$, the resulting pool $P$ in horizontal lexicographic order has size $m$ and an integer support-violation degree bound $B$ with
$$
m\gg nD/\sqrt{d H_0}\gg n/L,\qquad
n^{1/4}\ll H_0\ll B\asymp H_0^2/d\ll JL^2\le n^{\alpha+o(1)}.
\tag{2}
$$
The degree includes all steep pairs $|\Delta y|>|\Delta x|/10$. Each circle carries $O(n^{3/4})$ sites; each line carries $O(B)$. Every fixed displacement occurs on $O(B)$ ordered pairs of gap at least $2B+2$ in any ordered subsequence, by the supporting-line argument of 1703, Lemma 3. These conclusions do not use any old power bound on $B$.

Set
$$
\gamma=123/250,\quad t=n^\gamma,\qquad
\sigma=301/2000,\quad s=\lceil n^\sigma\rceil,\qquad
h=429/2000=\tfrac5{14}(\alpha+\sigma),\qquad
\kappa=1-\alpha+\sigma=1751/2500 .
$$
By [the uniform shell theorem](../uniform-radial-shell-weighted-circles-1738/theorem.md) (theorem file SHA-256 `4c60622f288db794c7ed395a14e07720e7fb731fd928d96e6ff75ea8bcedf4a1`), with $Y=P$ and $A=6$ in the notation of that theorem,
$$
\sup_v |P_v|=o(n/L^6),
\tag{3}
$$
where $P_v$ consists of sites on positive-radius circles about $v$ with more than $t$ sites of $P$ each. All its pool hypotheses are listed above.

## 3. A constraint on the density of a single shape

Suppose we have $r_0$ distinct direct isometries $g_i$, with $g_i^{-1}(0)\in P$ and sets $D_i\subseteq g_i(P)$ satisfying
$$
r_0=O(ms),\qquad \sum_i|D_i|\gg r_0 m/L^2,\qquad
\eta=\max(1,|\bigcup_iD_i|/m)\le n^{h+o(1)} .
\tag{4}
$$
Here $r_0\ge1$. Pass to a subsequence where $\log_n r_0\to\rho$ and $\log_n\eta\to e$. Such limits exist after passage since $1\le\eta\le r_0$. Thus $0\le \rho\le1+\sigma$ and $0\le e\le\min(h,\rho)$. We claim
$$
\rho-e<\kappa,\qquad e\ge\max(0,(\rho-\gamma)/3).
\tag{5}
$$

We use the one-pin estimate and motion lemma of [1731](https://github.com/blakestone-x/math/blob/a25681ef853ce384218a048a2b7a69d219454c10/Erdos-132-convex-lattice/three-dimensional-two-pin-motion-1731/theorem.md), **not** its final two-pin substitution. The initial density here can decay as $1/L^2$ and the new $t$ may be smaller than $2\sqrt m$. We change the intermediate cap.

At a pin, if $a$ current frames carry density at least $d_*$ relative to $am$ and union size at most $Em$, [1731, (3)](../three-dimensional-two-pin-motion-1731/theorem.md#1-pinning) retains at least $a/(2\nu)$ frames of density $p/2$ or more in aggregate, with union parameter $E'\ll\sqrt{\nu qL/p}$, $q=n/m\ll L$, $\nu\le2E/d_*$, $p\gg d_*/L$. The bound uses at most $n$ distances including zero and at most $n^2$ frames, both valid here.

Apply this first with $E=\eta$, $d_*=c_0/L^2$ for sufficiently small fixed $c_0>0$. After that pin, keep the $\lfloor n^{49/50}\rfloor$ largest sets if more remain. This cap is less than $m$ eventually, and the average size does not decrease. With
$$
C=\min(49/50,\rho-e),
$$
we have $a_1\ge n^{C-o(1)}$ frames, density $\gg L^{-3}$ and union parameter $E_1\le n^{e/2+o(1)}$.

Freeze inverse classes among these $a_1$ frames. A class $(w,v)$ consists of the indices with $g_i^{-1}w=v$. Classes of size above $2\sqrt{a_1}$ have total membership at most $2a_1$ by [1731, motions (1)](../three-dimensional-two-pin-motion-1731/motions.md). For each membership delete $\{w\}\cup g_i(P_v)$ from that index's set. The total cost is $o(a_1 n/L^6)=o(a_1 m/L^3)$ by (2)–(3). After this trim the density is still $\gg L^{-3}$.

Now pin again. The resulting parameters satisfy
$$
a_2\ge n^{C-e/2-o(1)},\qquad d_2\gg L^{-4},\qquad E_2\le n^{e/4+o(1)}.
$$
The old small classes have size at most $2\sqrt{a_1}\le2n^{49/100}<t$ eventually. In any larger old class $(w,v)$ the common second pin $x$ is different from $w$. Its preimages are distinct since two frames cannot agree at two points. They lie on a positive-radius circle about $v$ with at most $t$ sites of $P$, or else the pin would have been trimmed. Thus every inverse class now has size at most $t$.

Use [1731, motion lemma (M)](../three-dimensional-two-pin-motion-1731/motions.md) with these frames, allowing repeated owners. It gives
$$
1\ll d_2^{-4} E_2^2
\left(B/a_2+\sqrt{B/m}+(B/a_2)^{3/4}
+\sqrt{\log(2a_2)}\,a_2^{-1/4}+t^2/a_2^2+m^{1/6}\sqrt t/a_2\right).
$$
Hence the maximum of the following six limiting upper exponents must be nonnegative:
$$
\alpha-C+e,\quad
(\alpha-1+e)/2,\quad
\tfrac34(\alpha-C)+\tfrac78 e,\quad
-C/4+5e/8,\quad
2\gamma-2C+3e/2,\quad
1/6+\gamma/2-C+e .
\tag{6}
$$

If $\rho-e\ge\kappa$ then $C\ge\kappa$. Substituting $C=\kappa$, $e=h$ gives upper bounds
$$
-179/5000,\quad -1677/10000,\quad -3/80000,\quad
-3283/80000,\quad -1901/20000,\quad -2197/30000 ,
$$
all negative. This proves the first part of (5).

For the second take $\rho=\gamma+\tau$, $\tau>0$, and suppose $e\le\tau/3$. Then $C\ge\gamma+2\tau/3$ since $(2(1+\sigma)+\gamma)/3=931/1000<49/50$. Thus the six exponents in (6) are at most
$$
\alpha-\gamma-\tau/3,\quad (\alpha-1+h)/2,\quad
\tfrac34(\alpha-\gamma)-5\tau/24,\quad
-\gamma/4+\tau/24,\quad -5\tau/6,\quad
1/6-\gamma/2-\tau/3.
$$
These too are negative for $0<\tau\le1+\sigma-\gamma$. For $\rho\le\gamma$ use $e\ge0$. This proves (5).

## 4. Local placement families

Work on all $P$, with $q=n/m$ and $X=B q^4\le n^{\alpha+o(1)}$. Use the [1712 local parts](../rare-distance-forty-one-over-102-growth-1712/placements.md#1-local-parts-and-the-width-sum) of size in $[s,2s)$ covering $\gg m$ sites. They apply since $B=o(m)$ and $16\le s\le2^{-18}B$ eventually by (2). Distances and ranks can refer throughout to the original list of at most $n$ values. Every site of $P$ remains a test.

Pass to an infinite subsequence with one branch fixed. If at least half the covered sites are in parts with at least half their sites on a line, [1717, telescopes §§1–2](../rare-distance-three-sevenths-growth-1717/telescopes.md) applies. Its selection condition holds since $B^2 q^4/(sn)\le n^{2\alpha-\sigma-1+o(1)}=o(1)$. We obtain (4), even with constant density, $r_0=O(m)$ and
$$
\eta\ll\min(X r_0/(ns),\sqrt{X/s}).
$$
The second bound gives $e\le(\alpha-\sigma)/2<h$ and the first gives $\rho-e\ge\kappa$, contradicting (5).

Otherwise take all ordered noncollinear triples within parts where fewer than half the sites are on any line. This gives $M\asymp ms^2$ distinct placements by choosing the first two anchors and then a third off their line. By [1712, placements §1](../rare-distance-forty-one-over-102-growth-1712/placements.md), $\gg Mm$ placement-test incidences have rank width at most $W=\lceil C_1 q\sqrt{Bs}\rceil$ for a sufficiently large constant $C_1$. Record the three squared distances in order. A record at one noncollinear placement determines the test uniquely. The number of possible records in all is
$$
V\ll nW^2\le n^{1+\alpha+\sigma+o(1)} .
\tag{7}
$$

## 5. A single density layer

Use all incidences of width at most $W$ from §4. Group them by the following two dyadic integers $R,D_*$:
* the number of placements of the incident ordered shape in the entire family lies in $[R,2R)$;
* among that shape's placements, the number carrying this same record in the width-restricted family lies in $[D_*,2D_*)$.

An ordered shape is up to arbitrary Euclidean isometry, including reflection. There are $O(L^2)$ layers, so choose one of mass $N\gg Mm/L^2$. There are at most $M/R$ represented shapes. Also $R=O(ms)$ since at a given first anchor there are fewer than $2s$ choices for the second and at most two positions for the third once shape and first two anchors are fixed.

Some represented shape carries $\gg Rm/L^2$ incidences in this layer. Normalize each placement of it by a direct isometry sending the first anchor to zero and the second to the positive horizontal axis. Keep the normalized third-anchor position of greater layer mass, choosing either at a tie. This retains $\gg Rm/L^2$ incidences on $R/L^2\ll r_0\le2R$ frames. The frames are distinct since each determines the placement by pulling back the same normalized ordered triple. Let $D_i$ be the retained test images at those frames.

All records of the chosen shape in the layer together number at most $2Rm/D_*$ **without multiplicity**, since each occurs at least $D_*$ times before the orientation split. A record determines a unique image after orientation. Consequently $\eta\ll R/D_*$, including the maximum with one since $D_*\le2R$.

For a second bound, use the short rank windows of [1717 §3](../rare-distance-three-sevenths-growth-1717/theorem.md#3-the-two-shape-branches). Split the original rank list into blocks of length $W$, shortening the last. Within a block of first ranks all three distances to the fixed normalized anchors belong to that and the two neighboring blocks. The three-point estimate of [Solymosi and Zahl, §1.1, p. 3](https://arxiv.org/pdf/2211.13294#page=3) gives $O(W^{12/7})$ images there, including any anchors by adding back at most three. Thus $\eta\ll qW^{5/7}\le n^{h+o(1)}$. The anchors are noncollinear; no such estimate was used on the collinear parts.

We have (4). Take a common subsequence so $\log_n R,\log_n D_*,\log_n\eta$ converge to $\rho,\nu,e$ respectively. In particular $\log_n r_0\to\rho$ and $e\le\rho-\nu$. Applying (5) gives
$$
\nu<\kappa,\qquad
\nu\le\min(\rho,(2\rho+\gamma)/3).
\tag{8}
$$

## 6. Collision upper bound and contradiction

Return to the **entire** layer: the selected shape and orientation in §5 served only to constrain $R,D_*$. Let $Q$ count ordered pairs of incidences in this layer with the same record, including identical incidences. The [one-sided comparison bound](comparisons.md) gives, for $1\le b=M/R\le M\le n^2$ eventually and $\varepsilon=1/50000$,
$$
\frac{N^2}{V}\le Q\ll
M D_* \left(m+b+(mb)^{2/3}+n^{2\varepsilon} m^{10/21} b^{19/21}\right).
\tag{9}
$$
The lower bound is Cauchy–Schwarz. In the upper bound the $m$ term also pays for all same-shape pairs. Crucially, for a first placement and test an opposing shape can occur at most $2D_*$ times in this layer, even if the shape has many more placements. All terms refer to the same layer.

The left side has lower exponent $3+3\sigma-\alpha$ by (7), since $M=n^{1+2\sigma+o(1)}$ and $N\gg Mm/L^2$. Subtract this exponent from the four on the right. The differences in order are
$$
\begin{aligned}
&\nu-\kappa<0,\\
&\alpha+\sigma-1+\nu-\rho\le -1997/5000,\\
&\alpha+\sigma/3-2/3+\nu-2\rho/3\le -3/1250,\\
&\alpha+17\sigma/21-13/21+2\varepsilon+\nu-19\rho/21
 \le -19/87500 .
\end{aligned}
$$
For the last two use (8): $\nu-2\rho/3\le\gamma/3$ and $\nu-19\rho/21\le2\gamma/21$, by splitting at $\rho=\gamma$. Every inequality has strictly negative limiting difference along the chosen subsequence. Thus the right side is $o(N^2/V)$, contradicting (9). This proves (1).

Each nonrare length contributes more than $n$ edges, so the final assertion of the theorem follows. If $K(A)=O(n^\alpha)$ on a sequence, take $J=\max(2K(A)+2,\lceil n^{1/4}\rceil)$. Two fixed sites show that $b$ positive distances permit at most $2b^2+2$ sites; since $\alpha<1/2$ the prefix exists eventually. At least half its lengths would be nonrare, a contradiction. This proves the corollary since $\alpha-9/20=1/10000>0$.

**Checks.** Run `python3 verify.py` with assertions enabled. The exponent ledger and finite comparison tests are diagnostic, not formal verification or an extrapolation from finite data.
