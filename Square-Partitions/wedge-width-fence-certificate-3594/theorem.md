# An explicit wedge–width certificate for planar relative isoperimetry

Normalize a planar compact convex body K to area 1 and let D be the area-1 disk. Denote their relative-perimeter profiles by I_K and I_D. The proof uses two trial families (circles around a chosen point, and parallel chords); it does not require a shape grid or regularity.

**A parameterized intermediate-share criterion.** Suppose K contains p and is contained in two halfplanes whose boundary lines have distance at most η from p. Let θ∈(0,π) be the opening angle of the corresponding inward wedge when its two lines are translated to p. Suppose also that the minimum width of K is at most W. Let M≥2 and let a₀∈(0,1/2) satisfy

    2[θ+4 arcsin(1/M)] < (16/π)(1−a₀),
    W² < (16/π)a₀(1−a₀).

For any share a with b=min(a,1−a)>0 and b≥[(θ/2)M²+4M]η², one has I_K(a)<I_D(a). If η=0, the first condition can use 2θ alone and gives every share.

**Right-angle constants.** With a perpendicular pair of containing lines, the sufficient conditions simplify to W≤31/30 and b≥100η². No assumptions on the other boundary are needed. In particular, all bodies with a genuine right-angle corner and width ≤31/30 pass at every share. For η≤1/√1000, this handles the whole area band [0.1,0.9], including bodies whose almost-corner is smooth. The same certificate works with an area and length rescaling for arbitrary total area.

**Inscribed-square corollary without an outer mesh.** If K contains a square of area at least 99/100, it beats the disk for all b∈[4/99,1/2]. Indeed place the square of side s=√(1−δ), δ≤1/100, against coordinate axes. For each pair of opposite square sides, the outside triangles formed with those sides and the two corresponding extreme points of K have disjoint interiors and total area s times the sum of their protrusion depths divided by two. They lie in K by convexity, so the sum of opposite protrusions is at most 2δ/s. Thus each width in the square directions is at most s+2δ/s and any chosen square corner belongs to K and has both perpendicular support slacks at most η=2δ/s. We have (s+2δ/s)²≤10201/9900<(31/30)² and 100η²≤4/99. This is a shape-only sufficient condition with exact coverage, including nonpolygonal bodies.

**Explicit rounded-corner all-share criterion.** Let Q be an orthogonal quadrant, let K⊂Q+B_h(0), and require that K contain the point p=−h(1,1)/√2 in quadrant coordinates. Assume W≤31/30 and 0<h≤1/150. Then the comparison holds at every nontrivial share, again without restrictions on the other wall. This includes the area-normalized Minkowski roundings of any fixed body with a genuine right angle and width strictly below 31/30, for all sufficiently small rounding radii.

## 1. The two simple trial families

With the vertex translated to p, set α(r) equal to the angular measure of directions u for which p+ru lies in int K. Convexity makes α nonincreasing, even if p belongs to the boundary, since the segment from p to an interior point is otherwise interior. The cap volume at r is A(r)=∫₀ʳ tα(t)dt, continuous from zero to one. At the radius realizing a≤1/2, its relative perimeter is precisely P=rα(r) (inside int K the trial set is the ordinary open ball). Thus P²≤2α(r)a. The other competitor, an exact-area member of the family of lines perpendicular to the walls of a strip of width W containing K, has relative length at most W. The occupied areas sweep continuously from zero to one.

For the wedge through p, the disk B_r(p) has sector area θr²/2 and sphere angle θ. Relative to that wedge, K can occupy more area only in the two added halfplane strips of width ≤η, each with cross-sections of length at most 2r; hence A(r)≤θr²/2+4ηr. For r≥Mη>0, the extra angular measure is at most 4 arcsin(η/r) by summing the angular strips excluded by the two original lines. Therefore a≥[(θ/2)M²+4M]η² guarantees a realizing radius with r≥Mη, and gives P²≤2[θ+4 arcsin(1/M)]a. In the event of equality in the area bracket, choose r=Mη itself. Apply the angular competitor for a≤a₀ and the straight one for a≥a₀; compare the two bounds with Berry et al., Theorem 3.8, scaled to area 1:

    I_D(a)² ≥ (16/π)a(1−a).

The factor 1−a decreases up to a₀ and a(1−a) increases up to half. This proves the parameterized certificate and complementation proves the full statements for b.

## 2. Fixed rational right-angle constants

Place p=0 with K⊂{x,y≥−η}. The first quadrant contributes πr²/4 to the area bound, the two strips with one positive coordinate contribute at most ηr each, and the remaining negative square contributes at most η². Thus A(10η)≤(25π+21)η²<100η². If r≥10η>0 the unit directions obeying both inequalities form (up to endpoints) one arc of angular size π/2+2 arcsin(η/r): impossible to have both coordinates negative and each of absolute value ≤1/10, since u is a unit vector. Hence α(r)≤π/2+2(101/100)(1/10)=π/2+101/500. The inverse-sine bound follows by integrating its derivative, at most 10/√99<101/100 on [0,1/10]. At η=0, use α≤π/2.

For a≤3/10 this gives P²/a≤π+101/250<22/7+101/250<196/55≤(16/π)(1−a). For 3/10≤a≤1/2, the squared slice length is at most (31/30)²<294/275≤(16/π)a(1−a). Both comparisons are strict, yielding explicit uniform margins on every closed positive band of eligible fractions.

## 3. A rounded orthogonal tip covers the remaining tiny fractions

For K in the stated rounded quadrant with p on its circular wall, the lines x=−h and y=−h contain it, and p has slack η=h(1−1/√2)<3h/10 from each. The previous part covers fractions ≥9h² up to half. For 0<a≤9h² use the centered trial of Section 1, with r≥√(2a/π) because α≤π at the supported boundary point p.

If r≤h/2 then every point of B_r(p) has both coordinates negative, and in that quadrant Q+B_h agrees with B_h(0). Hence α(r)≤π−2 arcsin(r/(2h))≤π−r/h. By rationalizing square roots in P²≤(2π−2r/h)a, get √(2πa)−P≥a/(πh).

If r≥h/2, angular monotonicity yields α(r)≤π−1/2. Then √(2πa)−P≥√a/[2√(2π)]≥a/[6√(2π)h]. The latter lower bound also holds in the small-r case. By the explicit disk estimate in batch 3584, I_D(a)≥√(2πa)−5√π a. The gap coefficient 1/[6√(2π)h] exceeds 5√π for h≤1/150, because π√2<5. Thus I_K(a)<I_D(a) in the remaining range.

For the rounding example: if K₀ is in a quadrant and contains its vertex, its Minkowski sum with a radius-h ball is contained in Q+B_h and contains the required p. Minimum width and area converge to the original values as h→0, so after normalizing area the two numerical requirements hold eventually. The rest of K₀ is arbitrary.

## Sources and limits

Berry et al., [The Convex Body Isoperimetric Conjecture in the Plane](https://scholar.rose-hulman.edu/rhumj/vol18/iss2/2/), Propositions 3.2–3.5 and Theorem 3.8, supply the polygon small-angle bound, a corner-plus-altitude proof for parallelograms, and the disk lower bound. The estimates above need no polygon and allow a point to miss both walls, with an explicit slack/share scale. Batch [3584](https://github.com/blakestone-x/math/tree/5e4bf13b71a342ae741792524cb7fb4045ad3267/Square-Partitions/all-share-thin-planar-convex-bodies-3584) supplies the explicit disk square-root bound used for rounded tips; its sufficient width criterion is much thinner and does not require a corner. A targeted search did not locate the same quantitative approximate-wedge condition. This is only sufficient shape coverage, not an unrestricted convex-body proof. No historical priority claim.
