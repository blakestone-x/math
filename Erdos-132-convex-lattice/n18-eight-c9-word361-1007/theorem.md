# Exact saturation of C9 residual class 361

**Theorem.** The compressed cyclic nine-site rank word 361, specified by the 36 pair ranks in `mod361.py`, cannot occur in an eighteen-point set with at most eight distances. The nine sites alone already use all eight ranks, and the proof actually excludes adding even one point.

## Rotation and coordinate equations

All pair ranks are preserved by the index permutation i↦i+3 modulo nine. A realization is a strictly convex nine-gon in cyclic index order (the vertices are diameter vertices of the ambient set). A distance-preserving permutation of at least three noncollinear sites is an isometry; here it preserves cyclic orientation and has order three, so it is a rotation by 120 degrees in counterclockwise orientation. Its center lies in the interior of the hull of any three-site rotation orbit. Normalize the radius of site 0 to one, with site 0 at (1,0). Let the radius of site 2 be t. Site 2 has polar angle between 0 and 120 degrees. The word has |0−2|=|0−8|; sites 2 and 8 differ by a rotation of 240 degrees. Equality of the two cosines therefore forces the polar angle of site 2 to be 60 degrees. Thus site 2 is (t/2,√3 t/2), and site 5 is (−t,0). Write site 1 as (x,b/√3), with squared norm q=x²+b²/3.

The squared diameter is (1+t)² by edge 0–5. Equating edges 0–4 and 1–5 to that diameter gives the first two equations below; the squared length of 0–7 equals the squared length 3t² of 2–5, giving the third:

    q+x+b = 2t+t²
    q+2tx = 1+2t
    1+q+x−b = 3t²

Consequently b=1/2+t−t² and x=(2t²−t−3/2)/(1−2t). The denominator cannot vanish: t=1/2 makes (1−2t)x=t²−1−b nonzero on the right. Substitute into the second equation and clear denominators. The result is

    (2t²+t+2)(2t⁴−7t³+2t+2)/3 = 0.

The quadratic factor has no real roots. The quartic is primitive and is irreducible modulo five (no degree-one or degree-two divisor); thus it is irreducible over the rationals and is a valid exact presentation of the coordinate field for any geometric realization.

## Exact saturation

Represent coordinates by (X,Y), where the actual Cartesian second coordinate is Y/√3. Squared distances are ΔX²+ΔY²/3 and rotation maps (X,Y) to (−(X+Y)/2,(3X−Y)/2). Excising no geometry, specialize the exact field data to prime 43 with t represented by 5, a root of the quartic. The only denominators used in the reconstruction are products of 2, 3, and 1−2t, all invertible in this specialization. The eight squared ranks of the reconstructed nine sites and zero are distinct modulo 43.

A hypothetical added site has each squared distance to the nine known sites in their existing eight-value palette. Using any three chosen anchors, there are 8³ old-length assignments. Subtraction gives a two-by-two system in (X,Y); the checker confirms a nonzero determinant modulo 43. Consequently every actual candidate specializes to one of the 512 computed pairs. None has all nine squared distances in the reduced palette. This is a necessary-condition residue test and never assumes that distinct algebraic distances have distinct residues except for the verified palette itself.

Run `python3 mod361.py` (standard library only). No floating-point reconstruction or existence claim for the nine-site pattern is needed.
