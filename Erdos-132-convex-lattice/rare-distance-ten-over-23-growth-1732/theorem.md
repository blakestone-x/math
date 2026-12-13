# A 69/158 rare-distance exponent from two pins

Call a positive distance rare in an $n$-point planar set $A$ if it occurs on between one and $n$ unordered pairs. Let $K(A)$ count the distinct rare distances. Write $F_J$ for the graph of all pairs at the $J$ largest distinct distances, whenever these exist. Set
$$
L=\log(2n),\qquad \alpha=\frac{69}{158},\qquad f(n)=n^\alpha/L^8 .
$$

**Theorem.** Along every sequence with $n\to\infty$, $K(A)\le n/128$, $J\to\infty$ and $J=O(f(n))$,
$$
e(F_J)=o(nJ).
\tag{1}
$$
Hence all but $o(J)$ of the $J$ largest distances are rare.

**Corollary.** The minimum of $K(A)$ over planar sets of $n$ distinct sites, divided by $f(n)$, tends to infinity. In particular every such set has $\Omega(n^{10/23})$ rare distances.

This concerns the growth question in [Erdős–Pach #132](https://www.erdosproblems.com/132), not the two-distance assertion at every finite size. Constants and onset are not evaluated. See [Mehta's Lean development with prior credits](https://github.com/dwijm12/erdos-132/tree/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean) for qualitative divergence and [Davis's research note](https://itsdavis.com/solved-conjectures/results/erdos-132-rare-distances/rate/) for a power estimate. This is a classical argument, not a claim of priority, formal verification or external review.

The starting point is [the ordered-window argument, batch 1717](../rare-distance-three-sevenths-growth-1717/theorem.md) at [8a22e436](https://github.com/blakestone-x/math/commit/8a22e4363e61d64a7296a9518e8d7a8d66113a52). We retain both geometric branches and change the parameters. Instead of the three pins in that argument, we use [the two-pin theorem](../three-dimensional-two-pin-motion-1731/theorem.md) and its [skew-line motion bound](../three-dimensional-two-pin-motion-1731/motions.md), with theorem and motion file SHA-256 respectively
`166782aba43459aee6a95079b35a376c8642c78c3f16823ccb33b0a772d7d02c` and `f343120acc7439d8a029ea1ec48133196d466d38ee8c9b4884ae4af11dbc967f`. The power gain over that window argument is $140/28993$. We check all the parameter-sensitive inequalities below.

## 1. The ordered pool

Suppose (1) fails. On a subsequence $D=e(F_J)/n\ge cJ$, $c>0$ fixed. We may suppose $J\ge n^{1/4}$; [1717](../rare-distance-three-sevenths-growth-1717/theorem.md) already covers smaller growing prefixes. The number of distances of $A$ including zero is at most $n/2+K(A)+1\le n$ eventually by counting pairs.

Put $H_0=J\log(2J)$. The common pool construction of [1717 §2](../rare-distance-three-sevenths-growth-1717/theorem.md#2-common-estimates) applies: the hereditary bound gives $D\ll H_0$, we have $D\to\infty$, $H_0/D\ll L$ and circle trimming costs $O(n^{11/12})=o(nD/H_0)$. The support test retains all the original long witnesses. For a degree scale $D/8\le d\ll H_0$ we have an ordered pool $Y$ with undirected violation-degree bound $B$ including steep pairs, where
$$
|Y|\gg nD/\sqrt{d H_0}\gg n/L,\qquad
n^{1/4}\ll H_0\ll B\asymp H_0^2/d\ll JL^2\ll n^\alpha L^{-6}.
\tag{2}
$$
Each circle carries $O(n^{3/4})$ of its sites. In every ordered subsequence each line contains $O(B)$ sites and each fixed displacement occurs on $O(B)$ ordered pairs of index gap at least $2B+2$. No earlier numerical power bound on $B$ is being used.

On $P\subseteq Y$ with $m=|P|\gg n/L^3$, let $q=n/m$, $X=Bq^4$. Rebuild groups and local parts as in [1712, placements §1](../rare-distance-forty-one-over-102-growth-1712/placements.md). These require only $B=o(m)$ and eventually $16\le s\le 2^{-18} B$ for the part parameter $s$. The parts are of sizes in $[s,2s)$ and cover $\gg m$ sites. All sites of $P$ remain tests, and distance ranks are those of $A$.

## 2. Frame extraction on the full pool

For $P=Y$ take
$$
\sigma=15/158,\qquad s=\lceil n^\sigma L^5\rceil,\qquad
h=30/158=\tfrac5{14}(\alpha+\sigma).
$$
This size is admissible by (2). Using $q\ll\sqrt{dH_0}/D\ll L$ and $D\gg J$, we get
$$
X\ll H_0^5/D^4\ll n^\alpha L^{-3},\qquad
X/\sqrt q\ll H_0^{15/4} d^{3/4}/D^{7/2}\ll n^\alpha L^{-7/2}.
\tag{3}
$$
We claim there are distinct direct isometries $h_i$, $1\le i\le r$, with $h_i^{-1}(0)\in P$ and sets $D_i\subseteq h_i(P)$ satisfying
$$
r=O(ms),\quad
\sum_i|D_i|\gg rm,\quad
\eta=\max(1,|\bigcup_i D_i|/m)\ll\min(Xr/(ns),n^hL).
\tag{4}
$$

If at least half of the covered sites are in parts having at least half their sites on a line, use [1717, telescopes §§1–2](../rare-distance-three-sevenths-growth-1717/telescopes.md). Consecutive triples on a monotone half give its selection condition $B^2q^4/(sn)=o(1)$ since $2\alpha-\sigma-1<0$. Its second support bound $\sqrt{X/s}$ suffices because $(\alpha-\sigma)/2<h$.

Otherwise use all ordered noncollinear triples in the remaining parts. There are $M\asymp ms^2$ placements by choosing the first two anchors and then one off their line. [1717 §3](../rare-distance-three-sevenths-growth-1717/theorem.md#3-the-two-shape-branches) uses their rank span $O(q\sqrt{Bs})$ at a positive fraction of placement-test incidences and one common weak order relative to each triple's own circumradius. In [1712, conics §3](../rare-distance-forty-one-over-102-growth-1712/conics.md), take $\varepsilon=1/5000$ and
$$
C_*=B+1+m/\sqrt M + m^{2/3}M^{-1/6}
+n^{2\varepsilon}m^{10/21}M^{-1/21}.
$$
The weight condition $M\le n^2$ holds eventually. For the requisite $Xs C_*/n=o(1)$ the terms other than the fourth have powers before logarithms
$$
2\alpha+\sigma-1,\quad\alpha+\sigma-1,\quad
\alpha-\tfrac12,\quad \alpha+\sigma-1+(9-2\sigma)/21+2\varepsilon,
$$
all negative. The fourth contributes
$$
O\left(Xs^{2/3}/\sqrt{qn}\right)=O(L^{-7/2+10/3})=O(L^{-1/6})
$$
by (3) and $\alpha+2\sigma/3=1/2$. Thus [1712, placements §2](../rare-distance-forty-one-over-102-growth-1712/placements.md) gives (4) except for its $n^h L$ bound.

For that bound split the ranks into blocks of length $W=\lceil Cq\sqrt{Bs}\rceil=o(n)$, for $C$ sufficiently large. After orienting a common shape, images with first rank in a given block have all three distances to the fixed noncollinear anchors drawn from that and the two adjacent blocks. By [Solymosi and Zahl, §1.1, p. 3](https://arxiv.org/pdf/2211.13294#page=3), there are $O(W^{12/7})$ images per block, including any anchors after adding back at most three. Hence $\eta\ll q W^{5/7}\ll q^{2/7}(Xs)^{5/14}\ll n^h L$ by (3). This proves (4).

## 3. The shell condition

Set $t=2\sqrt n$. As in [1717, telescopes §3](../rare-distance-three-sevenths-growth-1717/telescopes.md#3-uniform-shell-estimate), let $Y_v$ be the sites on positive-radius circles about $v$ with more than $t$ sites of $Y$ each. We prove $\sup_v |Y_v|=o(n/L^2)$. Otherwise on a subsequence there is a center and a dyadic range $(T,2T]$, $T=2^j t$, $j\ge0$, with $m\gg n/L^3$ such sites. Use all of them as $P$. Then $q\ll L^3$, $X\ll n^\alpha L^6$, and the sites are on $k\le m/T$ circles, none of radius zero. Use $s=\lceil n^\zeta\rceil$ with
$$
(\zeta,\rho_-,\rho_+)=
\begin{cases}
(1/9,1/2,3/5),&T\le n^{3/5},\\
(1/5,3/5,3/4),&T>n^{3/5}.
\end{cases}
$$
The lower range now uses $1/9$, **not** $1/10$. By (2) both part sizes are admissible; $n^{\rho_-}\le T\ll n^{\rho_+}$ by the initial circle cap.

For the radial branch (at least half of the covered sites in parts with at least half their sites on a line through $v$), $2\alpha-\zeta-1<0$ permits the telescoping selection. The lift to weighted lines in [1717, telescopes §3](../rare-distance-three-sevenths-growth-1717/telescopes.md#3-uniform-shell-estimate) gives
$$
1\ll ((X/s)^{3/2}/(qT))^{1/3}+TX/(ns)+1/T .
$$
The powers for the cube of the first term and the remaining terms are at most $3(\alpha-\zeta)/2-\rho_-$, $\rho_++\alpha-1-\zeta$, $-\rho_-$ before logarithms. They are negative in both ranges.

Otherwise use the nonradial pairs and [1712's four-dimensional weighted ellipse estimate](../rare-distance-forty-one-over-102-growth-1712/concentration.md) as in the same proof: $M\asymp ms$ choices, $V\ll nq\sqrt{Bs}$ records, weight bound $4T$, total weight at most $Mk\le n^2$ eventually. Then
$$
1\ll\frac{V^{2/3}(Mk)^{2/3}T^{1/3}
+n^{2\varepsilon}V^{1/2}(Mk)^{7/8}T^{1/8}+VT+Mk}{Mm}.
$$
With $k\le m/T$ the powers before logarithms are at most
$$
(\alpha-\rho_-)/3,\quad (2+2\alpha+\zeta-6\rho_-)/8+2\varepsilon,
\quad \rho_+-1+(\alpha-\zeta)/2,\quad-\rho_-.
$$
These too are negative in both ranges, giving the contradiction.

## 4. Applying the two-pin theorem

Return to $P=Y$ and $s$ of §2. We have $m\gg n/L$, $t\ge2\sqrt m$, and $1+\sup_v|Y_v|=o(m/L)$ by §3. The at most $n$ original distances include those of $P$, and (2) supplies the required displacement bound. Equation (4) gives the frames and density, with $1\le r\le n^2$ eventually. In the [two-pin theorem (2)](../three-dimensional-two-pin-motion-1731/theorem.md) use
$$
H=\max(1/m,\eta/r)\ll X/(ns),\qquad
T(z)=(qL)^{(3+z)/2}H^z\eta^{(1+z)/2},
$$
where $1/m=q/n\le X/(ns)$ because $s\le B$, $q\ge1$. The theorem gives
$$
1\ll B T(1)+m^{1/6}\sqrt t\,T(1)+\sqrt{B/m}\,T(0)
+B^{3/4} T(3/4)+\sqrt L\,T(1/4)+t^2T(2).
$$
In order, the powers of $n$ before logarithms are at most
$$
-5/158,\quad -49/948,\quad -59/316,\quad 0,\quad -29/632,\quad -5/158.
$$
Indeed $T(z)$ contributes at most $(\alpha-1-\sigma)z+h(1+z)/2$. For the fourth term use $B=X/q^4$ in (3)–(4):
$$
\begin{aligned}
 B^{3/4} T(3/4)
 &\ll q^{-9/8} L^{15/8} n^{-3/4}
 X^{3/2}s^{-3/4}\eta^{7/8}\\
 &\ll L^{15/8-9/2-15/4+7/8}=L^{-11/2}.
\end{aligned}
$$
All terms vanish, proving (1).

As each nonrare length contributes more than $n$ edges, all but $o(J)$ lengths of the prefix are rare. If $K(A)=O(f(n))$ along a sequence, set $J=\max(2K(A)+2,\lceil n^{1/4}\rceil)$. Two fixed sites show that $b$ positive distances allow at most $2b^2+2$ sites, so the prefix exists eventually. At least half of it would be nonrare, a contradiction. Finally $69/158-10/23=7/3634>0$, yielding the stated power bound.

**Checks.** Run `python3 verify.py` with assertions enabled to check the rational powers. See the linked proofs for the geometric arguments; these are not inferred from numerical examples.
