# Consecutive rowmotion convex order on rectangles and trapezoids

This paper gives partial answers to Tony Lee's [MathOverflow question 521121](https://mathoverflow.net/questions/521121/convex-order-for-sums-of-consecutive-antichain-sizes-under-rowmotion), posed December 30, 2026.

**Proved results**

- For every rectangle and doppelgänger trapezoid of parameters `2 ≤ a ≤ b`, the trapezoid's sum of two successive antichain sizes is smaller in convex order than the rectangle's, and their distributions differ. The complementary two-omitted-step comparison follows from established full-cycle homomesy.
- Stronger: the full consecutive pair is ordered for every supermodular test function. Arbitrary positive weighted sums satisfy strict expectation comparison for strictly convex tests. This is not an all-lag order.
- For width `a=2`, every window length is determined exactly: `(F_R,k−F_T,k)/(1−q)^2 = q^(2k−3)` for `2 ≤ k ≤ n−2`, and is zero otherwise.

The proofs use direct minimal-complement transitions, an injection of smaller trapezoid antichains into upward transitions, and a complete width-two orbit analysis. The orbitwise comparison need not hold in larger widths, and no general longer-window theorem for width at least three is claimed.

The shared marginal enumerator, equivariant orbit correspondence and full-period homomesy are prior results. We explicitly cite Propp–Roby, Dao–Wellman–Yost-Wolff–Zhang, and He [WRS-P000359-v1](https://worldresearchstate.com/research/papers/WRS-P000359/v/1/) (November 30, 2026), Theorems 1–2.

Two independent mathematical reviews passed all three scoped results. Exact executable diagnostics are included; see VERIFICATION.md. No external peer review, formal proof-assistant certification, or priority claim is made.
