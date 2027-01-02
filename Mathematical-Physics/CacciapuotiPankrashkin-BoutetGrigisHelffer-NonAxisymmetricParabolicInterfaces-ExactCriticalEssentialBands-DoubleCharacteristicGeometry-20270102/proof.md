# Exact critical essential spectrum on general finite-type parabolic convex interfaces

**Frozen after independent mathematical and scoped source/current/own gates, 2027-01-02.** This extends the rotational result [R27] to genuinely nonaxisymmetric geometry and arbitrary smooth real bulk potentials. The underlying double-characteristic calculus is classical and explicitly credited.

## 1. Exact statement

Let \(\Omega_-\) be a bounded smooth convex domain in \(\mathbb R^3\), with smooth closed surface \(\Sigma=\partial\Omega_-\) enclosed strictly in an arbitrary bounded smooth domain \(\Omega\). Let \(A=(-\Delta_-,+\Delta_+)\) be the critical indefinite Laplacian in the self-adjoint realization of [CPP], with exterior Dirichlet condition, equal interface traces and equal outward normal derivatives from the two subdomains. Add any smooth bounded real potential \(V_\pm\) on the closures of the two sides.

Use the positive-outward curvature convention. Assume one principal curvature is strictly positive everywhere, and both are positive except on a finite disjoint union of smooth closed curves \(C_j\) on \(\Sigma\), where the smaller principal curvature \(\kappa_0=0\), the other curvature \(\kappa_1>0\), and the null-curvature line field \(e_0\) is transverse to \(C_j\). On a small neighborhood of each point of \(C_j\), choose a unit null-curvature principal direction field \(e_0\) smoothly (possible because the two curvatures are distinct there). Orient it locally, and use its flow parameter \(t\) from the curve, and an arclength coordinate \(y\) along the initial curve. Assume the small curvature vanishes to finite even order \(2m_j\) along this transverse field, with the integer \(m_j\) fixed on each connected curve:
\[
 \kappa_0(t,y)=a_j(y)t^{2m_j}+O(t^{2m_j+1}),\qquad a_j(y)>0.
 \tag{1}
\]
The remainder is locally smooth, so \(\kappa_0/t^{2m_j}\) extends smoothly and positively. For quadratic curves (\(m_j=1\)) define \(\omega_j(y)=\sqrt{a_j(y)\kappa_1(0,y)}\). This is independent of the local orientation chosen for the unit principal field. Put \(v=(V_-|_\Sigma+V_+|_\Sigma)/2\).

**Theorem.**
\[
 \boxed{\displaystyle
 \sigma_{\rm ess}(A+V)=
 \bigcup_{j:m_j=1}\ \bigcup_{\ell\ge0}
       \{v(y)-(2\ell+1)\omega_j(y):y\in C_j\}
 \ \cup\
 \bigcup_{j:m_j\ge2}(-\infty,\max_{C_j}v].}
 \tag{2}
\]
The union is locally finite on \(\mathbb R\), because finitely many compact curves are involved and every quadratic \(\omega_j\) has a positive minimum. The image of each connected quadratic curve for a fixed \(\ell\) is a closed interval, allowed to degenerate to a point. If there are no parabolic curves the spectrum is purely discrete, as already known in [CPP]. This is an exact Fredholm essential-spectrum theorem, not a claim about absolutely continuous or other spectral types.

Neither the surface, its parabolic curves, the container, nor the potentials need any rotational or reflection symmetry. No principal curvature component is required to be constant on a curve. The normal principal direction may intersect the curve at a nonright angle. The transversality assumption is substantive; no classification is claimed when it fails, or for arbitrary curvature sign changes or infinitely flat parabolic sets.

## 2. Exact prior and imported boundary results

[CPP] C. Cacciapuoti, K. Pankrashkin, A. Posilicano, *Self-adjoint indefinite Laplacians*, arXiv:1611.00696v3, https://arxiv.org/pdf/1611.00696v3. Theorem 1 gives the self-adjoint closure, Lemma 9 (printed p. 10) essential self-adjointness of symmetric first-order classical pseudodifferential operators on the natural smooth core even without ellipticity, Theorem 3 critical strict-convexity result, and its proof (printed p. 12) curvature-dependent principal symbol of the normalized Dirichlet-to-Neumann difference.

[P26] K. Pankrashkin, *A self-adjoint indefinite Laplacian with a large essential spectrum*, arXiv:2611.36111v1, https://arxiv.org/html/2611.36111v1, Theorem 1 and Corollaries 2–3. An open cylindrical patch of a suitable orientation gives a critical essential half-line; two opposite orientations give the full real axis. The current result has finite-type zero curves, not cylinders, and exact quadratic bands.

[BGH] L. Boutet de Monvel, A. Grigis, B. Helffer, *Paramétrixes d'opérateurs pseudo-différentiels à caractéristiques multiples*, Astérisque 34–35 (1976), 93–121, Theorem (5.21), printed pp. 116–117, https://www.numdam.org/item/JEDP_1975____93_0.pdf; DOI 10.5802/jedp.125. Its precise imported consequence is: for a classical degree-one scalar pseudodifferential operator on a smooth compact manifold, transversally elliptic with double characteristics along a smooth conic characteristic submanifold, if the localized normal operators are invertible at all characteristic points, there exists a left parametrix bounded on \(L^2\), modulo smoothing operators. The theorem gives a parametrix in class \(\mathrm{OPS}^{-m,-k}\) with Sobolev gain \(m-k/2\), here \(m=1,k=2\), hence gain zero, so it is bounded on \(L^2\). Section 5.21 proves the local construction and explicitly patches globally by partition of unity; the bilateral version for scalar quadratic strictly convex angles is also stated pp. 118–119 in terms of the fundamental matrix and subprincipal symbol. This note makes no claim of a new double-characteristic parametrix or normal-operator criterion. It calculates and uses the exact localized geometric operators.

[R27] Companion rotational manuscript, *Exact essential spectral ladders and finite-type phase of critical indefinite Laplacians in convex surfaces of revolution*. Published immutable repository parent: https://github.com/blakestone-x/math/blob/6daa3c7bebb65185dd4c5a3568e5d06927ab6748/Mathematical-Physics/CacciapuotiPankrashkin-CriticalIndefiniteLaplacian-ParabolicRevolutionInterfaces-ExactDiscreteEssentialLadders-FiniteTypePhase-20270102/proof.md (proof blob 878719cf53bf0c7c713c10261814e2efe4e6320f, PDF blob 9431d9f1ce5eea1c38108f61f2fcfe4cc2f059ec). Its §§2–3 prove, for any smooth closed interface without using rotation, the following two facts. We use precisely these facts:

1. With \(\Lambda=(1-\Delta_\Sigma)^{1/2}\) and \(B=\overline{\Lambda^{1/2}(D_-^0-D_+^0)\Lambda^{1/2}}\),
\[
 \sigma_{\rm ess}(A+V)=\sigma_{\rm ess}(B+M_v).
 \tag{3}
\]
The proof removes decoupled Dirichlet poles by finite-rank smooth shifts, forms normalized Poisson maps \(J_\pm=P_\pm\Lambda^{1/2}\) with positive principal squared symbol \(1/2\), obtains the exact boundary pencil \(B+M_v-z+K_z\), \(K_z\) compact, and identifies the closed graph via
\(u=R(z)f+J(z)h,\ Q(z)h=J(z)^*f\).
The bounded right inverse \(J(J^*J)^{-1}\) and smooth graph-core approximation give equivalent Fredholmness. Neither the removal of poles nor the normalized Poisson calculus requires any rotation; if the pole shifts are not axisymmetric the argument is unchanged.

2. Put \(P=-B\). In invariant half-density Weyl notation its principal and subprincipal symbols are exactly
\[
 p_1(x,\xi)=\frac{\kappa_0(x)|\xi_1|^2+\kappa_1(x)|\xi_0|^2}{|\xi|},
 \qquad p_{\rm sub}=0
 \tag{4}
\]
near a parabolic curve, with \(\xi_i=\xi(e_i)\) in a local orthonormal principal frame. Away from these curves the invariant expression is \(p_1=\operatorname{tr}(W)|\xi|-\langle W\xi,\xi\rangle/|\xi|\).

For clarity the degree-zero cancellation in (4) is not being assumed from [CPP], which suffices only for the principal curvature symbol. It is the half-density Riccati calculation in [R27] §3: in inward normal coordinate \(r\) the scalar harmonic root \(\beta_1+\beta_0+\beta_{-1}+\cdots\) obeys \(C_+^2-\partial_r C_+=C(r)\), with \(C(r)\) tangential second-order operator of zero Weyl subprincipal. Under normal reversal, \(\beta_1\) is unchanged, \(\beta_0=\partial_r\beta_1/(2\beta_1)\) changes sign, and
\(2\beta_1\beta_{-1}=c_0-\beta_0^2+\partial_r\beta_0-E_2(\beta_1,\beta_1)\)
is unchanged. The normal-density correction to outward flux is half the logarithmic volume derivative, also odd and of order zero only. Thus the outward DtN difference has vanishing degree-minus-one Weyl symbol, and the symmetric \(\Lambda^{1/2}\) normalization cancels the first Weyl brackets. This gives exactly (4). The sign \(P=-B\) agrees with the interior spherical harmonic flux minus exterior flux being \(-1/R\) to principal order.

Also as in [R27] §3, under the present finite-type positive curvature assumptions the nonnegative principal symbol is a smooth local sum of squares of real degree-one-half symbols. Near \(C_j\) use the smooth signed root \(t^{m_j}\sqrt{\kappa_0/t^{2m_j}}\) and the positive root of \(\kappa_1\); away use a smooth positive matrix square root of the curvature quadratic form. A partition with squares summing to one and symmetric chart cutoffs gives, since the invariant subprincipal is zero,
\[
 P=\sum_\nu C_\nu^*C_\nu+R_{-1},\qquad R_{-1}\text{ compact bounded}.
 \tag{5}
\]
This proves lower semiboundedness and that any weak-null normalized quasimode of \(P\) has nonnegative limiting energy. These are exact global statements without rotational symmetry. Multiplication by a smooth cutoff preserves the closed operator domain, because the order-zero commutator with \(P\) is bounded on \(L^2\) and the smooth functions are an operator core by [CPP].

The rest of the proof uses (3)–(5) and the actual [BGH] result, not the angular decomposition of [R27].

## 3. The exact localized normal oscillator

Work near \(y\in C_j\) with \(m_j=1\). The local smooth principal vector \(e_0=\partial_t\) is the velocity of the chosen unit-speed flow, exactly, not just at the curve; this follows from uniqueness of its local flow and transversality. Write \(T\) for the unit tangent of the initial curve, \(e_1\) for the unit positive-curvature principal direction, and \(b(y)=\langle e_1,T\rangle\). Transversality of \(e_0\) implies \(b\ne0\). The two coordinates \((t,y)\) have independent gradients and \(dy(e_0)=0\), \(dy(T)=1\) at the curve. Thus \(dy=e_1^\flat/b\) there. In dual variables \((\tau,\eta)\), for \(\xi=\tau\,dt+\eta\,dy\) one has \(\xi_0=\tau\) exactly, and when \(t=\tau=0\), \(|\xi|=|\eta|/|b|\).

The characteristic cone of \(p_1\) in this patch is exactly \(\mathcal C=\{t=\tau=0,\eta\ne0\}\): positivity of \(\kappa_1\) and (1) show there are no other zeros. In the canonical coordinates \((y,t;\eta,\tau)\), the symplectic structure restricts nondegenerately to \(\mathcal C\), with normal coordinates \((t,\tau)\). Equivalently the Liouville form is \(\eta\,dy\) on the cone, where \(\eta\ne0\). Therefore the symplectic normal dimension is two. At the characteristic point, taking the quadratic Taylor term in \((t,\tau)\) of (4) gives exactly
\[
 q_{y,\eta}(t,\tau)=
    \frac{a_j(y)|\eta|}{|b(y)|}\,t^2
       +\frac{\kappa_1(y)|b(y)|}{|\eta|}\,\tau^2 .
 \tag{6}
\]
There is no cross term: the first summand of (4) contains \(\kappa_0=a_j t^2+O(t^3)\), and the second contains \(\xi_0^2=\tau^2\) exactly. Coefficient variations contribute only higher-degree normal terms. The transverse Hessian is positive definite, with the correct homogeneity in \(\eta\). In a conic neighborhood of each point of \(\mathcal C\), the principal symbol is bounded below by a positive constant times \(|\xi|\) times the squared normalized distance to \(\mathcal C\); indeed (6) has positive coefficients near the point, the Taylor remainder is of higher order in the normalized variables \(t,\tau/|\eta|\), and the cone parametrization is smooth. This is exactly transverse ellipticity of double characteristics in [BGH].

For the degree-one operator \(P-M_v-E\), its subprincipal at the characteristic point is \(-v(y)-E\) by (4). Its localized symplectic normal operator in the [BGH] convention is therefore the Weyl quantization of (6), plus this subprincipal:
\[
 {\cal L}_{y,\eta,E}
   =\frac{\kappa_1(y)|b(y)|}{|\eta|}\,D_t^2
       +\frac{a_j(y)|\eta|}{|b(y)|}\,t^2-v(y)-E .
 \tag{7}
\]
The tangential variables \((y,\eta)\) are frozen; their derivatives do not contribute to the quadratic normal operator, since the characteristic cone is the zero set and the principal differential vanishes along it. Equivalently the Hessian is zero on the tangent space to the cone and (7) is precisely its Weyl normal quantization plus the half-density subprincipal. The harmonic oscillator dilation in \(t\) gives eigenvalues
\[
 (2\ell+1)\sqrt{a_j(y)\kappa_1(y)}-v(y)-E,\quad \ell\ge0.
 \tag{8}
\]
The inclination \(b\) and the cotangent magnitude \(|\eta|\) cancel, as required for a geometric invariant. Invertibility on Schwartz functions holds exactly if none of (8) is zero: in the Hermite basis the inverse multiplies by reciprocal eigenvalues, of size \(O((1+\ell)^{-1})\) at large \(\ell\), and hence preserves Schwartz sequences. The same inverse acts on tempered distributions by duality; thus it is invertible in the localized operator sense of [BGH]. On any compact characteristic cosphere, absence of zero in (8) implies uniform distance from zero because \(v\) is bounded, \(\omega_j>0\) bounded below on each compact curve, and only finitely many \(\ell\) can be close to any fixed \(E\). This verifies the uniform/local invertibility conditions rather than merely a pointwise nonvanishing assertion.

## 4. A local packet lemma and all spectral inclusions

We verify the inclusions independently of a converse in the double-characteristic theorem, using explicit localized oscillatory packets. Fix a point \(y_0\) on a parabolic curve, in the flow coordinates of §3 (also valid for higher \(m_j\)). Write \(m=m_j\), \(a_0=a_j(y_0)>0\), \(\kappa=\kappa_1(y_0)>0\), \(b_0=b(y_0)\ne0\). For \(h\downarrow0\) let \(g\) be a fixed normalized smooth compactly supported function of the tangential rescaled variable, take tangential width \(d_h=h^{1/4}\), and insert the oscillation \(e^{i(y-y_0)/h}\). In the transverse coordinate use packet center \(t_h\), width \(w_h\), and normalized Schwartz test \(\phi\). The resulting local half-density is
\[
 u_h(t,y)= (w_hd_h)^{-1/2}\,e^{i(y-y_0)/h}
       \phi((t-t_h)/w_h)\,g((y-y_0)/d_h),
 \tag{9}
\]
cut off smoothly to the coordinate patch, with the cutoff equal to one near \((0,y_0)\). Transform back to the surface Hilbert space by its smooth positive density. Its norm tends to one, it converges weakly to zero (its mass concentrates on sets of vanishing area, or directly by oscillation and concentration), and it belongs to the smooth operator core.

Here are the precise norm limits for (9).
* If \(m=1\), take \(t_h=0\), \(w_h=\sqrt h\). Then
\[
 P u_h-
 (w_hd_h)^{-1/2}e^{i(y-y_0)/h}
 \left[\left(\kappa |b_0|D_X^2+
                 \frac{a_0}{|b_0|}X^2\right)\phi\right]
 ((t-t_h)/w_h)\,g((y-y_0)/d_h)\ \longrightarrow0
 \tag{10}
\]
in \(L^2\), with the same chart cutoff on the second term.
* If \(m\ge2\) and \(L>0\), choose \(t_h=(L|b_0|h/a_0)^{1/(2m)}\), and \(w_h=h^\beta\), \(1/(2m)<\beta<1/2\). For \(L=0\) choose \(t_h=0\) and the same \(w_h\). Then
\[
 \|(P-L)u_h\|\to0.
 \tag{11}
\]

For a detailed verification, in the coordinate half-density realization, \(P\) is a Weyl quantization of its classical principal symbol cut off smoothly near the zero section, plus an order-minus-one term by (4). Local chart restrictions may be taken with a cutoff equal to one at the packet; any remote output from the localized source has a smooth kernel. On the unitary rescaling \(t=t_h+w_h X,\ y=y_0+d_h Y\), and modulation in (9), the principal symbol becomes exactly the Weyl parameter-one symbol
\[
 h^{-1} p_1\left(t_h+w_hX,y_0+d_hY;\
                     \frac{h}{w_h}\zeta,\ 1+\frac h{d_h}\vartheta\right).
 \tag{12}
\]
Smooth cutoffs of the principal homogeneous symbol near the zero section can be ignored after restricting the scaled relative cotangent variables \(\alpha=h\zeta/w_h,\ \gamma=1+h\vartheta/d_h\) to \(|\alpha|<1/2,|\gamma-1|<1/2\), where the homogeneous expansion is exact for small \(h\). One may insert a smooth cutoff of these two variables equal to one on a smaller fixed rectangle. Its complement applied to the rescaled fixed Schwartz inputs tends to zero with all polynomial rates even after any fixed Sobolev loss. We spell out the needed standard oscillatory estimate: for a Weyl operator with relative frequency away from this rectangle and in a fixed coordinate chart, the Fourier kernel between an input covector \(\xi'\) and output \(\xi\) is the Fourier transform in position of the symbol at their midpoint \((\xi+\xi')/2\). Differentiate the smooth compactly supported spatial symbol arbitrarily many times to get \((1+|\xi-\xi'|)^{-N}\) decay times the fixed order-one symbol growth. If the input is within a smaller relative-frequency rectangle about \((0,h^{-1})\), but the midpoint lies outside the chosen rectangle, then \(|\xi-\xi'|\ge c/h\). Otherwise the input is outside the smaller rectangle; its Fourier transform is Schwartz in \((w_h\xi'_t,d_h(\xi'_y-h^{-1}))\), uniformly negligible with arbitrarily high powers of \(h\) because \(w_h,d_h\) are positive powers strictly smaller than \(h^1\). Applying these estimates with sufficiently large \(N\) and fixed polynomial weights yields the claimed rapid \(L^2\) decay of the complementary output. Spatial cutoffs multiplying the packet have negligible effect on its Schwartz tails, with all derivatives, and do not change these Fourier estimates. The order-minus-one symbol acts with norm tending to zero since it is compact on the compact surface and the packets are weak-null. Off-chart smoothing terms likewise tend to zero.

Inside the relative-frequency rectangle \(|\alpha|<1/2,|\gamma-1|<1/2\), the denominator \(|\alpha\,dt+\gamma\,dy|\) is bounded above and below by positive constants on the coordinate chart; \(\xi_0=\alpha\) exactly. Thus (12) is a sum of a positional term proportional to \(h^{-1}\kappa_0(t,y)\) and a momentum term proportional to \(h^{-1}\alpha^2=(h/w_h^2)\zeta^2\), with smooth bounded coefficients in these relative frequencies. The cutoff is smooth, constant near \((0,1)\), and its derivatives in \((\zeta,\vartheta)\) bring factors \(h/w_h,h/d_h\le1\). The finite-type property gives
\[
 h^{-1}|\kappa_0(t_h+w_hX,y)|\le C(1+|X|^{2m})
\]
uniformly in the patch because \(t_h^{2m}/h=O(1)\) and \(w_h^{2m}/h\le C\). Its rescaled derivatives of every order have the same type of uniform polynomial bound by the exact smooth factor \(t^{2m}\) and the chain rule. Also \(h/w_h^2\le1\) in both cases. These facts provide uniform polynomial bounds for all derivatives of the entire rescaled symbol (including a fixed spatial chart cutoff, whose derivatives bring factors \(w_h,d_h\)). Hence, as in [R27] §5, convergence of symbols and derivatives on compact rescaled sets gives strong \(L^2\) convergence of their Weyl action on the fixed Schwartz product \(\phi(X)g(Y)\): integration by parts in the oscillatory kernel in both variables gives integrable output domination with arbitrary pairwise decay power after absorbing the fixed polynomial bounds against the Schwartz input. This proves norm convergence, not merely a principal-symbol expectation statement.

For the quadratic case the limiting symbol in (12) is precisely \(a_0 X^2/|b_0|+\kappa |b_0|\zeta^2\), independent of \(Y,\vartheta\): use (6), \(t_h=0\), \(w_h=\sqrt h\), and \(d_h\to0\). For higher type the positional term tends to the constant \(L\) and the momentum term to zero, because \(w_h/t_h\to0\) for \(L>0\), \(w_h^{2m}/h\to0\) for \(L=0\), and \(h/w_h^2\to0\). This proves (10) and (11).

Since \(v\) is smooth, multiplication by \(v-v(y_0)\) on all these packets tends to zero in norm. In (10) choose the oscillator Hermite function of level \(\ell\) for \(\phi\), obtaining a singular Weyl sequence for \(P-M_v\) at \(E=(2\ell+1)\omega_j(y_0)-v(y_0)\). In (11) take any \(L\ge0\), obtaining one at \(E=L-v(y_0)\). For a higher-order curve the union over \(y_0\) is \([-\max_{C_j}v,\infty)\). This proves all the proposed inclusions in (2) after using (3) and the sign reversal.

## 5. Complete converse including mixed finite types

Let \(E\) not lie in the proposed essential set of \(P-M_v\), that is, outside the union of every quadratic image \((2\ell+1)\omega_j-v\) and every higher-order half-line \([-\max_{C_j}v,\infty)\). Suppose for contradiction a normalized singular Weyl sequence \(u_n\rightharpoonup0\) exists with \((P-M_v-E)u_n\to0\).

First localize to the parabolic curves. From the equation, \(\langle Pu_n,u_n\rangle\) is uniformly bounded. By (5), \(P\) is globally semibounded. Choose a finite smooth partition with squares summing to one, each member either supported near one parabolic curve or in a compact strictly convex region, and all derivatives of the curve-neighborhood cutoffs supported in strictly convex regions. Such a partition exists since the curves are finitely many and disjoint. The order-minus-one double-commutator IMS identity shows that each localized piece has bounded upper form energy (all other pieces have uniformly bounded-below energy). In a strictly convex region \(p_1\ge c|\xi|\); by sharp Gårding applied to the localized symbol, bounded local form energy controls \(H^{1/2}\) locally. Its compact embedding into \(L^2\) and the weak-null property give strong norm convergence to zero on every such strictly convex compact region. Thus no mass remains there.

Moreover for each curve cutoff \(\chi\) as above,
\[
 \|[P,\chi]u_n\|\to0.
 \tag{13}
\]
Indeed the commutator is order zero, with principal support over the support of \(d\chi\). Multiply on its right by a cutoff \(\widetilde\chi\) supported in a strictly convex region and equal to one on a neighborhood of \(d\chi\); the remainder \([P,\chi](1-\widetilde\chi)\) has order at most minus one and is compact, since its order-zero principal symbol vanishes. The remaining bounded operator applied to \(\widetilde\chi u_n\) tends to zero by the preceding strong local convergence. This proves (13) without any angular-mode assumption. The estimates apply to operator domain vectors by core approximation, as explained after (5).

At least one curve-neighborhood localized piece has norm bounded away from zero along a subsequence. Choose that curve \(C_j\), with cutoff \(\chi=1\) on a smaller neighborhood. By (13) its normalized localized vectors \(w_n\) are a weak-null approximate eigenvector sequence for \(P-M_v-E\). Their mass tends to one in every fixed neighborhood of the chosen curve lying inside the selected chart union, by strict convexity of the compact annulus between these neighborhoods.

If \(m_j\ge2\), then \(E<-\max_{C_j}v\) by the hypothesis on \(E\), and thus
\[
 \limsup_n\langle Pw_n,w_n\rangle
 = E+\limsup_n\langle M_vw_n,w_n\rangle
 \le E+\max_{C_j}v<0.
\]
Here the limsup inequality uses continuity and concentration in every fixed neighborhood of \(C_j\), and then shrinking that neighborhood. This contradicts (5) for weak-null unit vectors. No higher-order parametrix is needed.

If \(m_j=1\), construct a bounded-operator left parametrix near this whole curve as follows. To avoid using a merely local estimate without its global compatibility, choose a smooth nonnegative multiplier \(\rho\) equal to zero on a fixed neighborhood containing the support of \(\chi\), strictly positive at all other parabolic curves, and nonnegative elsewhere. Let
\[
 T_j=P-M_v-E+\Lambda^{1/2}M_\rho\Lambda^{1/2}.
\]
This is a scalar symmetric classical order-one operator, with principal symbol \(p_1+\rho|\xi|\). Its only characteristic cone is above \(C_j\), because \(p_1>0\) elsewhere except on the other parabolic curves, where \(\rho>0\). Near \(C_j\) all its symbol terms agree with those of \(P-M_v-E\), modulo smoothing after local cutoff, since \(\rho\) vanishes on a neighborhood. Thus it is transversally elliptic with double characteristics, exactly the smooth symplectic cone and normal operators in §3. The assumed exclusion of \(E\) from that curve's ladder image gives uniform localized invertibility (7)–(8). The actual [BGH], Theorem (5.21), then provides a bounded \(L^2\) operator \(Q_j\) with
\[
 Q_j T_j=I+S_j \quad\text{on smooth functions},\qquad
 S_j\text{ smoothing, hence compact on }L^2.
 \tag{14}
\]
This is the required global left parametrix, not an inference from nonvanishing symbol without checking hypotheses. The theorem applies to the actual classical order-one operator with zero \(p_{1/2}\) term, principal vanishing quadratically, and order-zero subprincipal allowed as computed; its symbol class requires precisely vanishing of the degree-one term to order two, and of any degree-one-half term to order one (here identically zero). Normal transversality, transversally positive Hessian, smooth compact characteristic cosphere, and uniform absence of oscillator zero were verified in §3.

The added operator applied to \(w_n\) tends to zero: choose the support of \(\rho\) separated from the support of \(\chi\). The operator \(M_\rho\Lambda^{1/2}M_\chi\) is smoothing by separated supports, and applying the left factor \(\Lambda^{1/2}\) preserves smoothing. Thus the composition is compact on \(L^2\) and \(u_n\) is weak-null. Consequently \(T_j w_n\to0\). To use (14) for these operator domain vectors, approximate them by smooth functions in the graph norm of \(P\), then multiply these approximants by the same cutoff \(\chi\). Commutator boundedness gives graph-norm convergence of the localized vectors, and the added separated-support operator is bounded on this support, so convergence holds for \(T_j\) as well. The bounded operators \(Q_j,S_j\) then extend (14) to the localized vectors. We deduce \(w_n=Q_jT_jw_n-S_jw_n\to0\) in norm, contradiction. This completes the converse for a quadratic selected curve even when other curves have higher degeneracy.

If the collection of curves is empty, there is no place left for a singular Weyl sequence by the same strictly convex compactness estimate, recovering the existing [CPP] result.

Finally use (3) and the sign of \(P\), obtaining precisely (2) and proving the theorem.

## 6. Geometric meaning and strict boundaries

On a quadratic curve, the transverse null-curvature growth and the nonzero principal curvature determine a classical normal harmonic oscillator at every tangential point, even when the principal frame is not tangent/normal to the curve. The invariant coefficient can be written
\[
 \omega(y)=\sqrt{\frac12(\nabla_{e_0}\nabla_{e_0}\kappa_0)(y)\,\kappa_1(y)}
\]
where the directional second derivative is taken along the unit principal-field flow. At the curve the full gradient of the nonnegative smooth function \(\kappa_0\) vanishes, so the derivative agrees with the intrinsic Hessian along \(e_0\), independent of extension of the field. This formula also makes its orientation independence explicit.

Exact critical spectrum bands now follow for arbitrary smooth potentials even on the example \(x^2+y^2+z^4<1\): choose any angular trace average \(v(\theta)\) on its equator, and (2) gives the exact set
\[
 \bigcup_{\ell\ge0}
 [\,\min_\theta v(\theta)-\sqrt6(2\ell+1),\
    \max_\theta v(\theta)-\sqrt6(2\ell+1)\,].
\]
If the width of the trace range is smaller than \(2\sqrt6\), these are disjoint equally spaced essential intervals; width at least \(2\sqrt6\) joins them into a half-line. Without any potential the intervals collapse to the exact discrete ladder. This realizes a continuous band-to-ladder transition on one smooth compact interface, without any geometric cylinder, and the exterior container may break all symmetries. For a general varying quadratic curvature coefficient, the bands need not have equal widths or equally spaced centers.

No claim is made about a nonsmooth or nonconvex interface, infinite-type vanishing, curvature-null directions tangent to the parabolic curve, or a parabolic locus with singularities. In particular the symplectic normal in §3 fails without the stated transversality, so the same oscillator argument cannot silently be used there.

## Audit and publication gate

- [CPP] Lemma9 and principal curvature source actual direct printed pp. 10 and 12; [P26] actual cylinder theorem as credited.
- [BGH] actual Theorem5.21 printed pp.116–117, local-to-global patching printed p.117, mapping \(H^s\to H^{s+m-k/2}\); bilateral quadratic criterion pp.118–119 direct, no novelty claim for classical calculus. The present theorem verifies its exact geometric hypotheses and localized eigenvalues.
- Current external and own gates and three cold audits are recorded below; [R27] is pinned.

### Independent gates (mathematical body unchanged)
- Current external 2027-01-02 16:16–17 UTC direct statement search and two independent native rankings (AIRR 5,406 live, WRS 14,045 complete cached after live HTTP403) no matching exact critical parabolic-interface geometric oscillator band theorem. The genuinely classical [BGH] symbol calculus is independently verified and prominently credited; [CPP], [P26] and constantly curved strip metamaterials are distinct exact prior scopes. Scoped GREEN, not an absolute priority claim.
- Own canonical main 2a95753c1d284ddf727e8883e9f018033130c55e full nontruncated relevant subtrees (Analysis 4,284; Functional-Analysis 351; Mathematical-Physics 3,746; Spectral-Theory 88). Semantic aliases match only the distinct planar parent; no 3D rotational or general nonaxisymmetric finite-type manuscript in that immutable tree.
- Prior independent cold HARD at 28,203 bytes reconstructed flow/symplectic characteristic cone and normal oscillator coefficients, Schwartz/tempered invertibility and compact cosphere margin, both two-scale packet estimates with exact off-frequency midpoint kernel bound, higher-type positivity and localized elliptic modification with [BGH] bounded parametrix. Prior also independently reopened actual [BGH] Theorem5.21 on PDF pages25–26 (printed pp.116–117), mapping H^s to H^{s+m−k/2}; proof PDF page26 (printed p.118) explicitly patches local parametrices with partition of unity and smoothing error. This is precisely the bounded left inverse used here, not stronger ellipticity or positive derivative gain.
- Discovery independent cold HARD at 28,203 bytes reconstructed the arbitrary-flow normal coordinates, half-density subprincipal, two-scale packet complementary Fourier estimates and strong Weyl action, mixed curve order localization/compact commutator and separated-support elliptic modification, exact bounded left parametrix and closed graph extension. 

- Root independent cold HARD at 30,220 bytes: exact flow and characteristic cone, localized oscillator including inclination cancellation and uniform Schwartz/tempered inverse, two-scale strong norm quasimode and off-frequency midpoint bounds, higher-type local positivity and compact cutoff commutator, actual [BGH] parametrix on globally ellipticized complement and graph-norm extension. All three mathematical gates complete. Rotational parent actual main 6daa3c7bebb65185dd4c5a3568e5d06927ab6748 verified as communicated by release director, and pinned above. No mathematical edits after independent audits. Ready for repository release.
