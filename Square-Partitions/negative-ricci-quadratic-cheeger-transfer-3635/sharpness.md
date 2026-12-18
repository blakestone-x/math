# Sharpness in dimension two: a collapsing convex-wall example

Fix K>0 and L>0 with cosh(√K L)<2. On [-L,L] × (ℝ/ℤ), use g_ε=dr²+ε²f(r)²dθ² with f(r)=cosh(√K r). This compact smooth domain is geodesically convex in the corresponding complete cylinder: clipping r to [-L,L] is length nonincreasing since f increases with |r|, and strictly shortens any path with a genuine excursion. Its Ricci curvature is precisely −K. Put A=∫_{-L}^L f(r)dr, so volume is εA. All perimeters below are relative. Write m=1/A, then for 0<t≤1/2 the normalized perimeter of an endpoint slab of normalized volume t is
```
j(t)=sqrt(m²+K(1/2−t)²).
```
Indeed its cut coordinate r satisfies m sinh(√K r)/√K = t−1/2. Any normalized-volume t weighted interval set with at least two essential internal switches costs ≥2m; an endpoint slab costs <2m by the assumption on L. At positive nonfull volumes zero switches are impossible. The weighted interval profile is exactly j (and its reflected extension).

For a finite-perimeter set E in the cylinder let v(r) be its circle fraction for almost every r. Denote normalized perimeter by P_ε(E). The two directional perimeter estimates are
```
P_ε(E) ≥ (1/A)∫ f d|Dv|,
P_ε(E) ≥ [2/(εA)] |{0<v<1}|.
```
For the first, test the divergence formula with radial fields φ(r)∂r of norm ≤1, recalling div(φ∂r)=(fφ)'/f, and take the weighted total-variation supremum. For the second, unit angular fields are (εf)^−1ψ(r,θ)∂θ and Fubini plus one-dimensional BV slicing give P_ε(E)≥(εA)^−1∫ TV_θ(1_E(r,·))dr; the circle variation of a nontrivial finite-perimeter slice is at least two. Normalized volume is (1/A)∫fv.

Along ε_i→0 and normalized volumes t_i→t∈(0,1), a uniform perimeter bound gives a subsequential L¹ limit of v_i by BV compactness. Partial-fiber measure is O(ε_i), hence the limit is binary (for instance, ∫ min(v_i,1−v_i)→0). The volume converges by bounded f and weighted variation is lower semicontinuous. It follows that every such sequence has liminf normalized perimeter ≥j(min(t,1−t)), with the slab giving the upper bound for the corresponding profiles.

If t_i→0 and P_{ε_i}(E_i)≤C t_i, partial-fiber length is O(ε_i t_i). For large i the contribution of partial fibers to (1/A)∫fv_i is strictly less than t_i, so the full fibers have positive measure. Their length is at most At_i since f≥1. Along with the partial-fiber bound, this ensures the empty fibers have positive measure too. Thus TV(v_i)≥1 and P_{ε_i}(E_i)≥1/A, a contradiction. Apply this to approximate minimizers of each Cheeger ratio, which have uniformly bounded ratios by the explicit slab. Therefore h_{δ,ε}→inf_{0<t≤δ}j(t)/t=j(δ)/δ, since j is nonincreasing on (0,1/2]; h_ε→2m. Hence the square-root upper bound is asymptotically an equality for each δ in dimension two with smooth convex walls. In particular the coefficient of K(1−2δ)² cannot be lowered as a uniform estimate that includes dimension two. This does not claim sharpness of the coefficient for each k≥3, equality on an individual smooth domain, or any closed-manifold sharpness statement.
