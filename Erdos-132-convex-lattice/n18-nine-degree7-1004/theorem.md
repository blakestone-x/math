# At most seven second-distance neighbors at a diameter endpoint

**Theorem.** Suppose an eighteen-point planar set determines nine distinct distances and at most one of them occurs on at most eighteen pairs. Write AB for its unique diameter and d for its second-largest distance. Then each of A and B has at most seven neighbors at distance d. In particular **at least five of the 19 second-distance pairs avoid both A and B**.

The [preceding degree-eight theorem](../n18-nine-degree8-1003/theorem.md) establishes the unique-diameter count, exact multiplicity 19 of each other distance, and degree at most eight. If A has eight d-neighbors, normalize d=1. They are on one circle centered at A and occupy an arc of width at most 60 degrees because they are all diameter-inactive. Their angular set has at most eight positive differences: chord length is injective over this span, and the eight nondiameter ranks contain every anchor chord. The [two-chain classification](classification.md) leaves a full arithmetic progression of eight positions, a nine-position progression with one interior omission, or the scaled pattern {0,2,3,4,5,6,7,9}.

## Fixed grids

The two non-progression angular types each use eight distinct chord lengths, so the largest must be d=1 and the arc width is exactly 60 degrees. This gives the orders 48 and 54 from the classification. The progression type, with step θ, satisfies 0<θ≤π/21; at equality the seventh chord equals the radius d and the grid order is 42.

If the eight lengths are all fixed (orders 48 and 54), all distances from B to three fixed anchors are old. At order 42 only seven chord values are old and at most one value can be new. Among five fixed anchors, either three distances are old, or at least three share the same new value. In the latter case B is already the center A because three distinct circular anchors determine a unique circumcenter.

For three old squared distances, represent an anchor by circular coordinates (ζ^k,ζ^(−k)), in which squared distances are products of coordinate differences. Subtract the first squared-distance equation from the other two and solve the resulting two-by-two linear system modulo the displayed prime. `grids.py` checks that ζ specializes to a primitive root, every anchor determinant is invertible, and **all** full-grid squared chords and zero remain distinct. For each triple it tests the remaining palette capacity. All 4,096 trials in orders 48 and 54 and 3,430 in order 42 leave only the center or specific unit-grid vertices. The modular test is a necessary condition; reducing cannot create additional distinct lengths. The center's anchor distances all equal 1, which is old. If a candidate reduces to the center or a unit-grid vertex, the three actual assigned distances must equal that site's three distances by chord injectivity (including zero), and uniqueness of the original linear solution identifies the candidate with that site. In all allowed outcomes B has |AB|≤1, a contradiction.

## The strict progression

Now 0<θ<π/21 and the eight nondiameter squared lengths are the palette {1, L_1,…,L_7}, where L_j=2−2T_j(u), u=cos θ, and T_j is the Chebyshev polynomial of the first kind. The strict bounds imply 247/250<u<1 (use π<22/7 and cos θ≥1−θ²/2). Also L_7≠1. Rotate the eight anchors so their angular indices are −3,−2,−1,0,1,2,3,4. Let a,b,c be B's assigned squared distances at indices −1,0,+1, and put α=a+c−2b, β=a−c. Subtraction gives the coordinates of B:

    X=α/(4(1−u)), Y=β/(4 sin θ).

The middle-anchor equation (X−1)²+Y²=b becomes

    H=(α−4(1−u))²(1+u)+β²(1−u)−16b(1−u)²(1+u)=0.

For another anchor k the squared distance is the polynomial

    b + (α/2)(1−T_|k|(u))/(1−u)
      − (β/2) sgn(k) U_(|k|−1)(u),

where U_j is the Chebyshev polynomial of the second kind. The indicated division is an exact polynomial division. This identity follows from cos(kθ)=T_|k|(u) and sin(kθ)/sin θ=sgn(k) U_(|k|−1)(u).

The checker exhausts all 512 triples. For the 11 triples with H identically zero, the formula |AB|²=b+2X−1 is identically zero or one, so they are excluded. Otherwise strip factors of 1−u and successively take the polynomial gcd with the product over the eight allowed lengths of (squared distance at k minus that length), for each other anchor. This retains every feasible u. It gives a constant gcd in 137 cases. In the other 364, remove all common factors with L_7−1, which cannot vanish in the strict case, then count the real roots left in [247/250,1] by exact Sturm variation. There are zero. All operations in `ap8-exact.py` use rational coefficients and the Python standard library, and the result also matches an independent SymPy rational-polynomial calculation. Thus no strict progression is possible.

Applying the exclusion at both endpoints gives the claimed degree bound; the number of d-pairs meeting either endpoint is at most fourteen, leaving at least five of the nineteen. This is a global restriction within the nine-distance eighteen-point case, not an exclusion of that entire case.
