# Closed orthogonal projections that are convex quadrics: full answer to Soltan's Problem 7.1

January 2, 2027. All dimensions, no regularity or strict convexity hypothesis. The central analytic step is a rank-free criterion for a convex function whose every line graph is a conic or an affine line.

## 1. Primary source and result

V. Soltan, *Characteristic properties of ellipsoids and convex quadrics*, Aequationes Mathematicae 93 (2019), 371–413, [DOI 10.1007/s00010-018-0620-1](https://doi.org/10.1007/s00010-018-0620-1), [author full text](https://www.researchgate.net/publication/329744219_Characteristic_properties_of_ellipsoids_and_convex_quadrics_Aequationes_Math_93_2019_no_2_371-413), Section 7, Problem 7.1, asks the following. Let \(K\) be an \(n\)-dimensional convex solid in \(\mathbb R^n\), \(n\ge3\), and \(2\le r\le n-1\). Suppose every closed orthogonal projection of \(K\) onto an \(r\)-dimensional plane is a solid convex quadric in that plane. Must \(K\) be a convex cone or a solid convex quadric?

The known bounded-body result is Theorem 7.1 immediately preceding the question (Gardner, earlier Blaschke–Hessenberg, Süss and Chakerian). The source distinguishes the closedness condition by giving a circular-cone projection which is not closed. We prove the assertion in the weaker interpretation that only those actual orthogonal projections which are themselves **closed proper solids** are required to be convex quadrics. Thus no assumption that all projections are closed, or that the closure of a nonclosed projection is given, is used. This is sufficient for either the stronger all-closed reading or the literal "every closed projection" reading of the question; projections onto the entire plane do not need to be classified.

A convex solid is a closed full-dimensional convex set distinct from the entire ambient space, possibly unbounded. We use the source's Definition 1.1: a solid convex quadric is the closure of a convex component of the complement of a nonzero quadratic hypersurface. Its canonical classification is Corollary 2.1 in the cited survey. In a line-free ambient solid the possibilities are ellipsoids, elliptic paraboloid epigraphs, closed elliptic cones and sheets of elliptic hyperboloids (the latter two meaning the corresponding solid convex components). In general cylinders based on lower-dimensional convex quadrics, including halfspaces and slabs, are admitted.

**Theorem.** Under the hypotheses of Soltan's Problem 7.1, \(K\) is either a convex cone with an apex, or a solid convex quadric. More generally it suffices to impose the hypothesis on its actual proper closed \(r\)-projections only. In the line-free noncone case the conclusion is specifically a solid ellipsoid, an elliptic paraboloid solid, or a solid sheet of a two-sheeted elliptic hyperboloid. No boundary smoothness, positive curvature, or boundedness is required.

The proof works even though a given projected quadric may have nonclosed further projections onto smaller subspaces. We use its support function in a region where the original projection is genuinely closed.

## 2. Convex support and genuinely closed projections

For a closed convex set \(K\) write
\[
C=\operatorname{rec}K=\{v:x+tv\in K\ \forall x\in K,t\ge0\},\qquad
h(u)=\sup_{x\in K}u\cdot x.
\]
First suppose \(K\) is line-free. Then its recession cone is closed and pointed, so
\[
D=\{u:u\cdot v<0\quad \forall v\in C\setminus\{0\}\}
\]
is the nonempty interior of its negative dual cone (when \(C=\{0\}\), \(D=\mathbb R^n\)). Here and below this strict condition means uniform strict negativity on the nonempty compact unit section of \(C\), when there is one. Existence of a strict dual direction for a closed pointed cone is the usual finite-dimensional bipolar/separation fact.

The function \(h\) is finite and continuous on \(D\). To verify finiteness, if \(x_j\in K\) escapes to infinity then any limit of \(x_j/|x_j|\) along a convergent subsequence belongs to \(C\). Indeed for each fixed \(x_0\in K,t\ge0\), the convex combination
\((1-t/|x_j|)x_0+(t/|x_j|)x_j\) lies in \(K\) for all large \(j\) and tends to \(x_0+tv\). If \(u\in D\) and \(u\cdot x_j\to+\infty\), the normalized limit \(v\in C\) would be unit with \(u\cdot v\ge0\), a contradiction. Continuity follows from the usual local continuity of a finite convex function on an open convex domain.

Also \(K\) is completely determined by the restrictions of its support function to \(D\):
\[
K=\{x:u\cdot x\le h(u)\quad\forall u\in D\}. \tag{1}
\]
To prove it, take \(x\notin K\), choose a strong separating direction \(u\) with \(h(u)\) finite and \(u\cdot x>h(u)\). Such \(u\) is nonpositive on \(C\). For any \(w\in D\), \(u+\delta w\in D\) for \(\delta>0\). By subadditivity \(h(u+\delta w)\le h(u)+\delta h(w)\); for small \(\delta\) strict separation persists. This proves (1).

Let \(F\) be an \(r\)-dimensional subspace meeting \(D\). Then \(\ker P_F=F^\perp\) is disjoint from \(C\setminus\{0\}\), since an element annihilating \(F\) would annihilate a strict dual direction in \(F\). Consequently \(P_FK\) is closed: if \(P_Fx_j\) converges with \(x_j\in K\), an escaping subsequence normalized as above would give a unit \(v\in C\cap F^\perp\), impossible. Hence the lifts are bounded and a subsequence converges in \(K\). In addition
\[
\operatorname{rec}(P_FK)=P_F C. \tag{2}
\]
The forward inclusion \(P_F C\subset\operatorname{rec}(P_FK)\) is immediate. Conversely if \(w\) is a recession direction of \(P_FK\), fix \(y_0\in P_FK\) and choose \(x_j\in K\) with \(P_Fx_j=y_0+jw\). The sequence \(|x_j|/j\) is bounded, for otherwise normalization by \(|x_j|\) yields a unit recession vector annihilating \(F\). A subsequence \(x_j/j\to v\) therefore gives \(v\in C\) by the same convex combination proof, and \(P_Fv=w\). (If \(v=0\) this simply gives \(w=0\).) This proves (2). The projected solid is full-dimensional in \(F\), proper because a vector of \(F\cap D\) gives a finite support value, and line-free because that vector is strictly negative on every nonzero projected recession vector by (2). In particular the hypothesis applies to this **actual** closed projection.

Its strict dual domain equals \(F\cap D\), because \(P_F C\) is the recession cone and \(P_Fv=0\) never occurs for nonzero \(v\in C\). Its support function on this domain is exactly \(h|_F\).

We record the support formulas for the line-free solid quadrics, after linear coordinates and translation. They follow by maximizing a linear functional in the standard normal forms; the formulas and sign conventions are:
- Ellipsoid: \(h(u)=l(u)+\sqrt{q(u)}\), positive-definite quadratic \(q\), entire support domain.
- Elliptic cone: \(h(u)=l(u)\) on the interior negative dual domain of its recession cone, where \(l\) is the apex linear functional.
- Elliptic paraboloid: with axis recession vector \(e_t\), on \(u=(w,-s)\), \(s>0\), \(h(u)=l(u)+w^T A w/(2s)\), \(A\succ0\), by maximizing \(w\cdot z-s z^TA^{-1}z/2\).
- Solid hyperboloid sheet: \(h(u)=l(u)-\sqrt{q(u)}\) on one component of \(q(u)>0\), where \(q\) has signature \((1,r-1)\). In standard coordinates this is the maximization of \(w\cdot z-s\sqrt{1+|z|^2}\) for \(s>|w|\), giving \(-\sqrt{s^2-|w|^2}\). Its strict dual domain is this open Lorentz component, by the recession cone of the hyperboloid.

Invertible linear coordinate changes preserve all these homogeneous forms (and transform the covectors contragrediently). Thus for any two-dimensional subspace \(E\) meeting \(D\), choose an \(r\)-plane \(F\supset E\); it meets \(D\), so one of these formulas holds for \(h|_{E\cap D}\).

The bounded case \(C=\{0\}\) is classical: all projections are compact, hence closed convex quadrics and therefore ellipsoids. The source's Theorem 7.1 gives an ellipsoid. We assume \(C\ne\{0\}\) from now on.

## 3. Rank-free conic graph lemma

We supply the analytic fact needed to combine the projected formulae. An irreducible conic here is the zero set of an irreducible real polynomial of total degree two, containing the indicated graph arc. All conic graphs appearing in the preceding support formulas are either affine or nondegenerate smooth graph arcs on every line within the open support domain.

**Lemma.** Let \(\Omega\subset\mathbb R^m\) be nonempty, open and convex, and \(f:\Omega\to\mathbb R\) finite convex. Assume that on every affine line meeting \(\Omega\) its graph is either contained in an affine line or in an irreducible real conic in the two-dimensional parameter/value plane. Then either \(f\) is affine, or \(f\) is real analytic and its full graph lies in a single irreducible quadratic hypersurface in \(\mathbb R^{m+1}\).

**Proof.**

### 3.1 Smoothness without a regularity assumption

Assume \(f\) is not affine. At every \(p\in\Omega\) at least one line through \(p\) has nonaffine restriction. For if all those restrictions were affine, the convex subdifferential at \(p\) (nonempty by interiority) would send each direction \(w\) to a uniquely prescribed scalar: every subgradient has \(w\)-pairing equal to the slope of the affine restriction, by testing both small positive and negative multiples of \(w\). Thus all subgradients equal one vector \(b\), and the affine line restrictions give \(f(x)=f(p)+b\cdot(x-p)\) for every \(x\in\Omega\), a contradiction.

Fix \(p\) and a direction \(w\) with nonaffine restriction. Its graph lies on an irreducible conic and cannot contain any nontrivial straight arc, since a quadratic vanishing on an open subset of a line is divisible by that line. The conic is nonsingular along this real arc. Indeed an irreducible real quadratic with a real singular point can be translated to a homogeneous rank-two quadratic (or lower rank), whose real zero set is a pair of real lines, a repeated line, or an isolated point; none contains an irreducible-conic graph arc. Moreover the tangent is nonvertical since the finite convex restriction is locally Lipschitz in its parameter. In the nonvertical coordinate chart it is smooth (indeed analytic) by the implicit function theorem, and its second derivative is nonzero because nonsingular real conics have nonzero Euclidean curvature. Convexity makes that derivative positive. One direct curvature verification is to translate a graph point and shear its tangent to the horizontal. After normalizing the nonzero first derivative of the defining equation in the value coordinate, the equation reads \(z=A t^2+Btz+Cz^2\); if \(A=0\) it factors, contradicting irreducibility. Thus the second derivative \(2A\) is nonzero.

Choose five distinct sample parameters \(t_1,\dots,t_5\) on a small interval about zero inside \(\Omega\). The five graph points determine a unique projective quadratic coefficient vector: no three are collinear, and two different irreducible conics cannot contain all five, by the elementary conic uniqueness (or the degree-four bound for intersections). More explicitly the five linear equations in the six quadratic/linear/constant coefficients have a one-dimensional kernel; otherwise there would be more than one conic through five points with no three collinear, violating the classical five-point theorem. For nearby origins \(p'\) and nearby directions \(w'\), the five sample points \((t_i,f(p'+t_iw'))\) vary continuously and retain the nonzero determining minor. The coefficients therefore have a continuous normalization (fix the same nonzero coordinate equal to one and solve the remaining linear equations). Each associated line graph, by hypothesis, lies in this conic; it cannot be affine as the five points are noncollinear. Near \((p,w)\) the normalized implicit value derivative at \((0,f(p'))\) remains nonzero. Differentiating the univariate implicit graph formula repeatedly in the line parameter at zero gives pure directional derivatives \(D_{w'}^j f(p')\) of every order \(j\), continuous in \((p',w')\) near \((p,w)\), since they are rational expressions in the continuous coefficients and \(f(p')\) with a nonzero implicit derivative in the denominator.

Here is why this yields joint smoothness, rather than merely linewise smoothness. For each fixed integer \(j\ge1\) the \(j\)-th symmetric tensor powers of vectors in any open direction neighborhood span the entire space of symmetric \(j\)-tensors: otherwise a nonzero homogeneous polynomial of degree \(j\) would vanish on an open set and thus identically. Choose finitely many such directions forming a spanning set in the neighborhood above. For each of them the continuous pure derivative of order \(j\) agrees with the corresponding distributional derivative on a small neighborhood of \(p\), by integration by parts along parallel lines and Fubini. Expressing every coordinate mixed derivative of order \(j\) as a linear combination of those pure derivatives gives continuous distributional derivatives of all orders \(j\) near \(p\). The elementary local regularity criterion then yields \(C^j\) regularity: for example, mollify \(f\) on a smaller box, observe that its derivatives up to order \(j\) converge locally uniformly to the continuous distributional derivatives (including the continuous function itself), and use the one-variable fundamental theorem of calculus on coordinate segments successively to identify the limits as ordinary derivatives. For a given \(j\), use finite spanning sets for all orders up to \(j\) and intersect their neighborhoods. Since every \(j\) is allowed, \(f\) is \(C^\infty\) on \(\Omega\). Its Hessian \(H\) is positive semidefinite, and at every point is nonzero by the positive second directional derivative in the chosen nonaffine direction.

### 3.2 The sextactic differential identity and cubic divisibility

At any \(p\), write \(H(w)=D_w^2 f(p)\), \(T(w)=D_w^3 f(p)\). In a direction with \(H(w)>0\), subtract the tangent affine part from the line restriction and let its value be \(z(t)\), so \(z(0)=z'(0)=0\). Its conic equation is
\[
z=A t^2+Btz+C_0 z^2,\qquad A=H(w)/2>0. \tag{3}
\]
Expanding the equation at zero gives
\[
z'''=3H B,\quad z^{(4)}=12HB^2+6C_0H^2,\quad
z^{(5)}=60HB^3+90C_0H^2B ,
\]
where these derivatives and \(H=H(w)\) are at zero. Eliminating \(B,C_0\) gives the identity
\[
9H^2 D_w^5 f-45H T D_w^4 f+40T^3=0. \tag{4}
\]
It holds also in the zero-curvature directions by polynomial continuity, since \(H\) is a nonzero semidefinite quadratic form. In particular as a polynomial in \(w\), \(H\) divides \(T^3\). If \(\operatorname{rank}H\ge2\), the PSD quadratic \(H\) is irreducible over the reals: a reducible quadratic is a product of real linear forms, and to be semidefinite they must be proportional. Unique factorization therefore implies \(H\) divides \(T\). If the rank is one, write \(H(w)=a_0 x^2\) in adapted coordinates \((x,y)\). For each null vector \(v\), \(D_v^2f\ge0\) near \(p\) and its value at \(p\) is zero, so its first derivative in any direction at \(p\) is zero. Polarizing in the null vectors therefore makes every component of the cubic derivative with at least two null arguments zero. Its polynomial has the form \(A_0 x^3+x^2 L(y)\), again divisible by \(H\).

Thus in all cases there exists a unique linear form \(a\cdot w\) such that
\[
D_w^3 f=3H(w)(a\cdot w).                                        \tag{5}
\]
The vector field \(a\) is smooth locally: choose \(m\) linearly independent vectors \(w_i\) of positive Hessian value at a point, retaining positivity nearby, and recover the linear coefficients from \(T(w_i)/(3H(w_i))\) by a fixed invertible linear solve. Polarization gives the full tensor equation
\[
\partial_k H_{ij}=a_i H_{jk}+a_j H_{ik}+a_k H_{ij}.               \tag{6}
\]

### 3.3 Integrability, including rank one

Define
\[
P_{il}=\partial_l a_i-a_i a_l,\qquad
S(w)=D_w(a\cdot w)-(a\cdot w)^2=\sum_{i,l}P_{il}w_iw_l .
\]
Commuting \(\partial_l\partial_k H_{ij}\) in (6), substituting (6) for the first derivatives of \(H\), and grouping terms gives
\[
P_{il}H_{jk}+P_{jl}H_{ik}
-P_{ik}H_{jl}-P_{jk}H_{il}
+(P_{kl}-P_{lk})H_{ij}=0.                                      \tag{7}
\]
This identity can be checked termwise: the coefficient of \(H_{jk}\), for example, is \(\partial_l a_i+a_i a_l-2a_i a_l=P_{il}\); the coefficient of \(H_{ij}\) is the difference of the two indicated derivatives of \(a\). It is tensorial under constant affine-coordinate changes.

At a point of rank at least two, change linear coordinates so \(H\) is diagonal with entries 1 on its active indices and zero otherwise. For distinct \(k,l\), take \(i=j\) an active index different from both \(k,l\) if one exists; (7) gives \(P_{kl}=P_{lk}\). The only pair not covered this way is the pair of active indices when the rank is exactly two. For that pair, set \(i=j=k\) and then \(i=j=l\) in (7), obtaining
\[
2P_{kl}+(P_{kl}-P_{lk})=0,\qquad
-2P_{lk}+(P_{kl}-P_{lk})=0.
\]
These imply \(P_{kl}=P_{lk}=0\). Thus \(P\) is symmetric. Taking \(i=j=k\) active and \(l\ne i\) now makes each off-diagonal entry involving an active index zero. Taking distinct active indices \(i,j\) and \(k=j,l=i\) makes their diagonal entries equal. Finally with \(i,l\) null and \(j=k\) active, (7) gives \(P_{il}=0\). Therefore
\[
S(w)=\sigma H(w)                                                \tag{8}
\]
for some real scalar \(\sigma\) at the point.

The rank-one case needs care; (7) alone need not immediately eliminate the mixed active/null entries. Normalize at \(p\) so \(H(w)=x^2\) in coordinates \(w=(x,y)\), \(y\in\mathbb R^{m-1}\). The case \(m=1\) is automatic, so assume at least one null direction. Taking two null indices and one repeated active index in (7) again shows the null-null block of \(P\) vanishes. Suppose a mixed term of the quadratic \(S\) does not vanish. Restrict to the two-dimensional plane spanned by the active direction and a suitable null direction, called \(y\). Then on this plane
\[
H=x^2,\quad S=s_0x^2+s_1xy,\quad s_1\ne0,\quad
a\cdot w=a_1x+a_2y.
\]
Write \(F(w)=f(p+w)-f(p)-Df(p)\cdot w\), a smooth convex function with zero value and tangent at the origin. For \(H(w)>0\), differentiating (5) in direction \(w\) and comparing the fourth derivative in (3) gives
\[
D_w^4f=9H(a\cdot w)^2+3H D_w(a\cdot w)
      =12H(a\cdot w)^2+6C_0H^2 ,
\]
so in (3) \(B=a\cdot w\), \(C_0=S(w)/(2H(w))\). The conic equation is exact along the line segment, not just a Taylor approximation. Evaluated at parameter 1 for small \(w\), and multiplied by \(2H(w)\), it yields
\[
S(w) F(w)^2-2H(w)(1-a\cdot w)F(w)+H(w)^2=0.                     \tag{9}
\]
This holds when \(x\ne0\) and extends by continuity to the null line.

On our two-dimensional plane, let
\[
u=1-a_1x-a_2y,\qquad v=s_0 x+s_1y,\qquad R=F(x,y)/x
\]
when \(x\ne0\). Dividing (9) by \(x^3\) gives
\[
vR^2-2uR+x=0.                                                  \tag{10}
\]
Near the origin on the active line \(y=0\), \(F(x,0)=x^2/2+O(x^3)\), so \(R(x,0)=x/2+O(x^2)\) takes an open interval of small values. Choose a nonzero small such value \(R_0\) so that
\[
s_1R_0^2+2a_2R_0\ne0;
\]
only finitely many values are excluded. Take the associated point with \(x\ne0\) sufficiently near the origin. Since \(2vR_0-2u\ne0\) there, the level \(R=R_0\) is locally the straight affine line
\[
x=2uR_0-vR_0^2.                                                 \tag{11}
\]
Indeed the right side of (10) has nonzero \(R\)-derivative, giving local root uniqueness, and for fixed small \(R_0\) the equation (11) is affine with nonzero \(x\)-coefficient near 1. Thus a nontrivial small line segment through the chosen point has \(F=R_0x\) affine on it.

For a differentiable convex function, the gradient is constant on any open line segment on which the function is affine: the tangent supporting plane at any one interior point also supports at every other interior point of the segment, where the gradient is unique. But differentiating (10) in the \(y\)-coordinate at our points gives
\[
F_y=x R_y=-\,\frac{x(s_1R_0^2+2a_2R_0)}{2vR_0-2u}.
\]
This cannot be constant on the line segment just obtained. To verify the last assertion carefully, \(u\) remains nonzero near the origin, and by (11)
\[
\frac{x}{vR_0-u}
=R_0\,\frac{2-(v/u)R_0}{(v/u)R_0-1};
\]
the right-hand side has nonzero derivative with respect to \(v/u\) for \(R_0\ne0\) wherever defined. Since \(s_1\ne0\), the three affine functions \(x,u,v\) are linearly independent in the vector space of affine functions of \((x,y)\). In fact the determinant of their coefficient matrix in the basis \(1,x,y\) is nonzero (\(\pm s_1\)). Therefore the map \((x,y)\mapsto(x,u,v)\) is an injection onto an affine plane in \(\mathbb R^3\) not containing zero: a linear combination of its three coordinates equals the constant 1. If \(v/u\) were constant on the nontrivial segment, equation (11) would force its \((x,u,v)\)-image into a one-dimensional linear subspace through zero. Such a subspace can meet that affine plane in at most one point. This is impossible. Thus \(F_y\) varies on the segment, contradicting convexity. The mixed coefficient \(s_1\) must vanish for every null direction, proving (8) also at rank one.

### 3.4 The exact local hypersurface and continuation

We now have (8) at every point with nonzero Hessian, which is every point in the nonaffine case. Fix one point \(p\). The same conic coefficient calculation leading to (9) gives \(C_0=\sigma/2\) for every direction with \(H(w)>0\). Thus for all small \(w\), first by the genuine line conic equation and then by continuity across the null set,
\[
F(w)=\frac12 H(w)+(a\cdot w)F(w)+\frac{\sigma}{2}F(w)^2.          \tag{12}
\]
This is a quadratic hypersurface equation with nonzero derivative in the value coordinate at \((w,F)=(0,0)\). It is irreducible: if the polynomial factored into real nonconstant affine linear factors, one would have zero constant term and the other a nonzero constant, because its constant term is zero and its total linear part is exactly the negative value coordinate. Hence the zero-constant factor would have only that value coordinate as its linear part, making every quadratic term divisible by the value coordinate, contradicting the nonzero quadratic \(H(w)\) independent of it. The analytic implicit function theorem shows \(f\) is analytic near \(p\); this applies at all \(p\), so \(f\) is analytic on \(\Omega\). The single polynomial (12) obtained at any fixed \(p\), after undoing its affine tangent subtraction, then holds on all of the connected domain \(\Omega\) by the analytic identity theorem. This proves the lemma. \(\square\)

## 4. Apply the lemma to the support function

Choose a nonzero recession direction \(r_0\in C\), and intersect \(D\) with the affine chart \(u\cdot r_0=-1\). Every positive ray of \(D\) meets this chart once. The chart domain is a nonempty open convex subset of an \((n-1)\)-dimensional affine space. Restrict \(h\) to it, obtaining the function \(f\). Every affine line in this chart spans a two-plane through the origin meeting \(D\). By Section 2, \(h\) on that plane in \(D\) is one of the line-free-quadric support formulas, hence its restricted line graph is either affine or lies in an irreducible conic. To be explicit, the square-root formula satisfies a quadratic equation in the parameter and value; if the quadratic is reducible its actual smooth graph is affine. The rational parabola formula also satisfies a quadratic equation, after multiplying by its linear nonzero denominator; a reducible equation similarly has an affine branch. These support formulas are analytic on the strict dual domain, so a switch between affine factors cannot occur on a connected line interval.

The lemma applies. If \(f\) is affine in the chart, positive homogeneity implies \(h\) is a linear functional \(l(u)=z_0\cdot u\) throughout \(D\). Indeed multiply each chart point by its positive ray parameter, converting the affine constant to a multiple of \(-u\cdot r_0\). Then (1) says \(K=z_0+C\): the region described by \(u\cdot(x-z_0)\le0\) for all strict dual \(u\) is exactly \(C\) by bipolarity and density of \(D\) in the negative dual cone. This is the cone alternative.

Otherwise the lemma shows \(f\) analytic with nonzero Hessian everywhere and satisfying one irreducible quadratic graph equation on the whole chart. Homogenize using the chart parameter \(-u\cdot r_0>0\) and the homogeneity of \(h\). We obtain on all of \(D\) a homogeneous equation
\[
A h(u)^2+L(u)h(u)+Q(u)=0,                                      \tag{13}
\]
where \(A\in\mathbb R\), \(L\) is linear and \(Q\) homogeneous quadratic, not all zero. In addition \(h\) is analytic on \(D\) (the chart projection and ray parameter are analytic there). Its ambient Hessian has nonzero rank wherever \(u\in D\), because its restriction to the transverse chart at the normalized representative is nonzero and homogeneity scales the Hessian along rays. More precisely \(D^2h(u)u=0\) by differentiating the identity \(h(tu)=t h(u)\), so the restriction to any transverse complement of the radial direction has the same nonzero rank. In particular at any point of \(D\), the restriction to a generic two-plane through it is nonaffine: choose the other vector with nonzero quadratic Hessian value. Positive semidefiniteness makes this an open dense set of possible directions.

## 5. The ray recession case

Suppose \(C=\mathbb R_{\ge0}r_0\). Every \(r\)-plane \(F\) meeting \(D\) has projected recession exactly the ray generated by \(P_Fr_0\), by (2) and the nonzero projection. A line-free quadric with a one-dimensional nonzero recession cone in dimension at least two is necessarily an elliptic paraboloid solid, by the canonical classification. Thus its support on \(F\cap D\) is the rational parabola formula in Section 2, with denominator proportional to \(-u\cdot P_Fr_0=-u\cdot r_0\). On the chart \(u\cdot r_0=-1\) every affine line restriction of \(f\) is therefore a polynomial of degree at most two.

In this case the chart domain is the entire affine \(\mathbb R^{n-1}\), since \(D=\{u:u\cdot r_0<0\}\). A function polynomial of degree at most two on every affine line is a polynomial of total degree at most two: iterated one-variable interpolation at three fixed coordinates gives a multivariate polynomial of degree at most two in each variable agreeing with it on the full space, and restriction to each line through the origin makes all homogeneous terms of higher total degree vanish, since they would be zero on every direction. Hence, in linear coordinates in which \(r_0\) is the last basis vector, the homogeneous support on \(u=(w,-s)\), \(s>0\), has the form
\[
h(u)=l(u)+\frac{w^T B w}{2s},\qquad B\succeq0.                  \tag{14}
\]
Here the chart affine part becomes the homogeneous linear \(l\); semidefiniteness follows from convexity. If \(B\) had a nonzero null vector \(w_0\), write \(v_0=(w_0,0)\). For any \(u\in D\), every \(u+tv_0\) remains in \(D\) and (14) gives \(h(u+tv_0)=h(u)+t l(v_0)\) for all real \(t\). The support inequality for any \(x\in K\) then forces \(v_0\cdot x=l(v_0)\) by letting \(t\) have both signs with arbitrarily large magnitude. This contradicts full dimensionality. Thus \(B\succ0\). Formula (14) is exactly the support on \(D\) of a translated solid elliptic paraboloid by the formula in Section 2. It has the same strict dual domain, and (1) identifies \(K\) with it.

## 6. Recession dimension at least two: the hyperboloid alternative

Suppose now \(\dim\operatorname{span}C\ge2\), and we are not in the affine-support cone case.

Fix any \(u\in D\), and take two independent vectors \(v_1,v_2\in C\). Then \(u\cdot v_1,u\cdot v_2<0\). For a generic other vector \(w\), the projections of \(v_1,v_2\) onto \(E=\operatorname{span}(u,w)\) are independent, since the determinant of the pairings with \(u,w\) is a nonzero linear function of \(w\) (it is nonzero somewhere because the vectors are independent). Thus there is an open dense set of two-plane choices through \(u\) for which \(P_E C\) spans the plane. Intersect this with the open dense nonaffine-support directions described at the end of Section 4. For every resulting generic plane \(E\), extend to an \(r\)-plane \(F\supset E\). Its projected recession contains two independent directions, so \(P_FK\) cannot be ellipsoid or paraboloid. Its support on \(F\cap D\) is not affine since its restriction to \(E\) is not. The source's line-free quadric classification and Section 2 therefore force \(P_FK\) to be a solid hyperboloid sheet. Consequently the restricted formula on \(E\cap D\) is
\[
h(u')=l_E(u')-\sqrt{q_E(u')},
\]
where \(q_E\) has signature \((1,1)\) and \(E\cap D\) is precisely one positive component of \(q_E\). To justify this signature, the projected hyperboloid's quadratic form has exactly one positive eigenvalue, and its restriction to a two-plane containing a positive vector has one positive and one negative eigenvalue, by taking its quadratic-orthogonal complement to that vector. The domain assertion follows from the full formula's strict dual domain and the equality \(F\cap D\).

We claim \(A\ne0\) in (13). If \(A=0\) then \(L\not\equiv0\) because otherwise \(Q\) vanishes on the open domain \(D\) and is identically zero. Choose \(u\in D\) with \(L(u)\ne0\) and a generic nonaffine hyperboloid plane \(E\) through it as above. Restrict equation (13) to the affine line chart on \(E\), yielding a nonzero quadratic relation with no squared graph-value term. But the actual graph \((h-l_E)^2=q_E\) is an irreducible conic in that chart, with graph-value-squared coefficient one. For clarity, \(q_E\) is a genuine indefinite nondegenerate binary quadratic. On any affine line chart transverse to the radial direction, its restriction is not a square of an affine linear function: such a square would homogenize to a rank-one binary quadratic. Therefore the graph equation is irreducible. Two distinct quadratic relations cannot vanish on the same nondegenerate arc, by the five-point uniqueness or polynomial divisibility. This contradiction proves the claim.

Complete the square in (13) and normalize its coefficient of \(h^2\) to one. We obtain a linear functional \(l\) and a homogeneous quadratic form \(q\) such that
\[
(h(u)-l(u))^2=q(u)\qquad(u\in D).                               \tag{15}
\]
On each generic hyperboloid plane through each \(u\in D\), uniqueness of the irreducible graph equation in the affine chart, together with the common normalized coefficient of \(h^2\), gives
\[
l|_E=l_E,\qquad q|_E=q_E,\qquad h(u)=l(u)-\sqrt{q(u)},\quad q(u)>0.
\]
Here equality of the chart polynomials implies equality of their homogeneous forms after homogenization; in particular the linear coefficient of the graph value uniquely fixes \(l|_E\). Since such a plane exists through every \(u\in D\), the stated sign and strict positivity hold on all of \(D\).

We next show every nonzero boundary point \(w_*\in\partial D\) has \(q(w_*)=0\). Fix \(u_0\in D\). A nonzero boundary point cannot be collinear with \(u_0\): the same positive ray is interior, and the opposite ray is not even in the negative dual (use any nonzero recession vector). Choose a linear functional \(k\) satisfying \(k(u_0)=k(w_*)=1\), possible by their linear independence. The open convex chart domain \(D\cap\{k=1\}\) contains \(u_0\) and has \(w_*\) on its boundary. Consider the affine ray from \(u_0\) toward \(w_*\). Its first boundary is exactly \(w_*\): points at parameter \(t<1\) and \(t\ge0\) are interior by convexity, and for \(t>1\) are outside the closure, because if one belonged to the closure then the strict intermediate combination with \(u_0\) would make \(w_*\) interior. Here the fact that a convex combination with one interior and one closure point is interior follows, for example, by including a small ball about the interior point and convexity, then passing to the closure (for a full-dimensional open convex set the interior of its closure is itself).

Perturb the direction of this affine ray in the chart so the two-plane it spans with \(u_0\) is one of the generic hyperboloid planes. Such perturbations are dense by the determinant and Hessian tests above (on this chart's transverse complement the Hessian remains nonzero). The first boundary point of these perturbed rays tends to \(w_*\): for each \(\epsilon>0\) the unperturbed parameters \(1-\epsilon\) and \(1+\epsilon\) are respectively interior and strictly outside the closure, and these are open conditions, so they trap the perturbed first-boundary parameter. On each generic plane the restricted form \(q=q_E\) vanishes at that first boundary of its Lorentz component (the plane section of \(D\)), so continuity gives \(q(w_*)=0\). This proof also handles boundary rays at infinity relative to the original \(r_0\)-chart, because \(k\) was chosen independently to contain the boundary vector. At the zero vector vanishing is immediate.

Consequently \(D\) is precisely one connected component of the open set \(\{q>0\}\): it is connected, lies in that open set, and is both open and relatively closed in its component because its boundary lies in \(\{q=0\}\).

The form \(q\) has at most one positive eigenvalue and at least one. Indeed \(q(u)>0\) for \(u\in D\), and \(h=l-\sqrt q\) is convex on \(D\). Write \(Q_0\) for the symmetric matrix of \(q\). For \(w\) satisfying \(u^TQ_0w=0\), its second derivative in that direction is
\[
D_w^2 h(u)=-q(w)/\sqrt{q(u)}\ge0,
\]
so \(q\) is nonpositive on the codimension-one quadratic-orthogonal complement of a positive vector. This yields the claimed inertia by the usual orthogonal splitting for the quadratic form, even if degenerate.

If \(q\) has a nonzero kernel vector \(v\), every line \(u+tv\), \(t\in\mathbb R\), starting at \(u\in D\) has constant positive value of \(q\) and thus remains in the same connected component \(D\). Formula (15) with the negative square-root sign then gives \(h(u+tv)=h(u)+t l(v)\) for all real \(t\), forcing \(v\cdot x=l(v)\) for every \(x\in K\) by the support inequality. This is again impossible for a full-dimensional solid. Thus the form is nondegenerate, with signature \((1,n-1)\).

After invertible linear covector coordinates, the form therefore becomes \(q(w,-s)=s^2-|w|^2\), with \(D=\{s>|w|\}\) up to choosing the sign of time. We have proved that the support on this domain is exactly
\[
h(w,-s)=l(w,-s)-\sqrt{s^2-|w|^2}.
\]
By the explicit maximization in Section 2, this is the support of a translated solid sheet of an elliptic hyperboloid of two sheets, expressed in the dual primal coordinates. The candidate solid has the same strict dual domain \(D\); applying (1) to both sets shows they coincide. This completes the line-free unbounded classification.

## 7. Remove lineality

Let now \(K\) have nontrivial lineality subspace \(L=C\cap(-C)\). The elementary lineality decomposition gives
\[
K=K_0+L,\qquad K_0=K\cap L^\perp,
\]
where \(K_0\) is a line-free convex solid full-dimensional relative to \(L^\perp\). Indeed \(x+L\subset K\) for every \(x\in K\), so projecting a point onto \(L^\perp\) gives another point of \(K\); the converse decomposition follows, and lineality of the section is zero by definition. Put \(d=\dim L^\perp\ge1\); \(d=0\) would mean \(K\) is the whole space, excluded.

If \(d>r\), every \(r\)-plane in \(L^\perp\) has the same projection of \(K\) and \(K_0\); the hypothesis transfers to \(K_0\) in dimension \(d\). The line-free theorem above applies. If \(K_0\) is a cone with apex, then \(K_0+L\) is a cone with the same apex. If \(K_0\) is a convex quadric solid, the cylinder \(K_0+L\) is again such a solid by the source's canonical classification.

If \(d\le r\), choose an \(r\)-plane \(F=L^\perp\oplus L_0\) with \(L_0\subset L\), \(\dim L_0=r-d\). Its projection is exactly \(K_0+L_0\), a closed full-dimensional proper solid in \(F\). By hypothesis this is a solid convex quadric. Its lineality space is exactly \(L_0\), since \(K_0\) is line-free. The canonical classification of convex quadrics then makes its quotient by \(L_0\) a line-free convex quadric solid in dimension \(d\). For \(d\ge2\) this is \(K_0\) up to affine coordinates (the normal forms split off all lineality as a cylinder); for \(d=1\) it is simply an interval or ray, and the original \(K\) is a slab or halfspace. In every case adding the remaining lineality produces a convex quadric solid. This completes the theorem in all dimensions.

## 8. Scope and sources

No assumption about closedness of arbitrary further projections was substituted into the hypothesis. Only projections along kernels disjoint from the recession cone (and the exact lineality product projection) were used. The nonaffine support is first classified on its intrinsic strict dual domain, then that domain is identified with the appropriate quadric domain, and equation (1) recovers the entire closed set, including all recession-boundary behavior.

The proof separates the classical bounded ellipsoid projection theorem (credited) from the new unbounded rank-free support-graph mechanism. Soltan's canonical convex-quadric classification is explicitly used, not reproved. The rank-one Hessian step is essential to avoid inserting a hidden positive-curvature hypothesis.

- V. Soltan, *Characteristic properties of ellipsoids and convex quadrics*, Aequationes Math. 93 (2019), 371–413, [DOI](https://doi.org/10.1007/s00010-018-0620-1), Definition 1.1, Corollary 2.1, Theorem 7.1, Problem 7.1 (exact open formulation).
- V. Soltan, *Convex quadrics*, Bul. Acad. Ştiinţe Repub. Moldova Mat. 2010, no. 3, 94–106, [publication record](https://www.math.md/en/publications/basm/issues/y2010-n3/10379/), canonical classification.
- R. J. Gardner, *Geometric Tomography*, classical bounded ellipsoid projection criterion, as cited by Soltan Theorem 7.1.

Independent review and current-prior screening pending.
