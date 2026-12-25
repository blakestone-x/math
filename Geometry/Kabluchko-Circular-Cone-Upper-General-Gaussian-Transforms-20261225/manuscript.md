# Circular cones give the upper convex-order extremum for every increasing Gaussian projection transform

Reviewed internal mathematical manuscript, December 25, 2026. Two independent internal mathematical reviews passed (Director and Recovery4); see the companion audit files `Kabluchko-General-Gaussian-Projection-Upper-Convex-Order-Director-Independent-Cold-Audit-20261225.md` and `Kabluchko-Gaussian-Upper-Convex-Order-General-Increasing-Transforms-Independent-Recovery4-Cold-Audit-20261225.md`. This status-only update preserves the exact mathematical candidate SHA256 cf510987fad32121d0de085d0abdf6e223c08e22db444124164f04196d9b4bb2. No external expert peer review or machine verification is claimed. This is a short upper-side companion to the independently internally reviewed lower theorem [2]. Kabluchko [1, arXiv2612.27645v1, December16, 2026, Theorem 1.10] already proves the convex-order maximum for all positive powers of spherical and Gaussian metric-projection lengths. The general spherical increasing-transform maximum below is an immediate consequence of his exact spherical neighborhood single-crossing lemma and is credited as such, not asserted as a distinct new proof. The genuinely broader step is Gaussian **nonhomogeneous** increasing transformations, for which his positive-power radial mean identity does not match spherical means. We preserve single crossing directly through the Gaussian radial kernel by a likelihood-ratio argument. This yields a full two-sided extremal envelope together with [2] for arbitrary increasing transforms. No new claim for the positive-power upper theorem, circular-cone intrinsic-volume maximum, or its equality geometry.

## 1. Exact statement

Let d≥2, g be standard centered Gaussian in R^d, and U uniform on the unit sphere. For a closed convex cone C, write

    S_C=||Π_C(U)||²∈[0,1],    T_C=||Π_C(g)||²∈[0,∞).

In the Gaussian version let f:[0,∞)→R be continuous strictly increasing and E|f(χ²_d)|<∞, where χ²_d is chi-square with d degrees of freedom. In the spherical version let f:[0,1]→R be continuous strictly increasing. These are the same hypotheses as in [2].

For each version and every attainable value s of E f(T_C) (respectively E f(S_C)), a cone C_max maximizing f(T_C) (respectively f(S_C)) in convex order is the unique up to orthogonal transformations circular cone with the same prescribed moment, except that the trivial extreme moments f(0) and E f(||g||²) (Gaussian), or f(0) and f(1) (spherical), are realized only by {0} and R^d, respectively. For a nonzero proper cone C, the circular family can be written

    Circ_d(α;e)={x∈R^d: ⟨x,e⟩≥||x||cos α},
    0≤α≤π/2,  ||e||=1.

Its endpoint choices α=0,π/2 are a ray and a halfspace through the origin. The angle α of C_max is determined by s, separately for the Gaussian and spherical versions (they need not agree for nonhomogeneous f).

**Theorem.** At the fixed respective moment s,

    f(T_C) ≤cx f(T_Cmax)        (Gaussian),
    f(S_C) ≤cx f(S_Cmax)        (spherical).

If C is not orthogonally equivalent to C_max, then these inequalities are strict for every stop-loss test (x−t)_+ with t strictly between the endpoints of the range of f. In particular equality of the distributions, or equality of expectation of any strictly convex test with finite expectations, characterizes the circular-cone class (with the trivial endpoint conventions above). No smoothness, pointedness or full-dimensionality of C is required.

The positive-power instances f(x)=x^{q/2}, q>0, including their equality cases, are exactly [1, Theorem1.10] and not new. The arbitrary f spherical assertion is also a direct consequence of the source's precise Lemmas 2.1, 2.4 and 2.5. The additional Gaussian assertion concerns transformations such as log(1+x), x/(1+x), or nonhomogeneous increasing polynomials, not just powers; no independent common spherical matching moment is assumed. The proof gives this extension without requiring the homogeneity used in [1, Eq.(2.10)].

## 2. Moment matching and the original spherical crossing

Projection length is monotone under cone inclusion. Indeed as in [1, Eq.(1.39)], for any x,

    ||Π_C(x)||=sup_{y∈C∩B}⟨x,y⟩,

where B is the Euclidean unit ball. If K⊊C are closed cones, choose unit u∈C\K; then ||Π_C(u)||=1 and ||Π_K(u)||<1. By continuity strict inequality occurs on a nonempty open subset of directions, positive probability for U and g. Thus every f under our hypotheses gives E f(S_K)<E f(S_C) and E f(T_K)<E f(T_C). This is the straightforward general-f form of [1, Lemma2.2]. For the Gaussian version, all integrals are finite by monotonicity, f(0)≤f(T_C)≤f(||g||²); for the spherical version they are bounded.

Every nonzero proper closed convex cone contains a ray and lies in some halfspace through the origin (separate it from an exterior point, equivalently choose a nonzero vector in its polar). The circular family of angles α from0 toπ/2 is nested and depends continuously on α in projection length; [1, §2.1] gives the explicit truncated distance from a cap. Thus expectations of f along it vary continuously and strictly increasingly, by bounded or dominated convergence, from the ray mean to the halfspace mean. These bracket the means for every nonzero proper cone. Endpoint equality forces C itself to be a ray or halfspace by strict inclusion monotonicity. The trivial cones are the unique extremizers of the endpoint zero/full mean by the same reasoning (or take any direction v∈C or C^∘ and its open neighborhood). Consequently a matching circular cone always exists uniquely up to its axis orientation in the appropriate version. We may restrict to α∈(0,π/2) in all nontrivial comparisons.

Fix any circular cone B=Circ_d(α;e) and any nonzero proper C, without yet matching means. Let

    Δ(u)=P(S_C≥u)−P(S_B≥u),       0<u≤1.

Put Δ(u)=0 for u>1 (and also Δ(0)=0 if needed). The exact source [1, Lemma2.1, (2.3)] identifies the tail at u>0 with the spherical measure of the angular neighborhood of the section C∩S^{d−1} at radius arccos(√u). Because B's section is a spherical cap, its Lemma 2.4 gives:

* Δ(u) has at most one sign transition as u increases, from nonnegative to nonpositive, ignoring zeros.
* For a circular comparator of interior angle, if Δ(u₀)>0 then Δ(u)>0 for every 0<u<u₀; if Δ(u₀)<0 then Δ(u)<0 for every u₀<u≤1.

The first point follows because the neighborhood comparison once nonnegative stays nonnegative as radius increases, and the radius is strictly decreasing in u. For the positive persistence use the strict assertion in [1, Lemma2.4]; the comparison cap never fills the sphere at radii <π/2 for α<π/2. Negative persistence follows from contraposition of its weak assertion. These are direct prior consequences independent of a power transform.

Also, Δ is identically zero a.e. only if S_C and S_B have the same distribution: the tails with ≥ are left-continuous at positive u, so equality a.e. implies equality at all interior thresholds and both endpoint atoms by limits. At an interior circular angle, source Proposition2.7 (Gao–Hug–Schneider polar solid-angle equality criterion) shows that equality of the two endpoint atoms v_0,v_d forces C to be circular with this angle. Indeed by [1, Eq.(2.4)] these atoms are precisely P(S_C=0), P(S_C=1). This equality tool is strictly prior.

If means E f(S_C), E f(S_B) are matched in the spherical version, the strictly increasing f simply reparametrizes the thresholds in Δ. Its sign transition and strict persistence carry over. Matched means imply the integral of the transformed tail difference is zero; if the distributions differ there must be both signs. Source Lemma2.5 then implies convex order with B as upper extremum. To spell out strictness, if the crossing threshold is t*, the signed tail difference is strictly positive at every interior threshold below some positive-sign threshold and strictly negative above some negative-sign threshold. Hence for any t≤t*, the stop-loss difference equals minus the integral below t and is strictly negative; for t≥t*, it equals the integral above t and is likewise strictly negative. This is simply the source's spherical proof with a monotone threshold substitution. No new spherical extremal method is asserted.

## 3. Gaussian single crossing survives multiplication by the radius

We now establish the extra step. For a standard Gaussian, write g=RU where R=||g|| is independent of the uniform direction U, with Y=R²∼χ²_d. Projection onto a cone is positively homogeneous, so T_C=Y S_C and T_B=Y S_B in distribution, with the independent factor Y common in law. For t>0 define

    D(t)=P(T_C≥t)−P(T_B≥t).

Integrating over the χ²_d density and changing variables u=t/y, with the integrand zero on u>1, gives the exact formula

    D(t)= ∫₀¹ Δ(u) K_t(u) du,
    K_t(u) =
      [t^{d/2}/(2^{d/2}Γ(d/2))]
         u^{-(d/2+1)} exp(−t/(2u)),  0<u<1.      (1)

There is no issue at u=0: for any fixed positive t the exponential factor makes the kernel integrable there despite its power. At u=1 a spherical atom changes Δ's value at a single point only and the χ² radial law is continuous, so the formula correctly includes all projected atoms without extra terms at positive t. The Gaussian atom at zero is handled separately by the tail for t≤0 and the limit at t↓0; no atom is discarded in a stop-loss integral.

For 0<t₁<t₂ the ratio of the two kernels is

    K_t₂(u)/K_t₁(u)
       = (t₂/t₁)^{d/2} exp(−(t₂−t₁)/(2u)),       (2)

a strictly increasing positive function of u. This is exactly the feature needed for the sign orientation.

If Δ has only one sign a.e., D has the same sign everywhere by positivity of the kernel, and if Δ≠0 a.e. it is strict. Otherwise fix a crossing u_*∈(0,1) with Δ≥0 below u_* and Δ≤0 above it, and both positive and negative signs on sets of positive Lebesgue measure. Write r(u)=K_t₂(u)/K_t₁(u). Since (2) is strictly increasing,

    D(t₂) = ∫ Δ(u)K_t₁(u) r(u)du
           < r(u_*) ∫ Δ(u)K_t₁(u)du
           = r(u_*) D(t₁).                         (3)

The pointwise inequality follows by multiplying Δ≥0 by r(u)≤r(u_*) below the crossing, and Δ≤0 by r(u)≥r(u_*) above. It is strict because r is strictly increasing away from u_* and the nonzero Δ signs occur on positive-measure sets, while K_t₁>0. All integrals exist by the bounds |Δ|≤1 and integrability of the kernels; r is bounded above on 0<u≤1 for t₂>t₁. Thus D(t₁)≤0 implies D(t₂)<0 at every later threshold, and by contraposition D(t₂)≥0 implies D(t₁)>0 at every earlier one. In particular D has at most one sign transition from positive to negative, even if some interval or isolated threshold has difference zero. This is the required Gaussian analogue of [1, Lemma2.4], obtained directly at the base squared projection distribution rather than from a matched spherical positive-power mean. It does not require f to be homogeneous.

For completeness, equality of two projected Gaussian distributions implies equality of the intrinsic-volume weights. By the master Steiner formula [3, Theorem3.1, Corollary3.2], the density difference on x>0 for two cones with coefficients c_i=v_i(C)−v_i(B) is

    x^{-1}e^{-x/2} Σ_{i=1}^d
              c_i (√x)^i / [2^{i/2} Γ(i/2)],       (4)

with the possible atom c_0 at zero. Equality of laws forces equality a.e. of the densities, so the polynomial in (4) vanishes identically (its zeros would otherwise form a finite set), and c_i=0 for i≥1. Equal total probability then gives c_0=0. In particular the spherical mixture of beta laws in [3, Proposition3.4] (or its ratio derivation in [2]) agrees too, and equality with an interior circular cone B forces the geometric class by the endpoint/polar criterion recalled above. Thus no extra equality cases arise through the radial smoothing.

## 4. Match the Gaussian moment after the crossing argument

Now choose B=C_max by matching the prescribed Gaussian transformed mean E f(T_C)=E f(T_B), not their spherical means. If C is not of that circular class, then the Gaussian projection distributions differ by (4) and the equality characterization. Their tail difference D is not zero a.e. on (0,∞); indeed the tails are continuous there by the mixture densities, and agreement at all positive thresholds would determine the atom at zero as well.

The distribution of f(T_C) is an increasing threshold reparametrization of T_C, so its tail difference with f(T_B), at a threshold t strictly between f(0) and sup f, is D(f^{-1}(t)). The inverse exists on that open interval since f is continuous strictly increasing; if sup f is finite it is not attained at any finite x. All tails outside this interval agree except possibly at lower endpoint itself, which is immaterial to Lebesgue integration. The transformed variables are integrable by our assumption. Their equal means imply, as in [1, Lemma2.5], that the transformed tail difference has integral zero. Distinct laws force nonzero tail difference on an interval (continuity at positive interior thresholds), so it assumes both positive and negative values in the interior. In particular the one-sign case of Δ in Section 3 is impossible, and the strict persistence conclusions of (3) apply. Thus the transformed tail difference has a single + to − crossing and is strictly positive on an interval adjacent to f(0) and strictly negative on an interval adjacent to sup f (the latter may extend to +∞).

For any interior threshold t, the stop-loss difference

    E(f(T_C)−t)_+ − E(f(T_B)−t)_+

equals the integral of the transformed tail difference above t, by the usual tail representation. On the negative-sign side this is strictly negative due to the negative persistence all the way to the upper endpoint. On the positive side it can instead be written as minus the integral below t, using equality of transformed means; it is strictly negative because the positive sign persists all the way to the lower endpoint. This includes the crossing threshold itself. Consequently f(T_C)≤cx f(T_B), and all asserted interior stop-loss inequalities are strict if the cones differ in the circular class.

Equality of expectations for a strictly convex test with finite expectations is equivalent to equality of distributions by the standard martingale characterization of convex order (see [1, Lemma2.6], [4]). Equality of distributions of f(T) is equivalent to equality of T laws since f is injective, and then the geometric equality case follows from (4) and [1, Proposition2.7]. If C already belongs to the circular class, the matched angle is unique and all inequalities are equalities.

This proves the Gaussian result and hence the full stated theorem, with a prior-based spherical proof and a strictly broader Gaussian transformation rule. At positive powers this reproduces the source's existing theorem; no credit for that case is claimed. In conjunction with the lower theorem in [2], arbitrary increasing f now have an exact lower and upper envelope. The lower geometry is the appropriately shifted planar wedge (or subspace when its moment matches), the upper geometry the matched circular cone. The two moment normalizations may choose different cones for nonhomogeneous f, and this is part of the claimed result, not a common-angle assertion.

## 5. Exact sources and priority

[1] Z. Kabluchko, Extremal properties of circular cones, arXiv2612.27645v1, https://arxiv.org/abs/2612.27645 ; exact PDF https://arxiv.org/pdf/2612.27645v1 . Theorem1.10 and §2 prove the full positive-power upper extremum with strict stop-loss and equality cases. Lemma2.4 is the exact spherical single-crossing property used here; Lemma2.5 is the matched-mean crossing criterion. Eq(2.10) matches Gaussian and spherical positive-power means, relying on homogeneity, and Eq(2.13) transfers the convex order by radial scaling. The present Eq(1)–(3) transfers the *tail crossing* before matching any transformed moment, thus applies to general nonhomogeneous f. No new claim for Lemma2.4 or its direct spherical monotone-transform corollary. Proposition2.7 gives the equality solid-angle characterization, crediting Gao–Hug–Schneider as its source.

[2] The exact lower convex-order extremal cones: shifted planar wedges, linear subspaces and every transformed metric-projection length, companion internal mathematical manuscript, exact lower proof SHA256 8087568a57bb9cf7dc02bcce43c8ce3dd352def2e9f8310bf71acad5f10b3975 and status-only reviewed v2 SHA256 b83643d0302f71248dded5ca6e4ad2dabf52f25b7dbcb7e6d86e1f9585855469. Two internal independent reviews passed, no external expert review. Its lower results are not repeated here.

[3] M.B. McCoy, J.A. Tropp, From Steiner formulas for cones to concentration of intrinsic volumes, Discrete Comput. Geom.51 (2014), 926–963, arXiv1308.5265, https://arxiv.org/abs/1308.5265 . The master Steiner distribution and its spherical counterpart are classical prior ingredients, in particular Theorem3.1, Corollary3.2, Proposition3.4.

[4] M. Shaked, J.G. Shanthikumar, Stochastic Orders, Springer 2007, §3.A. Standard convex-order and stop-loss characterization.

The broader Kabluchko pre-research WRS gate exact 2612.27645 and author/title were zero, and conventional exact searches returned the recent source and no distinct general Gaussian monotone-transform proof. The supplementary direct WRS screen of 12,447 works returned zero for Gaussian circular cone monotone transform convex order, Gaussian projection single crossing radial convolution circular cone, and Kabluchko arbitrary monotone projection transform maximum. General single-crossing preservation by monotone likelihood ratio kernels is a standard probabilistic mechanism; no first invention claimed for that mechanism itself, only this explicit extension of the source's Gaussian projection result. Priority provisional. No machine verification or external peer review.

**End reviewed manuscript.**
