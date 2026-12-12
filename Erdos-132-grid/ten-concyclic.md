# Ten concyclic points in an eight-distance planar set

**Theorem (computer-assisted).** If a finite planar set $S$ has at least 17 points, at most eight distinct positive distances, and contains ten concyclic points, then $S$ is a regular 17-gon up to similarity. In particular a 17-point counterexample to the Erdős–Pach rare-distances problem (#132) contains at most nine points on any circle. This theorem is independent of the four-collinear classification.

## 1. Angular structure: Kneser's theorem

Normalize the circle to the unit circle and take any ten points on it as an angular set (A) in the additive group (ℝ/ℤ). A positive chord length determines its angle difference up to sign, so (D=A-A) has at most 17 elements, including zero. Let (H={h:D+h=D}), a subgroup; it is finite because (D) is nonempty and finite. Write (d=|H|) and (c=|A+H|/d). [Kneser's addition theorem](https://arxiv.org/abs/1303.3539) gives

    (2c−1)d = 2|A+H|−|H| ≤ |D| ≤ 17,    |A|=10 ≤ cd.

If (c=3), then (d≤3), so (cd≤9). If (c=4), then (d≤2), so (cd≤8). If (c≥5), then (d=1) and (c≤9). Thus either (c=1) and (10≤d≤17), or (c=2,d=5). In the first case (A) lies in a coset of a cyclic group of size (m=d), i.e., amongst vertices of a regular (m)-gon, and (D=H): indeed (A-A⊆H), (0∈D), and (D) is (H)-periodic. Hence all squared chords (2-2cos(2πj/m)), (1≤j≤⌊m/2⌋), already occur in (A). In the second case both cosets are full, so there are two complete rotated regular pentagons. Redundant regular configurations may safely be routed through the first branch.

## 2. Regular polygon branch

Let (m) be between 10 and 17. A noncentral point $q\in S$ not already a vertex of the polygon is equidistant from two of the ten circle points (by the eight-distance assumption). Their perpendicular bisector is a reflection axis of the full polygon, so we can write (q) at a signed nonzero radius (r) on a standard axis. With vertices of argument (2πj/m), take an axis of argument (kπ/m); modulo polygon rotations and reversal of the axis direction the possibilities are (k=0) if (m) is odd and (k=0,1) if (m) is even. These are the vertex axis (either case) and the edge axis (the even case).

Write (s=2cos(π/m)), (C_0(s)=2,C_1(s)=s,C_{j+1}(s)=sC_j(s)-C_{j-1}(s)). Thus (C_j(s)=2cos(jπ/m)). At projection (a=C_{|2j-k|}(s)), the squared radius to (q) is (1+r^2-ra). Since each new squared radius hits at most two vertices, at least (10-2(8-⌊m/2⌋)≥4) actual circle vertices must be at old squared radii. Consequently there are at least two distinct old projected values (a,b), corresponding to distinct old radius squares (d,e). They determine (r=P/Q), where (P=d-e), (Q=b-a≠0). For any projection (c) at a squared radius (w) the exact equation is

    (1−w)Q² + P² − P Q c = 0.

The code enumerates all unordered pairs (a,b) of full-polygon projections and ordered pairs of distinct old squared radii (d,e). Its safe overcount tests all full-polygon vertices, weighting each projection by the number of vertices at that projection. The field used is the real cyclotomic field of a primitive (2m)-th root (ζ): the real minimal polynomial comes from dividing (Φ_{2m}(ζ)) by its middle monomial and expressing it in the (C_j). It has degree (φ(2m)/2) since (ζ) is nonreal and quadratic over the real field. Equality is polynomial reduction in that field. The 11,344 assignments give only the existing polygon vertices on vertex axes, except for 100 candidate assignments with exactly six full-polygon hits on the dodecagon's edge-axis type. An assignment count is not a count of distinct points.

For the (m=12,k=1) exception, the six projections each have multiplicity two. The ten selected vertices must include all six old-hit vertices, plus four of the other six. The four remaining radii must use at most two new values, so they must form two complete projection pairs. Thus the two unselected vertices are one projection pair, exchanged by the axis reflection. Two fixed distinct circle points determine the unique line through the center whose reflection exchanges them: the direction is half the sum of their arguments modulo (π). This forces *every* noncentral nonvertex attachment onto that same line.

For each of the six possible missing pairs on the standard axis, the exact field computation in (ℚ(2cos(π/12))), whose minimal polynomial is (x^4-4x^2+1), enumerates all exact signed radii on the axis using pairs from the five present projection levels. There are exactly three nonzero radii with at most two new distances to the core. Each requires two new squared radii, and these palettes are pairwise distinct. Hence no two of the three can coexist when only two new distances are allowed. Even if all twelve polygon vertices and the center are present, there are at most fourteen points. This step is a direct distance argument, not a consequence of the no-four-collinear theorem.

For $m\ne12$ there are at most the $m$ polygon vertices and the center. If (m≤15), this is at most sixteen. For (m=16,17), all eight old squared chord colors are present. The center would add a length of one, which is a chord in the unit regular (m)-gon only if (6) divides (m); so the center is impossible. The only possibility for (S) in this branch is the full regular 17-gon, whose eight lengths all occur exactly 17 times.

## 3. Two rotated pentagons

After an isometry, write the circle points as (w^j) and (z^2 w^j) for (0≤j<5), where (w=exp(2πi/5)), (z=exp(iθ/2)) and (0<θ<π/5). Indeed (θ=0) gives identical copies, and (θ=π/5) is the regular decagon. The case (θ=2π/15) lies in a regular 15-gon and has been treated above (any ten vertices of it realize all its chords, since ten exceeds half of fifteen).

Throughout the open angle interval, the two internal chord squares and all five cross-pentagon squared chord values are different. A cross coincidence would require (θ) to be a multiple of (π/5); cross and internal coincidence requires a multiple of (2π/5). Thus there are seven old squared lengths and at most one unknown square.

Again any noncentral $q$ outside the ten-point core lies on a perpendicular bisector of a pair. For a cross pair the direction is a rotation of (z), using rotations of the pentagons by powers of (w) and reversal of the signed direction if needed. There are five such unoriented lines. The five projection levels are each doubled: reflection across that axis exchanges the two pentagons. For an internal pair of the first pentagon take the standard direction 1, using the same rotations. The isometry $p\mapsto z^2\overline p$ exchanges the two pentagons, so it handles internal pairs from the second as well. In the internal case there are eight levels: one singleton and two doubletons from the first pentagon, and five singletons from the second. No extra coincidences between projection levels arise in the open angle interval (their cosines being equal would force (θ) to be a multiple of (π/5)). As (r≠0), different projections have different squared radii; hence at least four cross-axis or seven internal-axis projection levels have old squared radii.

The code uses the field (ℚ(w)) and polynomials in (z), scaling both projections $2\cos(\cdot)$ and old squared distances by (z^2). In this scale the old values are

    (2−wʲ−w⁻ʲ)z² for j=1,2;
    2z²−wʲz⁴−w⁻ʲ for j=0,…,4.

The cross-axis projections are (w^j z+w^{-j}z^3), (0≤j<5); the internal-axis projections are ((w^j+w^{-j})z^2), (0≤j<3), and (w^jz^4+w^{-j}), (0≤j<5). Here and below the ordering is of the real unscaled quantities; the displayed scaled expressions are used solely for arithmetic.

Angles of the old chord values and the projections cannot cross inside the open angle interval by the same coincidence check. Thus their orders can be computed by exact integer angular representatives at (θ=π/10), using units (π/20). For positive (r) the radii increase as cosines decrease; for negative (r) reverse. The search chooses four of five cross projection levels and four of seven old radii, or seven of eight internal levels and all seven old radii, keeping the appropriate order for each sign. This gives (2·5·35+2·8=366) possibilities. Taking the first two scaled assignments makes (r=P/Q) with (P=d_0-d_1, Q=c_1-c_0) in the scaled quantities. Both differences are nonzero at every angle in the open interval, by distinctness, and the scale cancels. The remaining matches require

    (z²−d)Q² + z² P² − P Q c = 0.

The code takes their gcd in (ℚ(w)[z]), deleting powers of (z) because (z≠0). The only profile with identically zero residuals has (P=Q) on the internal axis, giving (r=1), an existing pentagon vertex. All other nonconstant gcds (27 distinct) have their field norms computed by exact resultants with (Φ_5), then factored over (ℚ). Any physical root must be a zero of such a factor. The only linear factors are (z±1), outside the interval. The ten other factors are even-degree reciprocal; by dividing by the middle power and rewriting through (s=z+z^{-1}), one obtains a real polynomial. The real parameter satisfies (19/10<s<2), since (2cos(π/10)=√((5+√5)/2)>19/10). Exact Sturm counts on the **larger** interval ([19/10,2]) retain just these rational factors, each with one trace root in that interval:

    Φ₃₀(z);
    z⁸−(19/11)z⁶+(21/11)z⁴−(19/11)z²+1;
    z¹⁶−(98/31)z¹⁴+(213/31)z¹²−(316/31)z¹⁰
        +(365/31)z⁸−(316/31)z⁶+(213/31)z⁴−(98/31)z²+1.

The first forces (z=exp(2πi/30)) on the open physical arc, giving the already treated (m=15) branch. The degree-16 factor occurs in the norm of the gcd for only one assignment, on the internal axis. That gcd divides (P-Q) in (ℚ(w)[z]), so any physical root gives (r=1), already one of the ten points. The degree-eight factor occurs for only one assignment, on the cross axis; it cannot coexist with the other two factors at the same (z), since the retained factors are distinct irreducibles over (ℚ). Therefore, at any such fixed physical angle, there is at most one possible signed nonzero radius per each of the five cross axes and none on an internal axis other than existing vertices. This bound deliberately need not decide if its potential angle corresponds to an actual root in the physical embedding. Along with the optional center, this gives at most (10+5+1=16) points. No configuration in the genuinely rotated two-pentagon branch reaches 17.

## Replay

Install SymPy 1.14 and run `python verify_ten_concyclic.py` (single process, roughly 3–7 seconds locally). The regular screen, dodecagon screen, and double-pentagon screen report respectively 11,344 assignments, six missing-pair patterns, and 366 assignments/27 gcds/12 norm factors, followed by “All ten-concyclic certifications verified.” The script has no files, nonstandard inputs, floating-point operations, or other repository dependencies.
