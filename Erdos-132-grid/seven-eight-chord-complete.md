
# An eight-chord seven-circle core allows at most one off-circle point

**Theorem.** Suppose seven points of a planar set S lie on a circle and their chords already realize eight distinct distances. If S realizes at most eight distances, it has at most one point off that circle.

Use the structural universal rank reduction in `seven-universal-ranks.md`. Rank zero has the exact 74 cyclic palettes and the fixed-eight geometry exclusion there. They give only the possible center, including the two order-24 palettes after testing all their seven-vertex support cliques.

For rank one the complete angular classification and the checked canonical mask enumeration give thirty templates with eight old chords, with torsion orders h=1,2,3,4,5 represented respectively 17,5,2,5,1 times. Fix the first three anchor points (choosing those from a largest common coset preferentially). All their distances to an off-circle point must belong to the eight old colors. Work over `K=Q(ζ_h)`, with the Laurent anchor functions `ζ_h^e t^j` and their inverses. Clear negative exponents using the power `Z=t^L` where L is the free-index span. If the first three squared distances are d_i/Z,d_j/Z,d_k/Z, subtract the first from the other two and use Cramer's rule to compute the coordinates X=P/Q,Y=R/Q. Here the conjugate coordinate is kept as independent symbol Y; its actual value at unit t is the conjugate of X. The first-radius residual, plus each radius to the other four anchors, is computed with denominator Z·Q². Any residual or difference referred to below is its numerator. The triple determinant cannot vanish for a physical core of distinct anchors on one circle.

For each of the 8³ initial choices, compute the squarefree first-radius residual, if nonzero. At each subsequent anchor take the intersection of the currently possible parameter roots with the union of the roots from its eight possible old radii. Over a univariate field these are simply gcds followed by lcm; a zero residual imposes no restriction. An identically unit solution PR=Q² is not outside, and an identically central solution P=R=0 is handled separately. Discard roots of Q and PR−Q² for other profiles. For a remaining irreducible factor f, if any old squared chord is zero or any two old chords coincide mod f, no root of f can realize the hypothesis of eight distinct nonzero chord lengths. Discard such factors. The remaining factors and profile counts are exact over K, not floating-point physical root tests.

For 29 of the 30 templates no noncentral factor survives. The remaining one is the h=2 template
`{1, ±t, −t², ±t³, t⁴}`.
Only `t²+t/2+1` and `t²−t/2+1` survive; at each factor exactly one pin profile survives and the center fails to be old (none of its squared chord formulas is identically 1 modulo the factor). Thus there is at most one outsider even in this exceptional template, completing the theorem.

Reproduce the positive-rank result using SymPy:

    python verify_seven_rankone_eight_old_geometry.py 1
    python verify_seven_rankone_eight_old_geometry.py 2 4
    python verify_seven_rankone_eight_old_geometry.py 3 5

All three independent shards exited zero. Their per-template maximum attachment bounds are all one. The rank-zero replay is listed in the structural manuscript.
