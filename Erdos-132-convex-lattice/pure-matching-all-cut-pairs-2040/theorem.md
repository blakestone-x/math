# Pure diameter matchings with cuts in every pair of opposite gaps

Let a finite set of n distinct planar sites have largest two
distinct lengths D>1 and 1. Suppose the entire diameter graph
is a matching of f≥4 edges and isolated vertices. Call the
2f diameter endpoints active (set A), the rest inactive (set F),
and a unit pair in F a **cut**. Write μ for unordered multiplicity.

In cyclic order on A the mates are f places apart. A **jump**
is a pair of opposite active gaps. In the strict polygon of A
and all cut endpoints a jump is occupied when a cut joins its
two gaps. At each occupied jump let g be the number of connected
components of its cuts on their endpoints, and put ℓ=Σ(g−1).

**Theorem.** If all f jumps are occupied, the third distinct
length d in descending order satisfies

    μ(1) + μ(d) ≤ 2n−ℓ.

Thus a second length besides D occurs at most n times.
There is no upper or lower restriction on the gap to d,
no requirement on unit support outside the cuts, and no
restriction on how many components occur. We do not assert
this bound for an arbitrary set of occupied jumps.

## 1. Two local facts

These facts do **not** require the other jumps to be occupied.
We use the [matching disk lemma](../diameter-matching-circumradius-barrier-1926/theorem.md)
and the crossing geometry of [the cut ledger](../unit-cut-diameter-component-ledger-1960/theorem.md).
In particular d exists, p=D²−1<.172, D<1.084, D≤√2 d,
D²<1+d², and active sides and two-step chords are ≤d.
All inactive sites lie in the intersection K of unit disks
about A. On each active unit circle the feasible arc is
positive, contains the radial unit step to the mate strictly
inside, and has endpoints the junctions with the two adjacent
active centers. Only two supports can meet.

Write C for the cut endpoints. Every point of H=A∪C is
strictly exposed by a diameter or cut disk. A cut crosses
every disjoint pair of length ≥1 by the two-unit-disk lens
at its endpoints. Indeed after scaling a lens of radius L and
base length L to have base (±1/2,0), any other points on
the same closed side are strictly less than one apart: for the
higher of two above the base use its height and the horizontal
distance to the farther base end. Thus the cut joins opposite
gaps. Write an occupied jump as

    P,X₁,…,X_s,Q,…,U,Y₁,…,Y_l,V,…      PU=QV=D

in H order, using pair names for lengths. Both s,l≥1.
The **arms** are UX₁,PY₁,VX_s,QY_l; the **legs** PV,UQ
are both subunit by crossing. The cut cells (i,j) with X_iY_j=1
run from (1,1) to (s,l) by steps (1,0),(0,1),(1,1).
The only active unit contacts on these lists are the four
possible arms, by crossing with diameters and cuts.

**Opposite corner.** For each X_i the greatest distance to
a point of the closed unit lens about P,Q occurs uniquely at
J(P,Q), the feasible junction supported by P,Q. In particular

    X_i J(P,Q) ≥ 1.

If this junction is a site, equality holds, and **every** Y_j
is this junction. For a virtual junction the inequality alone
applies. Interchanging the two lists gives the reflected result.

Indeed X_i is strictly exterior across PQ, while U,V are on the
inner side. The exterior comparison (1) of
[junction locality](../matching-junction-locality-1963/theorem.md)
with witnesses U,V gives X_iP,X_iQ<PQ. Thus X_i projects
strictly between P,Q. A maximum on a smooth lens arc would
be the unit antipode from its center away from X_i, excluded
from the other disk since the projection then lies strictly
beyond that center away from the other one. Of the two corners
only the inner one can be farthest, by strict exteriority.
This is J(P,Q): the feasible P-arc contains the radial step
toward U, and cannot cross the line PQ. Its unit step along
PQ is beyond Q and outside V's disk (P lies inside and Q
outside); the backward step misses Q's disk. Each X_i has
a unit partner in the lens. A selected junction is inactive
and cannot equal X_i by the strict side distinction; hence
its distance to X_i is at most one, and uniqueness proves
the claim since every Y_j has a cut partner.

**A spare at each end of a saturated strip.** Call the jump
saturated if s=l=1, all four arms are unit and PV=UQ=d.
Write X=X₁, Y=Y₁. At the first end at most one of the
following positions can be used:

    P→X:   PW=1, XW=d, W∈F;
    U→Y:   UZ=1, YZ=d, Z∈F.

Similarly at most one of Q→X, V→Y can be used at the other end.
This holds even allowing W,Z to be cut endpoints in adjacent
jumps.

To prove it put δ=1−d², σ=D−1, x=PX, y=UY.
The equal diagonals and legs put the four active sites in
the trapezoid of [the three-strip proof, §4](../three-edge-matching-three-cut-pairs-2026/theorem.md).
Indeed the coordinates of U,V along PQ are interchanged by
reflection about the bisector, and their heights agree.
With PQ=2sin α, UV=2sin β the base separation is
cos α+cos β−1, since the opposite junctions are at distance
one and exterior by strict polygon order. Thus (6)–(7) there
use only this strip, not the number of diameters:

    x=2sin(α/2),   y=2sin(β/2),    0<x,y<.52,
    √3 xy < p ≤ 2xy,    p−δ=x²y²,    δ>p/D.

Here 0<α,β<π/6; the last inequality follows also from
δ=2xy cos((α+β)/2)>√3 xy and D+1<3.

Take P=(0,0), U=(D,0), X=(u,v) above PU, Y below.
Then u=(p+x²)/(2D) and v>√5 x/3, since

    u²/x² ≤ (x+2y)²/[4(1+√3 xy)] < 4/9

by x²+4y²+(4−16√3/9)xy<6(.52)²<16/9.
If W exists, put W=(w,z). We have w≥D/2 from UW≤1.
At the radial step (1,0) the squared distance to X is
1−p/D+σx²/D>d², so necessarily z>0. We claim z<p.
Since (1−w)/z<1/√3 and

    2vz = δ−p/D + x²σ/D + (p+x²)(1−w)/D,
    δ−p/D = p²/[D(D+1)]−x²y² ≤ p²/4,

if z≥p the right side would be bounded above by

    (.26+.26+1.56/√3)xz < (2√5/3)xz,

using p≤1.04x, σ≤p/2 and x<.52. This is impossible.

A simultaneous Z likewise lies strictly below PU at height
less than p in magnitude. Write W=(cos a,sin a),
Z=(D−cos b,−sin b) with 0<a,b<π/3. They are distinct.
Using 1−cos(a−b)≤2−cos a−cos b gives

    WZ² ≥ (2−D)² = 1−p/D+σ³/D > d².

But each cosine exceeds √(1−p²)>.98, so their sum exceeds
D and the horizontal separation is at most 2−D. Hence

    WZ² < (2−D)²+4p² < 1,

since 4p²/σ=4p(D+1)<2−σ. This contradicts the definition
of d. Reversing the strip proves the other end.

## 2. The count with all jumps occupied

Use [the high-deficit cut proof](../high-deficit-pure-matching-cuts-2000/theorem.md),
called HDC, **only** for its local accounts in §§1–4 as specified
below. We do not use its global theorem. Its no-active-unit
hypothesis now follows: the strict active scan from a mate
allows only legs as active unit pairs, and each jump is occupied.
Its deficit hypothesis δ≥p was used for opposite-junction
exclusion and visibility of selected noncut junctions, for the
saturated-strip exclusion in (8), and in the vacant-jump argument.
Here there are no vacant jumps or noncut junctions by the
opposite-corner result; we pay for saturation rather than
excluding it.

Partition F into C, the remaining unit-supported sites E,
and the unsupported sites I, of sizes c,e,i. Each E has
one active support. Write a for the number of nonunit arms,
η for those strictly below d. By the staircase counts,

    n=2f+c+e+i,      μ(1)=c+3f−ℓ−a+e.                 (1)

Use the 4f slots P→X₁,U→Y₁,Q→X_s,V→Y_l of the strips
with the meaning in §1, also on longer lists. The following
are the precise transfers.

* HDC §2's exterior and acute scan gives capacity one per
  slot. A d-pair from E into H must use a slot and ends in C,
  since its target must neighbor the support on H. A pair
  within H not internal to a strip (between its opposite
  closed lists including their active ends) uses two slots,
  one at each end of the relevant diameter. The scan needs
  only D²<1+d² and unit visibility of H by mate radial steps
  and cut partners; the exterior-side test uses these same
  matching/cut witnesses as in HDC. No visibility of an
  arbitrary E-site is needed here.
* Let u count unused slots. At a pin in E at most two
  d-neighbors are in C∪E. Otherwise the middle target has
  a unit witness within one of both extremes, all three
  inactive, contradicting HDC (5): both extreme distances
  to the witness must exceed d, thus equal one, impossible
  on two distinct circles. This argument uses D≤√2d.
  Thus EC pairs plus twice EE pairs number at most 2e.
  Combining with slot use, noninternal HH pairs plus
  EC and EE pairs number at most 2f+e−u/2.
* At every I pin mark intermediate d-targets between its
  two extremes, as in HDC §3. That pin's d-disk encloses
  the set; a marked site is visible, with no other I pin
  at d by (5), and cannot be a cut endpoint. Counting
  I-incident pairs by HDC (7) gives at most
  2i+m_A+m_E+r, where m_A,m_E count marked sites in A,E
  and r counts I-pairs marking each other. This subtracts
  every internal I-edge once.
* In the occupied internal count HDC §4, put β equal to
  twice the number of simultaneous steps containing a
  reciprocal pair. The turn and end argument up to (8)
  gives, **before** active legs, at most s+l−1 plus
  nonunit arms at d minus this strip's contribution to β.
  A leg at d requires two singleton lists and both flanking
  arms by the scan at its two pins. In this case there is
  one spare in the turn and end argument, since there are
  no turns or end extensions. Two such legs require all
  four arms, precisely saturation. Thus over all strips
  the internal count is at most c−f+a−η−β+τ, where τ
  counts saturated strips.
* The occupied placements and debits of HDC §§3–4 give
  m_A+m_E+r ≤ η+β+u/2 **before reserving saturation
  spares**. More precisely, a marked active has no
  inactive unit partner, so both of its slots are unused
  and each pays half. Each marked E-site inserts before
  a first or after a last cut endpoint, by its exposure
  and the unit crossings. It blocks the corresponding
  slot by HDC §2 (now visible by its marking disk), and
  forces the associated arm strictly below d by HDC §4's
  positive-combination argument. Such a mark needs the
  active slot owner as an extreme, precluding also marking
  that owner since it would be tight to two I pins or
  intermediate and extreme at the same pin. Uniqueness
  per side follows from the radial unit step lying strictly
  within the marking d-disk, which follows by convexity
  on the diameter segment, not from any tilt rule for
  opposite singles. A reciprocal pair crosses every cut
  and diameter by its enclosing d-lens; HDC §4's nesting
  allows one per placement, forcing two arm losses at an
  end or two missing turn corners at a simultaneous step.
  At an end with m≤2 ordinary marks, η thus provides ≥m
  units, or two if there is a reciprocal there. This pays
  m/2 plus the possible reciprocal, the remaining m/2
  coming from distinct unused slots. At simultaneous
  steps β alone suffices. These transfers use no
  opposite-junction exclusion.

Crucially, no slot of a saturated strip enters the last
debit. All four arms are present so neither active endpoint
can be marked, no ordinary mark can insert at that end,
and there is no reciprocal in the strip. By §1 at least
two of its four slots are unused. Even at two adjacent
saturations the two slots out of the same active center
toward the two strips are **different**, as they point to
different cut sites on its two sides. Thus the exact bound is

    m_A+m_E+r ≤ η+β+(u−2τ)/2.

This holds also across the cyclic seam. Summing the three
pair counts yields μ(d)≤c+f+a+e+2i. Together with (1)
this is μ(1)+μ(d)≤2n−ℓ, as claimed.

No finite verification, priority claim, or inference about
other diameter graphs is needed for this argument.
