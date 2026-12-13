# All local placements and a 41/102 bound for rare distances

For a set $A$ of $n$ distinct points of the plane, call a **positive** distance rare if it occurs on at least one and at most $n$ unordered pairs. Let $K(A)$ count the distinct rare distances. Let $F_J$ consist of all pairs at the $J$ largest distinct distances, whenever these exist. Put
$$
L=\log(2n),\qquad \alpha=\frac{41}{102},\qquad f(n)=\frac{n^\alpha}{L^8}.
$$

**Theorem.** Along any sequence with $n\to\infty$, $K(A)\le n/128$, $J\to\infty$ and $J=O(f(n))$,
$$
e(F_J)=o(nJ).
\tag{1}
$$
Consequently all but $o(J)$ of the $J$ largest distances are rare.

**Corollary.** The minimum of $K(A)$ over all planar $n$-point sets, divided by $f(n)$, tends to infinity. In particular every such set has $\Omega(n^{2/5})$ rare distances.

The distinction between $O$ in the hypothesis and $o$ in the conclusion is intentional. All critical estimates below have strictly negative logarithmic powers. The constants and onset are not evaluated. This is an asymptotic result about [Erdős–Pach #132](https://www.erdosproblems.com/132), not a proof of the two-distance assertion at every finite size.

## 1. Context and main changes

[Dwij Mehta's Lean development](https://github.com/dwijm12/erdos-132/tree/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean), crediting earlier Plasma AI notes, proves qualitative divergence. See also [Cinna Davis's power estimate](https://itsdavis.com/solved-conjectures/results/erdos-132-rare-distances/rate/) and the repository's [evaluated lower bounds](../evaluated-quarter-power-rare-distances-1656/theorem.md). The starting point here is the [four-elevenths argument](../rare-distance-four-elevenths-growth-1693/theorem.md) at [509ef516](https://github.com/blakestone-x/math/commit/509ef516ac49c16ae14a7ad28dbeb656f0c09cda). The new argument uses the same ordering of a large pool but changes how it is sampled. No claim of priority, formal verification or external review is made.

* Use **all** relevant ordered triples in local parts of size about $s$. This gives order $ms^2$ placements on $m$ sites. After selecting an oriented shape, the frames are distinct even though their owners need not be. The support cost per placement falls by a factor of $s^2$ compared with choosing one triple per owner.
* For every noncollinear triple, compare the test's radius about **that triple's own circumcenter** with its circumradius. Keeping one global sign costs at most half the mass. No circular collision between different shapes then survives. Combining the remaining conic incidences in two orientations gives a cost small enough for the enlarged local parts.
* For shell concentration, take a dyadic range of populations. Local parts either supply many pairs noncollinear with the shell center, or many triples on radial lines. The first case uses incidences on a fixed algebraic hypersurface of ellipses, the second uses a point–line count after lifting.
* Pin three normalized test images in succession. Only **after the first pin** do we cap the number of frames at $m$. Trimming the inverse classes at that stage costs little by their total membership. In the motion count we allow repeated owners, including classes over zero.

## 2. Common ordered pool

Suppose (1) fails. On a subsequence $D=e(F_J)/n\ge cJ$ for some fixed $c>0$. We can take $J\ge n^{1/4}$: for growing smaller $J$ the [prefix theorem in 1693](../rare-distance-four-elevenths-growth-1693/theorem.md) already gives (1). Counting pairs at nonrare distances shows that the total number of distinct distances, **including zero**, is at most $n/2+K(A)+1\le n$ for large $n$.

Set $H=J\log(2J)$. Use [1693 §2](../rare-distance-four-elevenths-growth-1693/theorem.md#2-the-contradiction-sequence-and-common-pool) for the following construction only. We check its sizes at the new exponent. The [hereditary estimate (S2)](../rare-distance-quarter-power-growth-1640/selection.md) gives $D\ll H$, and $H/D\ll L$. Dyadic degrees and a common direction sector give $D/8\le d\ll H$ and $\gg nD/\sqrt{dH}$ sites with $\gg d$ long witnesses each. Removing sites on circles of more than $C'n^{3/4}$ sites in $A$ costs $O(n^{11/12})=o(nD/H)$ by [1640, incidences §2](../rare-distance-quarter-power-growth-1640/incidences.md). Median supporting slopes use **all original witnesses**. The biclique bound (S1) in [1640, selection](../rare-distance-quarter-power-growth-1640/selection.md) and the undirected degree trimming of [1682 §2](../rare-distance-cube-root-growth-1682/theorem.md#2-preparing-the-pool) give a horizontally ordered pool $Y$ and an integer maximum violation-degree bound $B$, including pairs of steep slope $|\Delta y|>|\Delta x|/10$. They satisfy
$$
|Y|\gg nD/\sqrt{dH}\gg n/L,\qquad
n^{1/4}\ll H\ll B\asymp H^2/d\ll J L^2\ll n^\alpha L^{-6}.
\tag{2}
$$
Every circle contains at most $C'n^{3/4}$ sites of $Y$. In every ordered subsequence of $Y$ a line contains $O(B)$ sites and each given displacement occurs on only $O(B)$ ordered pairs at index gap at least $2B+2$, by [1640 (S3)](../rare-distance-quarter-power-growth-1640/selection.md). In particular the estimates on the pool do not assume $B=O(n^{4/11})$.

## 3. Choice of parameters and deduction

Write
$$
\sigma=\frac5{34},\qquad \zeta=\frac{10}{51},\qquad
\gamma=\frac{103}{204},\qquad t=n^\gamma L^2.
\tag{3}
$$
[Placements](placements.md) explains the local extraction on a test set $P\subseteq Y$ of $m$ sites; use $q=n/m$, $X=Bq^4$ locally. For the unrestricted application $P=Y$ we use $s=\lceil n^\sigma L^5\rceil$. In the concentration argument $m\gg n/L^3$ and $s=\lceil n^\zeta/L\rceil$. Both choices satisfy $16\le s\le 2^{-18}B$ eventually and $B=o(m)$ by (2). Ranks are always ranks in the original set $A$.

The [shell argument](concentration.md) proves uniformly for every center $v$ that the sites on positive-radius circles about $v$ carrying more than $t$ sites of $Y$ each have total number $o(n/L^2)$. It uses the restricted extraction on one dyadic range and the incidence bounds in [conics.md](conics.md). It does not use the unrestricted shape conclusion.

Take now $P=Y$, so $m=|Y|$, $q\ll\sqrt{dH}/D\ll L$. In particular
$$
X\ll H^5/D^4\ll JL^5\ll n^\alpha L^{-3},\qquad
X/\sqrt q=Bq^{7/2}\ll H^{15/4}d^{3/4}/D^{7/2}
\ll JL^{9/2}\ll n^\alpha L^{-7/2}.
\tag{4}
$$
Use all ordered triples in the local parts. The [aggregate conic count](conics.md) verifies the selection hypothesis in [placements.md](placements.md). We obtain $r$ distinct direct frames $h_i$ with owners $h_i^{-1}(0)\in P$ and sets $D_i\subseteq h_i(P)$ satisfying
$$
\sum_i |D_i|\gg rm,\qquad
\eta=\max\left(1,\frac{|\bigcup_iD_i|}{m}\right)
\ll\min\left(\frac{Xr}{ns},\sqrt{Xs}\right).
\tag{5}
$$
Neither $r\le m$ nor distinct owners are asserted here. By (2)–(5) and the shell conclusion, the [three-pin estimate](pins.md) contradicts (5). This proves (1).

Each nonrare length contributes more than $n$ edges, proving the assertion on the prefix. If along a sequence $K(A)=O(f(n))$, take $J=\max(2K(A)+2,\lceil n^{1/4}\rceil)$. The prefix exists eventually since two fixed sites show that $b$ positive distances allow at most $2b^2+2$ sites. At least half its distances would be nonrare, a contradiction. Finally $\alpha-2/5=1/510>0$, so $f(n)/n^{2/5}\to\infty$.

**Reproduction.** Run `python3 verify.py` with assertions enabled. The exact arithmetic, collision checks and finite frame checks are diagnostics, not a proof of the asymptotic bounds or the cited incidence theorems.
