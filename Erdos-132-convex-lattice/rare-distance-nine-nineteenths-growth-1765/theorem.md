# A $9/19$ power bound for rare distances

Let $A_0$ be a set of $n$ distinct points in the Euclidean plane. Let $K(A_0)$ count the positive distances occurring on at least one and at most $n$ unordered pairs. Where the $J$ largest distinct positive distances exist, let $F_J$ contain all pairs at these distances.

**Theorem.** Set $\alpha=9/19$. Along every sequence with $n\to\infty$, $K(A_0)\le n/128$, $J\to\infty$ and $J=O(n^\alpha)$, we have
$$
e(F_J)=o(nJ).
$$
In particular all but $o(J)$ of those $J$ distances are rare.

**Corollary.** The minimum over all such planar $n$-point sets, without any restriction on $K$, satisfies
$$
\min_{|A_0|=n}K(A_0)/n^{9/19}\longrightarrow\infty .
$$

This is an asymptotic bound for [Erdős–Pach #132](https://www.erdosproblems.com/132), not a proof for every finite size. See [Dwij Mehta's qualitative part and credits](https://github.com/dwijm12/erdos-132/tree/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean) and [Cinna Davis's power bound](https://itsdavis.com/solved-conjectures/results/erdos-132-rare-distances/). The argument develops [the earlier $23/50$ proof](https://github.com/blakestone-x/math/blob/4c42ae6fd448cebccd21e0dc554eb5a6f6671c9d/Erdos-132-convex-lattice/rare-distance-twenty-three-fiftieths-growth-1755/theorem.md). It has no evaluated onset and makes no priority, external review or formal verification claim.

**New step.** Projecting the marked incidences to the original pool yields a lower envelope for the union size of isometric images. We apply this once to the input frames and once after pinning. Unlike the earlier proof, both frequency constraints are direct consequences of the same envelope. At the present exponents the collinear and noncollinear caps come in the opposite order to those of 1755.

## 1. Ordered pool and all displacements

Suppose the edge conclusion fails. On a subsequence $D=e(F_J)/n\gg J$, and we can assume $J\ge n^{1/4}$ since [1755](../rare-distance-twenty-three-fiftieths-growth-1755/theorem.md) handles smaller growing prefixes. The total number of distinct distances including zero is at most $n/2+K(A_0)+1\le n$ eventually, by counting nonrare pairs. Write
$$
L=\log(2n),\quad H_0=J\log(2J),\quad \varepsilon=1/50000.
$$
Use the [1703 ordered-pool construction, §2](../rare-distance-four-elevenths-manuscript-1703/rare-distances.pdf). The hereditary bound gives $D\ll H_0$, and $H_0/D\ll L$. Deleting heavily occupied circles costs $O(n^{11/12})=o(nD/H_0)$; original witnesses remain available for testing supporting lines. At some degree scale $D/8\le b_0\ll H_0$ we get a horizontally ordered pool $P$ of $m$ sites and an integer support-violation degree bound $B$ with
$$
m\gg nD/\sqrt{b_0 H_0}\gg n/L,\qquad
n^{1/4}\ll B\asymp H_0^2/b_0\ll JL^2\le n^{\alpha+o(1)} .
\tag{1}
$$
Steep pairs ($|\Delta y|>|\Delta x|/10$) are included in this degree. Each line contains $O(B)$ sites and each circle $O(n^{3/4})$. These steps use no earlier exponent restriction except the small-prefix dispatch.

For any ordered subsequence of $P$, [1703, Lemma 3](../rare-distance-four-elevenths-manuscript-1703/rare-distances.pdf) gives the $O(B)$ multiplicity of each fixed displacement on pairs of index gap at least $2B+2$. Two successive increments at these gaps have positive horizontal coordinate and absolute slope at most $1/10$, hence positive dot product. Thus their sum has norm greater than both norms. This verifies the required rank monotonicity in [the all-displacements theorem, 1751](https://github.com/blakestone-x/math/blob/d173dab94c447bd4ad714ea25dcded7b19b55542/Erdos-132-convex-lattice/all-nonzero-displacements-from-long-gaps-1751/theorem.md). Applying it on $P$ gives
$$
\max_{u\ne0}\#\{p\in P:p+u\in P\}\le n^{1/2+\alpha+o(1)}\le m n^{-1/40}
\tag{2}
$$
eventually, because $1/2-\alpha=1/38>1/40$.

## 2. Uniform upper shell

Use the exact exponents
$$
G=251/500,\qquad \sigma=719/9500,\qquad
h=(\alpha-\sigma)/2=199/1000,\qquad
\kappa=1-\alpha+\sigma=301/500 .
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
(61/1000,G,57/100), & U\le n^{57/100},\\
(23/100,57/100,3/4), & U>n^{57/100}.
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

Their maxima in order are $-329/19000,-328/59375,-1573/3800000$ in the lower range and $-3/475,-1703/3800,-57549/1900000$ in the upper. Thus both contradictions of 1738 hold, proving (3).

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
\Phi(\kappa)=\min(1/10,\ 403/4000,\ 1311/13000)
 =1/10>h/2=199/2000 .
$$
The strict margin $1/2000$ contradicts the pinned upper bound.

**Second restriction.** First $\rho<49/50$. Otherwise keep the densest $\lfloor n^{49/50}\rfloor$ frames, or all if fewer. Their count has power $49/50$, their density has not decreased, and the union exponent is at most $h$. But
$$
\Phi(49/50)=\min(239/500,\ 97/400,\ 339/1300)=97/400
$$
exceeds $h$ by $87/2000$.

If $\rho\le G$, then $\rho-2e\le G$ directly. Otherwise apply the envelope to the original family, now with $0<\rho<1$. We obtain $e\ge\Phi(\rho)\ge(\rho-G)/2$. For the first term this is immediate since $\rho>G$. For twice the second and third terms minus $\rho-G$, respectively, the differences are
$$
(4G-1-\rho)/4,\qquad(13G-4-2\rho)/13,
$$
both positive even at $\rho=49/50$. This proves (4). The argument for $\rho=0$ never requires the envelope at that endpoint.

## 4. Restoring the density layer

Use [1740 §§4–5](../rare-distance-nine-twentieths-growth-1740/theorem.md#4-local-placement-families) on all of $P$. The part-size conditions hold by $s\to\infty$, $s=o(B)$ and $B=o(m)$. If parts with at least half their sites on a line contain at least half the covered sites, the collinear extraction applies since $2\alpha-\sigma-1<0$. It gives the frames of §3 with $\eta\ll\min(Xr_0/(ns),\sqrt{X/s})$. Here the exponent of $\sqrt{X/s}$ is at most $(\alpha-\sigma)/2+o(1)=h+o(1)$. But then $\rho-e\ge\kappa$, impossible by (4).

In the other branch take all ordered noncollinear triples from the remaining parts. There are $M\asymp ms^2$ placements. With all $P$ as tests, at least a constant times $Mm$ incidences have rank span at most $W=\lceil C_1q\sqrt{Bs}\rceil$ for sufficiently large $C_1$. Record the three squared distances in order at each such incidence. Their support size is at most
$$
V\ll nW^2\le n^{1+\alpha+\sigma+o(1)}.
$$
Choose one dyadic layer of $N\gg Mm/L^2$ incidences as in 1740 §5, with total shape frequency in $[R,2R)$ and within-shape record frequency in $[D_*,2D_*)$. Both frequencies are counted before the orientation choice, with shape frequency over all placements and record frequency over the width-restricted family. There are at most $b=M/R$ represented shapes. Here $R=O(ms)$: the first anchor, its second partner in the same part and the ordered shape leave at most two possibilities for the third.

One shape carries $\gg Rm/L^2$ incidences. Normalizing the first anchor to zero and the second onto the positive horizontal axis by direct motions, keep the orientation of the third anchor with at least half this mass. These give $\gg R/L^2$ and at most $2R$ distinct frames as in §3. A normalized image is unique for each record in this orientation. There are at most $2Rm/D_*$ different records of the shape before the orientation choice. Hence $\eta\ll R/D_*$. The other bound $\eta\ll qW^{5/7}$ uses [Solymosi–Zahl, §1.1 and Theorem 1.4](https://arxiv.org/pdf/2211.13294#page=3) at the three fixed noncollinear anchors, as in 1740 §5. Each block of $W$ consecutive first ranks allows the three distances within it and the two neighboring blocks, hence $O(W^{12/7})$ normalized images. There are $O(n/W)$ blocks since $W=o(n)$. This gives upper power
$$
\tfrac5{14}(\alpha+\sigma)=5219/26600<h=199/1000 .
$$
Thus both branches meet the common cap in §3, with equality in the power comparison only on the collinear side.

On a common subsequence $\log_n R\to\rho$, $\log_n D_*\to\nu$ and $e\le\rho-\nu$. Thus by (4)
$$
\nu<\kappa,\qquad \nu\le\min(\rho,(\rho+G)/2).
\tag{5}
$$

Apply [the one-sided comparison bound, 1745 (3)](../gram-difference-projective-conic-family-1745/theorem.md) to the **entire** selected layer, restoring both orientations. Its hypotheses hold: $b\le M\le n^2$ eventually, and $2D_*$ bounds the occurrence of each shape and record together, including the same shape as the first placement. Let $Q$ count ordered pairs of equal records in this layer. Then
$$
\frac{N^2}{V}\le Q\ll MD_*
\left(m+b+(mb)^{2/3}+n^{2\varepsilon}m^{6/11}b^{9/11}\right).
$$
The lower power on the left is $3+3\sigma-\alpha$. Subtract it from the four upper powers on the right. The first difference is $\nu-\kappa<0$. The other three differences, using (5), are at most
$$
\alpha+\sigma-1=-4281/9500,\qquad
\alpha+(\sigma+G-2)/3=-1/2375,\qquad
\alpha+(7\sigma-7+2G)/11+2\varepsilon=-121241/5225000 .
$$
Indeed $\nu-c\rho$ is at most $(1-c)G$ for $1/2\le c\le1$ by splitting at $\rho=G$. This contradicts the common-layer inequality.

Finally, every nonrare length contributes more than $n$ pairs, proving the prefix consequence. If $K(A_0)=O(n^\alpha)$ on a sequence, put $J=\max(2K(A_0)+2,\lceil n^{1/4}\rceil)$. Two fixed anchors show that $b$ positive distances allow at most $2b^2+2$ sites, so the prefix exists eventually since $\alpha<1/2$. At least half its lengths would be nonrare, a contradiction. This proves the corollary.

**Replay.** Run `python3 -B verify.py` with assertions enabled for the exact power ledger. This checks the transfer arithmetic, not the general geometric lemmas or formal correctness.
