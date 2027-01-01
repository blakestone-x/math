# Classification of homogeneous sextics with a two-variable heat flow

Blake Stone — January 1, 2027

## Abstract

The recent historical problem collection *Forgotten open questions*, Problem 9.4, asks for all real homogeneous sextics in three variables such that the gradients of \(v,\Delta v,\Delta^2v\) span at most a plane at every point, a polynomial subproblem of Riemann's 1861 question on persistent isothermal curves. We solve this finite-degree question in every dimension. The answer consists of five explicit families: a biharmonic family, a radial-quadratic-plus-harmonic family, ordinary two-linear-coordinate polynomials, an affine normalized-pencil family, and a two-quadratic-pencil family. The last two are constructive affine-linear systems for fixed auxiliary quadratic parameters, with no remaining nonlinear gradient-rank equations. The main step is to apply real Lüroth's theorem to the two normalized rational functions \(P/Q^2,v/Q^3\), with \(P=\Delta v\) and \(Q=\Delta^2v\), and control the poles of their common rational generator. The potentially exceptional reducible-quadratic and cubic-denominator cases reduce to polynomials in two linear coordinates. This does not resolve the general analytic Riemann–Zaremba isothermal-curve problem.

## 1. Source and complete parametrization

Bernhard Riemann's 1861 prize essay *Commentatio mathematica, qua respondere tentatur quaestioni ab Illma Academia Parisiensi propositae* asks which initial isothermal curves of a heat flow can remain isothermal at all times. See the original manuscript in his collected works, second edition, Teubner (1892), pp. 391–404, directly available in the historical archive of Trinity College Dublin:

https://www.maths.tcd.ie/pub/HistMath/People/Riemann/Paris/Paris.pdf

The general question is substantially broader than polynomial heat flows. S. Zaremba considered it in his 1889 Paris thesis *Sur un problème concernant l'état calorifique d'un corps solide homogène indéfini*. The modern finite-degree problem that we answer here is explicitly posed in F. Alderliefste's *Forgotten open questions*, Hexagon 2612.07480v1, December 2026, printed p. 20, [Problem 9.4](https://hexagonmath.org/pdf/2612.07480v1#page=20): find every homogeneous polynomial \(v(x,y,z)\) of degree six such that the gradients of \(v,\Delta v,\Delta^2 v\) span at most a plane at every point. This finite-degree formulation is the modern collection's question, not a literal 1861 conjecture.

For comparison, a different coordinate ansatz discussed by the same collection, the non-null complex harmonic eikonal equations, was classified in [*Non-null complex harmonic eikonal coordinates in three dimensions*](https://github.com/blakestone-x/math/blob/42be6572e3d811daea117a3fee90ba8377390e0e/Analysis/Riemann-Zaremba-ComplexHarmonicEikonal-NonNullGradient-ThreeDimensionalClassification-20261229/manuscript.tex), December 29, 2026. That result does not concern general homogeneous sextics. Our method here is algebraic and addresses the distinct polynomial-rank condition.

Let \(n\ge2\), let \(v:\mathbb R^n\to\mathbb R\) be homogeneous of degree six (the zero polynomial is allowed), and use the Euclidean Laplacian. Write
\[
P=\Delta v,\qquad Q=\Delta^2v.
\tag{1}
\]
We seek all \(v\) with
\[
\operatorname{rank}(\nabla v,\nabla P,\nabla Q)\le2
\quad\text{at every point of }\mathbb R^n.
\tag{2}
\]
Here the rank is the dimension of the real vector span of the three displayed gradients.

The following parametrization uses harmonic homogeneous polynomials, arbitrary real linear forms, and arbitrary real symmetric matrices. Two of its families use only finite linear systems once the indicated auxiliary parameters are chosen. These systems are explicit below; they are part of the parametrization and do not require testing (2) afterwards.

**Theorem.** Condition (2) holds if and only if \(v\) belongs to at least one of the following five families. They need not be disjoint.

**I. Biharmonic sextics.** Choose arbitrary harmonic homogeneous polynomials \(H_6,H_4\) of degrees six and four, and set
\[
v(x)=H_6(x)+|x|^2 H_4(x).
\tag{3}
\]

**II. Radial quadratic plus harmonic sextic.** Choose a nonzero scalar \(\sigma\in\mathbb R\), a nonzero real orthogonal projection \(E\) of rank \(r\in\{1,\dots,n\}\), and an arbitrary harmonic homogeneous sextic \(H_6\). Set
\[
Q(x)=\sigma |Ex|^2,\qquad
v(x)=\frac{Q(x)^3}{24(r+2)(r+4)\sigma^2}+H_6(x).
\tag{4}
\]
This gives exactly the case \(Q\ne0\) and \(P/Q^2\) constant.

**III. Two linear coordinates.** Choose two linearly independent real linear forms \(\ell_1,\ell_2\), or just one if appropriate, and any homogeneous binary sextic \(W\), and set
\[
v(x)=W(\ell_1(x),\ell_2(x)).
\tag{5}
\]
Equivalently, after an orthogonal coordinate change, \(v\) is an arbitrary homogeneous sextic in its first two coordinates. The lower-dimensional special cases are included.

**IV. Affine normalized pencil.** Choose a nonzero real quadratic form \(Q=x^{\mathsf T}Ax\), with \(A\) real symmetric, and two real constants \(a,b\). Compute the affine-linear set of homogeneous quartics \(P\) satisfying
\[
\Delta P=Q,\qquad
(1-a\Delta Q)P-2a\,\nabla Q\cdot\nabla P
=aQ^2+b\,\Delta(Q^3).
\tag{6}
\]
For each such \(P\), take
\[
v=aQP+bQ^3.
\tag{7}
\]
Discard choices with no solution to (6). Equivalently, these are the pairs with \(Q\ne0\) for which \(v/Q^3\) is an affine function of \(P/Q^2\). The system on \(P\) at fixed \(Q,a,b\) is linear, explicitly diagonalizable in a monomial basis as described below.

**V. Two quadratic coordinates.** Choose two real quadratic forms \(Q=x^{\mathsf T}Ax\ne0\), \(H=x^{\mathsf T}Bx\), with \(A,B\) real symmetric (linearly dependent choices may be included harmlessly). Choose a binary homogeneous cubic \(C\) and a binary homogeneous quadratic \(S\), by solving the finite linear system
\[
\Delta\big[C(Q,H)\big]=S(Q,H),\qquad
\Delta\big[S(Q,H)\big]=Q.
\tag{8}
\]
Set
\[
v=C(Q,H).
\tag{9}
\]
For fixed \(A,B\) the unknowns in (8) are only the four coefficients of \(C\) and three coefficients of \(S\), and all equations are linear in these seven numbers. The polynomial coefficients of this system are explicitly given in (11) below.

Thus the theorem requires free selection of real scalar, linear or quadratic auxiliary data, followed only by harmonic-polynomial construction or finite linear algebra. In particular there is no residual requirement to solve the nonlinear determinantal identity (2) in the coefficients of a sextic.

We make the last two families entirely explicit. In Family IV, diagonalize \(A\) in an orthonormal frame, with real eigenvalues \(\lambda_1,\dots,\lambda_n\), so \(Q=\sum_i\lambda_i x_i^2\). Let \(p_\alpha\) be the coefficient of \(x^\alpha=x_1^{\alpha_1}\cdots x_n^{\alpha_n}\) in \(P\) for \(|\alpha|=4\). Define \(r_\alpha\) to be the known coefficient of \(x^\alpha\) in \(aQ^2+b\Delta(Q^3)\). The second part of (6) reduces to
\[
\left(1-2a\sum_i\lambda_i-4a\sum_i\lambda_i\alpha_i\right)p_\alpha
=r_\alpha .
\tag{10}
\]
When the prefactor is nonzero this gives the coefficient immediately. At a zero prefactor it requires \(r_\alpha=0\) and leaves that coefficient free until the first equation \(\Delta P=Q\) is imposed by coefficient comparison. The right side is immediate from
\(\Delta(Q^3)=6\operatorname{tr}(A)Q^2+24Q\,x^{\mathsf T}A^2x\).
This is an explicit affine-linear prescription, including every resonance.

In Family V, for any polynomial \(U(s,t)\), the chain rule gives
\[
\begin{aligned}
\Delta[U(Q,H)]={}&
 2\operatorname{tr}(A)U_s(Q,H)
 +2\operatorname{tr}(B)U_t(Q,H)\\
 &+4x^{\mathsf T}A^2x\,U_{ss}(Q,H)
 +8x^{\mathsf T}ABx\,U_{st}(Q,H)
 +4x^{\mathsf T}B^2x\,U_{tt}(Q,H).
\end{aligned}
\tag{11}
\]
The scalar \(x^{\mathsf T}ABx\) equals \(x^{\mathsf T}(AB+BA)x/2\), so (11) does not require \(A\) and \(B\) to commute. Use it for \(C\) and \(S\) in (8), comparing respectively degree-four and degree-two coefficients. Equations (10) and (11), together with the three closed-form families, give an enumeration without any nonlinear unknown coefficient system after the auxiliary quadratics have been selected.

## 2. The reduction to a rational pencil

We first justify the algebraic dependence principle and the real generator used in the proof.

Let \(Q\ne0\); otherwise (2) is automatic and \(v\) is biharmonic. Set the degree-zero rational functions
\[
f=\frac{P}{Q^2},\qquad g=\frac{v}{Q^3}.
\tag{12}
\]
They belong to the real rational function field of projective space \(\mathbb P^{n-1}\). On the open set \(Q\ne0\), the identities
\[
dP=Q^2\,df+2Qf\,dQ,\qquad
dv=Q^3\,dg+3Q^2g\,dQ
\]
show that \(dQ\wedge dP\wedge dv\) vanishes if and only if \(dQ\wedge df\wedge dg\) does. Next let \(\mathcal E=\sum_i x_i\partial_{x_i}\) be the radial Euler vector field. Since \(f,g\) have degree zero,
\[
df(\mathcal E)=dg(\mathcal E)=0,\qquad dQ(\mathcal E)=2Q\ne0.
\]
Contracting the wedge with \(\mathcal E\) gives
\[
\iota_{\mathcal E}(dQ\wedge df\wedge dg)=2Q\,df\wedge dg.
\]
Therefore (2), viewed as a rational identity, is equivalent to \(df\wedge dg=0\). A polynomial identity on the real open set is also an identity in the real rational function field. Over a field of characteristic zero, the usual differential algebraic-independence criterion says that the rank of the differentials of rational functions equals their transcendence degree. For clarity, independent functions extend to a transcendence basis and their differentials remain independent through the finite separable algebraic extension; conversely a function algebraic over the field of the others has differential in their span, by differentiating its minimal polynomial and using separability. Thus (2) is equivalent, when \(Q\ne0\), to
\[
\operatorname{trdeg}_{\mathbb R}\mathbb R(f,g)\le1.
\tag{13}
\]

Here is the classical real form of the pencil reduction required. If both \(f,g\) are nonconstant and (13) holds, then there exists \(t\in\mathbb R(\mathbb P^{n-1})\) and real one-variable rational functions \(F,G\) such that
\[
\mathbb R(f,g)=\mathbb R(t),\qquad f=F(t),\quad g=G(t).
\tag{14}
\]
One may prove this by restricting to a real projective line on which \(f\) is nonconstant. Such a line exists: in an affine chart choose two real points in the common domain of definition having distinct \(f\)-values, which is possible for a nonconstant rational function. The restrictions to the resulting line define a nonconstant rational map to the irreducible algebraic curve with function field \(\mathbb R(f,g)\). To see the latter curve directly, let \(I\) be the kernel of the homomorphism \(\mathbb R[X,Y]\to\mathbb R(\mathbb P^{n-1})\), \(X\mapsto f,Y\mapsto g\). Then \(I\) is prime and the quotient has fraction field of transcendence degree one. The line map has infinite image because \(f\) is nonconstant there, and therefore is dominant: any proper closed subset of an irreducible one-dimensional affine variety has dimension zero and is finite. This proves that restriction gives an injection of fields \(\mathbb R(f,g)\hookrightarrow\mathbb R(\tau)\), where \(\tau\) is a rational parameter on the real projective line. (In particular no identically vanishing denominator remains for a nonzero element of the field.) Classical Lüroth's theorem over \(\mathbb R\) states that every nonconstant intermediate field in \(\mathbb R(\tau)\) is rational over \(\mathbb R\), so the injected field is generated by a single element. Pull it back through the injection; this yields (14). This proof uses the ordinary one-variable Lüroth theorem, not a stronger assertion about arbitrary higher-transcendence-degree subfields.

Write
\[
t=\frac{U}{D}
\tag{15}
\]
with real homogeneous polynomials \(U,D\) of the same positive degree \(d_t\), coprime. Such a reduced homogeneous representation exists for any nonconstant rational function on projective space by homogenizing and cancelling. The two polynomials remain coprime over \(\mathbb C\): a complex common irreducible factor together with its conjugate, if not already associate to it, would yield a real common factor. If the factor is proportional to its conjugate it itself has a real representative up to scaling.

We now work with factorization over \(\mathbb C\) only to track poles. For a finite pole value \(\zeta\in\mathbb C\) of \(F\), every irreducible factor of \(U-\zeta D\) is a pole divisor of \(F(t)\). Indeed at its generic point \(D\ne0\) by coprimality, and \(t-\zeta\) vanishes to positive multiplicity; the one-variable factorization at \(\zeta\) then makes the order of \(F(t)\) negative. For an infinite pole, every irreducible factor of \(D\) is likewise a pole divisor. The same holds for \(G\). Each of these fiber polynomials is homogeneous of degree \(d_t>0\), nonzero, and hence has a nonconstant irreducible factor. Distinct fiber polynomials have no common factor, again by coprimality of \(U,D\).

On the other hand, the poles of \(f=P/Q^2\) and \(g=v/Q^3\) on projective space can occur only along irreducible factors of \(Q\), with orders bounded by the corresponding multiplicities in \(Q^2\) and \(Q^3\), respectively. Since \(Q\) is a quadratic, it has either one irreducible factor (possibly repeated if its rank is one) or two distinct linear factors. Therefore:

* Every pole fiber of \(F\) or \(G\) is supported only on factors of \(Q\).
* There is at most one pole value in their combined pole sets if \(Q\) has one irreducible factor, and at most two if it has two distinct factors.
* Both nonconstant functions have at least one pole as rational functions on the Riemann sphere.

These conclusions follow just by divisibility of homogeneous polynomials. They are the crucial restrictions on the pencil.

## 3. Elementary cases and two pole fibers

We begin the classification when one of the functions in (12) is constant. If \(Q=0\), then \(\Delta^2v=0\). Since \(P=\Delta v\) is harmonic homogeneous of degree four and
\[
\Delta(|x|^2P)=2(n+8)P,
\]
subtracting \(|x|^2P/[2(n+8)]\) leaves a harmonic sextic. This is exactly Family I.

If \(Q\ne0\) and \(f\) is constant, then \(P=cQ^2\), where \(c\ne0\) because \(\Delta P=Q\ne0\). In the notation \(Q=x^{\mathsf T}Ax\), diagonalize the real symmetric matrix \(A\). The relation \(\Delta P=Q\) gives
\[
c\big(8A^2+4\operatorname{tr}(A)A\big)=A.
\tag{16}
\]
For every nonzero eigenvalue \(\sigma\) of \(A\), division of its equation by \(\sigma\) yields
\[
c\big(8\sigma+4\operatorname{tr}(A)\big)=1.
\]
Thus every nonzero eigenvalue is the same scalar \(\sigma\ne0\); consequently \(Q=\sigma |Ex|^2\) for some nonzero orthogonal projection \(E\) of rank \(r\). Substitution gives \(c=1/[4(r+2)\sigma]\). Direct differentiation shows
\(\Delta(Q^3)=6(r+4)\sigma Q^2\). It follows that the difference of \(v\) and the cubic in \(Q\) specified by (4) is harmonic. This proves Family II, including negative \(\sigma\).

If \(Q\ne0\) and \(g\) is constant, then \(v=bQ^3\), which is Family IV with \(a=0\). If \(f,g\) are nonconstant and affinely related over the constants, say \(g=af+b\), their coefficients \(a,b\) are real: conjugation and nonconstancy of real \(f\) force equality of the affine coefficients. This relation is exactly \(v=aQP+bQ^3\). Expanding \(\Delta(QP)=Q^2+(\Delta Q)P+2\nabla Q\cdot\nabla P\) using \(\Delta P=Q\), the condition \(\Delta v=P\) is precisely (6). This is Family IV.

We may now assume \(Q\ne0\), \(f,g\) nonconstant and not affinely related. Use (14)–(15). Suppose their combined pole set has two distinct values; by the conclusion of Section 2, \(Q\) has two distinct complex linear factors \(\ell_1,\ell_2\). After a complex Möbius change of \(t\), send these two pole values to \(0,\infty\). The resulting reduced numerator and denominator fibers are supported on disjoint factors of \(Q\), one on each factor. Hence, up to nonzero scalar,
\[
t=(\ell_1/\ell_2)^{d_t}.
\tag{17}
\]
In these coordinates \(F,G\) have no poles except potentially 0 and infinity, and thus are Laurent polynomials. Since \(Q\) itself is proportional to \(\ell_1\ell_2\), the expressions \(P=Q^2F(t)\), \(v=Q^3G(t)\) are Laurent polynomials in \(\ell_1,\ell_2\). They are ordinary polynomials in the ambient variables: this forces all negative exponents to vanish after combining like terms. Indeed extend \(\ell_1,\ell_2\) to a complex linear coordinate basis; the Laurent expansion in those independent variables is unique. Hence \(v\) depends only on the two complex linear coordinates \(\ell_1,\ell_2\).

Because \(Q\) is real and has these two distinct factors, the complex span of their coefficient covectors is the complexification of a real two-dimensional covector subspace. This is evident when both have real representatives; otherwise conjugation interchanges them up to scalar and the real and imaginary parts of a representative span the real subspace. Extending a real basis of that subspace to a real coordinate basis and using that \(v\) is real shows \(v\) is a real polynomial in two real linear coordinates. This proves Family III in the two-pole case.

## 4. One pole fiber: reduction of the denominator

Suppose the combined pole set consists of only one value. Since \(F,G\) are real rational functions, this value is real or the real point at infinity: otherwise its complex conjugate would be a second pole. A real Möbius transformation sends the common pole value to infinity, preserving the real generator. After this transformation write \(t=U/D\) in reduced homogeneous form again. Both \(F,G\) are now real polynomials. Denote their positive degrees by \(d_f,d_g\). They are not both one, because two nonconstant linear polynomials of the same generator would make \(f,g\) affinely related, a case already covered.

Every irreducible factor \(q_i\) of \(Q\) appears in \(D\) with some order \(u_i\ge0\), and no other factor appears. If its order in \(Q\) is \(r_i\), the bounds on pole orders give
\[
u_i d_f\le 2r_i,\qquad
u_i d_g\le 3r_i .
\tag{18}
\]
There is no cancellation of the leading pole in a nonconstant polynomial of \(t\), since the leading coefficient is nonzero and \(t\) has a pole of definite positive order along the factor. At least one \(u_i>0\) since \(D\) has positive degree.

The possible real ranks of \(Q\) now yield a short list.

* If \(\operatorname{rank}Q\ge3\), then \(Q\) is irreducible over \(\mathbb C\): a quadratic that is a product of linear forms has matrix rank at most two. Here \(r_i=1\), and since at least one of \(d_f,d_g\) is at least two, (18) forces \(u_i=1\). Thus \(D\) is a nonzero scalar multiple of \(Q\), and \(U\) has degree two.
* If \(\operatorname{rank}Q=2\), there are two distinct linear factors with \(r_i=1\). Again (18) forces each \(u_i\le1\). The denominator is either both factors, giving \(D\) proportional to \(Q\), or one factor of degree one. The latter must have a real representative because \(D\) is real. Thus it can occur only when both factors have real representatives.
* If \(\operatorname{rank}Q=1\), then \(Q\) is a nonzero real scalar times the square of a real linear coordinate \(z\). There is one factor with \(r_i=2\). When \(d_f\ge2\), (18) forces \(u_i\le2\); otherwise \(d_f=1\) and \(d_g\ge2\) force \(u_i\le3\). Hence the denominator is proportional to \(z,z^2\), or \(z^3\), and in the last case \(d_f=1,d_g=2\).

When \(D\) is proportional to \(Q\), take a real quadratic form \(H\) so \(t=H/Q\). Then \(t\) has pole orders equal to those of \(Q\), making \(d_f\le2\) and \(d_g\le3\) by (18). Therefore \(P=Q^2F(H/Q)\) is a homogeneous quadratic in \(Q,H\) and \(v=Q^3G(H/Q)\) a homogeneous cubic in \(Q,H\). By (1) they satisfy (8); this is precisely Family V.

The remaining possibilities are the rank-two denominator of degree one, and the rank-one denominators of degree one or three. We show they all yield Family III, not further nonlinear auxiliary generators.

## 5. Exceptional denominators yield ordinary two-variable polynomials

**Rank two and one linear denominator.** Absorb constant factors and write \(Q=\ell m\) with distinct nonproportional real linear forms \(\ell,m\). If \(D\) is proportional to \(\ell\), write \(t=h/\ell\) with a real linear \(h\) not proportional to \(\ell\), by coprimality. Inequality (18) gives \(d_f\le2,d_g\le3\). Consequently
\[
v=m^3 V_3(\ell,h),\qquad P=m^2 V_2(\ell,h)
\tag{19}
\]
for homogeneous real binary polynomials \(V_3,V_2\). The identity \(P=\Delta v\) forces \(m\) to divide \(V_3(\ell,h)\): for any polynomial \(W\),
\[
\Delta(m^3 W)=6m|\nabla m|^2W+6m^2\nabla m\cdot\nabla W+m^3\Delta W.
\]
Divisibility of this expression by \(m^2\), and \(|\nabla m|^2>0\) for a nonzero real linear form, imply the claim by reducing the quotient modulo \(m\). If the three real linear forms \(\ell,h,m\) were independent, then a nonzero polynomial of \(\ell,h\) could not be divisible by \(m\), as is clear in any linear coordinates beginning with these three forms. But \(v\ne0\), so \(V_3(\ell,h)\ne0\), a contradiction. Thus \(\ell,h,m\) span at most a two-dimensional real covector space and (19) yields Family III. The argument is identical if the denominator is the other factor.

**Rank one and one linear denominator.** If \(Q=\sigma z^2\) and \(t=h/z\) is a ratio of real linear forms, then
\[
P=\sigma^2z^4 F(h/z),\qquad v=\sigma^3z^6 G(h/z)
\]
are polynomials depending only on \(z,h\). Hence Family III. The denominator \(z^2\) is proportional to \(Q\) and already yields Family V.

**Rank one and cubic denominator.** This is the only possibility in which the common generator could have a numerator of degree higher than two. We show directly that it still yields Family III. Choose a real orthonormal coordinate \(z\) in the rank-one direction, so \(Q=\sigma z^2\), \(\sigma\ne0\), and write \(x\in\mathbb R^{n-1}\) for the remaining coordinates. Absorb denominator constants in the generator and write
\[
t=\frac{H(x,z)}{z^3}
\]
where \(H\) is a real homogeneous cubic not divisible by \(z\). By Section 4, \(F\) is linear and \(G\) quadratic. Hence for real constants, absorbing powers of \(\sigma\),
\[
P=\alpha zH+\beta z^4,\qquad
v=c H^2+d z^3H+e z^6,\qquad c\ne0.
\tag{20}
\]
Here \(\alpha\ne0\) as \(F\) is nonconstant. Expand
\[
H(x,z)=h(x)+z k(x)+z^2 r(x)+\gamma z^3
\tag{21}
\]
where \(h\ne0\) is cubic, \(k\) quadratic, \(r\) linear and \(\gamma\) constant. The nonzero \(h\) follows from coprimality with \(z^3\). Evaluating the identity \(\Delta v=P\) at \(z=0\), the terms \(z^3H,z^6\) have vanishing Laplacian there while \(P\) also vanishes there. Therefore \(\Delta(H^2)|_{z=0}=0\), or
\[
h(\Delta_x h+2r)+|\nabla_x h|^2+k^2=0.
\tag{22}
\]
In particular, at every real zero of \(h\) both \(\nabla_x h\) and \(k\) vanish, because the sum of their real squares is zero.

We claim that a nonzero homogeneous real cubic all of whose real zeros have zero gradient is the cube of a real linear form. In two variables a nonzero binary cubic has a real linear factor (its degree is odd). A simple real linear factor would give a nonzero gradient on its zero line away from the origin, since all other factors are nonzero at a nonzero point of that line. Hence every real linear factor has multiplicity at least two. A binary cubic with this property has one real linear factor of multiplicity three: if a factor had multiplicity two only, the remaining factor of degree one would be real and simple. Scalars can be absorbed by taking a real cube root. The same conclusion is clear in one variable. For higher dimension restrict \(h\) to any real two-dimensional linear subspace; its zeros still have zero tangential gradient, so each nonzero restriction is a cube of a real linear form. Fix \(x_0\) with \(h(x_0)\ne0\) and set \(a=\sqrt[3]{h(x_0)}\ne0\). For any \(y\) independent of \(x_0\) the restriction on their span has the form \(h(sx_0+ty)=(as+b(y)t)^3\). Differentiating at \(s=1,t=0\) gives \(b(y)=Dh(x_0)[y]/(3a^2)\), a real linear functional of \(y\). Evaluating at \(s=0,t=1\) gives \(h(y)=b(y)^3\). This identity also holds when \(y\) is proportional to \(x_0\), by homogeneity and Euler's identity. Thus the claim holds in every dimension.

Applying it to (22), rotate within the \(x\)-coordinates so that \(h=\eta x_1^3\) with nonzero real \(\eta\). In dimension \(n-1=1\), all the further coefficients already depend only on \(x_1\), so the desired conclusion is immediate. Otherwise \(k\) vanishes on the hyperplane \(x_1=0\) by (22), and hence \(k=x_1 l\) for a real linear form \(l\). Substituting the explicit \(h\) into (22) gives
\[
15\eta^2x_1^4+2\eta x_1^3r+x_1^2l^2=0.
\tag{23}
\]
Divide this polynomial identity by \(x_1^2\) and restrict to \(x_1=0\). It follows that \(l\) vanishes on that hyperplane, hence \(l=\kappa x_1\). Inserting this into (23) and dividing by \(x_1^3\) shows
\[
(15\eta^2+\kappa^2)x_1+2\eta r=0.
\]
Thus \(r\) is proportional to \(x_1\). All four terms in (21) therefore depend only on \(x_1,z\). Equations (20) imply that \(v\) depends only on these two real linear coordinates, which is Family III.

This closes all exceptions to Family V.

## 6. Converse, examples and the heat-flow interpretation

We have proved that every sextic satisfying (2) belongs to one of Families I–V. Conversely each family satisfies (2), as follows.

* Family I has \(Q=0\).
* Family II has \(P=Q^2/[4(r+2)\sigma]\), \(Q=\Delta^2v\), so \(\nabla P\) is a scalar multiple of \(\nabla Q\) everywhere.
* In Family III, the Euclidean Laplacian preserves the algebra of polynomials in the two fixed real linear coordinates (its coefficients in those coordinates are constant), so all three gradients belong to their fixed two-dimensional covector span.
* In Family IV, (6) makes \(P=\Delta v\), \(Q=\Delta P\); differentiating (7) shows \(\nabla v\in\operatorname{span}(\nabla P,\nabla Q)\) at every point.
* In Family V, (8) gives \(P=\Delta v=S(Q,H)\) and \(Q=\Delta P\). The chain rule puts both \(\nabla v,\nabla P\) in the span of \(\nabla Q,\nabla H\) everywhere.

These converse arguments are pointwise, not only generic, so the classification includes rank drops and zero gradients. Families IV and V are literal constructive parameterizations: select the displayed real auxiliary data, form the coefficient arrays in (10) or (11), solve a finite affine-linear system by Gaussian elimination, and use (7) or (9). This produces only solutions and produces every solution by the necessity proof. No assertion that the auxiliary quadratic parameters are unique is made or needed.

As an example not depending on a fixed two-dimensional linear coordinate subspace, let \(x,y,z\) be three orthogonal coordinates, \(h_4=x^4-6x^2y^2+y^4\), and
\[
v=\frac{z^6}{360}+\frac12 z^2h_4.
\tag{24}
\]
Here \(h_4\) is harmonic in \(x,y\), and direct differentiation gives
\[
P=\frac{z^4}{12}+h_4,\qquad Q=z^2,\qquad
v=\frac12 QP-\frac7{180}Q^3 .
\]
Thus (24) belongs to Family IV and has rank two on an open set. It illustrates the quartic auxiliary pencil in that family; we make no priority claim for this example.

The homogeneous sextic initial datum evolves by the finite heat series
\[
u(x,t)=v(x)+tP(x)+\frac{t^2}{2}Q(x)+\frac{t^3}{6}\Delta Q .
\tag{25}
\]
Here \(\Delta Q\) is constant. At any fixed \(x\) and for \(t\) in any nontrivial interval, the span of \(\nabla_x u(x,t)\) is exactly the span of \(\nabla v(x),\nabla P(x),\nabla Q(x)\): evaluation at three distinct times is an invertible quadratic Vandermonde system for the vector coefficients (and the reverse inclusion is immediate). Therefore our classification is exactly the class of homogeneous real sextic heat flows whose spatial time-gradient span is always at most two. On the locus of rank exactly two, two of the three polynomials have independent gradients locally; by the local submersion theorem and the remaining gradient dependence, the third is locally a function of those two, so the common regular level fibers are isothermal at all times. In dimension three these fibers are curves, as in the historical motivation.

The classification is algebraic and exact in every real dimension \(n\ge2\), including reducible and rank-one quadratics, and all non-generic denominator cases. It answers the modern finite polynomial Problem 9.4 of the historical collection. It does not classify arbitrary analytic temperature functions, all possible isothermal flows of rank exactly two, or Zaremba's broader \(m=2\) equations.

## 7. Sources

* B. Riemann, *Commentatio mathematica, qua respondere tentatur quaestioni ab Illma Academia Parisiensi propositae* (1861), collected works, second edition (1892), pp. 391–404, [original text](https://www.maths.tcd.ie/pub/HistMath/People/Riemann/Paris/Paris.pdf).
* S. Zaremba, *Sur un problème concernant l'état calorifique d'un corps solide homogène indéfini*, doctoral thesis, Paris (1889).
* F. Alderliefste, *Forgotten open questions*, Hexagon 2612.07480v1 (December 2026), printed pp. 19–20, [Problem 9.4](https://hexagonmath.org/pdf/2612.07480v1#page=20). The finite sextic question is the collection's own formulation.
* J. Lüroth, *Beweis eines Satzes über rationale Curven*, Mathematische Annalen 9 (1876), 163–165. We use the classical one-variable Lüroth theorem over the real coefficient field after restriction to a dominant real projective line.

## 8. Audit and scope

The argument was independently reconstructed by three mathematical readers, including the real Lüroth reduction, complex pole-fiber case analysis, rank-one exceptional cubic, and pointwise converse. The source question is exactly Problem 9.4 in Alderliefste's collection, not the general 1861 heat-flow problem. The earlier complex harmonic-eikonal classification in this repository (December 29, 2026) addresses a distinct equation. Targeted current-literature and broad registry searches identified no exact prior sextic classification, which is not a claim of exhaustive priority.
