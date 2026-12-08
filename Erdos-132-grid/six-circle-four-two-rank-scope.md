
# Rank scope for the four-plus-two circular row: sharp bounds 2 and 1

These are two different ranks. The **universal angular rank** is the rank of the group presented by the equality pattern of the anchor differences. The **actual multiplicative rank modulo torsion** concerns genuine equations (t^m u^n) equal to a root of unity, even when a long relation is not visible among the anchor differences. The former can be two when the latter is less than two.

For any configuration represented by `{1,t,u,tu,t²u,t³u}` with eight old distances, the [exact chart proof](six-circle-four-two-geometry.md) bounds the number of off-circle points by two, and the `tr(t)=1` witness there attains two. That witness is a torsion specialization and is **not** a sharpness witness for either the independent-parameter subfamily or the universal-rank-two singleton subfamily: (t³=-1) makes one of its anchor pairs antipodal. In the universal-rank-two singleton classification the zero free-difference fiber has only the zero difference, so such a half-turn cannot occur.

If (t,u) are multiplicatively independent modulo torsion, the bound improves to **one, and is sharp**. The finite exact result already gives at most one noncentral outside point. To add the center, an old squared chord would have to be 1. For two unit points this means that their quotient is a primitive sixth root of unity. Their quotient is a nontrivial monomial in t,u, contradicting independence modulo torsion.

An exact witness for the independent case is

    t = (−5+i√11)/6,
    u = (−7+4i√11)/15,
    w = (−7−i√11)/15.

Both t,u have norm one in Q(√−11). The seven points consisting of the six displayed anchors and w determine precisely the eight squared distances

    11/45, 11/15, 11/9, 44/27, 11/5, 44/15, 11/3, 176/45.

This is the rational trace-chart fiber (a=-5/3, q=-1/2), pin (1,6,5). The witness checker verifies the exact coordinates, pair distances, and the noncentral, nonunit nature of w using only rational arithmetic. In particular it also provides a one-point witness also within universal rank two (the actual rank lower-bounds the universal rank, which is at most two here).

For independence, t satisfies a monic polynomial (X²+(5/3)X+1), so both t and its inverse are integral at every prime above 5. But u is not a unit at some prime above 5, since (u+u^{-1}=-14/15) is not 5-integral. Applying that prime's valuation to a relation (t^m u^n) torsion forces n=0. Likewise (t+t^{-1}=-5/3) is not 3-integral, so t is not a unit at some prime above 3, and m=0 follows. Roots of unity have valuation zero at every finite prime.

Replay the small witness calculation with:

    python verify_six_circle_four_two_independent_witness.py

This addendum separates the two sharp statements without changing the earlier exact checker or its template-wide witness. It does not claim that two is attained on the universal-rank-two-but-actually-dependent locus.
