# Exact friction spectral law and overdamped Hodge conductivity for uniformly convex anharmonic crystals

Blake Stone — 1 January 2027

## Abstract

For a pinned uniformly convex anharmonic crystal with identical equilibrium Langevin reservoirs at every site, we identify the entire friction dependence of the Green–Kubo thermal conductivity. The rescaled conductivity \(\gamma\kappa_\gamma(T)\) is an increasing function of friction \(\gamma>0\), and is exactly a positive Stieltjes mixture in the inverse-friction-squared variable. The measure has a uniformly bounded first moment per unit volume. Its total mass equals the large-friction conductivity, which is a purely configurational Gibbs-weighted divergence-free projection (a weighted Hodge problem), not a dynamical correlation integral. We prove a dimension-independent-in-volume \(O(\gamma^{-2})\) bound for the difference from this limit, and the exact existence of the next rescaled coefficient. The finite-volume Hodge limit commutes with the thermodynamic limit. The proof uses the even/odd momentum decomposition to handle the degenerate kernel of the Ornstein–Uhlenbeck thermostat and a uniform mixed-derivative estimate for the configurational Poisson problem. We also characterize exactly when the finite periodic crystal has friction-independent rescaled conductivity: both potentials must be quadratic. Classical Stieltjes representations of transport coefficients and the exact harmonic self-consistent reservoir model are credited; the result is specific to the nonlinear uniformly convex reservoir model and has no claim about microscopic Hamiltonian transport without reservoirs.

## 1. Model and result

We use the pinned anharmonic model of Bonetto–Lebowitz–Lukkarinen–Olla [1, §2 and Eq. (3.20)] in the explicitly uniformly convex setting of [2]. The infinite Green–Kubo coefficient exists under these assumptions by [2, §§4–6], which proves the source linear-response Fourier-limit conjectures. Here we vary friction itself.

Let \(\Lambda=(\mathbb Z/L\mathbb Z)^d\) be a periodic torus with odd \(L\ge5\), \(n=|\Lambda|\), and
\[
 U(q)=\sum_{i\in\Lambda}W(q_i)+\sum_{i\in\Lambda,\ell=1}^d
                  V(q_{i+e_\ell}-q_i).
\tag{1}
\]
Assume \(V,W\) are smooth, even, quadratic at infinity as in [1], with strictly positive lower bounds on \(V'',W''\) and finite upper bounds on them, and bounded higher derivatives. In particular \(a I\le D^2 U\le b I\) for constants \(0<a\le b\) independent of L. Fix \(T>0\), let \(\rho(dq)=Z^{-1}e^{-U(q)/T}dq\), and let \(\mu=\rho\otimes N(0,TI_n)\). All scalar Hilbert spaces are real unless taking spectral transforms. Define
\[
 A=p\cdot\nabla_q-\nabla U\cdot\nabla_p,\quad
 K=-T\Delta_p+p\cdot\nabla_p,\quad
 {\cal L}_\gamma=A-\gamma K.
\]
The Gaussian conditional momentum Ornstein–Uhlenbeck operator \(K\) has eigenvalues \(k=0,1,2,\ldots\) by Hermite degree, and \(K^{1/2}\) has norm squared \(T\int|\nabla_p f|^2d\mu\). Write
\[
 J=\sum_i j_{i,i+e_1}=p\cdot c(q),\qquad
 c_i(q)=-\tfrac12
 [V'(q_{i+e_1}-q_i)+V'(q_i-q_{i-e_1})].
\tag{2}
\]
With \(R_\gamma=(-{\cal L}_\gamma)^{-1}\) on this centered observable, set
\[
 \kappa_{\gamma,L}(T)=(nT^2)^{-1}\langle J,R_\gamma J\rangle_\mu .
\tag{3}
\]
By [2], for each fixed \(\gamma>0\), \(\lim_{L\to\infty,\ L\ {\rm odd}}\kappa_{\gamma,L}=\kappa_\gamma(T)\), the infinite-volume Green–Kubo conductivity in [1, Eq. (3.20)], and \(0<\kappa_\gamma(T)<\infty\). The same uniform finite-volume estimates used there give a positive finite-volume lower bound at any fixed \(\gamma\).

Define the weighted solenoidal subspace and projection
\[
 {\cal V}_L=\{f\in L^2(\rho;\mathbb R^n):
       \langle f,\nabla h\rangle_\rho=0\ \forall h\in H^1(\rho)\},\qquad
 f_L=\operatorname{Proj}_{{\cal V}_L}c.
\tag{4}
\]
Thus \(\operatorname{div}_\rho f_L=0\) in distributions, where
\(\operatorname{div}_\rho f=\nabla\cdot f-T^{-1}\nabla U\cdot f\).
Set
\[
 C_L=(nT)^{-1}\|f_L\|_\rho^2.
\tag{5}
\]

**Theorem.** There are unique finite positive measures \(\nu_L,\nu\) on \([0,\infty)\) such that, for all \(\gamma>0\),
\[
 \gamma\kappa_{\gamma,L}(T)=\int_{[0,\infty)}
                       \frac{d\nu_L(s)}{1+s/\gamma^2},
 \qquad
 \gamma\kappa_\gamma(T)=\int_{[0,\infty)}
                       \frac{d\nu(s)}{1+s/\gamma^2}.
\tag{6}
\]
The finite-volume measures converge weakly to \(\nu\) and satisfy
\[
 \nu_L([0,\infty))=C_L,\qquad
 \int s\,d\nu_L(s)=\frac1n\int\|\operatorname{sym}Df_L(q)\|_{\rm F}^2
                       \rho(dq)\le C_*,
\tag{7}
\]
with a volume-independent constant \(C_*\). In particular \(\nu\) has finite first moment, \(C_\infty=\nu([0,\infty))=\lim_L C_L>0\), and
\[
 \begin{split}
 &0\le C_L-\gamma\kappa_{\gamma,L}\le C_*/\gamma^2,\quad
 0\le C_\infty-\gamma\kappa_\gamma\le C_*/\gamma^2,\\
 &\lim_{\gamma\to\infty}\gamma^2(C_\infty-\gamma\kappa_\gamma)
          =\int s\,d\nu(s)<\infty.
 \end{split}
\tag{8}
\]
The analogous finite-volume correction has the exact right hand side in (7). For \(x>0\), the function \(F(x)=x^{-1/2}\kappa_{x^{-1/2}}\), and its finite-volume analogue, have every derivative and
\[
 (-1)^k F^{(k)}(x)= k!\int \frac{s^k}{(1+xs)^{k+1}}\,d\nu(s)\ge0
                 \quad(k\ge0).
\tag{9}
\]
Thus \(\gamma\kappa_\gamma\) is nondecreasing in \(\gamma\), and the two orders of thermodynamic and high-friction limits agree. The finite-volume transform is constant in \(\gamma\) if and only if both \(V,W\) are quadratic up to additive constants; otherwise its monotonicity is strict. We do not claim this last strictness assertion for the thermodynamic limit.

The Stieltjes representation method for transport is classical: Pavliotis [3, §3, Eq. (3.8) and Proposition 3.2] derives such representations for the symmetric self-diffusion tensor via a skew operator associated with the dissipative generator. Here the issue is that dissipation has the entire configurational subspace as kernel and the current is odd in momentum. The theorem identifies the exact Gibbs Hodge mass and first spectral moment for this degenerate interacting reservoir problem, with constants uniform in volume, rather than claiming novelty of the generic transform method. The classical exact harmonic conductivity (including its inverse-friction factor) is due to [4].

## 2. Degenerate odd resolvent and the constrained Hilbert spaces

We first work at fixed L. Let \(H_o^1,H_e^1\) denote the odd/even momentum-reversal subspaces of full \(H^1(\mu)\). All the integration by parts identities below extend continuously as bilinear forms on full \(H^1(\mu)\). Indeed, for each coordinate, \(\|p_i h\|_2+\|\partial_i U\, h\|_2\le C_L\|h\|_{H^1(\mu)}\): for a smooth compactly supported h, integration by parts gives
\[
 \int (\partial_i U)^2h^2d\mu
 =T\int U_{ii}h^2d\mu+2T\int (\partial_i U)h\,\partial_{q_i}h\,d\mu
\]
and Young's inequality yields the bound; the momentum statement is the same calculation for the quadratic momentum potential. Approximation by cutoffs, followed by local mollification, is dense in the weighted Sobolev norm. Therefore the bilinear \(\langle A w,h\rangle\) is defined and jointly continuous on \(H^1\times H^1\), and is antisymmetric by Gibbs integration by parts. No assertion that \(A\) maps full \(H^1\) into \(L^2\) is needed.

Let \({\cal H}_o\) be the completion of \(H_o^1\) in \(\|w\|_K=\|K^{1/2}w\|_2\). By the conditional odd Gaussian Poincaré inequality, \(\|w\|_2\le\|w\|_K\); Hermite expansion identifies this space with the odd momentum form domain and embeds it in \(L^2(\mu)\). Let \({\cal H}_e\) be the completion of the even Sobolev functions with seminorm \(\|K^{1/2}h\|_2\), factoring out the configurational functions of q alone. Equivalently one may represent the quotient by conditional-mean-zero even functions in the form domain. The Gaussian gap on this subspace is 2; in particular this too is a well-defined Hilbert space. Both spaces have the \(\langle\cdot,\cdot\rangle_K\) inner product.

Define
\[
 {\cal D}=\{w\in H_o^1:\ |\langle Aw,h\rangle|
            \le C_w\|h\|_K\ \forall h\in H_e^1\}.
\tag{10}
\]
For \(w\in{\cal D}\), the Riesz representation theorem gives \(Bw\in{\cal H}_e\) satisfying
\[
 \langle Bw,h\rangle_K=\langle Aw,h\rangle,\quad h\in H_e^1 .
\tag{11}
\]
In particular this condition includes the exact null-space constraint \(\langle Aw,h(q)\rangle=0\) for every configurational Sobolev h. We do not assign an artificial inverse to the zero eigenvalue of K.

Take \(H=\overline{{\cal D}}^{\|\cdot\|_K}\subset{\cal H}_o\). The map \(B:{\cal D}\subset H\to{\cal H}_e\) is closable: if \(w_j\to0\) in H and \(Bw_j\to z\) in \({\cal H}_e\), then for every smooth compactly supported even test h,
\[
 \langle z,h\rangle_K=\lim_j\langle Aw_j,h\rangle
              =-\lim_j\langle w_j,Ah\rangle=0
\]
because \(Ah\in L^2(\mu)\) and \(w_j\to0\) there. Such tests are dense in the even quotient, hence z=0. Denote by \(B\) also its closed extension via graph closure and by \(M=B^*B\) its nonnegative self-adjoint operator on H. The closed quadratic form of M is \(\|Bw\|_K^2\) on the domain of B. In particular this construction does not require essential self-adjointness of a formal conjugated Hamiltonian operator.

Let \(u=R_\gamma J\in H^1(\mu)\) be the resolvent solution. Its asserted Sobolev regularity follows directly from [2, §4.1, Eq. (25)]: the uniform finite-volume kinetic H¹ estimate gives convergence of the integrated semigroup on J. In that same proof, integration by parts and closedness give \((\gamma K-A)u=J\) weakly on \(H^1\). Reflection in p commutes with \(K\) and anticommutes with A. Consequently, writing \(u=u_o+u_e\),
\[
 \gamma Ku_o-Au_e=J,\qquad \gamma Ku_e-Au_o=0,
\tag{12}
\]
where each equation is paired in its respective Sobolev test space using the bilinear forms above. In particular \(w_\gamma=\gamma u_o\) is in \({\cal D}\) and \(Bw_\gamma=\gamma^2u_e\) in the quotient. For \(v\in{\cal D}\), the odd equation and antisymmetry imply
\[
 \langle J,v\rangle=\langle w_\gamma,v\rangle_K
                     +\gamma^{-2}\langle Bw_\gamma,Bv\rangle_K .
\tag{13}
\]
The functional \(v\mapsto\langle J,v\rangle\) is bounded on H, because \(KJ=J\) and \(\|v\|_2\le\|v\|_K\). Write \(j_H\) for its Riesz representative. Equation (13) extends to the domain of the closed B by its graph norm. The unique variational solution is thus
\[
 w_\gamma=(I+\gamma^{-2}M)^{-1}j_H .
\tag{14}
\]
Indeed the spectral calculus gives this solution in the form domain, and subtracting two solutions and testing their difference proves uniqueness. As the even part of u is orthogonal to J,
\[
 \gamma\langle J,R_\gamma J\rangle
 =\langle j_H,(I+\gamma^{-2}M)^{-1}j_H\rangle_K.
\tag{15}
\]
This also proves the variational identity
\[
 \gamma\langle J,R_\gamma J\rangle=
 \sup_{v\in{\cal D}}\{2\langle J,v\rangle-\|v\|_K^2
                                      -\gamma^{-2}\|Bv\|_K^2\}.
\tag{16}
\]
All constraints are retained by the graph closure, and the supremum value is attained in the original space by \(w_\gamma\). Finally define
\[
 \nu_L(E)=(nT^2)^{-1}\langle j_H,{\bf 1}_E(M)j_H\rangle_K.
\tag{17}
\]
This proves the first representation in (6).

## 3. The Hodge representative is exactly the source projection

We prove \(j_H=p\cdot f_L\), and establish the regularity and first spectral moment required for its use in (17). The Gibbs Poincaré inequality in q gives a closed gradient subspace of \(L^2(\rho;\mathbb R^n)\): if gradients are Cauchy, their zero-mean primitives are Cauchy in \(H^1(\rho)\). Therefore \(f_L=c-\nabla\phi\), where \(\phi\in H^1(\rho)\), \(\rho\phi=0\), is characterized by
\[
 \int\nabla\phi\cdot\nabla h\,d\rho=\int c\cdot\nabla h\,d\rho
                       \quad(h\in H^1(\rho)).
\tag{18}
\]
In particular \(\|\nabla\phi\|_2\le\|c\|_2\). Let \(L_q=\Delta_q-T^{-1}\nabla U\cdot\nabla_q\). Then \(L_q\phi=g:=\operatorname{div}_\rho c\). At fixed volume the smooth g and its first derivatives have polynomial growth, hence belong to \(L^2(\rho)\), and g has mean zero. We next prove the uniform-in-volume Hessian estimate
\[
 \|D^2\phi\|_{L^2(\rho;\mathrm F)}^2
    \le C(\|Dc\|_{L^2(\rho;\mathrm F)}^2+\|c\|_{L^2(\rho)}^2)
\tag{19}
\]
with C depending only on \(T,a,b\).

For completeness, consider \(\phi_R=-\int_0^R Q_tg\,dt\) where \(Q_t=e^{tL_q}\) is the reversible configurational semigroup. By strongly convex Gibbs Poincaré and differentiating the additive-noise flow, \(\|\nabla Q_tg\|_2\le e^{-at/T}\|\nabla g\|_2\) and \(\|Q_tg\|_2\le e^{-at/T}\|g\|_2\). Thus \(\phi_R\to\phi\) in \(H^1(\rho)\), identified by (18), and \(L_q\phi_R=g-Q_Rg\). On finite intervals smoothness, the bounded derivatives of U of positive order above its first, and the polynomial moments of the Langevin flow justify the differentiations (unbounded first derivative grows at most linearly). Alternatively one can apply the equalities first after a spatial cutoff and pass using the polynomial-growth finite-time derivatives and Gaussian equilibrium tails. Differentiation gives, with \(H_q=D^2U/T\),
\[
 L_q\partial_i\phi_R-(H_q\nabla\phi_R)_i
       =\operatorname{div}_\rho(\partial_i c)-(H_qc)_i
                            -\partial_i Q_Rg .
\]
Multiply by \(-\partial_i\phi_R\), integrate and sum i:
\[
 \|D^2\phi_R\|_2^2+\langle\nabla\phi_R,H_q\nabla\phi_R\rangle
 =\sum_i\langle\nabla\partial_i\phi_R,\partial_i c\rangle
       +\langle\nabla\phi_R,H_qc\rangle
       +\langle\nabla\phi_R,\nabla Q_Rg\rangle.
\tag{20}
\]
Use Young's inequality with \(\|H_q\|\le b/T\), absorb half the Hessian square, then let \(R\to\infty\). The last term tends to zero at each fixed L and \(\|\nabla\phi_R\|\to\|\nabla\phi\|\le\|c\|\). Bounded weak subsequential limits of the Hessians identify the distributional Hessian of \(\phi\); lower semicontinuity gives (19) with the stated volume-independent constant. This order of limits does not use a uniform bound on \(\|g\|_2\).

It follows that \(f=f_L\in H^1(\rho;\mathbb R^n)\). Its weighted divergence-free equation is the distributional identity \(T\,\operatorname{div}f-\nabla U\cdot f=0\). The previously proved coordinate multiplier estimate shows each \(\partial_i U\, f_i\in L^2(\rho)\), so this equality also holds in \(L^2\) at fixed volume. The odd Sobolev trial \(w_f=p\cdot f(q)\) therefore has
\[
 Aw_f=\sum_{ij}(p_ip_j-T\delta_{ij})\partial_i f_j .
\tag{21}
\]
The right side belongs to \(L^2(\mu)\), has conditional momentum mean zero and is a second Hermite chaos. The defining Riesz condition (10) follows with \(Bw_f=\tfrac12Aw_f\) represented in the even quotient; in particular \(w_f\in{\cal D}\).

For any \(v\in{\cal D}\), define its first-chaos coefficient \(f_v(q)=T^{-1}E_p[pv(q,p)]\). It lies in \(L^2(\rho)\), by Gaussian Hermite projection. Testing (10) against an arbitrary compactly supported configurational h gives
\[
 0=\langle Av,h\rangle=-\langle v,p\cdot\nabla h\rangle
                   =-T\langle f_v,\nabla h\rangle_\rho .
\]
Density extends this to all \(h\in H^1(\rho)\), so \(f_v\in{\cal V}_L\). Because \(K(p\cdot f)=p\cdot f\) and \(c-f=\nabla\phi\), we get
\[
 \langle w_f,v\rangle_K=\langle p\cdot f,v\rangle
 =T\langle f,f_v\rangle_\rho
 =T\langle c,f_v\rangle_\rho=\langle J,v\rangle.
\tag{22}
\]
Hence \(j_H=w_f\) in H. This proves the exact configurational mass in (7). Furthermore \(j_H\in\operatorname{Dom}B\), so the first moment of (17) is
\[
 \frac{\|Bw_f\|_K^2}{nT^2}
 =\frac{\|Aw_f\|_2^2}{2nT^2}
 =\frac1n E_\rho\|\operatorname{sym}Df\|_{\mathrm F}^2.
\tag{23}
\]
Here the last equality is the exact centered Gaussian quadratic variance formula, since independent \(p_i\sim N(0,T)\). This proves the identity in (7).

Uniform upper bounds follow because the site Gibbs mean is zero by global inversion and the uniform Poincaré inequality bounds \(E q_i^2\le T/a\); bounded \(V''\) and \(V'(0)=0\) imply \(\|c\|^2\le Cn\). The matrix Dc has at most three nonzero entries per row uniformly bounded by a multiple of \(\|V''\|_\infty\); hence \(\|Dc\|_{\mathrm F}^2\le Cn\) pointwise. Equations (19) and (23) give \(C_*\). The total mass is uniformly bounded by (5); it is bounded away from zero for all volumes by (6) at \(\gamma=1\) and the coercivity trial in [2, §3]. In particular that trial, \(p\cdot B_0\nabla U\) for the skew nearest-neighbor matrix \(B_0\), gives a positive overlap of order n and energy norms squared of order n. 

## 4. Thermodynamic spectral law and exact asymptotic coefficient

By the uniform upper mass and (7), the measures \(\nu_L\) are tight on \([0,\infty)\): \(\nu_L([R,\infty))\le C_*/R\). Every subsequential weak limit has mass bounded, first moment at most \(C_*\), and its transform at each \(\gamma>0\) equals \(\gamma\kappa_\gamma\), by (6) and [2]'s thermodynamic limit at fixed \(\gamma\). These transforms determine the finite measure uniquely. One elementary justification is to take \(\gamma^2=a>0\), giving the ordinary Stieltjes transform \(\int(a+s)^{-1}d\nu\). Differentiating at \(a=1\) shows equality of the integrals of \((1+s)^{-k}\) for every integer \(k\ge1\); the total mass is obtained by the limit \(a\to\infty\) of \(a\) times the transform. Push forward by \(y=(1+s)^{-1}\in(0,1]\) and use polynomial approximation on \([0,1]\). Thus all subsequences share a single limit \(\nu\), and the whole sequence converges. This argument does not assume uniform kinetic mixing in friction.

Since the measures are finite and nonnegative, for either one,
\[
 0\le \nu([0,\infty))-\int\frac{d\nu(s)}{1+s/\gamma^2}
 =\gamma^{-2}\int\frac{s\,d\nu(s)}{1+s/\gamma^2}
 \le C_*/\gamma^2.
\]
By monotone convergence the integral on the right before the upper bound converges to the first moment as \(\gamma\to\infty\). Weak convergence gives convergence of total masses, and their uniform strictly positive lower bound gives \(C_\infty>0\). This proves (8) and the exchange of limits. The derivative formula follows by differentiating under the integral on every compact x-interval in \((0,\infty)\), since \(s^k/(1+xs)^{k+1}\le x^{-k}\); this proves (9).

We emphasize that weak convergence and a bounded first moment alone do not imply convergence of the first moments. The theorem's infinite-volume coefficient is \(\int s\,d\nu\), and the finite-volume coefficients obey it as a lower limit bound, not a claimed equality of iterated second-order coefficients. Establishing uniform integrability of those spectral first moments would strengthen the conclusion.

## 5. Exact strictness in a finite periodic crystal

The transform (6) is independent of \(\gamma\) precisely if \(\nu_L\) is supported on \(\{0\}\), or equivalently (7) is zero. Positivity implies that in every other case it is strictly increasing. We now characterize the zero case under (1).

If the first moment vanishes, \(f=f_L\in H^1(\rho)\) satisfies \(\partial_i f_j+\partial_j f_i=0\) in distributions on \(\mathbb R^n\) (the Gibbs density is everywhere smooth and positive). Taking derivatives of these equalities and permuting indices shows \(2\partial_i\partial_j f_k=0\) for all i,j,k; explicitly \(\partial_i\partial_j f_k=-\partial_i\partial_k f_j=\partial_k\partial_j f_i=-\partial_j\partial_i f_k\). Thus \(f(q)=Bq+b_0\) for a constant skew matrix B. Global inversion of q preserves \(\rho\), and c is odd under it. The solenoidal projection commutes with inversion by its gradient-orthogonality definition, so f is odd and \(b_0=0\).

Now \(c-f=\nabla\phi\), hence their distributional curls agree. For \(j=i+e_1\), with \(L\ge5\) making the neighbors distinct,
\[
 \partial_j c_i-\partial_i c_j=-V''(q_j-q_i)=2B_{ij}.
\tag{24}
\]
Continuity and the unrestricted range of \(q_j-q_i\) imply \(V''\) is constant. Since V is even, V is quadratic up to a constant. In that case c itself is the linear skew field \(B_1 q\), where \(B_1=-\tfrac12 V''(\tau_{e_1}-\tau_{-e_1})\) with \((\tau_{e_1}q)_i=q_{i+e_1}\). Equality of all curls forces \(B=B_1\), so f=c. The weighted solenoidal equation gives \((B_1 q)\cdot\nabla U(q)=0\) for every q. The quadratic bond contribution vanishes identically because its symmetric Hessian (sum of nearest-neighbor Laplacians on the torus) commutes with \(B_1\). The remaining on-site contribution must satisfy
\[
 \sum_i(q_{i+e_1}-q_{i-e_1})\,W'(q_i)=0 .
\tag{25}
\]
Choose q supported at just two adjacent longitudinal sites \(i,j=i+e_1\), with values x,y. Since \(W'(0)=0\), (25) reduces to \(y W'(x)-x W'(y)=0\) for every x,y. Hence \(W'\) is linear, proving W quadratic. Conversely when both potentials are quadratic, \(c=B_1q\) is weighted solenoidal, its symmetric derivative is zero, and the right side of (7) vanishes. This proves the exact finite-volume strictness statement.

As a check in the harmonic model, (21) vanishes identically, not only in conditional mean, for \(w_f=J\); thus \(AJ=0\), and \((\gamma K-A)J=\gamma J\). Equation (3) reduces to \(\|J\|^2/(nT^2\gamma)\), the classical inverse-friction scaling. Nonquadraticity produces a strict finite-volume difference through the second momentum chaos of the projected force, not through any assumed phonon lifetime.

## 6. Scope and prior

The theorem proves an exact friction law for the equilibrium linear-response coefficient of a uniformly convex pinned stochastic crystal with a reservoir attached to every site, under the assumptions that ensure the thermodynamic limit in [2]. The finite-volume Hilbert argument applies much more generally whenever the stated Sobolev resolvent exists, but we claim the proved lattice uniformity only in the explicit setting above. Neither the vanishing-reservoir regime of a boundary-only model nor nonconvex/unpinned anharmonic transport is implied. No physical experiment or universal monotonicity of the unscaled conductivity is asserted.

References:

[1] F. Bonetto, J. L. Lebowitz, J. Lukkarinen, S. Olla, *Heat conduction and entropy production in anharmonic crystals with self-consistent stochastic reservoirs*, J. Stat. Phys. 134 (2009), 1097–1119. arXiv:0809.0953v2: https://arxiv.org/abs/0809.0953 . In particular actual Eq. (3.20) and the conjecture following it.

[2] B. Stone, *Linear-response Fourier law for uniformly convex anharmonic crystals with self-consistent reservoirs*, 1 January 2027, immutable manuscript: https://github.com/blakestone-x/math/blob/c808375f1fbc133c1c7a56d52d0c74baef7c2a50/Mathematical-Physics/BonettoLebowitzLukkarinenOlla-UniformlyConvexAnharmonicSelfConsistentReservoirs-ExactLinearResponseFourierLimit-20270101/paper.md . Uses the thermodynamic Green–Kubo limit and uniform finite-volume H¹ kinetic mixing, not its nonlinear fixed-bias sequel.

[3] G. A. Pavliotis, *Asymptotic analysis of the Green–Kubo formula*, IMA J. Appl. Math. 75 (2010), 951–967, DOI 10.1093/imamat/hxq039, arXiv:1002.4103: https://arxiv.org/abs/1002.4103 . Classical Stieltjes spectral representation method, §3.

[4] F. Bonetto, J. L. Lebowitz, J. Lukkarinen, *Fourier's law for a harmonic crystal with self-consistent stochastic reservoirs*, J. Stat. Phys. 116 (2004), 783–813. arXiv:math-ph/0307035: https://arxiv.org/abs/math-ph/0307035 .


Independent mathematical audit: combinatorics and discovery reviewers each independently reconstructed the complete finite and thermodynamic proof, including the degenerate kernel quotient, closable graph, exact Hodge representative, first spectral moment, tight measure limit, and finite harmonic characterization. No substantive mathematical gap was identified. Direct source check: Pavliotis [3] actual §3 Eq. (3.8), bounded-operator Proposition 3.2 and the original source [1] Eq. (3.20); [3] is credited for the generic scalar transport transform rather than claimed new. Raw WRS 14,045 and AIRR 5,181 records and targeted current and own repository searches found no exact uniform-volume anharmonic Hodge conductivity characterization; the adjacent classical representation and harmonic result are cited above.

