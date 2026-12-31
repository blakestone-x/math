# Unshifted bounded holomorphic calculus and spectral independence for weighted rough-domain Laplacians with arbitrary UMD coefficients

## 1. Statement and source

N. Lindemulder, E. Lorist, F. B. Roodenburg and M. Veraar, *Functional calculus on weighted Sobolev spaces for the Laplacian on rough domains*, Journal of Differential Equations 454 (2026), 113884, https://doi.org/10.1016/j.jde.2025.113884; arXiv:2507.13478v2 (5 December 2025), https://arxiv.org/html/2507.13478v2, Definition 6.1, Theorems 6.2–6.5 and Remark 6.6(1), establish arbitrary-small-angle bounded holomorphic calculus for sufficiently shifted operators in vector-valued weighted Sobolev spaces, but remove the shift in general only for scalar coefficients. Remark 6.6(1) explicitly asks for the unshifted result with general UMD coefficient spaces (Dirichlet and Neumann modulo constants). Their Corollary 6.10 gives the base weighted Lebesgue Dirichlet result by positive tensor extension; the remark and Remark 6.12 discuss the base Neumann case. The gap for higher weighted Sobolev spaces is addressed here by recovering the spectrum through a positive compact semigroup approximation at the base level and lifting it by analytic smoothing between levels. No high-order boundary heat-kernel derivative estimates are needed.

Theorem. Let \(X\ne\{0\}\) be a complex UMD Banach space, \(1<p<\infty\), and \(\Omega\subset\mathbb R^d\) a bounded domain (in particular connected), writing \(\delta(x)=\operatorname{dist}(x,\partial\Omega)\).

(D) Assume \(\Omega\) is \(C^{1,\lambda}\), \(0\le\lambda\le1\), and
\[
 (1-\lambda)p-1<\gamma<2p-1,\qquad \gamma\ne p-1.
\]
For every integer \(k\ge0\), let \(A_{k}=-\Delta_{\rm Dir}\) on \(E_k=W^{k,p}(\Omega,\delta^{\gamma+kp};X)\), with domain \(W^{k+2,p}_{\rm Dir}(\Omega,\delta^{\gamma+kp};X)\) in the precise sense of source Definition 6.1(1). Its spectrum equals that of the usual scalar Dirichlet Laplacian on \(L^2(\Omega)\), denoted \(\Lambda_D\subset(0,\infty)\). If \(\lambda_D=\min\Lambda_D\), then for every real \(\mu>-\lambda_D\), \(\mu+A_k\) has bounded \(H^\infty\)-calculus of angle zero.

(N) Assume \(\Omega\) is \(C^{1+j,\lambda}\), \(j\in\{0,1\}\), \(0<\lambda\le1\), and
\[
 (1-\lambda)p-1<\gamma<p-1.
\]
For every \(k\ge0\), let \(A_{k,j}=-\Delta_{\rm Neu}\) on \(E_{k,j}=W^{k+j,p}(\Omega,\delta^{\gamma+kp};X)\), with domain \(W_{\rm Neu}^{k+j+2,p}\) with the same weight, as in source Definition 6.1(2). Its spectrum equals the scalar \(L^2\) Neumann spectrum \(\Lambda_N\subset[0,\infty)\). The quotient operator \(\bar A_{k,j}\) of Definition 6.1(3), modulo constant \(X\)-valued functions, has spectrum \(\Lambda_N\setminus\{0\}\). For \(\lambda_N=\min(\Lambda_N\setminus\{0\})\), every real \(\mu>-\lambda_N\) gives bounded \(H^\infty\)-calculus of angle zero for \(\mu+\bar A_{k,j}\). Also every real \(\mu>0\) gives this conclusion on the full space, without quotienting.

The spectra here are sets; vector-valued eigenspaces are generally not finite dimensional. The H∞ assertion means bounded calculus on every strictly positive sector angle, with constants allowed to depend on that angle and the problem parameters. This resolves the unshifted cases posed in the cited remark, and extends the spectral statements and allowed shift intervals of the source's scalar Theorems 6.4–6.5 to general UMD spaces. The proof uses their already established sufficiently shifted results, not a replacement for the rough-domain localization theory.

## 2. A tensor spectrum lemma

Let \(E=L^p(M,\nu)\), \(1<p<\infty\), and \(E_X=L^p(M,\nu;X)\), for a nonzero complex Banach space \(X\). If \(T\) is positive on scalar \(E\), its tensor \(T_X=T\otimes I_X\) defined on finite tensors extends boundedly and \(\|T_X\|=\|T\|\). Indeed the pointwise bound \(\|T_X f\|_X\le T(\|f\|_X)\) follows first for simple functions by positivity and the triangle inequality, and equality of norms is tested on \(f\otimes x\) for a unit vector. Finite rank scalar operators also extend boundedly, since each has the form \(f\mapsto\sum_{\ell=1}^m u_\ell\int g_\ell f\,d\nu\), where \(u_\ell\in E\), \(g_\ell\in L^{p'}(\nu)\); Bochner integration defines each coefficient.

Suppose \(T_X\) is a bounded tensor extension of \(T\), and there are finite rank scalar operators \(F_n\) with
\[
 \|T-F_n\|_{\mathcal L(E)}+\|T_X-(F_n)_X\|_{\mathcal L(E_X)}\longrightarrow0.
\]
Then
\[
 \sigma(T_X)\setminus\{0\}=\sigma(T)\setminus\{0\}. \tag{2.1}
\]
Proof: fix \(z\ne0\), choose one \(F=UV\) with \(U:\mathbb C^m\to E\), \(V:E\to\mathbb C^m\) and \(R=T-F\) so that the norms of both \(R,R_X\) are strictly smaller than \(|z|\). Factor \(z-T=(z-R)(I-(z-R)^{-1}UV)\). The second factor is invertible exactly when \(I_m-V(z-R)^{-1}U\) is invertible: this follows from the elementary inverse identity for \(I-AB\) and \(I-BA\). The same factorization holds on \(E_X\) with the middle finite-dimensional space replaced by \(X^m\). The matrix \(I_m-V_X(z-R_X)^{-1}U_X\) is the scalar matrix just written, tensored with \(I_X\), by the Neumann series and finite-tensor identities. It is invertible exactly when the scalar matrix is invertible: an inverse scalar matrix gives an inverse on \(X^m\), while any nontrivial scalar null vector tensored with a nonzero \(x\in X\) gives a nontrivial null vector. Both first factors \(z-R\) and \(z-R_X\) are invertible by their Neumann series. This establishes (2.1), without any approximation property of \(X\). In particular \(T_X\) need not be compact.

## 3. Positive compact heat semigroups have the required finite rank approximations

Consider either boundary condition at base level \(E=L^p(\Omega,\delta^\gamma)\) (for Neumann take \(k=j=0\), permitted also on a \(C^{2,\lambda}\)-domain). The scalar semigroup \(S(t)=e^{-tA}\) is analytic and has compact resolvent by the proof of source Theorems 6.4–6.5 in §6.3: \(W^{2,p}_{BC}(\delta^\gamma)\hookrightarrow W^{1,p}(\delta^\gamma)\hookrightarrow L^p(\delta^\gamma)\) with compact final embedding. Thus \(S(t)\) is compact for every \(t>0\), since \(S(t)\) maps \(E\) boundedly into \(D(A)\) with graph norm and the latter embeds compactly. It is positive and consistent with the usual scalar \(L^2\) heat semigroup by source Lemmas 6.14–6.15 (resolvent consistency at sufficiently large positive real arguments gives semigroup consistency by the exponential approximation formula). The scalar \(L^2\) heat semigroups are positive, from their Dirichlet forms. To pass positivity to all weighted \(E\), approximate nonnegative data by their bounded interior truncations, in \(E\cap L^2\). This dense intersection exists even when \(\gamma>p-1\).

For fixed \(t>0\), let \(M_\varepsilon\) multiply by the indicator of the compact interior set \(K_\varepsilon=\{x\in\Omega:\delta(x)\ge\varepsilon\}\). Multipliers \(I-M_\varepsilon\) tend strongly to zero on \(E\) and on its dual \(L^{p'}(\delta^\gamma)\), and have norm at most one. Compactness of \(S(t)\) and of its adjoint therefore gives
\[
 \|(I-M_\varepsilon)S(t)\|\to0,\qquad \|S(t)(I-M_\varepsilon)\|\to0. \tag{3.1}
\]
For the first assertion apply uniformly bounded strong convergence on the relatively compact image of the unit ball; for the second apply the same to the adjoint and use equality of adjoint operator norms. The difference
\[
 S(t)-M_\varepsilon S(t)M_\varepsilon
  =(I-M_\varepsilon)S(t)+M_\varepsilon S(t)(I-M_\varepsilon)
\]
is a sum of two positive scalar operators with norms tending to zero. By positivity's tensor bound, (3.1) therefore also controls the norm of this difference after tensor extension to \(E_X\).

The truncated operator \(M_\varepsilon S(t)M_\varepsilon\) has a bounded continuous heat kernel on \(K_\varepsilon\times K_\varepsilon\), relative to Lebesgue measure, and hence a continuous kernel relative to \(\delta(y)^\gamma dy\) after division by \(\delta(y)^\gamma\). One can see the needed interior kernel property without any rough-boundary derivative estimate. For the usual scalar \(L^2\) heat semigroup, spectral calculus of the nonnegative self-adjoint form operator gives bounded maps \(S_2(t/2):L^2\to D(A_2^m)\) for every integer \(m\). Since \(A_2\) acts as \(-\Delta\) in the interior, iterated interior elliptic estimates and Sobolev embedding show that \(S_2(t/2):L^2\to C^1\) is bounded on each compact subset of the interior (take sufficiently large \(m\) and finitely many nested interior neighborhoods). Evaluation at \(x\) is consequently a bounded functional on \(L^2\), represented by a vector \(h_x\in L^2\) depending continuously on \(x\) in \(L^2\)-norm, since the local uniform \(C^1\) estimate controls differences of evaluations. Self-adjointness and the semigroup law give the kernel of \(S_2(t)\) at \(x,y\) as the corresponding \(L^2\) inner product of \(h_x,h_y\); it is jointly continuous on compact interior products. Consistency shows that this is the kernel of the truncated weighted operator, first on the bounded interior data and then by \(L^p\)-density. Thus no assertion of continuity of the kernel up to \(\partial\Omega\) is required.

On \(K_\varepsilon\times K_\varepsilon\), approximate this continuous kernel uniformly to accuracy \(\eta\) by a function constant on the rectangles of a finite measurable partition, possible by compact uniform continuity. The resulting integral operator is finite rank, and the error's norm on both \(E\) and \(E_X\) is at most \(\eta\,\nu(K_\varepsilon)\), by Hölder's inequality, where \(d\nu=\delta^\gamma dx\) and the kernel approximation is relative to \(\nu\). The weighted measure is finite on every \(K_\varepsilon\). Combining with (3.1), first \(\varepsilon\downarrow0\) then arbitrarily fine kernel discretization, proves the finite rank approximation hypothesis of §2 for \(S(t)\) and its positive tensor extension.

## 4. Base vector Laplacians and their spectra

Let \(A_X=-\Delta_{BC}\) on \(E_X=L^p(\Omega,\delta^\gamma;X)\), with the domain prescribed by source Definition 6.1 for \(k=j=0\). By Theorem 6.2 or 6.3, a sufficiently shifted \(A_X\) is sectorial with angle less than \(\pi/2\), densely defined, and therefore \(-A_X\) generates an analytic semigroup. Its semigroup is the tensor extension of the scalar semigroup \(S(t)\). In fact, for large real \(a>0\), scalar and vector resolvents satisfy
\[
 (a+A_X)^{-1}(f\otimes x)=((a+A)^{-1}f)\otimes x,\quad f\in E,\ x\in X.
\]
The right side is in the vector domain by the source test-function closure/trace characterization (scalar test approximations tensored with \(x\)), and solves the resolvent equation, so uniqueness proves the identity. The exponential approximation formula for the two semigroups proves the identity at positive times on simple tensors, and boundedness and density extend it. Positivity is used here on the scalar space, not assumed on \(X\).

For every \(t>0\), (2.1) applied to §3 shows
\[
 \sigma(e^{-tA_X})\setminus\{0\}
     =\sigma(e^{-tA})\setminus\{0\}
     =\{e^{-t\lambda}:\lambda\in\Lambda_{BC}\}. \tag{4.1}
\]
The second equality is analytic semigroup spectral mapping for the scalar operator and its known discrete real spectrum. The spectral inclusion \(e^{-t\sigma(A_X)}\subseteq\sigma(e^{-tA_X})\) now proves that every \(z\in\sigma(A_X)\) is real: \(e^{-tz}\) is positive real for every \(t>0\). Taking \(t=1\) in (4.1) then gives \(z\in\Lambda_{BC}\). Conversely every scalar eigenfunction \(u\) from the source scalar Theorems 6.4–6.5 is in the scalar weighted domain, hence \(u\otimes x\) for any nonzero \(x\in X\) belongs to the vector domain and remains an eigenfunction. Thus the generator spectra agree exactly.

For Neumann, \(\gamma<p-1\) ensures that the mean projection \(Pf=|\Omega|^{-1}\int_\Omega f(x)\,dx\) (viewed as a constant function) is bounded on \(E_X\). Indeed \(\int_\Omega\delta^{-\gamma/(p-1)}dx<\infty\) follows from Lipschitz boundary charts, and Hölder's inequality yields the Bochner \(L^1\) embedding. By scalar consistency with the \(L^2\) semigroup, \(P\) commutes with \(S(t)\), and \(S(t)P=P\); initially on the dense common scalar space, and then on tensor finite sums and all \(E_X\). Thus the quotient by constants is isomorphic to \(\ker P\) with its inherited norm and generator restricted to it. Apply the tensor approximation in §3 instead to \(S(t)-P\), subtracting the rank-one scalar map \(P\) from each finite rank approximant; its extension is \(S_X(t)-P_X\). On the scalar space the nonzero spectrum of \(S(t)-P\) is exactly \(\{e^{-t\lambda}:\lambda\in\Lambda_N\setminus\{0\}\}\), by the source scalar quotient Theorem 6.5(3) and analytic spectral mapping. The same spectrum equality (2.1) holds on the vector base. Since \(S_X(t)-P_X\) is zero on constants and equal to \(S_X(t)\) on the complemented kernel, its nonzero spectrum equals the spectrum there with zero omitted. The spectral inclusion argument proves that the vector quotient generator has no spectral values outside \(\Lambda_N\setminus\{0\}\); mean-zero scalar eigenfunctions tensored by nonzero vectors prove the reverse inclusion. This explicitly excludes a possible nonconstant zero spectral mode; no claim of compactness on the vector space is used.

## 5. Lifting the spectrum to all higher weighted Sobolev levels

The direct weighted embedding needed below is
\[
 W^{s+1,p}(\Omega,\delta^{\beta};X)
 \hookrightarrow W^{s,p}(\Omega,\delta^{\beta-p};X),
 \qquad \beta>p-1,\ s\in\mathbb N_0. \tag{5.1}
\]
It follows from the usual Hardy inequality on a bounded Lipschitz domain (source Lemma 3.2(2), Corollary 3.4 and its application to bounded domains in the proof of Lemma 6.14). For clarity the bounded-domain first-order inequality can be obtained by flattening Lipschitz graph boundary charts using only first derivatives and vertical distance comparable to \(\delta\), multiplying by cutoffs and applying one-dimensional Hardy to the norm of the Bochner function along vertical lines; the interior part has weights bounded above and below. Apply this first-order inequality separately to all weak derivatives of order at most \(s\). Thus no higher derivatives of a Lipschitz chart are needed to deduce (5.1) for arbitrary \(s\). The weight exponents in an adjacent-level comparison are \(\beta=\gamma+(k+1)p>p-1\), since \(\gamma>-1\), and there is no boundary trace requirement for Hardy in this range.

For fixed \(j\) in the Neumann case, denote the spaces at successive levels by \(E_k\) for brevity. For both boundary conditions (5.1) gives bounded inclusion \(I_k:E_{k+1}\hookrightarrow E_k\), and
\[
 D(A_{k+1})\hookrightarrow D(A_k),\qquad A_k u=A_{k+1}u \text{ in } E_k. \tag{5.2}
\]
Indeed apply (5.1) to the unconditioned domain Sobolev norm, then preserve the boundary condition by using the source Proposition 3.14 test-function closure characterizations, which use the same smooth-in-interior zero-boundary-value or zero-normal-derivative test class at every level (Remark 3.1 and Eq. (3.2)). Every high-level approximating sequence is low-level convergent by (5.1). Its members satisfy the same boundary condition and belong to the low-level Sobolev class by (5.1). Thus the lower realization has the desired zero trace, without comparing definitions across rough charts. The admissibility inequality in source Proposition 3.14 is satisfied at all operator-domain indices: for \(s=k+2\), regularity \(\ell=1\) in the Dirichlet case, or \(s=k+j+2,\ell=j+1\) in Neumann, the quantity \((s-(\ell+\lambda))_+p-1=(k+1-\lambda)p-1\) is strictly smaller than \(\gamma+kp\) by the stated parameter assumptions. The forbidden weight values are excluded by those same ranges. Finally both operators act by the distributional Laplacian, proving (5.2).

By shifted theorem 6.2 or 6.3, \(-A_k\) generates an analytic semigroup \(S_k(t)\) on every such \(E_k\). For any sufficiently large real \(a>0\), the high resolvent \((a+A_{k+1})^{-1}\) solves the low-level equation on high-space data by (5.2), so low uniqueness gives resolvent consistency. Exponential approximation, using bounded inclusion, gives \(S_k(t)I_k=I_k S_{k+1}(t)\).

Conversely, there is a bounded inclusion
\[
 D(A_k)\hookrightarrow E_{k+1}. \tag{5.3}
\]
The analytic generator domain carries a norm equivalent to its stated Sobolev domain norm: the map from Sobolev norm to graph norm is bounded by the Laplacian formula, both spaces are Banach, and the bounded inverse theorem provides equivalence. The domain has one more derivative than \(E_{k+1}\) and weight exponent smaller by \(p\); since \(\delta^p\) is bounded on the bounded domain, the required embedding follows. Analytic smoothing \(S_k(t):E_k\to D(A_k)\) for every \(t>0\) now gives a bounded map \(R_k(t):E_k\to E_{k+1}\), namely the same semigroup viewed in the higher space. The relations
\[
 I_kR_k(t)=S_k(t),\qquad R_k(t)I_k=S_{k+1}(t)
\]
hold by definition and consistency. The elementary \(AB,BA\) resolvent identity for bounded operators between two Banach spaces proves equality of the two nonzero semigroup spectra at each time. Iterate this for all \(k\).

For the Neumann \(j=1\) ladder, one first connects \(E_{0,0}=L^p(\delta^\gamma;X)\) to \(E_{0,1}=W^{1,p}(\delta^\gamma;X)\). A \(C^{2,\lambda}\) domain is also \(C^{1,\lambda}\); both source theorems apply. The inclusion \(E_{0,1}\to E_{0,0}\) and \(D(A_{0,1})\to D(A_{0,0})\) are bounded by discarding derivatives (same weight), with the same test-class trace argument. Analytic smoothing at \(E_{0,0}\) maps into \(W^{2,p}_{Neu}(\delta^\gamma;X)\), hence into \(E_{0,1}\). The same resolvent consistency and \(AB,BA\) argument applies to this first step; the fixed-\(j=1\) ladder then gives all its higher spaces.

These inclusions and smoothing maps send constant functions to themselves in Neumann and so induce bounded maps of the quotient spaces, with the same semigroup identities. The boundedness of the induced maps follows by taking the infimum over constant representatives. Equivalently use the compatible bounded mean projections, which are bounded at all levels by downward embeddings and commute with the respective semigroups by consistency. The source quotient generator is the generator of this quotient semigroup; indeed the invariant constant subspace is complemented by \(P\), and commutation with the full generator's resolvent yields the invariant direct decomposition of the domain. Thus the nonzero semigroup spectrum equality applies also between successive quotient spaces.

The argument used in §4 now gives the generator spectrum inclusion at every high level in the corresponding real scalar spectrum, and in its positive part on the Neumann quotient. To obtain the reverse inclusion, scalar eigenfunctions tensored with nonzero vectors lie in the high prescribed domains by the scalar Theorems 6.4–6.5 (spectral values there are eigenvalues by their compact resolvents; their scalar domain test approximations tensor as above). Alternatively lift a base eigenvector one level by the smoothing identity: \(S_k(t)u=e^{-t\lambda}u\) implies that \(u\) is in \(E_{k+1}\), and consistency then implies \(S_{k+1}(t)u=e^{-t\lambda}u\) for all \(t>0\), hence \(u\) is in the high generator domain and is an eigenvector. This second argument also works directly on the quotients. Exact spectrum equality is proved at every level.

## 6. Remove the shift, including the full scalar permissible interval

For an operator \(A\) at any level in (D), or on the quotient in (N), let \(\lambda_+\) be its now-known smallest positive spectral value (respectively \(\lambda_D,\lambda_N\)). Fix a real \(\mu>-\lambda_+\). In the full Neumann case replace this condition by \(\mu>0\). Choose \(\varepsilon>0\) sufficiently small that \(B=A+\mu-\varepsilon\) has spectrum contained in \((0,\infty)\), bounded away from zero. The just-established spectrum result and the source's shifted bounded calculus imply \(\omega(B)=0\) in the sense of sectorial angle. To spell this out: for any \(\theta\in(0,\pi)\), choose a large shift \(a\) making \(a+A\) sectorial with angle less than \(\theta/2\), by Theorem 6.2 or 6.3. For all sufficiently large \(|z|\) outside the closed sector of angle \(\theta\), the translated resolvent argument \(z+a-(\mu-\varepsilon)\) remains outside the sector of angle \(\theta/2\) with magnitude comparable to \(|z|\). Its shifted resolvent satisfies the sectorial bound \(O(1/|z|)\). For bounded \(z\) outside the angle-\(\theta\) sector, including \(z=0\), the resolvent of \(B\) is bounded by continuity on the compact set disjoint from the positive spectrum. This proves the sectorial estimate at every \(\theta>0\), and \(\omega(B)=0\). Notice the minus-\(\varepsilon\) margin ensures that no singular behavior at zero needs to be inferred merely from resolvent estimates at infinity.

For any desired positive calculus angle \(\theta\), the source's shifted theorem gives bounded \(H^\infty(\Sigma_\theta)\)-calculus for \(b+B\) with sufficiently large positive \(b\) (choose its asserted angle less than \(\theta\)). Apply source Proposition 2.4(2), the classical shift theorem [their reference 36, Proposition 16.2.6], to the sectorial operator \(B\) and the positive shift \(\varepsilon\). It yields the same bounded calculus for \(\varepsilon+B=A+\mu\). Since \(\theta>0\) was arbitrary, this is angle zero. This argument deliberately uses a strictly positive shift in Proposition 2.4(2), whose printed statement concerns positive shifts, rather than substituting zero into that statement. The desired case \(\mu=0\) for Dirichlet and the Neumann quotient is covered.

Consequently the infinite-time maximal regularity conclusions of the source's Corollaries 6.7–6.8 extend to the same general UMD coefficient spaces at all the stated higher levels in the unshifted invertible cases: use their same \(H^\infty\)-calculus maximal regularity implication on UMD weighted Sobolev spaces (closed subspaces of finite products of Bochner \(L^p\), and complemented quotient for Neumann), with angle \(0<\pi/2\). No new localization argument or new maximal regularity theorem is required for that direct consequence.

## References and attribution

- Lindemulder, Lorist, Roodenburg, Veraar, Journal of Differential Equations 454 (2026), 113884, https://doi.org/10.1016/j.jde.2025.113884, published Remark 6.6 on p. 47; arXiv:2507.13478v2, direct source https://arxiv.org/html/2507.13478v2. The proof takes their sharp boundary-regularity/weight parameter ranges, weighted domains and trace characterization, sufficiently shifted calculus, scalar spectral theorem and scalar \(L^2\) consistency as established results. Their Remark 6.6(1) expressly leaves the general unshifted higher-order UMD case open; Corollary 6.10 proves the base Dirichlet special case. The present two mechanisms are the finite rank approximation of the positive compact scalar heat operator in the tensor-compatible operator norms, and the adjacent-level analytic smoothing transfer of nonzero spectra.
- Standard background used: positivity of scalar Dirichlet-form heat semigroups, interior elliptic estimates and Sobolev embedding, analytic semigroup smoothing and spectral mapping, elementary \(AB/BA\) resolvent identities, and the classical shift theorem (as stated in source Proposition 2.4). These are classical tools; the proof does not assert novelty of any such general theorem.

Exact scope: only the original parameter ranges and operator realizations, connected bounded domains, nonzero complex UMD coefficient spaces. There is no claim of finite-dimensional vector eigenspaces or compact vector resolvents when \(X\) is infinite dimensional, and no high-order boundary heat-kernel regularity assumption.
