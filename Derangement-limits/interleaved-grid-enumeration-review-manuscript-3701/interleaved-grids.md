---
title: "Counting distinct permutations in interleaved monotone grids"
subtitle: "Condensation, finite decorations, and signed end anchors"
date: "Expert-review draft, 18 December 2026"
geometry: [top=0.92in,bottom=0.92in,left=1.04in,right=1.04in]
fontsize: 11pt
colorlinks: true
abstract: |
  A disconnected monotone grid has a simple gridded convolution, but its distinct permutations can admit several incompatible placements of the component cuts. We prove leading distinct enumeration when there is one condensing giant, with no restriction on interleaving or signs. We also treat several growing components separated by their signed slopes, or by signed exterior-end anchors in the subcritical regime. The leading constants can be enclosed to any prescribed precision. The proof uses tight decoration cutoffs, a finite endpoint multiplicity, and a classification of equal limit shapes for connected signed grids.
---

# Definitions and statement of results

A permutation is plotted at integer coordinates \((i,\pi(i))\). A gridding is a pair of weakly increasing sequences of integer gap coordinates, cutting the plot into the strips and cells of a fixed matrix \(M\) with entries \(0,+,-\). A blank cell is empty; a signed cell is increasing or decreasing as specified. Two legal choices of cuts for the same permutation are two **marks** but one **distinct output**. Remove completely blank rows and columns from the template. Its incidence graph is the bipartite graph on its row and column strips, with one edge per occupied cell. Distinct connected components of this graph need not occupy consecutive strips on either axis.

Let the components be \(C_i\), indexed by their positions in \(M\). Denote their gridded counts by \(a_i^\#(n)\), including \(a_i^\#(0)=1\). Their Perron growth rates are \(g_i\), their incidence cycle ranks are \(\beta_i\), and their leading gridded constants are \(b_i\), so that
\[
a_i^\#(n)\sim b_i g_i^n n^{-\beta_i/2}.
\]
We use the [connected enumeration theorem](https://github.com/blakestone-x/math/blob/5efa95a2e50aa5db1b385f04b43de11f7c1dc4c6/Derangement-limits/all-connected-monotone-grid-enumeration-and-limits-3675/theorem.md) for this input, as well as its independent endpoint words, exponential concentration, and configuration tests. The count of marks of \(M\) is exactly the convolution of the \(a_i^\#\): assign the row and column words in global strip order, preserving the signed same-cell match. There is no shuffle factor between separate components. Its leading count and random allocations follow from the [component convolution theorem](https://github.com/blakestone-x/math/blob/4d82f6edb917f3f7f2f3ece9205216951433860a/Derangement-limits/disconnected-grid-allocation-laws-3681/theorem.md).

Write \(g=\max_i g_i>1\). The following two cases give the distinct count.

**Theorem A (pure condensation).** Suppose all components of growth \(g\) have \(\beta_i>2\). Let \(\alpha=\min_{g_i=g}\beta_i/2>1\); a label \(i\) is *eligible* if \(g_i=g\) and \(\beta_i/2=\alpha\). Then
\[
|\operatorname{Grid}_n(M)|\sim c\,g^n n^{-\alpha},\qquad
c=\lim_{K\to\infty}\sum_{\substack{i\ {\rm eligible}\\d:\,L(d)\le K}}
b_i g^{-L(d)}\,\mathbb E\!\left[G_{i,d,K}^{-1}\right].
\]
Here \(d\) is a tuple of full gridded permutations of the other components, \(L(d)\) is their total size, and \(G_{i,d,K}\) is the limiting multiplicity of retained marks described below. No separation of slopes or positions is required. The limiting distinct plot is a finite mixture of connected limit shapes, and its weights group equal reduced giant matrices, not arbitrary placement labels.

**Theorem B (growing components).** Let \(A=\{i:g_i=g,\ \beta_i\le2\}\) be nonempty. Assume either:
 
1. the signed slope sets of the connected shapes of the components in \(A\) are pairwise disjoint; or
2. every \(i\in A\) has \(\beta_i\le1\), and the active-only template, formed by deleting inactive strips, satisfies the signed anchoring condition below.

Let \(T_A(n)\) be the exact gridded convolution on \(A\). Then
\[
|\operatorname{Grid}_n(M)|\sim c\,T_A(n),\qquad
c=\lim_{K\to\infty}\sum_{d:\,L(d)\le K}
g^{-L(d)}\,\mathbb E\!\left[G_{d,K}^{-1}\right].
\]
Now \(d\) is the tuple of gridded inactive components and retention means total inactive size at most \(K\). No condition is imposed on their slopes or positions. Under distinct sampling, the limiting normalized allocations, logarithmic critical allocations, and critical giant label of the active components remain as in the gridded convolution law. They can be read from any rule choosing a legal gridding.

In both statements \(0<c<\infty\), and the limit can be enclosed to any prescribed width. Effective bounds for the constants do not assert an effective finite-\(n\) convergence threshold. We do not establish a full untruncated multiplicity limit.

The **signed end graph** has two vertices per strip, its two ends. At a positive cell connect lower to lower and upper to upper across its column and row; at a negative cell connect opposite ends. An end at the physical exterior of the active-only square is an anchor. The required condition is that **each connected class of the end graph has an anchor**. In the positive case this reduces to one lower and one upper anchor in each active component; in an unbalanced signed component the two sheets are connected, and one anchor suffices. Anchors need not be exterior in the original template when there are inactive components.

# Truncating marks is an exact operation

For fixed \(K\), retain the marks with a giant of an eligible type and size at least \(n-K\) in Theorem A; in Theorem B retain the marks whose inactive components have combined size at most \(K\). Let \(W_{n,K}\) denote this set and \(Y_{n,K}\) its distinct outputs. The retained multiplicity \(G_{n,K}\) is the number of **retained** marks on that output, not the total number of griddings. Exactly
\[
|Y_{n,K}|=\sum_{w\in W_{n,K}}\frac{1}{G_{n,K}(w)}.
\]
The distinct outputs missed at cutoff \(K\) are at most the omitted marks. The number of distinct outputs with even one omitted mark is bounded in the same way. This observation avoids amplifying a tightness bound by the potentially large number of alternative cuts.

At fixed decoration the number of original marks is \(a_i^\#(n-L)\) for an eligible giant \(i\), and \(T_A(n-L)\) in the growing-components case. These give, respectively, the factors \(b_i g^{-L}\) and \(g^{-L}\) in the stated normalizations. The small widths and their points' ordinates are finite decoration data, anchored as bounded offsets around adjacent large-strip dividers. The large components still have their usual uniform gridded law at the specified populations.

# Macroscopic alignment

## Shape separation for eligible giants

We use the [signed equal-shape classification](https://github.com/blakestone-x/math/blob/c49506db15b6dafc1dc71aec8657f59dd4310299/Derangement-limits/all-ordered-signed-grid-direct-sums-3689/theorem.md): two connected reduced signed matrices with the same weighted connected limit shape are identical or related by the signed binary refinement. In the latter case the cycle ranks are \(\beta\) and \(2\beta-1\). All eligible labels here have the same rank \(>2\); distinct eligible matrices therefore have distinct shapes. The finite refinement operation on standard figures is classical (Albert, Atkinson, Bouvel, Ruškuc and Vatter, Proposition 4.2); the converse for equal weighted connected limit shapes is the cited counting input.

For fixed \(K\) the decoration changes scaled coordinates by \(O(K/n)\), so each eligible giant has its same deterministic limit shape. Exponential connected concentration, followed by counting at most \((n+1)^h\) possible alternative cuts per plot (\(h\) fixed), makes all retained alternatives macroscopically typical, except on an exponentially small set of marked origins. Distinct eligible shapes can then be excluded simultaneously. Alternatives with different placement labels but the same matrix remain: align their rows and columns by their orders within that matrix. Their normalized giant populations are all close to one common optimizer.

## Anchor separation on a positive allocation region

Assume the anchored alternative in Theorem B. The active sizes have positive limiting Dirichlet fractions. On any compact simplex interior, equivalent limiting shapes must have the same cuts. To verify this, pull the alternate relative-position sawtooth back to each original strip. Within a strip, relative position runs from \(0\) to \(1\); at a positive alternate divider it resets. Collapsed alternate strips are omitted. Along a positive original segment the two pullbacks agree, and along a negative one they satisfy \(\phi_v(t)=1-\phi_{v'}(1-t)\), since the matching alternate segment has the same sign away from finitely many dividers. Exterior end limits are \(0\) at lower and \(1\) at upper ends. The end-graph condition propagates all these limits to every strip end, with complementation exactly when the polarity changes. Thus every original interior divider is an alternate reset, and the ordered partitions coincide. In particular no alternate weight could have collapsed a strip. Compactness makes this injectivity uniform on each compact allocation region. Finite small decorations have negligible normalized size, so the same simultaneous concentration and alternative-count argument gives macroscopic alignment after ignoring them.

## Coarse logarithmic alignment via separated slopes

This argument also covers critical active sizes whose positive fractions are not bounded away from zero. At scale \(J_0=C\log(n+2)\), demand optimizer-near populations whenever an active component has size at least \(J_0\), and accurate relative counts for all strip intervals of length at least \(J_0\). Connected entropy and conditional hypergeometric bounds allow a polynomial union over intervals and then the \((n+1)^h\) alternative bound, for sufficiently large \(C\). If two retained marks represent the same plot, delete the union of their small parts (at most \(2K\) points). An original and alternative cell from different active components cannot share a group of \(J_0\) points in this common active plot: the group is a consecutive rank interval in both monotone cells, so the ratio of its coordinate spans must approximate both signed slopes. Fixed slope separation prevents this; the \(O(K)\) deletion errors have negligible relative effect. Hence only \(O(J_0)\) additional points switch active components. Tiny alternatives do not circumvent this bound, because a cell of size less than \(J_0\) cannot contribute such a group.

On the event all original active sizes are at least \(n^\epsilon\), the same is true up to \(O(J_0+K)\) for all alternative sizes. Delete the switched points in addition to the inactive union. Each connected component now has two marks of the same induced plot with nearby optimizer populations. The original end words retain abundant copies of every letter in windows larger than a fixed multiple of \(J_0+K\). The connected inward-shrink propagation then makes every aligned internal cut differ by \(O(J_0+K)\). Reinserting the deleted points and restoring global strip order has the same size effect. By the gridded size law the minimum-size event can have limiting probability arbitrarily close to one as \(\epsilon\downarrow0\), even when all active components are critical. This gives coarse alignment without assuming positive macroscopic masses for the critical components.

# From coarse alignment to finite endpoint multiplicity

Consider two retained marks with aligned large strips and fixed \(K\). Their common large plot is obtained by deleting at most \(2K\) inactive points (and in Theorem A, aligning the same giant matrix). Near old strip ends, count richness remains valid above a constant times the deletion scale. A point crossing an end is near the matched end of its own cell in the opposite axis by signed occurrence-rank matching; on the good count and endpoint events this puts it on the wrong side of a surviving destination median for a same-sign orthogonal move. A blank receives none, and an opposite-sign destination takes at most one point from a given source cell. With macroscopically matched strip widths a point cannot skip two dividers, so crossing one side has only one neighboring orthogonal destination strip. Thus, from a sufficiently large shrinking side, a fixed fraction of each incident letter must cross also at its signed matched end along the other axis.

In the connected giant case ordinary inward-shrink propagation would force one shrinking side in every column; the first and last columns and the shared inward directions make this impossible. In the anchored case the propagation follows the signed end graph and reaches a physical exterior, also impossible. These arguments yield an exponential tail beyond \(O(K)\) for the largest matched move using only old end richness, and do not require that all alternatives satisfy a microscopic concentration condition.

In the slope-separated case use dyadic displacement shells \([J,2J]\) past a fixed multiple of \(K+1\) and the coarse alignment just proved. Propagation either contradicts the interval-partition rule within one component or forces \(\Omega(J)\) points to cross to a different large component. Some source and destination cell then share \(\Omega(J)\) of those points. Such a group occupies consecutive rank intervals in both representations, in windows of width \(O(J)\) at their ends; its coordinate spans must follow both component slopes, a contradiction. Apart from macroscopic atypical events, the only failure of this test is an old or alternative end-window concentration failure. For each alternative at radius \(J\) the number of possible marked origins within the required distance is \(O((J+K+1)^h)\), not a polynomial in \(n\). Thus the hypergeometric exponential bounds survive the union over possible alternatives. The source of effectivity is this fixed-scale tail; a computable macroscopic threshold at finite \(n\) is not needed.

## The finite test

Fix a search radius for the matched large cut coordinates. Enumerate proposed large compressed cuts as bounded shifts from the old ones, and proposed nonnegative small widths in each axis with common total \(L'\le K\). The last compressed large cut is at \(n-L'\); the original is at \(n-L\). Add cumulative inserted small widths to recover the global cuts. In the giant case also enumerate eligible placement labels of the same reduced matrix. Distinct cut arrays count as distinct marks; a fixed cut array already determines every small cell assignment.

All original small points and the large points near the moved boundary windows are known from the decoration and endpoint words. Decode a potential mover's opposite coordinate by its signed same-cell occurrence rank from the matched end. Unaffected points in a matched large cell remain monotone. For each arrival, compatibility with all old survivors is equivalent to equality of its ranks before that point on the first axis and before it in the destination's signed order on the second. These values are bounded end counts, or the old population of the destination cell minus a bounded end count, subtracting departures. They can therefore be compared symbolically once populations exceed the finite probe lengths. Check arrival-arrival order and all small or blank cells directly. This tests each proposed mark using finitely many endpoint letters, positive mathematical populations, and the small decoration only.

The number found in the finite search converges jointly for any fixed set of cut radii: endpoint words are asymptotically independent iid with optimizer letter probabilities, independent of the eligible allocation variables as every large size diverges. Deterministic stopping-word truncation has elementary binomial tails. Taking the search radius to infinity gives a finite almost-sure \(G_{i,d,K}\) or \(G_{d,K}\) and an effective enclosure for its bounded reciprocal mean. The proof uses the limiting local tail bound after passing \(n\to\infty\) at fixed radii. In the growing regimes one can first work on a compact positive allocation region, or the minimum-size event for small fixed \(\epsilon\), of limiting probability exceeding one half. Then discard the residual small probability in the original law. Uniformity of the endpoint distribution gives the same limiting evaluator and the same allocation law after the inverse weighting.

# Effective outer limit and examples

The exact coefficient of omitted gridded marks is a tail of a product of finite or summable tilted connected series. For each connected component,
\[
a_i^\#(n)\le C_i g_i^n(n+1)^{-\beta_i/2}
\]
with a computable \(C_i\). Near the positive optimizer this follows from uniform Stirling bounds and a quadratic entropy deficit followed by a shifted lattice Gaussian sum. For a direct global deficit, write \(x_e,x_v\) for masses and \(p_{ve}^*\) for optimal letter rates. Expanding relative entropy gives
\[
\log g_i-F(x)=\sum_v x_v
D\!\left((x_e/x_v)_{e\sim v}\,\middle\|\,(p_{ve}^*)_{e\sim v}\right).
\]
A zero strip contributes zero. Pinsker's inequality bounds this below by one half of \(\sum_{v,e}(x_e-p_{ve}^*x_v)^2\). The linear map in this expression has kernel exactly the optimizer line by connectedness; hence on the tangent hyperplane its smallest singular value is strictly positive, with an effective lower bound from the algebraic optimizer. Off a positive-coordinate ball, an elementary entropy bound and that gap dominate the polynomial count of population types. This proves the computable envelope. A union bound over one small size exceeding \(K\) divided by the number of small parts gives an effective product tail; use a power tail at maximum growth and a geometric tail at lower growth. The omitted-mark upper bound and monotonicity of the retained distinct classes finish both main statements, including positivity. In the pure case the same argument applied separately to disjoint neighborhoods of eligible shapes gives the type mixture. Equal-matrix placement labels do not split an atom; already at \(K=0\), \(r\) identical eligible placements multiply the connected gridding count by \(r\), not the distinct coefficient.

**Equal-slope example.** Two full positive \(2\times2\) components with column order \(A,B,A,B\) and row order \(B,A,B,A\) interleave in both axes. Here both sets of slopes are \(\{1\}\), so slope separation fails, but the end anchors are present. The filled template is shown with rows from top to bottom below:
\[
\begin{array}{c|cccc}
 &1&2&3&4\\\hline
4&A&0&A&0\\
3&0&B&0&B\\
2&A&0&A&0\\
1&0&B&0&B
\end{array}
\]
Its two central cuts govern disjoint families of paired diagonal moves. In each allowed direction, conditional on the central word, the required partner-end runs total the displacement and have independent fair letters. The four signed maxima consequently have geometric tails \(2^{-m}\), and the two move families use distinct word ends. Thus \(G_\infty=(1+U+V)(1+W+Z)\) with four independent variables of this tail, giving \(\mathbb E(1/G_\infty)=1/4\). Each gridded \(2\times2\) block has coefficient \(2/\sqrt\pi\) at \(4^n/\sqrt n\), so the connected convolution is asymptotic to \(4\cdot4^n\) and the distinct count to \(4^n\). See the [signed anchor proof](https://github.com/blakestone-x/math/blob/f438da322da061d30d2fc4bc1c6a44f10fc0edab/Derangement-limits/interleaved-signed-end-anchors-3697/theorem.md) for all paired cuts.

**Tight middle strip.** Place a negative singleton in the middle column above a two-column positive skinny component. Exact distinct counts are \(3\cdot2^{n-1}-2n\) for \(n\ge1\), whereas the gridded count is asymptotic to \(2\cdot2^n\). In particular a singleton inactive point can collapse into an empty-decoration representation. The [mixed theorem proof](https://github.com/blakestone-x/math/blob/023e9b9430ec895e0d7686a02e05f01e68763b59/Derangement-limits/interleaved-tight-decoration-enumeration-3696/mixed.md) gives the exact formula and fixed-point law for this example.

# Scope and references

Theorems A and B leave general overlapping slopes among several growing components outside their scope. Critical overlapping-slope anchoring has not been shown here. The arguments count distinct outputs and transfer the indicated shape and allocation laws; they do not derive generic fixed-point laws with tight interleaved decorations.

- N. Alshammari and D. Bevan, *On the asymptotic enumeration and limit shapes of monotone grid classes of permutations*, DMTCS 27 (2025), [DOI](https://doi.org/10.46298/dmtcs.14018), [arXiv v4](https://arxiv.org/html/2408.00607v4).
- D. Bevan, *Growth rates of permutation grid classes, tours on graphs, and the spectral radius*, Transactions of the AMS 367 (2015), [arXiv](https://arxiv.org/abs/1302.2037).
- D. Bevan, *Monotone Grid Classes: Limit Shapes and Enumeration*, Permutation Patterns 2025, [slides](https://sites.cs.st-andrews.ac.uk/pp25/program/slides/bevan.pdf).
- M. Albert, M. Atkinson, M. Bouvel, N. Ruškuc and V. Vatter, *Geometric grid classes of permutations*, [arXiv](https://arxiv.org/abs/1108.6319), §4.
- D. Bevan, R. Brignall and N. Ruškuc, *On cycles in monotone grid classes of permutations*, [arXiv](https://arxiv.org/abs/2410.05834). Their matrix-sum decomposition is different from the finite-decoration multiplicity used here.

This manuscript summarizes internally audited proofs and is prepared for expert review; it has not been externally reviewed or submitted.
