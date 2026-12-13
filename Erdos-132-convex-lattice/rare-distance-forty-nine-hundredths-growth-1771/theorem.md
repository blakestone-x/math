# A $49/100$ power bound for rare distances

Let $A_0$ be a set of $n$ distinct points in the Euclidean plane. Let $K(A_0)$ count the positive distances occurring on at least one and at most $n$ unordered pairs. Where the $J$ largest distinct positive distances exist, let $F_J$ contain all pairs at these distances.

**Theorem.** Set $\alpha=49/100$. Along every sequence with $n\to\infty$, $K(A_0)\le n/128$, $J\to\infty$ and $J=O(n^\alpha)$, we have
$$
e(F_J)=o(nJ).
$$
In particular all but $o(J)$ of those $J$ distances are rare.

**Corollary.** The minimum over all such planar $n$-point sets, without any restriction on $K$, satisfies
$$
\min_{|A_0|=n}K(A_0)/n^{49/100}\longrightarrow\infty .
$$

This is an asymptotic bound for [Erdős–Pach #132](https://www.erdosproblems.com/132), not a proof for every finite size. See [Dwij Mehta's qualitative part and credits](https://github.com/dwijm12/erdos-132/tree/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean) and [Cinna Davis's power bound](https://itsdavis.com/solved-conjectures/results/erdos-132-rare-distances/). The argument develops [the earlier $9/19$ proof](../rare-distance-nine-nineteenths-growth-1765/theorem.md) (theorem file SHA-256 `b627129cdef1c312ed1ba863bc4feba875c2384140895680e4839f891a473a9a`). It has no evaluated onset and makes no priority, external review or formal verification claim.

**New step.** A single incidence count now pools all first placements in the same physical test plane. The inverse confocal comparison controls repetitions of proper conics provided we avoid heavy *local* conics through the three anchors. If a part concentrates on one conic instead, we choose consecutive triples along it and gain a factor of $s$ in rank width. Reflection and shared-side counting handle the line exceptions.

## 1. Ordered pool and all displacements

Suppose the edge conclusion fails. On a subsequence $D=e(F_J)/n\gg J$, and we can assume $J\ge n^{1/4}$ since [1755](../rare-distance-twenty-three-fiftieths-growth-1755/theorem.md) handles smaller growing prefixes. The total number of distinct distances including zero is at most $n/2+K(A_0)+1\le n$ eventually, by counting nonrare pairs. Write
$$
L=\log(2n),\quad H_0=J\log(2J),\quad \varepsilon=1/50000.
$$
Use the [1703 ordered-pool construction, §2](../rare-distance-four-elevenths-manuscript-1703/rare-distances.pdf). The hereditary bound gives $D\ll H_0$, and $H_0/D\ll L$. Deleting heavily occupied circles costs $O(n^{11/12})=o(nD/H_0)$; original witnesses remain available for testing supporting lines. At some degree scale $D/8\le b_{\rm deg}\ll H_0$ we get a horizontally ordered pool $P$ of $m$ sites and an integer support-violation degree bound $B$ with
$$
m\gg nD/\sqrt{b_{\rm deg} H_0}\gg n/L,\qquad
n^{1/4}\ll B\asymp H_0^2/b_{\rm deg}\ll JL^2\le n^{\alpha+o(1)} .
\tag{1}
$$
Steep pairs ($|\Delta y|>|\Delta x|/10$) are included in this degree. Each line contains $O(B)$ sites and each circle $O(n^{3/4})$. These steps use no earlier exponent restriction except the small-prefix dispatch.

For any ordered subsequence of $P$, [1703, Lemma 3](../rare-distance-four-elevenths-manuscript-1703/rare-distances.pdf) gives the $O(B)$ multiplicity of each fixed displacement on pairs of index gap at least $2B+2$. Two successive increments at these gaps have positive horizontal coordinate and absolute slope at most $1/10$, hence positive dot product. Thus their sum has norm greater than both norms. This verifies the required rank monotonicity in [the all-displacements theorem, 1751](https://github.com/blakestone-x/math/blob/d173dab94c447bd4ad714ea25dcded7b19b55542/Erdos-132-convex-lattice/all-nonzero-displacements-from-long-gaps-1751/theorem.md). Applying it on $P$ gives
$$
\max_{u\ne0}\#\{p\in P:p+u\in P\}\le n^{1/2+\alpha+o(1)}\le m n^{-1/200}
\tag{2}
$$
eventually, because $1/2-\alpha=1/100>1/200$.

## 2. Uniform upper shell

Use the exact exponents
$$
G=51/100,\qquad \sigma=11/100,\qquad
h=5(\alpha+\sigma)/14=3/14,\qquad
\kappa=1-\alpha+\sigma=31/50 .
$$
For $v$ anywhere in the plane let $P_v(G)$ consist of sites on positive-radius circles centered there with more than $n^G$ sites of $P$ each. We need
$$
\sup_v |P_v(G)|=o(n/L^6).
\tag{3}
$$
Use the proof of [1738](../uniform-radial-shell-weighted-circles-1738/theorem.md) with the following parameters, not its old numerical conclusion. A violation gives a dyadic shell of occupancies $(U,2U]$ carrying $m'\gg n/L^7$ sites. In their inherited order rebuild the groups and parts on these sites. The retained hypotheses, including the subsequence bound, are in §1. Put $q'=n/m'=n^{o(1)}$, $X'=B(q')^4\le n^{\alpha+o(1)}$. Take part size parameter $\lceil n^\zeta\rceil$ as follows, where $n^{\rho_-}\le U\ll n^{\rho_+}$:
$$
(\zeta,\rho_-,\rho_+)=
\begin{cases}
(9/125,G,57/100), & U\le n^{57/100},\\
(49/200,57/100,3/4), & U>n^{57/100}.
\end{cases}
$$
Both sizes tend to infinity and are $o(B)$, with $B=o(m')$ and $\zeta<\rho_-$. The total curve weights for radial and nonradial branches are therefore at most $n^3$ and $n^2$, respectively, eventually.

For clarity the three groups of required negative upper powers, omitting $o(1)$, are:

* Radial extraction, pruning and coincidence removal (1738 §§2–4):
  $$
  2\alpha-\zeta-1,\quad\alpha+(\alpha-\zeta)/2-1,\quad
  \rho_++\alpha-1-\zeta.
  $$
* Radial weighted circles (1738 (7), first term cubed and second raised to power eleven):
  $$
  3(\alpha-\zeta)-1-\rho_-,\quad
  33\varepsilon+\tfrac{17}2(\alpha-\zeta)-7\rho_-,\quad
  \rho_++2(\alpha-\zeta)-2,\quad(\alpha-\zeta)/2-\rho_-.
  $$
* Nonradial weighted ellipses (1738 §5):
  $$
  (\alpha-\rho_-)/3,\quad
  (2+2\alpha+\zeta-6\rho_-)/8+2\varepsilon,\quad
  \rho_+-1+(\alpha-\zeta)/2,\quad -\rho_-.
  $$

Their maxima in order are $-3/250,-817/50000,-3/3125$ in the lower range and $-1/200,-179/400,-4867/200000$ in the upper. Thus both contradictions of 1738 hold, proving (3).

## 3. Two restrictions on the frequency of a normalized shape

Set $s=\lceil n^\sigma\rceil$, $q=n/m$, $X=Bq^4$. Consider any $r_0=O(ms)$ distinct direct isometries $g_i$ with $r_0\ge1$, and subsets $D_i\subseteq g_i(P)$ satisfying
$$
\sum_i |D_i|\gg r_0m/L^2,\quad
\eta=\max(1,|\bigcup_i D_i|/m)\le n^{h+o(1)}.
$$
Pass to a subsequence with $\log_n r_0\to\rho$ and $\log_n\eta\to e$. Then
$$
\rho-e<\kappa,\qquad \rho-2e\le G .
\tag{4}
$$

Define
$$
\Phi(x)=\min\left(x-G,\ \tfrac{3x-1}{8},\ \tfrac{11x-4}{26}\right).
$$
By [the projected-center envelope, 1761](../projected-center-terminal-envelope-1761/theorem.md) (theorem file SHA-256 `e0c3a8d6f1a7bf0bf8bfd47e2f015b10a793549974acda0ffd2e447dc7c24633`), $n^{x+o(1)}$ such frames with $0<x<1$ and aggregate density $\gg L^{-3}$ relative to their count times $m$ have lower limiting union exponent, relative to $m$, at least $\max(0,\Phi(x))$. Indeed $P$ satisfies (1)–(3) and the distance-list bound; in particular $o(n/L^6)$ is $o(dm)$ for $d\gg L^{-3}$.

**First restriction.** Suppose $\rho-e\ge\kappa$. Use [the single-pin estimate, 1731 (3)](../three-dimensional-two-pin-motion-1731/theorem.md#1-pinning) with input density $d_0=c_0/L^2$ for small fixed $c_0>0$. It uses no owner assumption. There are fewer than $n^2$ frames eventually. Its parameters satisfy $\nu_0\ll\eta/d_0$ and $p\gg d_0/L$. Thus it keeps at least $r_0/(2\nu_0)\ge n^{\kappa-o(1)}$ frames of aggregate density at least $p/2\gg L^{-3}$ and union parameter $O(\sqrt{\nu_0 qL/p})\le n^{h/2+o(1)}$. If more than $\lfloor n^\kappa\rfloor$ remain, keep just that many of the largest sets; this does not reduce their average size. The count is now $n^{\kappa+o(1)}$.

Here the lower bound on the union exponent is
$$
\Phi(\kappa)=\min(11/100,\ 43/400,\ 141/1300)
 =43/400>h/2=3/28 .
$$
The strict margin $1/2800$ contradicts the pinned upper bound.

**Second restriction.** First $\rho<49/50$. Otherwise keep the densest $\lfloor n^{49/50}\rfloor$ frames, or all if fewer. Their count has power $49/50$, their density has not decreased, and the union exponent is at most $h$. But
$$
\Phi(49/50)=\min(47/100,\ 97/400,\ 339/1300)=97/400
$$
exceeds $h$ by $79/2800$.

If $\rho\le G$, then $\rho-2e\le G$ directly. Otherwise apply the envelope to the original family, now with $0<\rho<1$. We obtain $e\ge\Phi(\rho)\ge(\rho-G)/2$. For the first term this is immediate since $\rho>G$. For twice the second and third terms minus $\rho-G$, respectively, the differences are
$$
(4G-1-\rho)/4,\qquad(13G-4-2\rho)/13,
$$
both positive even at $\rho=49/50$. This proves (4). The argument for $\rho=0$ never requires the envelope at that endpoint.

## 4. Three kinds of parts

Work on all $P$. Use [1712, placements §1](../rare-distance-forty-one-over-102-growth-1712/placements.md#1-local-parts-and-the-width-sum), since $s\to\infty$, $s=o(B)$ and $B=o(m)$. It gives groups of size $B$ with disjoint parts of size in $[s,2s)$ covering $\gg m$ sites in total. For a group $b$ the active disk columns count $c_b$ satisfies
$$
\sum_b c_b\ll nm,\qquad
\text{active disagreements per pair within a part}\ll\sqrt{s/B}\,c_b .
\tag{5}
$$
The columns use the common original rank list including zero, excluding a test at a site only for steepness. Every site of $P$ remains a possible test.

Call a part **linear** if a line contains more than $s/10$ of its sites; of the other parts call it **conic** if a proper conic contains more than $s/10$ of its sites, and **sparse** otherwise. A proper conic here and below is a nonempty real degree-two locus with nonsingular homogeneous matrix. Pass to a subsequence on which one of the three kinds accounts for $\gg m$ sites.

**Linear.** The [rank telescope](telescope.md) applies by (5), since steepness excludes at most $B$ tests per site. It supplies $M\asymp m$ ordered collinear placements with $\gg Mm$ incidences of span $O(q\sqrt{B/s})$. Each record (ordered list of the three squared distances) has at most two tests per placement. Thus we have $\gg Mm$ records with placement multiplicity, on support of size $V\ll nq^2B/s$ by choosing the first rank and two nearby ranks. Two noncongruent collinear placements share only $O(B)$ records by [1712, placements §3](../rare-distance-forty-one-over-102-growth-1712/placements.md#3-the-special-collinear-comparison).

The extraction in [1717, telescopes §2](../rare-distance-three-sevenths-growth-1717/telescopes.md#2-extracting-the-frame-family) now applies: its only needed smallness condition is
$$
VB/m^2\ll B^2 q^4/(sn)\le n^{2\alpha-\sigma-1+o(1)}=o(1).
$$
Indeed assigning each record to a most frequent shape and erasing it for the others costs $O(M\sqrt{VB})=o(Mm)$ by Cauchy–Schwarz on the cross-shape pairs. The remaining supports separate. Some shape of multiplicity $r_0$ has $\gg r_0m$ retained records with multiplicity and support $O(Vr_0/M)$: the shapes exceeding that support bound with a large constant have arbitrarily small total placement fraction. Normalize the selected shape by direct motions sending its first anchor to zero and its second to the positive horizontal axis. The ordered third anchor is fixed by collinearity. These are $r_0=O(m)$ distinct frames. Each record has at most two possible image points, and so does each pair of first ranks. Hence they give §3 with
$$
\eta\ll\min(X r_0/(ns),\sqrt{X/s}).
$$
Here $V/(Mm)\ll X/(ns)$ and $nq\sqrt{B/s}/m=\sqrt{X/s}$, and the mass bound handles the maximum with one. The second cap gives $e\le(\alpha-\sigma)/2=19/100<h$ and the first gives $\rho-e\ge\kappa$, impossible by (4).

**Conic.** The same [rank telescope](telescope.md), now on a proper conic per chosen part, supplies $M\asymp m$ distinct ordered **noncollinear** placements with $\gg Mm$ incidences of span $O(q\sqrt{B/s})$. We impose only the trivial cap $L_0=2s$ on how many sites of the part are on any proper conic through a selected placement.

**Sparse.** Apply [1770, §1](../planar-trimmed-weighted-comparison-1770/theorem.md#1-a-local-selection-lemma) in each chosen part. Select all the indicated ordered noncollinear triples for which every proper conic through the three anchors has at most $L_0=\lceil10\sqrt s\rceil$ sites of their part. There are $M\asymp ms^2$ distinct placements. As in 1712, discard tests steep to an anchor at total cost $O(MB)=o(Mm)$. Each remaining unit of rank span is an active disagreement between two anchors. There are $O(Bs^2)$ placements per group, so (5) bounds the total span by
$$
O\left(\sum_b B s^2\sqrt{s/B}\,c_b\right)=O(Mn\sqrt{Bs}).
$$
Hence $\gg Mm$ incidences have span $O(q\sqrt{Bs})$.

## 5. Constraining one density layer

In either remaining branch let
$$
t=\begin{cases}0&\text{conic},\\ \sigma&\text{sparse},\end{cases}
\qquad \delta=\alpha-\sigma+t,\qquad \mu=1+2t .
$$
Here $t$ is an exponent, not a number of sites. Use **all** incidences of the selected placements with span at most the integer
$$
W=\lceil C_1q\sqrt{B/s}\rceil\quad\text{(conic)}
\qquad\text{or}\qquad
W=\lceil C_1q\sqrt{Bs}\rceil\quad\text{(sparse)}
$$
for a sufficiently large constant $C_1$. These number $\gg Mm$ by §4; retaining additional incidences of small width can only help that count. The number $V$ of distinct records satisfies
$$
M=n^{\mu+o(1)},\qquad
W\le n^{(\delta+t)/2+o(1)},\qquad
V\ll n W^2\le n^{1+\delta+t+o(1)}.
\tag{6}
$$

An ordered shape is taken up to arbitrary Euclidean isometry, including reflection. As in [1740 §5](../rare-distance-nine-twentieths-growth-1740/theorem.md#5-a-single-density-layer), choose one dyadic layer of $N\gg Mm/L^2$ incidences. The two frequencies are:

* the number of placements of that shape in the **entire** selected family, in $[R,2R)$;
* the number of incidences carrying that shape and record together in the width-restricted family, in $[D_*,2D_*)$.

There are only $O(L^2)$ layers. The represented shapes number at most $M/R$, and $R=O(ms)$: the first anchor, its second partner in the same part and the ordered shape allow at most two third anchors. Some shape carries $\gg Rm/L^2$ layer incidences. Normalize the first two anchors as before and keep the orientation of the third anchor carrying at least half of this mass. This gives $R/L^2\ll r_0\le 2R$ distinct direct frames, distinct because the normalized triple fixes the original placement under each inverse. Take the images of the retained tests as their sets $D_i$.

Before choosing the orientation there are at most $2Rm/D_*$ different records of this shape in the layer. Indeed every counted record occurs at least $D_*$ times and all of these occurrences belong to this same layer. A record specifies a unique normalized point after orientation because the anchors are noncollinear. Thus $\eta\ll R/D_*$, using also $D_*\le2R$. For the other bound, divide the first ranks into blocks of $W$ consecutive ranks, shortening the last. At each such block all three ranks are in the block and its two neighboring blocks. The three-point distance theorem of [Solymosi and Zahl, §1.1 and Theorem 1.4](https://arxiv.org/pdf/2211.13294#page=3) at our three fixed noncollinear anchors gives $O(W^{12/7})$ images per block (one may add the anchors back separately). Since $W=o(n)$, this gives
$$
\eta\ll q W^{5/7}\le n^{5(\delta+t)/14+o(1)} .
$$
The exponent is $19/140$ in the conic branch and $3/14=h$ in the sparse branch.

We therefore have the hypotheses of §3. Take a common subsequence with $\log_n R\to\rho$, $\log_n D_*\to\nu$, $\log_n\eta\to e$; also $\log_n r_0\to\rho$. Since $e\le\rho-\nu$, (4) gives
$$
\nu<\kappa,\qquad \nu\le\min(\rho,(\rho+G)/2).
\tag{7}
$$

## 6. Comparing across first placements

Restore the **entire** layer of §5, including both orientations and all represented shapes. Put
$$
b=M/R,\qquad b_0=\min(b,ms^{4/3}/R),\qquad H=\min(M,mL_0^2).
$$
For its number $Q$ of ordered equal-record pairs, Cauchy–Schwarz and [the global comparison theorem, 1770 (1)](../planar-trimmed-weighted-comparison-1770/theorem.md) (theorem file SHA-256 `0e68aa372ce813f279409b931998d5a635a1e7b8e66d557911858aeb4c1f702d`) give
$$
\begin{aligned}
N^2/V\le Q\ll D_*\big(
 &M[m+b+(m b_0)^{2/3}]\\
 &+m^{2/3}(Mb)^{2/3}H^{1/3}
 +n^{3\varepsilon}m^{10/21}(Mb)^{19/21}H^{2/21}\big).
\end{aligned}
\tag{8}
$$
Indeed the placement and local conic hypotheses are in §4, each represented shape has at least $R$ placements there, and $2D_*$ bounds the joint frequency in this layer. Also $Mb\le M^2\le n^3$ eventually by $2\mu\le 2+4\sigma<3$. This estimate uses the **same** layer as the lower bound.

The lower power from (6) is $2(\mu+1)-(1+\delta+t)=3+3t-\delta$. The upper powers of $b,b_0,H$, respectively, are
$$
\mu-\rho,\qquad 1+4t/3-\rho,\qquad 1+t
$$
up to $o(1)$, using the $b,M$ caps in the conic branch and the shared-side and local conic caps in the sparse branch. Subtract the lower power from each of the five upper powers in (8). The first difference is
$$
\nu-1+\delta-t=\nu-\kappa<0.
$$
For the other four, $\nu-c\rho\le(1-c)G$ for $1/2\le c\le 1$ by (7), splitting at $\rho=G$. The differences are therefore at most, in order,
$$
\delta+t-1,\qquad
\delta-2/3-t/9+G/3,\qquad
\delta-2/3+G/3,\qquad
\delta+(15t-13+2G)/21+3\varepsilon .
$$
In the sparse branch they are bounded by $-2/5,-17/900,-1/150,-1937/1050000$. In the conic branch they are bounded by $-31/50,-7/60,-7/60,-199937/1050000$. All five terms are strictly smaller in limiting exponent than the left side, contradicting (8). This finishes the edge estimate.

Finally, every nonrare length contributes more than $n$ pairs, proving the prefix consequence. If $K(A_0)=O(n^\alpha)$ on a sequence, put $J=\max(2K(A_0)+2,\lceil n^{1/4}\rceil)$. Two fixed anchors show that $b$ positive distances allow at most $2b^2+2$ sites, so the prefix exists eventually since $\alpha<1/2$. At least half its lengths would be nonrare, a contradiction. This proves the corollary.

**Replay.** Run `python3 -B verify.py` with assertions enabled for the exact power ledger and finite telescope checks. These are diagnostics, not formal verification.
