# Mixed-measure geometric large deviations in all dimensions and at every finite order

## 1. Source, notation and results

Malak Lafi and Artem Zvavitch, *Geometric Large-Deviation-Type Principles for Mixed Measures*, arXiv:2602.18927v3 and J. Geom. Anal. 36 (2026), 398, DOI 10.1007/s12220-026-02636-1, actual published https://link.springer.com/article/10.1007/s12220-026-02636-1 and preprint https://arxiv.org/pdf/2602.18927 , prove first-order geometric large deviations in every dimension and second-order large deviations in the plane. In their Theorems 5.2–5.3, with \(A,L\) of class \(C^2_+\), arbitrary convex \(B,C\) containing the origin, and \(\phi\) nondecreasing nonconstant convex, \(C^2\) away from zero, satisfying \(\log\phi'(t)/\phi(t)\to0\), they derive the second mixed measure formula and \(\log[-\mu(tA;B,C)]/\phi(tr(A,L))\to-1\) in dimension 2. Their Theorem 2.1, credited to [5, Theorem 2.7], gives a higher-dimensional three-body weighted mixed area representation, which we use rather than claim anew.

We establish the exact full-dimensional second variation identity and logarithmic large-deviation limit under the same assumptions, then an all-order extension for smooth directions and a broad regularity class of the radial exponent. Under Morse–Bott contact geometry we also obtain a sharp polynomial/Laplace prefactor at every order.

Let \(n\ge2\). All convex bodies here contain 0 in their interiors unless otherwise stated. Write \(h_K\) for the support function on \(S^{n-1}\), and, for a smooth positively curved body, set
\[
 Q_K=\nabla_S^2h_K+h_K I,\quad
 f_K=\det Q_K,\quad X_K=h_K u+\nabla_S h_K .
\]
Thus \(X_K(u)\) gives the boundary point of outer normal u, \(Q_K\) is positive definite, and \(f_K\) is the density of surface area measure. Denote by \(G(x)=\|x\|_L\) the gauge of a fixed \(L\), and put
\[
 \mu(dx)=c_0 e^{-\phi(G(x))}dx,\qquad
 q(u)=G(X_A(u)),\qquad r=r(A,L)=\min_u q(u)>0 ,
 \tag{1}
\]
with \(c_0>0\) fixed (usually chosen for total mass 1). The centered inradius \(r(A,L)=\sup\{s:sL\subset A\}\) equals this minimum by the radial definition of containment. Assume \(\phi:[0,\infty)\to\mathbb R\) is nondecreasing, nonconstant, convex and \(C^2\) on \((0,\infty)\). Its derivative is strictly positive and bounded below by a positive constant on a tail interval. We require
\[
 \lim_{s\to\infty}\frac{\log\phi'(s)}{\phi(s)}=0 .
 \tag{2}
\]
In particular \(\phi(s)\to\infty\) at least linearly; the lower initial interval is immaterial.

**Theorem A (full second variation, arbitrary directions).** If \(A,L\in C^2_+\) and \(B,C\) are arbitrary convex bodies with origin interior, write \(D_A=\operatorname{cof}Q_A\) (for n=2 this is 1), and \(w(x)=c_0e^{-\phi(G(x))}\). Then the second mixed measure, in the exact source normalization of mixed right derivatives, satisfies
\[
\begin{split}
 \mu(A;B,C)=\int_{S^{n-1}}&
 w(X_A)\big[h_Bh_C\,\operatorname{tr}D_A-
                   \langle D_A\nabla_S h_B,\nabla_S h_C\rangle\big]\\
 &+h_Bh_C f_A\,\nabla w(X_A)\cdot u\,du .
\end{split}
 \tag{3}
\]
The gradients of arbitrary support functions exist almost everywhere and are bounded. Under (2), in every n,
\[
 -\mu(tA;B,C)>0 \text{ eventually},\qquad
 \lim_{t\to\infty}\frac{\log[-\mu(tA;B,C)]}{\phi(tr)}=-1 .
 \tag{4}
\]
For n=2, (3) reduces to their Theorem 5.2, and (4) is precisely their Theorem 5.3. The new scope is all n, with no extra smoothness required of B,C.

**Theorem B (all finite orders).** Fix \(k\ge3\); assume \(A,L,B_1,\ldots,B_k\) are smooth with positive principal curvatures, and \(\phi\in C^{k-1}((0,\infty))\) in addition to the preceding conditions. Assume
\[
 \frac{\phi^{(j)}(s)}{\phi'(s)^j}\longrightarrow0,
 \qquad j=2,\ldots,k-1,
 \quad s\to\infty .
 \tag{5}
\]
Define \(\mu_k(tA;B_1,\ldots,B_k)\) as the k-fold mixed derivative at zero in the Minkowski parameters, extending the source's first and second orders (no factorial). Then
\[
 (-1)^{k-1}\mu_k(tA;B_1,\ldots,B_k)>0\text{ eventually},\qquad
 \lim_{t\to\infty}
 \frac{\log[(-1)^{k-1}\mu_k(tA;B_1,\ldots,B_k)]}{\phi(tr)}=-1 .
 \tag{6}
\]
In particular, for every power gauge density \(c_0e^{-\|x\|_L^\alpha}\), \(\alpha\ge1\), the assertion holds at every finite order, in every dimension, for these smooth bodies. For higher orders we do not claim arbitrary nonsmooth directions or arbitrary convex \(\phi\) without (5).

**Theorem C (sharp prefactor).** Suppose the minimum set \(\mathcal M=\{u:q(u)=r\}\) is a compact smooth embedded submanifold of \(S^{n-1}\) of dimension \(j\), without boundary, with positive definite normal Hessian \(H_\perp q\) (Morse–Bott minima). Assume \(q\) is smooth, and in addition \(\phi''/\phi'^2\to0\). Put \(a=n-1-j\), \(\lambda_t=t\phi'(tr)\), and
\[
 A_k(u)=h_{B_1}(u) f_A(u)
            \prod_{i=2}^k [\nabla G(X_A(u))\cdot X_{B_i}(u)]
 \tag{7}
\]
for the smooth all-order case. For order 2 with arbitrary B,C replace (7) by
\[
 A_2(u)=h_B(u)h_C(u) f_A(u)\,[\nabla G(X_A(u))\cdot u] .
 \tag{8}
\]
Then in these respective settings,
\[
 \begin{split}
 (-1)^{k-1}\mu_k(tA;B_1,\ldots,B_k)\sim&
 c_0\,t^{n-1}\phi'(tr)^{k-1}e^{-\phi(tr)}
       \left(\frac{2\pi}{\lambda_t}\right)^{a/2}\\
 &\cdot\int_{\mathcal M}
      \frac{A_k(u)}{\sqrt{\det H_\perp q(u)}}\,d{\rm vol}_{\mathcal M}(u).
 \end{split}
 \tag{9}
\]
The coefficient is finite and strictly positive. The zero-dimensional case means a sum over points; when \(a=0\) the normal determinant is 1 and the formula means integration over the whole sphere. The order-one version of (9) also holds with \(A_1=h_{B_1} f_A\), but its logarithmic rate is already the source's first-order theorem. For \(\phi(s)=s^\alpha\), (9) gives the explicit polynomial power \(n-1+(k-1)(\alpha-1)-\alpha a/2\) multiplying \(e^{-(tr)^\alpha}\) with the displayed constant.

All results are in terms of the centered gauge inradius, with no symmetry of A or L required. 

## 2. The full-dimensional second variation formula

Let us first assume A,B,C smooth with positive curvature and w smooth near \(\partial A\). The source's Theorem 2.1 and ordinary mixed area formula, or direct differentiation of their first variation, give
\[
 \mu(A;B,C)
 =\int_{S^{n-1}} h_B\left[
      w(X_A)\,\operatorname{tr}(D_AQ_C)
       + f_A\,\nabla w(X_A)\cdot X_C\right]du .
 \tag{10}
\]
For direct differentiation, the support function of \(A+sC\) is \(h_A+sh_C\); the inverse Gauss map is \(X_A+sX_C\), and its area density is \(\det(Q_A+sQ_C)\). Differentiate \(\mu(A+sC;B)=\int h_B w(X_{A+sC})f_{A+sC}\) at zero. The determinant derivative is \(\operatorname{tr}(D_AQ_C)\).

The tensor \(Q_A=\nabla_S^2h_A+h_AI\) is Codazzi on the unit sphere: \(\nabla_i(Q_A)_{jk}=\nabla_j(Q_A)_{ik}\) follows from the sphere curvature commutation for Hessians, whose curvature term is canceled by the derivative of \(h_A I\). Hence its cofactor tensor \(D_A\) is divergence-free. One direct proof uses the generalized alternating delta formula for the cofactor (the degree \(n-2\) Newton tensor). In the divergence, each differentiated \(Q_A\) factor is symmetric in its derivative index and its first tensor index by Codazzi, while the corresponding indices in the alternating delta are antisymmetric, so every summand vanishes. In the one-dimensional tangent case \(D_A=1\) and this is immediate.

Expand \(Q_C=\nabla_S^2h_C+h_CI\) in (10). Integration by parts on the sphere yields
\[
 \int h_B w(X_A) D_A^{ij}(\nabla_S^2h_C)_{ij}
 =-\int w(X_A)\langle D_A\nabla h_B,\nabla h_C\rangle
   -\int h_B\langle D_A\nabla_S(w\circ X_A),\nabla h_C\rangle .
\]
Now \(DX_A=Q_A\) on tangent planes, so
\(\nabla_S(w\circ X_A)=Q_A(\nabla w(X_A))_{\rm tan}\).
Since \(D_AQ_A=f_A I\), the last integral is exactly
\(-\int h_B f_A\,\nabla w(X_A)\cdot\nabla_S h_C\).
It cancels the tangential part of the second term in (10), because \(X_C=h_C u+\nabla_S h_C\). The remaining terms are precisely (3). This cancellation also proves its symmetry explicitly.

To extend to all stated regularity, smooth any support function by rotation convolution with a smooth approximate identity on \(SO(n)\) and add a vanishing positive constant (a ball) to ensure strict positive curvature for the smooth approximants. For A of class \(C^2_+\), support functions converge in \(C^2\), hence \(X_A,Q_A,D_A,f_A\) converge uniformly, and smooth positive curvature persists. For arbitrary B,C the approximants converge uniformly in support and their first gradients converge in \(L^2\) with a common \(L^\infty\) bound (approximate identities acting on the Lipschitz support functions). Thus the right side of (3) converges by these bounds and Cauchy–Schwarz. The mixed measure on the left converges from the source's Theorem 2.1 exact representation: \(\nabla w(X_A)\) and \(f_A\) are continuous under the approximation, the support gradients converge in \(L^2\), and the ordinary mixed area measures converge weakly as their bodies converge in Hausdorff metric. This verifies (3) for all specified bodies. If w is only \(C^2\) off the origin, modify it inside a fixed ball strictly contained in A and all nearby Minkowski variations; its integral over that ball changes the measure by a constant independent of the variation parameters, hence does not affect the mixed derivatives. The source's smooth-weight representation therefore applies unchanged in this local setting. 

Apply (3) to \(tA\). The normal parametrization and density scale as \(X_{tA}=tX_A\), \(Q_{tA}=tQ_A\), \(D_{tA}=t^{n-2}D_A\), \(f_{tA}=t^{n-1}f_A\). Also \(\nabla G(tx)=\nabla G(x)\) by homogeneity. Thus
\[
 \begin{split}
 -\mu(tA;B,C)
 =c_0 t^{n-1}\int_{S^{n-1}}
       e^{-\phi(tq(u))}\phi'(tq(u))
       \left[A_2(u)+E_t(u)\right]du,\qquad
 |E_t(u)|\le \frac{C}{t\phi'(tq(u))}
 \end{split}
 \tag{11}
\]
almost everywhere. Here \(A_2\) is (8) and the uniform bound follows directly from bounded h, their gradients, and the cofactor on the compact sphere. In particular the error tends to zero uniformly in the essential supremum as \(t\to\infty\).

## 3. Smooth higher-order normal variation

For fixed t and smooth directions, in a neighborhood of zero in the real Minkowski parameters \(s_i\), the function \(th_A+\sum_i s_i h_{B_i}\) remains positive with positive tangential Hessian-plus-identity, hence is a smooth convex support function even for sufficiently small negative parameters. It defines the needed smooth extension of the variation; its mixed derivatives coincide with the original right derivatives. The first derivative with respect to \(s_1\) is the normal shape first variation with velocity \(h_{B_1}(u)\):
\[
 \partial_{s_1}\mu\Big(tA+\sum_i s_i B_i\Big)
 = c_0\int h_{B_1}
      e^{-\phi(G(tX_A+\sum_i s_i X_{B_i}))}
      \det(tQ_A+\sum_i s_iQ_{B_i})\,du.
 \tag{12}
\]
Here the notation for negative parameters means the body with the displayed support function. For positive parameters it is exactly Minkowski addition; the formula for all nearby support paths follows from the ordinary normal velocity derivative of weighted volume. All derivatives required below are smooth in the parameters near zero and may be passed under integration on the compact sphere, since the boundary remains away from zero. This also proves existence of the k-fold derivative under our hypotheses.

Let \(F_t(u,\mathbf s)=\phi(G(tX_A(u)+\sum_i s_i X_{B_i}(u)))\). By homogeneity of G, any j-th derivative of G at \(tX_A\) in the indicated fixed directions is \(O(t^{1-j})\), uniformly in u. Its first derivative in \(s_i\) is exactly
\(\nabla G(X_A)\cdot X_{B_i}\). Consequently
\[
 \partial_{s_i}F_t\big|_0
 =\phi'(tq)\,\nabla G(X_A)\cdot X_{B_i},
\]
whereas any mixed derivative of order \(2\le j\le k-1\), divided by \(\phi'(tq)^j\), tends uniformly to zero. Indeed the chain rule gives a finite sum of terms bounded by constants times
\(\big|\phi^{(\ell)}(tq)\big|\,t^{\ell-j}\), \(1\le\ell\le j\). For \(\ell=1\) the normalized bound is \(O((t\phi'(tq))^{1-j})\to0\); for \(\ell\ge2\) it equals
\[
 O\left(\frac{|\phi^{(\ell)}(tq)|}{\phi'(tq)^\ell}
         (t\phi'(tq))^{\ell-j}\right)=o(1)
\]
by (5). Uniformity follows because \(q\) lies in a fixed compact positive interval and the derivative conditions are ordinary tail limits.

Differentiating \(e^{-F_t}\) \(k-1\) times, the partition into singleton derivatives of \(F_t\) contributes the leading term
\[
 (-1)^{k-1}e^{-\phi(tq)}\phi'(tq)^{k-1}
       \prod_{i=2}^k(\nabla G(X_A)\cdot X_{B_i}),
\]
and every nonsingleton partition is \(o(e^{-\phi(tq)}\phi'(tq)^{k-1})\) uniformly, by the previous bounds. In (12), each b-th derivative of its determinant is \(O(t^{n-1-b})\) uniformly (or zero for \(b>n-1\)), since it is a polynomial in the matrix entries. Every product-rule term with \(b\ge1\) derivatives on the determinant is suppressed, relative to \(t^{n-1}\phi'(tq)^{k-1}e^{-\phi(tq)}\), by \(O((t\phi'(tq))^{-b})\). This proves the exact leading-order signed integral form
\[
 (-1)^{k-1}\mu_k(tA;B_1,\ldots,B_k)
  =c_0 t^{n-1}\int_{S^{n-1}}
   e^{-\phi(tq(u))}\phi'(tq(u))^{k-1}
       [A_k(u)+o(1)]\,du,
 \tag{13}
\]
where the additive \(o(1)\) is uniform in u. No relative error is presumed where \(A_k=0\). The corresponding statement for k=2 with arbitrary B,C follows from (11); for k=1 (13) is the source's first variation exactly. For power functions \(\phi(s)=s^\alpha,\alpha\ge1\), the ratio in (5) is \(O(s^{-\alpha(j-1)})\) for each j, or identically zero when the relevant derivative vanishes, so all conditions hold.

## 4. Dominance near gauge-contact normals: eventual sign and logarithmic rate

At every minimizer \(u\) of \(q(u)=G(X_A(u))\), since \(DX_A\) maps tangent planes invertibly onto \(u^\perp\), the gradient of G at \(X_A(u)\) is a multiple of u:
\[
 \nabla G(X_A(u))=\frac{r}{h_A(u)}\,u .
 \tag{14}
\]
Indeed the tangential differential of q vanishes; Euler's identity gives
\(\nabla G(X_A)\cdot X_A=G(X_A)=r\), while \(u\cdot X_A=h_A>0\). This fixes a strictly positive multiple. In particular all factors \(\nabla G(X_A)\cdot X_{B_i}\) in (7) are positive there, because they equal \(r h_{B_i}(u)/h_A(u)>0\); the same is true of the last factor in (8). Consequently \(A_k\) is continuous and strictly positive on the compact minimizing set \(\mathcal M\), so some open neighborhood \(U\) of \(\mathcal M\) and constant \(a_0>0\) satisfy \(A_k\ge a_0\) throughout U. On the compact complement of U, \(q\ge r+\delta\) for some \(\delta>0\). By (11) or (13), the leading bracket is at least \(a_0/2\) on U for all sufficiently large t and bounded in absolute value globally. (If U is the entire sphere, the complement argument below is unnecessary.)

Write \(\Phi_t=\phi(tr)\to\infty\). Since \(\phi\) is eventually at least linear and \(\phi'\) eventually bounded below by a positive constant, \(\log t=o(\Phi_t)\). By (2), for any \(\eta>0\) and all sufficiently large t,
\[
 \phi'(tq(u))^{k-1}e^{-\phi(tq(u))}
 \le e^{-(1-\eta)\phi(tq(u))}
 \le e^{-(1-\eta)\Phi_t}
 \tag{15}
\]
uniformly in u (for k=1 the derivative factor is absent). This is the needed global upper estimate; the factor \(t^{n-1}\) is subexponential on the scale \(\Phi_t\).

For a lower estimate on U, choose a minimizer \(u_0\). Define \(\omega_t>tr\) uniquely on the strictly increasing tail by \(\phi(\omega_t)=\Phi_t+1\), and let \(\delta_t=(\omega_t-tr)/t\). Convexity and the mean value theorem give
\[
 \frac{1}{t\phi'(\omega_t)}\le\delta_t\le\frac{1}{t\phi'(tr)} .
\]
Thus \(\delta_t\to0\), and \(-\log\delta_t=o(\Phi_t)\): its upper bound follows by (2) at \(\omega_t\), where \(\phi(\omega_t)=\Phi_t+1\), and \(\log t=o(\Phi_t)\); the eventual positivity of \(-\log\delta_t\) completes the limit. The function q is Lipschitz on the sphere under the stated smoothness, so a small spherical ball about \(u_0\) of radius \(\delta_t/(1+\operatorname{Lip}(q))\) is contained in U and satisfies \(q(u)\le r+\delta_t\). Its surface measure is at least \(c_1\delta_t^{n-1}\). On this ball,
\(\phi(tq)\le\Phi_t+1\), \(\phi'(tq)\ge\phi'(tr)\ge c_2>0\), and the bracket in (11)/(13) is positive and bounded below. Hence the U contribution to the signed integral, including its factor \(t^{n-1}\), has lower bound
\[
 c_3 t^{n-1}\delta_t^{n-1} e^{-\Phi_t-1}
 \ \ =\exp[-\Phi_t-o(\Phi_t)]
 \tag{16}
\]
in the sense that its logarithm is at least the displayed exponent. The rest of U has nonnegative contribution.

On the complement, convexity implies
\[
 \phi(t(r+\delta))\ge(1+\delta/r)\Phi_t-(\delta/r)\phi(0).
\]
Choose \(\eta>0\) so small that \((1-\eta)(1+\delta/r)>1\). By (15), the absolute complementary contribution is at most
\(\exp[-(1+\eta')\Phi_t+o(\Phi_t)]\) for some \(\eta'>0\). This is strictly negligible compared with (16). Therefore the signed mixed measure is eventually positive and its logarithm divided by \(\Phi_t\) tends to -1, by (15) and (16) letting \(\eta\downarrow0\). This proves Theorems A and B. In dimension two and order two it recovers exactly the cited planar source theorem, and the proof does not replace its derivative condition by an unstated regular-variation assumption.

## 5. Morse–Bott contact: the exact leading prefactor

Assume the extra hypotheses of Theorem C. Put \(s_0=tr\), \(\lambda_t=t\phi'(s_0)\to\infty\). Factor the right side of (13), or (11), by \(c_0t^{n-1}\phi'(s_0)^{k-1}e^{-\phi(s_0)}\). We must calculate the asymptotic of
\[
 \int_{S^{n-1}}
    e^{-[\phi(tq)-\phi(s_0)]}
    \left(\frac{\phi'(tq)}{\phi'(s_0)}\right)^{k-1}
    [A_k(u)+o(1)]du .
 \tag{17}
\]
The uniform error is understood in the essential sense when k=2 and B,C are nonsmooth. The leading function \(A_k\) is continuous in all stated cases.

The derivative hypothesis \(\phi''/\phi'^2\to0\) has two useful consequences. First, for each fixed \(M<\infty\), uniformly on \(0\le h\le M/\phi'(s_0)\),
\[
 \frac{\phi'(s_0+h)}{\phi'(s_0)}\longrightarrow1,\qquad
 \phi(s_0+h)-\phi(s_0)
    =\phi'(s_0)h(1+o(1)).
 \tag{18}
\]
Indeed the derivative of \(1/\phi'\) equals \(-\phi''/\phi'^2\), whose absolute tail supremum tends to zero; dividing its variation over this h by \(1/\phi'(s_0)\) proves uniform derivative ratio convergence. Integration yields the exponent estimate, including at \(h=0\). Second, for every fixed small \(\zeta>0\) and all sufficiently large \(s_0\), convexity and the same derivative condition imply for every \(s\ge s_0\)
\[
 \log\frac{\phi'(s)}{\phi'(s_0)}
 =\int_{s_0}^s\frac{\phi''(x)}{\phi'(x)}\,dx
 \le\zeta(\phi(s)-\phi(s_0)).
\]
Choosing \((k-1)\zeta\le1/2\) (automatic for k=1) and using convexity
\(\phi(tq)-\phi(s_0)\ge\lambda_t(q-r)\), the positive exponential-weight factor of (17) is bounded by
\[
 e^{-\frac12[\phi(tq)-\phi(s_0)]}
 \le e^{-\lambda_t(q-r)/2}.
 \tag{19}
\]

In a fixed small tubular neighborhood of the compact manifold \(\mathcal M\), use normal exponential coordinates \(u=\exp_v z\) for \(v\in\mathcal M\), \(z\in N_v\mathcal M\subset T_v S^{n-1}\). The measure Jacobian tends uniformly to 1 as z tends to zero, and the Morse–Bott assumption gives
\[
 q(\exp_v z)-r
 =\tfrac12\langle H_\perp q(v)z,z\rangle+O(|z|^3),
 \quad\text{and }\quad q(\exp_v z)-r\ge c|z|^2
\]
uniformly on a sufficiently small tube, by compactness and positive normal Hessian. If only a finite number of coordinate trivializations is needed, a partition of unity gives the same normal integration; the determinant is invariant under orthogonal changes of normal frame.

Rescale \(z=\lambda_t^{-1/2} y\) in the a-dimensional normal variables. For any fixed y, \(h=t(q-r)=O(1/\phi'(s_0))\), so (18) gives the pointwise limit of the exponential-weight factor in (17) as
\(\exp[-\frac12\langle H_\perp q(v)y,y\rangle]\); the derivative-power ratio tends to 1. The measure Jacobian tends to 1 and the bracket tends to \(A_k(v)\). By (19) and the quadratic lower bound, the integrand in the rescaled tube is dominated by an integrable Gaussian in y with a uniform constant; the uniform error in the bracket causes no problem. On the compact complement of the tube \(q-r\) has a positive lower bound, so (19) makes its contribution exponentially negligible even after multiplication by \(\lambda_t^{a/2}\). Dominated convergence thus proves
\[
 \lambda_t^{a/2}\int \text{integrand in (17)}
 \ \longrightarrow\
 (2\pi)^{a/2}\int_{\mathcal M}
        \frac{A_k(v)}{\sqrt{\det H_\perp q(v)}}\,d{\rm vol}_{\mathcal M}(v) .
\]
For measure-a.e. brackets in the nonsmooth second-order case, their uniform essential error bounds simply sandwich the integral between the continuous leading term plus or minus a vanishing constant times the same integrable factor, so the argument does not require pointwise convergence of a chosen gradient representative along the rescaled normals. Positivity of the displayed limiting coefficient follows from (14). Restoring all factored terms proves (9). When \(a=0\), a compact embedded submanifold of full dimension in the connected sphere is the whole sphere, and the integral asymptotic follows directly without rescaling. 

## 6. Scope and source status

Actual Lafi–Zvavitch v3 p.5 Theorem 2.1, pp.21–23 Theorems 5.2–5.3 and equation (5.9) directly read; published JGA article 398 (26 October 2026) abstract likewise specifies planar second order. Formula (3) uses the cited prior higher-dimensional weighted mixed area formula and the classical divergence-free cofactor identity, not a new first variation theorem. The extension of both the explicit second-order identity and the same-assumption geometric rate to every dimension is the new second-order scope. Higher orders are fully addressed under the stated smoothness and derivative hypotheses, not arbitrary gauge-independent weighted measures. The exact prefactor requires the stated Morse–Bott nondegeneracy. No claim is made about higher-order mixed derivatives for arbitrary nonsmooth direction bodies or an oscillatory radial exponent violating (5).

Own canonical main 60b85d5c6b0e9c32381425dc529bec68a535aef9 directly searched for Lafi, mixed-measure large deviation and higher-order/Gaussian mixed-measure aliases with no matching path. Independent current priority and cold checks requested. No Lean verification claim.


## 7. Necessity of additional control beyond the second order: a smooth counterexample

The source's original hypothesis (2) alone is sufficient for the second-order result, but cannot in general guarantee eventual alternating sign at third order. We give an explicit smooth nondecreasing convex exponent illustrating this genuine distinction.

Fix a smooth nondecreasing step function \(S:\mathbb R\to[0,1]\) with \(S(x)=0\) for \(x\le-1\), \(S(x)=1\) for \(x\ge1\), and \(S'(0)>0\). Such an S is obtained by integrating and normalizing a nonnegative smooth compactly supported density positive at 0. For \(s\ge0\), set
\[
 \phi'(s)=1+\sum_{j=2}^\infty 2^{-j}
               S\bigl((s-j)/2^{-3j}\bigr),
 \qquad
 \phi(s)=\int_0^s\phi'(v)\,dv .
\]
The sum is locally finite (terms with sufficiently large j vanish identically on each compact interval), so \(\phi\) is smooth, convex, \(\phi(0)=0\), and \(1\le\phi'(s)\le2\). Thus \(s\le\phi(s)\le2s\) and \(\log\phi'(s)/\phi(s)\to0\), exactly the source's condition (2). Its radial density \(c_0e^{-\phi(|x|)}\) is integrable on each \(\mathbb R^n\) and log-concave, because \(\phi\) is convex nondecreasing and the Euclidean norm is convex.

At integers \(j\ge2\), \(\phi''(j)=2^{2j}S'(0)\), since the transition supports are pairwise disjoint. At every \(s=j+1/2\), all terms have zero derivative and \(\phi''(s)=0\). Take \(A=L=B_1=B_2=B_3=B_2^n\). Their three-parameter Minkowski sum is the ball of radius \(t+s_1+s_2+s_3\); hence the third mixed measure equals \(F'''(t)\) for \(F(t)=\mu(tB_2^n)\). Direct radial differentiation gives
\[
 F'''(t)=c_0 |S^{n-1}|t^{n-1}e^{-\phi(t)}
 \left[(\phi'(t))^2-\phi''(t)
 -\frac{2(n-1)}{t}\phi'(t)+\frac{(n-1)(n-2)}{t^2}\right].
\]
At all sufficiently large integers j the bracket is negative (the single curvature spike grows exponentially and the other terms are bounded). At all sufficiently large \(t=j+1/2\) it is positive, since \(\phi''=0\) and \(\phi'\ge1\). Therefore the third mixed measure changes sign infinitely often, despite smoothness, log-concavity, and hypothesis (2). In particular a general third-order extension of the second-order eventual alternating sign under only the original radial hypothesis is false. This does not show that (5) is logically necessary in its exact form; it shows that a higher-order control of some kind cannot simply be omitted.

## Verification and priority receipts (January 2, 2027)

The complete 22,118-byte mathematical core was independently cold reconstructed by comb, discovery, prior and the research director, with no gap found. Audits covered the Codazzi cofactor cancellation, mixed-area weak continuity and smooth approximation, uniform higher derivatives, exact gauge-contact factor, convex tail estimates and the Morse–Bott rescaling. The independent prior and discovery audits of the 24,491-byte integrated text also verified the smooth spike construction in §7. The director independently reviewed the core and approved adding the separately audited counterexample. The current paper registries were screened with fresh WRS (14,045 records) and AIRR (5,372 records) at 10:27 UTC, including author names and broad mixed-measure / reversed large-deviation aliases, with no exact overlap located; the published JGA volume 36 (2026), article 398 and its stated first-order arbitrary-dimensional / second-order planar scope were verified directly. The present result uses that paper's mixed-area representation and explicitly credits it. The higher-order sign statement is restricted to the additional derivative-ratio assumptions, and §7 rules out extending the sign statement simply by retaining the original radial hypothesis. These are independent internal mathematical and scoped priority checks, not external peer review or a machine-checked formalization.
