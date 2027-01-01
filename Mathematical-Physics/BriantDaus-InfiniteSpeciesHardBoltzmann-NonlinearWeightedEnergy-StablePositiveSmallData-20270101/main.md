# Nonlinear hard-potential Boltzmann mixtures with infinitely many species: positive global small-data solutions in weighted Gaussian energy spaces

Blake Stone — 1 January 2027

## Abstract

We prove a nonlinear perturbative Cauchy theorem for the spatially inhomogeneous elastic cutoff hard-potential Boltzmann mixture on a three-dimensional torus, with arbitrary finite, countable or continuous species labels and no lower bound on individual concentrations. The masses lie in a compact positive interval, the symmetric collision-strength kernel has a uniform square-integrable row bound and positive minimal total degree, and angular profiles are uniformly bounded and nondegenerate. Under a positive scalar species-network Poincaré gap, each sufficiently small compatible nonnegative perturbation of the global Maxwellian has a unique positive global solution in a relative Gaussian \(L^2\) spatial Sobolev energy space, converging exponentially. We also prove local energy solvability when the species gap vanishes and necessity of that gap for uniform small-data stability under the other hypotheses. Since the hard collision operator is unbounded in unweighted \(L^2\), the proof uses a form-dual trilinear estimate, a forced linear energy solution map, and a nonlinear free-transport observability argument. A separate self-contained positivity appendix proves the full density is nonnegative via a uniform relative-form-small estimate on equilibrium gain terms and an interaction-picture negative-part chain rule. This extends Briant–Daus's finite-species nonlinear program in the stated Sobolev class, not their mixed-norm velocity-weight threshold or any non-cutoff/large-data theorem.

## 1. Source, model and theorem

Briant–Daus [1], arXiv:1601.00326v3 (29 June 2016), actual Theorem 2.2, printed p.11, establishes the finite-mixture nonlinear close-to-equilibrium theory in mixed \(L_v^1L_x^\infty\) velocity-weighted norm. Their velocity Theorem 3.3 and explicit infinite-species question in Remark 3.7(2), printed p.19, motivated [2]. The companion [3] gives the infinite-species spatial linear theorem (the source's Theorem 4.1 stage), and [4] establishes the all-mass Maxwell spectral and nonlinear results in their specified settings. The present theorem addresses the hard-potential nonlinear perturbative stage under uniform comparable masses, square-integrable species-strength rows and spatial Sobolev energy regularity. Classical finite-mixture perturbation theory [1],[5],[6] and finite-time observability [7] are antecedents; we use them in an exact infinite-species model, without treating its unbounded hard operator as bounded.

Let \((S,\pi)\) be a standard Borel probability species space. A countable mixture with concentrations \(c_i>0\), \(\sum_i c_i=1\), corresponds to \(\pi(\{i\})=c_i\); continuous labels are also allowed. Assume
\[
 0<m_-\le m(s)\le m_+<\infty,\quad w(s,t)=w(t,s)\ge0,\quad
 W_2=\operatorname{esssup}_{s}\left(\int w(s,t)^2\,d\pi(t)\right)^{1/2}<\infty,
 \quad d(s)=\int w(s,t)\,d\pi(t)\ge d_*>0.
\tag{1}
\]
All considered species are active and \(d(s)\le W_2\); no individual concentration or pair strength lower bound is imposed. Inactive species can be removed. Disconnected active networks are allowed, using their actual kernel. Angular kernels \(b_{s,t}(z)\ge0\) are jointly measurable, symmetric in species and bounded by B, with uniform overlap
\[
 \inf_{u,v\in\mathbb S^2}\int_{\mathbb S^2}
 \min\{b_{s,t}(u\cdot z),b_{s,t}(v\cdot z)\}\,d\sigma(z)\ge\kappa>0
\tag{2}
\]
on almost every pair of positive strength. Spherical measure is normalized probability; \(c_{s,t}=\int b_{s,t}(u\cdot v)d\sigma(v)\) is independent of u and in \([\kappa,B]\) on active pairs. Fix \(0<\gamma\le1\), including hard spheres with uniform angular profile.

At equilibrium temperature 1 and mean velocity zero, put \(X=\sqrt{m(s)}v,\ Y=\sqrt{m(t)}v_*\), so the normalized Maxwellian law is standard Gaussian G in dimension three. The actual phase-space density relative to \(\pi\) is \(M_s(v)f_s(x,X)\), with \(M_s(v)=(m(s)/(2\pi))^{3/2}e^{-m(s)|v|^2/2}\). In discrete species multiply by \(c_s\) for the usual species density. Equilibrium is f=1; write \(h=f-1\). For a pair of masses \(m=m(s),n=m(t)\), set
\[
 a=\sqrt{\frac m{m+n}},\quad b=\sqrt{\frac n{m+n}},\quad
 \mu=\frac{mn}{m+n},\quad Z=aX+bY,\quad W=bX-aY,\quad
 X'=aZ+b|W|\omega',\quad Y'=bZ-a|W|\omega'.
\tag{3}
\]
Here b is the scalar mass coefficient, and \(\omega=W/|W|\) off a Gaussian null set. The physical hard kernel is
\[
 k_{s,t}(X,Y,\omega')=\mu^{-\gamma/2}|W|^\gamma
                   b_{s,t}(\omega\cdot\omega') .
\tag{4}
\]
It is exactly invariant under the pre/post change at fixed Z and relative radius: the old and new angular directions carry a symmetric density. The mass factor is uniformly comparable under (1). Define the normalized relative-density collision operator by
\[
\begin{split}
 Q(f,g)_s(X)&=Q^+(f,g)_s(X)-f_s(X)L(g)_s(X),\\
 Q^+(f,g)_s(X)&=\int w(s,t)d\pi(t)\int G(dY)d\sigma(\omega')\,
                                  k_{s,t} f_s(X')g_t(Y'),\\
 L(g)_s(X)&=\int w(s,t)c_{s,t}\mu^{-\gamma/2}
                  \int |W|^\gamma g_t(Y)G(dY)\,d\pi(t).
\end{split}
\tag{5}
\]
The hard-potential equation on the normalized-volume torus \(\mathbb T_L^3\) is
\[
 \partial_t f_s+\frac{X}{\sqrt{m(s)}}\cdot\nabla_x f_s=Q(f,f)_s.
\tag{6}
\]

Define
\[
 H=L^2(\pi\otimes G),\quad H_\gamma=L^2(\langle X\rangle^\gamma\pi\otimes G),
 \quad H_{-\gamma}=H_\gamma^*,\quad \langle X\rangle=\sqrt{1+|X|^2},
\tag{7}
\]
with the H pairing identifying the dual with the reciprocal weight. For \(r>3/2\) spatial Sobolev regularity, put
\[
 {\cal X}=H^r_x(H),\quad{\cal Y}=H^r_x(H_\gamma),\quad
 {\cal Y}^*=H^r_x(H_{-\gamma}),\quad
 {\cal Z}_T=C([0,T];{\cal X})\cap L^2([0,T];{\cal Y}).
\tag{8}
\]
The \({\cal Y},{\cal Y}^*\) pairing uses the Sobolev Fourier weights relative to \({\cal X}\). No velocity derivatives are imposed. A mild energy solution will mean (27) below, the free-transport integral identity in \({\cal Y}^*\); this does not require the hard forcing to be an \({\cal X}\)-valued vector.

By [2], A is the nonnegative self-adjoint negative velocity linearized operator with form \(\mathcal D\), exact kernel \({\cal K}\) and projection P. Its kernel consists of arbitrary species concentrations and the momentum/energy polynomials whose physical coefficient fields have zero differences on the collision graph. The spatial projection in [3] is
\[
 \Pi h=P\int_{\mathbb T_L^3}h(x)\,dx.
\tag{9}
\]
Compatibility \(\Pi h_0=0\) is matching all actual collision invariants with the chosen equilibrium. Define
\[
 {\cal E}_w(F)=\tfrac12\iint w(s,t)|F(s)-F(t)|^2d\pi(s)d\pi(t),\quad
 {\cal I}_w=\ker{\cal E}_w,\quad
 \lambda_w=\inf_{F\notin{\cal I}_w}
 \frac{{\cal E}_w(F)}{\operatorname{dist}_{L^2(\pi)}(F,{\cal I}_w)^2}.
\tag{10}
\]
If \({\cal I}_w=L^2(\pi)\), its quotient gap is \(+\infty\). This is the graph criterion of [2] including disconnected networks.

**Theorem.** Under (1)–(2), \(0<\gamma\le1,\ r>3/2\):

1. On each prescribed finite interval [0,T], sufficiently small \(h_0\in{\cal X}\) admits a unique small mild energy solution \(1+h\) in \({\cal Z}_T\), with locally Lipschitz dependence. It preserves the global Hilbert collision invariants. With nonnegative initial density the full evolving density is nonnegative. The local theorem does not require \(\lambda_w>0\).
2. If \(\lambda_w>0\), there exist \(\epsilon_0,C,\eta>0\) such that all \(h_0\) with \(\Pi h_0=0,\ 1+h_0\ge0\) a.e. and \(\|h_0\|_{\cal X}\le\epsilon_0\) have a unique global energy solution, nonnegative and conserving the matching invariants, satisfying
\[
 \|h(t)\|_{\cal X}\le C e^{-\eta t}\|h_0\|_{\cal X},\qquad
 \int_0^\infty e^{\eta t}\|h(t)\|_{\cal Y}^2dt\le C^2\|h_0\|_{\cal X}^2
\tag{11}
\]
after decreasing the common rate if needed. Uniqueness holds among energy solutions on every finite interval for this initial datum, not only within a globally decaying class.
3. Conversely within (1)–(2), if uniform small-data exponential relaxation of the indicated norm holds for all sufficiently small nonnegative compatible ratios, then \(\lambda_w>0\).

All positive smallness/rate constants are uniform given the stated mass, angular, degree, \(W_2,r,L\) bounds and a positive lower graph-gap bound. In particular infinite complete mixtures with \(0<w_-\le w(s,t)\le w_+\) have the required degrees and scalar gap \(\lambda_w\ge w_-\) by the exact complete-graph variance identity. No lower concentration enters. We do not assert the same hard nonlinear energy solvability when \(d_*\) vanishes or mass ratios leave the compact interval.

The proof is given in §§2–5 below and the associated Appendix P, which contains the relative gain estimate and the full positivity argument (separately preserved with the same source and model). §6 gives necessity.

## 2. Uniform weighted trilinear estimate

For fixed species s,t and a test \(u_s(X)\), Cauchy–Schwarz in the positive collision measure gives
\[
\begin{split}
 &\int k_{s,t}|f_s(X')g_t(Y')u_s(X)|\,dG(X)dG(Y)d\sigma\\
 &\quad\le
 \left(\int k_{s,t}|f_s(X')|^2|g_t(Y')|^2\right)^{1/2}
 \left(\int k_{s,t}|u_s(X)|^2\right)^{1/2}\\
 &\quad\le C
 \big(\|f_s\|_\gamma\|g_t\|_0+
          \|f_s\|_0\|g_t\|_\gamma\big)\|u_s\|_\gamma .
\end{split}
\tag{12}
\]
The integrals on the second line are in normalized Gaussian/angular product measure. Single-species norm \(\|\cdot\|_\gamma\) has weight \(\langle X\rangle^\gamma\). The first square factor is transformed exactly by pre/post balance to incoming product squares, and \(k_{s,t}\le C(1+|X|^\gamma+|Y|^\gamma)\) by the compact mass and angular bounds. Thus that factor squared is at most
\(C(\|f_s\|_\gamma^2\|g_t\|_0^2+\|f_s\|_0^2\|g_t\|_\gamma^2)\).
The other factor squared is at most \(C\|u_s\|_\gamma^2\) by conditional Gaussian integration. This proves (12) on absolute values, so it justifies integration of signed factors as well.

For loss, Gaussian Cauchy–Schwarz gives
\[
 \mu^{-\gamma/2}\int |W|^\gamma |g_t(Y)|G(dY)
         \le C\langle X\rangle^\gamma\|g_t\|_0 .
\tag{13}
\]
After pairing f with u this is bounded by the first term in (12). Integrate either pair bound with w and use \(\int w(s,t)\|g_t\|\,d\pi(t)\le W_2\|g\|\) for either specified velocity weight, then Cauchy–Schwarz in s. For Q and separately \(Q^+\) we obtain
\[
 \|Q(f,g)\|_{H_{-\gamma}}\le
 C(\|f\|_{H_\gamma}\|g\|_H+\|f\|_H\|g\|_{H_\gamma}),\quad
 |L(g)_s(X)|\le CW_2\langle X\rangle^\gamma\|g\|_H .
\tag{14}
\]
These justify the continuous dual-space realization from simple bounded compact-velocity functions. In particular for nonnegative f,g the gain represents a nonnegative function a.e.: its defining nonnegative integrand is locally integrable by (12) tested against bounded nonnegative compact-velocity functions, and that function agrees with its unique dual representation by those tests. The actual expressions used for positivity are therefore meaningful.

The spatial extension is
\[
 \|Q(f,g)\|_{{\cal Y}^*}
 \le C_r(\|f\|_{\cal Y}\|g\|_{\cal X}+
                   \|f\|_{\cal X}\|g\|_{\cal Y}).
\tag{15}
\]
For finite Fourier series apply (14) to each output convolution term. Use
\(\langle k\rangle^r\le C_r(\langle\ell\rangle^r+\langle k-\ell\rangle^r)\),
Young \(\ell^2*\ell^1\), and
\(\sum_k\|f_k\|\le(\sum_k\langle k\rangle^{-2r})^{1/2}\|f\|_{H^r}\)
for the appropriate Hilbert norm on each input, since \(2r>3\). Apply to the two mixed-velocity terms separately and extend by density. This also gives the spatial sup bounds \(\sup_x\|f(x)\|_H\le C_{r,L}\|f\|_{\cal X}\) and its weighted analogue. In particular, if \(N(h)=Q(h,h)\),
\[
 \|Q(h,g)\|_{L^2_t{\cal Y}^*}\le C\|h\|_{{\cal Z}_T}\|g\|_{{\cal Z}_T},\qquad
 \|N(h)(t)\|_{{\cal Y}^*}\le C_N\|h(t)\|_{\cal X}\|h(t)\|_{\cal Y}.
\tag{16}
\]
Here \(\|h\|_{{\cal Z}_T}=\sup_t\|h(t)\|_{\cal X}+\|h\|_{L^2_t{\cal Y}}\).

The exact weak collision identity is
\[
 \langle Q(f,f),\psi\rangle
 =\tfrac12\iint w(s,t)\int k_{s,t} f_s(X)f_t(Y)
     \overline{\psi_s(X')+\psi_t(Y')-\psi_s(X)-\psi_t(Y)}
        \,dG(X)dG(Y)d\sigma\,d\pi(s)d\pi(t).
\tag{17}
\]
For \(f,\psi\in H_\gamma\) its absolute integrability and changes of variables follow from (12)–(14) for each term. Symmetrize the two species pairings in (5) by exchanging s,t and X,Y and reversing the relative directions, which preserves the angular cosine; then pre/post interchange converts the gain product to incoming f and the test sum to outgoing tests. This yields (17). For \(\psi\in{\cal K}\), its difference vanishes collision-almost-everywhere by the exact kernel (all local kernel velocities are Gaussian polynomials, so \(\psi\in H_\gamma\)). Thus \(Q(f,f)\) annihilates every actual invariant. Since \(Q(1,1)=0\), differentiate (17) about \(f=1+\varepsilon h\). Pre/post symmetry changes the test difference sign and the incoming h sum to its outgoing sum; averaging gives minus \(1/4\) times the two collision differences' product, exactly the negative polarized form of [2]. Consequently
\[
 Q(h,1)+Q(1,h)=-A_{\rm f}h
  \quad\text{in }H_{-\gamma},\qquad
 \partial_t h+v\cdot\nabla_xh=-A_{\rm f}h+N(h),
\tag{18}
\]
where \(A_{\rm f}\) is the form operator \(H_\gamma\to H_{-\gamma}\).

## 3. Inhomogeneous linear energy solution map with dual forcing

Let \(\mathfrak a\) denote the polarized velocity form, and use Sobolev Fourier weights to set
\[
 {\cal D}_r(h)=\sum_k\langle k\rangle^{2r}{\cal D}(h_k),\qquad
 \mathfrak a_r(h,u)=\sum_k\langle k\rangle^{2r}\mathfrak a(h_k,u_k).
\tag{19}
\]
Here \(k\in(2\pi/L)\mathbb Z^3\). The microscopic weighted lower bound of [2, Eq. (44)] is
\({\cal D}(h)\ge c d_*\|(I-Q_{\rm loc})h\|_{H_\gamma}^2\),
where \(Q_{\rm loc}\) is the local five-polynomial projection independently for every species, not the collision bilinear operator. Those finite polynomial weighted norms are controlled by their unweighted norms. By the elementary norm triangle and the upper degree form estimate of [2, Eq. (47)],
\[
 \|h\|_{\cal Y}^2\le C_A({\cal D}_r(h)+\|h\|_{\cal X}^2),\qquad
 {\cal D}_r(h)\le C_A'\|h\|_{\cal Y}^2 .
\tag{20}
\]
Only \(d_*>0\) is needed, not a positive graph gap. The velocity form domain in this class is exactly \(H_\gamma\), and \(A_{\rm f}:{\cal Y}\to{\cal Y}^*\) bounded.

The spatial linearized generator and its mode domains were constructed in [3] even without a velocity gap, by degree-weighted forms and clipped transport resolvents. Its semigroup \(S(t)\) is contractive on \({\cal X}\) by Fourier. We construct a bounded linear solution map
\[
 {\cal L}_T(h_0,F)\in {\cal Z}_T,\qquad
 \|{\cal L}_T(h_0,F)\|_{{\cal Z}_T}
 \le C_T(\|h_0\|_{\cal X}+\|F\|_{L^2_t{\cal Y}^*})
\tag{21}
\]
for dual forcing \(F\in L^2([0,T];{\cal Y}^*)\).

First take finite spatial Fourier data with each initial mode in its generator domain, and smooth-in-time finite-mode \({\cal X}\) forcing. These are dense in the specified initial and forcing norms, by generator density, Fourier/time approximation and unweighted velocity space dense in its weighted dual. Their ordinary semigroup forced solutions are differentiable Hilbert paths in the finite mode generator domains (by the standard generator-domain differentiation for smooth forcing). Real pairing mode by mode yields the identity
\[
 \|h(t)\|_{\cal X}^2+2\int_0^t{\cal D}_r(h(s))ds
 =\|h_0\|_{\cal X}^2+2\operatorname{Re}
       \int_0^t\langle F(s),h(s)\rangle_{{\cal Y}^*,{\cal Y}}ds.
\tag{22}
\]
The skew transport cancels; the hard collision is paired via its actual form. By (20), dual Cauchy–Schwarz and Young give
\[
 2|\langle F,h\rangle|\le {\cal D}_r(h)+C(\|F\|_{{\cal Y}^*}^2+\|h\|_{\cal X}^2).
\tag{23}
\]
Gronwall on [0,T] and then (20) give (21). Apply these same bounds to differences of approximants. They converge in the complete \({\cal Z}_T\), defining the bounded linear map. Strong convergence in \(C{\cal X}\) and \(L^2{\cal Y}\), the bounded form and \(L^2\) dual forcing convergence pass (22) to the limit, with time integrals converging uniformly in their upper endpoint. We have not assumed a dual forcing is an \({\cal X}\) vector.

We record the exact interpretation needed for uniqueness and positivity. Let \(U(t)\) be free transport, a strongly continuous unitary group on each of the three spaces, by its Fourier phase \(\exp(-it k\cdot X/\sqrt m)\) and dominated convergence. For the generator-domain approximants test each mode against \(U_k(s-t)u\) with compact-velocity polynomial or bounded-support H tests, as in [3, §4]. Such tests are in the form domain and differentiable in H since the transport is bounded on bounded velocities. The transport terms cancel under their literal multiplier pairing. The resulting identity,
\[
 h(t)=U(t)h_0+\int_0^t U(t-s)(F(s)-A_{\rm f}h(s))\,ds
                     \quad\text{in }{\cal Y}^*,
\tag{24}
\]
first holds against dense bounded-velocity finite-mode tests and thus as a dual identity. Pass to the limit in (24) using convergence of h in \(L^2{\cal Y}\), F in \(L^2{\cal Y}^*\), form-map boundedness and unitary U; finite-time Cauchy–Schwarz gives uniform-in-time convergence in the dual space.

Conversely an \(h\in{\cal Z}_T\) satisfying (24) gives \(U(-t)h(t)\in C{\cal X}\cap L^2{\cal Y}\), with derivative \(U(-t)(F-A_{\rm f}h)\in L^2{\cal Y}^*\). The Hilbert-form chain rule gives (22): time-mollify the interaction-picture path on interior time intervals, use the ordinary Hilbert norm derivative for the smooth paths, and pass strongly in the two time L² spaces for path and derivative. Take endpoints by continuity in \({\cal X}\); the unitaries preserve all weighted norms and pairings. Consequently differences with zero initial and forcing vanish by (23). This proves uniqueness of the energy solution to (24), rather than assuming all dual-forcing solutions are classical. Projecting its zero mode against the velocity kernel \(\psi\in{\cal K}\subset H_\gamma\) gives exact preservation of \(\Pi h\) when F annihilates the stationary space.

## 4. Local energy contraction and uniqueness

Solve
\[
 h={\cal L}_T(h_0,N(h)).
\tag{25}
\]
Equations (16),(21) bound the map by
\(C_T\|h_0\|_{\cal X}+C_TC'_N\|h\|_{{\cal Z}_T}^{\,2}\)
and its Lipschitz constant on a radius-R ball by \(2C_TC'_N R\). For small enough initial norm, contraction on a ball of radius \(2C_T\|h_0\|_{\cal X}\) gives the solution and
\[
 \|h\|_{{\cal Z}_T}\le2C_T\|h_0\|_{\cal X}.
\tag{26}
\]
Differences in the fixed-point equations give locally Lipschitz dependence. This works for every prescribed finite T with T-dependent smallness and does not require \(\lambda_w>0\). By (17),(18),(24), its full relative ratio \(f=1+h\) satisfies
\[
 f(t)=U(t)f_0+\int_0^t U(t-s)Q(f(s),f(s))\,ds
                   \quad\text{in }{\cal Y}^* .
\tag{27}
\]
All full f are in the energy space on finite intervals and the forcing is dual \(L^2\) by (15)–(16). We define this identity as the mild energy equation. Conversely any energy solution of (27) solves (25) by the linear uniqueness above. Equation (17) preserves the global collision invariants by zero-mode testing in (24). In particular matching compatibility is preserved. Equation (22) gives the exact nonlinear energy identity
\[
 n(t)=n(0)-2\int_0^t{\cal D}_r(h(s))ds+
 2\operatorname{Re}\int_0^t\langle N(h(s)),h(s)\rangle\,ds,\qquad
 n(t)=\|h(t)\|_{\cal X}^2 .
\tag{28}
\]
Thus n is absolutely continuous.

For uniqueness among all energy solutions with the sufficiently small initial datum, not merely within the contraction ball, let h,g be two such solutions and z=h−g. Their difference energy identity and (15) give
\[
 |\langle N(h)-N(g),z\rangle|
 \le C\big[(\|h\|_{\cal X}+\|g\|_{\cal X})\|z\|_{\cal Y}^2
       +(\|h\|_{\cal Y}+\|g\|_{\cal Y})\|z\|_{\cal X}\|z\|_{\cal Y}\big].
\tag{29}
\]
On an interval where their \({\cal X}\) norms are uniformly small, absorb the first term into the collision dissipation using (20), at cost of an unweighted norm term. Bound the second by a further suitably small multiple of weighted norm squared plus \(C(\|h\|_{\cal Y}+\|g\|_{\cal Y})^2\|z\|_{\cal X}^2\), and absorb again by (20). The remaining coefficient is integrable in time. Gronwall gives equality for equal initial data. The constructed solution stays strictly within the small ball on the given interval by (26); another energy solution with the same initial datum lies within it initially by continuity. Equality cannot terminate while the constructed solution remains in its interior, again by continuity/restart. This proves uniqueness on that interval, and similarly on every finite interval for the global construction below. Nonnegativity of the full f is proved separately in Appendix P; it uses the exact hard kernel and relative gain estimate instead of a bounded-operator argument.

## 5. Nonlinear observability and fixed-time contraction

Assume \(\lambda_w>0\), and \(\Pi h_0=0\). The exact velocity gap \(g>0\) from [2] and \({\cal K}\subset\operatorname{ran}Q_{\rm loc}\) give
\[
 \|(I-Q_{\rm loc})v\|_H^2\le g^{-1}{\cal D}(v).
\tag{30}
\]
The free-transport estimate [3, Eq. (22)] is, for nonzero k,
\[
 \int_{\mathbb R}\|Q_{\rm loc} U_k(t)v\|_H^2dt
             \le C_Q\sqrt{m_+}|k|^{-1}\|v\|_H^2 .
\tag{31}
\]
It is a direct Gaussian velocity Plancherel bound independent of the species density or number. The pure phase \(U_k(t)\) also preserves the weighted \(H_\gamma\) norm; on the five local polynomial fields this norm is uniformly bounded by the ordinary norm.

For an energy solution of (24), test a fixed mode against a unit \(u\in\operatorname{ran}Q_{\rm loc}\), using the transported polynomial test \(U_k(s-t)u\). The dual equation gives
\[
\begin{split}
 \langle h_k(t)-U_k(t)h_{0,k},u\rangle_H
 &=\int_0^t\langle F_k(s),U_k(s-t)u\rangle ds
       -\int_0^t\mathfrak a(h_k(s),U_k(s-t)u)ds .
\end{split}
\]
This is an exact \(H_{-\gamma},H_\gamma\) pairing. The form Cauchy–Schwarz and upper weighted norm bound give
\[
 \|Q_{\rm loc}h_k(t)\|_H\le\|Q_{\rm loc}U_k(t)h_{0,k}\|_H
     +C_0\int_0^t
       (\mathcal D(h_k(s))^{1/2}+\|F_k(s)\|_{H_{-\gamma}})\,ds .
\tag{32}
\]
It uses no unweighted norm of \(A h_k\). Square this with the factor-two bound, time Cauchy–Schwarz, integrate over [0,T], and sum nonzero k with Sobolev Fourier weights. Using \(K_L=C_Q\sqrt{m_+}L/(2\pi)\) and (31) gives
\[
 \int_0^T\sum_{k\ne0}\langle k\rangle^{2r}\|Q_{\rm loc}h_k(t)\|^2dt
 \le 2K_L n(0)+C_1T^2
       \left(\int_0^T{\cal D}_r(h(t))dt+\int_0^T\|F(t)\|_{{\cal Y}^*}^2dt\right).
\tag{33}
\]
Add the nonzero microscopic parts bounded by (30). For the zero Fourier mode, compatibility persists by (17),(24), so the entire norm of that mode is bounded by the velocity gap. Thus with
\(E_T=\int_0^T{\cal D}_r(h(t))dt,\ H_T=\int_0^T n(t)dt\),
\[
 H_T\le 2K_L n(0)+C_T^{\rm ob}
         (E_T+\int_0^T\|F(t)\|_{{\cal Y}^*}^2dt).
\tag{34}
\]
This is the forced observation estimate uniform across all species and modes, not a bounded-collision perturbation argument.

For the local nonlinear solution put \(F=N(h)\) and \(\epsilon=\sup_{0\le t\le T}\|h(t)\|_{\cal X}\). Equations (16),(20) bound separately the forcing and energy errors:
\[
 \int_0^T\|N(h(t))\|_{{\cal Y}^*}^2dt\le C'\epsilon^2(E_T+H_T),
 \qquad |2\langle N(h),h\rangle|\le C_E\epsilon({\cal D}_r(h)+n(t)).
\tag{35}
\]
Choose fixed \(T=\max(1,8K_L)\). Inserting the first of (35) in (34), shrink \(\epsilon\) to absorb the term with \(\epsilon^2 H_T\), obtaining a fixed constant \(C_H<\infty\) such that
\[
 H_T\le4K_L n(0)+C_H E_T .
\tag{36}
\]
The exact energy identity (28) and the second of (35), with \(C_E\epsilon\le1\), give
\(n(t)\ge n(0)-3\int_0^t{\cal D}_r(h)-C_E\epsilon\int_0^t n(s)ds\).
Integrating this in time,
\[
 (1+C_E\epsilon T)H_T\ge Tn(0)-3T E_T .
\tag{37}
\]
Choose \(\epsilon\) with \(C_E\epsilon T\le1/2\). Combining (36),(37):
\[
 Tn(0)\le6K_L n(0)+(3T+(3/2)C_H)E_T,
 \qquad E_T\ge\theta n(0),\quad
 \theta=\frac{T}{4(3T+(3/2)C_H)}>0,
\tag{38}
\]
since \(T-6K_L\ge T/4\) by the choice of T. Finally the upper direction of the same energy identity gives
\[
 n(T)\le(1+4K_L C_E\epsilon)n(0)
         -[2-C_E\epsilon(1+C_H)]E_T .
\tag{39}
\]
Shrink \(\epsilon\) so the bracket is at least 1 and \(4K_L C_E\epsilon\le\theta/2\). Then \(n(T)\le(1-\theta/2)n(0)\). This is an actual fixed-window nonlinear contraction, with no assumption that S may directly smooth arbitrary dual-space forcing at every time.

Choose the initial norm small enough that the local fixed point of §4 exists on the chosen T and has \(\sup\|h\|\le\epsilon\) by (26), meeting every restriction above and the positivity smallness of Appendix P. The endpoint norm decreases and compatibility persists, so the same construction continues on all successive intervals of length T. Put \(q=\sqrt{1-\theta/2}<1\). For \(t=jT+s,\ 0\le s\le T\), (26) gives \(\|h(t)\|_{\cal X}\le2C_Tq^j\|h_0\|_{\cal X}\) and the weighted \(L^2([jT,(j+1)T];{\cal Y})\) norm is at most the same \(2C_Tq^j\|h_0\|\). Iteration proves (11) by summing those squared estimates with a growing exponential weight less than \(q^{-2j}\). The solution remains inside the small ball globally, so the uniqueness argument of §4 works on every finite interval, and Appendix P establishes its full physical nonnegativity. This proves nonlinear global sufficiency.

## 6. Exact necessity within the positive-degree compact-mass class

Because the local theorem of §4 needs no species Poincaré gap, for each fixed T and direction \(H_0\in{\cal X}\) the small initial perturbation \(\varepsilon H_0\) has the estimate (26) on [0,T]. Its exact relative equation (25), bilinear bound (16) and linear continuity (21) imply
\[
 \|\varepsilon^{-1}h_\varepsilon-{\cal L}_T(H_0,0)\|_{{\cal Z}_T}
 \le C_T'|\varepsilon|\|H_0\|_{\cal X}^2\to0 .
\tag{41}
\]
By linear solution uniqueness, \({\cal L}_T(H_0,0)=S(\cdot)H_0\). Thus this is genuine local differentiability at equilibrium independently of any putative global stability.

Suppose a uniform exponential bound in the first part of (11) holds for all sufficiently small compatible nonnegative data. Fix any bounded real \(H_0\in{\cal X}\) with \(\Pi H_0=0\), choose positive \(\varepsilon\) small enough for both the smallness threshold and \(1+\varepsilon H_0\ge0\), apply the uniform nonlinear inequality, divide by \(\varepsilon\), and use (41) for each finite t. This yields the same uniform linear bound on such bounded admissible tangent directions. We only require this for homogeneous directions to prove necessity. Bounded real homogeneous directions in \({\cal K}^\perp\) are dense there by the bounded exact-moment argument of [4, nonlinear Maxwell paper, §7], which we summarize to show no formal linear signed direction is used: the zero-difference graph coefficient space in any finite equivalent species measure is conditional expectation onto the sigma algebra of measurable events with invariant indicators. Indeed rational sublevel sets of zero-difference finite scalar functions are invariant; simple functions of invariant events have zero differences, and countable approximation proves the converse. Thus for h in the velocity kernel complement, the physical momentum coefficient \(U=u/\sqrt m\) is orthogonal to that sigma algebra in \(L^2(m\,d\pi)\), and energy coefficient orthogonal to it in \(L^2(d\pi)\); constant species coefficients vanish. Approximate U and energy by bounded truncations minus their corresponding conditional expectations, converging in the proper weighted Hilbert spaces and preserving orthogonality. The normalized momentum approximants are bounded since \(m\le m_+\).

For the five orthonormal Gaussian polynomials \(p_i=1,X_1,X_2,X_3,(|X|^2-3)/\sqrt6\), choose bounded exact moment replacements \(q_{j,N}=\chi_N\sum_i(M_N^{-1})_{ij}p_i\), with \(\chi_N=1_{|X|\le N}\), \(M_{ij,N}=\int \chi_Np_i p_jdG\to I\). Then \(\int p_iq_{j,N}dG=\delta_{ij}\) and \(q_{j,N}\to p_j\) in \(L^2(G)\). Use these with the bounded coefficient approximants. Approximate each microscopic residual by bounded truncations, subtract their five residual moment fields times one fixed such bounded basis, killing the moments exactly. These corrections converge to zero since the original residual moments are zero; their coefficients are bounded for each truncation. Combining the approximations gives bounded real directions in \({\cal K}^\perp\) converging in H. No lower mass bound issue arises in the normalized coefficient because the required mass-weighted approximation is in the correct physical norm. All these directions can be scaled to nonnegative full ratios with exactly matching invariants.

For these homogeneous directions the spatial linearized operator is simply \(e^{-tA}\) and spatial Sobolev norm is the ordinary H norm. By density, the inherited uniform bound holds on the entire velocity kernel complement. The spectral theorem for nonnegative self-adjoint A forces a strictly positive velocity gap: otherwise its semigroup norm on that complement is one at every finite t. Under (1), [2] characterizes positive velocity gap precisely by \(\lambda_w>0\). This proves the necessary condition of the theorem, with correct physical tangent domain. The local small-data theory, necessity and sufficiency together provide the exact remaining graph-gap criterion under the stipulated positive degree/compact mass/row-\(L^2\) assumptions. We make no local nonlinear energy claim on the different degree-weighted domain when \(d_*\) vanishes.

## 7. Scope and references

The result proves actual nonlinear positive solutions of (6) with matching collision invariants and small relative Gaussian Sobolev perturbations for arbitrary species spaces, without lower concentrations. The temporal hard weight is integrated in energy, not assumed uniformly at the initial time. The additional Appendix P provides the detailed uniform gain estimate and positivity negative-part proof for the constructed energy solutions. No mixed \(L_v^1L_x^\infty\) velocity-weight threshold, large-data theory, non-cutoff model, arbitrary mass-ratio nonlinear or experimental claim is made.

[1] M. Briant and E. S. Daus, *The Boltzmann equation for a multi-species mixture close to global equilibrium*, arXiv:1601.00326v3, https://arxiv.org/pdf/1601.00326v3 . Actual finite Theorem 2.2, printed p.11, and Theorem 3.3, Remark 3.7(2), printed p.19, Theorem 4.1, printed p.22.

[2] B. Stone, *A uniform cross-collision coercivity estimate and the exact spectral-gap criterion for infinite-species Boltzmann mixtures*, 1 January 2027, immutable text https://github.com/blakestone-x/math/blob/2cc299a7f04573b5a7253f3fef2fb38e5a3fe8d5/Mathematical-Physics/BriantDaus-InfiniteSpeciesBoltzmann-ExactCollisionNetworkSpectralGapCriterion-20270101/paper.md . Exact comparable-mass weighted velocity form and graph criterion.

[3] B. Stone, *Spatial hypocoercivity for infinite gas mixtures: exact collision-network and mass criteria on a torus*, 1 January 2027, https://github.com/blakestone-x/math/blob/044e0a7dac5168db0300e5f86d034c7d1b9fb36c/Mathematical-Physics/BriantDaus-InfiniteSpeciesBoltzmann-TorusLinearizedHypocoercivity-ExactCollisionAndMassCriterion-20270101/paper.md . Exact degree-weighted form domain, mode generators and free-transport local polynomial estimate (22).

[4] B. Stone, companions of 1 January 2027: *Exact six-sector spectral-gap reduction for Maxwell gas mixtures with arbitrary mass distributions and collision networks*, https://github.com/blakestone-x/math/blob/7e076df35ccfb2eb82a8737d7b8c6c1057f86eab/Mathematical-Physics/BriantDaus-Karlin-MaxwellMixtures-ExactSixSectorSpectralGap-ArbitraryMassDistribution-20270101/paper.md ; *Nonlinear Maxwell gas mixtures with infinitely many species: global small-data solvability and an exact uniform stability criterion*, https://github.com/blakestone-x/math/blob/8c91e6774343cd21214ec724ec5858dfb28e72b5/Mathematical-Physics/BriantDaus-InfiniteSpeciesMaxwellBoltzmann-NonlinearGlobalSmallData-ExactUniformStabilityCriterion-20270101/paper.md . The latter bounded-operator nonlinear proof and exact compatible bounded tangent construction in its §7 are explicitly credited.

[5] C. Mouhot and L. Neumann, *Quantitative perturbative study of convergence to equilibrium for collisional kinetic models in the torus*, arXiv:math/0607530, https://arxiv.org/abs/math/0607530 . Classical nonlinear kinetic energy/hypocoercivity theory.

[6] M. Briant, *Stability of global equilibrium for the multi-species Boltzmann equation in \(L^\infty\) settings*, arXiv:1603.01497, https://arxiv.org/abs/1603.01497 . Finite-mixture nonlinear perturbative theory.

[7] D. Han-Kwan and M. Léautaud, *Geometric analysis of the linear Boltzmann equation I. Trend to equilibrium*, arXiv:1401.8227v1, https://arxiv.org/pdf/1401.8227v1 . Classical observability/stability equivalence, actual Appendix A Lemma A.1, and velocity averaging antecedents.

Current exact source [1] and recent broad infinite/countable/continuous species nonlinear kinetic queries were checked. They returned finite-mixture and adjacent kinetic antecedents, not the precise all-species hard theorem here; own broad and raw WRS/AIRR author/source/semantic checks likewise no corresponding prior beyond credited companions. Research audit, 1 January 2027: independent internal mathematical reconstruction of both the energy theorem and required positivity appendix passed; no external peer review is asserted. The Appendix P is a required part of the full proof, not an optional calculation; both exact sources are frozen together.

