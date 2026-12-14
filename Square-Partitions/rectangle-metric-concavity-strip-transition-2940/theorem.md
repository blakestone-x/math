# Metric concavity and the strip transition for prescribed-area rectangles (2940)

Fix \(k\ge3\) positive fractions \(\alpha_i\) summing to one and put \(\alpha=\min_i\alpha_i\), \(K=k-1\). Minimize total **internal** interface length, counting each interface once, among all labeled finite-perimeter partitions of those fractions, with no boundary-wall charge and no connectedness requirement. Equality of partitions means equality of each label up to null sets. The aspect parameter \(W\) is width divided by height. Write \(J(W)\) for the minimum in \((0,W)\times(0,1)\), and \(F(u)=J(\sqrt u)^2\), \(u>0\).

**Theorem.** In the positive-definite matrix \(M\), the squared minimum on a linear image of the unit square by any map \(A\) with \(A^{\mathsf T}A=M\) is concave. In particular \(F\) is concave, nondecreasing and satisfies \(F(u)=uF(1/u)\). There is a single strip-onset aspect ratio \(W_*>1\). On \(1\le W<W_*\) the minimum is strictly less than \(K\), and \(F\) is strictly concave on \(1\le u<W_*^2\). At \(W_*\) both a vertical-strip partition and a nonstrip partition minimize. For every \(W>W_*\), the only minimizers are the \(k\) full-height strips of widths \(W\alpha_i\), in any order. At \(u_*=W_*^2\) the one-sided derivatives obey
\[
 F'_-(u_*)\ge\alpha^2,\qquad F'_+(u_*)=0 .
\]
If \(\alpha_{(1)}\le\alpha_{(2)}\) are the two smallest fractions and \(x_K=(3K+2-\sqrt{(3K+2)^2-16K})/8\), then
\[
 \frac{1}{\alpha_{(1)}+\alpha_{(2)}}<W_*<
 \frac{2(1-x_K)\sqrt{x_K(K-x_K)}}{\alpha}.
 \tag{1}
\]
For equal fractions the improved lower bound is
\[
 W_*\ \ge\ \frac{k}{2}\left(2-\frac{\pi}{6}-\frac{\sqrt3}{4}\right).
 \tag{2}
\]
For ten equal areas the expression in (2) is strictly between \(5.2169\) and \(5.2170\), and the upper expression in (1) is strictly between \(22.6678\) and \(22.6679\). These are bounds on the transition aspect ratio, not an identification of it or a global ten-square solution.

## 1. Concavity on linear metrics

For a partition \(P\) of the unit square let \(d\mu\) be its interior interface measure, counted once, and \(T\) a measurable choice of either unit tangent on this rectifiable measure. The reduced boundaries of a finite Caccioppoli partition meet in pairs up to \(\mathcal H^1\)-null sets; thus \(\mu\) is also one half the sum of the relative label perimeter measures. Invertible linear maps carry these partitions bijectively and preserve the fractions. The length area formula gives the image length
\[
 L_P(M)=\int (T^{\mathsf T}MT)^{1/2}\,d\mu .
\]
Its square is a double integral of \(\sqrt{(T^{\mathsf T}MT)(S^{\mathsf T}MS)}\). The geometric mean of two positive numbers is concave jointly, by Cauchy–Schwarz applied to the two vectors of weighted square roots; it is strictly concave between any two positive pairs not proportional. Hence every \(L_P(M)^2\) is concave. Taking the infimum over the same nonnegative length class preserves concavity: the lower bound for an interpolated matrix holds with the two separate infima on its right for every partition \(P\). All the minima exist by relative BV compactness and lower semicontinuity on the bounded domain. The area formula, relative BV slicing and compactness used here are the standard results of [AFP][afp].

On the diagonal ray \(M=\operatorname{diag}(u,1)\) each fixed \(L_P(M)\) is nondecreasing and the infimum has the same property. A rotation followed by homothety gives \(J(W)=WJ(1/W)\). Vertical strips give \(F(u)\le K^2\) for all \(u>0\); on \(u\ge1\) horizontal strips cannot strictly improve this value. Since \(F\) is finite concave on \((0,\infty)\), it is continuous there. The single plateau form follows from monotonicity once a finite width of attainment is proved below. With a unit-area convention instead, if \(I(W)\) is the corresponding minimum, \(F(u)=\sqrt u\,I(\sqrt u)^2\); no concavity claim is made for \(I(W)\) directly.

## 2. Directional slicing and a finite upper threshold

Use physical coordinates in the width-\(W\), height-one rectangle. Let \(\nu\) denote either unit normal along the internal interfaces of a partition and put \(H=\int|\nu_x|\,d\mu\), \(V=\int|\nu_y|\,d\mu\), \(L=\mu(Q)\). Thus \(H,V\) are one half of the sums of the relative horizontal and vertical distributional variations of the labels. Minkowski's inequality gives \(L^2\ge H^2+V^2\), with equality (for \(L>0\)) only if \((|\nu_x|,|\nu_y|)\) is constant \(\mu\)-almost everywhere: apply the unit vector in the direction of \((H,V)\) in the pointwise Cauchy inequality and integrate its nonnegative slack.

For each \(i\), let \(\eta_i\) be the one-dimensional measure of the horizontal rows on which the intersection with label \(i\) has **zero** one-dimensional measure. Let \(D=\sum_i\eta_i\), \(s=\#\{i:\eta_i>0\}\). By Fubini at least one label has a positive slice on almost every row, so \(D\le K\). Almost every horizontal slice is a finite-perimeter partition of an interval and has at least as many internal jumps as its number of positive-length labels minus one. Integrating by BV slicing gives \(H\ge K-D\).

If \(s>0\), put \(x=D/s\in(0,1)\). A label with \(\eta_i>0\) can occupy on almost every vertical fiber at most \(1-\eta_i\) length, by Fubini, so its positive-fiber horizontal projection has measure at least \(W\alpha_i/(1-\eta_i)\). Almost every such vertical fiber is neither empty nor full for that label and therefore has at least one interior jump. Hence \(V_i=|D_y\mathbf1_{E_i}|(Q)\ge W\alpha_i/(1-\eta_i)\). Both \(V_i\le V\) for each label (its boundary is a subset of the once-counted interfaces), and \(\sum_iV_i=2V\). Taking a maximum or the half sum and using convexity of \(z\mapsto(1-z)^{-1}\) gives
\[
 V\ \ge\ \frac{W\alpha\,\max(1,s/2)}{1-x}.
\]
If \(L\le K\), it follows that
\[
(W\alpha)^2
 \le\frac{(1-x)^2sx(2K-sx)}{\max(1,s/2)^2}
 \le4(1-x)^2x(K-x).
\tag{3}
\]
For \(s\ge2\), the first expression on the right is \(4(1-x)^2x(2K/s-x)\), decreasing in \(s\). For \(s=1\), the comparison is \(2K\ge3x\), true for \(K\ge2,\ x\le1\). Differentiating \((1-x)^2x(K-x)\) gives \((1-x)[K-(3K+2)x+4x^2]\); the smaller root \(x_K\) lies in \((0,1)\) and is the unique maximum in that interval (the endpoint values are zero and the quadratic is positive at zero and negative at one).

If \(s=0\) and \(L\le K\), then \(H\ge K\) forces \(V=0,\ H=L=K\). Thus \(D_y\mathbf1_{E_i}=0\) for every label; BV slicing shows these labels are independent of height a.e. The resulting one-dimensional partition has exactly \(K\) internal jumps and \(k\) positive labels, so each label is a single full-height strip (up to null sets). In particular every nonstrip minimizer of length at most \(K\) has \(s>0\), so (3) proves the strip plateau exists and bounds its onset by the upper expression of (1), for now nonstrictly.

## 3. Strictness and plateau minimizers

Use the regular free-wall rectangle minimizer theorem [2673][regular] only for the following geometric implication. If the squared horizontal tangent component of a minimizer is constant almost everywhere on its true interfaces, a circular arc of nonzero curvature is impossible. There are at most two distinct unoriented straight directions with a given squared horizontal component, so no true \(120^\circ\) triple can occur (its three unoriented lines are distinct). A full closed simple straight component is impossible, and all remaining arcs are straight intervals between perpendicular open-side wall tips. They therefore join opposite sides and are parallel, since a horizontal and a vertical full-span interval would cross. With \(k\) positive labels, there must be at least \(K\) such intervals. At width \(W\ge1\) their perimeter is at least \(K\); for \(W>1\) an allowed minimizer of length at most \(K\) with this property must have exactly \(K\) vertical interfaces, making one strip per label.

For \(u_0<u_1\), equality in concavity of a fixed \(L_P(\operatorname{diag}(u,1))^2\) at a strict interpolation requires \(T_x^2\) constant \(\mu\)-a.e. Indeed, the two affine positive factors corresponding to \(T,S\) have proportional endpoint pairs only if \(T_x^2=S_x^2\); vanishing of the integral of the nonnegative strictness slack gives this for almost every pair, hence constancy by Fubini. This condition survives horizontal stretching, since the new component is the strictly increasing function \(ur/(1+(u-1)r)\) of the old squared component \(r\). If \(F\) has equality on the analogous chord, take an actual minimizer at the interpolated \(u\), pull it back to the square, and apply fixed-partition concavity: its endpoint values are at least the corresponding infima, so both that comparison and fixed-partition concavity must be equalities. The geometric implication excludes this in the proper nonstrip region and proves strict concavity there. The same argument taking a chord wholly within the plateau, with any prescribed \(u>u_*\) in its interior, proves that all minimizing partitions there are vertical strips.

At width equal to the upper expression in (1), the plateau value is attained. If a nonstrip minimized there, \(s>0\) and equality would hold throughout (3) and in \(L^2\ge H^2+V^2\). In particular its squared normal, hence squared tangent, component is constant on interfaces. As this width is at least \(W_*>1\) (see §4), regularity instead makes it a vertical-strip partition. Thus at the upper expression all minimizers are strips. The coexistence proof in §5 makes the upper inequality in (1) strict.

## 4. Explicit substrip competitors

For the two smallest fractions, put their union in a full-height end stripe of width \(W(\alpha_{(1)}+\alpha_{(2)})\) and split it horizontally at the height needed for the two fractions. Take ordinary vertical strips for the other labels. The length is \(K-1+W(\alpha_{(1)}+\alpha_{(2)})\), strictly below \(K\) for \(W< W_0=1/(\alpha_{(1)}+\alpha_{(2)})\). At \(W_0\) this competitor ties the strip length but has a genuine interior T junction between three distinct labels, with \(90^\circ,90^\circ,180^\circ\) sectors, so [2673][regular] forbids it from minimizing. It follows that the minimum is strictly below \(K\) at \(W_0\) as well, and continuity yields \(W_*>W_0>1\) since \(k\ge3\).

For equal fractions take \(W\ge k/2\), put \(w=2W/k\) and \(g_0=\pi/6+\sqrt3/4\). At the left end make the two labels fill \(0<x<f(y)\) separated by \(y=1/2\), where
\[
 f(y)=w-g_0+\sqrt{1-\min(y,1-y)^2}.
\]
Use \(f(y)<x<w+W/k\) for the next label, and leave the remaining vertical strips unchanged. The geometric order is valid: \(f(y)\ge w-g_0+\sqrt3/2>0\) since \(w\ge1\), and \(f(y)\le w+(1-g_0)<w+W/k\) since \(1/2<g_0<1\) and \(W/k\ge1/2\). The integrals \(2\int_0^{1/2}\sqrt{1-y^2}\,dy=g_0\) and reflection about mid-height give the exact required areas. The curved interface has length \(2\arcsin(1/2)=\pi/3\), the horizontal seam length is \(w-g_0+\sqrt3/2\), and the remaining \(k-3\) internal interfaces each have length one. The total is \(k-3+w+g_0\), strictly below \(K\) for \(w<2-g_0\). Monotonicity extends strict comparison to widths below \(k/2\), or one may use the simpler pair construction there. This proves (2) without claiming that the curved competitor minimizes.

## 5. Coexistence and the derivative jump

Since \(W_*>1\), take widths \(W_n\uparrow W_*\), \(1\le W_n<W_*\), with actual minimizers \(E^n\). Each has \(L<K\), hence some missing label rows. For any such partition \(H\ge K-D\) and \(V\ge W_n\alpha\) by §2, so
\[
 D\ge \frac{W_n^2\alpha^2}{2K},
\]
using \(K^2\ge (K-D)^2+W_n^2\alpha^2\) and discarding \(D^2\). Pass to a subsequence with one fixed label \(i\) missing on at least \(D/k\) rows in every member. Upon pulling back to the unit square, any vertical-strip partition \(S\) has label \(i\) of slice length precisely \(\alpha_i\) on all rows. Hence \(|S_i\setminus E_i^n|\ge\alpha_i W_n^2\alpha^2/(2Kk)\) in the normalized square, uniformly away from zero. Uniform relative-perimeter bounds and BV compactness give a limit at the same fractions, still not any vertical-strip partition. Varying the width has vanishing effect on the uniformly bounded lengths: for the same pullback interface with tangent \(T\), changing \(W\) to \(W'\) changes its anisotropic integrand by at most \(|W-W'||T_x|\). Relative lower semicontinuity at fixed width \(W_*\) therefore makes the limit an actual minimizer of length \(K\). A horizontal-strip minimizer is impossible since \(W_*>1\). This proves coexistence.

For the normalized pullback \(P_*\) of this nonstrip minimizer, write \(G(u)=L_{P_*}(\operatorname{diag}(u,1))^2\). Then \(F\le G\), with equality at \(u_*\). In the following integral \(ds\) and \(T\) are the **physical** arclength and unit tangent at width \(W_*\). Differentiating the square-root integrand (bounded on a compact positive \(u\)-interval) gives
\[
 G'(u_*)=\frac{L}{u_*}\int T_x^2\,ds
          \ \ge\ \frac{(\int |T_x|\,ds)^2}{u_*}
          =\frac{V^2}{u_*}\ge\alpha^2 .
\]
The first inequality is Cauchy–Schwarz using \(\int 1\,ds=L\); the last is §2 with \(s>0\) for a nonstrip of length \(K\). For \(u<u_*\), the slope \((F(u_*)-F(u))/(u_*-u)\) is at least the analogous slope of \(G\), so the left derivative of the concave \(F\) has the displayed bound. Its right derivative is zero because the plateau is constant.

## References and replay

The motivating affine-metric observation is recorded as an internal research contribution; the conclusions are stated without novelty priority. The geometric setting relates to the confined-foam computations of [Cox–Flikkema][cox]. The free-boundary double-bubble classification of [Corneli et al.][torus] concerns the flat infinite strip and periodic surfaces, not this arbitrary finite-rectangle \(k\)-label question. [Sroysang–Wichiramala][rects] formulate a different enclosure problem with rectangular components; [Rosales][anis] studies concavity in enclosed volume of an anisotropic isoperimetric profile, not matrix interpolation at fixed fractions used here. Literature checked 2026-12-14. The independent arithmetic companion only verifies the displayed decimal enclosures, not the BV or regularity arguments. Run \(\texttt{sha256sum -c SHA256SUMS}\) and \(\texttt{python3 -IB verify.py | diff -u replay.txt -}\).

[afp]: https://doi.org/10.1093/oso/9780198502456.003.0003
[regular]: https://github.com/blakestone-x/math/blob/c32173aeb4c5503249be19f01f0e4fd1abed245f/Square-Partitions/rectangle-minimizer-regularity-finite-topology-2673/theorem.md
[cox]: https://www.combinatorics.org/ojs/index.php/eljc/article/view/v17i1r45
[torus]: https://arxiv.org/abs/math/0308262
[rects]: https://thaijmath.com/index.php/thaijmath/article/view/68
[anis]: https://doi.org/10.1007/s12220-026-02476-z
