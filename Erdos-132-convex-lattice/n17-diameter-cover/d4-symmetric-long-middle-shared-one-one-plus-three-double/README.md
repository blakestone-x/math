# Long-middle one-plus-three double-contact full-palette rows are impossible

**Theorem.** In the ordinary degree-four short-arc chamber (a,b,a), 0<a<b and δ=2a+b<π/3, no double-contact true crossing in an at-most-eight-distance planar set can have one novel anchor incidence at one endpoint and three novel anchor incidences at the other. The single novel value is necessarily shared. The seven-point support itself is excluded. Other full-palette incidence distributions are not asserted excluded here.

## Exact cohort

Regenerate the long-middle affine label ledger from review batch 619, with both extreme contacts and three distinct novel labels in the union, as in the two-plus-three double-contact packet. Keep 1+3 novel incidences. There are seven rows. After reflection if necessary take P to be the endpoint with only one novel incidence; write A,B,C,D for angular tags a,b,a+b,δ and U for the unit tag. In near-to-far order Q has (N1,N2,N3,U) in every row, and P has
    (A,B,N1,U), (A,B,N2,U), (B,N1,D,U), (C,N1,D,U),
    (C,N3,D,U), (N2,B,D,U), (N2,C,D,U).
The regenerated table includes radius signs, but the exclusion here needs none of them. The standalone JavaScript cohort generator derives all seven rows afresh rather than supplying hand-entered candidates.

## Rational support from the shared value

Use O=0 and unit anchors A0,A1,A2,A3 at angles 0,a,δ−a,δ. Both contacts are PA3=QA0=1. Point P has three known incidences because its list has two old nonunit tags and unit. Subtract the squared equations for those anchors to obtain two linear equations for P. Their determinant is nonzero because three distinct anchors on the unit circle cannot be collinear; in these equations, the right-hand sides are just differences of squared tags.

Let N be P's sole novel tag, at P anchor A_i, shared with Q anchor A_j (j is computed in reversed anchor order; j≠0 since it is not unit). On the actual support, PA3=1 gives the squared radial identity R_P=|P|²=2P·A3. Thus the shared square is
    S_N=1−2P·(A_i−A3).
Subtract Q's equations for QA0=1, QP=1, QA_j²=S_N. The two independent linear equations are
    2(A_j−A0)·Q=1−S_N,
    2(P−A0)·Q=R_P−1.
Their determinant is nonzero for a physical support: P,A0,A_j are distinct diameter endpoints and hence in strict convex position. Indeed a diameter endpoint X with mate Y uniquely maximizes (X−Y)·(Z−Y) by the diameter bound and Cauchy's inequality, so three such endpoints cannot be collinear. Both endpoints are now rational expressions in the two phases.

Use tangent half-angle parameters x=tan(a/2), y=tan(δ/2). The anchor phases are 0,x,z=(y−x)/(1+xy),y, and the half-angle phase of b is (z−x)/(1+xz). A point on the unit circle at phase t has coordinates ((1−t²)/(1+t²),2t/(1+t²)); the old squared chord for its angular tag is 4t²/(1+t²). The actual chart has y>x>0 and 3a<δ<π/3, so
    0<x<tan(π/18)<.18.
For example bound π/18<11/63 and tan t<=t/(1−t²/2) there.

## Complete exact radial-label projection

Use the two numerator residuals F,G from PA3²=1 and QA0²=1 after the rational reconstruction. The actual Q radius is R_Q=2Q·A0 by its unit contact. The three novel squares of Q, in order, are 1−2Q·(A_j−A0) for j=3,2,1. Together with the four old nonunit squares and unit, these exhaust the eight distances. Q is off the star, so R_Q<1. Therefore R_Q must equal one of the seven listed nonunit squares. For each one separately, let H be the numerator of that difference.

Remove only numerator factors known to be nonzero in the physical chart (x,y,x−y,x+y,1+x²,1+y²), and discard multiplicities. Any actual solution gives a common x-root of Res_y(F,G) and Res_y(F,H); specialization at a common finite y makes the Sylvester determinants vanish even if their degrees drop. The Python verifier computes both exact resultants and their gcd for each profile and each of the seven possible radial squares. Across all 49 checks every irreducible factor of the gcd belongs to
    x, x²+1, 3x²−1, x²−3, x²−4x+1, x²+4x+1.
None vanishes for 0<x<.18. Thus every possible Q-radius label is absent in the physical chart, yielding the asserted contradiction. Neither R_P membership nor an extra leaf was needed, and no boundary neighborhood of a=0, b=a or δ=π/3 is omitted.

## Replay

Run the standalone Node cohort generator and pipe its JSON into the Python/SymPy verifier. The exact stdout includes two base degrees and a projection degree per row, then all seven radial gcd results per row. An identity, a zero gcd, or an unexpected factor raises an error. All seven rows pass with 49 exact radial projections.
