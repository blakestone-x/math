# Fixed circular-beta Kolmogorov–Smirnov statistics: two scales, a conditional sign mixture, and stable Gaussian anchor fluctuations

Reviewed research manuscript, 25 December 2026. Two independent internal mathematical reviews passed the frozen mathematical source SHA256 409e05837dbf10676b5f176c1d88dc29ea08af0bc6a13e850b86ba98219ee069 (21,470 bytes): Director (director-review.md) and Taranenko3 (independent-review.md). No human-expert acceptance or Lean verification is claimed. Mathematical statements and proofs are unchanged.

## 1. Setup, exact scope, and theorem

Fix β>0. Let Ξ_n be the n-point circular β ensemble on R/(2πZ), with joint density proportional to the product over unordered pairs of |exp(iξ_j)−exp(iξ_k)|^β. Write

    X_n(z)=∏_{j=1}^n(1−e^(−iξ_j)z),
    Y_n(θ)=−π^(−1) Im log X_n(e^(iθ)),

where the logarithm is the analytic interior branch normalized to zero at z=0, and its boundary value is taken away from the points; extend by the right limit at points. Define

    m_n=√(2/β)/π (log n−(3/4)log log n),
    σ_n=√(log n/β)/π,
    A_n=sup_θ Y_n(θ)−m_n,
    B_n=−inf_θ Y_n(θ)−m_n.

For an anchor a that is not a point of Ξ_n, let N_n(a,a+ℓ) count points in the positive directed arc (a,a+ℓ], with 0≤ℓ≤2π, and put

    K_n(a)=sup_{0≤ℓ≤2π}|N_n(a,a+ℓ)−nℓ/(2π)|,
    R_n(a)=K_n(a)−m_n−|Y_n(a)|.

All assertions below hold for every fixed finite q and distinct deterministic offsets a_1,...,a_q modulo 2π. The ensemble is almost surely simple and avoids any finite deterministic set of angles. Let G=(G_1,...,G_q) be a standard independent Gaussian vector.

**Theorem.**

(i) The vector (A_n,B_n) is tight, and A_n and B_n have identical one-dimensional distributions for each n. The vector Z_n=(Y_n(a_i)/σ_n)_i tends weakly to G. More strongly, for every sequence V_n of measurable rotation-invariant statistics of Ξ_n, every bounded continuous f:R^q→R, and arbitrary measurable g_n of V_n bounded by one,

    E[f(Z_n) g_n(V_n)] − E[f(G)] E[g_n(V_n)] → 0.       (1)

In particular the Gaussian anchor vector asymptotically separates from the full pair of centered unpinned extremes.

(ii) Let U be a single independent uniform circular angle; rotate all q anchors by this same U. Conditional on Ξ_n, the law of (Y_n(a_i+U)/σ_n)_i converges in probability, in bounded Lipschitz distance, to the deterministic product standard Gaussian law. If μ_n=(δ_{A_n}+δ_{B_n})/2, the law of (R_n(a_i+U))_i conditional on Ξ_n satisfies

    d_TV(Law((R_n(a_i+U))_i | Ξ_n), μ_n^⊗q) → 0          (2)

in probability and in mean. Here d_TV is the supremum of probability differences over measurable events. This is an exact, finite-n-moving reference measure, even without convergence of the unpinned extreme pair. Equivalently for fixed anchors in place of rotated anchors, the same total variation statement holds conditionally on the rotation-invariant sigma-field, with convergence in mean.

(iii) For fixed anchors, the large fluctuation scale of the pinned absolute maximum is

    ((K_n(a_i)−m_n)/σ_n)_i ⇒ (|G_i|)_i.                  (3)

For any subsequence on which (A_n,B_n) ⇒ (A,B), one has joint convergence

    (Z_n,A_n,B_n,(R_n(a_i))_i) ⇒ (G,A,B,(S_i)_i),       (4)
    S_i=A if G_i<0, and S_i=B if G_i>0,

where G is independent of (A,B). On this subsequence the pair (A,B) is exchangeable. The zero-Gaussian-coordinate case can be assigned either value.

(iv) For a single anchor a, the unscaled centered residual has the asymptotically exact finite-n distributional comparison

    d_TV(Law(R_n(a)),Law(A_n)) → 0.                     (5)

Moreover, the joint law of (Y_n(a)/σ_n,R_n(a)) approaches in bounded Lipschitz distance the product law of a standard Gaussian and A_n. No convergence of A_n is assumed for this assertion. Thus after subtracting the explicit random Gaussian-scale anchor correction |Y_n(a)|, the remaining O_P(1) fluctuations are exactly described, in total variation up to an o(1) error, by one unpinned extreme.

The theorem addresses the full-circle anchored KS statistic, not a supremum over both variable endpoints, nor arbitrary shorter or mesoscopic intervals. It is a stable two-scale description, not a claim of an explicit new Gumbel formula for the unpinned characteristic-polynomial imaginary maximum. In particular it does not require solving the joint unpinned extrema problem.

## 2. Classical inputs, with exact normalization

We use two established results and spell out the passage from their conventions.

**Finite-angle Gaussian input.** Killip, Gaussian fluctuations for β ensembles, arXiv:math/0703140, Proposition 2.8, Eq.(2.30), and the circular-case proof in §3 (Lemmas 3.1 and 3.2), establish that for finitely many distinct angles in a fundamental interval,

    ((ψ_{n−1}(θ_i)−n θ_i)/√log n)_i ⇒ N(0,(4/β) I).

Here ψ is the true, uncentered OPUC Prüfer phase, not the phase relative to another fixed angle. Specifically Lemma 3.1 gives variance parameter 4/β and zero off-diagonal limiting covariance; Lemma 3.2 verifies the remaining martingale conditions. The statement in the proof of Theorem 1.2 is precisely for individual true phases before taking differences for arc counts. See https://arxiv.org/pdf/math/0703140.

To match Y_n, the circular-ensemble OPUC representation, as in Paquette–Zeitouni arXiv:2209.06743, Eqs.(1.5)–(1.8), writes the spectral polynomial as

    X_n(z)=Φ*_{n−1}(z)−α z Φ_{n−1}(z),

where α is uniform on the circle independent of the preceding Verblunsky variables. Here Φ* denotes the reflected polynomial normalized to value one at zero. The preceding coefficients are independent rotationally invariant and their squared radii have Beta(1,β(k+1)/2) distributions for k=0,...,n−2 in the increasing OPUC construction. On |z|=1,

    z Φ_{n−1}(z)/Φ*_{n−1}(z)
        =exp(i[nθ−2 Im log Φ*_{n−1}(e^(iθ))]).

This identity directly follows from reciprocal conjugation on the circle; the phase ψ_{n−1}=nθ−2 Im log Φ*_{n−1} is the same continuous lift as in the true Prüfer recursion. Indeed adjoining a Verblunsky coefficient changes this phase by θ−2 Im log(1−γ exp(iψ)); conjugating the rotationally invariant coefficients accommodates equivalent sign conventions. This identifies the laws of the phase processes used by Killip and by Paquette–Zeitouni, not just their mod-2π values.

The quotient zΦ/Φ* is a finite Blaschke product of modulus less than one in the open disk (zeros of Φ are there), so the analytic log of the factor 1−α zΦ/Φ* has imaginary part bounded by π/2 up to boundary away from roots. Both analytic logarithms vanish at zero and so add exactly to the normalized log X_n. Therefore for these angles,

    Y_n(θ)=(ψ_{n−1}(θ)−nθ)/(2π)+O(1),

with absolute error at most 1/2, not depending on n or θ. An equivalent characteristic polynomial with conjugated eigenvalues gives the same ensemble by reflection invariance. It follows that for any fixed finite family of distinct angles modulo 2π,

    (Y_n(θ_i)/σ_n)_i ⇒ N(0,I).                          (6)

A deterministic rotation avoids any choice of endpoint of the coordinate interval; rotation invariance gives (6) for all fixed angles.

**Extrema tightness input.** Chhaibi–Madaule–Najnudel, arXiv:1607.00243, and Paquette–Zeitouni, arXiv:2209.06743, Theorem 1.3, provide tightness of the centered maximum of the imaginary component of the normalized boundary logarithm of the circular-ensemble characteristic polynomial, with centering √(2/β)(log n−(3/4)log log n). Theorem 1.3 explicitly extends the OPUC tightness assertion to the real and imaginary components of the characteristic polynomial itself. Applying both signs and dividing by π gives tightness of A_n and B_n, hence joint tightness. Boundary conventions at the finite jump set do not affect a supremum or infimum: the one-sided limits are approximated at angles off that set. Conjugating all spectral points and evaluating at the reflected angles negates the imaginary log away from jumps, by the analytic log branch, so (A_n,B_n) has the same law as (B_n,A_n).

The result below uses only (6), extrema tightness, and exact rotation/reflection invariance, not deeper asymptotic independence of the extrema. This is important: OPUC and characteristic-polynomial imaginary maxima can differ by a bounded term, which is immaterial for tightness but not for a proposed O(1) marginal law.

## 3. Exact deterministic relation between pinning and extremes

For 0<u<2π, the analytic boundary argument of 1−exp(iu) is (u−π)/2. Each summand in Y_n thus decreases with slope −1/(2π), and jumps upward by one at a spectral point under the right-limit convention. Consequently the right-continuous periodic Y_n has slope −n/(2π) and unit upward jumps, integrates to zero on the circle, and

    N_n(a,a+ℓ)−nℓ/(2π)=Y_n(a+ℓ)−Y_n(a).                (7)

The identity holds for every ℓ including endpoints, taking the entire circle when ℓ=2π. Indeed the right-limit difference includes exactly the jumps after a through a+ℓ. The analytic branch specified in §1 fixes the additive constant, equivalently that of zero angular average.

The full-circle one-sided supremum and negative infimum of the centered count in (7) are exactly m_n+A_n−Y_n(a) and m_n+B_n+Y_n(a). Therefore

    K_n(a)=m_n+max(A_n−Y_n(a),B_n+Y_n(a)).              (8)

Writing y=Y_n(a), the normalized residual is

    R_n(a)=max(A_n−y,B_n+y)−|y|.                        (9)

For y<0 the right side is max(A_n,B_n−2|y|), and for y>0 it is max(A_n−2|y|,B_n). In particular always

    min(A_n,B_n) ≤ R_n(a) ≤ max(A_n,B_n),

and if |y|>|A_n−B_n|/2, the residual is exactly A_n for y<0 and B_n for y>0. The residual could take an intermediate value in the small ambiguous region. There is no independence claim about extrema at this stage.

## 4. Conditional rotated-anchor Gaussian theorem

Let ν_n be the conditional law of the normalized rotated-anchor vector given Ξ_n. This is the pushforward of uniform angular measure by a deterministic function of the realized spectrum, hence a measurable random probability law on R^q.

For a bounded continuous test f, define I_n(f)=∫f dν_n. By Fubini and (6) at every fixed u,

    E I_n(f) → ∫ f dγ_q,

where γ_q is the standard product Gaussian law. To obtain a second moment, let U,V be independent uniform angles independent of Ξ_n. Then

    E I_n(f)^2 = E[f((Y_n(a_i+U)/σ_n)_i)
                    f((Y_n(a_i+V)/σ_n)_i)].

For almost every pair (u,v), the 2q angles are distinct: coincidences across the two blocks require v−u to equal one of the finitely many differences a_i−a_j modulo 2π, and within each block the offsets were distinct. Apply (6) to all 2q angles and dominated convergence in the angular integrations. This shows

    E I_n(f)^2 → (∫ f dγ_q)^2,
    I_n(f) → ∫ f dγ_q in L².                             (10)

For completeness this entails weak convergence in probability of ν_n as a random measure. Take a countable determining class of bounded Lipschitz functions together with continuous compact cutoffs increasing pointwise to one. From any subsequence a further subsequence can be extracted by a diagonal argument where each of these integrals converges almost surely, using (10). Along it the cutoff integrals ensure tightness almost surely, and all weak subsequential limits agree with γ_q by the determining class. Consequently bounded Lipschitz distance d_BL(ν_n,γ_q) converges in probability to zero, and also in mean because d_BL≤2 in the convention where supnorm and Lipschitz constant are bounded by one.

For every one of the 2^q sign patterns ε∈{−,+}^q, let O_ε be its open orthant. The Gaussian measure of the union of coordinate hyperplanes is zero. Continuous upper/lower approximants, or the Portmanteau criterion on the almost surely convergent subsequences just constructed, show

    ν_n(O_ε)→2^(−q)

in probability and in mean; likewise ν_n(f 1_{O_ε})→∫_{O_ε}f dγ_q in probability and mean for every bounded continuous f. In fact there is a uniform form needed later:

    sup_{||f||∞≤1, Lip(f)≤1}
       |∫_{O_ε}f dν_n−∫_{O_ε}f dγ_q| → 0               (11)

in probability and mean. To prove it, replace the orthant indicator by a Lipschitz cutoff equal to the indicator except within distance δ of its coordinate-hyperplane boundary, bounded between zero and one with Lipschitz constant at most 1/δ. The product of the cutoff with f has uniformly bounded supnorm and Lipschitz constant ≤1+1/δ. Its integral error is at most (1+1/δ)d_BL. For the discarded strip, the ν_n masses converge in probability to the corresponding Gaussian masses for every fixed δ>0 by the weak convergence already proved; this Gaussian mass tends to zero as δ↓0. Bound the error by two and obtain mean convergence. The same arguments apply to the zero-coordinate hyperplanes. No conditional independence across anchors was presupposed; it is a consequence of the 2q-angle CLT.

## 5. Stable independence and the small-ambiguity region

A rotation of the spectrum by −u shifts its field by +u. This follows exactly from the product and log branch (or the unique zero-integral staircase), and preserves A_n,B_n. Thus if V_n is invariant, the joint laws of

    ((Y_n(a_i)/σ_n)_i,V_n,A_n,B_n,(R_n(a_i))_i)

and the same vector with all anchors shifted by U agree. This is an equality in distribution for every n, using independent U and rotation invariance of Ξ_n. In particular

    E[f(Z_n)g_n(V_n)] = E[I_n(f)g_n(V_n)].

Taking differences and using the L1 version of (10) proves (1), uniformly over all g_n of magnitude at most one. This is stable relative to invariant statistics even when these statistics vary with n; no claimed stability relative to position-sensitive statistics.

Conditional on Ξ_n, let p_n be the probability that any rotated anchor falls in the ambiguous region

    min_i |Y_n(a_i+U)/σ_n| ≤ |A_n−B_n|/(2σ_n).

The threshold T_n=|A_n−B_n|/(2σ_n) tends to zero in probability by tightness and σ_n→∞. For δ>0, conditioning on Ξ_n fixes T_n, and

    p_n ≤ 1_{T_n>δ} + ν_n{min_i|z_i|≤δ}.

For fixed δ>0 the second term converges in probability to γ_q of the same set, whose boundary has zero Gaussian measure; as δ↓0 this limit tends to zero. Thus p_n→0 in probability and, being bounded by one, in mean. This argument does not incorrectly treat the threshold as independent of ν_n.

Define the measurable vector map M_{A,B}(ε) with coordinate A for ε_i=−, B for ε_i=+. Conditional on Ξ_n, (9) gives an explicit coupling between the residual vector at the common rotated anchors and this map applied to their actual signs, with error probability ≤p_n (assign any sign at zero). The true sign vector conditional on Ξ_n has total variation distance to uniform signs tending to zero, since all its 2^q cell probabilities converge and any zero-coordinate probability tends to zero. Pushforward cannot increase total variation. The image of independent fair signs under the fixed map M_{A_n,B_n} is exactly μ_n^⊗q, including the possibility A_n=B_n, so (2) follows from the triangle inequality. 

For conditional fixed-anchor formulation, let I be the invariant sigma-field and observe that, conditionally on I, fixed anchors have the same law as commonly rotated anchors. To see this, test any bounded measurable vector function against any bounded I-measurable function and average the exact rotation invariance identity over u. Conditional probability is thereby the mixture of the ν_n-based conditional law over the remaining spectral orientations. Since μ_n is I-measurable, conditional convexity of TV gives an error bounded by E[the conditional TV error in (2)|I], which tends to zero in mean. This uses a standard Borel spectrum space (finite unordered configurations on a compact circle) and the usual regular conditional laws on its compact orbit quotient by rotations; the invariant sigma-field can equivalently be generated by this quotient. 

## 6. Joint two-scale limit and one-anchor product theorem

Equation (9) bounds every residual by the same tight A_n,B_n pair, hence the residual vector divided by σ_n tends to zero in probability. Equation (8) with (6) proves (3). The conditional rotated version in bounded Lipschitz distance and probability also follows from §4 and the same bound, which is fixed given Ξ_n.

For (4), use (1) with V_n=(A_n,B_n). On any subsequence where (A_n,B_n) has a weak limit (A,B), (1) gives convergence of (Z_n,A_n,B_n) to the product law, because tests that are products of bounded continuous functions determine joint convergence on these Euclidean spaces and both marginals are tight. E[p_n]→0, and rotation invariance transports this unconditional bad-event estimate to fixed anchors. Therefore the actual residual vector agrees with M_{A_n,B_n}(sign Z_n) outside an event of probability o(1). The map on (z,A,B) is continuous at every z with all coordinates nonzero, which has probability one under the limiting Gaussian. The continuous mapping theorem proves (4). Exchange symmetry of the pair persists in the limit. In general G and S are not independent for q>1: the shared pair of extremes can correlate residuals chosen according to their signs. Formula (4) retains this structure rather than substituting independent copies of a single unpinned extreme.

For q=1, taking expectations in (2) and using invariance yields TV convergence to E μ_n. But reflection symmetry makes E μ_n exactly Law(A_n); this is (5). To prove the stronger product comparison, take any bounded Lipschitz function F on R² with bound and Lipschitz constant at most one. Work at a uniformly rotated anchor. Replacing R_n by the prescribed sign-selected A_n or B_n costs at most 2 E p_n. Given Ξ_n, the remaining integral is

    ∫_{z<0} F(z,A_n) dν_n(z) + ∫_{z>0} F(z,B_n) dν_n(z),

plus negligible zero-set contribution under any sign convention. Uniformly over all such F, (11) shows that replacing ν_n by γ_1 costs o(1) in expectation, even though the integrands depend on the extrema. Thus its unconditional integral differs by o(1) from

    E ∫_{z<0} F(z,A_n) dγ_1(z)
      + E ∫_{z>0} F(z,B_n) dγ_1(z).

Since A_n,B_n have identical marginals, this is exactly E[F(G_1,A_n)] with G_1 independent of A_n. Rotation invariance transfers the statement back to the fixed anchor. This proves the bounded Lipschitz product comparison without a subsequence. The corresponding exact independence of a single residual and Gaussian in every subsequential limit is a corollary.

## 7. Prior context and limitations

Fyodorov–Le Doussal, arXiv:2001.04135, Phys. Rev. Lett. 124 (2020) 210602, introduces maximal centered counting-staircase deviations and notes the absolute KS problem in the introduction. Its conclusion (PDF p.4) distinguishes one-sided maximum statistics from the additional problem of the joint maximum/minimum law. We study the full-circle case of that question: pinning itself produces a larger Gaussian fluctuation, whereas the O(1) residual can be compared exactly to the unpinned maximum in distribution. We do not assert a solution for shorter intervals, joint extrema on all intervals, full asymptotic cumulants, or an explicit identification of the unpinned pair. The one-sided Gaussian scale and finite-angle CLT are prior work (Killip and Fyodorov–Le Doussal). Unpinned tightness is Chhaibi–Madaule–Najnudel and Paquette–Zeitouni as above; the latter's Theorem 1.4 gives a centered OPUC maximum limit. Their Conjecture 1.13 concerns joint unpinned extrema and is not resolved here.

Paquette–Zeitouni arXiv:2209.06743, PDF p.11, Corollary 1.12, appears to write a centering involving subtraction of nθ directly from twice the imaginary log of X_n. Under the normalized analytic characteristic-polynomial convention used here, the imaginary log has slope n/2 between jumps, so subtracting nθ from twice that imaginary log instead gives a monotone staircase, with endpoints separated by 2πn. Thus the displayed expression cannot under that convention have the stated logarithmic extreme centering. This may be a notation or transcription issue; no author-confirmed correction is claimed. We deliberately use only their explicitly stated Theorem 1.3 tightness for the characteristic polynomial and their exact OPUC representation, not Corollary 1.12 or any interpretation of its marginal formula. Lambert–Najnudel–Paquette–Zeitouni arXiv:2611.38764 has recent adjacent extreme-chaos results, including the imaginary-component analogues discussed in the abstract and imaginary OPUC components. This recent work is credited as an adjacent extreme-law advance; we do not infer an explicit unpinned characteristic-polynomial imaginary maximum law from its abstract. We make no novelty claim about those laws.

Internal repository exact source-ID screen and direct WRS catalog screen (12,447 works) for both source IDs 2001.04135 and 2209.06743, pinned Kolmogorov–Smirnov, and Fyodorov Le Doussal extremes found zero matching records. Conventional and indexed alternative-catalog searches for the specific conditional pinned two-scale law and rotating-anchor stable independence found no exact match. These are provisional checks and cannot rule out all prior work. The candidate's distinctive contribution is the finite-angle-to-conditional-rotation second moment argument, the TV residual mixture comparison at all fixed finite distinct anchors, and joint Gaussian/extremal separation on this moving scale. It is not a claim of first understanding one-sided fluctuations, first Gaussian arc count CLT, first unpinned tightness, or first solution of the joint-unpinned-extrema problem.

**End reviewed manuscript.**
