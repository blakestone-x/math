# The universal one-half obstruction for directional Poincaré inequalities on surfaces

## Source and result
Stefan Steinerberger, *Some Open Problems*, March 31, 2026 update, §16 p19, https://faculty.washington.edu/steinerb/openproblems.pdf#page=19 , asks for which vector fields V on T² one can have
||grad f||_2^{1−δ} ||<grad f,V>||_2^δ ≥ c_V ||f||_2
for all smooth mean-zero f. He explicitly asks: "Is it true that δ can never be larger than 1/2?" The preceding display in the source has precisely the exponents (1−δ,δ) and the L² norm of the directional derivative, not its scalar integral. We answer this last question affirmatively for all vector fields, without divergence-free, nonvanishing, recurrence or conjugacy hypotheses. We do not purport to characterize all fields attaining some positive exponent.

The original constant-direction theorem is Steinerberger, *Directional Poincaré inequalities along mixing flows*, Ark. Mat. 54 (2016), 555–569, arXiv:1504.05851 https://arxiv.org/pdf/1504.05851 . The list's Feb2026 update cites P. L. Dattori da Silva and A. Pedroso Kowacs, *Directional Poincaré inequality on compact Lie groups*, arXiv:2510.05409, https://arxiv.org/abs/2510.05409, concerning left-invariant and certain tube-type vector fields. These are antecedents on existence and constant/invariant classes. Our argument for the universal upper obstruction is a direct application of a different classical theorem, the topological first-eigenvalue bound on Riemannian surfaces.

**Theorem.** Let M be a connected compact smooth surface without boundary, orientable or not, equipped with any smooth reference Riemannian metric h. Let V be any essentially bounded real measurable tangent vector field. Integrals and norms below use the fixed reference volume dv_h, and D_V f:=h(V,grad_h f). For every δ>1/2,
  inf { ||grad_h f||_2^{1−δ} ||D_V f||_2^δ : f∈C^∞(M,R), ∫f dv_h=0, ||f||_2=1 }=0.    (1)
Thus no such directional Poincaré inequality can hold at any exponent strictly larger than 1/2, even on the general surface. The exponent 1/2 is the best possible universal upper threshold because the source already gives a valid inequality at δ=1/2 for the constant irrational torus direction (1,sqrt2).

The following quantitative statement is the core. Write A=Vol_h(M)>0 and L=||V||_{L∞(h)}. Let K(M) be any universal topological constant such that every smooth metric g on M has λ_1(M,g)Vol_g(M)≤K(M), with the first positive eigenvalue. In the orientable genus γ case we can take K=8π(γ+1) by Yang–Yau; for the nonorientable case, with γ the genus of the orientable double cover, one may take K=16π floor((γ+3)/2) by Karpukhin. For every ε>0,
  inf_{f∈C∞, mean_h f=0, ||f||_2=1} [ ||D_V f||_2² + ε ||grad_h f||_2² ]
       ≤ (K(M)/A) sqrt[ ε (L²+ε) ].                                 (2)
In particular the optimally normalized product at δ=1/2 satisfies
  inf_{f∈C∞, mean_h f=0, ||f||_2=1} ||D_V f||_2 ||grad_h f||_2 ≤ K(M)L/(2A).   (3)
Formula (3) is an upper bound on any possible squared directional Poincaré constant at the endpoint, not an assertion that the infimum is positive.

The classical ingredients are P. C. Yang and S.-T. Yau, *Eigenvalues of the Laplacian of compact Riemann surfaces and minimal submanifolds*, Ann. Scuola Norm. Sup. Pisa Cl. Sci. (4) 7 (1980), 55–63, actual primary https://www.numdam.org/item/ASNSP_1980_4_7_1_55_0/ and https://math.jhu.edu/~js/Math748/yang-yau.eigenvalues.pdf , and M. A. Karpukhin, *Upper bounds for the first eigenvalue of the Laplacian on non-orientable surfaces*, arXiv:1503.08493v1, actual PDF Theorem1 p2 https://arxiv.org/pdf/1503.08493v1 . The latter explicitly defines γ for a nonorientable surface as genus of its orientable double cover, and states λ_1 Vol≤16π floor((γ+3)/2). The Yang–Yau argument rests on Hersch's centering and Riemann–Roch degree bound. We claim no novelty for these spectral estimates. The new connection is to determinant-normalized anisotropic tensors and the directional-Poincaré upper-exponent question.

## 1. Smooth fields: determinant-normalized metric

Suppose V is smooth and ε>0. Using h as the reference inner product on each tangent plane, define positive self-adjoint endomorphisms
  A_ε w = ε w + h(V,w)V,
  B_ε = A_ε / sqrt(det_h A_ε).
In an h-orthonormal tangent frame the eigenvalues of A_ε are ε and ε+|V|_h², including the case V=0 (both ε). Hence
  det_h A_ε = ε(ε+|V|_h²),   det_h B_ε=1.
Define the new smooth Riemannian metric g_ε by
  g_ε(v,w)=h(B_ε^{-1}v,w).
Symmetry and positivity follow from those of B_ε; the determinant of g_ε relative to h is det B_ε^{-1}=1, so
  dv_{g_ε}=dv_h
pointwise, not merely equality of total areas. For a smooth real f, the defining relation g_ε(grad_{g_ε}f,w)=df(w)=h(grad_h f,w) gives grad_{g_ε}f=B_ε grad_h f. Consequently
  |grad_{g_ε} f|²_{g_ε}=h(B_ε grad_h f,grad_h f).
The reference quadratic energy is thus exactly
  ||D_V f||²_{L²(h)}+ε||grad_h f||²_{L²(h)}
   =∫ h(A_ε grad_h f,grad_h f)dv_h
   =∫ sqrt[ε(ε+|V|_h²)] |grad_{g_ε}f|²_{g_ε}dv_{g_ε}
   ≤ sqrt[ε(ε+L²)] ∫|grad_{g_ε} f|²_{g_ε}dv_{g_ε}.                 (4)

The equality of volume measures is the essential two-dimensional normalization: the exponent 1/2 in B_ε is forced by the tangent dimension two. The first eigenfunction of the smooth metric g_ε can be chosen real, smooth, mean zero and normalized in L²(g_ε) (connected closed M). These mean and norm conditions are exactly those for h. Its Dirichlet energy is λ_1(M,g_ε)≤K(M)/A by the stated known bounds. Insert this test into (4) to prove (2) for smooth V. No comparison of derivatives of the metrics, uniform ellipticity as ε→0, or regularity of the flow is needed.

For clarity, even the weaker orientable topological bound can be obtained directly from classical uniformization and the Hersch–Yang–Yau construction. The metric g_ε confers a compact Riemann surface structure. By Riemann–Roch there is a nonconstant meromorphic map to the Riemann sphere of degree d≤γ+1 (a pole of order at most γ+1 suffices since the divisor has dimension at least two). The pushforward of dv_{g_ε} has no atoms since every point fiber is finite. Hersch's Möbius centering gives a postcomposition whose three Euclidean coordinate functions have zero mean. Their squared L² norms sum to A. By conformality away from finitely many branch points the sum of the three Dirichlet energies is twice the area of the spherical map with multiplicities, namely 8πd. The Rayleigh minimum is at most the ratio of these sums, 8πd/A. This explains explicitly why the topological eigenvalue bound controls every metric g_ε no matter how degenerate its limit.

## 2. Essentially bounded fields

We now prove (2) for every real measurable V with L<∞, without presuming smooth coordinate approximations converge in essential sup norm. Choose smooth tangent fields V_j bounded by L+o(1) in h-sup norm and converging to V almost everywhere. One way is to use a finite local orthonormal frame cover, a smooth nonnegative partition of unity subordinate to smaller charts, convolution of bounded component vectors after zero extension on the larger charts, and summation with the partition weights. Euclidean convolution by a nonnegative unit-mass kernel preserves the pointwise ball bound |components|≤L, and the local frames are orthonormal at the evaluation point. Supports of the partition lie inside the larger charts, so the resulting fields are smooth globally; the usual a.e. local convergence of smooth approximate identities gives V_j→V a.e. The convex combination also preserves bound L (or the weaker L+o(1) suffices).

Fix ε>0. For each V_j choose the smooth eigenfunction test f_j from §1 satisfying mean_h f_j=0, ||f_j||_2=1 and
  ||V_j·grad_h f_j||_2² + ε||grad_h f_j||_2²
       ≤ (K/A) sqrt[ ε(ε+||V_j||_∞²) ].
At this fixed ε the sequence is bounded in H¹(h). Weak compactness and the compact Rellich embedding on the closed surface give a subsequence f_j→f strongly in L² and weakly in H¹, so f is real, mean zero, unit L². We have V_j·grad_h f_j ⇀ V·grad_h f weakly in L²: for any scalar test φ∈L², φV_j→φV strongly in L² of tangent fields by a.e. convergence, the uniform bound and dominated convergence; then pair with weakly convergent gradients. Hence weak lower semicontinuity, equivalently for the direct sum (V_j·grad f_j,sqrt ε grad f_j), gives
  ||V·grad_h f||_2² + ε||grad_h f||_2² ≤ (K/A) sqrt[ε(ε+L²)].
Finally approximate f strongly in H¹ by real smooth functions. Subtract each mean and divide by its L² norm, which tends to one. Boundedness of V guarantees directional derivatives converge strongly in L² under this approximation. These normalized smooth functions have energies tending to the energy just bounded, proving the smooth-test infimum inequality (2) for V. Thus all conclusions concern exactly the source's smooth test functions, including in the measurable-field extension.

## 3. Consequences for δ and the endpoint constant

For 0<ε≤1, (2) supplies smooth mean-zero unit f_ε with energy at most C sqrt ε (e.g. choose within sqrt ε of the infimum), where C depends only on M,h,L. Hence
  D_ε:=||D_V f_ε||_2 ≤ sqrt C ε^{1/4},
  G_ε:=||grad_h f_ε||_2 ≤ sqrt C ε^{−1/4}.
If 1/2<δ≤1, both relevant powers are nonnegative and
  G_ε^{1−δ} D_ε^δ ≤ sqrt C ε^{(2δ−1)/4} → 0.
If δ>1 is literally allowed in the source display, ordinary reference-metric Poincaré on connected M gives G_ε≥c_h>0 for unit mean-zero functions, so instead
  G_ε^{1−δ}D_ε^δ ≤ c_h^{1−δ} C^{δ/2} ε^{δ/4} → 0.
This proves (1) for every δ>1/2.

Furthermore 2 sqrt ε G D ≤εG²+D² for each f. For smooth approximants coming arbitrarily close to (2) (rather than its rough C version), the endpoint product infimum is at most (K/(2A)) sqrt(ε+L²). Send ε↓0 to prove (3). On the torus constant direction (1,sqrt2), standard Fourier/Diophantine estimates of the cited source yield the positive inequality at δ=1/2, establishing the sharp universal threshold as claimed. No assertion of a positive lower inequality is made for arbitrary V or other surfaces.

## 4. Scope and priority

This proves the universal upper-exponent clause of Steinerberger §16 and extends it to every connected closed surface with arbitrary smooth reference metric and real bounded measurable field. It does not solve the separate general existence criterion at δ≤1/2, or characterize the optimal exponent for each field. Spectral geometry input Yang–Yau/Karpukhin is explicitly prior. The short determinant normalization is the transfer, not a new first-eigenvalue estimate. Own exact arXiv1504.05851 and2510.05409 both zero; raw WRS14,045 and AIRR5,021 exact IDs/title zero; targeted conventional current/historical search found constant direction, recent compact Lie/tube-type paper, and classical eigenvalue theory but no matching universal variable-field exponent obstruction, subject to independent priority gate. No claim that the antecedent topological eigenvalue bound itself is novel.
