# Density-tilted planar conditioned convex-hull laws: weighted affine arclength and full joint empirical rates for arbitrary positive continuous densities

Candidate concise addendum, December 25, 2026. This theorem is a rigorous consequence of the joint empirical large deviation theorem in companion [2], itself based on [3]. The new mechanism is an exact bounded continuous change of sampling law. Both companion and present addendum require appropriate internal review before release; no claim of external peer review.

## 1. Scope and exact result

Let K⊂R² be compact convex with positive area, and let f:K→(0,∞) be continuous, with ∫_K f(x)dx=1. We first take |K|=1; the general case follows by an affine scaling as explained below. Write μ_f(dx)=f(x)dx. On a sample of n+m iid μ_f points, condition on the hull H having exactly n vertices, and let B_n,J_m denote their empirical vertex and interior probability measures. When m=0, only the vertex measure is used. Let C range over nonempty compact convex subsets of K.

Use the conventions of [2] for the unnormalized planar affine arclength measure in normal coordinates ρ_C=r_C^{2/3}dθ, its mass L(C), and its unnormalized spatial boundary pushforward \(\bar\rho_C = (x_C)_#ρ_C\), where x_C is the unique support point at ρ_C-almost every normal. On degenerate or zero-affine-perimeter sets \(\bar\rho_C=0\). Define the density-weighted affine measure and weighted affine perimeter

    σ_C^f(dx)=f(x)^{1/3} \barρ_C(dx),    L_f(C)=σ_C^f(K),
    a_C^f=σ_C^f/L_f(C) when L_f(C)>0,
    U_C^f=μ_f|_C/μ_f(C) when μ_f(C)>0.

These reference measures are intrinsic geometric quantities relative to the given ambient sampling density, not uniform substitutes. In the smooth positively curved case

    L_f(C)=∫_{∂C} f(x)^{1/3} κ(x)^{1/3} ds.

For λ≥0 define

    M_{λ,f} = max_{C⊂K} [L_f(C)^3 μ_f(C)^λ],

using a zero exponent convention when λ=0; zero L always gives zero score. This maximum exists and is positive and finite, as follows also from the compact variational optimization in the proof below.

**Theorem.** Suppose n→∞.

(a) If m_n/n→λ∈(0,∞), the conditional triples (H,B_n,J_m) obey a speed-n large deviation principle with good rate

    I_{λ,f}(C,b,j)
      = log M_{λ,f}+3 E(b||σ_C^f)+λ E(j||μ_f|_C),         (1)

where E(P||σ)=D(P||σ/σ(K))−logσ(K) for finite positive total mass reference σ, and ∞ for zero mass. Equivalently, at finite-rate bodies,

    log M_{λ,f} − log[L_f(C)^3 μ_f(C)^λ]
      +3D(b||a_C^f)+λD(j||U_C^f).                        (2)

Consequently the conditional zero-rate triples are exactly (C,a_C^f,U_C^f) for bodies maximizing the weighted variational objective. Every neighborhood of this set receives conditional probability tending to one exponentially at speed n. If the maximizer is unique, this gives full joint exponentially concentrated convergence. No uniqueness for arbitrary f is asserted. No additional normal-selection rate is needed for this addendum.

Moreover the unconditioned probability Q^{K,f}_{n,m} of exactly n vertices satisfies

    lim [log Q^{K,f}_{n,m_n}+2n log n]/n
        = log(e²/4)+B(λ)+log M_{λ,f},                   (3)

where \(B(λ)=(1+λ)\log(1+λ)−λ\log λ\), B(0)=0.

(b) If m_n/n→0 (including m_n=0 and allowing arbitrary sublinear sequences), the pairs (H,B_n) obey a speed-n LDP with good rate

    I_{0,f}(C,b)=log M_{0,f}+3 E(b||σ_C^f),               (4)

and the same probability asymptotic (3) holds with λ=0. This includes the exact density-weighted asymptotic for n iid points all in convex position. No rate for the sublinear number of interior points is asserted.

(c) If m_n/n→∞, the pairs (H,J_m) obey a speed-m LDP with good rate

    I_{∞,f}(C,j)= E(j||μ_f|_C)
              = −log μ_f(C)+D(j||U_C^f)                 (5)

when μ_f(C)>0, infinity otherwise. The hull-only rate is −log μ_f(C), and the unique zero pair (K,μ_f) gives conditional exponential concentration of the whole container and its interior sampling distribution at speed m. No boundary empirical rate in this diverging-ratio regime, nor exact leading unconditioned probability at arbitrary diverging m/n, is asserted.

## 2. Exact density change and bounded exponential tilts

Under uniform area-one sampling and the same condition, denote the conditional sample law by P^0_{n,m}. Because vertex labels and interior labels partition all sample points uniquely on the event, the full iid density multiplier is exactly

    ∏_{sample z} f(z)
       = exp[n∫log f dB_n + m∫log f dJ_m].              (6)

If m=0 omit the interior term. Hence the density-f conditional law is precisely the normalization of P^0_{n,m} multiplied by (6); its unconditioned event probability is the uniform event probability times the P^0_{n,m}-expectation of (6). Since f is positive continuous on compact K, log f is real, bounded and continuous. There is no problem at boundary points and no tail truncation.

We recall the standard bounded exponential-tilt consequence of an LDP. If laws P_n on a compact metric space X obey a speed-s_n LDP with good rate I, and bounded continuous functions V_n converge uniformly to a bounded continuous V, then the laws proportional to e^{s_n V_n}P_n obey a speed-s_n LDP with good rate

    I^V(x)=I(x)−V(x)+sup_{z∈X}(V(z)−I(z)),             (7)

and their logarithmic normalization divided by s_n tends to the displayed supremum. This is Varadhan's bounded-continuous lemma plus its restricted integral upper and lower versions: for closed F, cover by finitely many sets where the potential oscillates by at most ε, use the original closed-set upper bounds on their closures, and take the largest exponent; for an open O, restrict to a small open neighborhood of one x∈O where the potential is ≥V(x)−ε and apply the original LDP lower bound. Let ε→0. Uniform convergence of V_n changes each normalized log bound by o(1). The same conclusion holds when the actual multiplier is e^{s_n V_n} times a factor between exp(−o(s_n)) and exp(o(s_n)) uniformly, even if the extra factor is measurable with respect to more latent variables: integrate it out, preserving these deterministic bounds. This elementary tilt principle is classical, not claimed new.

For positive finite λ use the spatial joint LDP [2, Theorem 2] at speed n, with rate

    I^0_λ(C,b,j)=log M_{λ,1}
                 +3 E(b||\barρ_C)+λ E(j||Leb|_C).

The multiplier (6) has potential V_n(C,b,j)=∫log f db+(m/n)∫log f dj, converging uniformly to V(C,b,j)=∫log f db+λ∫log f dj. For alternative finite reference measures, the following identity holds, including infinite cases:

    3 E(b||\barρ_C)−∫log f db = 3 E(b||f^{1/3}\barρ_C),
    E(j||Leb|_C)−∫log f dj = E(j||μ_f|_C).              (8)

Indeed the references in each line are equivalent (positive bounded density multipliers), and subtracting the logarithm of the multiplier in the Radon–Nikodym expression gives (8). The infinitude of an entropy cannot be canceled by a bounded integral.

For a fixed C of positive affine perimeter and area, minimization over b and j in the right sides of (8) gives exactly −3log L_f(C) and −log μ_f(C), with unique minimizing probabilities a_C^f and U_C^f (probability relative entropy is zero only at equality). For zero references the cost is ∞. Consequently taking the supremum in (7) gives the exact tilt normalization at speed n

    sup(V−I^0_λ)
       = log M_{λ,f}−log M_{λ,1}.                       (9)

The supremum is attained at a finite-rate point because I^0 is good, V continuous, triple space compact, and a disk C within K with its affine/uniform probabilities has finite rate and f bounded positive. Thus its projected C attains the displayed weighted maximum, finite positive, without any separate continuity theorem for weighted affine perimeter. Equations (7)–(9) give (1)–(2). They also identify the full zero set. The rate is good by (7); a closed set separated from its zero set compactly has positive infimum, yielding the exponential concentration assertion.

The exact unconditioned probability asymptotic (3) follows by multiplying the uniform event probability, whose normalized logarithm is log(e²/4)+B(λ)+log M_{λ,1} by [3, Theorem A], by the tilt-normalization expectation from (9). In particular the factor e²/4 is unchanged, with no hidden density contribution beyond L_f³.

## 3. Vanishing ratios (including convex position) and the reference joint marginal

For completeness the uniform spatial pair (H,B_n) obeys, for every m/n→0, the rate

    I^0_0(C,b)=log M_{0,1}+3 E(b||\barρ_C)               (10)

at speed n. This is the boundary-only version of the proof in [2] with the interior test removed. Here is why no positive-ratio assumption is hidden in that reduction.

In its upper bound [2, §4], remove the interior empirical constraint and integrate all m interior coordinates freely. The volume factor is A(H)^m≤1, so drop it; the remaining retained boundary cap entropy and local test bound (14)–(15),(17)–(20) in [2] are unchanged. With λ=0 the upper bound rate has no area term (there is no expression of the form zero times infinite entropy), and [3] supplies the whole-space normalization log(e²/4)+log M_{0,1}. For the lower bound with any C of positive L and any b of finite entropy relative to its affine probability, first choose a supporting normal lift as in [2, §6] and a smooth inner approximation S of C with positive area, then carry out the coarse-to-fine boundary allocation in [2, §5]. The admissible hulls are near S and have area at least a fixed a>0. The freely integrated m points then contribute a factor at least a^m, whose log/n tends to zero, including m=0. Thus the lower cap entropy proof is unchanged. The normal-to-spatial compact support-coupling argument applies with no interior coordinate. This proves (10) from the same detailed proof already needed for [2]. We do not claim priority for known unweighted empirical law variants; the nonuniform consequence is the purpose of this paragraph.

Now in (6) the interior log term has absolute value ≤m||log f||∞=o(n) uniformly, including its absence at zero m. Apply (7) to the marginal (H,B_n) at speed n with potential ∫log f db, using the uniformly negligible remaining density factor. The same entropy identity (8), minimizing over b only, gives rate (4) and normalization log M_{0,f}−log M_{0,1}, with maximum attained as before. The uniform probability asymptotic [3] at λ=0, including sublinear m, gives (3) again because B(0)=0. In particular for m=0 this is the density-f all-convex-position event itself.

## 4. Diverging ratios and interior law

If m/n→∞, use [2, Theorem 3] for the uniform conditional marginal (H,J_m), at speed m, which has rate E(j||Leb|_C). In (6) the vertex term has absolute value ≤n||log f||∞=o(m) uniformly. Thus the tilt principle at speed m uses only ∫log f dj. Identity (8) gives the unnormalized new rate E(j||μ_f|_C). Its minimum over C,j is zero because μ_f(K)=1 and it is minimized at C=K,j=μ_f. Indeed for any C, E(j||μ_f|_C)=−log μ_f(C)+D(j||U_C^f)≥0. Since f is strictly positive and every strict compact convex inclusion C⊊K with K full-dimensional omits a positive-area region, equality μ_f(C)=1 forces C=K, and then D=0 forces j=μ_f. Thus the normalization correction in (7) is zero, the new rate is exactly (5), and goodness and exponential concentration follow. Minimizing over j gives the hull-only rate with the value ∞ if μ_f(C)=0.

## 5. General area K and remarks on shape

Although the proof used unit-area uniform sampling for convenience in applying [2] and [3], the theorem is literally unchanged for |K|≠1. To see this choose a similarity T(x)=s x with s=|K|^{-1/2} (a translation can also be added), giving transformed container K′ of area one and transformed probability density f′(Tx)=s^{-2}f(x). Ordinary affine perimeter scales under this map as s^{2/3}; the affine arclength measure as an unnormalized spatial measure also scales by this factor under pushforward. Therefore f′(Tx)^{1/3} multiplies by s^{-2/3}, and the two factors cancel exactly:

    σ_{TC}^{f′}=T_# σ_C^f,   μ_{f′}|_{TC}=T_#(μ_f|_C).

Thus L_f(C), μ_f(C) and all their finite reference relative entropies are invariant under the combined similarity and change of sampling coordinates. Hausdorff/weak topologies transport bijectively and the event probability is unchanged. The statements (1)–(5) and constants follow in the original area.

The source [1] treats uniform sampling in anchored and general conjectural containers; a direct predecessor for **density-weighted affine arclength** itself is Bates–Sen [4, Eq.1.3], in a different longest convex-chain problem with prescribed triangular domain. We credit explicitly its p^{1/3} coefficient and make no claim to have invented density-weighted affine arclength. The present result concerns rare unanchored whole convex-hull conditioning on the number of vertices, exact exponential rate and empirical joint LDP under arbitrary continuous positive sampling density. A density can change the maximizing body and may create multiple maximizers; the theorem intentionally describes the entire maximizing set without a false uniqueness assertion. No claims for densities vanishing somewhere or unbounded domains (where the bounded tilt would require new work) are made.

## References

[1] J.-F. Marckert, M. Morin, Conditioning random points by the number of vertices of their convex hull: the bi-pointed case, arXiv2510.26330v1, https://arxiv.org/abs/2510.26330 . Anchored uniform empirical laws and finite/diverging ratio shape discussion, exact Theorems1.3–1.4 and Remark1.5, unanchored Conjectures1.20–1.21.

[2] Companion candidate, *Joint large deviations of the hull, boundary-point empirical measure and interior-point empirical measure in planar conditioned random convex hulls*, exact SHA256 387e1af5ee364c10cf055bacb26ccecd6f015a3ecb7258a181e5d85fd1b540ed (37,528 bytes). Its Theorem2 gives the uniform spatial joint LDP, Theorem3 the diverging-ratio joint interior LDP. This addendum is a direct mathematical consequence and does not purport to be independently established if its antecedent is not verified.

[3] Companion reviewed-v2 finite-ratio hull LDP, exact SHA256 9392ffcb6ee2850c04187393ca3396afc110352335f79f10425d7911b096877c, two independent internal audits passed. Public version at commit 60787ce6ba9e7508a715e50a72cad0b82ce8f9ca, https://github.com/blakestone-x/math/tree/60787ce6ba9e7508a715e50a72cad0b82ce8f9ca/Geometry/Marckert-Morin-Conj120-121-Conditioned-Planar-Hull-Weighted-Affine-Perimeter-LDP-20261225 . The classical uniform convex-position and affine-perimeter tools of Bárány 1999 are credited there.

[4] E. Bates, A. Sen, Longest convex chains with i.i.d. points, arXiv2608.09105v2, revised October11 2026, https://arxiv.org/pdf/2608.09105 . Their exact Eq.(1.3) defines the integral ∫[g''(x) p(x,g(x))]^{1/3}dx and interprets it as density-weighted affine arclength for their anchored longest-chain functional; Theorem1.1 concerns the length asymptotic for longest chains, not the unanchored whole conditioned sample hull law or joint rate here.

[5] Standard bounded-continuous exponential tilting of large deviation principles (Varadhan's lemma and localized upper/lower versions), relative entropy normalization and density-change identities, recalled explicitly in §2. No new probability theorem is claimed for those generally valid tools.

Prior screening: conventional indexed searches for nonuniform convex position probability and weighted affine measures found [4] as an adjacent explicit weighted-affine result, not the joint conditional rate. Direct supplemental WRS screen of 12,447 works returned zero for nonuniform sampling convex position weighted affine perimeter probability and density weighted affine arclength conditioned random hull joint large deviations; random convex hull conditional vertex count nonuniform density returned one unrelated block-beta face-count/facet-fluctuation result. Exact Bates–Sen arXiv2608.09105 returned zero (their conventional primary source [4] directly checked and credited). Priority provisional; no external peer review or machine checking.

**End candidate.**
