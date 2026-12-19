# Exact minimum volume of the distinct-sum body in every dimension

December 19, 2026. Independently internally audited. This resolves the finite-dimensional **section-volume** optimization; it does not determine a critical determinant or an optimal lattice packing.

For \(d\ge2\) and \(v=(v_1,\ldots,v_d)\in[0,1]^d\), let
\[
 N_v(x)=\tfrac12(\|x\|_1+|v\cdot x|+|(\mathbf1-v)\cdot x|),
 \qquad K_v=\{x:N_v(x)\le1\}.
\]
Put \(a=\lfloor d/2\rfloor\) and \(b=\lceil d/2\rceil\) in this theorem's volume formula. Then
\[
 \boxed{\min_{v\in[0,1]^d}\operatorname{vol}_d(K_v)
       =\binom{2a}{a}\binom{2b}{b}/d!.}
\]
The minimizers are exactly the balanced binary weights: all weights are zero or one, with the zero and one counts differing by at most one. For even dimension the two counts coincide. This strengthens the [high-dimensional asymptotic volume law](../high-dimensional-sharp-section-volume-3978/theorem.md) to an exact formula and equality classification; that paper's matrix lower bound and empirical near-minimizer characterization remain separate useful results.

## Separate convexity from a zonotope shadow system

Let
\[
 Z_v=\tfrac12\big([-1,1]^d+[-v,v]+[-(\mathbf1-v),\mathbf1-v]\big).
\]
The sums here are Minkowski sums. Its support function is \(N_v\), so \(K_v=Z_v^\circ\). The zonotope is centrally symmetric with center zero and contains the fixed half-cube, hence has nonempty interior and Santaló point zero.

Fix all but one weight and put the remaining one equal to \(t\). Express \(Z_v\) as the convex hull of the finitely many sign-sums of its \(d+2\) segment generators. Each sign-sum moves affinely in the same coordinate direction. To fit the usual definition of a shadow system as a set of starting points with a velocity function, merge identical affine paths and choose a generic starting parameter in \((0,1)\), avoiding the finitely many crossings of distinct paths. Translating the parameter puts the system in that form on the entire interval corresponding to \(0\le t\le1\). Applying [Meyer–Reisner, Theorem 1](https://arxiv.org/abs/math/0606305) (the centrally symmetric case is due to Campi–Gronchi), the reciprocal of the polar volume is convex in \(t\). Thus \(F(v)=1/\operatorname{vol}_d(K_v)\) is convex separately in each coordinate.

If \(B_i\in\{0,1\}\) are independent with \(\mathbb E B_i=v_i\), successive one-variable chord inequalities give \(F(v)\le\mathbb E F(B)\). Therefore its maximum is attained on a binary vector. If a real \(v\) also attains the maximum, every binary vector with positive rounding probability must be a maximizer.

## Balanced binary weights and the odd-dimensional equality case

With \(k\) ones and \(d-k\) zeroes, the gauge is the sum of two independent simplex-difference gauges. For a group of dimension \(j\), this gauge is \((\|x\|_1+|\sum x_i|)/2\). In the orthant with \(p\) nonnegative coordinates and \(j-p\) nonpositive coordinates the two absolute-coordinate sums are independently at most one, so the volume there is \(1/(p!(j-p)!)\). Summing orthants gives \(\binom{2j}{j}/j!\) by Vandermonde. The exponential integral for the sum of two gauges, or the beta integral in their two radii, therefore gives
\[
 \operatorname{vol}_d(K_B)=\binom{2k}{k}\binom{2(d-k)}{d-k}/d!
\]
also with an empty group. The consecutive ratio of \(c_k=\binom{2k}{k}\) is \(c_{k+1}/c_k=4-2/(k+1)\), which strictly increases in \(k\). For \(k<d-k-1\), moving one weight to the smaller group multiplies the product by \((c_{k+1}/c_k)/(c_{d-k}/c_{d-k-1})<1\). Thus among binary vectors exactly the balanced ones win.

If \(d\) is even, any fractional coordinate would give two binary outcomes of distinct weights-count totals, so a maximizing vector cannot contain it. If \(d=2m+1\), all rounded totals must be \(m\) or \(m+1\). As the number of possible totals is one plus the number of fractional coordinates, the only remaining possibility is one fractional coordinate \(t\), with \(m\) fixed zeroes and \(m\) fixed ones.

On that shadow family, \(\operatorname{vol}_d Z_t\) is constant. Indeed the zonotope determinant formula for these half-segments gives
\[
 \operatorname{vol}_d Z_v=1+d+\sum_{i<j}|v_i-v_j|.
\]
The \(d\)-subsets of the \(d+2\) generators involving neither, one, or both extra vectors contribute respectively \(1\), \(\sum_i(v_i+1-v_i)=d\), and the absolute two-by-two minors \(|v_i-v_j|\). In the balanced fractional family all \(t\)-dependent terms sum to \(m t+m(1-t)\). If some interior \(t\) maximized \(F\), convexity and equal endpoint maxima would force \(F\) constant on the whole interval: a strictly lower point on either side, joined to the farther endpoint, would give a strictly lower value at the interior maximum. The two affine functions hypothesis of [Meyer–Reisner, Proposition 7](https://arxiv.org/pdf/math/0606305) would then make every \(Z_t\) an affine image of its endpoint zonotope.

That is impossible. Each generator line is an edge direction of a full-rank zonotope: choose a supporting normal perpendicular to that line but not perpendicular to any distinct generator line, so its exposed face is the sum of the parallel segments and a point. Conversely, every edge direction arises from generators in this way. At the binary endpoint the edge directions split into two nonempty groups lying in complementary coordinate subspaces. At \(0<t<1\), the minimal dependence between the generator \(v\) and the coordinate basis vectors in its support forces those directions into one part of any complementary split: a minimal linear dependence cannot straddle complementary subspaces. This includes the fractional coordinate and all the fixed ones. The corresponding minimal dependence for \(\mathbf1-v\) includes the fractional coordinate and all the fixed zeros. Hence every generator direction is in one part, ruling out a nontrivial split. This affine-invariant distinction proves the odd case too.

## Finite diameter bound and strict leading lower bound

Write
\[
 c_d=\frac{\binom{2a}{a}\binom{2b}{b}}{2^d d!}.
\]
For a distinct-sum ruler with endpoints \(0,B\) and strictly ordered interior marks \(p_i\), the normalized weights \(v_i=p_i/B\) are strictly interior. The proved equality classification gives \(\operatorname{vol}K_v>2^d c_d\). As in the [projected congruence interpretation](../critical-size-regularity-and-diameter-3813/theorem.md), the normalized relation lattice has covolume \(B/[g(h+1)^d]\), where \(g=\gcd(p_1,\ldots,p_d,B)\ge1\), and is \(K_v\)-admissible. Minkowski's bound and integer diameter therefore give
\[
 D_{d+2}(h)\ \ge\ \lfloor c_d(h+1)^d\rfloor+1,\qquad h\ge1.
\]

For every fixed \(d\ge3\), even the leading diameter constant in the variational theorem of 3813 strictly exceeds \(c_d\). The body family on the closed weight cube is continuous and has uniformly comparable norms (for example \(\|x\|_1/2\le N_v(x)\le\|x\|_1\)). Thus minimizing pairs of shapes and admissible lattices have a joint attained minimum by Mahler compactness, after covolume normalization; the open ordered weights have the same infimum by density and small uniform dilations. Equality at \(c_d\) would force a minimum-volume shape and a density-one lattice packing by \(K_v/2\). Such a packing tiles: its union is closed and locally finite, and any hole would be an open set of positive missing volume per periodic domain. But the face of \(K_v\) supported by \(\sum_i x_i=1\) is the simplex \(\operatorname{conv}(e_1,\ldots,e_d)\). In fact \(N_v(x)\ge(\|x\|_1+|\sum_i x_i|)/2\), so points on that face have all coordinates nonnegative, and every nonnegative vector with sum one satisfies the gauge equality. For \(d\ge3\) this facet is not centrally symmetric, contradicting the [necessary facet condition for translative tiling](https://doi.org/10.1112/S0025579300010007). The argument supplies a strict gap, not a numerical value of that extra gap or an identification of the optimal packing shape. For \(d=2\) the facet obstruction does not apply.

## Quantitative comparison from binary rounding

Let \(V_d\) denote the displayed minimum and \(V_d^{(2)}\) the smallest volume among unbalanced binary weights (there is such a weight vector for \(d\ge2\)); it is strictly larger. If \(P_{\rm unbal}\) is the probability that the independent Bernoulli rounding is unbalanced, the chord inequality gives the additional fixed-dimensional estimate
\[
 \operatorname{vol} K_v\ \ge\
 \frac{V_d}{1-(1-V_d/V_d^{(2)})P_{\rm unbal}}.
\]
This estimate is consistent with the equality theorem; for the odd one-fractional case its denominator alone may equal one, and the affine-image argument above is what supplies strictness.

The independent audits checked the shadow-system hypotheses, the exact binary volumes, and the finite-dimensional equality classification. The shadow-system convexity and its affine equality theorem are classical; this proof applies them to the projected distinct-sum bodies. A targeted prior-art check found neighboring results, but no matching explicit formula; no priority or external peer review is asserted.
