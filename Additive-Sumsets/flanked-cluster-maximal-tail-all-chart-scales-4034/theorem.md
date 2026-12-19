# Flanked interior triples at all normalized chart scales

**Theorem.** In the seven-mark joint Haar model of 3880, consider one split \(A\sqcup B\) with \(|A|=3,|B|=4\); in some chart of that split let \(\|u\|\asymp R^{-1}\) be the first shortest primitive dual length and let its generator count be at least \(c_0R^5\). Require that the \(A\)-marks have span \(\Delta\le\varepsilon\), and that two \(B\)-marks lie on opposite sides of the \(A\)-interval each at distance at least a fixed \(\eta>0\). Then, for \(R\ge2\) and sufficiently small \(\varepsilon>0\), the probability that any such normalized chart exists is
\[
O_{\eta,c_0}\bigl(R^{-10}\varepsilon^2\log(2R)
+R^{-35/4}\varepsilon^3(1+\log(1/\varepsilon))\bigr).
\]
No lower bound on the chart scale \(t\) or compactness hypothesis on the hyperplane lattice is needed. At \(\varepsilon\le R^{-35/36}\) this is \(O(R^{-35/3}\log(2R))\), and at any fixed power narrower the logarithm can be absorbed. This is comparability with the known balanced maximal-count exponent, not the global critical cutoff. It does not concern nonflanked clusters, arbitrary submaximal counts or arithmetic finite-degree convergence.

## Small scales: a nearby cross-support label compensates the degeneracy

Use the normalized columns \(A_j=(s_j,s_j(w_j-w_i)/t)\), \(s_j=t/(t+|w_j-w_i|)\) in 3880. For a real vector in the chart/split, choose \(a\) and \(b\) as the labels of the greatest magnitudes within \(A\) and \(B\) respectively, each at least one seventh of its half-sum. The anchor \(i\) is either \(a\) or \(b\). The definition of the chart scale \(F/H\le t\) gives \(|w_a-w_b|\le7t\). We can break the count into its finitely many \(a,b\) cases and reduce the threshold \(c_0\) by a fixed factor. Empty real chart cases need not be considered. All geometric conditions used below are then deterministic given the marks and the chart labels, not conditions on the sampled lattice.

Let \(t\) be below a sufficiently small fixed \(t_0=t_0(\eta)>0\). Write the second row instead with center \(w_a\): this is a bounded shear since \(|w_a-w_i|\le7t\). The \(a\) column has second entry zero and first entry bounded below, while \(b\) has first entry bounded below. The two flanking \(B\)-columns have centered second entries of opposite signs and absolute size bounded below; indeed their distances from \(a\) are at least \(\eta\) and from \(i\) at most their distances from \(a\) plus \(7t\). Moreover \(b\) and either flanking column form a uniformly robust pair: their normalized determinant has absolute value \(s_b s_j |w_b-w_j|/t\gg_\eta1\). The gap \(|w_b-w_j|\) is at least a fixed positive fraction of \(|w_i-w_j|\), because \(i,b\) are within \(7t\) of \(a\), while the flank \(j\) has distance at least \(\eta\) from \(a\).

The robust pair gives a vector \(z_A\) of bounded norm in the normalized kernel \(E\) with every \(A\) coordinate one: set those coordinates and solve the two equations in that \(B\) pair. To obtain \(z_B\), begin with every \(B\) coordinate one, and increase one flanking coordinate on the needed sign to cancel the centered second equation. The amount is bounded by the positive second-coordinate lower bound and uniform column norms. Use \(a\) to cancel the first equation, without affecting the second. Thus \(z_B\) is bounded and strictly positive on every \(B\) coordinate. Both constructions work even for \(t\ll\Delta\).

Write \(W_A,W_B\) for the genuinely supported normalized subspaces, of dimensions one and two, and mutually orthogonal. For first dual unit normal \(\nu\), projected-dual reciprocal \(M\), and \(M\le cR\) for a small constant \(c\), the 4028 depth/displacement test now yields
\[
\|P_{W_A}\nu\|,\ \|P_{W_B}\nu\|\ll M/R.
\]
Indeed \(Q\ll M\); use depth \(m=c'R\) with small \(c'\), since the shallow-strip count is \(O(R^4(m+Q))\). For \(W_A\), take \(q=\|P_{W_A}\nu\|\) and a unit vector \(v\in W_A\) pairing to \(q\). The vector \(qz_B-(\nu\cdot z_B)v\) is in \(\nu^\perp\), is bounded, and on all \(B\) coordinates is at least \(q\). Multiply by a small fixed multiple of \(m\) and round within \(Q\) in the hyperplane lattice. If \(q\gg Q/m\) this gives a short displacement positive in every \(B\) coordinate; adding to the deep endpoint creates a full-positive monomial and contradicts a counted component. The \(W_B,z_A\) version is identical.

If \(\varepsilon/t\) is below a sufficiently small fixed threshold, there is a fourth independent angular width. In positions \(A\) impose the first-row equation, giving a plane. The centered second-row functional on this plane is \(O(\Delta/t)\), since each of the \(A\)-marks is within \(\Delta\) of \(w_a\). Correct it using the robust \(B\) pair (also keeping first-row value zero). The resulting plane \(V\subset E\) contains \(W_A\), every unit vector in it has \(B\)-coordinates \(O(\Delta/t)\), and its cross-projection with \(W_B\) has norm \(O(\Delta/t)\). Applying the preceding displacement argument to \(V,z_B\) now forces \(\|P_V\nu\|\ll\varepsilon/t+M/R\). Hence the three widths \(O(M/R)\) and the additional width \(O(\varepsilon/t+M/R)\) are in uniformly transverse near-zero coordinates of the same sphere, with joint cost \(O((M/R)^3(\varepsilon/t+M/R))\) by bounded spherical projection density near zero. Without the extra width the cost \(O((M/R)^3)\) remains valid.

## Full integration

There are only finitely many discrete label choices per dyadic \(t\). Fix any. For \(t\le t_0\), all \(A\)-labels are free interior coordinates since they are flanked at margin \(\eta\), and \(b\) is another free interior coordinate by \(|w_b-w_a|\le7t\). Integrating first over \(w_a\) and then over the other two \(A\)-labels and \(b\), using the uniform free-density bound after any fixed ordering, gives weight cost \(O(\varepsilon^2 t)\). This is uniform even for \(t\ll\varepsilon\). For \(t\ge t_0\) there are finitely many scales and 4028 already applies, with weight cost \(O(\varepsilon^2)\).

At fixed weights unfold positively over the marked primitive first dual; the radial cost is \(O(R^{-5})\), and ordinary projected-dual Siegel costs \(O(R^{-1}M^{-4})\) per \(M\)-shell, with shape disintegrated only after dropping the marked vector's shortest condition. As in 4028, \(M\gtrsim R^{-1/4}\) deterministically by Minkowski. When \(M\ge cR\), use no angle constraint; this whole range contributes \(O(R^{-10})\). The angular cost \((M/R)^3\), used for \(t\lesssim\varepsilon\), gives \(O(R^{-9}M^{-1})\) per lower shell, hence \(O(R^{-35/4})\) after summation. With the additional width, for \(t\gg\varepsilon\) the per-shell contribution is
\[
O(R^{-10}+R^{-9}M^{-1}\varepsilon/t),
\]
so the whole conditional contribution is \(O(R^{-10}\log(2R)+R^{-35/4}\varepsilon/t)\). Weighting and summing \(t\lesssim\varepsilon\) costs \(O(R^{-35/4}\varepsilon^3)\), since the sum of these dyadic scales is \(O(\varepsilon)\). In \(\varepsilon\ll t\le t_0\) the first term sums geometrically while the second loses at most \(O(1+\log(1/\varepsilon))\), because \(\varepsilon^2 t(\varepsilon/t)=\varepsilon^3\). The bounded-scale 4028 contribution is included. This proves the assertion.

Primary methods and exact chart definitions originate in 3880, 3991 and 4028; the new step is the compensating nearby free cross-support label and unconditional small scale geometry. Reference links: [3880](https://github.com/blakestone-x/math/blob/main/Additive-Sumsets/higher-mark-finite-haar-generator-mean-3880/theorem.md), [3991](https://github.com/blakestone-x/math/blob/main/Additive-Sumsets/fixed-weight-haar-moments-above-two-3991/theorem.md), [4028](https://github.com/blakestone-x/math/blob/c5aa8f3953978b641a63ca97c23d140c4bd7c53e/Additive-Sumsets/seven-mark-interior-cluster-maximal-tail-4028/theorem.md). No novelty priority or external review asserted.


## General-dimensional variant

The same proof works for a fixed \(d\ge3\), with \(d+2\) marks, on any split with \(A\) a flanked cluster of \(j\ge2\) marks and with \(|B|\ge2\). The threshold is \(c_0R^d\). The two exact supported dimensions are \(j-2\) and \(|B|-2\), summing to \(d-2\); zero-dimensional supported spaces are simply omitted. The corrected first-row-zero \(A\)-space has dimension \(j-1\), so when \(\varepsilon/t\) is small the additional angular width is present. If \(|B|=2\), then for \(t\le t_0(\eta)\) the necessary nearby \(b\) cannot be either flank, so that range is empty; the bounded-scale argument remains valid. At bounded scales for any \(|B|\ge2\), the two flanks themselves give a robust normalized pair and the same \(z_A,z_B\) constructions (the shear is bounded since \(t\ge t_0\)). The count of shallow candidates before the displacement test is \(O_d(R^{d-1}(m+Q))\), from the \(d-1\)-dimensional affine layer and its covolume \(R^{-1}\).

With projected dimension \(d-1\), the shell factors are \(R^{-d}\cdot R^{-1}M^{-(d-1)}\), with minimum reciprocal \(M\gtrsim R^{-1/(d-1)}\). Multiplying by the \(d-2\) widths \(M/R\), and by \(\varepsilon/t+M/R\) when available, gives respectively
\[
 O_d(R^{-(2d-1)}M^{-1}),\qquad
 O_d(R^{-2d}+R^{-(2d-1)}M^{-1}\varepsilon/t).
\]
A spherical projection onto \(d-1\) transverse coordinates is bounded near zero in every dimension concerned. At \(t\le t_0\) the weight factor is \(O_d(\varepsilon^{j-1}t)\) by the same free-label argument; at bounded \(t\) it is \(O_d(\varepsilon^{j-1})\). Summing as above yields
\[
 O_{d,\eta,c_0}\left[
 R^{-2d}\varepsilon^{j-1}\log(2R)
 +R^{-(2d-1-1/(d-1))}\varepsilon^j(1+\log(1/\varepsilon))
 \right].
\]
For instance, a seven-mark flanked quadruple reaches the balanced maximal-count exponent up to logarithms at \(\varepsilon\le R^{-35/48}\). This is still only a sector result.

The normalized small-scale label and angular integrations were independently checked against the primary chart definition, including the empty small-scale case when the opposite support consists only of the two flanks. The result remains a maximal-count sector, not an exact cutoff.
