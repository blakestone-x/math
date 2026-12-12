# A five-vertex diameter path and three unsupported sites

**Theorem.** In the exactly-nine-distance nineteen-point counterexample
setting of Erdős–Pach #132, suppose nine vertices are on the strict hull,
eight are centers and there are fourteen spokes. At most two of the ten
other sites can be unsupported. This excludes only the three-unsupported
row at fourteen spokes.

The new geometric obstruction uses a path of four diameters. When its
three internal vertices each attain their minimum at their own double
contact, one third-step mark and one extra minimum side already give
eight distinct lengths below the second length.

## Setup

Normalize the second-largest length to one. Write D for the diameter,
m for the minimum, H for the cyclic hull 0 through 8, C for the centers
0 through 7 and T=8. A mark is a unit hull pair; a spoke is a unit
pair between H and another site. The ten sites off H have only low
distances (below one) among themselves. Each of the seven low lengths
and one occurs at least twenty times. Hence there are at least six
marks; there are at most ten by the radial argument of
[1497](../n19-h9-eight-centers-six-marks-high-spoke-tail-1497/theorem.md).

Each site off H has at most two spokes. If three are unsupported
(the set Z), all seven others (the set Y) are at junctions between
successive positive short arcs of the intersection K of the closed
unit disks at C. The arcs follow center order; there is a unique
vacancy g among the eight consecutive pairs including 07. Every
vertex of C is active in the diameter graph G; write N for neighbor
sets, A for all active vertices, B for pivots (vertices with two
center partners), and X for pivots whose flank, the pair of center
partners, is occupied by a site of Y. Flanks are distinct consecutive
center pairs of length below one.

We use 1497's **seven retained** exclusion if X is empty. That
scan uses only the complete marks, seven junctions, missing flanks
and local charts independent of the number of supported sites,
not the assumption of fifteen spokes. Its 2,597 labels have no
ten-site perimeter call. Hence X is nonempty.

Use the bisector projection of
[1438](../n19-h9-five-second-pairs-eight-center-two-unsupported-excluded-1438/theorem.md).
At a pivot with flank length h, the two partner disks have nearest
point at distance

    w(h)=sqrt(D²−h²/4)−sqrt(1−h²/4).

The nearest point is unique and is the actual junction if occupied.
Thus m<w(1), i.e. D²−1>m²+sqrt(3)m. The checker verifies on every
diameter graph with pivots that there are three disjoint diameters
inducing just three edges, or four disjoint diameters inducing at
most seven. The respective bounds sec(π/6) and 1.143 from 1438
give

    D<1.155,    m<w(1)<.176,    D>1+.86m.

For the first alternative m<.176 follows already by substituting
D=1.155. No assumption on the activity of T is needed.

## Minimum edges touching the three unsupported sites

By [1434](../mixed-minimum-projection-vacant-junctions-1434/theorem.md),
minimum pairs from A to sites outside H form a matching, and each
site of Z has at most three minimum neighbors in **H union Y**,
including T even if it is inactive. The strict gap holds, D<1.2,
there is no triangle or four-cycle, and both open hull chains at
each diameter contain a center: neither a hull side nor a center
side is a diameter and T is the only noncenter. These are local
graph properties of 1438.

Call a site in Z saturated if it has three such neighbors. We
extend the angular proof of
[1491](../n19-h9-nine-centers-exactly-twelve-spokes-1491/theorem.md)
to allow an inactive T among these neighbors. We claim two
saturated sites cannot be at distance m.

Suppose Z₁,Z₂ form such a pair. At each end select the other end
and three external neighbors. The four rays are separated by at
least 60°. Type A has one neighbor in the active set, type B
none; these exhaust the cases by the matching. Call the rays
**ordinary** except for the ray to an active neighbor. Every
ordinary endpoint is at distance at most one from every active
vertex, since an inactive T has no diameter.

For each ordinary neighbor other than the other end of the pair,
assign a direction in its closed angular cell among the ordinary
rays at this end. The cell runs between the midpoints of the two
adjacent angular gaps. At Zᵢ, for a Y-neighbor supported by S,
use the direction of Zᵢ−S, of length at least 1−m>.824.
The ray maximizes dot product with that vector since the neighbor
is at distance one from S and all ordinary endpoints lie in its
disk. For **inactive T** instead use a fixed outward unit normal
u strictly exposing T among all nineteen sites. The ray to T
strictly maximizes dot product with u. No unit contact of T is
presumed.

**Type A.** At such an end choose a diameter partner P of the
active neighbor and put q=Zᵢ−P. We have
1≥|q|≥D−m>1−.14m>.96. Each of the three ordinary unit rays v
satisfies

    v·(−q)/|q| ≥ (|q|²+m²−1)/(2m|q|) > (−.14+m/2)/.96.

Thus all are within 100° of −q, and within 95° if m>.15.
Here sin(10°)≥1/6 and sin(5°)≥1/12 by concavity on [0°,30°].
Order them in this lifted interval. The middle ray is within
40° of −q (35° in the improved case), so its angular cell
lies within 70° of −q. It cannot belong to Y: the assigned
vector makes an acute angle with q by
.824²+.96²>1.155². Nor can it point to inactive T: then
u·q>−m by exposure, so the angle with q is below 110°
since .176/.96<sin(20°). Therefore the middle ray points
to the other end of the pair. Select just the direction of q
for the comparison between ends.

**Type B.** Measured from the ray to the other end, let the
other ray angles be θ₁<θ₂<θ₃ in (0°,360°). Select the three
cell directions assigned above. Their lifts satisfy

    θ₁/2 ≤ ν₁ ≤ (θ₁+θ₂)/2 ≤ ν₂ ≤ (θ₂+θ₃)/2 ≤ ν₃ ≤ (θ₃+360°)/2.

By 60° separation the ranges are [30°,210°], [90°,270°]
and [150°,330°], respectively.

**Comparison.** Two selected genuine vectors (those not replaced
by u) differ by at most D+m<1.331. Their lengths exceed .824,
so their angular distance is below 108° by
2·.824 sin(54°)=.824(1+sqrt(5))/2>1.331. If u occurs at Zᵢ,
then |T−Zᵢ|=m and the other end is at most 2m from T. Thus
for any genuine vector w from an active vertex to either end,
u·w>−2m. Its angle with u is below 120° since 2·.176/.824<1/2.
At the same end use −m instead, giving below 110°. For the
vector q of an opposite A end, the angle with u is below 110°
if m≤.15 and below 115° otherwise, since

    2·.15/.96 < sin(20°),        2·.176/.96 < sin(25°).

These sine bounds again follow by concavity.

If all pairwise angular distances are below a bound b≤120°,
the directions fit in one sector of width below b: lift around
one direction, giving span below 2b≤360°−b, and apply the
bound to the extreme lifts. Each B triple remains ordered in
such a sector. Indeed successive lift differences above are
at most 240° so cannot wrap to distance below 120°. They
are therefore below b, giving total span below 2b, hence
below b as well. The three lifts can only shift together.

* A–A: the two q directions differ by at least 100° since
  their reference rays are opposite, forcing vector difference
  above sqrt(2)·.96>1.331.
* B–A: take b=110° for m≤.15, b=115° otherwise. In B's
  reference the A direction is within 40° or 35° of zero
  modulo 360°, respectively. Any such lift is at least b from
  ν₃≥150° or from ν₁≤210°.
* B–B: take b=120°. In the first reference the second triple
  has lifts 180°+ν'ᵢ+360°k for one integer k. If k≥0 its
  last is at least 330°, at least 120° beyond ν₁. If k≤−1
  its first is at most 30°, at least 120° before ν₃.

This proves the claim. If b of the three sites are saturated,
at most 6+b external edges and 3−binom(b,2) internal edges
occur, so **at most ten minimum edges touch Z**, including
all edges between Z and inactive T.

## The remaining minimum budget

When T is inactive, it has at most two minimum neighbors in
A union Y. To see this, follow the middle-ray argument of 1438.
At most three fit in the inward open semicircle. At most one is
active: its ray makes angle above 150° with the ray to a diameter
partner by the strict gap. Two such active neighbors would force
partner rays over 120° apart with lengths above .96, impossible.
At most two neighbors can be in Y, since T in K and the seven
junctions are strictly convex together and such pairs must be
polygon sides by the normal argument of 1438. If all three
occur, the active neighbor U is extreme in angular order by
the 150° bound and 60° separations. Every support of the
middle Y-site must be a diameter partner of U. Indeed U is
not a support since their distance is at most 2m. For a support
not a partner all three ends would lie in its disk, so the
vector from the support toward T would lie between adjacent
angular midpoints inside the inward semicircle, impossible.
The middle site is a double, hence U is in X. But UT=m then
requires T to equal that occupied junction by uniqueness,
a contradiction.

Let M,L,R be the minimum edges inside A, between A and Y, and
inside Y respectively. Twenty minimum edges are necessary. The
preceding bounds give

    |M|+|L|+|R| ≥ 10 if T is active, 8 otherwise.

Use the local rules of 1438. M consists of hull sides joining
vertices with the same singleton diameter neighborhood (hinges).
Each support of a site used in L is a diameter partner of its
mixed endpoint by 1434 for leaves and the four-cycle obstruction
for nonleaves. Since all seven sites are doubles, L uses only
pivots in X, each with its own junction. Its flank h satisfies
w(h)=m. If any flank in X belongs to M then m≤w(m), forcing
every mixed pivot to have flank m since w increases strictly.

R uses only sides of Y. Each arc belongs to exactly one side's
boundary portion; only the side across g uses two arcs. A side
at m has both endpoint normals separated by less than 90°
since their difference in norm is at most D+m<sqrt(2).
The short turn follows the portion without an intervening
Y-site; otherwise such a site would subtend a minimum chord
at more than 90°. Forward chords in that tangent sector add
without shortening. Thus each constituent arc has chord at
most m.

Charge the arc of center i in either of the following cases,
requiring the side containing it to be absent from R.

* A diameter partner is not in B. Its only center partner is
  i. The projection toward it has both angular margins at
  least π/3−acos(D/2), by the first span test of 1438.
  The resulting chord exceeds w(1)>m independently of any
  mixed edge, by the explicit endpoint inequality of
  [1369](../n19-h9-three-second-pair-nine-center-one-unsupported-excluded-1369/theorem.md).
* i is in X and has a partner used by L. This is the second
  span test of 1438. If the first rule does not apply, all
  partners are pivots and give distinct arc ends. The mixed
  partner's flank is no longer than i's by monotonicity of w.
  As in 1438 the two outer diameters give a turn at i at least
  acos((D+1)/(2D)), and the two endpoint displacements together
  are at most 2(asin(1/2)−asin(1/(2D))). The difference exceeds
  2 asin(m/2) by that test. Its scalar hypotheses hold:
  D<1.19656, m<w(1), and D≤1+m here since L is nonempty.

These are full geometric arcs even at the vacancy. There is
no open-arc single to split any of them.

## Eight low lengths from a marked path

Suppose V₀,…,V₄ form a simple path of four diameter edges.
Suppose all three internal vertices Vᵢ have mixed minima to
their occupied flank junctions Xᵢ, and at least one third-step
pair V₀V₃ or V₁V₄ is marked. Finally suppose some Xᵢ has a
minimum neighbor W in Y sharing a supporting center with Xᵢ.

All three flanks have the same length h by w(h)=m. Write
β=2 asin(h/(2D)). The oriented diameter vectors turn by
π−β in absolute value and all turns have the same sign:
opposite successive turns would make two disjoint diameters
parallel, contradicting crossing. Thus the path lies on a
circle of radius ρ=D/(2 cos(β/2)), with constant signed
angular step of magnitude π−β. Since β<π/3, each third-step
chord equals D(2 cos β−1), so

    2 cos β=1+1/D,      h²=D(D−1).

At each internal vertex its flank midpoint is on its radius,
on the opposite side of the center. The nearer junction is
m inward along this radius. Thus about the circle center
the Xᵢ are the images of Vᵢ at common scale k=1−m/ρ>0.

Write a=VᵢW for the index in the last hypothesis. At the
shared support O take O as origin and Xᵢ=(1,0). The vectors
Vᵢ−Xᵢ and W−Xᵢ, divided by m, have respective coordinates

    (sqrt(1−h²/4), ±h/2),      (−m/2, ±sqrt(1−m²/4)).

The first follows from the bisector of the supporting pair,
the second from the unit chord. In particular

    a²/m² = 2 + m sqrt(1−h²/4) ± h sqrt(1−m²/4).

There are now the following eight lengths in increasing order:

    m < a < kh < sqrt(m²+kh²) < h < 2h cos β
      < kD < sqrt(m²+k) < 1.

After the first two, these are X₁X₃, V₁X₃, V₀V₂, V₀V₄,
X₁X₂ and V₀X₃. For the mixed lengths use the identity
|V−kU|²=m²+k|V−U|² for points of this circle centered
at the origin. V₀X₃ is below one because X₃ has precisely
the two supports V₂,V₄.

Here are explicit checks of the strict inequalities. With
e=D−1<.155, we have h<.424. Rationalizing w(h) gives

    e ≤ m ≤ e/sqrt(1−h²/4) < 1.025e < .159.

Indeed sqrt(D²−h²/4) lies between D sqrt(1−h²/4) and D.
Hence m/h<1.025 sqrt(e/D)<.377 and k≥1−2m/D>.72.
The two signs for a give m<a<1.62m<kh. The term kh is
strictly below sqrt(m²+kh²) since 0<k<1. The latter is
below h because m<h²/ρ=2e cos(β/2). Also

    h < 2h cos β=(D+1)sqrt(e/D)<.80,
    kD ≥ D−2m > 1−1.05e > .83.

Lastly 2D cos(β/2)>D+1 by squaring, since
3D²+D>(D+1)². Therefore kD²=D²−2Dm cos(β/2)<1, giving
kD<sqrt(m²+k). This proves the contradiction to only seven
low lengths.

## Exhaustion and exact replay

Run Python 3.10+ with assertions enabled:

    python3 -B verify.py | diff -u receipt.txt -
    python3 -B verify.py --ledger > ledger.txt

Generate increasing diameter lists with crossing disjoint
edges, all centers active, at most two center partners per
vertex and no intermediate diameter neighbor other than T.
Choose the vacancy with X nonempty. In center order label
the seven occupied junctions 9 through 15 starting at 01
or the next occupied pair. Try every hinge subset, every
allowed mixed subset with the prescribed junctions, and
every subset of sides of Y attaining the necessary total.
Apply the two arc charges above. The counts are:

| T | Graphs with pivots | Graph-gap choices | With M | Trials | Pass charges |
|---|---:|---:|---:|---:|---:|
| active | 147 | 1168 | 2785 | 46727 | 316 |
| inactive | 64 | 512 | 944 | 130154 | 110 |

For each survivor take all complete mark sets of sizes 6–10
under the two diagonal rules, radial rule and both vacancy
tests of 1497. The scan permits the single, armP, armQ,
wing and unrestricted four-junction flip certificates of
its seven-retained checker, with identical word, high-pair,
orientation and contact tests. These require no perimeter
bound and no additional supported sites. If inactive T has
two marks, its two contacts put it at g. The extra- tests
permit that real site also as a junction, requiring T absent
from the measured hull word. Its distances to Y and all
other centers outside its support pair are low. The charts
use no interiority assumption on such a site, only the
junction geometry and low distances.

Otherwise the checker seeks the marked path above with all
three inner vertices in L and a side in R at one of their
junctions sharing a support. The path argument is used only
with inactive T. It eliminates 862 marked minimum assignments.
All other assignments are covered by the indicated prior
charts. These are assignment counts, not distinct mark masks
or realizations. The optional ledger prints T status, G, g,
marks, M (edge fields read in pairs), L, R and the selected
test. For rank the witness is V₀…V₄ followed by the hull
label of Vᵢ and the Y-label of W. No earlier interval
certificate is recomputed.
