# All nonconstant fibre modes of the cubic cylinder string are stable

## Statement

Let \(X\) be a flat two-torus of systole 1, and let \(\mathcal C\) be any perimeter-minimizing standard double-bubble chain on \(X\), allowing a tie with another minimizing type. Form the stationary product partition \(\mathcal C\times S^1_h\) in \(X\times S^1_h\), where \(0<h\le1\) is the fibre circumference. Each interface is counted once.

**Theorem.** The product has nonnegative second variation under all smooth volume-preserving variations. Every nonzero fibre Fourier mode has a strictly positive second variation on every nonzero normal field in that mode. The zero mode is exactly the constrained second variation of the base partition, times \(h\).

In particular a coordinate-product **Cylinder String** of the type proposed in [A] on the flat unit cubic three-torus cannot be ruled out by a negative second variation, provided its base chain is perimeter minimizing on the unit square torus. That condition on the base is necessary for any product to minimize, since a better base partition could be multiplied by the same circle. The result is a stability statement, **not** global minimality, strict local minimality, or a classification of non-product cubic minimizers. It applies to the equality cases in the planar base classification, not just strict chain phases.

The proof uses exact rational interval arithmetic to verify a sufficient Robin inequality on every edge for every potentially winning parameter pair. The certificate covers the entire closed short chart (443 boxes total, 222 final boxes) and only rejects a box on a strict losing-score comparison or a strict edge bound. There is no unresolved box and no numerical simulation-based classification.

## 1. The volumetric Jacobi form and separation of variables

By [3366, §§1–3], a minimizing chain on a unit-systole flat two-torus has axial period 1, encloses the two smaller chambers, and comes from the short chart
\[
 0<x<1/2,\qquad 1/2\le y<1,\quad z=1-y,\quad t=y-z,\quad \beta=\pi/6 .
\]
Set \(\tan\delta=tx/(\sqrt3 x+2yz)\), \(v_\pm=\beta\pm\delta\) and use
\[
 j(v)=v/\sin v,\qquad M(v)=(v-\sin v\cos v)/(2\sin^2v)
\]
with continuous values at zero. The smaller area \(m\), larger finite area \(n\), perimeter \(C\), and the two full pressures \(P,Q\) above exterior pressure are
\[
 \begin{aligned}
 m&=xz+z^2M(v_-)+x^2M(\delta),\\
 n&=xy+y^2M(v_+)-x^2M(\delta),\\
 C&=2[xj(\delta)+yj(v_+)+zj(v_-)],\\
 P&=2\sin v_-/z,\qquad Q=2\sin v_+/y,\qquad P-Q=2\sin\delta/x .
 \end{aligned}
\]
Necessary conditions for the chart point to minimize are
\[
                 C\le3,\qquad C\le2+c\sqrt m,\qquad C\le F(m,n),
                 \qquad c=\sqrt{8\pi/3-2\sqrt3},                 \tag{1}
\]
including cases where the comparison relies on the general cylinder transfer rather than an initially embedded trial surface. Here \(F\) is the standard planar double-bubble cost.

In the product, a sheet over a base arc of length \(L\) is intrinsically a flat strip \([0,L]\times S^1_h\), with principal curvatures \(\kappa,0\), where \(\kappa\) is the signed base curvature. Triple curves are precisely the endpoint fibres. Let \(u\) denote the normal velocity of a variation. The stationary fixed-volume second variation has sheet term
\(\int (|\partial_su|^2+|\partial_\tau u|^2-\kappa^2|u|^2)\,ds\,d\tau\),
where \(s\) is arc length and \(\tau\) the fibre coordinate, and boundary term \(-\int q_e|u|^2\,d\tau\) at each endpoint of each sheet. This is the local formula of [H, Proposition 3.3, Remark 3.4, and (3.12)]; the ambient Ricci term vanishes. All triple-line conormal terms are included in its coefficients \(q_e\), as can also be seen in [J, (1)–(3)]. Choosing normals into the respective higher and lower bubbles on exterior sheets and into the higher bubble on the separator, the signed \(\kappa_1,\kappa_2,\kappa_0\) of [H] are \(P,Q,P-Q\). From \(q_1=(\kappa_0-\kappa_2)/\sqrt3,\ q_2=(-\kappa_1-\kappa_0)/\sqrt3,\ q_0=(\kappa_1+\kappa_2)/\sqrt3\), the edge data, with upper bounds (indeed absolute values) on the endpoint coefficient, are:
\[
 \begin{array}{c|ccc}
 &L&|\kappa|& |q_e|\\ \hline
 \text{separator}&xj(\delta)&P-Q&(P+Q)/\sqrt3\\
 \text{higher-pressure exterior arc}&zj(v_-)&P&|P-2Q|/\sqrt3\\
 \text{lower-pressure exterior arc}&yj(v_+)&Q&(2P-Q)/\sqrt3 .
 \end{array}                                                       \tag{2}
\]
The same bounds hold at both endpoints. There are two arcs of each type. The cocycle gives \(P\ge Q>0\), and absolute coefficient bounds remove any dependence on a choice of normal parametrization.

All coefficients and the linear triple-line compatibility relation are independent of \(\tau\). The Fourier expansion of \(u(s,\tau)\) thus separates the quadratic form and endpoint constraints. Volume balance restricts just the zero Fourier coefficient, because the other coefficients integrate to zero along the fibre. For an ambient variation, its zero mode is the base normal field of the average over the fibre of the horizontal ambient velocity. It is first-order area preserving on the base; the ordinary two area-correction test fields supported in smooth interface patches integrate it to an exactly area-preserving base variation, with the same initial field. Base minimality implies nonnegativity of its planar form. The formula and conclusion extend from smooth fields to compatible \(H^1\) fields by the usual trace continuity when desired. For nonzero modes we prove positivity even before using their linear triple-line compatibility, so no physical nonzero mode is omitted.

## 2. A one-edge bound for every nonzero mode

For fibre frequency \(2\pi k/h\), \(k\ne0\), the sheet form is bounded below by the one using frequency \(2\pi\), since \(h\le1\). Write \(\lambda^2=4\pi^2-\kappa^2\), and suppose on a given edge that
\[
                         \lambda>0,\qquad
                 \lambda\tanh(\lambda L/2)>|q_e| .              \tag{3}
\]
With \(w(s)=\cosh(\lambda(s-L/2))\), direct integration of \(w''=\lambda^2w\) gives, for real or complex \(f\),
\[
 \int_0^L(|f'|^2+\lambda^2|f|^2)\,ds
 =\int_0^Lw^2|(f/w)'|^2\,ds+
       \lambda\tanh(\lambda L/2)\left(|f(0)|^2+|f(L)|^2\right).
\]
Subtract the endpoint terms for either choices of their signs in (2). The result is strictly positive if \(f\) is nonzero: if both endpoint values vanish, the first term vanishes only for \(f=0\). Thus (3) on each edge proves the nonzero-mode claim independent of endpoint compatibility.

## 3. Exact finite verification of (3)

The companion checker is `verify.js` (SHA-256 `36177ca8b78d2aeab7af610082591c66a1bcbd824eb7cdc4af0bc67cf6208820`). To reproduce, run `node verify.js` with Node.js 18 or later. Its output is
\[
 \texttt{\{"pt":\{"band":0,"lens":81,"plane":95,"stable":46\},"seen":443,"depth":13\}}.
\]
The proof of what the checker certifies is as follows.

**Closed cover.** Start with \([0,1/2]\times[1/2,1]\). On an undecided box bisect the longer coordinate interval at its integer midpoint, including the midpoint in both boxes. This leaves a closed cover at every step. In the enclosure for \(\tan\delta=tx/(\sqrt3 x+2yz)\), if the denominator interval contains zero, take the whole allowed angle interval \(0\le\delta\le\beta\); this retains all limits near \(x=0,y=1\) without any division by zero. If the pressure formula cannot be bounded because a box touches \(z=0\), skip the stability test on that box and use only score exclusions or subdivision. Actual chart points have \(x>0,y<1\); the cover includes their neighborhoods and endpoints of subdivisions. A depth-29 guard raises an error on any unproved box, rather than recording it as excluded.

**Rational enclosures.** Intervals have integer endpoints in units of \(10^{-16}\). Products, quotients and nonnegative square roots round outwards using integer floor, ceiling and square root. The bound on \(\pi\) is verified by Machin's identity and rational alternating arctangent series, and the upper bound on \(\tan\beta=1/\sqrt3\) is checked by squaring. Arctangent at an interval endpoint uses the alternating rational Taylor enclosure in its positive range. Sine and cosine use rational Taylor sums with a rigorous absolute remainder less than \(10^{-16}\) on the arguments needed (all in \([0,\pi]\), bounded above by 4; \(4^{36}/36!<10^{-16}\)). The outward arithmetic accounts for the error in the sums separately. The scalar functions \(j\) and \(M\) increase on \([0,\pi)\), as follows from \(\sin v-v\cos v>0\) there, so it suffices to enclose their values at the angle interval endpoints. Near zero use \(1\le j(v)\le1+2\cdot10^{-9}\), \(v/3\le M(v)\le.35v\) for \(0\le v<10^{-4}\); the bounds follow from the sine lower Taylor bound and \(M'(0)=1/3\), convexity, and \(M(\beta)/\beta<.35\). The values at zero itself are exact.

**Losing-score boxes.** A box can be discarded if the lower chain perimeter bound exceeds 3, the upper lens bound, or an upper bound for \(F(m,n)\) on the box. For the last one choose any rational internal half-angle \(\theta\in[0,\pi/3)\) for a Euclidean standard double bubble. Put \(U_-=2\pi/3-\theta,\ U_+=2\pi/3+\theta\). For common chord length \(d\), the trial areas and perimeter are
\[
 \frac{d^2}2[M(U_-)+M(\theta)],\quad
 \frac{d^2}2[M(U_+)-M(\theta)],\quad
 d[j(U_-)+j(U_+)+j(\theta)] .
\]
These are [R, Proposition 7.1.1]; the respective half-angles are in their geometric range. Choose \(d^2\) as a certified upper bound on the maximum of the two quantities that would make the trial areas equal to the box's individual upper masses. By planar monotonicity [F, Corollary 2.10], this trial perimeter is an upper bound for \(F\) on the entire box, even if the two upper interval endpoints must first be sorted. A floating-point bisection is used **only to suggest** a rational \(\theta\) on a mesh, after which both areas and the perimeter are verified by the integer bounds. Any proposed rational angle in the stated range yields a valid test, whether or not the suggestion was close to optimal. All three exclusions compare strict lower and upper bounds; an equality in (1) cannot be discarded.

**Stable boxes.** Using (2) enclose \(L,\kappa,q_e\) on the box. Take a positive rational lower bound \(w\) for \(\sqrt{4\pi^2-\kappa^2}\), a positive lower bound \(L_0\) for \(L\), and an upper bound \(q_0\ge|q_e|\). When \(w>q_0\), (3) follows from
\[
                e^{wL_0}>\frac{w+q_0}{w-q_0}.
\]
The checker uses the finite sum \(\sum_{j=0}^{12}(wL_0)^j/j!\) rounded down for the left side and tests the strict inequality by exact integer cross multiplication. Monotonicity in \(w,L_0\) makes the inequality valid throughout the closed box. A box is marked stable only if the test passes for all three edge types. Thus the finite traversal guarantees that every potentially minimizing chart point, including an exact tie, lies in a stable box. Sections 1–2 then give the theorem.

## Sources and scope

- [3366] [Short axes and the double-bubble phase portrait of every flat two-torus](https://github.com/blakestone-x/math/blob/6447aa2c183b11ddc36acf35290994320d2338bf/Square-Partitions/flat-torus-phase-portrait-3366/theorem.md).
- [H] M. Hutchings, F. Morgan, M. Ritoré and A. Ros, [Proof of the Double Bubble Conjecture](https://math.berkeley.edu/~hutching/pub/bubble/bubble.pdf), Proposition 3.3, Remark 3.4 and (3.12).
- [J] K. A. Brakke and F. Morgan, [Instabilities of cylindrical bubble clusters](https://kenbrakke.com/papers/downloads/clusters.pdf), (1)–(3) and Lemmas 2–3 for the cylindrical second variation and interval forms.
- [R] J. Corneli et al., [The Double Bubble Problem on the Flat Two-Torus](https://arxiv.org/pdf/math/0308262), Proposition 7.1.1.
- [F] J. Foisy et al., [The standard double soap bubble in \(\mathbb R^2\) uniquely minimizes perimeter](https://msp.org/pjm/1993/159-1/pjm-v159-n1-p03-p.pdf), Corollary 2.10.
- [A] M. Carrión-Álvarez, J. Corneli, G. Walsh and S. Beheshti, [Double Bubbles in the Three-Torus](https://genevieve.walsh.math.tufts.edu/papers/corneliproofs.pdf), the Cylinder String description, pp. 81–82.

The Fourier reduction is classical; the new part is the uniform strict edge certificate on the complete potentially winning chain phase, at a fibre period as large as the unit cubic period. Prior exact minimality results for very thin orientable products, e.g. [3375](https://github.com/blakestone-x/math/blob/7c2ccb5c3fe8b0d029be82e08ca9b32be83c7c86/Square-Partitions/double-bubble-thin-three-tori-saddle-3375/theorem.md), are different in scope. No external review, formal verification or priority is asserted.