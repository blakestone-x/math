# Exact global saturation of C9 families343 and344

**Theorem.** A planar set determining at most eight distances and containing a strictly convex nine-point configuration with either prescribed rank word in words.json has at most twelve points. In particular neither C9 family occurs in an eighteen-point eight-distance set. This is a whole-family proof, including every exceptional real parameter, not a sampling or generic-only statement.

## Geometry and rational parameter

Indices0,...,8 are cyclic hull order. The rank words preserve rotation i->i+3 and reflection i->1-i. Sites 0,1,3,4,6,7 form two orbits of the order-three symmetry that are exchanged by the reflection.

Every rank-preserving permutation of a planar noncollinear point set is induced by a Euclidean isometry: map three noncollinear points by SSS, then use uniqueness from distances to those three points. The cyclic-order-preserving order-three symmetry is120-degree rotation; the reflection reverses cyclic order. The reflection fixes the rotation center because it conjugates the rotation to its inverse. The two three-site orbits therefore have the same radius, and their six sites lie on one circle.

In coordinates(x,y/sqrt(3)) take the first two sites as(c,d),(c,-d), and take site2 as R^2(s,0), where
R(x,y)=(-(x+y)/2,(3x-y)/2).
The reflection fixes site 5, which is R applied to site 2, so site 5 lies on the reflection axis and has the coordinates (s,0). The other sites are the corresponding rotations. A global reflection covers the other orientation. Equalities of the prescribed ranks give
s^2-2cs+2cd-2c^2=0.
This relation can be obtained by equating the squared distances on the equal-diameter edges (0,4) and (0,5); the portable generator verifies every prescribed equality directly. If c=0, it forces s=0 and the three sites in the orbit of site2 coincide, impossible. Scale the whole configuration by1/c. With t=s/c the relation becomes
u=d/c=1+t-t^2/2.
Thus the nine points are polynomial functions of one arbitrary real parameter:
V0=(1,u), V1=(1,-u), V2=(-t/2,-3t/2), followed by their rotations R and R^2.

The two rank words differ only by swapping ranks4 and5. Their seven squared-distance polynomials are the same unordered palette. generate.py asserts both rank words, their geometric symmetries, this swap, all equal-rank identities, seven distinct palette polynomials, and the common circle of sites0,1,3,4,6,7. For any actual realization all seven palette values are positive and distinct. The proof does not need the additional rank inequalities.

## Exhaustive rational candidates

Use fixed anchors0,1,3,4,6 on that circle. At most one new distance is permitted beyond the seven old palette values. For an added point, either at least three of its five anchor distances are old, or at least three are equal to the single new distance. In the latter case it must be the circle center, the origin. Every triple of anchors is noncollinear in an admissible strictly convex realization.

For each of the ten anchor triples, assign its three squared old distances in all7^3 ways. Subtract the squared-circle equations and solve the resulting2x2 linear system. This gives rational coordinates X(t)/D(t),Y(t)/D(t), together with a polynomial F(t)=0 expressing the remaining first-circle consistency equation. Include the center with F=0. Polynomial common factors in X,Y,D are canceled only to simplify the rational formula. Every actual admissible parameter has nonzero original triple determinant, so cancellation loses no legitimate point.

Identical coordinate formulas with different consistency polynomials are retained separately; the deduplication key includes the monic F. There are2948 distinct candidate/consistency rows,25 with identically zero F. This count includes duplicate geometric points and is deliberately conservative.

## Exact saturation, including exceptional parameters

Let N_i be the polynomial numerator of squared distance from a candidate to core site i, over common denominator D^2, and L_j the seven old squared-distance polynomials. Put
P_i=product_j(N_i-L_j D^2).
A point has at most one new squared distance only if, for every pair i,j,
P_i P_j (N_i-N_j)=0.
Conversely these equations say that all distances outside the old palette are equal, so they exactly express the needed one-new-distance condition where D is nonzero.

filter.py takes the exact polynomial gcd of F with all these necessary equations over Q[t]. It removes only factors that force a forbidden zero/equality among old palette values or a candidate denominator pole. When F is identically zero, the same gcd procedure starts with0; a final zero gcd would signal a genuinely generic admissible candidate. Coordinate functions identically equal to an existing core vertex are discarded.

The alternative filter-branch.py uses a different equivalent formulation: choose the value of one core distance as the potential unique new value N_j, and require P_i(N_i-N_j)=0 for every i. Take the union over j by polynomial lcm, after the same consistency and forbidden-factor checks. This includes configurations with no new values as well. Both exact formulations agree on all retained rows and factors.

There are no generic added candidates. Only six rows survive, over nine distinct irreducible parameter polynomials. Three rows represent the origin. The other three are rotational copies and occur only at roots of
 t^4-16t^3+24t^2+32t-32.
At any parameter, at most three retained rows apply: the nine monic irreducible polynomials are pairwise coprime, and the maximum row incidence of any one factor is three. Each row defines only one point. This already bounds the number of additional actual sites by three, without requiring their mutual distance compatibility. Hence the full set has at most9+3=12 points.

All exceptional parameters are included through exact polynomial gcds and irreducible factors. A transcendental parameter cannot be a root of any retained nonzero polynomial; no generic row remains. No interval sampling, numerical tolerance, finite-field specialization, or assumption about non-cycle points enters.

## Replay

Python3 with SymPy is required. From this directory:

    python generate.py
    python filter.py
    python filter-branch.py
    python check.py

The generated candidates.json is deliberately omitted from the compact publication packet. It is reconstructed by generate.py. The remaining compact JSON outputs and transcripts provide the exact receipt. check.py asserts agreement of both formulations, irreducibility and pairwise coprimality of all parameter factors, absence of generic additions, and the sharp certificate upper bound of three added sites. This does not assert real attainability of twelve points.
