# Sharpness for the sibling payment

These examples concern the minimum bound (2)–(3) of the
[theorem](theorem.md), not simultaneous richness elsewhere.
In all of them the second rank itself is rare.

## 1. Background diameters

In complex coordinates put O=0, and let W be one leaf of the
cluster below, with |W|=D and W tending to 1 as m decreases to zero.
Add the endpoints

    W(1±r)/2,    r ∈ {(3+4i)/5, i, (−3+4i)/5}.

These are three disjoint pairs of length D. They separate strictly
from all other sites in the limit. Indeed, relative to the limiting
center 1/2 the endpoints 0,1 and the six new positions are distinct
on a circle of radius 1/2. The distances, except paired antipodes,
are positive and at most √(9/10): the absolute dot products between
distinct unoriented unit directions are at most 4/5. Thus all
distances involving new sites other than the three added diameters
are strictly between m and one for all sufficiently small m, and
uniformly bounded away from one. In the constructions below the
whole cluster away from O collapses to 1; its mutual distances
also stay below one. All distances from O to this cluster will
equal D or one. It follows that d stays bounded away from one,
so s+m>√3 once m is sufficiently small.

## 2. An arbitrary number of disjoint sibling pairs

Fix an integer k≥1, taking m>0 sufficiently small depending on k.
Set λ=2 asin(m/2), u=cos(λ/2). For j=0,…,k−1 place the two
unit-circle sites and the two leaves

    B_{j,±} = exp(2ijλ) (u ± i m/2),
    X_{j,±} = exp(2ijλ) (u+m ± i m/2).

Use W=X_{0,+} in §1. All leaves are at distance D from O where

    p=D²−1=m²+2mu > m²+√3 m,

so m<w. All cluster arguments lie in an interval shorter than π.
The B sites have consecutive angular steps λ and so give one path
of 2k−1 minimum edges. The X sites have consecutive gaps alternating
between α=2 asin(m/(2D)) and 2λ−α>α, with exactly k gaps of
the smaller kind. Each X is at distance m from its own translated
B site and is strictly farther from every other B: the matched
angular separation is (λ−α)/2<λ/2. Thus m is the actual minimum.

The graph consists of a 2k-leaf star and three single edges; each
B site has only O as a unit support. We have

    n=4k+7,     μ(D)=2k+3,     μ(1)=2k,
    E_A=3k,     e(B)=2k−1,    μ(m)=5k−1.

The pivot has g_O=k and all other g_v vanish. For k≥2 there are
six free missing incidences (the six new endpoints), with the
pivot's missing incidence used in its group. Thus (2) and (3)
hold with equality: n−6+(k−2)=5k−1. For k=1 the pivot is free
too and n−7=4 is exact. In particular the residual cannot be
omitted for general g_O, and for k≥9 the minimum is not rare,
even though there are no pins. The unit count is only 2k, so
this does not obstruct a stronger result conditional on its
strict excess.

## 3. A shared witness at the closed seam endpoint

Take instead Z=1 and X_±=1+√3 m/2 ± i m/2, using W=X_+ in §1.
Now p=√3 m+m² so m=w, and Z,X_+,X_− form an
equilateral triangle of side m. The only unit pair is OZ.
Thus a=9, b=1, J_B=0, i=0, n=10, g_O=1, U_free=7. The two
active-inactive minimum contacts use the **same** singleton
path. Both inequalities are equalities with μ(m)=3; the single
path pays once, not twice.

## Checking

Run `python3 -IB verify.py` and compare with `replay.txt`.
The checker uses rational coordinates in §2 via the half-angle
parameter m=4t/(1+t²) and arithmetic in ℚ(√3) in §3. All
unordered pairs and both ledgers are reconstructed from those
coordinates. These samples do not replace the fixed-k limiting
argument.