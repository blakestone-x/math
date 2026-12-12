# Independent internal audit: shallow supports and the quarter-power estimate

**PASS, for the stated asymptotic conclusions.** I reconstructed the estimate, including the second support bound, the removal of heavy shells, and the projection and frame multiplicities. I found no material gap. The finite tests below are independent diagnostics, not a formal verification. This is not external peer review, a priority assessment or an all-size resolution.

Files reviewed by SHA-256:

```
d14307a4588ca9089def6a7d38a3e0941d84e58a2d08ace9a96535e87bc747d9  audit-map.md
3d38e93ef30a0954b9322a17b33470eb994acce999b8bfe80b69dfcf16173f9b  conics.md
3321ed59ef16848547fadf1e3938c8faad6b3fd190227734552ff3278e564dd3  incidences.md
c0a4416a31175bf66f64879a83930254ae65b3da352f64d95ac6f51012b360d0  replay.txt
086a6f54863edfc19d499519b18e521950a7663badf579acc11777bd19adb06e  selection.md
9151cc69753b9c1e674cff5b7959a573d5136f785191eee14e2c29b335fa7516  theorem.md
b3241e3151120fde63ac50e64f217a54f31bb4829ede06478d9d775eabcd6609  verify.py
```

## 1. Crossing bound and aggregate shell mass

For translates of one graph over an interval with strictly monotone derivative, the function $f(u+h)-f(u)$ is strictly monotone wherever defined for fixed nonzero $h$. This gives both intersection bounds in (I1): compare the two horizontal shifts for a pair of translates, or solve for the shift using the fixed horizontal difference of two sites. Vertical ties give no additional solutions. For circles of one fixed positive radius, both multiplicities are at most two.

Joining consecutive points by arcs gives at least the incidence count minus the number of curves in edges before suppressing multiplicity, even when closing edges of circles are omitted. Multiplicity costs at most two. Each original pair of curves contributes at most two intersections; resolving a multiple crossing in a small disk costs at most one crossing per participating pair there. At a vertex incident edges can have disjoint radial interiors. For the simple graph, a crossing-minimal generic drawing has no crossing of adjacent edges by initial-segment exchange and loop deletion. Taking $p=6a/e$ for $e\ge6a>0$ gives $p^4c\ge p^2e-3pa=p^2e/2$. Hence $e=O((ab)^{2/3}+a)$ as needed. The rich-point consequence (I2) follows by absorption for high multiplicity and direct pair counting for bounded multiplicity.

[**Pach–de Zeeuw, Theorems 1.1 and 1.2**, p. 2](https://arxiv.org/pdf/1308.0177#page=2) give degree-uniform constants. The second applies to two nonconcentric positive-radius circles, which are irreducible and outside its exceptions. Removing at most two common sites, if necessary, leaves both sizes above $(C/2)n^{3/4}$ eventually. Each of $(ab)^{2/3},a^2,b^2$ then beats the required constant times $n$ for sufficiently large absolute $C$. Thus all circles above the threshold are concentric. Batch 1596 §2 with $K=\lfloor n/128\rfloor$, $Q=n^{1/6}/2^{16}$ applies eventually since $128K\le n$ and $2^{96}Q^6=n$; it bounds the largest occupancy by $2^{16}n^{5/6}$.

For the $h$ sites on heavy shells, include the zero lengths. Cauchy on all $h^2$ ordered pairs gives at least $h^4/n$ equalities. In the matched-radius cases one may fix the point of the second pair on its **less populated** shell; the other point lies on two circles of different centers since the pin has positive radius. This costs at most $4\sum_{i,j} a_i a_j\min(a_i,a_j)=O(n^{5/6}h^2)$.

For unmatched radii put $X=\cos u$, $Y=\alpha X+\beta=\cos v$. Direct differentiation gives the second-derivative numerator, apart from the positive factor $\alpha$,
$$
X(1-Y^2)-\alpha(1-X^2)Y
=-\alpha\beta X^2+(1-\alpha^2-\beta^2)X-\alpha\beta.
$$
It vanishes identically only for $\alpha=1,\beta=0$ since $\alpha>0$. Equal products and sums of squares of two positive radii determine their unordered multiset, so this case is excluded. On the bounded angle-difference domain there are uniformly boundedly many exceptional points at $\sin v=0$, roots and branch endpoints. Apply (I1) separately to each open branch and its translates; there is no assumption of distinct curves across different branches. The parameter points $(x,z)$ and translations $(y,t)$ are distinct within each fixed ordered choice of shell indices. Summing all unmatched costs gives
$$
O\big((\sum a_i^{2/3})^4+k^2h^2\big)
=O(h^4 C^{-4/3}n^{-1}+h^4 C^{-2}n^{-3/2}).
$$
With $C$ fixed large this leaves at least $h^4/(2n)$ to the matched cases, so $h=O(n^{11/12})$. This bounds the whole discarded union, not just each circle.

## 2. Selection, medians and rank transport

* [Mathialagan, Theorems 1.3–1.4](https://arxiv.org/pdf/1912.01883#page=2) cover both cardinality regimes once the smaller part has at least two points. Two fixed opposite centers bound either set by $2J^2$, so the logarithm is $O(L)$. [Chan–Har-Peled, Lemma 3.12](https://arxiv.org/pdf/2112.14829#page=9) gives a linear $O(k(n'+m'))$ bound in dimension three. The lift tests the original distance threshold and excludes the diagonal. Complete incidence subgraphs therefore have disjoint planar parts; (S1) rules out $K_{k,k}$ at $k=\lceil C H\rceil$. This proves (S2) for every subset.
* Taking the high-degree cutoff constant at least eight times that in (S2) controls edges internal to the high-degree set. Every edge remaining after also discarding those incident to low degrees has a medium endpoint. The selection weights $\sqrt{d/H}$ sum to a bounded geometric series; dividing by the degree ceiling and restricting to one sector leaves $\gg nD/\sqrt{dH}$ sites. Since $H/D=o(n^{1/16})$ and $d\ll H$, this size divided by $n^{15/16}$ tends to infinity, so deleting $O(n^{11/12})$ heavy-shell sites is harmless. Witnesses remain available in the original graph.
* For displacement $(s,t)=z-x$ and a neighbor vector of vertical component $b>0$ and displayed slope $h$, the dot product is $b(t-hs)$. For $t\le a_x s$ use the fixed $h\ge a_x$ half on the right and the $h\le a_x$ half on the left. Equality is harmless since $|z-x|^2>0$. These halves work simultaneously for all violations on their **respective** sides; each has at least $d/72$ witnesses. The product estimate then bounds each violation count. The undirected union includes all steep pairs, and the degree trimming is justified by the sum of the directed counts.
* With an index gap $g=2B+2$, the $2B+1$ or more intermediate sites include one adjacent to neither endpoint. Vertical ties are steep, so its two secant slopes are strictly ordered as stated in (S3). This persists in every subsequence. For a repeated positive-horizontal displacement with more than $g$ long occurrences, the first and last starts are at least $g$ apart in index, and translation preserves the order of their ends. Write $a$ for the common segment slope and $b$ for the common start-start and end-end slope. At the first end (S3) gives $a<b$; at the last start it gives $b<a$. This works also when the two middle sites coincide. A vertical displacement cannot have a long occurrence. Three collinear sites with successive gaps at least $g$ are impossible, giving the line cap.
* Relative to a test site on one horizontal side, an outside-before-inside inversion among nonexcluded sites forces a steep pair by the squared-radius inequality. The span from the first outside to the last inside has at most $3B+2$ positions by the two degree budgets and the excluded sites. At most five full blocks meet it on each side, plus the block containing the test site. Without an inversion at most one block on that side is mixed.
* [Csikós–Mustafa, Theorem A and crossing definition, pp. 1–2](https://drops.dagstuhl.de/storage/00lipics/lipics-vol189-socg2021/LIPIcs.SoCG.2021.28/LIPIcs.SoCG.2021.28.pdf#page=2) give a perfect matching with $O(\sqrt B)$ range crossings from a quadratic **dual** shatter bound. The finite disk traces admit boundary-free representatives, so the arrangement bound applies, also on representatives of matched pairs. Both sizes are even. A split triple implies a crossing of at least one of the two first edges or the one second edge in its quadruple. Disjointness rules out more than $B$ unusable owners per test site.
* Each rank difference counts exactly the cuts between successive **global distinct** distances splitting that triple. This includes ties and zero. The resulting total $O(mn\sqrt B)$ and $m/B\to\infty$ leave at least $m^2/2$ usable narrow pairs by Markov. Counting the two rank offsets around the first distance gives $O(nBq^2)$ records, hence $T\ll Bq^3$ and $Tq\ll Bq^4=o(n^{1/4})$.

## 3. Congruence and the two supports

The first theorem of Pach–de Zeeuw above applies to quadratic loci with no line or circle component. Such a locus has $O(n^{3/4})$ sites by the ambient distance count. A contained line factors out and a quadratic containing a circle is proportional to its equation. The separate line and surviving-circle caps handle those cases.

For noncollinear triples, the two squared differences specify an invertible affine transition $x'=Mx+t$. An identically vanishing first-radius equation forces $t=0$ and $M^tM=I$, hence congruence including reflection. For collinear triples the signed ratio $r'\ne0,1$ gives the difference-line slope and the intercept $r'(r'-1)|u|^2$; coincidence fixes the shape. In the mixed case a proper line pulls back to a proper line. This proves (C3) since every test site supplies just one record for a fixed triple.

At a record of total multiplicity $s$ with largest shape multiplicity $h$, the number of ordered different-shape pairs is at least $s(s-h)\ge(s-h)^2$. Summing and using Cauchy bounds the deleted fraction by $O(\sqrt{Tqn^{-1/4}})=o(1)$. Dropping oversized disjoint supports loses at most $m^2/64$ further records by owner count. The chosen orientation retains at least $r_0m/64$ records and has $r\ge r_0/64$ frames. With up to two vectors per record, this yields the first support bound $|\bigcup D_i|\ll Bq^3r$.

**The order of operations in (C4') is valid.** Every retained vector still comes from a narrow original record. Only now do all first partners have the same normalized position $(s_0,0)$ with $s_0>0$. Across *all* retained frames, two distances determine at most two normalized vectors by those same two centers, including zero radii. Thus the second support bound is $O(nq\sqrt B)\le O(rq^2\sqrt B/\lambda)$ for $\lambda=r/m$. Taking the minimum gives $Kr$ up to an absolute factor. The two Cauchy steps use the support size first, then the $mr$ input-frame pairs; they give $S\gg rm^3/K^2$.

## 4. Projection (I3) and the frame sums

For each inverse frame $v=\beta w+\gamma$, rotate the output by one common phase and absorb it in $\beta,\gamma$ so that $\beta\ne-1$ for every frame. In the complex coordinates $s=v+w,\ t=-\mathrm i(v-w)$ the graph becomes
$$
t=-\mathrm i\frac{\beta-1}{\beta+1}s-\frac{2\mathrm i\gamma}{\beta+1}.
$$
The slope is real as $|\beta|=1$. Applying the same real-linear functional to $s$ and $t$ therefore gives a real line with that exact slope. Equal-slope lines have distinct intercepts before projection. Avoid the finitely many directions killing a parallel intercept difference or both coordinate differences of any distinct original multiple points. The multiplicity-at-least-two classes then map injectively to real incidence points with at least their original multiplicities. This needs no injectivity on the entire complex plane.

The weighted power-mean step gives $(E_w^s)^{3/2}\le\sqrt r\sum a^{5/2}$ over the relevant small classes at $w$. For dyadic $2\le t\le2\sqrt r$, (I2) bounds their global contributions before the factor $\sqrt r$ by $O(r^2 t^{-1/2}+rt^{3/2})$. Their sum is $O(r^2+r^{7/4})$, proving (I3).

Long-gap displacements have multiplicity at most $g$, while short-gap pairs in a subset $U$ number at most $(2g-1)|U|$ with multiplicity at most $|U|$. The triangle inequality in the displacement norm gives (A), hence translations including identity cost $O(Br^2m)$. Concurrence classes intersect pairwise in at most one index because two distinct direct inverse isometries cannot agree twice. The mass $W$ above $2\sqrt r$ thus satisfies $W^2/r\le W+W^2/(4r)$.

For a small source pair and small conjugators, long output gaps cost $O(Br^2)$ in the input-intersection count by fixed displacement. At each input, different centers give different images under the common nonidentity angle. Thus the squared output weights sum to at most $r+E_w^s$, and short gaps cost $O(B(r+E_w^s))$ per input by the product inequality. This gives $Z\ll m\sqrt B\sqrt{r+E_w^s}$ since $r\le m$. Summing uses $\sqrt r\sum E_w^s+\sum(E_w^s)^{3/2}=O(r^{5/2})$. Large conjugators for small source pairs cost at most $2mr^{3/2}\sum W_w$.

**For (C7) the conjugators range over every index.** The rotation at $k$ is $x\mapsto A_{ij}x+(I-A_{ij})v_k$ since planar rotations commute. Equal centers cost at most $R Z_{ij}$. For distinct centers put $a=v_k-v_l$. The difference $(I-A_{ij})a$ is nonzero and distinguishes the rotation matrices. All such displacements lie on the circle of center $a$ and radius $|a|$. Their unweighted displacement counts sum to $O(m^{4/3})$ by (I1) on the $m$ circles centered at $x+a$. At fixed $w$, each angle for the large source pairs occurs at most $W_w$ times, since specifying $i$ and the rotation determines $j$. This gives $O(r^2W_w m^{4/3})$ before multiplying by $mE_w$ in the quadratic inequality. Consequently
$$
Z_w\ll mR E_w+m^{7/6}r\sqrt{W_w E_w}
\ll mR^2 W_w+m^{7/6}r\sqrt R\,W_w .
$$
Summing with $\sum W_w\le2r$ pays for all large source pairs, including their small conjugators. Dividing by $rm^3$ gives precisely (C8), retaining the powers of $\lambda$.

## 5. Exponents and scope

For $y=\lambda q\sqrt B$, the identity $y^t\min(1,y^{-2})\le1$ for $0\le t\le2$ justifies the interpolation. With $X=B^2 q^8/\sqrt n=o(1)$, the first three terms after multiplication by $K^2$ are bounded by constant multiples of $X$ times
$$
\sqrt B/(\sqrt n\,q^2),\qquad B^{-1/4}q^{-3},\qquad 1 ,
$$
respectively. The last term is bounded by a constant times $X^{3/4}q^{-1/6}n^{-1/12}$. All vanish. The requisite smallness follows from $Bq^4\ll dH^4/D^4\ll H^5/D^4$. At the integer part of a sufficiently small fixed multiple of $n^{1/4}/(\log n)^5$, division of the edge bound by $Jn$ gives a first term tending to zero and a second bounded by a constant times the fourth root of that multiple. Each nonrare length spends more than $n$ edges. This gives the unconditional lower bound, since more than $n/128$ rare lengths already suffice. At the shorter prefix $H=O(n^{1/20})$, dividing by $n$ gives a bounded nonrare count, not a zero count.

## Diagnostics

The supplied verifier reproduced its stored output. Run `python3 -B independent.py` and compare with `independent.out`. The separate checks include 2,401 ordered shell quadruples, median ties and repeated local displacements, and an exact complex-to-real projection of 30 inverse frames. A rectangular test with 49 test sites has two classes of size 12 and two of sizes 4 and 2 at one center. It checks 156,288 ordered distinct-center terms of (C7), including 80,256 with at least one small conjugator. The support test uses actual finite distance ranks, not a presumed rarity bound for the example. These examples and exact interpolation checks are diagnostics only.
