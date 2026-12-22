# Finite integrated-tail regime: identical marked law does not fix the nonlinear boundary operator

This is an exact structural barrier for obtaining a stochastic constant directly from the continuum potential. It is **not** a proof of distinct third-order constants or failure of convergence for a fixed model.

Let d=log 2. A bright child has raw displacement +d and exponential weight 2; a dark child has displacement −d and weight 1/2. In both laws, with probability 6/7 a family consists of one dark child (marked family weight B=1/2). Otherwise B=4 with the conditional specifications:

| Law | Counts (bright,dark) in rich family |
|---|---|
| A | (2,0) with probability 3/4; (1,4) with probability 1/4 |
| B | (2,0) with probability 7/8; (0,8) with probability 1/8 |

Both rich laws have expected counts (7/4,1). Thus all unconditional intensities coincide, including the joint first-order weighted intensities of displacement and marked family mass. Consequently both have ψ(1)=ψ′(1)=0, finite ψ everywhere, positive critical tilt θ=1, v=0, tilted sign symmetric, D=d²/2, finite E J=5/4, and bounded jumps (so all required raw moments hold). The projection of each marked Q law onto (Y, log B) coincides exactly; the full marked-family laws need not coincide. In particular F(t)=4/7 on 0≤t<log 4 and is zero on t≥log 4, so every integrated moment is finite. The universal ground energies, and the finite-H continuum scattering surrogate, agree for the two laws.

For any input function f with values in [0,1], write u=1−f(x−d−a) and z=1−f(x+d−a) for failure probabilities attached to bright and dark children at the two test positions. Direct substitution into the nonlinear family operator gives

T_A f(x) − T_B f(x) = (u−z⁴)²/56.

In particular this difference is strictly positive on many legal [0,1] inputs (even a deterministic upper-kill threshold with u=0 and z=1 is enough). Finite-horizon killed-walk reachability inherits the direction under identical deterministic killing and terminal data by iteration of two order-preserving operators. This is an exact same-marked-law distinction at the level of the boundary recursion, not merely an example with different F or variance.

The exact selected population-one speeds also differ: A always produces a bright child on a rich generation, whereas B does so with probability 7/8 conditional on a rich generation. The best-jump probabilities are 1/7 and 1/8. The next position is the running sum of iid best jumps, giving v_1(A)−v_1(B)=2d(1/7−1/8)=d/28. More generally, the difference in probability of reaching +d at generation one from N colocated parents is (7/8)^N−(6/7)^N; it is exponentially small and makes no third-order asymptotic claim.

Implication for the finite-H project: replacing the actual nonlinear family recursion by a scattering-length calculation in the marked potential cannot reconstruct that recursion, even if the complete joint law Q(Y,log B) rather than F alone is retained. It would take an additional theorem to show that all these distinct nonlinear boundary operators give the same stochastic width offset, or a matched boundary-layer argument retaining the true operator to show that they do not. Neither follows from this barrier. No claim is made about novelty or external peer review.

Stronger finite-size check: v_2(A)=−485d/931 and v_2(B)=−17d/32. Under law B two colocated particles choose two colocated winners forever: a bright family supplies two bright children; if none is bright there are at least two dark children. Under A, starting colocated, gaps are only 0 or 2d. Write the states as 0,1 and note the single-parent probabilities for two bright, one bright and four dark, or one dark are (3,1,24)/28. From state 0 the only transition to state 1 is one mixed and one dark parent, probability 3/49=12/196. From state 1 a front double-bright makes two colocated winners, or a front dark and rear bright make winners tie, so P(1→0)=3/28+(6/7)(1/7)=45/196. The stationary weights of the two states are 15/19 and 4/19. The top advances by +d on at least one bright family in state 0, probability 13/49, or a front bright family in state 1, probability 1/7; otherwise it falls by d. Stationary expected increment gives the stated value. The finite-size tests do not extrapolate to growing N.

A useful refinement for exponential-envelope arguments: the two operators agree on an exact critical exponential-Laplace test f_c(x)=1−exp(−c exp(−x)), because the product for a given family is exp(−c exp(−x+a)B) and depends only on the raw B. But they strictly disagree at **the second iteration on every finite x**. The common first output has failure function Φ(c exp(−x+a)), Φ(t)=E exp(−t B). For the second operator the two child failures have u=Φ(2t) and z=Φ(t/2) at a common t>0. Since B is nonconstant, strict convexity gives Φ(2t)>Φ(t/2)^4, so the exact positive difference is (Φ(2t)−Φ(t/2)^4)^2/56. Thus even apparent exactness of one exponential-envelope step does not close this class under the stochastic operator or justify discarding the family correlation in a boundary-layer proof.


A separate internal audit verified the joint marked projection, conditional product subtraction, exact two-state speed, and Jensen inequality on the second iterate. Compare the [bounded-width theorem](../4285-first-moment-speed/theorem.md) and the [general leading formula](../4309-universal-relative-ground-energy/theorem.md). Those claims are unchanged.