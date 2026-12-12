# Sharp angular packing of longer hull witnesses, including threshold equality

Let H be the hull vertices of a finite Euclidean point set, and fix any point X of the set. Take distinct nonvertex targets Y_i≠X. Write ℓ_i=|XY_i|, let R be an upper bound on all distances from X to H, e_i=(Y_i−X)/ℓ_i, and θ_i=arccos(ℓ_i/R). Necessarily 0<ℓ_i<R: a projection-maximizing hull vertex in direction e_i is strictly farther from X than Y_i, as in the [opposed-witness lemma](../full-fifteen-eight-859/opposed-hull-witness-lemma.md). In particular 0<θ_i<π/2.

**Sharp packing theorem.** If for all i≠j

    angle(e_i,e_j) ≥ θ_i+θ_j,

then there are pairwise DISTINCT hull vertices A_i, each maximizing projection onto its target direction, with |XA_i|>ℓ_i and angle(A_i−X,e_i)≤θ_i. The ℓ_i need not agree, and all inequalities of target angular separation are weak. A nonvertex on a flat hull face is allowed.

**Proof.** For every projection-maximizing hull vertex A at target i, (A−X)·e_i≥ℓ_i, hence |XA|>ℓ_i and its direction lies in the closed cap of radius θ_i about e_i. Strictness in distance holds even for equal projection: equality of the distance would give A=Y_i. A maximizer lying in an OPEN cap cannot be a witness at any other target by the spherical triangle inequality and the assumed separation. Choose such a private witness whenever possible.

For each remaining target all its maximizing vertices therefore lie on the boundary of its cap. If a maximizer has direction a at angle θ_i, its projection is |XA|cosθ_i≤R cosθ_i=ℓ_i; hence equality is necessary, |XA|=R and Y_i belongs to the maximizing face. That face contains at least two distinct hull vertices because Y_i is not itself a vertex. Thus each remaining target has at least two maximizing candidates.

Any fixed hull witness belongs to at most two target caps. Indeed, if two caps contain the same direction a, their centers must be exactly at their respective angular radii from a and at angle θ_i+θ_j from one another. In the decompositions e_i=cosθ_i a+sinθ_i v_i, where v_i is a unit vector perpendicular to a, equality with cos(θ_i+θ_j) forces v_i·v_j=−1. This cannot hold for every pair among three such vectors. The dimension-one case is immediate as cap radii are strictly less than π/2 and distinct allowed directions are antipodal. No candidate at a remaining target was used by a private witness. In the finite bipartite incidence graph of remaining targets and their maximizing hull vertices, every left degree is ≥2 and every right degree is ≤2. Counting edges from an arbitrary left subset proves Hall's condition, giving distinct representatives. This proves the theorem.

**The equal-length threshold is optimal from below, even in the plane.** Fix R>ℓ>0 and θ=arccos(ℓ/R). Take X=(0,0), A=(R,0), B=(−ℓ,0), and H_±=ℓ(cosθ,±sinθ). Given 0<φ<θ, also include Y_±=ℓ(cosφ,±sinφ). They are strictly inside triangle AH_+H_-: their first coordinates exceed ℓcosθ, and they are strictly on the disk side of the two tangents at H_± that pass through A. X is nonextreme too. The only hull vertex at distance greater than ℓ from X is A, so distinct witnesses for Y_+,Y_- are impossible. Their separation of directions is 2φ, arbitrarily close to 2θ from below. This shows why the equality case proven above is the sharp endpoint.

**Distance-rank consequence.** At a nonextreme center of a configuration with largest distances D>d>t, use R=d. If t/d≥√3/2, the two rays at every corner of an equilateral t triangle of nonextremes are separated by π/3≥2arccos(t/d), so every corner has at least two distinct hull d-neighbors. More generally, at a center with one d-neighbor, any two distinct nonextreme t-neighbors subtend angle STRICTLY less than 2arccos(t/d), and their mutual distance is strictly less than 2t sqrt(1−t²/d²). These are exact local necessary conditions, not an unrestricted conjecture solution.

**Angle-free formulation.** By the law of cosines the pairwise separation assumption is equivalent to |YᵢYⱼ| ≥ ℓᵢ√(1−ℓⱼ²/R²)+ℓⱼ√(1−ℓᵢ²/R²). This works with unequal target lengths, since θᵢ+θⱼ<π.
