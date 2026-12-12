# Eleven concyclic points in an eight-distance planar set

**Theorem (computer-assisted).** If a finite planar set has at most eight distinct positive distances and contains at least eleven points on a circle, it is contained in a regular m-gon on that circle and possibly its center, with 11≤m≤17. The center cannot occur when m=16 or m=17. Thus at size 17 the only such set, up to similarity, is the regular 17-gon. In particular a 17-point counterexample to Erdős–Pach #132 cannot contain eleven concyclic points. This excludes cocircular hulls of size 14 or 15, whether or not other points lie on the hull boundary. Nonconcyclic hulls and the full problem remain open.

## 1. Angular difference set

Normalize the circle to radius one and take the angular set A in the additive group ℝ/ℤ. Chord lengths are determined by an angular difference up to sign, and each positive chord length gives at most two possible differences. Hence D=A−A has size at most 17. Let H be the stabilizer of D; it is finite since D is nonempty and finite. Write d=|H| and c=|A+H|/d. By [Kneser's addition theorem](https://arxiv.org/abs/1303.3539),

    (2c−1)d≤|D|≤17,     11≤|A|≤cd.

If c=2, then d≤5 and cd≤10. For c≥3, we have cd≤17c/(2c−1)≤51/5<11. Therefore c=1, A lies in a coset of H, and D=H, since D⊆H and D contains zero and is H-periodic. Finite subgroups of ℝ/ℤ are cyclic and equally spaced; thus A is among the vertices of the regular m-gon with m=d and 11≤m≤17. Moreover every difference of this regular m-gon is already realized by A, so its old squared chord colors are precisely 2−2cos(2πj/m), 1≤j≤⌊m/2⌋.

## 2. Exact classification of a point off the original polygon

An added point at the center is possible within the distance budget only when m≤15: for m=16,17 all eight old lengths are present, and a chord of length one on the unit circle requires divisibility of m by six.

For another point q, more than eight original circle vertices are present, so at least one pair is equidistant from q. Consequently q lies on the perpendicular bisector of a pair of regular polygon vertices, which is a reflection axis of the full regular polygon. There is one axis type when m is odd (orient toward the unique vertex on the axis) and two when even (vertex or edge axis). Use a signed radial coordinate r≠0. At most 8−⌊m/2⌋ new squared radii are available, and each such radius hits at most two circle vertices. Thus q has old radii at at least 11−2(8−⌊m/2⌋) original vertices. This lower bound is at least five, so at least two distinct old radius levels occur.

Let ζ be a primitive 2m-th root of unity and s=ζ+ζ⁻¹. Rotate each axis type to its standard representative. At projection c=ζ^j+ζ⁻ʲ, the squared radius to q is 1+r²−r c. Choose two distinct projected values a,b and two distinct old squares d,e. If both match, then r=P/Q with P=d−e, Q=b−a≠0. For any other projection c and old square w, the exact test is

    (1−w)Q²+P²−P Q c=0.

The verifier computes these equations in the real cyclotomic field. The polynomials C₀=2, C₁=s, Cⱼ₊₁=sCⱼ−Cⱼ₋₁ represent the projections. Dividing Φ₂ₘ(ζ) by its middle monomial expresses the monic real minimal polynomial through these Cⱼ. Its degree is φ(2m)/2 since ζ is nonreal and quadratic over the real field. All comparisons reduce integer polynomials modulo that minimal polynomial; no numerical angles or inferred approximate equalities are used.

The finite check uses all potential old-radius matches on the **full regular polygon**, even though A may be a subset. Thus its upper bound on old-radius matches is a safe overcount. A projection is weighted once for each full-polygon vertex producing it. All 10,844 ordered color assignments across the ten axis types are checked. Above their required old-radius threshold, the only surviving positions are at vertices: r=+1 on an odd vertex axis, and r=±1 on an even vertex axis. None on an edge axis survives. Trial assignment counts include repetitions of the same candidate position, which are harmless. This proves every point lies among those m vertices or the optional center.

## 3. Relation to the high-hull branch

The regular 17-gon has every one of its eight distances occurring exactly 17 times and hence is not a counterexample. All other possibilities above have at most 16 points. The exclusion does not assume the eleven circle points are extreme or that the other points are strictly interior. In particular it covers any nonextreme boundary points in a 17-point set with a concyclic 14- or 15-vertex hull.

The [Clemen–Dumitrescu–Liu convex-layer criterion](https://arxiv.org/html/2505.04283v5#Thmtheorem1.3) is a distinct result: with h=14 or 15 extreme vertices, every quantity in their layer minimum already exceeds 17. Their perimeter-based ratio sufficient condition Δ/δ≤17/(3π) cannot hold here either, since hδ≤perimeter≤πΔ. Thus those existing nonconvex criteria do not by themselves handle the h=14,15 residual.

**Replay:** `python verify_eleven_concyclic.py` with SymPy 1.14. The expected terminal result is “all 10844 choices verified; only regular-polygon vertices survive.”