# A regular diameter nine-cycle with a diameter contact cannot have an eleventh site

**Theorem.** Let (Y) contain a regular nonagon and have the same diameter as that nonagon. Suppose (Y) determines at most eight positive distances and contains a point outside the nonagon at diameter distance from a nonagon vertex. Then (|Y|=10). No strict convexity assumption is needed for the extensions.

This strengthens the regular component of [batch 1053](https://github.com/blakestone-x/math/blob/72405429bcd1c8436dbb77a4f3ee8c6b5619f2c7/Erdos-132-convex-lattice/n19-nine-h12-m1-c9-all-twoleaves-1053/regular9/theorem.md): the additional prohibited point need not have any diameter contact. It is separate from the [earlier general upper bound of 12 sites with a regular nonagon and eight distances](https://github.com/blakestone-x/math/blob/6fb1edd5fb879b4cff532349da3170b4e3c05abb/Erdos-132-convex-lattice/n18-eight-regular9-1007/theorem.md); the conclusion here uses the added diameter-contact hypothesis.

## The exact length palette is forced

Normalize the circumradius to 1 and rotate so that the additional contact point has a diameter neighbor (V_0=(1,0)). Write (L=2\cos(\pi/18)) for the nonagon's diameter. The population-free radial lemma in batch 1053 shows that the contact point must be (P=(1-L,0)) and that the ten sites already determine eight distinct squared distances. Briefly, the ray to any new point having (V_0) as a farthest vertex is strictly within the farthest-vertex cone for (V_0) (both boundary intersections are old vertices). Having at most eight distances to nine old vertices forces a reflection axis, and the only axis ray strictly inside that cone is the negative horizontal ray. The eight squared lengths were checked there by both algebraic norms and exact rational intervals. Hence any further distinct point must use only those eight squared lengths to all ten sites.

## Field model and exhaustive trilateration

Put (t=2\cos(2\pi/9)) and (w=1-t^2/4>0). Use coordinates ((a,b)) for the physical point ((a,b\sqrt{w})), so squared norm is (a^2+wb^2). In these coordinates (V_0=(1,0)), (V_1=(t/2,1)) and (V_{j+1}=tV_j-V_{j-1}). The double-angle formula gives (t=L^4-4L^2+2). Also (L^3-3L=\sqrt{3}), giving the minimal polynomial

    L^6-6L^4+9L²-3 = 0,

which is Eisenstein at 3. Thus all calculations can be done in the single degree-six field determined by this polynomial. The checker uses its largest real root, which is (2\cos(\pi/18)): the six roots are the positive and negative values (2\cos(\pi/18),2\cos(5\pi/18),2\cos(7\pi/18)), as is checked by the triple-angle equation. In fact the arithmetic uses only equality in the abstract field.

Fix the noncollinear anchors (V_0,V_1,V_2). Any distinct new point (Q) has one of eight positive squared radii at each anchor. For each of the (8^3=512) ordered assignments, subtract the equation at (V_0) from the other two squared-distance equations. The resulting 2-by-2 linear system has nonzero determinant because the anchors are noncollinear and (w>0). Its unique solution is tested against the original first-anchor equation, and then against all ten palette constraints. Existing vertices and (P) are discarded as additions; zero anchor distances cannot occur for a prospective new point. This is exhaustive and needs no numerical sorting, convexity pruning, or search budget.

The exact calculation gives 15 distinct anchor-consistent positions, including the seven existing nonanchors. None of the other eight positions has all ten squared distances in the palette. Therefore no eleventh point exists.

Run `python3 check.py` with SymPy installed and compare to `replay.txt`. All field operations and comparisons are exact. This is a classical proof with a small finite certificate, not a Lean formalization.
