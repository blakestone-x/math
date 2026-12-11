# No cocircular ten- or eleven-vertex hull in the eighteen-point eight-distance branch

**Theorem.** Suppose eighteen distinct planar points determine exactly eight distances, and at most one distance occurs on at most eighteen unordered pairs. Then their strict convex hull cannot consist of ten or eleven vertices all lying on a single circle.

This is not the exclusion of ten- or eleven-vertex hulls in general. The [low-hull theorem in batch 1009](../n18-eight-lowhull-1009/theorem.md) leaves hull sizes nine through eleven, and with nine hull vertices the diameter graph has to be a nine-cycle. The present theorem addresses the two larger hull sizes only when they are cocircular.

## Why only regular grids and two pentagons can occur

Normalize the given circle to radius one. Let S be the set of angles modulo one turn of the h strict hull sites, h=10 or 11. Since a chord value determines an angular difference up to sign, |S−S|≤17. Let H be the stabilizer of S−S and let c be the number of H-cosets meeting S. [Kneser's addition theorem](https://doi.org/10.1007/BF01174162) gives

    (2c−1)|H| ≤ |S−S| ≤ 17,       c|H| ≥ h.

In particular |H|≥2h−17. For h=11, two cosets require |H|≥6 but 3|H|≤17; three or more cosets require 5|H|≤17 but |H|≥5. Thus c=1. For h=10, two cosets force |H|=5, with both cosets filled, while three cosets would require |H|≤3 and have only nine slots. Four or more are impossible because 7|H|≤17 contradicts |H|≥3. Accordingly the hull sites either lie in one regular N-gon with h≤N≤17 (since S−S=H), or are the union of two distinct cosets of the regular pentagon.

## Regular grids

For an N-gon with h chosen sites, the code checks over all dihedral omission patterns that the chosen sites already realize all floor(N/2) polygon chord lengths. Let b=8−floor(N/2). An additional noncenter point P has, among any first 2b+3 chosen anchors, at least three old distances or at least three equal new distances. Three equal distances to original circle points imply P is the original center, by the uniqueness of a circumcenter. Thus it suffices for noncenter P to try every old-distance assignment to three of those anchors.

Use circular coordinates (ζ^i,ζ^(−i)), where squared distance is the product of the two coordinate differences. The two subtracted squared equations give a linear solve. The finite-field checker `saturation.py` specializes to a primitive root of order N inside the displayed prime fields, checks its order, verifies that all old squared chords and zero have different residues, and checks the anchor determinants are nonzero. It rejects only candidates whose different squared distance residues already exceed the allowed b new values. Every actual old-triple candidate specializes consistently, and a residue on the unit grid lifts only to that very unit vertex: its three assigned old distances are identified by injectivity of the known chord values and determine the point uniquely. A center residue is either excluded from an old triple if radius one is not old, or identified as the actual center by the same linear solve if it is old.

For h=11 every regular order gives only unit-grid vertices and possibly the center. For h=10 the same holds except order 12. Those results already suffice: the unit-grid vertices plus the center total fewer than eighteen for N≤16, while for N=17 all eight lengths are in the hull and the unit radius is not old, excluding the center. There is no assertion here that every surviving candidate can actually be added.

For h=10, N=12, redo the entire old-triple enumeration and pair compatibility in the exact quadratic field Q(√3), with Cartesian coordinates (x,√3 y) and squared norm x²+3y². The six dihedral omission patterns give at most three simultaneous additional sites each, from the exact union-of-new-lengths search in `sat12.py`; this search also allows the center and does not require an addition to remain inside the hull. Each candidate either arises from an old assignment to one of the 35 anchor triples or is the center. Thus these configurations cannot attain eighteen points either.

## Two regular pentagon cosets

By rotation and relabeling, their relative phase is δ with 0<δ<36 degrees. The endpoints would yield the regular decagon, already checked above, or coinciding cosets, which do not give ten sites. The old positive chord angles are

    δ, 72°−δ, 72°, 72°+δ, 144°−δ, 144°, 144°+δ.

They are strictly ordered. In an eight-distance candidate, 144°+δ is the diameter angle: every strict hull site is incident with one of these five chords and any true diameter endpoints are strict hull vertices. The second-largest distance d in the entire set must be the chord of 144°. Indeed, if a new length were strictly between that chord and the diameter, it would not occur on the hull at all. Every pair of nonextremes has distance strictly less than the second-largest distance (the closed second-radius disk about either diameter-inactive site contains the entire set and strict convexity puts a nonextreme strictly inside). Hence all at least nineteen pairs at the new second distance would have to be hull-to-nonextreme. But every off-center point has at most two farthest anchors on the unit circle, and a nonextreme can use that second-largest length only at its farthest anchors. The center has distance one, below 144°'s chord. Eight nonextremes would supply at most sixteen such pairs, impossible. Therefore the second-largest distance is the hull chord of 144°.

There are ten hull pairs at d, five in each pentagon. The second-largest distance has multiplicity at least nineteen by the counterexample hypothesis. Since there are eight nonextremes, some P must have at least two d-spokes to the hull. It is not the center. Its two farthest anchors are consecutive hull sites (the nearest angular sites to the direction opposite P), with a gap δ or 72°−δ, and P points along the opposite bisector. If u=δ/2, the five distinct absolute angles from its ray to the ten anchors are, respectively,

    36°−u, 36°+u, 108°−u, 108°+u, 180°−u
    u,     72°−u, 72°+u, 144°−u, 144°+u.

Let C_i be their cosines and let r>0 be P's radius. Its five squared distances are 1+r²−2r C_i, with the last equal to d². Since at most one new length is allowed and the five values are distinct, at least three of the first four values must coincide, in order, with three of the five old lengths strictly below d. This gives 4×10=40 possible matches in each type.

We check those matches exactly. Write x=tan(u/2) and H₀=1+x², so x∈(0,1/6); the upper bound follows from tan 9°≤(π/20)/(1−(π/20)²/2)<1/6. In the field generated by t=2 cos 18°, use cos 36°=t²/2−1 and sin 36°=(t³−3t)/2. All C_i have denominator H₀, and all old squared distances have denominator H₀² under the usual rational half-angle formulas. If the i-th squared distance is assigned old squared value L_j, subtract the farthest equation to get

    2r(C_max−C_i)=L_j−d².

After clearing denominators, write r U_i=V_j, where U_i=2H₀²(C_max−C_i) and V_j=H₀²(L_j−d²). For three selected matches use the two cross-product equalities in U,V and the farthest equation with r=V_j/U_i. U_i does not vanish in the allowed range because the five angles are strictly ordered. This gives three necessary polynomials over Q(t).

The exact checker `two-pentagons.py` takes each gcd, strips factors x and 1+x² (neither can vanish), and checks the sign of every nonconstant remainder on [0,1/6] by rational interval Horner evaluation. Coefficients are represented in Q(t), with t the largest real root of t⁴−5t²+5 and certified inside [1.90,1.91]. The 34 and 30 nonconstant gcds respectively have a strict sign, and the others are constants. No possible two-spoke point exists. This contradicts the required nine off-hull second-distance pairs and completes the two-coset case and the theorem.

## Reproduction

Run `python3 saturation.py 10 11`, `python3 sat12.py`, and `python3 two-pentagons.py`. The first uses only the Python standard library; the latter two use exact polynomial/field arithmetic in SymPy 1.14. The frozen receipts distinguish all regular grids, the exceptional twelve-gon compatible subsets, and the two pentagon-coset checks.
