# Exactly three low-level sublevel components in the cubic three-torus

December 17, 2026. The main sublevel theorem uses an orthogonal rectangular three-torus and gives disconnection at levels 0<c≤2A, but only an at-least-three count. For the cubic torus, this companion proves the exact count using the calibrated small-volume-edge work. Scale the cube to side length one, so A=1.

**Theorem.** For every 0<c≤2, the set U_c of positive volume triples with cubic double-bubble cost I<c has exactly three path components, one for each strict largest-label sector. Together with the main theorem this counts every nonempty strict sublevel on the cube: exactly three components for 0<c≤2, and exactly one for c>2. In the unlabeled space (quotient by permuting the three volumes) each nonempty strict sublevel is path connected, since permutations act transitively on the three low-level components. No minimizing shape classification away from the small-volume boundary is asserted.

## 1. Boundary control

For each of the three vertices, choose a small convex vertex neighborhood where all fractions in the open simplex are in U_c. This is possible by placing the two small phases in two disjoint embedded balls, with area tending to zero uniformly as their summed volume tends to zero. Choose each neighborhood within its strict largest-label sector. It lies in a single component K_i of U_c.

By the main theorem every component K of U_c accumulates on the boundary of the simplex and lies in a single strict largest-label sector. If an accumulation point is a vertex, K meets that vertex neighborhood and equals its component K_i. Consider otherwise a boundary point on the interior of an edge and choose a sequence in K approaching it. On that sequence write v for the vanishing fraction and a for the smaller of the two other positive fractions. After extraction the labels are fixed, and a tends to t∈(0,1/2]. Denote the cubic scalar isoperimetric profile on (0,1/2] by

    J(a)=min{(36π)^(1/3)a^(2/3), 2√(πa), 2}.

By [3391, equation (2)], I_v(a)→J(t) along the sequence; the estimate there is uniform for a≥η>0. It follows that J(t)≤c. If J(t)=c=2 with t>1/π, the same sequence is eventually strictly above the upper threshold a_c(v)=1/π−v/2+O(v^(4/3)). The classification and exact cost of the slab lens there give I_v(a)=2+σv^(2/3)>2 with σ>0. This contradicts membership in U_c. Consequently, when J(t)=c≤2, one has t≤1/π and J is strictly increasing on the interval directly below t. When J(t)<c, also t<1/π.

## 2. Moving towards the same vertex within U_c

In the strict boundary case J(t)<c, choose a fixed a_small>0 so small that (a_small,v,1−a_small−v) lies in the appropriate vertex neighborhood for all sufficiently small v. Choose an interval [a_small,t+ε] with J(t+ε)<c. For sufficiently late sequence points the entire path along fixed v decreasing a from the sequence value to a_small stays in U_c: use monotonicity of J and uniform convergence I_v(a)→J(a) on this fixed interval from [3391, (2)]. The path lies in V_pos and preserves the largest label. Thus K meets that vertex component and is equal to it.

For boundary equality J(t)=c≤2, take a closed band B=[t−ε,t+ε] contained in (0,1/2), with a_-:=t−ε below t and J(a_-)<c. Uniformly for sufficiently small v, every a in B with I_v(a)<c admits

    I_v(a−h) ≤ I_v(a)−m h+C h²             (0<h<h₀)

for positive m and finite C and h₀>0 independent of v,a, whenever the new a remains in B. To justify this, a slab-lens minimizer is impossible because its area is 2+σv^(2/3)>2≥c. If an attaining minimizer is a standard double bubble, use the exact smooth standard area as a competitor at nearby masses. Its uniform expansion [3391, (3)] has remainder v^(4/3) analytic in (a,v^(1/3)) on compact positive a-bands. Consequently its derivative in a tends uniformly to ((36π)^(1/3)a^(2/3))′>0 and its second derivative stays bounded there. The Euclidean standard competitor fits for all these masses as checked in [3391, §1]. If a minimizer is middle, use [3391, (6)] with an error less than half the positive minimum of G′(a) for G(a)=2√(πa) on [0.148,0.34]. Such middle cases lie in this interval for all sufficiently small v by the threshold estimates of [3391]; when t is well below the lower threshold the case cannot occur. Shrink the band or allowable step if necessary, and take uniform constants for these two alternatives. At a coexistence location with a standard minimizer the standard upper support suffices; a tied slab lens still cannot occur at I_v(a)<c. Therefore the inequality applies pointwise to all sublevel points in the band, without requiring differentiability or uniqueness.

For sufficiently late sequence points in B, decrease a to a_- at fixed v. Divide the interval into finitely many steps shorter than min{h₀,m/(2(C+1))}, using the preceding inequality at each starting point. It holds for every partial step as well, so the entire continuous path remains in U_c. The final point has J(a_-)<c, and the strict-boundary path construction in §2 now connects it to the same vertex neighborhood for all sufficiently late points. Thus K matches its vertex component. Since the three vertex components lie in different largest-label sectors, all three are distinct and there are no others.

## Dependencies and scope

- [Main theorem](theorem.md): no interior local minimum of the profile below 3, all components of a strict sublevel at level ≤3 accumulate on the boundary, and tied-largest medians never enter U_c for c≤2.
- [3391] [Two switches along the small-volume edge of the cubic three-torus](https://github.com/blakestone-x/math/blob/098e93c22fc9603c3239db57d085e2c306c25ba2/Square-Partitions/cubic-small-volume-edge-two-switches-3391/theorem.md): theorem and formulas (1)–(3), (6), plus uniform embedded standard competitor in §1. The pressure upper-support estimate (6), not just the formal derivative of the asymptotic (2), is essential for the fixed-v decreasing path. This proof uses the prior theorem only on the cubic torus.
- The scalar profile and the slab-lens cost are the same exact inputs as in 3391. No numerical phase-boundary locations are used beyond its proven asymptotic neighborhoods. No historical priority or external peer-review claim.
