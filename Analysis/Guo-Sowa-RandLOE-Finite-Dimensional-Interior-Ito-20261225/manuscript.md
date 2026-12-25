# The multimodal stochastic logistic operator equation is a local Itô process on its interior convergence domain

Independently internally audited mathematical manuscript, 25 December 2026. We address the explicit stochastic-calculus and convergence questions of Qi Guo and Artur Sowa, *An almost-solvable model of complex network dynamics*, arXiv:1903.02396v1 (2019), Russian Journal of Mathematical Physics (2020), DOI10.1134/S1061920820040068, especially Remark 1, Remark 2 and Section IV following Figure 2. We establish a precise analytic-convergence domain and Itô representation for their finite-dimensional multimodal RandLOE. The literal untruncated series is not a globally defined process on every sample path, a separate issue from its local Itô nature. Standard analytic ODE dependence and classical Itô formula are prior tools, not asserted as new. No infinite-dimensional theorem, global continuation across singularities, or real-world network validation is claimed.

## 1. Exact problem and formulation

Fix an integer \(N\ge1\) and define
\[
 \Lambda=\operatorname{diag}(1,1/2,\ldots,1/N),\qquad D=\Lambda^{-1}.
\]
The source's multimodal logistic operator equation, Eq. (9), is
\[
 -z\Lambda F_z=F-F^2,\qquad F(0)=I_N. \tag{1}
\]
Denote \(b_i=e_i v_i^\top\), for \(1\le i\le N\) with \(v_i\) arbitrary column coordinate vectors (on the real parameter space this agrees with the source's row representation), and put \(b_i=0\) for \(i>N\). In complexifying the parameter coordinates we use the transpose, not a conjugate-linear map. Write \(b=(v_1,\ldots,v_N)\in\mathbb C^{N^2}\); real Brownian parameters are the corresponding real slice.

Define \(F_m(b)\) by the source's recurrence Theorem III.1, Eq. (10):
\[
 F_0=I,\quad F_1=b_1,\quad
 F_m=Q_m\sum_{k=1}^{m-1}F_kF_{m-k}+b_m,\qquad m\ge2, \tag{2}
\]
where \(Q_m\) is diagonal with \(Q_m(i,i)=i/(m-i)\) for \(1\le i\le\min(N,m-1)\) and zero otherwise. Thus each \(F_m\) is a polynomial in the entries of \(b\). The source leaves convergence of the series \(\sum F_m z^m\) open and asks in Section IV whether, after replacing the rows \(v_i(t)\) by independent \(N\)-dimensional Brownian motions, its multimodal process is Itô; it ventures the negative hypothesis. We allow a deterministic complex \(C^1\) curve \(z=z(t)\), including the source's two highlighted exponential curves \(e^{-t}\) and \(e^{it}\). Its displayed Eq. (17) uses a fixed exponential coefficient notation; equivalently the summand is \(F_m(b(t))z(t)^m\).

Let \(\rho(b)\in(0,\infty]\) denote the convergence radius in \(z\) of the matrix power series (2), calculated for a fixed parameter vector \(b\) using any norm on the finite-dimensional matrix space. Define
\[
 \mathcal D=\{(b,z):|z|<\rho(b)\}.
\]

**Theorem 1.** For every finite \(N\), \(\rho(b)>0\) for all finite parameter vectors. An explicit sufficient strict convergence test, with the Euclidean operator norm (or any induced ell-p operator norm), is
\[
 B_b(r)=\sum_{i=1}^N\|b_i\|r^i<\frac1{4N}. \tag{3}
\]
Whenever (3) holds,
\[
 \sum_{m\ge1}\|F_m(b)\|r^m
 \ \le\ \frac{1-\sqrt{1-4NB_b(r)}}{2N}. \tag{4}
\]
The full interior domain \(\mathcal D\) is open in \(\mathbb C^{N^2+1}\), and the sum \(F(b,z)=\sum_{m\ge0}F_m(b)z^m\) is jointly holomorphic there. It solves (1). On every compact subset of \(\mathcal D\) the series for \(F\) and all finite orders of derivatives in \(b,z\) converge uniformly.

**Theorem 2.** Let \(W_{ij}\) be independent standard real Brownian motions from zero, \(b_i(t)=e_i(W_{i1}(t),\ldots,W_{iN}(t))\), and \(z\) deterministic \(C^1\). Put \(X_t=F(b(t),z(t))\) whenever \((b(t),z(t))\in\mathcal D\). Then almost surely this domain contains an initial time neighborhood of zero, and \(X\) is a continuous local Itô process up to its first exit from \(\mathcal D\); the same Itô formula holds locally on every later interior convergence interval. On the interior,
\[
 dX_t=\sum_{i,j=1}^N F_{b_{ij}}(b(t),z(t))\,dW_{ij}(t)
 +\left[z'(t)F_z(b(t),z(t))+
        \tfrac12\sum_{i,j=1}^N F_{b_{ij}b_{ij}}(b(t),z(t))\right]dt. \tag{5}
\]
Here \(b_{ij}\) denotes the scalar coordinate of the row parameter \(v_i\) at position \(j\). The statement uses real parameter derivatives of the holomorphic extension; a complex matrix process is interpreted as its real and imaginary coordinates. Formula (5) applies by localization, and no value is assigned on the convergence boundary by this theorem.

**Theorem 3.** At each deterministic \(t>0\) with \(z(t)\ne0\), the untruncated series fails to converge with strictly positive probability. In particular it is incorrect to treat (17) as a globally defined finite matrix Itô process on all deterministic times without a domain qualification or some additional continuation rule. This divergence does not contradict Theorem 2. For an exponentially damped path \(z(t)=e^{-(\alpha+i\beta)t}\) with \(\alpha>0\), however, almost surely there is a finite random \(T\) such that (3) holds at every \(t\ge T\); in particular the series converges for all sufficiently large times and \(X_t\to I\) almost surely. Itô formula (5) holds on its interior domain there as well. The random threshold need not be a stopping time, and we make no such assertion.

## 2. Convergence with a deterministic majorant

For every \(m\ge2\), \(\|Q_m\|\le N\) in the Euclidean operator norm, because an active index satisfies \(i\le N\) and \(m-i\ge1\); in this proof take that norm. Formulae (3)–(4) as written also hold with any induced \(\ell^p\) operator norm, for which a diagonal operator norm is its largest absolute diagonal entry. For a different submultiplicative norm, replace \(N\) throughout the sufficient test and bound by \(\sup_m\|Q_m\|<\infty\), using finite-dimensional norm equivalence. We do not need norm independence of the explicit constant, only that of the convergence radius.

The scalar formal series \(A_b(r)=\sum_{m\ge1}a_m r^m\) with nonnegative coefficients determined by
\[
 A_b=B_b+N A_b^2,\qquad A_b(0)=0, \tag{6}
\]
has coefficient recurrence \(a_1=\|b_1\|\) and \(a_m=\|b_m\|+N\sum_{k=1}^{m-1}a_ka_{m-k}\), with zero missing \(b_m\). Induction from (2) gives \(\|F_m\|\le a_m\). By the binomial series for \(\sqrt{1-4NB_b(r)}\), the formal solution in (6) is analytic and equals the right side of (4) whenever \(4NB_b(|r|)<1\); its coefficients are nonnegative by the recurrence. This proves (3)–(4), positive radius for all finite \(b\), and local uniform convergence on a neighborhood of \(z=0\) uniformly for \(b\) in any bounded parameter set.

Each \(F_m(b)\) is a holomorphic polynomial. Hence the preceding normal convergence ensures joint holomorphy in \(b,z\) on these local product neighborhoods, including derivatives by local Cauchy estimates. Comparing power-series coefficients verifies equation (1): at degree \(m\), the coefficient condition is
\[
 (m\Lambda-I)F_m=\sum_{k=1}^{m-1}F_kF_{m-k}.
\]
For an active row \(i<m\), \(m/i-1>0\) and its inverse is \(i/(m-i)\) as in (2). The resonant row \(i=m\le N\) has zero forcing because each \(F_k\) with \(k<m\) has range contained in the first \(k\) rows, inductively. Rows \(i>m\) of the forcing and of \(F_m\) vanish. Thus (2) indeed fulfills every row, including the resonant ones, and the convergent series solves (1). Conversely this comparison also identifies its prescribed coefficients \(b_m\) uniquely for a holomorphic solution with \(F(0)=I\).

## 3. The interior convergence domain is jointly analytic

It is not enough to use a local majorant near zero if the original power series converges in the interior of a larger disk. We prove that these larger interiors form one open analytic domain. Fix \(b^0\) and \(z^0\) with \(|z^0|<\rho(b^0)\). Choose a radius \(R\) with \(|z^0|<R<\rho(b^0)\). The series for \(F(b^0,\zeta)\) is holomorphic and bounded for \(|\zeta|\le R\). Choose \(s_0\in(0,1)\) so small that (3) holds strictly for \(r=s_0R\), uniformly for \(b\) in some fixed neighborhood of \(b^0\). This is possible by polynomial \(B_b\) and boundedness of the neighborhood.

For \(s\in[s_0,1]\) and \(|\zeta|\le R\), solve the finite-dimensional matrix ODE
\[
 \frac{dY}{ds}=\frac{D}{s}(Y^2-Y),\qquad
 Y(s_0;b,\zeta)=F(b,s_0\zeta). \tag{7}
\]
For \(b=b^0\), \(Y(s;b^0,\zeta)=F(b^0,s\zeta)\) is a solution for every \(\zeta\) in the closed disk, by (1) and chain rule; at \(\zeta=0\) it is the constant \(I\). All of these reference solutions are uniformly bounded on the compact cylinder. The right side of (7) is a polynomial in \(Y\) with a uniformly bounded time coefficient \(1/s\). On a fixed matrix ball containing the reference trajectories with a margin of one, it has a finite uniform Lipschitz constant \(L\). Uniform continuity of the small-germ initial condition in \(b\), on the compact \(\zeta\)-disk, makes
\[
 \sup_{|\zeta|\le R}\|Y(s_0;b,\zeta)-Y(s_0;b^0,\zeta)\|<\tfrac12e^{-L}.
\]
The usual Gronwall estimate up to the first time the perturbed trajectory leaves the radius-one tube gives a difference \(<1/2\) all the way to \(s=1\). By the ordinary continuation theorem (bounded solution of locally Lipschitz finite ODE on a compact time range), all these perturbed trajectories therefore exist on \([s_0,1]\). They are uniformly bounded. This yields the same neighborhood of \(b^0\) simultaneously for all \(|\zeta|\le R\).

The mapping \((b,\zeta)\mapsto Y(s;b,\zeta)\) is holomorphic on this neighborhood times the open disk \(|\zeta|<R\). For completeness, subdivide the compact \(s\)-interval into finitely many intervals so short that Picard integration of the analytic polynomial right-hand side is uniformly contracting on a matrix ball just larger than the bounded trajectories. With holomorphic initial value, every Picard iterate is holomorphic in the parameters (integration over real \(s\) preserves holomorphy, by uniform local bounds), and the uniform limit is holomorphic. Induct over the subdivisions. On the small \(\zeta\)-disk where the original series converges, \(F(b,s\zeta)\) is a solution to (7), so uniqueness identifies \(Y(1;b,\zeta)=F(b,\zeta)\) there. The holomorphic function \(Y(1;b,\cdot)\) on the disk \(|\zeta|<R\) thus has Taylor coefficients at zero exactly \(F_m(b)\). Its Taylor series converges throughout that disk, so \(\rho(b)\ge R>|z^0|\) throughout the neighborhood. This both proves openness of \(\mathcal D\) and identifies \(F\) with this jointly holomorphic map locally at \((b^0,z^0)\).

To justify uniform derivative-series convergence on arbitrary compact subsets, cover a given compact subset of \(\mathcal D\) by finitely many smaller product neighborhoods of the form just constructed, with the \(b\)-closure inside the corresponding parameter neighborhood and \(|z|\le R_1<R\). On each, a circle of radius \(R_2\) with \(R_1<R_2<R\) and compact \(b\)-range has bounded \(\|F(b,\zeta)\|\). Cauchy's coefficient bound is \(\|F_m(b)\|\le K R_2^{-m}\), uniform over that \(b\)-range. Shrink the parameter neighborhood once more and apply Cauchy's estimates in \(b\) to the polynomial coefficients to obtain identical geometric falloff for each fixed parameter derivative. Derivatives in \(z\) add only powers of \(m\) and fixed radius factors; uniform convergence follows on the smaller product. Finite cover completes the proof.

## 4. Itô differential and recursive coefficients

In the finite source dimension the random input \(b(t)\) is the vector of \(N^2\) independent Brownian entries. At \(t=0\) it vanishes, all \(F_m(0)=0\) for \(m\ge1\), and \(\rho(0)=\infty\). By openness and path continuity, the first exit time
\[
 \tau=\inf\{t\ge0:(b(t),z(t))\notin\mathcal D\}
\]
is strictly positive a.s. (with infinite exit allowed). Since \(\mathcal D\) is open and the path is continuous adapted, the exit is a stopping time in the usual Brownian filtration. On this stochastic interval the real and imaginary components of \(F\) are smooth functions of the Brownian inputs and deterministic time. Stop inside compact neighborhoods exhausting the open domain, and apply the ordinary multivariate Itô formula. Independent Brownian quadratic variations are exactly \(dt\) on each coordinate, zero for cross coordinates; the deterministic \(C^1\) time curve contributes no quadratic variation. This is (5), localized strictly before exit. The same argument applies on any later stopping interval contained in the open domain, not requiring continuation through an undefined gap. More generally the inverse image of \(\mathcal D\) is an open set of times in the relative time line; each point lies locally in such a neighborhood for applying Itô. At \(z\ne0\), equation (1) also identifies
\[
 z'F_z=\frac{z'}{z}D(F^2-F).
\]
At \(z=0\) the analytic derivative in (5) is used directly; there is no singularity in the series derivative itself.

The diffusion and drift coefficients in (5) are explicitly obtainable from the same polynomial recurrence, so no closed-form resolvent is necessary. For a scalar parameter index \(u=(i,j)\), let \(E_u=e_i e_j^\top\) and let \(D_uF_m=\partial F_m/\partial b_{ij}\), \(D_{uu}F_m=\partial^2 F_m/\partial b_{ij}^2\). For \(m\ge1\) use
\[
 \begin{aligned}
 D_u F_m&=Q_m\sum_{k=1}^{m-1}
     [(D_u F_k)F_{m-k}+F_k(D_u F_{m-k})]
       +{\bf1}_{m=i}E_u,\\
 D_{uu} F_m&=Q_m\sum_{k=1}^{m-1}
     [(D_{uu}F_k)F_{m-k}
       +2(D_u F_k)(D_u F_{m-k})+F_k(D_{uu}F_{m-k})].
 \end{aligned} \tag{8}
\]
At \(m=1\) the sums are empty, so no \(Q_1\) is needed; \(F_0=I\) has zero parameter derivatives. The first line differentiates the linear free term \(b_m\); the second has no such derivative. Theorem 1 justifies summing these derived coefficient series with \(z^m\), and the \(z\)-derivative series with \(mz^{m-1}\), uniformly on compact parts of \(\mathcal D\). Equation (5) is consequently an exact finite-dimensional Itô representation with convergent coefficient sums, not an approximation based on finitely many simulated terms.

The original hypothesis of failure of the Itô property due to the absence of a closed form is therefore false on the entire strict convergence domain. It is important not to confuse this local fact with global existence, which was not proved by the source's unimodal theorem either (there a resolvent can meet its poles).

## 5. Fixed-time divergent event and damped late-time convergence

Fix deterministic \(t>0\) with \(z(t)\ne0\). On the event that every scalar Brownian entry at time \(t\) is positive, all \(b_i(t)\) are entrywise nonnegative. Since every \(Q_m\) in (2) has nonnegative diagonal entries on its active rows, induction gives all \(F_m\) entrywise nonnegative and in fact \(F_m\ge b_1^m\) entrywise for every \(m\ge1\): the assertion is exact at \(m=1\); if it holds through \(m-1\), the sum in (2) dominates \((m-1)b_1^m\), which is supported on row one and multiplication by \(Q_m\) divides that row by \(m-1\). The added \(b_m\) is nonnegative. This is also consistent with the source's already observed coefficient \(b_1^m\) in (14).

The event
\[
 \{W_{11}(t)>|z(t)|^{-1},\quad W_{ij}(t)>0\text{ for all }(i,j)\ne(1,1)\}
\]
has positive probability by independent nondegenerate normal coordinates. On it the absolute value of the \((1,1)\)-entry of the \(m\)-th series term is at least \((|z(t)|W_{11}(t))^m\), which grows without bound. The terms therefore do not tend to zero. A damped path with arbitrarily large fixed positive damping rate does not remove this positive-probability fixed-time failure, nor does changing the complex phase. This establishes Theorem 3's non-global qualification without requiring a classification of singularities at the radius or of analytic continuation.

For \(z(t)=e^{-(\alpha+i\beta)t}\), \(\alpha>0\), every Brownian coordinate grows at most linearly eventually a.s. (the usual Brownian strong law \(W(t)/t\to0\)). As there are finitely many coordinates, \(\|b_i(t)\|=O(t)\) eventually on a common probability-one event. Thus
\[
 B_{b(t)}(|z(t)|)=O\!\left(t\sum_{i=1}^N e^{-i\alpha t}\right)
                 =O(t e^{-\alpha t})\ \longrightarrow0.
\]
Uniformly for all large enough \(t\) this satisfies (3), not merely along a countable sequence of times. Bound (4) gives \(\|X_t-I\|=O(t e^{-\alpha t})\to0\) there. This provides rigorous eventual convergence and damping for the actual infinite series in the stochastic model, contrasting with the source's numerical evidence. It is compatible with the positive probability of undefined intermediate times, because the eventual threshold is random and not uniformly bounded by a deterministic horizon.

## 6. Scope and prior record

The exact primary arXiv version, https://arxiv.org/pdf/1903.02396, Section III Theorem III.1 Eq.10, Remark 1 explicitly leaving convergence open, Section IV Remark 2 and explicit question after Figure 2 physical p7, and Section V disclaimer were checked directly. Indexed published-version text (journal DOI10.1134/S1061920820040068) repeats the same questions. The source already identifies the unimodal resolvent's local Itô formula and the coefficient \(b_1^m\) in (14); we claim neither as new. The new answer is convergence via a majorant for finite dimension, analytic dependence throughout the entire strict radius domain, the local Itô formula for the genuinely multimodal process, and the precise fixed-time obstruction and damped eventual convergence. We do not assert the series lives on its convergence boundary, uniquely extends beyond its Taylor radius, or that an arbitrary continuation is a global semimartingale. Analytic ODE theory, Itô formula, classical Brownian growth, and scalar quadratic majorants are standard.

Direct internal GitHub source-ID search was zero. WRS direct catalogue (12,447 works) exact 1903.02396, “multimodal RandLOE Ito process”, “logistic operator equation multimodal convergence” all zero. Direct EvidencePress releases catalog contained no RandLOE. Indexed conventional title/author/DOI, ReductionResearch and alternate independent-catalog queries found the primary article and mirrors rather than a matching result. These checks remain provisional; no claim of guaranteed priority, external human peer review, or Lean verification.

## 7. Independent review and version record

The mathematical content of this reviewed version is unchanged from the frozen candidate (18185 bytes, SHA-256 `4650efc3e75b20945e63d779b27cade81b1a5b5637325c9cd9420c94c928a860`). Two separate internal mathematical reviewers, not the composing author, passed the exact original proof. The first checked the majorant, analytic full-domain ODE dependence, all differentiated series, stochastic representation up to interior exit, divergent event and damping. Its exact receipt was 6581 bytes, SHA-256 `23f515fda47726cc030274702acd3e2dc96c035510a10b87fc688ad21599d08c`. The research director independently checked the same mathematical statements and recorded a 3120-byte PASS receipt. These are internal mathematical reviews, not independent human-expert acceptance or a formal Lean certificate. The changes in this version are review-status and provenance only.

**End of internally reviewed manuscript.**
