# Sharp stability of the nonpolar Petty projection-volume inequality in dimensions at least three

Blake Stone — January 2, 2027

## Abstract

We show that the normalized volume deficit of the projection body, as in Petty's recently resolved *nonpolar* conjecture, is quantitatively equivalent in every fixed dimension \(n\ge3\) to the least ordinary isoperimetric deficit over affine positions of the original convex body. The new ingredient is a shifted spherical sign test, using the variational norm representation from the OpenAI proof of the projection-volume inequality. Moving the test direction towards the gradient of the norm gives positive gradient energy that is not captured by the original fixed sign test. In dimension three the Funk transform loses half a derivative relative to the needed estimate; two reciprocal shifted tests close this loss. As a consequence, the optimal small-deficit logarithmic Banach–Mazur orders are \(\sqrt{\delta\log(1/\delta)}\) for \(n=3\) and \(\delta^{2/(n+1)}\) for \(n\ge4\). In a suitable affine position we also obtain squared radial \(H^1\) error \(O_n(\delta)\). The witnesses for the optimal orders are the known logarithmic and cap perturbations for the distinct polar inequality; we estimate their nonpolar deficit directly using ordinary surface area. Our global entry into the neighborhood of a ball uses the reported qualitative results of Chen–Feng–Li–Xi–Xu and OpenAI.

## 1. Statements

Write \(B=B_2^n\), \(\kappa_j=|B_2^j|\). For a convex body \(K\subset\mathbb R^n\) with interior, \(\Pi K\) denotes the projection body:
\[
 h_{\Pi K}(u)=|P_{u^\perp}K|_{n-1}\qquad(u\in S^{n-1}).
\]
Define
\[
 \delta(K)=
 \frac{|\Pi K|^{1/n}}
      {\kappa_{n-1}\kappa_n^{(2-n)/n}|K|^{(n-1)/n}}-1,\qquad
 \mathcal I(K)=\inf_{T\in SL(n)}
 \left(\frac{S(TK)}{n\kappa_n^{1/n}|K|^{(n-1)/n}}-1\right).
 \tag{1}
\]
Here \(S\) is ordinary surface area. Translations do not change either quantity. They are also invariant under arbitrary invertible affine changes, since \(\Pi(TK)=|\det T|T^{-t}\Pi K\) and uniform scalar factors cancel. The classical isoperimetric inequality gives \(\mathcal I\ge0\).

We use the following precise qualitative input, denoted [P]: the reported nonpolar Petty projection-volume inequality in dimension \(n\), with equality only for ellipsoids. For \(n=3\) this is Chen–Feng–Li–Xi–Xu, *Petty's conjectured projection inequality in dimension three*, MathSciDoc 2608.23001, Theorem 1.1. For \(n\ge4\) it is OpenAI, *Petty's projection-volume conjecture in dimensions at least four*, September 24, 2026, result family 088, Theorem 1.1. In particular, [P] says \(\delta(K)\ge0\), with equality exactly at ellipsoids. We do not reprove that global theorem.

**Theorem A (equivalence to affine isoperimetry).** Under [P], for every fixed \(n\ge3\) there exists a dimensional constant \(C_n<\infty\) such that every convex body with interior satisfies
\[
                  \delta(K)\le \mathcal I(K)\le C_n\delta(K).
 \tag{2}
\]
For all sufficiently small \(\delta(K)\) there is an affine image \(K'\) of volume \(\kappa_n\), with centroid zero, such that its radial function \(\rho\) satisfies
\[
                       \|\rho-1\|_{H^1(S^{n-1})}^2
                            \le C_n\delta(K).
 \tag{3}
\]
Thus an equal-volume ellipsoid also approximates \(K\) in relative symmetric difference with error at most \(C_n\sqrt{\delta(K)}\).

**Corollary (equivalence of the two Petty deficits).** Write the classical polar deficit in exactly the normalization of [S]:
\[
 \delta_{\rm pol}(K)=\frac{\kappa_n|(\Pi K)^\circ|^{-1/n}}
                         {\kappa_{n-1}|K|^{(n-1)/n}}-1.
\]
Then in each fixed dimension \(n\ge3\), under [P],
\[
 0\le\delta(K)\le\delta_{\rm pol}(K)\le\mathcal I(K)\le C_n\delta(K).
 \tag{3a}
\]
Indeed \(\Pi K\) is origin-symmetric, so Blaschke–Santaló gives
\(|\Pi K|\,|(\Pi K)^\circ|\le\kappa_n^2\), which yields the first comparison after taking \(n\)-th roots with the displayed normalizations. For the second, the polar radial formula and the negative-power mean inequality give
\[
 (\kappa_n/|(\Pi K)^\circ|)^{1/n}
       =(\mathbb E h_{\Pi K}^{-n})^{-1/n}\le \mathbb E h_{\Pi K}
       =\frac b2 S(K).
\]
Since \(b/2=\kappa_{n-1}/(n\kappa_n)\) this bounds \(1+\delta_{\rm pol}\) above by normalized perimeter, and affine invariance of the polar deficit permits the infimum in (1). The final comparison is Theorem A. In particular the two distinct Petty deficits are quantitatively equivalent up to dimensional constants, globally, and their order-wise stability estimates transfer in either direction.

Let
\[
 d(K)=\inf\{\log\lambda:\ \lambda\ge1,\ K-a\subset E
                     \subset\lambda(K-a),\
             E\text{ an origin-centered ellipsoid}\}.
 \tag{4}
\]
This is logarithmic Banach–Mazur distance to the ellipsoid family, with arbitrary translation.

**Theorem B (optimal scales).** Under [P], for \(0<\delta(K)<c_n\),
\[
 d(K)\le C_n
 \begin{cases}
       \sqrt{\delta(K)\log(1/\delta(K))},&n=3,\\
       \delta(K)^{2/(n+1)},&n\ge4.
 \end{cases}\tag{5}
\]
Both orders are optimal up to dimensional constants, even among origin-symmetric bodies. In dimension three the logarithm is necessary even for smooth strictly convex bodies of positive curvature. We make no claim of the exact best multiplicative constants.

The ratio in (1) concerns \(\Pi K\), not its polar. The earlier quantitative Petty projection inequality of Böröczky and the recent sharp radial stability theorem of Lin–Wu, arXiv:2612.43526v1, concern \((\Pi K)^\circ\). The January 1, 2027 manuscript [S] obtains the corresponding critical-logarithmic and higher-dimensional Banach–Mazur orders for that *polar* deficit. We reuse its examples in Section 9, but not its polar stability input for our upper bound. The new structural assertion is (2), from which (3) and (5) follow.

Throughout let \(\sigma\) be spherical probability, \(\mathbb E\) integration against it, \(p=n-1\), and \(b=\mathbb E|u_1|\). Thus \(n\kappa_n b/2=\kappa_{n-1}\). Norms on functions and fields below use \(\sigma\).

## 2. First upper bound and qualitative entry

Cauchy's projection formula gives
\[
 h_{\Pi K}(u)=\frac12\int_{S^{n-1}}|u\cdot v|\,dS_K(v),
 \qquad \mathbb E h_{\Pi K}=\frac b2 S(K).
 \tag{6}
\]
Urysohn's inequality is \(|C|^{1/n}\le\kappa_n^{1/n}\mathbb E h_C\). Indeed Minkowski averages of rotations approach the ball whose radius is the mean support, and Brunn–Minkowski bounds their volumes below by \(|C|\). Applying this to \(\Pi K\) and using (6) gives
\[
 1+\delta(K)\le \frac{S(K)}{n\kappa_n^{1/n}|K|^{(n-1)/n}}.
 \tag{7}
\]
Affine invariance and the infimum give the first inequality in (2).

Next suppose \(\delta(K_j)\to0\). Normalize the bodies by John ellipsoids to \(B\subset K_j\subset nB\); a subsequence converges in Hausdorff distance by compactness of support functions. Projection volumes and ordinary volumes are continuous on this compact family (for example from multiplicative inclusions for bodies containing a fixed ball). Thus the limit has zero deficit and is an ellipsoid by [P]. One additional fixed affine map, followed by volume normalization and translation, gives \(K_j'\to B\) with \(|K_j'|=\kappa_n\). Consequently every sufficiently small deficit admits an affine position arbitrarily close to \(B\) in Hausdorff distance. This conclusion uses just the qualitative [P], not a quantitative version.

In that position let
\[
 r=\left(\frac{|\Pi K|}{\kappa_n}\right)^{1/n},\qquad D=r^{-1}\Pi K,
 \qquad |D|=\kappa_n .
 \tag{8}
\]
If \(K\to B\), multiplicative inclusions imply \(D\to B\). Write
\[
       d\eta=\frac{dS_K}{n\kappa_n},\qquad
       d\zeta=\frac{dS_D}{n\kappa_n}.
\]
Surface-area measures are weakly continuous under Hausdorff convergence of convex bodies with interior, so both \(\eta,\zeta\to\sigma\) weakly as the initial closeness tends to zero. We shall regard these as finite measures on \(\mathbb R^n\) supported on the unit sphere.

For a finite measure \(\nu\) on vectors let \(\tau_\nu(M)=\int h_M(x)\,d\nu(x)\). Call it admissible if
\[
 \tau_\nu(M)\ge (|M|/\kappa_n)^{1/n}
       \quad\text{for every origin-symmetric convex body }M.
 \tag{9}
\]
Minkowski's first mixed-volume inequality shows that both \(\eta,\zeta\) are admissible, because \(\tau_\eta(M)=V(K[n-1],M)/\kappa_n\) and \(|K|=\kappa_n\), and similarly for \(D\). Together with Cauchy's formula, \(\tau_\zeta(D)=1\) gives the exact pairing identity (the one in [OAI, Section 6]):
\[
 \int\!\!\int |x\cdot y|\,d\eta(x)d\zeta(y)
     =\frac{2r}{n\kappa_n}=b(1+\delta(K)).
 \tag{10}
\]
The pairing and admissibility are invariant under the simultaneous replacements
\(\eta\mapsto A_\#\eta,\ \zeta\mapsto A^{-t}_\#\zeta\) for any determinant-one linear \(A\).

## 3. Variational representation, in a local degree-two position

The following construction is the \(k=1\) case of [OAI, Lemma 5.1 and Proposition 5.2]. It works in every \(n\ge3\); we recall it to make the extension in dimension three precise.

For a finite positive measure \(\nu\) with bounded spanning support, minimize \(J(g)=\mathbb E\log g\) among gauges \(g=g_L\) of origin-symmetric convex bodies \(L\) subject to \(\tau_\nu(L)=1\). There is a unique minimizer. To see existence, \(q(y)=\int|x\cdot y|d\nu(x)\) is a norm and every \(y\in L\) satisfies \(q(y)\le1\); this bounds the outer radius. For a gauge with maximum \(R\) on the sphere, its polar body has a point \(Re\), giving \(g(u)\ge R|u\cdot e|\), hence \(J(g)\ge\log R+\mathbb E\log|u_1|\). Comparison with a normalized ball bounds \(R\) along minimizing sequences, giving a common inner radius. Compactness of gauges and support functions now gives existence. For uniqueness, the radial function of a Minkowski interpolation is at least the interpolation of its two radial functions, and \(-\log\rho\) is strictly convex and decreasing on the positive ray. The objective is consequently convex along Minkowski interpolation and strictly so for distinct bodies; the normalization is affine along that interpolation.

Rescale the minimizing body to volume \(\kappa_n\), and let \(g\) be its gauge. Put \(s=\tau_\nu(L)\). Then
\[
 \mathbb E g^{-n}=1,\qquad
 \int\phi(x)\,d\nu(x)=s\mathbb E\phi(X_g(u)),\qquad
 X_g(u)=g(u)u+\nabla_Sg(u),
 \tag{11}
\]
for every even continuous positively one-homogeneous \(\phi\) on vectors. Indeed consider the Wulff perturbation \(W_t=\{y:y\cdot v\le h_L(v)+t\phi(v)\ \forall v\in S^{n-1}\}\). For small \(|t|\), its gauge is
\[
 g_t(u)=\max_{v\in S^{n-1}}\frac{u\cdot v}{h_L(v)+t\phi(v)}.
\]
At almost every \(u\) the gauge is differentiable; its active normalized supporting covector is then uniquely \(\nabla g(u)\), where \(\nabla\) is the Euclidean gradient of the homogeneous extension. Taking difference quotients of the maximum gives \(g_t'(u)|_0=-g(u)\phi(\nabla g(u))\). Quotients are bounded uniformly since the denominators stay positive. The support function of \(W_t\) is bounded above by the varied constraint, so for \(I=\int\phi\,d\nu\) the function
\(\log(s+tI)+\mathbb E\log g_t\) has a two-sided minimum at zero: it bounds from above the objective of the normalized \(W_t\), which in turn is at least the minimizing objective, with equality at zero. Differentiating gives \(I/s=\mathbb E\phi(\nabla g)\). Since \(\nabla g=X_g\) almost everywhere, this is (11). All logarithms and derivatives here are dominated by positive uniform ball bounds.

We shall also use joint continuity of this selection at full-rank measures with a common compact support bound. If \(\nu_j\to\nu\) weakly, with \(\nu\) spanning and support in a common compact set, then the norms \(q_j(y)=\int|x\cdot y|d\nu_j(x)\) converge uniformly on the unit sphere and have a uniform positive lower bound. Their mass-weighted lengths \(\int|x|d\nu_j\) are also bounded above and away from zero. The preceding inner and outer bounds therefore hold uniformly for their minimizing bodies. Every convergent subsequence has the same limit, by passing to the normalization and the minimizing inequality for each fixed competitor rescaled by \(\tau_{\nu_j}\), and using uniqueness. Thus the selected gauges converge uniformly, also after volume normalization. This applies jointly to the pushforwards \(\nu\mapsto A_\#\nu\) with \(A\) in a compact positive-definite neighborhood of the identity.

We need the following local version of the degree-two position of [OAI, Proposition 5.5]. Unlike its global matrix-degree argument, the local proof uses only a smooth calculation at spherical measure.

**Lemma 1.** If finite measures \(\eta_j\) supported on a common compact set converge weakly to \(\sigma\), there exist symmetric positive-definite matrices \(A_j\to I\) of determinant one for which the volume-normalized selected gauge \(g_{1,j}\) of \((A_j)_\#\eta_j\) has vanishing degree-two spherical harmonic:
\[
                        \mathbb E[g_{1,j}(u)u\otimes u]
                              =\frac{\mathbb E g_{1,j}}n I .
 \tag{12}
\]
If \(\zeta_j\to\sigma\) also, the gauge \(g_{2,j}\) selected for \((A_j^{-t})_\#\zeta_j\) tends uniformly to 1, as does \(g_{1,j}\).

*Proof.* At \(\nu=\sigma\) and \(A=I\), uniqueness and rotation symmetry make the normalized gauge identically 1. We compute the derivative of the moment in (12) for \(\nu=A_\#\sigma\), with \(A=I+H\), \(H\) small symmetric trace-free.

For a smooth positively curved support function \(g\) of a symmetric polar body, let \(Q_g=\nabla_S^2g+gI\) on the tangent space, \(x(u)=\nabla g(u)\) and \(w(u)=x(u)/|x(u)|\). When \(g\) is in a small \(C^{2,\alpha}\) neighborhood of 1 it defines a norm with \(Q_g>0\). The map \(w\) is a diffeomorphism: \(x(u)\) parametrizes the boundary of the strictly convex polar by outward normal, and radial projection from the origin is invertible there. Its spherical Jacobian is
\[
                  J_w(u)=\frac{g(u)\det Q_g(u)}{|x(u)|^n}.
\]
Here the support parametrization has tangent Jacobian \(\det Q_g\), and radial projection from an oriented area element multiplies area by \((x\cdot u)/|x|^n=g/|x|^n\). The weighted spherical density for the homogeneous functional \(\phi\mapsto\int\phi(Au)d\sigma(u)\) is
\(\det(A)^{-1}|A^{-1}w|^{-(n+1)}\): the angular change of variables contributes exponent \(-n\), and the vector length contributes one more inverse power. For instance the angular Jacobian follows by applying the linear change of variables to polar-coordinate volume and integrating the radius. Thus (11) is equivalent for this smooth \(g\) to
\[
 s\frac{|\nabla g(u)|^{n+1}}{g(u)\det Q_g(u)}
          =(\det A)^{-1}|A^{-1}w(u)|^{-(n+1)},
 \qquad \mathbb E g^{-n}=1 .                   \tag{13}
\]
We solve (13) locally in \(C^{2,\alpha}_{\rm even}\times\mathbb R\) for \((g,s)\), with \(0<\alpha<1\). The equation and all coefficient mappings are smooth into \(C^{0,\alpha}_{\rm even}\times\mathbb R\) near \((1,1,I)\). Its derivative in \((f,\dot s)\) at that point is
\[
                  ((1-\Delta_S)f+\dot s,\ -n\mathbb E f).
\]
This is an isomorphism: the mean of \(f\) is specified by the second component, its mean-zero elliptic equation has a unique solution with the usual Schauder estimate, and the first mean determines \(\dot s\). The implicit function theorem gives a smooth solution near \(A=I\), with \(g>0,Q_g>0,s>0\).

This solution is precisely the variational gauge. In fact (13) gives (11); testing with \(h_L\) uses \(h_L(\nabla g(u))=1\) to give \(s=\tau_\nu(L)\). Along a Minkowski segment to any competitor with the same \(\tau_\nu\), the derivative of the logarithmic gauge objective is \(-\mathbb E(h_M-h_L)(\nabla g)=0\) by (11). The convexity of the objective along the segment, proved above, makes this a minimizer, and uniqueness identifies it with the selection. The smooth solution already has the desired volume normalization.

For trace-free \(H\), differentiating the right side of (13) at \(I\) gives \((n+1)u^tHu\), since the base density is constant, its derivative in \(w\) vanishes, and the determinant derivative has zero trace. The mean constraint specifies \(\mathbb E f=0\); the degree-two eigenvalue of \(-\Delta_S\) is \(2n\). Consequently
\[
             f_H(u)=\frac{n+1}{2n+1}u^tHu .
\]
Define the symmetric trace-free matrix
\[
 \mathcal F_\eta(H)=
        \frac{\mathbb E[g_{\eta,I+H}(u)u\otimes u]}
             {\mathbb E g_{\eta,I+H}}-\frac1n I ,
 \tag{14}
\]
where \(g_{\eta,I+H}\) is the selected gauge for \((I+H)_\#\eta\). The derivative of \(\mathcal F_\sigma\) at zero is
\[
 \frac{2(n+1)}{n(n+2)(2n+1)}\,H.
\]
This follows from the fourth spherical moments
\(\mathbb E u_i u_j u_a u_b=(\delta_{ij}\delta_{ab}+
\delta_{ia}\delta_{jb}+\delta_{ib}\delta_{ja})/[n(n+2)]\).
It follows that \(\langle\mathcal F_\sigma(H),H\rangle>0\) on every sufficiently small sphere in the trace-free matrix space.

By joint continuity proved after (11), \(\mathcal F_{\eta_j}\to\mathcal F_\sigma\) uniformly on any such fixed closed matrix ball. Thus \(\mathcal F_{\eta_j}\) points strictly outward on its boundary for large \(j\). Brouwer's theorem applied to the map \(H\mapsto\operatorname{proj}(H-\mathcal F_{\eta_j}(H))\) onto that matrix ball produces a zero: at a boundary fixed point, the nearest-point inequality tested against the origin would give \(\langle \mathcal F_{\eta_j}(H),H\rangle\le0\), a contradiction; at an interior fixed point the field vanishes. Since the ball radius can tend to zero, roots can be chosen with \(H_j\to0\). Multiplying \(I+H_j\) by a positive scalar to make determinant one preserves the moment condition, because scaling the measure argument multiplies the unnormalized gauge by that scalar and merely rescales the normalization. Continuity then gives both assertions about the gauges. \(\square\)

In particular, if \(\eta,\zeta\) from Section 2 are initially sufficiently close to \(\sigma\), we can put them in contragredient coordinates using Lemma 1 so that \(g_1\) has zero degree-two term and both \(g_1,g_2\) are uniformly as close to 1 as required. Henceforth \(\eta,\zeta\) denote these transformed measures; they remain admissible and their pairing is unchanged.

## 4. Quantitative fixed-sign gap

Set \(F=g_1,\ G=g_2,\ s_i=\tau_{\nu_i}(L_i),\
a_1=s_1\mathbb EF,\ a_2=s_2\mathbb EG\), where \(\nu_1=\eta,\nu_2=\zeta\). Admissibility and volume normalization give \(s_i\ge1\). The negative moment normalization \(\mathbb E g_i^{-n}=1\) gives \(\mathbb E g_i\ge1\).

For even spherical functions let
\[
 C f(u)=b^{-1}\int|u\cdot v| f(v)d\sigma(v),\qquad
 P f(u)=\int_{v\perp u} f(v)d\sigma_{u^\perp}(v),
\]
normalized cosine and Funk transforms. They preserve means and are bounded self-adjoint on \(L^2\). We use the following fixed-sign identity from [OAI, Lemmas 3.2–3.3 and Proposition 3.4], specialized to \(k=1\). The identity and proof apply for all \(n\ge3\):
\[
 b^{-1}\mathbb E_{u,v}\bigl[\operatorname{sgn}(u\cdot v)
                  X_F(u)\cdot X_G(v)\bigr]
    =\left\langle F,\,[C+(2p+p^2)(C-P)]G\right\rangle .
 \tag{15}
\]
Indeed hemisphere integration by parts in each variable uses
\[
 \int\operatorname{sgn}(u\cdot v)\nabla_S f(v)\,d\sigma(v)
 =p\int\operatorname{sgn}(u\cdot v)f(v)v\,d\sigma(v)-pb\,u(P f)(u).
 \tag{16}
\]
The equator contribution has this coefficient because the density of \(u\cdot v\) at zero is \(pb/2\). For the double-gradient term the first equator term vanishes against the other tangential gradient, and a second use of (16) gives the \(p^2(C-P)\) factor. Lipschitz \(F,G\) are allowed by smooth approximation in \(H^1\).

On spherical harmonics of even degree \(l=2j\), these transforms have multipliers
\[
 P_{2j}=(-1)^j\frac{1\cdot3\cdots(2j-1)}{p(p+2)\cdots(p+2j-2)},
 \qquad
 C_l=\frac{pP_l}{p-\lambda_l},\qquad \lambda_l=l(l+n-2).
 \tag{17}
\]
The first formula is the classical Funk multiplier (also [OAI, Lemma 3.3]); the second follows by integrating the spherical Laplacian of \(|u\cdot v|\), whose equator derivative jump contributes \(pbP\). Thus the multiplier of the operator in (15) is \(C_l[1+(n+1)\lambda_l]\). For even \(l\ge4\) its absolute value is at most
\[
                  c_n=\frac{1+4(n+1)(n+2)}{(n+1)(n+3)}.
\]
For completeness, \(|C_{l+2}/C_l|=(l-1)/(l+p+2)\) and
\((l+p+2)\lambda_l-(l-1)\lambda_{l+2}=(p-1)l^2+(p^2-1)l+2(p+1)>0\); these imply the absolute multipliers decrease past \(l=4\). Since (12) eliminates the first factor's degree two, writing \(Q\) for projection onto the even degrees at least four gives
\[
 b^{-1}\mathbb E \bigl[\operatorname{sgn}(u\cdot v)
                  X_F\cdot X_G\bigr]
      \ge (\mathbb EF)(\mathbb EG)-c_n\|QF\|_2\|QG\|_2 .
 \tag{18}
\]
Notice that \(c_n<n+1\) for every \(n\ge3\), including \(c_3=27/8<4\). This strict local margin is sufficient here; no global strict norm estimate from [OAI, Theorem 4.1] is needed.

If \(g=1+f\) is uniformly close to 1 and \(\mathbb E g^{-n}=1\), Taylor expansion, with remainder at most \(C_n\|f\|_\infty\mathbb E f^2\), gives
\[
     (\mathbb Eg)^2-1=(n+1+O_n(\|f\|_\infty))\,\mathbb E f^2 .
 \tag{19}
\]
Indeed expanding \(g^{-n}\) first gives \(\mathbb E f=(n+1)\mathbb E f^2/2+O_n(\|f\|_\infty\mathbb E f^2)\), and squaring the mean yields (19). From the strict margin \(c_n<n+1\) and \(Q1=0\), choose \(\gamma_n>0\) and a sufficiently small fixed neighborhood of 1 such that
\[
 c_n\|Qg\|_2^2\le(1-\gamma_n)[(\mathbb Eg)^2-1].
 \tag{20}
\]
Both selected gauges can be in that neighborhood by Section 3.

Apply (11) successively in both variables of (10), with the even homogeneous absolute-value pairing. The inequality \(|a|\ge\operatorname{sgn}(u\cdot v)a\) and (18)–(20) give
\[
 1+\delta\ge a_1a_2-(1-\gamma_n)
                    \sqrt{(a_1^2-1)(a_2^2-1)}
           \ge 1+\gamma_n(a_1a_2-1).
 \tag{21}
\]
For the last step use \(a_i\ge1\) and
\((a_1a_2-1)^2-(a_1^2-1)(a_2^2-1)=(a_1-a_2)^2\ge0\).
We have also used \(s_i\ge1\) in the square-root error. In particular
\[
           1\le a_i,s_i,\mathbb E g_i\le1+C_n\delta,\qquad
           \|g_i-1\|_2^2\le C_n\delta .
 \tag{22}
\]
We next recover *gradient* energy in addition to (22). This is the main new step.

## 5. Shifted sign tests: uniform control of angular composition

Let \(g\) be a norm whose restriction to the sphere stays in a fixed positive compact interval and has a fixed upper bound. The corresponding ambient Lipschitz constant is bounded by its maximum on the sphere. In particular \(|\nabla_Sg|\) is bounded almost everywhere. Put
\[
  L_t(x)=(1-t)|x|^2/2+t g(x)^2/2,\qquad
  w_t(u)=\frac{\nabla L_t(u)}{|\nabla L_t(u)|},
       \qquad 0\le t\le\tfrac12 .
 \tag{23}
\]
Use the common full-measure set of differentiability directions of \(g\); arbitrary values on its complement do not affect any integral. The maps \(w_t\) are measurable there. Each \(L_t\) is \((1-t)\)-strongly convex and two-homogeneous. Its gradient is one-homogeneous at differentiability points; its radial component on the sphere is \(1-t+t g^2\), bounded above and away from zero, so the normalized gradient is well defined.

There is a uniform bound for every Borel \(\Phi\):
\[
                      \|\Phi(w_t(\cdot))\|_2\le C\|\Phi\|_2 .
 \tag{24}
\]
To prove it, let \(u,v\) be differentiability points and
\(a=|\nabla L_t(u)|/|\nabla L_t(v)|\). Strong monotonicity of the gradient, applied to \(u,av\), gives
\[
 |u-av|\le\frac{|\nabla L_t(u)|}{1-t}|w_t(u)-w_t(v)|.
\]
Since \(||u|-|av||=|1-a|\le|u-av|\), this implies
\(|u-v|\le C|w_t(u)-w_t(v)|\). Thus \(w_t\) is injective on the differentiability set and its inverse on its image is uniformly Lipschitz. The elementary Lipschitz bound on \((n-1)\)-dimensional Hausdorff measure then gives the measure domination \(\sigma(w_t^{-1}(E))\le C\sigma(E)\) for Borel \(E\). One may choose the differentiability set Borel, and its Borel injection has a Borel image by Lusin–Souslin; the same bound also follows using outer Hausdorff measures. This proves (24), including for \(L^2\) representatives. Constants depend only on dimension and the indicated uniform norm bounds.

The derivative of the path (23) is controlled by the *tangential* gradient:
\[
            |\partial_t w_t(u)|\le C |\nabla_Sg(u)|,\qquad
            |w_t(u)-u|\le C|\nabla_Sg(u)|.
 \tag{25}
\]
Indeed \(\nabla L_t(u)=a_t u+t g\nabla_Sg\) with \(a_t=1-t+t g^2\). Divide by \(a_t>0\) before normalizing. The derivative of \(t g/a_t\) is \(g/a_t^2\), uniformly bounded, which proves (25). Finally at \(t=1/2\), there is a strictly positive constant \(c\) such that
\[
                        X_g(u)\cdot w_{1/2}(u)
                           \ge g(u)+c|\nabla_Sg(u)|^2 . \tag{26}
\]
In fact \(w_{1/2}=(u+\lambda \nabla_Sg/g)/\sqrt{1+\lambda^2 z^2}\), where \(z=|\nabla_Sg|/g\) and \(\lambda=g^2/(1+g^2)\) is bounded strictly between zero and one. The left side divided by \(g\) is \((1+\lambda z^2)/\sqrt{1+\lambda^2 z^2}\). The denominator is at most \(1+\lambda^2z^2/2\); the difference between numerator and denominator is therefore at least \(\lambda(1-\lambda/2)z^2\). The uniform bounds on \(g,z,\lambda\) give (26).

A consequence of (24)–(25) for every \(H\in H^1(S^{n-1})\) is
\[
       \left|\mathbb E[H(w_t(u))-H(u)]\right|
                 \le C\|\nabla_Sg\|_2\|\nabla_SH\|_2 .
 \tag{27}
\]
For smooth \(H\), integrate its derivative along \(w_s\) between 0 and \(t\), apply Cauchy–Schwarz and (24). For general \(H\), approximate in \(H^1\); both endpoint compositions converge in \(L^2\) by (24), and the inequality passes to the limit. Thus no differentiability of \(w_t\) in \(u\), or continuity of the gradient of \(g\), has been presumed.

## 6. Gradient coercivity, including the dimension-three bootstrap

For an even Lipschitz function \(G\) define the vector field
\[
                       Z_G(w)=\int\operatorname{sgn}(w\cdot v)
                                      X_G(v)d\sigma(v).
\]
The one-step integration by parts (16) gives, for all \(w\),
\[
 Z_G(w)=(1+p)\int \operatorname{sgn}(w\cdot v)G(v)v\,d\sigma(v)
                          -pb\,w(PG)(w).
 \tag{28}
\]
The formula extends from smooth functions by approximating a Lipschitz \(G\) uniformly and in \(H^1\). The first vector integral has tangential component \(b\nabla_S(CG)(w)\) and radial component \(b(C G)(w)w\); differentiating the bounded cosine kernel is justified by dominated convergence off its equator. Consequently
\[
 w\cdot Z_G(w)=b[(1+p)C-pP]G(w),\qquad
 Z_{\mathrm{const}\,1}(w)=b w .
 \tag{29}
\]
Put \(G_0=G-\mathbb E G\), \(\widetilde Z=Z_{G_0}\), and \(H(w)=w\cdot\widetilde Z(w)\). The field satisfies
\[
       \|\widetilde Z\|_2\le C_n\|G_0\|_2,\qquad \mathbb EH=0.
 \tag{30}
\]
This follows from (28) and the bounded integral kernel for the vector integral, and the \(L^2\) Funk bound. For its scalar component there are precise derivative estimates:
\[
 \|\nabla_SH\|_2\le C_n
 \begin{cases}
      \|G_0\|_2,&n\ge4,\\
      \|G_0\|_2^{1/2}\|\nabla_SG\|_2^{1/2},&n=3 .
 \end{cases}                                      \tag{31}
\]
For the cosine component this follows from differentiating its Lipschitz kernel, which gives a bounded \(L^2\) derivative operator. For the Funk component, (17) implies \(|P_{2j}|\le1/(2j+1)\) when \(p\ge3\), by comparing its denominator to \(3\cdot5\cdots(2j+1)\); hence it maps \(L^2\) into \(H^1\). When \(p=2\), \(|P_{2j}|=4^{-j}\binom{2j}{j}\), whose square is at most \(1/(j+1)\). This last bound follows by induction from the ratio \((2j+1)/(2j+2)\). It maps \(H^{1/2}\) into \(H^1\). Spectral Cauchy–Schwarz gives \(\|G_0\|_{H^{1/2}}\le\|G_0\|_2^{1/2}\|G_0\|_{H^1}^{1/2}\), and the mean-zero Poincaré inequality bounds the latter \(H^1\) norm by \(C\|\nabla_SG\|_2\). This proves (31); the cosine bound in dimension three is absorbed by the same expression using Poincaré. Here the even spherical harmonic decompositions are legitimate for the Lipschitz gauges selected above.

Now use the directions \(w=w_{1/2}(u)\) of (23) for \(g=F\). With
\[
                  U=\|\nabla_SF\|_2,\qquad V=\|\nabla_SG\|_2
\]
the absolute pairing permits the new test
\[
 \begin{split}
  \mathbb E|X_F(u)\cdot X_G(v)|
    &\ge \mathbb E[\operatorname{sgn}(w(u)\cdot v)X_F(u)\cdot X_G(v)]\\
    &=b(\mathbb E G)\mathbb E[X_F(u)\cdot w(u)]
                                  +\mathbb E[X_F(u)\cdot\widetilde Z(w(u))].
 \end{split}                                             \tag{32}
\]
The first term is at least \(b(\mathbb EG)(\mathbb EF+cU^2)\) by (26). To bound the second term, decompose its integrand exactly as
\[
 \begin{split}
  X_F(u)\cdot\widetilde Z(w)
       &=(F(u)-1)u\cdot\widetilde Z(w)
         +\nabla_SF(u)\cdot\widetilde Z(w)\\
       &\quad +(u-w)\cdot\widetilde Z(w)+H(w).
 \end{split}
\]
The first three integrated terms have absolute value at most
\(C\{\|F-1\|_2+U\}\|G_0\|_2\) by (24), (25), and (30). The last term, since \(\mathbb EH(u)=0\), has absolute value at most \(C U\|\nabla_SH\|_2\) by (27). Combining (22) and (31), we get
\[
 \left|\mathbb E[X_F\cdot\widetilde Z(w)]\right|
   \le C_n(\delta+\sqrt\delta\,U)
       +\begin{cases}
              0,&n\ge4,\\
              C_n U\delta^{1/4} V^{1/2},&n=3 .
         \end{cases}                                    \tag{33}
\]
The same fixed dimensional norm bounds apply to both gauges since they belong to the local neighborhood of 1. In particular none of the constants depend on their curvatures or smoothness.

The left side of (32) times \(s_1s_2\) is exactly \(b(1+\delta)\), by (10) and (11). The constant term on its right times \(s_1s_2\) is \(b a_1a_2\ge b\); the positive gradient term has a fixed positive coefficient (all factors are bounded above and below by (22)). Thus
\[
 U^2\le C_n(\delta+\sqrt\delta\,U)
            +\begin{cases}0,&n\ge4,\\ C_n U\delta^{1/4}V^{1/2},&n=3.\end{cases}
 \tag{34}
\]
We may interchange \(F,G\) in the shifted test. The degree-two condition was used only for (22), already available for both. This gives the reciprocal inequality with \(U,V\) interchanged. For \(n\ge4\), completing squares in (34) suffices. For \(n=3\), let \(M=\max(U,V)\). The two estimates imply
\[
                 M^2\le C(\delta+\sqrt\delta\,M+\delta^{1/4}M^{3/2}).
\]
For positive \(\delta\), setting \(x=M/\sqrt\delta\) yields \(x^2\le C(1+x+x^{3/2})\), hence a uniform bound on \(x\). The case \(\delta=0\) follows directly or from (19)–(21). We have proved in every \(n\ge3\) that
\[
                    \|\nabla_SF\|_2^2+\|\nabla_SG\|_2^2
                                  \le C_n\delta .
 \tag{35}
\]
This is why the reciprocal shifted tests recover the critical dimension, despite the half-derivative Funk loss there.

## 7. From the shifted test to affine perimeter and radial energy

Apply (11) to \(\phi(x)=|x|\), for the first transformed measure. Since \(F\) stays bounded away from zero,
\[
 \int |x|d\eta(x)=s_1\mathbb E\sqrt{F^2+|\nabla_S F|^2}
       \le s_1\mathbb EF+
                   \frac{s_1}{2}\mathbb E\frac{|\nabla_S F|^2}{F}
       \le1+C_n\delta .                                   \tag{36}
\]
Here the first term is \(a_1\), controlled by (22), and the gradient by (35).
Recall that this measure is \(A_\#(dS_K/(n\kappa_n))\) with \(A=A^t>0,\det A=1\). Its integral against the support function of \(M\) is \(V(K[n-1],A^tM)/\kappa_n=V((A^{-t}K)[n-1],M)/\kappa_n\). In particular (36) says that \(|A^{-t}K|=\kappa_n\) and
\[
                          \frac{S(A^{-t}K)}{n\kappa_n}-1
                                      \le C_n\delta .
 \tag{37}
\]
This yields the second inequality of (2) for small deficits.

For all other deficits, John normalization \(B\subset K\subset nB\) bounds the normalized perimeter above by a dimensional constant: surface area is monotone under convex inclusion, as is immediate from (6) and projected-volume monotonicity. Thus \(\mathcal I(K)\le C_n'\) for all \(K\), and if \(\delta\ge\delta_{0,n}>0\) this is at most \(C_n'\delta/\delta_{0,n}\). Together with (7), this completes (2).

We give the quantitative radial statement explicitly. For \(|K|=\kappa_n\) and \(S(K)/(n\kappa_n)\to1\), translate by its centroid. John ellipsoids \(E\subset K\subset nE\) have volume uniformly bounded above and away from zero. Their semiaxes are uniformly bounded above and away from zero: \(S(E)\le S(K)\) and \(S(E)\ge2\kappa_{n-1}\) times the product of its largest \(n-1\) semiaxes (surface area dominates twice any projected volume). Together with the volume lower bound this bounds the smallest semiaxis below and then the largest above. After centroid translation the bodies have bounded outer radii. Compactness and volume continuity give a full-dimensional limit along subsequences. Ordinary isoperimetric equality forces every such limit to be the unit ball centered at its centroid. Hence for the positions in (37) we have \(\|\rho-1\|_\infty\to0\).

Put \(f=\rho-1\) and \(\varepsilon=\|f\|_\infty\). The inclusion \((1-\varepsilon)B\subset K\subset(1+\varepsilon)B\) gives the corresponding polar inclusions. Its support function \(h=1/\rho\) has
\[
 |\nabla_Sh|^2\le (1-\varepsilon)^{-2}-(1+\varepsilon)^{-2}
\]
at differentiability points, because its exposed point is \(h(u)u+\nabla_Sh(u)\). Hence \(\|\nabla_S f\|_\infty\le C\sqrt\varepsilon\). The volume and centroid conditions read \(\mathbb E\rho^n=1\), \(\mathbb E[u\rho^{n+1}]=0\). Expanding the first and second gives
\(\mathbb E f=-(n-1)\mathbb E f^2/2+O_n(\varepsilon\mathbb E f^2)\) and
\(|\mathbb E u f|\le C_n\mathbb E f^2\). In particular the constant and degree-one harmonic parts of \(f\) have squared norm \(O_n(\varepsilon^2\|f\|_2^2)\).

For Lipschitz positive radial functions, the area formula for the graph \(u\mapsto\rho(u)u\) gives \(S(K)/(n\kappa_n)=\mathbb E[\rho^{n-1}\sqrt{1+|\nabla_S f|^2/\rho^2}]\); the parametrization is bi-Lipschitz since \(\rho\) is bounded below and is Lipschitz. Taylor expansion using the preceding uniform \(\sqrt\varepsilon\) derivative bound and the volume condition yields
\[
 \frac{S(K)}{n\kappa_n}-1
  =\frac12\bigl(\|\nabla_S f\|_2^2-(n-1)\|f\|_2^2\bigr)
       +O_n\!\left(\varepsilon(\|f\|_2^2+\|\nabla_S f\|_2^2)\right).
 \tag{38}
\]
The remainder bound follows directly from expanding the integer powers of \(\rho\) and the square root, with \(|\nabla_S f|^4\le C\varepsilon|\nabla_S f|^2\). On spherical degrees at least two the first positive eigenvalue of \(-\Delta_S\) is \(2n\), strictly above \(n-1\). The tiny degree-zero and degree-one components just estimated, together with the spectral expansion, imply that the bracket in (38) is at least \(c_n\|f\|_{H^1}^2\) when \(\varepsilon\) is small. Absorb the remainder. Equation (37) proves (3). Integrating the difference of the \(n\)-th powers of the two radial functions bounds \(|K\triangle B|/\kappa_n\le C_n\|f\|_2\le C_n\sqrt\delta\). All normalizations are affine, and undoing them gives the equal-volume ellipsoid assertion.

## 8. Sharp Banach–Mazur upper estimates

For completeness we give the passage from the radial energy to supremum norm, as in the earlier polar manuscript [S, Section 3]. If \(\varepsilon=\|f\|_\infty>0\), the spherical Lipschitz estimate \(\|\nabla_S f\|_\infty\le C\sqrt\varepsilon\) implies \(|f|\ge\varepsilon/2\), with constant sign, on a cap of radius \(c\sqrt\varepsilon\) about an extremal direction. Its measure is at least \(c_n\varepsilon^{(n-1)/2}\).

For \(n\ge4\) let \(m=n-1\ge3\). The Sobolev embedding \(H^1(S^m)\to L^{2m/(m-2)}\) and this cap give
\[
 \|f\|_{H^1}^2
      \ge c_n\|f\|_{2m/(m-2)}^2
      \ge c_n\varepsilon^2\bigl(\varepsilon^{m/2}\bigr)^{(m-2)/m}
      =c_n\varepsilon^{(n+1)/2}.
\]
Together with (3), \(\varepsilon\le C_n\delta^{2/(n+1)}\).

For \(n=3\) center spherical coordinates \((\theta,\varphi)\) at an extremal direction and let \(M(\theta)\) be the circular mean of \(f\). At \(\theta_0=c\sqrt\varepsilon\), the cap gives \(|M(\theta_0)|\ge\varepsilon/2\). Jensen on \(\theta\in[\pi/4,\pi/2]\) gives a \(\theta_1\) there with \(|M(\theta_1)|\le C\|f\|_2\). Then Cauchy–Schwarz with weight \(\sin\theta\) gives
\[
 |M(\theta_0)-M(\theta_1)|
  \le \left(\int_{\theta_0}^{\theta_1}|M'|^2\sin\theta\,d\theta\right)^{1/2}
       \left(\int_{\theta_0}^{\theta_1}\frac{d\theta}{\sin\theta}\right)^{1/2}
  \le C\|\nabla_Sf\|_2\sqrt{1+\log(1/\varepsilon)} .
\]
Thus (3) implies \(\varepsilon^2\le C\delta\log(C/\varepsilon)\); if \(\varepsilon\le\sqrt\delta\) the desired estimate is immediate, and otherwise replace the logarithm by \(\log C+\frac12\log(1/\delta)\). This gives the critical scale in (5). Finally (4) and the concentric ball sandwich imply \(d(K)\le\log((1+\varepsilon)/(1-\varepsilon))\le C\varepsilon\).

## 9. Matching examples and exact scope

The witness geometries in this section are not new: they are the cap cuts and logarithmic polar-support perturbation from [S, Sections 5–6], previously used for the polar Petty inequality. Böröczky, arXiv:1105.3251, the Example after Corollary 5, already gave the higher-dimensional power obstruction for the polar deficit by symmetric outward spikes. We give the short nonpolar verification using (7) and (38); no polar stability theorem is needed.

We first recall the separation device. Suppose radial functions \(\rho_j\) of bodies satisfy \(\|\rho_j-1\|_\infty=O(a_j)\) with \(a_j\downarrow0\); on a fixed nonempty open set \(\rho_j-1=o(a_j)\) uniformly, but at some direction \(|\rho_j-1|\ge c a_j\). Then \(d(K_j)\ge c' a_j\) for large \(j\). Otherwise (4) would supply translated ellipsoids \(b_j+T_jB\) within \(o(a_j)\) in Hausdorff distance. Indeed the two containments in (4) make that distance at most \((\lambda_j-1)\operatorname{diam}(K_j)\); the chosen translation center belongs to \(K_j\). Write \(T_j\) positive definite symmetric. The uniform support closeness and its odd/even parts give \(|b_j|+\|T_j-I\|=O(a_j)\). The exact equation \(|T_j^{-1}(\rho u-b_j)|=1\) then gives the uniform radial expansion
\[
              \rho_{b_j+T_jB}(u)-1
                    =b_j\cdot u+u^t(T_j-I)u+O(a_j^2).
\]
Hausdorff closeness gives uniform radial closeness \(o(a_j)\) because all bodies contain a common ball about zero, so additive support errors imply multiplicative containment and radial errors. A linear-plus-quadratic polynomial uniformly \(o(a_j)\) on the fixed open set is \(o(a_j)\) on the whole sphere: restriction is an injective linear map on this finite-dimensional space by real analyticity, and all norms on the space are equivalent. This contradicts the extremal direction, proving separation.

For \(n\ge4\), take the symmetric cap cut \(K_\epsilon=B\cap\{|x_n|\le1-\epsilon\}\). On two caps of angle \(O(\sqrt\epsilon)\) its radial deviation is at most \(\epsilon\) and its gradient at most \(C\sqrt\epsilon\), while away from them it equals 1. The pole deviation is \(-\epsilon\). Thus \(d(K_\epsilon)\ge c_n\epsilon\) and its squared radial \(H^1\) error is \(O_n(\epsilon^{(n+1)/2})\). Volume normalization multiplies by \(1+O_n(\epsilon^{(n+1)/2})\), preserving this order. In (38), or directly expanding the same area expression with the volume condition, we may bound the normalized perimeter deficit above by \(C_n\|\rho-1\|_{H^1}^2\), since the radial function and its gradient are uniformly close to 1 and 0 respectively. By (7),
\[
                  0<\delta(K_\epsilon)\le C_n\epsilon^{(n+1)/2}.
\]
Strict positivity uses [P] and the established separation. This gives the matching lower order in (5).

In dimension three fix a smooth cutoff \(\chi\) on \([0,2]\), equal to one on \([0,1/8]\), zero on \([1/4,2]\), with \(0\le\chi\le1\); let \(e=e_3\), \(t=1-u\cdot e\). For small \(r>0\) put
\[
 b_r(u)=c r^2\chi(t)\log\frac1{r^2+t},\qquad
 h_r(u)=1+b_r(u)+b_r(-u),\qquad \rho_r=1/h_r.
\]
Choose a fixed small \(c>0\). The core Hessian of \(r^2\log(1/(r^2+t))\) equals
\(r^2(r^2+t)^{-2}\nabla_St\otimes\nabla_St-
r^2(r^2+t)^{-1}\nabla_S^2t\). As \(|\nabla_St|^2\le2t,\|\nabla_S^2t\|\le1\), it is uniformly bounded. Cutoff derivative terms are \(O(r^2)\) on their fixed annulus. Thus choosing \(c\) small makes \(\nabla_S^2h_r+h_rI\ge\frac12 I\). The smooth even function \(h_r\) is a positive-curvature support function, and its polar \(K_r\) with radial function \(\rho_r\) is smooth, strictly convex and origin-symmetric.

The two cutoff caps are disjoint. The pole value of \(b_r\) is \(c r^2\log(1/r^2)\), its maximum, while it vanishes off the fixed cap. In spherical probability the variable \(t\) is uniform on \([0,2]\). Hence
\[
 \|b_r\|_2^2\le C r^4\int_0^{1/4}\log^2(1/t)\,dt\le C r^4,\quad
 \|\nabla_S b_r\|_2^2\le C r^4\left(1+\int_0^{1/4}
                                   \frac{t}{(r^2+t)^2}dt\right)
                        \le C r^4\log(1/r).
\]
The pointwise gradient is \(O(r)\). The reciprocal \(1/h_r\) preserves the squared \(H^1\) bound on the radial deviation; volume normalization by \(1+O(r^2)\) (use integrability of \(\log(1/t)\)) also preserves it. Equations (7), (38) give \(0<\delta(K_r)\le C r^4\log(1/r)\). The separation argument, applied to the unnormalized radial functions whose deviation vanishes on a fixed equatorial region, gives \(d(K_r)\ge c r^2\log(1/r)\). Monotonicity of \(x\log(1/x)\) for small \(x>0\) then proves the matching critical-log lower bound in (5). In particular \(d(K_r)/\sqrt{\delta(K_r)}\to\infty\). If a sequence of strictly decreasing positive deficits is desired, pass to a subsequence since the displayed upper bounds tend to zero.

## 10. References and attribution

[P3] Shibing Chen, Yibin Feng, Yuanyuan Li, Dongmeng Xi and Lei Xu, *Petty's conjectured projection inequality in dimension three*, 2026, MathSciDoc:2608.23001, Theorem 1.1. The authors' full manuscript is also accessible at https://www.researchgate.net/publication/411808818_PETTY%27S_CONJECTURED_PROJECTION_INEQUALITY_IN_DIMENSION_THREE ; the stated Theorem 1.1 was checked directly. The reported qualitative ellipsoid equality theorem is the dimension-three input [P].

[OAI] OpenAI, *Petty's projection-volume conjecture in dimensions at least four*, September 24, 2026, result family 088. Primary PDF: https://github.com/openai/math/blob/fd4aeeb2ee4fc729c18d98444fed42fd0529eeeb/preprints/Pettys-projection-volume-conjecture-in-dimensions-at-least-four-September-24-2026/paper.pdf . Theorem 1.1 is the qualitative input [P] for \(n\ge4\). The variational norm representation in Section 3 above adapts their Lemma 5.1 and Proposition 5.2 with \(k=1\); their Sections 3 and 6 provide the fixed-sign spherical transform and qualitative pairing framework. Our local degree-two normalization differs from their global rank-continuity fixed-point argument (Proposition 5.5), and makes it possible to work with first powers of gauges in all dimensions after qualitative entry to the neighborhood of a ball. The shifted sign test in Sections 5–6 is new here. The conclusions are conditional only on the precisely cited qualitative results, not on an unproved general regularity theorem for arbitrary surface measures.

[B] K. J. Böröczky, *Stronger versions of the Orlicz–Petty projection inequality*, J. Differential Geom. 95 (2013), 215–247, arXiv:1105.3251. This and [LW] concern the volume of the polar of the projection body, not the functional in (1).

[LW] Y. Lin and Y. Wu, *The sharp quantitative Petty projection inequality*, arXiv:2612.43526v1, December 27, 2026. The sharp radial \(H^1\) bound in their Theorem 1.2 and equal-volume ellipsoid symmetric-difference theorem 1.1 are for the polar projection-body functional and are not inputs to our upper bound.

[S] Blake Stone, *Optimal Banach–Mazur stability rates for the Petty projection inequality: the critical logarithm in dimension three*, January 1, 2027, https://github.com/blakestone-x/math/blob/6f19e0ed9855c1e614809e5ddafe28d2cdaff5b3/Geometry/Boroczky-LinWu-Petty-Stability-OptimalBanachMazurRates-CriticalLogarithmicDimension-20270101/paper.md . The convex cap estimate, critical embedding argument, separation lemma and witness constructions from that earlier polar manuscript are explicitly reused in Sections 8–9. Our contribution is the affine-perimeter equivalence (2) and its quantitative nonpolar consequences.

Saroglou–Zvavitch, *Iterations of the projection body operator and a remark on Petty's conjectured projection inequality*, J. Funct. Anal. 272 (2017), 613–630, Theorem 1.3, is a prior local minimum theorem under an \(L^\infty\) density condition on the surface-area measure after affine normalization; it is not an all-body small-deficit stability theorem.

Scope: arbitrary full-dimensional convex bodies, no initial smoothness or symmetry, all \(n\ge3\), with the explicitly reported global qualitative input. The proof does not rely on any nonsmooth PDE regularity: only the smooth family at uniform spherical measure uses an implicit-function theorem, and all nearby general measures are handled through weak continuity and topological degree. Sharpness is order-wise, not a calculation of exact optimal constants. The polar and nonpolar deficits are distinct, and neither the classical Petty projection inequality nor [OAI] by themselves state (2).


Research audit (January 2, 2027): two independent mathematical cold reconstructions plus director review, including the variational PDE, local degree-two normalization, inverse-Lipschitz composition, the reciprocal half-derivative bootstrap, perimeter comparison, exact normalized polar/nonpolar deficit chain, and sharp examples. The actual Chen–Feng–Li–Xi–Xu and OpenAI088 qualitative sources were checked, with no quantitative nonpolar equivalence or sharp estimate in those source statements. Fresh WRS14,045 and AIRR5,303 broad aliases found no exact match. The stated dependence on the qualitative theorem remains explicit.
