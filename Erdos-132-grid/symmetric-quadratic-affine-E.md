# Fixed-ratio geometry for the rational and quadratic affine exceptions

**Theorem (computer-assisted).** Let a finite planar set determine at most eight distinct positive distances and contain at least seventeen points. If four collinear points have consecutive gaps proportional to 1:t:1 and t is an element of the explicit affine exception set E with algebraic degree at most two, then t=1 or 2. In particular, after applying the degree-at-most-two projection for all symmetric configurations, this closes the E branch of the symmetric four-anchor problem. It does not claim to exclude any ratio outside E or to solve the 17-point Erdős–Pach problem.

## Preliminary reductions

If any line anywhere contains five points, the earlier [five-collinear classification](https://github.com/blakestone-x/math/blob/d62e84dc1ce5da0a9e2be4696a512b706ee52b88/Erdos-132-grid/five-collinear-classification.md) places the set inside the sharp triangular-lattice hexagon, scaled to lattice step one. Its largest squared distance is 16. Any four collinear lattice points have positive-integer successive gaps along a primitive lattice vector, by Bézout's identity in the two integer lattice coordinates. The vector must have length one: its squared length is u²+uv+v², which is 0 or 1 modulo 3, so otherwise the span is at least 3√3>4. If successive primitive steps are m,n,m, then 2m+n≤4; the only possibilities are m=1, n=1 or 2. Thus the only ratios when there are five collinear points anywhere are the two known knots. Otherwise the anchor line has exactly four points and there are at least thirteen off it.

The [rational E check](erdos132-rational-E-review.md) excludes every rational member apart from the knots. For quadratic members, the index of E gives 210 distinct primitive irreducible quadratics. The verifier checks this count and irreducibility directly using discriminants. For each quadratic it takes both distinct real roots, whenever they belong to (1/43,14) and avoid the four punctured intervals already excluded by the [real-tail proof](symmetric-four-real-tails.md) and [local certificate](symmetric-four-punctured-neighborhoods.md). This yields a 212-root superset: the checker deliberately keeps both eligible conjugates even if the source index counted only one side for that factor.

## Geometry over a quadratic field

For a root of a t²+b t+c=0 let Δ=b²−4ac>0. Scale the anchor gaps to A=2a, B=−b±√Δ, A so that all anchor coordinates lie in Z[√Δ]. The ordered anchor coordinates are 0,A,A+B,2A+B; their known squared distances are A²,B²,(A+B)²,(2A+B)² in the appropriate order. All field calculations use integer pairs, with positive rational denominators when needed. The sign of x+y√Δ is calculated without a floating-point approximation: for opposite nonzero signs of x and y use sign(x)·sign(x²−Δ y²). The same calculation exactly compares the two roots to the prior rational interval endpoints.

Complete the squared-distance list to a strictly increasing positive palette of eight entries, adding artificial entries if needed. For each of the 70 possible placements of the four known entries, write the remaining four as affine variables. An off-axis point with squared radii r₀,…,r₃ has the two affine identities

    r₀+r₃−r₁−r₂ = 2A(A+B),
    B(r₀−r₃) = (2A+B)(r₁−r₂).

Conversely they determine its horizontal coordinate x=(r₀-r₁+A²)/(2A) and squared height h=r₀−x². Radius orders depend only on x, with changes at the anchor midpoints. Reflect left-half profiles to the right; the right-half order templates are (1,0,0,1), (3,1,0,2), (2,1,0,1), (3,2,0,1), (2,1,0,0), (3,2,1,0), where zero is the smallest radius and repeated indices indicate a tie. They correspond respectively to the center, the first open interval, the next midpoint, the second open interval, the last midpoint, and the remaining ray. A centered profile has at most two signed point locations, other profiles at most four after reflection. Assign ordered palette indices in all possible ways; each tuple cuts out an affine profile flat.

The search intersects these flats via exact row reduction and prunes only when the sum of compatible weights is below thirteen or strict palette order is infeasible. For order, exact Fourier–Motzkin elimination compares coefficients by the preceding sign rule. Row keys are canonical: normalize a first nonzero pivot by its quadratic conjugate to make it rational, clear common integer content and give the pivot positive sign; for inequalities any such normalization must multiply by a **positive real** scalar. A proper child intersection always increases rank. For any actual palette the profiles it realizes can be inserted successively, so some visited flat makes every one of those profiles identically active. Only these “critical” flats (active weight at least thirteen) require geometry.

A profile is stationary if both x and r₀ are fixed on the flat. For stationary profiles discard nonpositive heights and recover both vertical signs, as well as the horizontal reflection for noncentral profiles. Grant every moving tuple all its nominal locations. Let d be the number of nonconstant palette entries. Any actual set of thirteen off-axis points then has a stationary subset of size at least thirteen minus the moving weight, whose distances not already in the constant palette have no more than d distinct values. We test precisely this necessary condition by subset search; in particular no assumptions about moving coordinates or unknown palette colors can make a valid set fail.

For two stationary sign choices the squared distance has the form C+ε√R with C,R in the quadratic field, R>0 and ε=±1. Equality to a constant palette entry c is checked by (C−c)²=R and matching the sign. To compare C+ε√R and C′+ε′√R′, put x=C−C′. If x=0, equality is equivalent to R=R′ and equal signs. Otherwise the sign conditions are sign(x)=ε sign(R′−R) for equal signs, or sign(x)=−ε for opposite signs. In each case test

    (x²−R−R′)² = 4RR′

and require x²−R−R′ negative in the equal-sign case, positive in the opposite-sign case. This is both necessary and sufficient, as it selects the difference of the positive square roots or their sum, respectively.

## Replay

The direct exact search at all 212 embeddings visited 2,876,804 flats from 479,221 feasible profiles and checked 32,027 critical flats (11,230 of those had rank below four). No critical flat survived. An independently written C++ affine traversal omitted the initial positive-height test, giving a slightly larger replay: 3,474,739 visited flats, 532,729 profiles, and 36,196 critical flats. Exact stationary geometry again rejected every critical flat. The C++ arithmetic is checked by compiling with signed overflow traps.

Run the exact Node verifier with the existing sibling JSON. For parallel replay use `node verify_symmetric_quadratic_E.js j 4 > qj.jsonl` for j=0,1,2,3, then `node verify_symmetric_quadratic_E.js --combine q0.jsonl q1.jsonl q2.jsonl q3.jsonl`. The optional `--controls` mode recovers the unique known t=2 palette with 22 signed off-axis candidates and a valid 13-clique, serving as a check against incorrectly eliminating every spectrum. No floating-point geometry or numerical sampling is used.
    
Optional second affine replay (GCC with signed overflow traps enabled):

    g++ -O3 -std=c++20 -ftrapv verify_symmetric_quadratic_E_flats.cc -o verify_quad_E_flats
    node verify_symmetric_quadratic_E.js --list | ./verify_quad_E_flats | node verify_symmetric_quadratic_E.js --geometry
