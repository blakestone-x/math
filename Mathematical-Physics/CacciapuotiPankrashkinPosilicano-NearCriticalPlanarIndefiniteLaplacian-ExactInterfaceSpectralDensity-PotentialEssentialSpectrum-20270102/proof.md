# Exact near-critical spectral density of the planar indefinite Laplacian and critical interface potentials

**Status: frozen after three independent cold mathematical reconstructions and scoped source/current/own gate; ready for repository release.** 2027-01-02.

## 1. Statement

Let \(\Omega\subset\mathbb R^2\) be a bounded smooth domain and \(\Omega_-\) a smooth subdomain compactly contained in \(\Omega\). Write \(\Omega_+=\Omega\setminus\overline{\Omega_-}\), \(\Sigma=\partial\Omega_-\), and let \(V_\pm\) be real smooth functions on their respective closures. Multiple smooth components are permitted. The critical sign-changing operator is obtained from

\[
 A_{\mu,V}u=(-\Delta u_-+V_-u_-,\ \mu\Delta u_++V_+u_+),\qquad \mu>0,
\]

initially on piecewise \(H^2\) functions satisfying exterior Dirichlet conditions, matching trace on \(\Sigma\), and \(\partial_{\nu_-}u_-=\mu\partial_{\nu_+}u_+\) on \(\Sigma\), with both normals outward from their own domains. Use its self-adjoint closure. The existence of this closure, and compact resolvent if \(\mu\ne1\), are the zero-potential theorem of Cacciapuoti–Pankrashkin–Posilicano [CPP], extended by bounded self-adjoint perturbation.

Set \(v(s)=(V_-(s)+V_+(s))/2\) on \(\Sigma\).

**Theorem.**
(i) \(\sigma_{\rm ess}(A_{1,V})=v(\Sigma)\).
(ii) \(A_{\mu,V}\to A_{1,V}\) in strong resolvent sense as \(\mu\to1\).
(iii) For any fixed \(a<b\), denote by \(N_{\mu,V}(a,b)\) the number of eigenvalues in \((a,b)\), counting multiplicity. If \(\delta=\mu-1\), then
\[
 \lim_{\delta\downarrow0}\sqrt{\delta}\,N_{1+\delta,V}(a,b)
 =\frac1\pi\int_\Sigma[\sqrt{(v-a)_+}-\sqrt{(v-b)_+}]\,ds,
 \tag{1}
\]
and
\[
 \lim_{\delta\uparrow0}\sqrt{-\delta}\,N_{1+\delta,V}(a,b)
 =\frac1\pi\int_\Sigma[\sqrt{(b-v)_+}-\sqrt{(a-v)_+}]\,ds.
 \tag{2}
\]
The same limits hold for any choice of inclusion of the endpoints. Equivalently, on compactly supported continuous spectral tests, the rescaled counting measures converge vaguely to the pushforward of \(ds\,d\xi/(2\pi)\) under \(v(s)-\xi^2\) from above-critical contrast and \(v(s)+\xi^2\) from below-critical contrast.

In particular, at zero potential the crowding is confined at leading scale to the negative half-axis as \(\mu\downarrow1\) from above and to the positive half-axis from below, with coefficient \(|\Sigma|/\pi\). At critical contrast one can realize exactly any prescribed nonempty finite union of compact real intervals (including singleton intervals) as essential spectrum by taking an interface with sufficiently many connected components and smooth trace potentials.

The emphasis here is on the singular **contrast limit** and the nonconstant potential, not the already known self-adjointness or zero-potential critical spectrum. The full theorem does not claim a noncritical finite-contrast Weyl law for unbounded energy, and does not assume any convexity of the interface.

## 2. Primary input and boundary Sobolev normalization

[CPP] C. Cacciapuoti, K. Pankrashkin, A. Posilicano, *Self-adjoint indefinite Laplacians*, arXiv:1611.00696v3, https://arxiv.org/pdf/1611.00696v3, printed pp. 1–3, 10–12. Their Theorems 1 and 2 establish essential self-adjointness and compact resolvent outside critical contrast, and critical essential spectrum \(\{0\}\) in two dimensions. Their proof of Theorem 2, printed p. 11, uses the full symbol \(|\xi|\) of the harmonic Dirichlet-to-Neumann operator in arclength coordinates, and the order minus one symbol \(z/(2|\xi|)\) of its spectral variation. Their Remark 10, pp. 13–14, gives the transmission resolvent formula. These are exact antecedents, not claims of this note.

[P26] K. Pankrashkin, *A self-adjoint indefinite Laplacian with a large essential spectrum*, arXiv:2611.36111v1, https://arxiv.org/html/2611.36111v1, Theorem 1 and Corollaries 2–3. At critical contrast in three dimensions, a cylindrical portion produces an essential half-line, and two opposite orientations produce the whole real axis. Its local quasimodes are a different mechanism and do not address (1)–(2).

[KP26] *Spectral analysis of metamaterials in curved manifolds*, arXiv:2412.10108, DOI 10.1088/1751-8121/ad9dc5. It studies special separated curved tubular geometries. It does not provide the arbitrary smooth planar geometry contrast limit proved here.

All boundary Hilbert spaces below refer only to \(\Sigma\); boundary data are extended by zero on any outer boundary. Let
\[
 \Lambda=(1-\partial_s^2)^{1/2},
\]
the arclength Fourier multiplier separately on each closed curve, and let \(P_\pm^0\) be the harmonic Dirichlet Poisson operators. Define \(J_\pm=P_\pm^0\Lambda^{1/2}\), a bounded map from boundary \(L^2\) to bulk \(L^2\); the trace of \(J_\pm h\) is \(\Lambda^{1/2}h\) in \(H^{-1/2}\).

We record the standard boundary-symbol facts needed here:
\[
 \Lambda^{1/2}D_\pm^0\Lambda^{1/2}=-\partial_s^2+B_\pm,
 \qquad B_\pm\in{\cal B}(L^2(\Sigma)),
 \tag{3}
\]
and \(B_--B_+\) is smoothing. Indeed the full symbol of each \(D_\pm^0\) is \(|\xi|\) in arclength, with remote other boundary components contributing smoothing kernels, so the normalized multiplier is \(|\xi|\sqrt{1+\xi^2}\). Its difference from \(\xi^2\) is bounded. The same full-symbol computation implies the smoothing difference.

For a smooth function \(W\) on either side,
\[
 J_\pm^* M_W J_\pm=\tfrac12 M_{W|_\Sigma}+K_W,\qquad K_W\text{ compact}.
 \tag{4}
\]
For clarity, the principal Poisson boundary symbol in inward normal distance \(t\) is \(e^{-t|\xi|}\); precomposition by \(\Lambda^{1/2}\) gives \(|\xi|^{1/2}e^{-t|\xi|}\). Integrating the product over normal distance gives
\[
 |\xi|\int_0^\infty e^{-2t|\xi|}W(s,0)\,dt=W(s,0)/2.
\]
All lower symbol orders, including replacing \(W(s,t)\) by \(W(s,0)\), contribute order at most minus one to the resulting boundary pseudodifferential operator. This is the classical Poisson composition calculus: in boundary coordinates its symbol kernel is integrated in \(t\); one extra normal factor reduces the boundary order by one, as do all subordinate amplitudes and tangential symbol derivatives. Terms off the diagonal of \(\Sigma\) are smoothing. Thus the difference in (4) is of order minus one, compact on the compact boundary. For \(W=1\) this is also the principal-symbol statement for the spectral variation in [CPP], and supplies exactly the normalization factor \(1/2\). Equation (4) holds for finite-rank smoothing operators in place of \(M_W\) with principal term zero, simply by boundedness of \(J_\pm\).

In particular \(J_\pm^*J_\pm=\frac12 I+\) compact and \(J_\pm\) injective (its distributional trace recovers \(h\)). Therefore each \(J_\pm\) is bounded below; the same conclusions will hold for the perturbed Poisson maps at regular spectral parameters.

## 3. Removing decoupled Dirichlet poles

The argument works for any compact real spectral interval \(I\). We can arrange throughout that \(I\) has no decoupled Dirichlet poles, via a fixed finite-rank bounded self-adjoint perturbation on each bulk side. Details matter because (1)–(2) do not omit intervals containing poles.

Let \(A^D_{\mu,V}=\operatorname{diag}(-\Delta^D_-+V_-,\mu\Delta^D_++V_+)\), acting with zero trace on the entirety of each boundary. At \(\mu=1\) it is self-adjoint with compact resolvent. Choose a slightly larger compact interval \(I'\) containing \(I\) in its interior; take the finitely many eigenvectors with eigenvalues in \(I'\), each smooth to the boundary, and shift their eigenvalues by real diagonal finite-rank operators \(T_\pm\) to positions outside a still larger interval. The new decoupled Dirichlet operator \(A^D_{1,V}+T\), where \(T=T_-\oplus T_+\), has \(I\) in its resolvent set. By the fixed \(H^2\) Dirichlet domain and the resolvent Neumann series, this persists uniformly for all \(\mu\) in a neighborhood of one. Indeed \((A^D_{\mu,V}-A^D_{1,V})(A^D_{1,V}+T-z)^{-1}\) is bounded by \(C_I|\mu-1|\), uniformly for \(z\in I\).

Add the same \(T\) to the original full transmission operator. It preserves self-adjointness, the piecewise \(H^2\) core and compact resolvent in the noncritical case. It is compact, so it preserves the critical essential spectrum. The count difference in a bounded interval between the two noncritical operators is bounded uniformly by a constant depending only on \(\operatorname{rank}T\). To verify this without a semiboundedness assumption, choose \(c<a\) in the common real resolvent set of the two operators, for each \(\mu\ne1\); it exists since both have discrete spectra. Their compact self-adjoint resolvents at \(c\) differ by an operator of rank at most \(\operatorname{rank}T\), by the resolvent identity. The interval \((a,b)\) maps to \(((b-c)^{-1},(a-c)^{-1})\) away from zero. Min-max on a common codimension-\(\operatorname{rank}T\) subspace gives a difference at most that rank for positive eigenvalue counts at each endpoint (with strict or nonstrict thresholds as desired), hence at most twice that rank for the interval. The exact location of \(c\) plays no role. This proves the asserted uniform bound. We now use \(T\) if needed and suppress it in notation for the full operator.

## 4. The exact boundary pencil

For real \(z\in I\), set \(U_-(z)=V_--z+T_-\) and \(U_+(z,\mu)=(z-V_+-T_+)/\mu\), understood as bounded self-adjoint bulk operators. These arise by writing both homogeneous bulk equations as \((-\Delta+U_\pm)u_\pm=0\). Both corresponding all-Dirichlet operators \(H_\pm=-\Delta_\pm^D+U_\pm\) are invertible by §3, with uniform bounded inverses. The normalized Poisson operators are
\[
 J_\pm(z,\mu)=(I-H_\pm^{-1}U_\pm)J_\pm.
\]
Their difference from \(J_\pm\) is compact. The Dirichlet-to-Neumann maps \(D_\pm(z,\mu)\) are the outward fluxes on \(\Sigma\) of these Poisson solutions before normalization. Their normalized difference from the harmonic maps is the bounded operator
\[
 \Lambda^{1/2}(D_\pm(z,\mu)-D_\pm^0)\Lambda^{1/2}
 =J_\pm^*\big(U_\pm-U_\pm H_\pm^{-1}U_\pm\big)J_\pm.
 \tag{5}
\]
For smooth boundary values this follows from Green's identity against the harmonic extension, and then extends by boundedness on the stated Sobolev trace spaces. The second term on the right is compact. By (4), the first has boundary principal symbol \(U_\pm(s)/2\) with the finite-rank part omitted. The operators in these formulas vary continuously in norm as compact remainders, in \((z,\mu)\) on the fixed compact parameter set where the Dirichlet inverses exist. This follows directly from (5), the resolvent identity, (4), and fixed finite-rank smooth shifts.

The matching flux condition is exactly
\[
 Q_\mu(z)h=0,\qquad
 Q_\mu(z)=\Lambda^{1/2}\big(D_-(z,\mu)-\mu D_+(z,\mu)\big)\Lambda^{1/2}.
 \tag{6}
\]
Combining (3)–(5), with \(\delta=\mu-1\), gives
\[
 Q_\mu(z)=-\delta(-\partial_s^2)+M_v-zI+K_\mu(z),
 \tag{7}
\]
where \(K_\mu(z)\) is a uniformly norm-continuous compact family, plus a bounded term \(-\delta B_+\) of norm \(O(|\delta|)\). More explicitly, the compact term includes \(B_--B_+\), and the potential principal part is exactly
\[
 \tfrac12(V_--z)-\tfrac12(z-V_+)=v-z.
\]
No potential trace or curvature coefficient is left unaccounted for: (3) cancels the entire critical harmonic contribution in dimension two, and (4) gives equal half weights from the two sides.

For \(\mu\ne1\), the pencil is self-adjoint on \(H^2(\Sigma)\); for \(\mu=1\), it is bounded and self-adjoint. It is continuously differentiable in \(z\) in the bounded remainder. Green's identity (or differentiating the Poisson formula) gives the exact sign
\[
 \frac{d}{dz}Q_\mu(z)
 =-J_-(z,\mu)^*J_-(z,\mu)-J_+(z,\mu)^*J_+(z,\mu).
 \tag{8}
\]
Here the factor \(1/\mu\) in the plus-side equation cancels the \(\mu\) in (6). The two normalized Poisson maps are injective by their fixed distributional trace. Their squared norms are \(\frac12 I+\) compact, hence each is bounded below. Norm-continuity and compactness of \(I\times[\mu_0,\mu_1]\) show that (8) is bounded above by \(-cI\), with \(c>0\) uniform on this set.

## 5. Spectral equivalence and critical essential spectrum

For \(\mu\ne1\), the kernel in (6) is in \(H^2(\Sigma)\). Its boundary trace is in \(H^{3/2}\) and the reconstructed two Poisson solutions are piecewise \(H^2\); these are exactly the eigenfunctions of the full operator at \(z\), since the decoupled Dirichlet operators are invertible. Multiplicities agree.

We give an explicit graph-space argument for the critical case to avoid assuming an unwarranted piecewise \(H^2\) domain. Write \(R(z)=(A_{\mu,V}^D+T-z)^{-1}\), and \(J(z)h=(J_-(z,\mu)h,J_+(z,\mu)h)\). With \(f\in L^2(\Omega)\) the proposed solution of \((A_{\mu,V}+T-z)u=f\) is
\[
 u=R(z)f+J(z)h,\qquad Q_\mu(z)h=J(z)^*f.
 \tag{9}
\]
The sign in (9) is checked by Green's identity: on the minus side the normalized outward derivative of its inhomogeneous Dirichlet solution is \(-J_-(z)^*f_-\), and on the plus side it is \(+\mu^{-1}J_+(z)^*f_+\). Their flux difference is \(-J(z)^*f\). Formula (9) is therefore exact for smooth traces and source, and at noncritical regular points it is the usual transmission resolvent equation.

For \(\mu=1\), we prove that the actual closed-operator graph is precisely the pairs \((u,f)\) in (9). First, if \(u_j\) is a sequence in the piecewise \(H^2\) transmission core with \(u_j\to u\) and \(f_j=(A_{1,V}+T-z)u_j\to f\), then the associated \(h_j\) is Cauchy because \(J(z)\) is bounded below and \(J(z)h_j=u_j-R(z)f_j\). The limit satisfies (9), since \(Q_1(z)\) is bounded. Conversely suppose (9) holds. Approximate \(h\) by smooth \(h_j\). The shifted source
\[
 f_j=f+J(z)(J(z)^*J(z))^{-1}Q_1(z)(h_j-h)
\]
converges to \(f\), and \(J(z)^*f_j=Q_1(z)h_j\). Then \(u_j=R(z)f_j+J(z)h_j\) is piecewise \(H^2\) by the standard Dirichlet regularity (the smooth trace and \(L^2\) source suffice), and matches flux by this equation. Thus \(u_j\) belongs to the core, \(u_j\to u\), and \((A_{1,V}+T-z)u_j=f_j\to f\), proving the converse. This uses only the actual [CPP] core and bounded perturbations. The flux equations for smooth \(h_j\) and general \(L^2\) sources follow from the usual weak Green identity and \(H^2\) traces.

We now have
\[
 \ker(A_{1,V}+T-z)\simeq\ker Q_1(z),\qquad
 \operatorname{ran}(A_{1,V}+T-z)=(J(z)^*)^{-1}\operatorname{ran}Q_1(z).
 \tag{10}
\]
The map \(J(z)^*\) is a bounded surjection, with a bounded right inverse \(J(z)(J(z)^*J(z))^{-1}\), so the latter preimage has closed range if and only if the boundary range is closed, with exactly equal codimension. Consequently the critical operator is Fredholm at the real point \(z\) if and only if \(Q_1(z)\) is Fredholm. By (7), the latter is a compact perturbation of multiplication by the real continuous function \(v-z\). On the boundary length measure, its essential range is precisely the full range \(v(\Sigma)\): every neighborhood of any image value has preimage containing a nonempty relatively open arc and hence positive length. Fredholm failure occurs exactly when \(z\in v(\Sigma)\). Since any compact \(I\) could be chosen and the finite-rank shift has no effect on essential spectrum, this proves (i).

For the realization assertion choose a domain \(\Omega\) containing disjoint smooth disks for each prescribed interval, and a smooth function on each circle mapping it onto that interval (a constant for a singleton, an affine cosine for a nondegenerate interval). Extend to smooth \(V_\pm\) on either side via smooth collars and cutoffs with matching boundary values. This gives the exact prescribed finite union. No claim is made about arbitrary disconnected infinite compact sets under a smooth compact interface.

## 6. Exact contrast-limit eigenvalue count

We first work with the shifted operator and endpoints \(a,b\in I\). When \(\delta>0\), the pencil has a finite nonnegative index and a spectrum bounded above tending to minus infinity; when \(\delta<0\), it has a finite nonpositive index and a spectrum bounded below tending to plus infinity. By (8) the ordered eigenvalues are strictly decreasing in \(z\), and for each fixed \(\mu\ne1\) continuous (the remainder is norm-continuous). Thus each crosses zero at most once; the multiplicity at the crossing is exactly the number of ordered eigenvalue curves crossing, by the kernel equivalence. On any fixed interval only finitely many such curves can cross, since the bounded shifts of the fixed leading elliptic operator put all sufficiently high modes on the same side. For \(\delta>0\) this gives, exactly,
\[
 n_+(Q_\mu(a))-n_{\ge0}(Q_\mu(b))=N_{\mu,V+T}(a,b),
 \tag{11}
\]
where the strict positive and nonnegative indices are finite. Indeed curves positive at \(a\) and nonnegative at \(b\) are exactly those positive at \(a\) whose root is at or beyond \(b\); zero at \(a\) is excluded. For \(\delta<0\) the corresponding identity is
\[
 n_-(Q_\mu(b))-n_{\le0}(Q_\mu(a))=N_{\mu,V+T}(a,b).
 \tag{12}
\]

Put \(h=\sqrt{|\delta|}\). For each fixed real \(z\), the compact remainder in (7) is uniformly approximable by finite-rank self-adjoint operators in norm as \(\mu\to1\). More concretely, \(K_\mu(z)\) is norm-continuous at one, so approximate \(K_1(z)\) in norm by such an operator and use norm-continuity; the \(O(\delta)\) bounded correction is negligible. With arbitrarily small margin \(\varepsilon>0\), uniform finite rank \(r_\varepsilon\), and all sufficiently small \(|\delta|\), the min-max bounds imply that the positive or negative indices of \(Q_\mu(z)\) differ from those of its leading scalar operator only by a spectral-threshold margin of \(\varepsilon\) and an additive \(r_\varepsilon\). This is the same codimension argument as in §3, now applied to a semibounded operator with compact resolvent at each fixed \(h>0\). It applies to strict and nonstrict index definitions.

For completeness the one-dimensional semiclassical formula follows by a direct elementary bracketing. For \(H_h=h^2(-\partial_s^2)+W(s)\) on the disjoint circles, partition each circle into finitely many intervals of mesh at most \(\ell\), and bracket its quadratic form by Dirichlet and Neumann endpoint restrictions. On each interval of length \(L\), freeze \(W\) between its infimum and supremum. The exact constant-potential eigenvalues \(h^2(\pi k/L)^2+W_0\), with \(k=1,2,\ldots\) for Dirichlet or \(k=0,1,\ldots\) for Neumann, give
\[
 \lim_{h\to0}h\,n_{<z}(H_h)
 =\lim_{h\to0}h\,n_{\le z}(H_h)
 =\frac1\pi\int_\Sigma\sqrt{(z-W(s))_+}\,ds.
 \tag{13}
\]
Indeed for fixed partition each interval contributes its length times the square-root factor divided by \(\pi h\), with error \(O(1)\). Taking \(h\to0\) then \(\ell\to0\) gives the Riemann integral by uniform continuity. The same argument includes equality at thresholds. The integral is continuous in \(z\), including flat potential levels, by dominated convergence. Therefore the compact-remainder index sandwich, after multiplying by \(h\) and sending \(h\to0\) then \(\varepsilon\to0\), leaves (13) unchanged.

For \(\delta>0\) apply (13) to \(-Q_\mu(z)\), with \(W=z-v\) and threshold zero. For \(\delta<0\) apply it directly to \(Q_\mu(z)\), with \(W=v-z\). Thus
\[
 \lim_{\delta\downarrow0}\sqrt{\delta}\,n_+(Q_\mu(z))
 =\lim_{\delta\downarrow0}\sqrt{\delta}\,n_{\ge0}(Q_\mu(z))
 =\pi^{-1}\int_\Sigma\sqrt{(v-z)_+}\,ds,
\]
\[
 \lim_{\delta\uparrow0}\sqrt{-\delta}\,n_-(Q_\mu(z))
 =\lim_{\delta\uparrow0}\sqrt{-\delta}\,n_{\le0}(Q_\mu(z))
 =\pi^{-1}\int_\Sigma\sqrt{(z-v)_+}\,ds.
\]
Substitute into (11)–(12), then remove \(T\) using the uniform rank bound, proving (1)–(2). The possible inclusion of endpoints makes no difference because the same limiting indices hold with zero included, and finite-rank comparison holds for any endpoint convention. Alternatively shrink and expand the interval a little and use continuity of the displayed integrals. The pushforward formulation follows by integrating indicator intervals, whose limiting measures have no atoms (every level has a finite set of \(\xi\) at each \(s\), hence zero phase-space measure), and uniform finite mass on compact intervals. By step approximation and this compact boundedness it extends to all compactly supported continuous tests.

## 7. Strong resolvent convergence

Let \(u\) be in the piecewise \(H^2\) transmission core at \(\mu=1\). Its common normal derivative \(g\) on \(\Sigma\) belongs to \(H^{1/2}(\Sigma)\). Choose \(w_+\in H^2(\Omega_+)\) with zero Dirichlet trace on its entire boundary and \(\partial_{\nu_+}w_+=g\) on \(\Sigma\). The standard surjective \(H^2\) Dirichlet/normal trace map on a smooth domain provides such \(w_+\) (normal derivative zero on the exterior boundary may be imposed). Define
\[
 u_\mu=(u_-,u_++(\mu^{-1}-1)w_+).
\]
Then \(u_\mu\) belongs to the \(\mu\)-transmission core, because the common trace is unchanged and the new outer derivative on the plus side is \(\mu^{-1}g\). Moreover \(u_\mu\to u\) in piecewise \(H^2\), hence \(A_{\mu,V}u_\mu\to A_{1,V}u\) in bulk \(L^2\). For any nonreal \(z\), the resolvents have norm at most \(|\operatorname{Im}z|^{-1}\). Thus on the dense set of vectors \(f=(A_{1,V}-z)u\), \(u\) in the core, we have
\[
 \|(A_{\mu,V}-z)^{-1}f-u\|
 \le |\operatorname{Im}z|^{-1}\|f-(A_{\mu,V}-z)u_\mu\|
       +\|u_\mu-u\|\to0.
\]
Density follows from the core property and surjectivity at nonreal \(z\). Uniform boundedness extends convergence to all \(L^2\), proving (ii).

## 8. Scope and further consequences

At zero potential the leading formula reduces, for approach from above, to
\[
 \sqrt{\mu-1}\,N_{\mu,0}(a,b)\to\frac{|\Sigma|}{\pi}
  \left(\sqrt{(-a)_+}-\sqrt{(-b)_+}\right).
\]
From below the factors are \(\sqrt{(b)_+}-\sqrt{(a)_+}\). For example, every fixed window strictly on the populated side contains asymptotically order \(|\mu-1|^{-1/2}\) eigenvalues even though the critical operator itself has essential spectrum only at zero. This is consistent with, but strictly stronger than, strong-resolvent convergence, which alone does not control finite-interval counts. The effective dimensions and phase density are those of the one-dimensional interface, not the volume of the bulk.

For nonconstant \(v\), the two contrast directions have limiting phase measures supported in \((-\infty,\max v]\) and \([\min v,\infty)\), respectively. The essential spectrum at exact contrast contains precisely the values attained by the averaged trace; disconnected components may give disjoint intervals. The formulas depend only on the averaged trace and length measure; interior changes to the potential alter only the compact effective boundary remainder.

No three-dimensional curvature transition, nonsmooth interface, indefinite variable contrast along the boundary, norm resolvent convergence, or uniform remainder beyond the leading limit is claimed here.

## Audit and priority

- Primary [CPP] v3 proof of Thm 2 exact harmonic full symbol and spectral variation; [P26] actual theorem 1/cor3 critical cylinders; curved-tube [KP26] separation prior.
- Exact current prior gate: 2027-01-02 16:08 UTC, two independent statement-only native rankings over live AIRR 5,406 records and cached complete WRS 14,045 (live WRS timed out). No matching fixed-window near-contrast counting or averaged trace essential-spectrum theorem. Direct source comparison: CPP critical zero, Pankrashkin critical cylinder half-lines, KP curved separable geometry, Colin de Verdière fixed-contrast high-energy theory; the 2023 IMA WKB scattering-resonance analysis concerns high interface oscillation at fixed contrast, not fixed bounded spectral window as contrast tends to one. All exact scopes credited. Scoped GREEN, not an absolute priority claim.
- Independent cold mathematical audit receipts: discovery HARD at 22,981 bytes checked normalized harmonic and potential Poisson symbols, finite-rank Dirichlet pole removal, exact derivative, graph closure and Fredholm range, crossing counts, compact remainder and core repair. Prior HARD at 22,981 bytes independently reconstructed all these steps, including strict endpoints. Root HARD at 23,880 bytes independently reconstructed the finite-rank interlacing, normalized symbols, monotone derivative, actual graph, fixed-window indices, compact bracketing and strong resolvent. The added source receipts did not alter the audited mathematics.
- Further direct primary antecedent: Y. Colin de Verdière, *On the spectral theory of sign-changing Laplace operators*, arXiv:2502.03838v1, https://arxiv.org/html/2502.03838v1, §2 specifies semiclassical h=|λ_j|^{-1/2}; Thm4.2 concerns fixed noncritical contrast and λ→±∞ bulk Weyl counting, and §§6–8 interface-localized large-energy modes and semiclassical boundary operators. The present λ interval is fixed and |μ−1|→0; no first boundary semiclassical mechanism or first high-energy surface localization is claimed. This directly observed scope is distinct.
- Own canonical gate: actual main 4f50fda60a0826336116cf3ca24656889032e68f and nontruncated recursive subtrees Analysis (4,284 entries), Functional-Analysis (351), Mathematical-Physics (3,740), Spectral-Theory (88). All matching path aliases metamaterial, indefinite Laplacian, critical contrast, Cacciapuoti absent.
