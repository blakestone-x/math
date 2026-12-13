# The two-rank sum on one seven-edge diameter path

Let n distinct points in the plane have largest three distinct
distances D>1>d in this normalization, with p=D²−1, δ=1−d².
Write μ for unordered multiplicities. Suppose the diameter
graph consists of one path v₀,…,v₇ and arbitrary isolated
vertices. A cut is a unit pair of isolates. Define ℓ as
the number of connected components on sites participating
in cuts minus one, with ℓ=0 when there are no cuts.

**Theorem.** For δ≤p we have

    μ(1)+μ(d) ≤ 2n+5−ℓ.

This is a raw sum bound, not a claim of rarity. We use
[L: the long path proof](../connected-long-diameter-path-2196/theorem.md),
in particular the order and ownership at a closing jump;
[C §§1–2: the wider terminal estimates](../connected-eight-nine-diameter-paths-2201/theorem.md);
[A: adjacent panels](../adjacent-diameter-hinge-account-2146/theorem.md)
and [R: path windows](../path-forest-two-rank-sum-2171/theorem.md).
We do not assume the two-step bound of L or C here. There
are two two-step chords which are allowed to have length one,
and there is a diameter between the two end windows.

## 1. The exceptional unit neighbor

In this section alone assume 0<δ≤p≤1/3. Take points P,V,N,Q,X
with pair distances

    PV=PX=d,   PN=VN=1,    QV=D,   QX=1,
    PQ<d,      0<VX≤d.

**Claim.** Then XN≠d.

Suppose XN=d. Put a=∠VPX≤π/3. On the two sides of PN,
the candidate angles at P with this ray are

    ∠VPN = acos(d/2),   ∠XPN = acos(1/(2d)).

Their sum is <π and >π/3 (already the first exceeds π/3).
Thus the two rays PV,PX are on the same side of PN and

    a=asin(1/(2d))−asin(d/2)>0.

At V, ∠PVX=acos(VX/(2d))≥π/3, whereas
∠PVQ<acos(D/(2d))<π/3. Here D≤√2 d by the given scale.
Consequently ∠XVQ is strictly larger than the difference
∠PVX−acos(D/(2d)), by the angle triangle inequality.
This comparison includes either placement of Q. The best
aligned limiting point Q* on the circle of radius D at V,
at angle acos(D/(2d)) from VP on the side toward VX, has
PQ*=d. Both comparison angles at V for the distances to X
lie in [0,π], and hence QX>Q*X. At P both rays PX,PQ*
are on the same side of PV and ∠VPQ*=2 asin(D/(2d))>π/3.
Therefore

    QX > Q*X = 2d sin(asin(D/(2d))−a/2).

This last expression is itself strictly greater than one.
Indeed write A=asin(1/(2d)), B=asin(d/2) so a=A−B.
Since D≥√(1+δ), it suffices that

    2 asin(√(1+δ)/(2d)) > 3A−B.

The left side is at most π/2. The right side is positive
and less than π since A<π/4. The triple-angle identities give

    cos(3A−B) − cos(2 asin(√(1+δ)/(2d)))
      = δ [3−√(9−4δ²/(1−δ))]/[4(1−δ)] > 0.

Here 9−4δ²/(1−δ) is positive and strictly below nine even
at δ=1/3. This proves the strict angle comparison. Taking
sines in the preceding distance formula is valid since
0<asin(D/(2d))−a/2<π/2. We contradict QX=1.

## 2. The wrap and the actual two-step chords

The row order and cut argument of L §1 give the active polygon

    0,2,4,6 ; 1,3,5,7

using path indices. The jump consists of the gaps 61 and
70; every cut joins these gaps. The edges 01,34,67 induce
a crossing matching. As in the direction argument of L §1,
two directions are separated in a projective half-period
by γ≤π/3. Exchanging the heads of the oriented vectors bounds
2D cos(γ/2) by two. Consequently

    p≤1/3,   d≥√(2/3),   D≤√2 d,   D²<1+d².

The first-nonmate scan of L §1 gives every side ≤d by
minimum diameter stride three. Every seam is strictly
shorter than d: for 02 scan from 1 at 0 past 6,4 (and
reflect for 57), for 42 scan from 5 at 4 past 7,0 (and
reflect for 35), for 64 scan from 7 at 6 past 0,2 (and
reflect for 13). The following table records the two-step
chords. To check each nonexceptional entry start at the
listed first endpoint, going from the indicated diameter mate
past at least one nonmate before reaching the target.

| chord | mate and intervening nonmate | bound |
|---|---|---|
| 04 | 1,6 | ≤d |
| 62 | 7,0 | ≤d |
| 41 | immediate after 3 | ≤1 |
| 63 | immediate after 5 | ≤1 |
| 15 | 0,7 | ≤d |
| 37 | 2,0 | ≤d |
| 50 | 4,2 | ≤d |
| 72 | 6,4 | ≤d |

All pairs four indices apart on the path occur in the
nonexceptional rows of the table.

Use L's window names P,U,Q,V and write T₀,N₀ for the next
**active** neighbors after V,Q. Reading out of the two ends
gives the following actual tests.

| P,U,Q,V | T₀,N₀ | T₀U | N₀U | PN₀ | VN₀ |
|---|---|---|---|---|---|
| 4,5,6,7 | 0,1 | 05 | 15 | 41 | 71 |
| 3,2,1,0 | 7,6 | 72 | 62 | 36 | 06 |

In particular T₀U,N₀U≤d in both readings. There is a unit
possibility at PN₀, and VN₀ is an ordinary leg. If cuts are
present use the actual next polygon sites M,N after V,Q in
place of T₀,N₀ for the flanks. The cut order and arm list
of L §2 give PN,NU,NQ≤d, NV≤1; a cut site in this position
can have active unit contact only at a bounding end across
the jump, not at P or U. These tests involve distinct
terminal labels also when there is just one cut.

## 3. Payment checks

We explain how to use L §§2–4 with the preceding data.

* The scalar estimates are those of C: the angular frame
  of [the hinge calculation, §1](../low-deficit-diameter-single-hinge-2094/theorem.md)
  uses D²<D+1, θ₀≤(D−1)/√3, 2θ₀<acos(D/2),
  seam lengths strictly below d and the window diagonal at
  most one. The exceptional-mate comparison and the terminal
  radial witnesses therefore still apply. This gives unit
  visibility, clipping and arc order exactly as in L §2.
* For ordinary junction locality in
  [the split geometry, §1](../low-deficit-single-fan-diameter-2064/geometry.md),
  if the junction W supported at a,b is inside the active hull
  and a support of the tested site must be deleted, the removed
  cap argument needs only that W not belong to the cap at a
  when a is deleted, or at b when b is deleted. In the first
  case every vertex of that cap is within two steps of a and
  so is within **one** of a. Since W belongs to the active
  unit-disk intersection it cannot itself be active (every
  active has a mate at D). Any representation in this cap
  would therefore be a nontrivial convex combination, giving
  Wa<1 by strict convexity. The other case is identical.
  Thus both allowed two-step unit equalities are harmless.
  The exterior proof uses the actual sides ≤d, opposite
  endpoints or a shared mate, and unit visibility as above.
* In the polygon scan of L §2 the two-step exceptional chords
  are already window diagonals (14 and 36). They are not
  jump legs. Any additional passed pair still has at most
  two advances per coordinate and L's step table applies,
  since a half-period has eight coordinate increments. There
  is no cross-panel passage requiring more than the one
  ordinary jump. In the middle-pivot pin test of R §2 the
  two additional mates are four indices apart, hence within
  d by the table, as required even for the height bound at
  equality. The terminal pivots have only one additional
  mate candidate. No regular vertex occurs.
* There is one change to A §2's parallel spelling, as used
  in L. The two four-vertex windows are disjoint but the two
  **nonfacing** sites P (indices 3 and 4) form a diameter.
  That edge is the middle edge of the original path, a basic
  edge in the scan. In A's panel comparisons the two nonfacing
  sites are omitted: the retained three closest labels on
  each side form precisely the facing fork comparison
  with the two further pivot mates 2,5. The support arcs of
  the two leaves end at the same two junctions and a pivot
  is used only on its outer half, so these comparisons are
  at the original positions as in A §2. The omitted sites
  are **not** dropped for any test involving a window or a
  mark. In a given end window its P is used against the
  opposite leaf list of its own panel, against N and for
  the four-site frame, never as a nondiameter witness for the
  other P. At seams the exceptional extra mate is treated
  by the corresponding consecutive four vertices even if
  that mate is a pivot. The two P sites as supports of
  central singles are ordinary neighboring pivots on the
  path, with their own central window and directed test in
  R §3. There a comparison from a window's first vertex to
  the support beyond its fourth uses a distance four indices
  along the path, not the middle edge.
* The four-charge test in C §1 uses T₀U≤d and the two
  ordinary sides ≤d; the other pivot in that test need not
  have a unique mate. Saturation uses C §2. No panel needs
  both PN≤d and an arbitrary unrelated unit at a regular
  receiver: the two end accounts in L §3 use only the
  parallel form with leaf senders, pivot receivers, and one
  owner for a shared junction. The receiving pivot's other
  mate is at distance ≤d from the sending ordinary single
  since that single has just its named support. The pin,
  vacancy, simultaneous sender and strip payments use the
  actual closing jump and the same slot partition, once only.
* The remaining possible use of PN≤d is in the directed
  payment of L §4, where PV=d and the inward Q→P request
  uses an ordinary Q-single X with PX=d before the ray QV.
  Its comparisons against all V-positions in the ordinary
  list are unchanged: these see P within d since P is not
  a neighboring support of V. If NV<1 the radial bracket
  uses only NQ,NU,NV≤d. For NV=1, PN≤d gives the usual
  cosine comparison. Otherwise PN=1 by §2. We have XN≤d
  and VX≤d since X is an ordinary single. Section 1 now
  gives XN<d directly. This is exactly the strictness
  required by A §5's before-radial saving; no comparison
  of the two exceptional rays beyond that is used.

Hence L's accounting applies. With c cut sites, s ordinary
singles, j ordinary nonseam junctions, ε selected seams,
i unsupported sites, o the indicator of cuts, g,e indicating
vacancies with one or zero unit legs, and v unit diagonals,
it gives

    n    = 8+c+s+j+ε+i,
    μ(1) = 2+c+o−ℓ−g−2e−a+s+2j+2ε+v,
    μ(d) ≤ c−o+a+2i+g+2e+4+3·5−v+s,

where a counts missing outer arms. This proves the bound.
It does not assert any result at six or fewer edges.
