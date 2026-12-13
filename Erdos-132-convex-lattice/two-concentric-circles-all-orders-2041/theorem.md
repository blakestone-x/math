# Two rare distances on any two concentric circles

**Theorem.** Let $S$ be a set of $n\ge5$ distinct points in the Euclidean plane. Suppose there is a point $O$ such that the sites of $S$ other than $O$ lie at **at most two positive distances** from $O$. Then two distinct positive distances determined by $S$ each occur on at most $n$ unordered pairs.

The center may be included. The two populations, radius ratio, angular positions, and relative rotation are arbitrary. This settles the stated family of [Erdős–Pach #132](https://www.erdosproblems.com/132), not the unrestricted planar question. The proof combines two complementary results. Their overlap is strict, so no limiting argument at an angular threshold is needed.

## 1. The two radius ranges, $n\ge19$

With only one positive radius, each chord length occurs on at most as many unordered pairs as there are sites on the circle, by the degree-two bound. Only the radius can acquire additional center pairs. One site on the circle already sees at least three distinct positive chord lengths, since every length reaches at most two of the other sites.

With two radii normalize the larger to $1$ and write the smaller as $t$, so $0<t<1$. Scaling preserves the partition of unordered pairs by distance. Both inputs below allow either choice about the center and impose no population ordering.

* **Separated radii:** [2036](https://github.com/blakestone-x/math/blob/03926185fa83c5b54d6ceefec1ec6dadd692b37c/Erdos-132-convex-lattice/separated-radii-concentric-shells-2036/theorem.md) applies for $0<t\le\sqrt3-1$. Its argument restricts the outer angles, then orders the inner angles modulo the torsion subgroup. The single torsion fiber is handled by [2027](../torsion-concentric-shell-2027/theorem.md).
* **Closer radii:** [2037, consequence 2 and §5](https://github.com/blakestone-x/math/blob/25279c4d97a49d11cb6332fb74d58626631d5930/Erdos-132-convex-lattice/two-shells-thirty-degree-shortest-2037/theorem.md) applies for $t>1/\sqrt2$. It is the *ratio consequence* that is used, not an assumption that the minimum $m$ already satisfies $m/t<2\sin(15^\circ)$. That proof uses a short-distance angular argument with a certified six-degree resonance.

Indeed $(\sqrt3-1)^2=4-2\sqrt3>1/2$, since $49>48$. Thus $t=1/\sqrt2$ belongs to the first range, $t=\sqrt3-1$ belongs to both, and these ranges exhaust $(0,1)$.

## 2. The finite bridge, $5\le n\le13$

Here no shell hypothesis is needed. Call a realized distance *rare* when its multiplicity is at most $n$. The diameter is rare: both extreme projections in the direction of an ordered diametral pair are unique, by strict increase in distance to the opposite endpoint if a second site ties. Each ordered pair therefore occurs on an open interval of directions, and the two extremes together change at most $2n$ times around the hull. This gives at most $n$ unordered diameter pairs (the collinear case is immediate).

If there is a unique diametral pair, apply [1930](https://github.com/blakestone-x/math/blob/0e2c84c957048a2ad0d3a991cae98ace2656c3d9/Erdos-132-convex-lattice/unique-diameter-two-rare-distances-1930/theorem.md). Otherwise a sole rare diameter would force the number $L$ of distinct lengths to satisfy
$$
             (L-1)(n+1)+2\le\binom n2,\qquad L\le\lfloor(n-1)/2\rfloor .
$$
We give the ensuing classification check explicitly, following [1937, “Orders through 13”](https://github.com/blakestone-x/math/blob/0e2c84c957048a2ad0d3a991cae98ace2656c3d9/Erdos-132-convex-lattice/no-unit-cut-third-rank-1937/finite.md#orders-through-13). Only the two-pair budget is needed here, not the four-endpoint assumption in that note's later cases.

Write $R_j$ for the regular $j$-gon, $R_j^+$ for it with the center. The $k$-step chords have multiplicity $j$ for $1\le k<j/2$, and the antipodal ones have $j/2$. Center pairs add $j$ occurrences at the radius, a $j/6$-step chord if $6\mid j$. For lattice models use squared norm $u^2+uv+v^2$. Spectra below give multiplicities in increasing distance order.

**Orders 5–10.** [Erdős–Fishburn, Theorem 1 and Figure 1, pp. 116–117](https://doi.org/10.1016/0012-365X(95)00153-N) give maxima $5,7,9$ sites at two, three, four lengths, respectively, and the maximizers. One length allows at most three planar sites. Thus $n=6,8,10$ are impossible. For $n=5,7$ the possibilities are $R_5$, and $R_7$ or $R_6^+$, respectively. Their spectra are $(5,5)$, $(7,7,7)$ and $(12,6,3)$.

At $n=9$ there are four types. Besides $R_9$ with spectrum $(9,9,9,9)$, use
$$
\begin{aligned}
 T_1&=\{(0,0),(1,0),(0,1),(-1,1),(-1,0),(0,-1),(1,-1),(1,1),(-1,2)\},\\
 T_2&=\{(0,0),(1,0),(0,1),(-1,1),(1,-1),(1,1),(-1,0),(2,-1),(0,2)\},\\
 T_3&=\{r\xi^j:r\in\{1,1+\sqrt3,-2-\sqrt3\},\ j=0,1,2\},\quad \xi=e^{2\pi i/3}.
\end{aligned}
$$
The spectra are $(16,9,7,4)$, $(15,9,6,6)$ and $(6,18,6,6)$. For $T_3$ each signed radius contributes three pairs at squared distance $3r^2$. Two different signed radii $r,s$ give three pairs at $(r-s)^2$ and six at $r^2+rs+s^2$. The four distinct spectra distinguish four similarity classes, exhausting the classification.

**Orders 11–13.** The length budgets are $5,5,6$. [Amit–Claude, version 3, Theorem 28, p. 17](https://hexagonmath.org/pdf/2610.00534v3) gives respectively four, one and three types within those budgets. Put
$$
 U=\{(u,v)\in\mathbb Z_{\ge0}^2:u+v\le4\}\setminus\{(0,0),(4,0),(0,4)\},
 \qquad H=\{(u,v)\in\mathbb Z^2:u^2+uv+v^2\in\{0,1,3\}\}.
$$

| Sites | Model | Spectrum |
|--:|:--|:--|
|11|$R_{11}$|$(11,11,11,11,11)$|
|11|$U$ minus $(0,1)$|$(21,13,10,9,2)$|
|11|$U$ minus $(0,2)$|$(20,12,10,10,3)$|
|11|$U$ minus $(1,1)$|$(18,12,10,12,3)$|
|12|$U$|$(24,15,12,12,3)$|
|13|$R_{13}$|$(13,13,13,13,13,13)$|
|13|$R_{12}^+$|$(12,24,12,12,12,6)$|
|13|$H$|$(24,18,15,12,6,3)$|

Again the spectra distinguish the required number of types. Every listed model has at least two rare lengths, contradicting sole rarity.

## 3. Orders 14–18 and verification scope

Apply the general [14–16 proof](https://github.com/blakestone-x/math/blob/0e2c84c957048a2ad0d3a991cae98ace2656c3d9/Erdos-132-convex-lattice/finite-n14-16/README.md), [17-point proof](https://github.com/blakestone-x/math/blob/0e2c84c957048a2ad0d3a991cae98ace2656c3d9/notes/Fathom-proof-batch-2026-12-11-992utc.md) and [18-point proof](https://github.com/blakestone-x/math/blob/0e2c84c957048a2ad0d3a991cae98ace2656c3d9/Erdos-132-convex-lattice/n18-complete-1013/theorem.md). These are separate planar results. The first uses the seven-distance classifications of Amit–Claude v3 (Theorems 1, 16 and 22 and the discussion following Theorem 22); the latter two also use exact finite certificates. No restriction on diameter endpoints is imposed in these imports. This completes the proof.

Run `python3 -IB verify.py` and compare stdout to `replay.txt` to reproduce the spectra through 13 and check the numerical overlap. The classifications, earlier certificates and two geometric input proofs are dependencies; this short synthesis does not re-prove or re-run them. In particular the cited computer-assisted preprint is not represented as external review of this theorem.
