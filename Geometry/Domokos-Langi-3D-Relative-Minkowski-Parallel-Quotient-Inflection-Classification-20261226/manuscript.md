# Exact inflection classification of three-dimensional Minkowski-parallel isoperimetric quotient flows

Companion proof, December 26, 2026, to the Domokos–Lángi higher-dimensional concavity counterexample. This is a structural extension of the same research program, not an additional named conjecture resolution. Independent internal mathematical audits passed; priority remains provisional.

Source question: Domokos–Lángi, arXiv:1801.06796, §3.4 Proposition 3 and following paragraph, Mathematika 65 (2019) 119–129, DOI10.1112/S0025579318000347. The prior companion establishes local convexity counterexamples in every dimension at least three (including actual smooth initial three-dimensional interval) and classifies planar polygon failures. Here we classify every curvature sign transition on a three-dimensional regular parallel family, including arbitrary gauge bodies and arbitrary nonsmooth starting body for the outward family. Established general monotonicity for relative parallel bodies is credited to Richter–Saorín Gómez arXiv:2003.14182 and Crasta arXiv:2101.03307; we study concavity of the increasing-sign outward quotient \(V/A_E^{3/2}\), rather than monotonicity of its inverse power.

## 1. The theorem

Let \(K,E\subset\mathbb R^3\) be compact convex bodies with nonempty interiors. No symmetry or smoothness is required. Set \(\kappa=V(E)>0\). The relative quermassintegrals are determined by
\[
 V(K+sE)=\sum_{j=0}^3 {3\choose j}W_j(K;E)s^j,\quad s\ge0,
 \qquad W_3(K;E)=\kappa.
\]
The relative perimeter is \(A_E(K)=3 W_1(K;E)\), the derivative of the outer volume at zero. Write \(w_j=W_j(K;E)/\kappa\), and for the outward family \(K(s)=K+sE\) define
\[
 x_0=w_2,\quad a=x_0^2-w_1,\quad b=w_0-x_0^3+3a x_0,\qquad x(s)=x_0+s.
\]
Let \(I(s)=V(K(s))/A_E(K(s))^{3/2}\). Then \(a\ge0\), \(x(s)>\sqrt a\). The exact classification is:

* If \(a=0,b=0\), the quotient is constant.
* If \(a=0,b<0\), the quotient is strictly concave.
* If \(a>0,b\le2a^{3/2}\), the quotient is strictly concave at every \(s\ge0\).
* If \(a>0,b>2a^{3/2}\), there is one number \(x_*>\sqrt a\) determined by the explicit equation
\[
 b=\frac{a x_*(3x_*^2+7a)}{4x_*^2+a}. \tag{1}
\]
Then \(I''(s)>0\) exactly when \(x(s)<x_*\), \(I''(s)=0\) exactly when \(x(s)=x_*\), and \(I''(s)<0\) exactly when \(x(s)>x_*\). An interior inflection is nondegenerate: \(I'''(s_*)<0\).

The case \(a=0,b>0\) is impossible. Hence every nonconstant three-dimensional outward parallel quotient is eventually strictly concave and has at most one inflection, a convex-to-concave switch only. For a regular inward interval on which \(\widetilde K_t+tE=K\) (up to a fixed translation, which does not matter), the same formulas hold with \(x=x_0-t\); on this interval the only possible inflection is a concave-to-convex switch, with positive third time derivative at that point. For Euclidean \(E=B_3\) and \(C^\infty\) strictly positive-curvature \(K\), this includes the entire initial time interval \(0\le t<\rho_{\min}(K)\) of Proposition 3's proposed three-dimensional analogue.

In the Euclidean case, constant is equivalent to \(K\) being a translated ball by the equality case of the classical Minkowski inequality with \(E=B_3\). For a general possibly nonsmooth gauge \(E\), the exact algebraic constant criterion \(a=b=0\) is enough for this theorem; established relative monotonicity results characterize geometric homothety, not claimed here.

## 2. Proof of the classification

The outer Steiner polynomial in \(s\) is exact for every convex \(K,E\), irrespective of boundary smoothness. By mixed-volume multilinearity, or comparing coefficients in the polynomial \(V(K(s)+uE)=V(K+(s+u)E)\), the coefficients along the family satisfy
\[
 w_3(s)=1,\quad w_2(s)=x_0+s=x,\quad
 w_1(s)=w_1(0)+2x_0s+s^2=x^2-a,\quad
 w_0(s)=w_0(0)+3w_1(0)s+3x_0s^2+s^3=x^3-3ax+b.
\tag{2}
\]
Thus \(a,b\) are invariants of parallel translation (given gauge \(E\)); changes of initial member of the orbit do not change them. Positive relative mixed volumes give \(w_1,w_2,w_0>0\). Alexandrov–Fenchel yields \(w_2^2\ge w_1w_3=w_1\), so \(a\ge0\), and since \(w_1>0\) and \(w_2>0\) we have \(x>\sqrt a\). When \(a=0\), the further AF inequality \(w_1^2\ge w_0w_2\) gives \(x^4\ge(x^3+b)x\), hence \(b\le0\).

The derivatives (with respect to outward \(s\)) are \(V'=3 W_1,\ V''=6 W_2,\ A'=6 W_2,\ A''=6 W_3\). For inward regular time the first derivatives acquire minus signs and the second derivatives are unchanged, so the following sign identity applies in either direction. Algebraically,
\[
 \frac{I''}{3I}=-4\frac{w_2}{w_0}+5\left(\frac{w_2}{w_1}\right)^2-\frac{1}{w_1}.
\]
Multiplying by the positive common denominator \(w_0 w_1^2\) and substituting (2) gives the cubic numerator
\[
 \begin{aligned}
 H(x)&=-4x(x^2-a)^2+5x^2(x^3-3ax+b)-(x^3-3ax+b)(x^2-a)\\
 &=b(4x^2+a)-a x(3x^2+7a).
 \end{aligned}
\tag{3}
\]
In particular, when \(a=0\), \(H(x)=4b x^2\), and \(b\le0\) as above, proving the two cases. If \(a=b=0\), then \(I(s)=\kappa^{-1/2}3^{-3/2}\) directly for all admissible \(x\).

For \(a>0\), define \(f_a(x)=a x(3x^2+7a)/(4x^2+a)\). Its derivative is
\[
 f_a'(x)=\frac{a(x^2-a)(12x^2-7a)}{(4x^2+a)^2}>0\qquad(x>\sqrt a).
\tag{4}
\]
This is positive everywhere in the physical range, independent of any more delicate shape conditions. Also \(f_a(\sqrt a)=2a^{3/2}\), and \(f_a(x)\sim3ax/4\to\infty\). Thus if \(b\le2a^{3/2}\), (3) is negative for all \(x>\sqrt a\); otherwise a unique \(x_*>\sqrt a\) satisfying (1) exists, and (3) has the stated sign on either side. The actual expression \(I''=3I H(x)/(w_0w_1^2)\) has a positive smooth multiplier at any admissible interior zero. At \(x_*\), \(H'(x_*)=-(4x_*^2+a)f_a'(x_*)<0\). Since \(x'(s)=1\), this gives \(I'''(s_*)<0\), or \(I'''(t_*)>0\) for inward time with \(x'=-1\). These facts prove the theorem.

For a regular inward interval, the relation \(\widetilde K_t+tE=K\) implies the same polynomial identities by comparing relative Steiner polynomials \(V(\widetilde K_t+uE)=V(K+(u-t)E)\) for \(u\ge t\). Both sides polynomial in \(u\) and agree on the infinite half-line, hence all coefficients equal, giving (2) with \(s=-t\). This derivation does not presume ordinary inner body polynomials after such a relation ceases. In the Euclidean smooth positive curvature situation, \(h_K-t\) is itself a support function whenever \(\nabla_S^2 h_K+(h_K-t)\mathrm{Id}\) positive, so \(\widetilde K_t+tB=K\) holds at least to initial minimum principal radius. General nonsmooth inward families outside that summand condition are not covered.

## 3. Sharpness: an actual smooth one-inflection family

The previous companion constructs a smooth positively curved three-dimensional \(K\) with \(I''(0)>0\), by approximating the right unit-radius cone of length \(L=100\). Here a faster independent check of the needed algebraic sign uses \(W_0=\pi L/3,\ W_1=\pi(1+\sqrt{1+L^2})/3,\ W_3=4\pi/3\), and \(W_2\in[\pi L/3,\pi(L+4)/3]\) from \(W_2=\frac13\int_{S^2}h\,d\sigma\) and \(L(u_z)_+\le h(u)\le L(u_z)_++1\). Therefore
\[
 -4W_2/W_0+5(W_2/W_1)^2-W_3/W_1
 \ \ge -4(26/25)+5(49/50)^2-1/25>0
\]
at \(L=100\). Smooth positive Hessian support approximation and intrinsic-volume continuity preserve the strict sign; the local derivative identity applies to the approximating body. As \(a=0\) would give nonpositive curvature, this \(K\) has \(a>0,b>f_a(x_0)>2a^{3/2}\). Consequently its outward family has \(x_*>x_0\), exactly one actual simple inflection \(s_*=x_*-x_0>0\), thereafter strictly concave. Taking a later body \(K+SB_3\) with \(S>s_*\) as initial inward body gives the reverse concave-to-convex switch at \(t_*=S-s_*\). All its principal radii are \(\ge S+\rho_{\min}(K)>S>t_*\), hence the inward crossing occurs strictly before the first possible loss of regularity. Thus the one-inflection bound is attained in the exact smooth regime discussed in the source.

When a nonconstant family begins already concave it remains concave outward by the theorem; such families exist simply by taking the same example at \(S>s_*\). A ball realizes the constant case. No proof of global continuation rules for nonsmooth inward times is asserted.

## 4. Scale-invariant description

The ratio \(\beta=b/a^{3/2}\) for \(a>0\) is dimensionless and invariant under positive dilations of \(K\) (with \(E\) fixed), and under changes of reference point along the regular parallel orbit. Equation (1) then depends on \(x_*/\sqrt a\) alone:
\[
 \beta=\frac{z_*(3z_*^2+7)}{4z_*^2+1},\qquad z_*>1.
\]
In particular existence of a **physical-range** root of the algebraic inflection equation requires and suffices that \(\beta>2\). Whether the root is actually visited depends on the time interval containing \(x_*\), as stated in the theorem; no assertion every algebraic root is attained by erosion. The exact threshold determines the sign solely from three initial intrinsic volumes and the gauge volume, without solving any boundary evolution PDE. It is independent of choice of spatial translation, as all mixed volumes involved are. 

## 5. Prior and limits

The exact main frozen proof is [main audited paper](https://github.com/blakestone-x/math/tree/fa8bfe4d28e6eb9cf625fbfc3ab105ca5e07fcec/Geometry/Domokos-Langi-Eikonal-Concavity-Smooth-Local-Counterexamples-All-Dimensions-Planar-Classification-20261226) (18944B SHA6f683034a73e5ab56c4f82d2c2f2f54fa3fc675b1f9150f626829791393b8b9f). This separate companion does not change that proof. Classical Steiner polynomial, mixed volumes and AF are credited. Primary source §3.4 seeks possible 3D generalization; subsequent Richter–Saorín Gómez and Crasta are prior for monotonicity and constant intervals in relative parallel families. Conventional searches Dec26 for 'isoperimetric quotient inflection', 'outer parallel bodies concavity Steiner polynomial 3D', 'Domokos Langi concavity inflection' returned monotonicity/Steiner literature but no exact curvature sign-transition classification. Direct specialist novelty check remains provisional, no denied archive bypass, no external priority or formal verification claim. The theorem uses the same quotient as the source \(V/A^{3/2}\), not concavity of its inverse-power reciprocal; these are different questions. Nothing here claims a full higher-dimensional inflection classification for \(d>3\), arbitrary nonsummand inner families, weighted surface physics, accepted correction or external peer review.
