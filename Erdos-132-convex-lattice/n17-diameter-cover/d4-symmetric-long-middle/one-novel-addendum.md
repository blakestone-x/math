# Two more exact exclusions in the one-novel, two-contact long-middle chamber

This supplements the accompanying long-middle symmetric short-arc manuscript, without changing its phase reduction. Of the six two-contact one-novel rows listed by that manuscript's exact rational verifier, two are impossible: the sole asymmetric pair ([a,b,N,U],[a+b,N,δ,U]) and the symmetric pair with lists (a+b,N,δ,U). Thus every one-novel true crossing in the chamber is reflected and has one of the following four identical near-to-far lists:
    (a,b,N,U), (b,N,δ,U), (N,b,δ,U), (N,a+b,δ,U).
There is at most one such true crossing in the whole set, by the parallel-diameter argument. Neither existence nor impossibility of a seventeen-point completion in those four rows is asserted.

## Asymmetric row

Use O=0, A0=(1,0), A1=(cos a,sin a), A2 at angle a+b and A3 at angle δ=2a+b. Since the orientation is near-to-far from each own side, both P,Q have old assigned distances to A0,A1,A3, and the same novel distance to A2. Put U=A1−A0, V=A3−A0 and D=2 det(U,V), which is positive since 0<a<δ<π/3. For each endpoint T set r=TA0²−TA1² and t=TA0²−TA3². Subtraction of the squared incidence equations gives
    T* = D T = (r V_y−t U_y, U_x t−V_x r).
For P plug (S_a−S_b,S_a−1); for Q plug (1−S_δ,1−S_(a+b)). The checker retains a phase cell unless it violates at least one of the following four exact polynomial-in-sine/cosine residuals:
    |P*−D A0|² = D² S_a,
    |Q*−D A0|² = D²,
    |P*−Q*|² = D²,
    |P*−D A2|² = |Q*−D A2|².
No interval division by a determinant is needed. The first list must have b−a<a by strict contraction. Its known contact and near incidence give 1≤ell_δ+ell_a<δ+a<4δ/3, hence δ>3/4 and a>δ/4>3/16. Therefore a is in (3/16, .35), b in (3/16,.70), using b<2a, δ<π/3 and π<22/7. Start with the closed rectangle at these rational endpoints, prune only strict chamber impossibilities and the same necessary triangle, and bisect outward.

## Symmetric (a+b,N,δ,U)

In diameter coordinates P=(0,0), Q=(1,0), reflection fixes X=1/2. Put X3=1/2+sin(δ/2), X2=1/2+sin(b/2), H=Y3>0, B=cos(b/2)−cos(δ/2)>0. Then far contact gives H²=1−X3², and the near identity gives S_(a+b)+ell_δ=1. The height at A2 is H+B, so its prescribed squared label S_δ must satisfy R=S_δ−X2²−H²−B²=2HB, in particular R≥0 and R²=4H²B². The checker uses these necessary tests directly, with no square root or division. The near triangle gives 1≤ell_(a+b)+ell_δ<2δ, so δ>1/2; the closed starting box a∈[0,.35], b∈[0,1.05] contains the whole domain. One may clip trigonometric arguments a+b and δ to the upper bound 22/21, because an actual candidate has δ<π/3<22/21 and a+b<δ.

## Outward arithmetic and replay

The companion standalone BigInt JavaScript uses fixed-point denominator 10^15. Products and integer divisions round lower endpoints toward −infinity and upper endpoints toward +infinity. At a point angle, the first 10 and 11 truncations after the constant (or linear) term bound each trigonometric value above and below, respectively, by the alternating Taylor remainder; the computed polynomial intervals are outward. Every evaluated angle is nonnegative and at most 1.4<π/2, so endpoint monotonicity extends these to interval arguments. Bisections cover closed original boxes (both children include the shared split). Any unresolved work or depth cap throws rather than silently dropping a cell.

The asymmetric row closes in 603 visited cells at depth 16; its 302 leaves are distributed 23 domain, 6 triangle, 129 P incidence, 37 Q incidence, 59 unit edge, 48 novel equality. The symmetric row closes in 59 cells at depth 11 (2 domain, 16 near reflection, 12 inner reflection leaves). These are fixed support checks, not an ambient geometric census or an enlargement test.
