# Ordered rank windows and a 317/734 bound for rare distances

Call a positive distance rare in an $n$-point planar set $A$ if it occurs on between one and $n$ unordered pairs. Let $K(A)$ count the distinct rare distances. Write $F_J$ for the graph of all pairs at the $J$ largest distinct distances, whenever these exist. Set
$$
L=\log(2n),\qquad \alpha=\frac{317}{734},\qquad f(n)=n^\alpha/L^8 .
$$

**Theorem.** Along every sequence with $n\to\infty$, $K(A)\le n/128$, $J\to\infty$ and $J=O(f(n))$,
$$
e(F_J)=o(nJ).
\tag{1}
$$
Hence all but $o(J)$ of the $J$ largest distances are rare.

**Corollary.** The minimum of $K(A)$ over planar sets of $n$ distinct sites, divided by $f(n)$, tends to infinity. In particular every such set has $\Omega(n^{3/7})$ rare distances.

This concerns the growth question in [Erdős–Pach #132](https://www.erdosproblems.com/132), not the two-distance assertion at every finite size. Constants and onset are not evaluated. See [Mehta's Lean development with prior credits](https://github.com/dwijm12/erdos-132/tree/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean) for qualitative divergence and [Davis's research note](https://itsdavis.com/solved-conjectures/results/erdos-132-rare-distances/rate/) for a power estimate. This is a classical argument, not a claim of priority, formal verification or external review.

## 1. Two different uses of order

The starting point is the [all-placements proof, batch 1712](../rare-distance-forty-one-over-102-growth-1712/theorem.md) at [25a032f9](https://github.com/blakestone-x/math/commit/25a032f980ad472785ce8746d0b45dd72757248c). There are two changes in the estimate for the size of the normalized union.

* For a common **noncollinear** shape, apply Solymosi and Zahl's three-point distinct-distance estimate separately in short windows of the original distance ranks. The three fixed points are the normalized anchors. This is not an application to arbitrary unnormalized triples.
* For **collinear** local parts, use consecutive triples rather than all placements. For each test, distances along at least one of two halves are monotone. Their rank spans telescope to the endpoint span on that half. The resulting narrower records also improve the concentric restriction in the proof of the class cap.

We supply the [collinear argument and new shell estimate](telescopes.md) separately. The incidence theorem on three points does not apply to collinear anchors.

## 2. Common estimates

If (1) fails, pass to a subsequence with $D=e(F_J)/n\ge cJ$ for fixed $c>0$. Assume $J\ge n^{1/4}$ since the [earlier prefix theorem](../rare-distance-forty-one-over-102-growth-1712/theorem.md) handles the smaller growing prefixes. Counting pairs gives at most $n/2+K(A)+1\le n$ distinct distances, including zero, for large $n$.

Use the construction in [1712 §2](../rare-distance-forty-one-over-102-growth-1712/theorem.md#2-common-ordered-pool) with $H=J\log(2J)$. It uses $D\to\infty$, $D\ll H$ by the hereditary bound, $H/D\ll L$, and circle deletion cost $O(n^{11/12})=o(nD/H)$. The original long witnesses always remain available. The degree sector has $D/8\le d\ll H$. The resulting ordered pool $Y$, with integer maximum violation-degree bound $B$ including steep pairs, satisfies
$$
|Y|\gg nD/\sqrt{dH}\gg n/L,\qquad
n^{1/4}\ll H\ll B\asymp H^2/d\ll JL^2\ll n^\alpha L^{-6}.
\tag{2}
$$
Every circle has at most $C'n^{3/4}$ sites of $Y$. On every ordered subsequence each line contains $O(B)$ sites and each fixed displacement occurs only $O(B)$ times on ordered pairs of gap at least $2B+2$. These are the conclusions used from the pool construction; the older exponent is not assumed.

For any test set $P\subseteq Y$ of size $m\gg n/L^3$ use $q=n/m$ and $X=Bq^4$, locally. In all applications $B=o(m)$ and $16\le s\le 2^{-18}B$ eventually. Rank cuts and all distances refer to the original $A$. Rebuild consecutive groups of $B$ sites on $P$ and use [1712, placements §1](../rare-distance-forty-one-over-102-growth-1712/placements.md) to obtain local parts of size in $[s,2s)$ of total size $\gg m$. The entire $P$ remains the test universe.

Set
$$
\sigma=\frac{75}{734},\qquad h=\frac{140}{734}=\frac5{14}(\alpha+\sigma).
$$
On the unrestricted pool take $P=Y$, $s=\lceil n^\sigma L^5\rceil$. From (2),
$$
q\ll\sqrt{dH}/D\ll L,\qquad
X\ll H^5/D^4\ll n^\alpha L^{-3},\qquad
X/\sqrt q\ll H^{15/4}d^{3/4}/D^{7/2}\ll n^\alpha L^{-7/2}.
\tag{3}
$$
These estimates use $H\ll JL$ and $D\gg J$. We claim that for some $r$ distinct direct isometries $g_i$ with $g_i^{-1}(0)\in P$ and $D_i\subseteq g_i(P)$, one has
$$
r=O(ms),\qquad \sum_i |D_i|\gg rm,\qquad
\eta=\max(1,|\bigcup_i D_i|/m)\ll
\min\left(\frac{Xr}{ns}, n^h L\right).
\tag{4}
$$

## 3. The two shape branches

If parts with at least half their sites on a line contain $\gg m$ sites in total, use the [telescoping construction](telescopes.md). Its selection condition $B^2 q^4/(sn)=o(1)$ holds because $2\alpha-\sigma-1<0$. It yields (4) with second bound $\sqrt{X/s}$, which suffices since $(\alpha-\sigma)/2<h$.

Otherwise use the parts having **no** such line, taking whichever branch accounts for at least half the covered sites. Take all ordered noncollinear triples within these parts. Their number $M\asymp ms^2$ follows by fixing the first two sites and observing that at least half the part is off their line. Use the width argument of [1712, placements §1](../rare-distance-forty-one-over-102-growth-1712/placements.md) and the common sign relative to each triple's own circumcenter from [1712, conics §2](../rare-distance-forty-one-over-102-growth-1712/conics.md). We retain $\gg Mm$ records counted with placement multiplicity, of individual rank width $O(q\sqrt{Bs})$.

The [aggregate comparison](../rare-distance-forty-one-over-102-growth-1712/conics.md) is unchanged for this family: its proof only uses the distinctness and number of the placements, their common sign, and the line cap, not the inclusion of every possible placement. With $\varepsilon=1/5000$ one uses the shared-record bound $O(M^2 C_*)$ across different shapes, where
$$
C_*=B+1+m/\sqrt M +m^{2/3}M^{-1/6}
+n^{2\varepsilon}m^{10/21}M^{-1/21}.
$$
For the fourth summand the contribution to $Xs C_*/n$ is
$$
O\left(\frac{X s^{2/3}}{\sqrt{qn}}\right)=O(L^{-1/6})
$$
by (3) and $\alpha+2\sigma/3=1/2$. For the others the respective powers before logarithms are
$$
2\alpha+\sigma-1,\quad \alpha+\sigma-1,\quad
\alpha-\tfrac12,\quad
\alpha+\sigma-1+(9-2\sigma)/21+2\varepsilon,
$$
all negative. Consequently [1712, placements §2](../rare-distance-forty-one-over-102-growth-1712/placements.md) selects the common oriented shape and gives (4) except for the new second support bound.

**Short rank windows.** Use the application “Distinct distances from three points” in [J. Solymosi and J. Zahl, *Improved Elekes–Szabó type estimates using proximity*, §1.1, p. 3](https://arxiv.org/pdf/2211.13294#page=3) ([journal version](https://doi.org/10.1016/j.jcta.2023.105813)). For any three noncollinear planar points and $N$ other planar points, the distances between the two sets take $\Omega(N^{7/12})$ distinct values. The estimate is uniform in the anchors: this is the fixed-degree application of their Theorem 1.4, whose implicit constant depends only on the degree. We use the three-point statement, not a genericity assumption on the triangle.

After orienting the shape, the anchors in all images are the same three noncollinear points. Each image's distances to them occur together within rank span at most $W=\lceil Cq\sqrt{Bs}\rceil$ for a fixed sufficiently large $C$. Split the original rank list into consecutive blocks of length $W$, shortening the last. Group the images by the block of their first rank. Within one group all three ranks lie in that block or the two adjacent blocks, so at most $3W$ distance values occur. Solymosi and Zahl's estimate bounds this group's size by $O(W^{12/7})$; the anchors themselves can be discarded and added back at cost at most three. There are $O(n/W)$ groups since $W=o(n)$ by (2)–(3). Therefore
$$
\eta\ll q W^{5/7}\ll q^{2/7}(Xs)^{5/14}\ll n^h L
$$
by (3). This proves (4) also in the noncollinear branch.

## 4. Pinning with the new support bound

By [the shell estimate](telescopes.md), uniformly in $v$ the sites of $P=Y$ on positive-radius circles about $v$ with more than $t=2\sqrt n$ sites of $P$ each have total size $o(n/L^2)$.

Apply [1712, pins §§1–3](../rare-distance-forty-one-over-102-growth-1712/pins.md), stopping at the **penultimate support estimate**, before the older substitution for $\eta$. To specify the hypotheses: (4) gives distinct direct frames, constant initial density, union size at most $m\eta$, $r=O(ms)$ and $\eta/r\ll X/(ns)$. After pin 1, capping at the $m$ densest frames leaves $a_1\gg ns/X$ because $s\le B$ and $q\ge1$. The first density is $\gg1/L$; trimming the large inverse classes costs $o(a_1n/L^2)$ by the shell estimate. After pin 2 their cap is $t$, since the original small classes have size at most $2\sqrt{a_1}\le t$ and large ones were trimmed. It persists after pin 3. These arguments need no comparison between $\eta$ and the old exponent.

For the resulting $a_3\le m$ frames with density lower bound $d_3$ and union at most $E_3m$, that calculation gives for $z=1/2,1,2$
$$
d_3^{-4}E_3^2 a_3^{-z}
\ll (qL)^{(7+5z)/4}\left(\frac X{ns}\right)^z\eta^{(1+3z)/4}.
\tag{5}
$$
The [repeated-owner motion estimate](../rare-distance-forty-one-over-102-growth-1712/motions.md) and the displacement bound of (2) now give
$$
1\ll d_3^{-4}E_3^2
\left(B/a_3+\sqrt{B/a_3}+t^2/a_3^2+m^{1/6}\sqrt{t}/a_3\right).
$$
By (5) the first, third and fourth terms including the prefactor have powers before logarithms
$$
-1+2\alpha-\sigma+h,\quad
-1+2\alpha-2\sigma+7h/4,\quad
-7/12+\alpha-\sigma+h ,
$$
respectively, all strictly negative. For the second use $\sqrt B=\sqrt X/q^2$, (3) and (4):
$$
q^{3/8}L^{19/8}n^{-1/2} X s^{-1/2}\eta^{5/8}
\ll n^{-1/2+\alpha-\sigma/2+5h/8}
 L^{3/8+19/8-3-5/2+5/8}=L^{-17/8}.
$$
All terms vanish, a contradiction. This proves (1).

The prefix assertion follows because each nonrare distance contributes more than $n$ pairs. If $K(A)=O(f(n))$ on a sequence, take $J=\max(2K(A)+2,\lceil n^{1/4}\rceil)$. The prefix exists eventually, since two fixed sites show that $b$ positive distances permit at most $2b^2+2$ sites. At least half of that prefix would be nonrare, a contradiction. Finally $\alpha-3/7=17/5138>0$, proving the stated power corollary.

**Checks.** Run `python3 verify.py` with assertions enabled. The exact examples and exponent checks are diagnostic; the proof is not an extrapolation from finite data.
