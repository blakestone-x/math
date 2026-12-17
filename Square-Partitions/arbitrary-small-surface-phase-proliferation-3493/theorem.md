# Arbitrary proliferation of phase transitions for small surface double bubbles

## Abstract

For each simple-peak surface analytic near the peak, either every small double bubble has two axial choices, or the number of unequal coexistence shares at a given small total area is uniformly bounded. No bound works for all analytic metrics, even on a torus. We prove linear independence of the full family of odd centered axial moment functions of each fixed odd degree at least three and use it to place arbitrarily many analytic transition curves. For a single smooth metric the number of transverse transitions can instead exceed **any prescribed growth rate**, in every open share interval at every sufficiently small total area. The same example gives arbitrary growth on every small dyadic total-area interval at fixed share. The construction uses a flat conformal perturbation and a comparison sensitive to the exact outer tip of the minimizing network. The finite alternative and arbitrary growth hold, respectively, on the quasianalytic and nonquasianalytic sides of a Denjoy–Carleman threshold.

## 1. Results

On a smooth connected closed Riemannian surface \(M\), let \(I(V,p)\) be the minimum total interface length, each interface counted once, among finite-perimeter partitions of prescribed areas
\[
                 (1-p)V,\qquad pV,\qquad |M|-V .
\]
Here \(r=\sqrt V>0\) is small and the smaller share \(p\) lies in \(0<p<1/2\). Count labeled minimizers up to null sets, not up to isometry. A **tie** means two minimizers. A corner in one parameter means distinct one-sided derivatives with the other parameter fixed.

A **simple peak** is a unique global maximum \(o\) of scalar curvature with negative definite Hessian having distinct eigenvalues. Use orthonormal eigenvectors \(X,Z\) ordered by increasing eigenvalue of the **negative** Hessian. We use the exact small-double-bubble reductions [R, S, G, F] recalled in §2. In particular, near a simple peak at most two minimizers are possible at any prescribed pair of sufficiently small positive areas. The question here is how often the choice switches as one parameter varies.

**Theorem A (analytic alternative).** If the metric is real analytic near a simple peak, one of the following holds:

1. At every sufficiently small \(V\), every \(0<p<1/2\) gives a tie.
2. There is a finite bound, depending on the metric, on the number of distinct ties in \(0<p<1/2\) for each sufficiently small \(V\).

This bound cannot be uniform over metrics. Given any finite list of nonempty open subintervals of \((0,1/2)\), repetitions allowed, there is a real analytic metric in every prescribed smooth conformal class (using its uniformizing analytic atlas) with a simple peak and distinct real analytic curves \(p=p_i(V)\), one in each indicated interval for all small \(V>0\), extending to interior points of the indicated intervals at zero. Along each curve there is a corner in \(p\), with two non-isometric minimizers.

**Theorem B (no smooth growth bound).** Let \(N:(0,1)\to[1,\infty)\) be any locally bounded function. In each smooth conformal class there is a smooth metric with a simple peak for which:

* In **every** nonempty open share interval \(J\subset(0,1/2)\), for **every** sufficiently small \(V>0\), the map \(p\mapsto I(V,p)\) has at least \(N(V)\) distinct corners in \(J\).
* For every compact \(K\subset(0,1/2)\), for **every** sufficiently small \(V>0\) and **every** \(p\in K\), the map \(v\mapsto I(v,p)\) has at least \(N(V)\) distinct corners in \(V/2<v<V\).

All counted corners are simple crossings of two smooth values and have two non-isometric minimizers. The thresholds can depend on \(J\) or \(K\). The metric may be taken to agree to infinite order at its peak with one analytic near the peak in alternative 1 of Theorem A.

Theorem C in §8 specifies the stronger derivative classes on both sides. Theorem B concerns a single metric per prescribed rate, not a sequence of metrics depending on \(V\). In particular, choosing a rate tending to infinity rules out a general uniform bound even on any compact positive-length share interval strictly inside \((0,1/2)\). It does not assert infinitely many corners at any single fixed positive area. Compare [O], where area corners occur along selected intervals for every fixed unequal share, and [G], where a generic nonvanishing test gives at most one unequal transition on compact share ranges. Our proliferation examples need not satisfy that generic test.

## 2. Two competing values

We give the parts of the reduction that matter here, in particular the distinction between critical frame values and stationary partitions. All uses of compact parameter ranges below can be made on slightly larger compact neighborhoods.

### 2.1. Positive shares

For the standard planar double bubble of areas \(1-p,p\), write \(c_i,R_i\) for the outer centers and radii. In reference coordinates the vertices are \(0,L_0e_1\), and \(e_2\) points from the first center toward the second. Write
\[
 w(y)=\max\left(0,\frac{R_1^2-|y-c_1|^2}{2R_1},
                   \frac{R_2^2-|y-c_2|^2}{2R_2}\right),
 \qquad \beta=\tfrac12\int w.
\]
Use expectation against \(w/(2\beta)\), centroid \(Y=\mathbb E y\), and centered coordinates \(x=(y-Y)\cdot e_2,\ z=(y-Y)\cdot e_1\).

For \(p\) in a compact subinterval of \(0<p<1\), use [R, §§4–5], [S, §§4–5] and [G, §2]. The starting vertex and orthonormal frame specify a smooth exact-area comparison network, with a geodesic chord direction as its first frame vector. The recentered parameters are the starting point moved by the exponential of \(r\) times the framed vector \(Y\), with parallel transport of the frame. Write \(b\) for this center and \(\theta\) for the frame angle locally in one orientation component. The normalized length \(F\), physical length divided by \(r\), has four critical branches near the frames with limiting images of \(e_2,e_1\) equal respectively to \(\sigma X,\tau Z\), \(\sigma,\tau\in\{+,-\}\). More precisely each solves
\[
             r^{-2}\partial_b F=0,\qquad r^{-4}\partial_\theta F=0
             \tag{1}
\]
near the corresponding frame over \(o\). The divided equations extend smoothly with invertible Jacobian at zero. The centers are \(o+O(r^2)\) and frame angles are within \(O(r)\) of their limits. In fixed oriented local coordinates with axes \(X,Z\), rescaling about \(o\) by \(r^{-1}\) gives the limiting network in coordinates \((\sigma x,\tau z)\), with smooth convergence of the constant-speed arc parametrizations. We may include compact auxiliary smooth parameters in the metric as long as the hypotheses persist. These claims follow from the uniform compact-parameter argument of [G, §2]: the planar configurations and nonsingular shooting systems vary smoothly, and the limiting axial variance inequality and the simple Hessian gaps are strict on compact ranges. Alternatively any failing sequence admits a convergent parameter subsequence for the reduction and its implicit systems.

Write \(F_{\sigma,\tau}\) for the branch values,
\[
 E_\sigma=\tfrac12(F_{\sigma,+}+F_{\sigma,-}),\qquad D=E_+-E_- .
\]
Then
\[
 I(r^2,p)/r=\min(E_+,E_-),\qquad
 D(p,-r)=-D(p,r),\qquad D(1-p,r)=-D(p,r).
 \tag{2}
\]
Indeed, every branch is an admissible comparison. A minimizing frame of a given axial sign forces both transverse branches with that sign to represent the same minimizer, from the two starting vertices. Equality of the means is exactly a tie. No equality between the two losing frame values or stationarity of losing comparisons is assumed. The symmetries are the frame reversals of [G, (3)].

A simple zero in either \(p\) or \(r>0\) gives a corner by (2). It also implies that the minimizers are not related by an isometry. At a tie all four shots are physically stationary. Their length derivatives in any smooth variation of the prescribed parameters are the pressures paired with area derivatives, by first variation; use physical lengths \(r F_{\sigma,\tau}\). Isometric minimizers have identical pressures relative to the exterior, determined by their signed outer curvatures. Their derivatives would therefore agree, contradicting simplicity. The three areas are distinct for small \(V\), so even forgetting the labels cannot circumvent this argument.

### 2.2. The analytic endpoint and alternative

For a metric analytic near \(o\), these branches are analytic locally in \(p,r\) through \(r=0\), including near equality. Only small neighborhoods of \(o\) are needed for the branch equations. In detail, use an analytic local frame. Normal coordinates, angular rotations and transports, the curvature ODEs over bounded times and the area primitives in [R] are analytic in their data. The planar reference varies analytically: the dilation and special conformal transformations of [R, §4] have invertible area Jacobian and give the local circular diagrams. Equivalently use the analytic area and endpoint systems there with the area parameter varied; the actual nearby standard diagrams satisfy them by continuity and hence are the unique solutions. The centroid is analytic by integrating polynomial scores over the two cells using primitives on the analytic arcs. The divisions in (1) preserve analyticity because the lower Taylor terms vanish. Analytic implicit functions give the result.

We also need the endpoint \(p=0\). Use the alternative exact shots of [F, §§3–6] on a small interval in \(h=\sqrt p\) next to zero. These yield smooth critical means with the same test of equality for two minimizers when \(h,r>0\). Their analytic extension in \(h,r\) at the corner follows directly from the construction:
* The reference angles are analytic through collapse. With smaller-to-larger radius ratio \(a\), the two small caps have radii \(a,a/(1-a)\) at large radius one, and angles analytic at zero by the cap formulas of [Q, §§2–3]. Their area is \(a^2(2\pi/3-\sqrt3/2+O(a))\), with analytic factor, so \(a\) is analytic in \(h\) at zero. Total area tends to \(\pi\) analytically. The scaled scores and moments are analytic there by integration on the scaled caps, or by removal of the apparent radius denominators after using the analytic arc formulas and boundedness.
* In [F, §3] the large-arm equation with one sine forcing and the rescaled small-arm equations are analytic, with nonsingular implicit equations through zero. The center equations after division by \(r^2\) are analytic as before.
* Subtracting a common angle value and dividing the center-optimized lengths by \(h^3 r^4\) in [F, §§5.4–6] preserves analyticity. Indeed the two separate jet vanishings there force this factor in the convergent series. The four angular critical branches then use nondegenerate implicit equations.

The two gaps from these charts need not agree as functions: on overlaps at positive shares and scales their **zero sets** agree by the characterization of minimizers.

On a sufficiently small connected parameter box, the gap is either identically zero or has a first nonzero coefficient in powers of \(r\) as a function of the share coordinate. In the latter case divide by this power. On a compact subinterval the resulting limiting coefficient has finitely many zeros, counted with multiplicities. At a zero of order \(j\), its \(j\)-th derivative stays nonzero in a neighborhood for all sufficiently small \(r\), so Rolle's theorem bounds the count there by \(j\); off those neighborhoods use compact separation from zero. A finite chain of overlapping boxes covers the closed share interval in the two coordinates. If one gap vanishes identically, all others do by agreement of positive-scale ties on open overlaps and analyticity. Otherwise the finite bounds add. This proves the alternative in Theorem A.

## 3. Odd moment independence and the two axial tips

The following planar result does not depend on any surface.

**Lemma 1.** For each \(m\ge1\), the \(m+1\) functions
\[
                \mathbb E[x^{2i+1} z^{2(m-i)}],
                    \qquad 0\le i\le m,
                \tag{3}
\]
of \(0<p<1/2\) are linearly independent, even on any nonempty open subinterval. If \(\ell_+(p)\) and \(\ell_-(p)\) denote the maximum of \(x\) and of \(-x\) on the planar network, then
\[
                 \ell_+(p)>\ell_-(p)>0 ,
\]
and \(\ell_+\) is real analytic and nonconstant.

### 3.1. Cap algebra

Scale the larger radius to 1, the smaller to \(a\in(0,1)\); in these coordinates the outer centers are \((0,0),(d,0)\) with \(d=\sqrt{1-a+a^2}\). Write \(u,v\) for axial and transverse coordinates and \(w\) for the corresponding unnormalized maximum of the two scores and zero. Let
\[
 A_{kl}=\int u^k v^{2l} w\,du\,dv,\qquad
 M=A_{00},\qquad B=A_{10},\qquad b=B/M .
\]
Changing back to unit total chamber area and dividing by \(M\) multiplies all centered integrals of the fixed degree by a common positive function. The share is strictly increasing with positive derivative in \(a\) by [Q, §2]; the dependence is analytic on this open range by the circle cap formulas. It suffices to prove independence in the current normalization.

Use [Q, §3], writing \(\theta=\arccos((2-a)/(2d))\), \(s=\sqrt3\tan(\theta/2)\). The density is the full first-disk score with three cap corrections, each a quadratic disk score \((R^2-(u-c)^2-v^2)/(2R)\) on its cap. The signs, radii, centers and half-angles are
\[
 \begin{array}{c|c|c|c}
 -&1&0&\theta\\
 +&a&d&\pi/3+\theta\\
 +&a/(1-a)&d/(1-a)&\pi/3-\theta .
 \end{array}
\]
The first two caps point right and the last left. The quantities \(a,d\) and all endpoint sines and cosines are rational in \(s\), since \(a=4s/(3+2s-s^2)\), \(d=(2-a)/(2\cos\theta)\).

Consequently every \(A_{kl}\) is affine in \(\theta\) over \(\mathbb C(s)\). Indeed, integrating first in \(v\) reduces the moment on each cap to a constant times
\[
 R^{-1}\int u^k\big(R^2-(u-c)^2\big)^{l+3/2}\,du .
\]
Putting \(u=c\pm R\cos t\) gives a trigonometric polynomial integrated from zero to the cap half-angle. Its constant mode supplies the only angle term. Let \(\pi c_l\) be the full unit-disk \(A_{0l}\) before correction, so \(c_l>0\). For \(k=0\) the constant mode on a radius-\(R\) cap is \(c_l R^{3+2l}\), by taking half-angle \(\pi\). For \(k=1,l=0\) it is the corresponding mass coefficient times the axial center: the additional cosine times an even power of sine integrates to zero from zero to \(\pi\). Thus the coefficients of \(\theta\) are
\[
 \begin{split}
 C_l&=c_l\left[-1+a^{3+2l}-(a/(1-a))^{3+2l}\right]
                   &&\text{for }A_{0l},\\
 C_B&=c_0 d\left[a^3-a^3/(1-a)^4\right]
                   &&\text{for }B .
 \end{split} \tag{4}
\]

We may regard \(\theta\) as an indeterminate for rational identities in these moments. Indeed \(\theta=2\arctan(s/\sqrt3)\) is transcendental over \(\mathbb C(s)\). If a polynomial relation held on an open interval, analytically continue it from a point where the polynomial is nonzero as a polynomial in the angle. Repeated loops about \(i\sqrt3\), avoiding the other pole and all coefficient poles, add a nonzero period each time, since \(\theta'=2\sqrt3/(3+s^2)\) has a simple pole of nonzero residue there. This gives infinitely many angle roots at the starting point, a contradiction.

### 3.2. Distinct pole orders

Use the **formal zero** \(\theta_*\in\mathbb C(s)\) of the affine expression for \(M\). At this value \(B\) and every \(A_{0l}\), \(l\ge1\), are nonzero in \(\mathbb C(s)\). To check this, evaluate first on the actual geometric branch as \(a\downarrow0\):
\[
 M=\pi c_0+c a^3+O(a^4),\qquad B=c a^3+O(a^4),\qquad
 A_{0l}=\pi c_l+O(a^{3+2l})\quad(l\ge1),
\]
with \(c>0\). In fact the excess over the full first-disk positive score is supported in the second disk, where \(u=1+O(a)\), \(v=O(a)\). In coordinates \(u=d+a y_1,\ v=a y_2\), after division of the scores by \(a\), the second score is \((1-|y|^2)/2\) and the first is \(1/2-y_1+O(a)\). The positive excess over the maximum of zero and the latter has strictly positive limiting integral, for instance by testing near \((1/2,0)\). The error is \(O(a)\) there in uniform norm by the Lipschitz property of maximum, proving the expansions.

Moving to \(\theta_*\) subtracts \(M C_B/C_0\) from the actual \(B\) and \(M C_l/C_0\) from \(A_{0l}\). Since \(C_B=O(a^4)\) and \(C_l=-c_l+O(a^4)\) for all \(l\ge0\), the resulting leading terms are \(c a^3\) and \(-c(c_l/c_0)a^3\) for \(l\ge1\), as required.

For \(i<m\), the centered integral of \((u-b)^{2i+1}v^{2(m-i)}\) has a pole of order \(2i+1\) at \(\theta_*\): only the highest power of \(b=B/M\) contributes at this order. For \(i=m\), the first two terms of the binomial expansion combine to
\[
                         2m B^{2m+1}/M^{2m},
\]
and all remaining terms have smaller pole order. Here the pole order is \(2m\), distinct from each of the previous ones. This proves the linear independence in (3).

### 3.3. Tip asymmetry

The leftmost and rightmost points have axial coordinates \(-1,d+a\), with midpoint coordinate \(b_0=(d+a-1)/2>0\). For \(q>0\), reflect \(b_0+q\) to \(b_0-q\). The first score strictly increases under this reflection. Moreover, writing \(u'=(1+d+a)/2-q\), the reflected first score and the original second score are respectively
\[
     u'-((u')^2+v^2)/2,\qquad
     u'-((u')^2+v^2)/(2a).
\]
Hence the reflected density dominates the original, strictly on a set of positive area, and \(b<b_0\). Writing \(\mathcal A\) for the union area of the two disks, the two extrema give
\[
 \ell_+=(d+a-b)/\sqrt{\mathcal A},\qquad
 \ell_-=(1+b)/\sqrt{\mathcal A}.
\]
Each is realized at a unique nondegenerate tip in the interior of an outer arc. They are analytic on \(0<a<1\); the union area is given by ordinary circular segments. Since \(\mathcal A=\pi+O(a^2)\), the expansion \(\ell_+=(1+a/2+O(a^2))/\sqrt\pi\) proves nonconstancy. This completes Lemma 1.

## 4. Arbitrarily many analytic curves

### 4.1. A local reflection in every class

We record an elementary construction to make the global peak requirement explicit. Use uniformization in the prescribed class, with constant scalar \(\bar S<1\) by scaling. This also applies to nonorientable surfaces by descent from the orientation cover: the normalized flat and negative metrics descend by uniqueness, and a fixed-point-free anticonformal involution of the sphere is conjugate to the antipodal map (send one exchanged pair to zero and infinity and rescale the resulting \(z\mapsto c/\bar z\), \(c<0\)). Take local space-form coordinates \(\xi,\zeta\) at \(o\), in which the metric is \(e^{2\bar f}(d\xi^2+d\zeta^2)\) with \(\bar f=-\log(1+\bar S w^2/8)\), \(w^2=\xi^2+\zeta^2\). Use the local target
\[
                    f_0=-w^2/8+a_1\xi^4+a_2\zeta^4,
                    \qquad 1<a_1<a_2.
\]
Its scalar is \(e^{-2f_0}(1-24a_1\xi^2-24a_2\zeta^2)\), giving a strict simple local peak with \(X\) along \(\xi\), \(Z\) along \(\zeta\).

Write \(f_0-\bar f=-d_0 w^2+R_4\), \(d_0=(1-\bar S)/8\), \(R_4=O(w^4)\) with differentiated estimates. Replace \(\bar f\) by
\[
                \bar f-d_0 w^2\chi(q)+\chi_2(q)R_4,
                \qquad q=\log(w/\epsilon).
\]
Here \(\chi\) cuts from one to zero monotonically on a fixed sufficiently long interval \([0,T]\), with \(\chi''\le0\) on the first half, \(\chi\le1/2,\ \chi''\le1\) on the second. One can integrate and dilate a smooth symmetric single-peaked bump. The second cutoff acts only on the second half. On the first half this adds a nonnegative function with nonnegative Laplacian to \(f_0\), since \(\Delta(w^2\chi)=4\chi+4\chi'+\chi''\). Thus the scalar is still strictly below 1 off the peak by the formula \(-2e^{-2f}\Delta f\). On the second half the last Laplacian of \(w^2\chi\) is at most 3 and the cut remainder has Laplacian \(O(w^2)\). The new scalar is at most \(\bar S+6d_0+O(w^2)<1\) for sufficiently small \(\epsilon\). This gives a smooth metric \(g_0\) equal to the analytic target near the unique peak.

Reflection \(\xi\mapsto-\xi\) is an isometry **in the chart**. All small minimizing clusters lie inside it, by the small-volume reduction. Reflection sends one to a minimizer of opposite axial sign, since in the planar limit it reverses the ordered axial direction, uniformly on compact unequal share ranges. Thus all four critical branches there are minimizing for \(g_0\). In particular \(g_0\) is in alternative 1 by §2.2.

### 4.2. Interpolating an odd coefficient

Take \(m\ge1\), \(k=2m+3\), and a homogeneous polynomial \(P\) of degree \(k\) odd in \(\xi\) and even in \(\zeta\). Perturb \(g_0\) conformally by \(e^{2uP}\) near the origin, with a fixed smooth cutoff of the exponent inside the chart and \(u\) a small real constant. The simple peak and its frame persist since jets through degree four are unchanged. For the new gap, on compact unequal share ranges,
\[
                  D(p,r)=4u\beta\,r^k\mathbb E[(\Delta P)(x,z)]
                              +O(r^{k+2}).
                  \tag{5}
\]
This is the variation argument of [G, §3] for a general polynomial of this parity. We give the details relevant to the extension. In the chart scaled by \(r\), the metric derivative in \(u\) equals \(2r^k P\) times the current scaled metric on fixed bounded sets. Hold the recentered frame parameters fixed in the derivative of each branch length, since their contributions vanish by (1). The metric derivative has order \(r^k\) in fixed smooth norms; this order passes to the induced arc motions by the linearized transport and curvature ODEs on bounded sets and the uniformly invertible endpoint and area systems of [R]. The Euclidean limiting arcs are stationary for length minus the outer pressures times the two areas. Subtracting that area combination in the actual derivative changes nothing since the areas are exact. The resulting shape derivative is \(O(r)\) at the current arcs in \(C^1\)-dual norm, by smooth convergence with nonvanishing speeds. Its contribution is \(O(r^{k+1})\), even for a losing, not necessarily physically stationary, shot.

The direct metric term divided by \(r^k\) tends to the boundary integral of \(P\) minus twice the pressure-weighted cell integrals, on the signed planar model. This equals
\(2\beta\mathbb E[(\Delta P)(\sigma x,\tau z)]\) by integration by parts, since the distributional Laplacian of \(w\) is interface length measure minus twice the pressure-weighted area measure [C, (13)], using the **positive** potential here. It is odd in \(\sigma\) and independent of \(\tau\). Integrating the derivative from zero, where the gap vanishes, gives (5) by the signed-scale symmetry. The calculation holds with smooth share derivatives by Taylor expansion of the smooth families.

Every homogeneous polynomial of degree \(2m+1\) odd in \(\xi\) and even in \(\zeta\) is such a Laplacian. For example integrate each monomial twice in \(\zeta\) and remove the other Laplacian term recursively in decreasing powers of \(\xi\). Therefore the leading coefficient, divided by \(4u\beta\), ranges over the whole span of (3).

For a list of \(n\ge1\) prescribed intervals, choose pairwise disjoint open subintervals inside them, one per entry. Use \(m=2n-1\). Choose two points in order inside each subinterval so that the \(2n\) evaluation vectors of (3) are independent. Indeed assign each point its own smaller open interval, then choose successively: on every open interval the vectors span the whole space by Lemma 1. Interpolate opposite signs within each pair. All interior zeros may be made simple while retaining these signs: add a small multiple of \(\mathbb E[xz^{2m}]\), strictly negative throughout by [G, (5)]. For the quotient by this function choose a regular value arbitrarily near zero, by Sard's theorem. Thus at least one simple zero occurs in each required interval.

Choose \(P\) accordingly and \(u\ne0\) sufficiently small. Dividing (5) by \(r^k\) gives an analytic function, even in \(r\) and therefore analytic in \(V=r^2\) near each simple zero. The implicit function theorem gives the distinct curves and (2) gives the claimed corners.

### 4.3. Global real analyticity

The prescribed finite complexity can be realized by a globally analytic metric in the same class. Use the analytic atlas of the constant-curvature background. In this atlas a smooth log conformal factor can be approximated in \(C^\infty\) by analytic functions with any specified finite jet **of that factor** at \(o\) preserved. Indeed use a real analytic Euclidean embedding by the classical analytic embedding theorem [A], extend the function smoothly with compact support in ambient space by a tubular neighborhood and cutoff, and convolve with shrinking Gaussians. The convolutions are analytic and converge in all smooth norms on the embedded surface. To repair a fixed finite jet, polynomial functions of two ambient linear coordinates independent on the tangent plane realize every such jet; use their fixed finite-dimensional linear right inverse on the jet error. This correction tends to zero.

Apply the approximation to the just-constructed metric. Preserve a sufficiently high finite jet so that the gap coefficients through order \(k\) are unchanged. Such an order exists uniformly on the chosen compact share intervals: differentiating the transport, exponential and curvature equations at scale zero uses only finitely many metric derivatives at \(o\) at each order, as do their frame derivatives. Inverting the smooth endpoint and area systems and then (1), with at most the indicated four orders of division at each differentiation step, preserves this property; cf. [G, §2]. The simple global peak is preserved by closeness in \(C^4\) and the matched jet. Thus the same leading coefficients and simple zeros give the required curves for a globally analytic metric. This completes Theorem A.

## 5. An ultraflat perturbation

We turn to Theorem B. We need a phase that can grow as fast as prescribed, yet change very little across the layer carrying the leading integral. The same perturbation will work on all compact share ranges.

### 5.1. A growth function

There is a smooth positive strictly increasing convex function \(U\) on a small interval \(0<x<x_0\), flat at zero, with
\[
 U(x)\le \frac{x^2}{(1+\sup_{x^3\le V\le1/2}N(V))^2}.
 \tag{6}
\]
To construct it, take a nonnegative smooth partition of unity subordinate to overlapping dyadic intervals tending to zero. Take a strictly positive linear combination \(\psi\) of its functions with coefficients so small that (i) on each support the coefficient is at most the infimum of the reciprocal of the denominator in (6), and (ii) on the \(j\)-th interval the weighted summand has norm at most \(2^{-j^2}\) through derivative order \(j\). Use intervals comparable to \(2^{-j}\) with bounded overlap. The infima are positive by local boundedness. Then \(\psi\) extends smoothly by zero to the left and is flat at zero. Set \(U(x)=\int_0^x(x-y)\psi(y)\,dy\), and use monotonicity of the reciprocal bound.

Set \(H=1/U\). Each fixed derivative of \(H\) grows at most as a fixed power of \(H\), by differentiation of a reciprocal. We have
\[
 H'<0,\quad |H'|\ge H/x,\qquad
 \eta(a):=\sup_{0<x\le a}\frac{\sqrt{H(x)}\,|H''(x)|}{|H'(x)|^2}
                  \longrightarrow0 \quad(a\downarrow0).
 \tag{7}
\]
In fact \(U\le xU'\). Also \(|U''|\le C\sqrt{U'}\): multiply \(U'\) by a nonnegative smooth cutoff equal to one near zero, extend by zero, and apply the quadratic Taylor upper bound with bounded second derivative to this nonnegative function, minimizing the upper bound over displacements. Consequently
\[
             |H''|/(H')^2\le2/H+U^2|U''|/(U')^2
                              \le 2/H+C x^{3/2}/\sqrt H .
\]
For every fixed \(C_0>0\), \(H(C_0r)\) grows faster than every inverse power of \(r\), and
\[
                      \sqrt{H(C_0r)}/N(r^2)\longrightarrow\infty
 \tag{8}
\]
by (6), since \((C_0r)^3\le r^2\) eventually.

### 5.2. The metric

Take \(g_0\) from §4.1. Near the peak define
\[
 \phi(\xi,\zeta)=
 \begin{cases}
       e^{-H(\xi)}\sin\sqrt{H(\xi)},&\xi>0,\\
       0,&\xi\le0 .
 \end{cases}
 \qquad g_t=e^{2t\phi}g_0,\qquad 0\le t\le1 .
 \tag{9}
\]
Extend the exponent by a smooth cutoff supported in the peak chart and equal to one on a smaller neighborhood. The function before cutoff is smooth and flat on \(\xi=0\): on the positive side its derivatives of any given finite order are bounded by a fixed power of \(H\) times \(e^{-H}\). By cutting off on a sufficiently small scale we can ensure arbitrary prescribed finite-order smallness, all jets at the peak unchanged. Thus the simple peak persists for all \(t\); for instance, use uniform negative definiteness of the coordinate scalar Hessian near the peak and the fixed scalar gradient there. Our desired metric is \(g_1\).

## 6. Comparing the true branch energies

Fix any compact share interval in \((0,1/2)\). All subsequent estimates are uniform on it. Use coordinates
\(x=\xi/r,\ z=\zeta/r\), and the scaled metric with entries \(g_t(rx,rz)\); its lengths and areas are physical lengths and areas divided by \(r\) and \(r^2\), respectively. For small \(r\) the cutoff is one on all fixed bounded scaled regions used below.

Let \(F(t)\) denote one critical branch of normalized lengths at \(p,r\), suppressing its sign indices \(\sigma,\tau\). Let \(A_t=A_t(p,r)\) be the maximum \(x\) of the corresponding scaled network and \(H_t=H(rA_t)\). By §2 and Lemma 1, this maximum is positive and is attained at a unique nondegenerate point in the interior of an outer arc. It is smooth in all parameters, up to \(r=0\), with limit \(\ell_\sigma(p)\). Indeed one has smooth convergence in the scaled chart: the unscaled recentered position differs from the origin by \(O(r^2)\) and the rescaling of the actual smooth arc coordinates by \(r^{-1}\) has a removable zero. Compact separation away from the limiting maximum and the implicit function theorem at it prove the assertion. The geodesic chord joining the vertices is uniformly below this maximum in \(x\), since in the limit the chord is a transverse segment at a strictly smaller axial coordinate.

### 6.1. A support-sensitive bound

For any fixed \(j\ge1\) and fixed finite orders of \(p,r\) differentiation, the derivatives of \(\partial_t^j F(t)\) and \(\partial_t^j A_t\) of those orders are bounded by
\[
                         C r^{-C} H_t^C e^{-jH_t}.
 \tag{10}
\]
Constants may increase with derivative orders. It matters here that \(H_t\) uses the **actual tip**, not the maximum of a slightly larger region. A second-order estimate obtained just on a large ball need not be negligible compared with the signal.

We prove (10) in the following steps.

**Fixed input.** For \(r>0\) parametrize the initial frame by \(\lambda\), consisting of the starting vertex in the scaled coordinates and the inclination of the geodesic chord, in a fixed orientation component. Use the chart's coordinate axes orthonormalized in the metric at that vertex. This is just a change of variables for [R, §4]. In the scaled chart, shoot the three constant-curvature arcs with the same prescribed initial directions relative to the frame, including a common angular offset. Set their endpoints equal to the point reached by a geodesic of length \(L\) in the chord direction. Use the same orientation convention as the initial frame to rotate the tangent in the curvature equations. The six endpoint equations first determine the three signed curvatures and three lengths. The two bounded areas then determine \(L\) and the angular offset. These are the intrinsic equations of [R], since applying the exponential chart preserves the endpoint conditions, turns and arclengths. Both Jacobians are uniformly invertible on the branches by their limiting planar ranks in [R]. Compute each area in the fixed chart by integrating
\[
                 -\left(\int_0^z\sqrt{\det g_t(rx,ru)}\,du\right)dx
\]
on its positively oriented boundary. Thus no area calculation evaluates the metric at an \(x\) larger than those on the arcs.

At the actual solution, every sampled point of the arcs, chord and primitive sections has \(x\le A_t\). Here and in the following paragraph we take partial derivatives of the shooting functions **at** these data, rather than bounding them throughout a fixed neighborhood. Derivatives of the metric coefficients with explicit \(t\)-order \(i\ge1\), with any fixed finite additional spatial and parameter derivatives, cost at most \(C H_t^C e^{-iH_t}\) at these points. Each explicit differentiation inserts a copy of \(\phi\); its derivatives still have the same exponential factor, and \(y^C e^{-iy}\) is decreasing for sufficiently large \(y\) (here \(i\) is a positive integer). This holds also for inverse metric entries, the frame at the initial point, and the Christoffel symbols by the product and chain rules. With \(i=0\) the coefficients and their fixed-order derivatives are uniformly bounded.

Parametrize each trajectory on \([0,1]\), its length appearing in the ODE. All partial derivatives of the trajectories in the input variables and shooting parameters, evaluated at the actual inputs, now satisfy the same estimates with \(i\) their total number of explicit \(t\)-derivatives. Indeed at each order the highest derivative solves a linear ODE with bounded coefficients along the actual trajectory; the source terms are products in which the \(t\)-orders add to \(i\), and the same is true of the initial data. Integration on the bounded interval gives the estimate by induction. This includes terminal values, areas by the displayed primitive, and derivatives in the arc parameter by the equations. Implicit differentiation of the two nonsingular systems preserves the estimates: isolate the highest derivative with the corresponding inverse matrix, all other products again adding the \(t\)-orders. In particular this proves the bounds for derivatives at fixed \(\lambda\) of the normalized length and of the arcs, including arbitrary fixed numbers of \(\lambda\)-derivatives.

**Moving critical point.** At a critical point the inverse Hessian in \(\lambda\) costs at most a power of \(r^{-1}\). Indeed in the recentered variables this follows by multiplying the bounded inverse Jacobian of (1) by the diagonal division factors. The coordinate change at fixed \(t,p,r\) has derivative and inverse derivative bounded by powers of \(r^{-1}\), since recentering and its inverse are smooth in the physical frame variables and the only further rescaling is by \(r\). Hessians at a critical point transform by congruence. We need no metric-parameter derivatives of that coordinate change for this step.

Use the **undivided** length gradient in \(\lambda\) to differentiate the critical point implicitly. Each inverse Hessian costs at most a power of \(r^{-1}\), and the preceding product rule gives exactly (10) for the moving frame and for all resulting composed quantities, with \(t\)-order zero costing at most a power of \(r^{-1}\). The maximizer on the outer arc is given by the zero of its axial derivative with uniformly nonzero second derivative, so another scalar implicit differentiation gives (10) for \(A_t\) as well. This proves the bound.

**Taylor comparison.** In particular
\[
                     |\partial_t H_t|\le e^{-H_t/2}
\]
for all sufficiently small \(r\) by (7), the derivative bounds for \(H\) and \(H_t\ge H(C_0r)\) for a fixed upper bound \(C_0\) on the tips. Thus \(H_t=H_0+o(1)\) in absolute value uniformly over the whole \(t\)-interval, without assuming prior comparability at the two ends. Taylor's formula in \(t\) and (10) imply
\[
 F(1)=F(0)+\partial_t F(0)
                   +O\!\left(H_0^C e^{-2H_0}\right),
 \tag{11}
\]
with the same type of bound on the error after \(\partial_p\) or \(r\partial_r\). Powers of \(r^{-1}\) have been absorbed using the growth of \(H(C_0r)\).

### 6.2. The leading integral

At \(t=0\) every branch minimizes by reflection. In particular each has the physical stationarity needed in the next calculation. Write \(\Gamma\) for its scaled network, \(B_i\) for its two cells and \(k_i\) for the corresponding pressures in scaled units, exterior pressure zero. They are smooth and bounded up to \(r=0\) by the outer curvatures of the shots. By the exact area conditions, subtracting the pressures times the total area derivatives from the length derivative changes nothing. The shape terms in the difference vanish by stationarity, including the triple junction terms. The direct conformal derivative is therefore
\[
      \partial_t F(0)=\int_\Gamma \phi(rx,rz)\,ds
                           -2\sum_{i=1}^2 k_i\int_{B_i}\phi(rx,rz)\,dA
 \tag{12}
\]
in the scaled base metric. The two choices of transverse sign give the same expression for each axial sign.

Use \(A=A_0(p,r)\) for the **positive-axial** branch, and put \(M=H(rA)\) for the rest of the proof. Its positive tip is uniformly farther to the right than that of the negative-axial branch by Lemma 1. The entire latter branch and the parts of the positive branch outside any fixed-width tip strip \(0\le A-x<u_0\) have \(x\le(1-\delta)A\) for some \(\delta>0\). At positive \(x\) in this range, \(H(rx)\ge M/(1-\delta)\) by convexity of \(U\). Contributions there to (12) are \(O(e^{-(1+c)M})\) for some \(c>0\), allowing a smooth cutoff and one \(p\) or \(r\partial_r\) derivative. Indeed derivatives of the integrand cost at most polynomial powers of \(H(rx)\) times its exponential, and moving-domain derivatives use uniformly smooth arc parametrizations or the corresponding boundary transport terms. The same bound applies to the errors in (11), with \(c\) reduced if necessary.

In a sufficiently small fixed strip, the only interface is the single smooth outer arc containing the tip, with the finite chamber on the left. Use the inward distance coordinate \(u=A-x\), and a smooth cutoff in \(u\) equal to one near zero. The length integral has density \(u^{-1/2}\) times a smooth factor positive at zero. In fact in a local smooth arc coordinate \(s\) one has \(u=s^2\) by the parameter-dependent Morse lemma, and summing the two sides takes the even part of a smooth positive density. The interval between those two sides gives an area density \(\sqrt u\) times a smooth factor, by integrating a vertical primitive between the two \(z\)-values at \(s=\pm\sqrt u\). Even smooth functions of \(s\) are smooth functions of \(s^2\) up to the endpoint, as follows by Taylor expansion with derivatives. Thus the pressure correction is of one higher order in \(u\).

Using the base tie, (11) and (12) now give for \(g_1\)
\[
 D(p,r)=\int_0^A e^{-H(r(A-u))}\sin\!\sqrt{H(r(A-u))}
                          \frac{c(p,r,u)}{\sqrt u}\,du
                  +O(e^{-(1+c_*)M}) .
 \tag{13}
\]
Here \(c_*>0\), the same error control holds after the two indicated derivatives, and \(c(p,r,u)\) is smooth with support in a fixed small \(u\)-interval below \(\min A\), with \(c(p,r,0)\) uniformly positive. In (13) the value at \(u=A\) is understood by continuity.

## 7. A phase estimate with derivatives

Set
\[
                 \Phi=\sqrt M,\qquad W=r|H'(rA)|.
\]
In particular \(W\ge M/A\). We use either \(T=r\partial_r\) on the chosen compact interval or \(T=\partial_p\) on a compact subinterval where \(|\ell_+'|\) is bounded below by a positive constant. In both cases
\[
                  |T\Phi|\ge c\Phi,\qquad \mathcal D=(T\Phi)^{-1}T .
\]
Indeed \(T(rA)\) has magnitude at least a constant times \(r\), by smooth convergence of \(A\) to \(\ell_+\), and we use (7). The sign of the speed is fixed on each such connected rectangle.

We claim, uniformly in the indicated ranges,
\[
     Z:=\frac{e^M\sqrt W}{\sqrt\pi\,c(p,r,0)}D(p,r)
              =\sin\Phi+o(1),\qquad
                 \mathcal D Z=\cos\Phi+o(1).
 \tag{14}
\]
The remainder of (13) after this normalization, also with \(\mathcal D\), tends to zero since derivatives of \(H\) cost only powers of \(H\) and \(W\ge M/A\).

Change variables in the integral to \(v=H(r(A-u))-M\). For \(v\ge0\) put
\[
 R(v)=\frac{|H'(rA)|}{|H'(H^{-1}(M+v))|},\qquad
 \overline R(v)=v^{-1}\int_0^v R(y)\,dy,\qquad
 u(v)=W^{-1}v\overline R(v),
\]
with the mean defined by continuity at zero. This last equality follows from \(du/dv=R(v)/W\). The integral times \(e^M\sqrt W\) becomes
\[
 \int_0^\infty e^{-v}v^{-1/2}
       \frac{R(v)}{\sqrt{\overline R(v)}}\,c(p,r,u(v))\,
                          \sin\sqrt{M+v}\,dv .
\]
Writing \(q(y)=\log|H'(H^{-1}(y))|\), (7) gives
\[
 |q'(y)|\le\eta(C_0r)/\sqrt y\quad(y\ge M).
\]
Therefore
\[
 |\log R(v)|\le\eta(C_0r)v/\sqrt M,\qquad
 |\mathcal D\log R(v)|\le4\eta(C_0r),
\]
using \(\mathcal D M=2\sqrt M\) at fixed \(v\). The bounds hold for \(\overline R\) as well, by positivity and averaging. Also
\(\mathcal D\log W=O(\eta(C_0r)+1/\Phi)\), so \(|\mathcal D u(v)|=u(v)o(1)\) uniformly. In particular \(c(p,r,u(v))\) has \(\mathcal D\)-derivative \(o(1)\), since \(u(v)\le A\) and the direct derivatives are bounded.

The integrand and its normalized derivative are now bounded by \(C e^{-v/2}v^{-1/2}\). On bounded \(v\)-intervals the two ratios tend to one, \(u(v)\to0\), and \(\sqrt{M+v}-\Phi\to0\) with \(\mathcal D\sqrt{M+v}\to1\), uniformly. Differentiation and dominated integration, with \(\int_0^\infty e^{-v}v^{-1/2}dv=\sqrt\pi\), prove (14).

Each full phase window \([j\pi-\pi/4,j\pi+\pi/4]\) produces exactly one simple zero by (14). Every open share interval contains a compact interval of positive length with \(|\ell_+'|\) bounded below by Lemma 1. On this interval the phase variation at fixed \(r\) is at least \(c\sqrt{H(C_0r)}\) by the speed estimate. The same bound holds at fixed \(p\), uniformly on any compact share range, on the scale interval \((r/\sqrt2,r)\) by integrating in \(\log r\). The number of full windows is at least the variation divided by \(\pi\) minus two, so (8) and (2) give both claims of Theorem B. Simplicity in \(r>0\) is equivalent to simplicity in the total area variable. This completes the smooth construction.

## 8. The full derivative-weight threshold

We show that the two behaviors persist on the respective sides of the quasianalytic threshold. Use exactly the weights of [QA]:
\[
 \mathcal M_j=j!m_j,\quad m_0=1\le m_1,\quad m_j\text{ positive and log-convex},
 \quad\sup_{j\ge1}(m_{j+1}/m_j)^{1/j}<\infty .
\]
A derivative bound on compact coordinate sets of the form \(C b^j\mathcal M_j\) in order \(j\), for some \(b>0\) and \(C>0\), defines the Roumieu class; for every \(b>0\) with \(C\) depending on \(b\) it defines the Beurling class. The weight is quasianalytic if
\[
                        \sum_{j\ge1}\mathcal M_{j-1}/\mathcal M_j=\infty .
 \tag{15}
\]

**Theorem C.** Under (15), the alternative of Theorem A holds for metrics of the Roumieu class in a coordinate neighborhood of their simple peak. If (15) fails, Theorem B holds with the metric **globally in the Beurling class** in the analytic atlas of the conformal class.

For example, there is a single metric in Theorem B for each prescribed conformal class and rate which belongs to the Beurling classes for **all** weights \(j![\log(e+j)]^{\alpha j}\), \(\alpha>1\), hence to all Gevrey classes of order greater than one. Indeed take
\[
 m_j=\prod_{k=1}^j \log(e+k)\,[\log\log(e^e+k)]^2 .
\]
Its successive ratios are increasing and subexponential, (15) fails by the integral test, and \(m_j^{1/j}=o([\log(e+j)]^\alpha)\) for every \(\alpha>1\). For \(\alpha\le1,\ \alpha\ge0\) the logarithmic weights instead satisfy (15), as checked in [QA]. No regularity of the minimum across a corner is inferred from that of the metric.

### 8.1. The quasianalytic side

We use the calculus in [QA, §2] based on Rainer–Schindl [RS, Theorems 1–2]. With their factorial-free sequence equal to \(m_j\), the roots \(m_j^{1/j}\) are nondecreasing and at least one. We have composition, parameter-dependent ODE and implicit-function closure in the Roumieu class, and also in the Beurling class when these roots tend to infinity. Fixed-order derivatives preserve either class by the weight assumption, as do integrals over fixed compact intervals with auxiliary variables, by the uniform derivative bounds. Division by a fixed coordinate power when the corresponding lower jets vanish preserves the class by the integral Taylor remainder [QA, (3)].

Consequently the proof of §2.2 works in the quasianalytic Roumieu class. More explicitly, the two families use analytic planar data, metric ODEs in scaled coordinates, primitives integrated over fixed parameter intervals after reparametrizing, and nonsingular implicit systems. This includes [F, §3] at \(h=0\): the small metric coefficients use the substitution \(y=hw\), the large curvature equation uses a sine of normalized time, and the small area is computed in small units. No singular inversion occurs. All divisions for the center and angle equations are fixed coordinate powers; the separate vanishing jets extend across the signed intervals by quasianalyticity if initially given only on one side. We use \(h,r\), not any claim that passing from an even germ in \(r\) to a function of \(r^2\) preserves the class.

By the Denjoy–Carleman theorem [D, Theorem 3.6], a zero jet forces local identity. Thus if every scale coefficient vanishes identically in the share coordinate, the joint germ is zero. Otherwise the first nonzero coefficient has only finite-order zeros, finitely many on a compact subinterval by Rolle's theorem and quasianalyticity. The overlapping-box argument of §2.2 now gives the asserted alternative, including the collapsing endpoint. This statement about ties extends the compact ranges relevant here in [QA]; it uses the simple peak.

### 8.2. A slowly growing derivative budget

Assume (15) fails. We need a flat function with the arbitrary growth control (6) such that the **composite** in (9) belongs to the given Beurling class. Merely composing an arbitrary cutoff with \(u\mapsto e^{-1/u}\sin(1/\sqrt u)\) does not follow from the cited calculus.

Put \(a_j=m_j^{1/j}\) for \(j\ge1\). These roots increase weakly, and \(\sum 1/(j a_j)<\infty\) by [D, Remark 3.9] and \((j!)^{1/j}\asymp j\). In particular \(a_j\to\infty\). We construct a positive nondecreasing function \(\rho\) on \([1,\infty)\) satisfying
\[
 \rho(2s)\le2\rho(s),\quad
 \int_1^\infty\frac{ds}{s\rho(s)}<\infty,\quad
                        \rho(j)=o(a_j).
 \tag{16}
\]
Indeed \(b_n=1/a_{2^n}\), \(n\ge0\), is decreasing in the weak sense and summable by grouping dyadic blocks. Choose increasing indices \(n_i\) with
\(\sum_n\min(b_n,b_{n_i})<2^{-i}\), possible by dominated convergence. Then \(d_n=\sum_{i\ge1}\min(b_n,b_{n_i})\) is decreasing and summable with \(d_n/b_n\to\infty\). Set \(e_0=2d_0,\ e_{n+1}=e_n/2+d_{n+1}\). These are summable and \(e_n\ge2d_n\) inductively, so \(e_n/2\le e_{n+1}\le e_n\). Take \(\rho(s)=1/e_{\lfloor\log_2 s\rfloor}\). This proves (16). In particular
\[
 \rho(t)\le2\max(1,t/j)\rho(j),\qquad
        e^{-ct}\rho(t)^j\le C_c^j\rho(j)^j
                  \quad(t,j\ge1,\ c>0),
 \tag{17}
\]
the second estimate by maximizing \(e^{-ct/j}\max(1,t/j)\).

### 8.3. An analytic kernel and flat translates

We arrange two different derivative estimates from two complex radii. For \(n\ge1\) define
\[
 b_n^*=\frac1{\rho(2^n)}+\frac{2^n}{\rho(\exp(2^{n-1}))},\qquad
 Q(t)=\sum_{n\ge1}\frac{b_n^*}{2^{-n}t+2^n/t},\qquad P(t)=1/Q(t).
\]
The coefficients are summable by (16): the second term is bounded by four times the integral of \(1/\rho(e^y)\) over \([2^{n-2},2^{n-1}]\). The integral of \(Q(t)/t\) on \([2,\infty)\) is finite by scaling each summand. On \(2^n\le t\le2^{n+1}\) the corresponding summand is at least \(b_n^*/3\), giving
\[
             P(t)\le3\rho(t),\qquad tP(t)\le6\rho(e^{t/2}).
 \tag{18}
\]
Moreover \(|tP'(t)|<P(t)\), by the strict logarithmic derivative bound for each positive summand of \(Q\). On a complex disk \(|z-t|\le c t\), for a uniform small \(c>0\), the series converges normally and \(P(z)\) is holomorphic with \(|P(z)|\le2P(t)\). In fact both terms of each denominator change by a relative \(O(c)\) from positive real values; the same then holds for each summand and for their sum.

For \(x>0\) small let \(T=T(x)\) be defined by
\[
              x=\int_T^\infty Q(t)\frac{dt}t,\qquad
              T'=-TP(T),\qquad B(x)=e^{-T(x)} .
\]
Here \(T\to\infty\) as \(x\downarrow0\). Extend \(B\) by zero to \(x\le0\). On a small positive interval \(B\) is increasing and strictly convex since
\(B''=B(TP(T))^2(1-1/T-P'(T)/P(T))>0\).

At a positive argument with \(T(x)=t\), the inverse extends holomorphically over a disk of radius \(c_1/P(t)\), staying within \(t/4\) of \(t\), with displacement bounded by \(C tP(t)|z-x|\). To see this, use the analytic ODE for \(T\) in variables \(T/t\) and \((z-x)P(t)\). Its right-hand side is uniformly bounded on a fixed disk about 1 by the preceding complex bounds, hence uniformly Lipschitz on a smaller disk by Cauchy's estimate. Picard iteration of the integral equation on a fixed small complex time disk is a contraction there, and the displacement bound follows by integration. Cauchy's inequalities for \(B\), first on this disk and then on the disk of radius \(c_2/(tP(t))\), give, for \(j\ge1\),
\[
 \frac{|B^{(j)}(x)|}{j!}
      \le C^j\min\{e^{-3t/4}P(t)^j,\ e^{-t}(tP(t))^j\}.
 \tag{19}
\]
Here the second disk gives bounded displacement of \(T\) in absolute value. Since \(P(t)\le C t\) by (16), the derivatives all extend flatly. By (17)–(19) the derivative bound is at most \(C^j\rho(j)^j\), so \(B\) belongs locally to the Beurling class including at zero.

### 8.4. The composite estimate

On a sufficiently small fixed interval \(0<x\le x_0\), take
\[
               U(x)=\sum_{i\ge1}\lambda_i B(x-x_i)
\]
with \(x_i\downarrow0,\ 0<x_i<x_0\). Choose positive \(\lambda_i\le2^{-i}\) also bounded by \(2^{-i}\) times the infimum of the right side of (6) over \([x_i,x_0]\). Those infima are positive. Because \(B\le1\), this gives (6); uniform convergence with all derivatives follows from (19). The sum is flat at zero, strictly increasing and convex on the positive interval. Thus all estimates (7)–(14) still apply.

Write \(H=1/U,\ L=\log H\). We claim
\[
                \frac{|U^{(j)}(x)|}{j!\,U(x)}
              \le C^j\big(\rho(H)^j+\rho(j)^j\big),\quad j\ge1 .
 \tag{20}
\]
For active translates with \(t=T(x-x_i)\le2L\), use the second estimate in (19) and \(tP(t)\le6\rho(H)\) by (18). The weighted sum of their \(e^{-t}\) factors is at most \(U\). For the remaining active translates use the first estimate in (19); division by \(U\) leaves \(e^{L-3t/4}\le e^{-t/4}\). Then apply (17)–(18) and \(\sum\lambda_i\le1\). This proves (20).

The function \(f(u)=e^{-1/u}\sin(1/\sqrt u)\) for \(u>0\) satisfies
\[
             |f^{(k)}(u)|/k!\le C^{k+1}u^{-k}e^{-c/u}
\]
near zero by Cauchy's inequality on \(|z-u|\le u/4\): the real part of \(1/z\) is at least a positive constant times \(1/u\), and the sine costs at most \(e^{C/\sqrt u}\). In the order-\(j\) Taylor coefficient of \(f(U)\), the terms for an ordered composition \(j=j_1+\cdots+j_k\), \(j_i>0\), are \(f^{(k)}(U)/k!\) times the product of \(U^{(j_i)}/j_i!\). By (20), monotonicity of \(\rho\), and the at most \(2^{j-1}\) compositions, this gives
\[
         \frac{|(f(U))^{(j)}|}{j!}
              \le C^j e^{-cH}\big(\rho(H)+\rho(j)\big)^j
              \le C_1^j\rho(j)^j
\]
by (17), for \(j\ge1\). Flat extension is already known by §5. Thus (16) gives the required Beurling bound for (9), for **every** prescribed \(b>0\) after adjusting the constant.

Finally all cutoffs in §§4.1 and 5.2 may be made in this class. For instance \(B(x)B(d-x)\) on \([0,d]\), extended by zero, is a symmetric single-peaked bump for small \(d>0\): \((\log B)'=TP(T)\) is strictly decreasing. Integrate, normalize and rescale it to make the cutoffs. Analytic functions belong to the class since \(a_j\to\infty\), and the calculus of §8.1 applies. Use the analytic constant-curvature atlas of the prescribed conformal class, with log-radius cutoffs only on annuli. This produces the globally Beurling metric and proves Theorem C.

## References and scope

The following fixed versions specify the geometric inputs and comparisons.

- [R] [Exact small-surface frame reduction](https://github.com/blakestone-x/math/blob/158c520dbd4c83eedffb03cec2d0f73974c22d51/Square-Partitions/small-surface-double-bubble-frame-reduction-3438/theorem.md).
- [S] [Curvature-axis selection](https://github.com/blakestone-x/math/blob/5835518f3ef024990e4efd7af9e845e47a5a4401/Square-Partitions/curvature-axis-selection-small-double-bubbles-3441/theorem.md).
- [G] [Generic small-surface phase diagram](https://github.com/blakestone-x/math/blob/1d5227e179cc1df8bcc77aacd057c6f736323b17/Square-Partitions/generic-small-surface-double-bubble-phase-3454/theorem.md).
- [F] [Full-share surface double bubbles](https://github.com/blakestone-x/math/blob/34b28e15ce0c2fe455f3878e5d97ed5a4c5a7711/Square-Partitions/small-surface-double-bubbles-full-share-3485/theorem.md).
- [Q] [Sharp planar moment ratio](https://github.com/blakestone-x/math/blob/4a8ce14d2d5f433ec4e02b22c560cca034015af5/Square-Partitions/sharp-planar-double-bubble-moment-ratio-3450/theorem.md). We use the elementary geometric parametrization, not its numerical certificate.
- [C] [Metric-cluster curvature selection](https://github.com/blakestone-x/math/blob/ab698fab9151abbc47b2887cc9fcad672b1b0531/Square-Partitions/metric-cluster-curvature-selection-3419/theorem.md).
- [O] [Infinitely many small-surface corners](https://github.com/blakestone-x/math/blob/b891705a3fe5e5f63c219bb5f9c0c7968e84aad9/Square-Partitions/infinitely-many-small-surface-double-bubble-corners-3446/theorem.md).
- [QA] [Quasianalytic threshold for infinitely many corners](https://github.com/blakestone-x/math/blob/f5424a08b6383c5193725ef15f6d9518d788906e/Square-Partitions/quasianalytic-threshold-small-double-bubble-corners-3451/theorem.md).
- [A] Grauert's real analytic embedding theorem, in the manifold form stated in F. Acquistapace, F. Broglia and A. Tognoli, [An embedding theorem for real analytic spaces](https://www.numdam.org/item/ASNSP_1979_4_6_3_415_0.pdf#page=2), p. 415.
- [RS] A. Rainer and G. Schindl, [Equivalence of stability properties for ultradifferentiable function classes](https://arxiv.org/abs/1407.6673), Theorems 1–2.
- [D] A. Rainer, [Ultradifferentiable extension theorems: a survey](https://arxiv.org/abs/2107.01061), Theorem 3.6 and Remark 3.9.

The comparison concerns global minimizing **two-area** profiles, not merely stationary networks. Earlier [O, QA] give repeated corners on selected intervals, not an arbitrary lower rate on every sufficiently small dyadic interval together with arbitrary growth in every open share interval. Unlike the compact-share definability result in [QA], the all-share finite-tie result here assumes a simple peak. The literature screen on December 17, 2026 covered analytic and quasianalytic isoperimetric profiles, double-bubble phase changes and small curved clusters. We make no priority, formal verification or external peer review claim.
