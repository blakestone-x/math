# Thirteen spokes at nine centers exclude three unsupported sites

**Theorem.** In the nineteen-point exactly-nine-distance counterexample
setting of Erdős–Pach #132, suppose all nine strict hull vertices have
spokes at the second-largest length and thirteen spokes occur. Exactly
three unsupported sites are impossible.

The key geometric step excludes adjacent unsupported sites each with
three external minimum neighbors. In particular, it permits one of
their neighbors to be a single rather than a junction.

## Setup

Normalize the second-largest length to one. Write H for the nine
strict hull vertices, D for the diameter, m for the minimum. A unit
pair on H is a mark, and one from H to a site outside H a spoke.
By [1482](../n19-h9-nine-centers-weak-gap-at-most-two-junctions-1482/theorem.md)
there are at least seven marks and
```
          D²−1 > m²+sqrt(3)m,        D > 1+.86m.
```
Suppose three sites outside H have no spokes. Write Y for the seven
others outside H. By the disk description of 1482 and the spoke count,
six of Y occupy junctions of consecutive arcs of the unit disks
centered at H, each supported by precisely the two indicated centers.
One single occupies an open arc and has one support. The seven sites
form a strictly convex polygon in boundary order. Every member of H
is a center, and every distance touching a site outside H is at most
one.

Use the local geometry of
[1489](../n19-h9-nine-centers-thirteen-spokes-exactly-three-unsupported-1489/theorem.md)
independently of its two-unsupported-site count. The diameter graph G
on H has degrees one or two, disjoint edges crossing, no triangle or
four-cycle, and no diameter side. A pivot (degree two) has two
consecutive partners whose pair is its flank, of length below one.
Write X for the pivots with occupied flank junctions. The two cyclic
graphs of three isolated three-vertex paths admit at most six marks
and are excluded. Thus there is at most one isolated three-vertex
path. The sparse-four bounds in 1489 give
```
               D<1.143,       m<.163,       D/m>7.
```
In particular the strict-gap hypotheses of
[1434](../mixed-minimum-projection-vacant-junctions-1434/theorem.md)
hold, since both open hull chains of each diameter contain centers.
Minimum pairs between H and sites outside H form a matching, including
pairs to unsupported sites. Each unsupported site has at most three
minimum neighbors in H union Y; call these its external neighbors.

## The minimum ledger on H union Y

Let M, L and R be the minimum pairs within H, from H to Y, and
within Y, respectively. Write E for their union. We prove
```
                             |E| ≤ 9.
```
Use the verifier below to test every case with |E|≥10. Here are
all the restrictions used, with their scope.

* M consists only of hinges (leaf pairs of isolated three-vertex
  diameter paths). R uses only sides of Y. For iW in L, i in H,
  all supports of W are diameter partners of i. Call i matched.
  A matched pivot in X uses its own junction. If a hinge in M is
  occupied then all matched pivots must use occupied minimum hinges.
  These are the local rules of 1489, using monotonicity of the
  nearest distance to the two partner disks as the flank grows.
* Remove from consideration for R a pair of junctions used by L
  sharing a center. For each center i with no single on its arc,
  the whole arc lies on one side's portion of the boundary. Remove
  that side if i has a leaf partner, or if i is in X with a matched
  diameter partner also in X. These are exactly the side losses in
  1489. The arc argument there uses no single on this arc, but
  permits singles elsewhere and vacancies at arc ends.
* Check shortest paths in E: a diameter needs at least eight
  steps and a spoke at least seven. Finally the two incompatible
  features of 1489 are still incompatible here:
  (i) two matched pivots are adjacent in G, and
  (ii) some matched pivot V in X has both flank endpoints matched
  with their two mates in Y joined in R. Indeed the turn bound in
  1489 then gives flank length h at V with h/m>17/7, whereas the
  three-step path across that flank gives h/m<17/7 by projection.
  Neither inequality uses a site count.

Generate diameter graphs on cyclic labels 0 through 8 in increasing
edge order, requiring degrees one or two and crossing of disjoint
edges. Take the least label under rotations and reversal, omitting
the two three-path graphs. Choose any three vacancies, **allowing
X empty**, and place the one single on each possible arc in turn.
Require all centers used. Number Y from 9 to 15 in order, placing
the single before the outgoing junction on its arc if present.
Try all hinge subsets M and all allowed matchings L, pruning when
|M|+|L| cannot reach three since |R|≤7. For R use every subset
of uncharged sides with |R|≥10−|M|−|L|.

The 924 graph-vacancy choices give 5,040 layouts including M,
then 76 trials with L,R. Of these 32 pass the path test, and all
32 exhibit both incompatible features. This proves the stated
bound on |E|.

## No adjacent pair of externally saturated sites

Call an unsupported site saturated if it has three external neighbors.
Suppose two saturated unsupported sites Z and Z' are at distance m.
At each end use just the three external neighbors and the other end
of ZZ'. The four rays to them have pairwise angular separation at
least 60° because all four distances from that end are m.

Each endpoint is of one of the following types, by the matching
property:
```
             A: one neighbor in H, two in Y;
             B: all three neighbors in Y.
```
We choose vectors at each endpoint. Below, directions at an endpoint
are measured from the ray to the other endpoint, with positive
counterclockwise angles. First describe the choices at Z; use the
same rule at Z' with the reference direction reversed.

For the angular cell comparison use only rays with endpoints
outside H: the two Y-neighbors and Z' in type A, and all four
rays in type B. For any such Y-neighbor W, choose one supporting
center S. Then v=Z−S has length at least 1−m>.837, and its
direction lies in the closed angular cell of ZW among these
non-hull rays, bounded by midpoints of the adjacent angular gaps.
Indeed W is at distance one from S and every other non-hull ray
end is in S's unit disk. Expanding squared distances, the unit
direction of ZW maximizes dot product with v among these rays,
giving the cell claim even at ties. No such disk bound is
assumed for the type A hull neighbor.

### Type A

Use the argument of
[1466](../n19-h9-nine-centers-fourteen-spokes-no-three-unsupported-1466/theorem.md)
with just one adjacent unsupported site. Let P be a diameter
partner of the hull neighbor, q=Z−P. Choose **only q** as the
vector at Z. Then 1≥|q|≥D−m>1−.14m>.96.

The rays to the two Y-neighbors and to Z' all lie within 100°
of −q: for each unit ray u the inequality |q+mu|≤1 yields
```
     u·(−q)/|q| ≥ (|q|²+m²−1)/(2m|q|) > −.14/.96 > −1/6.
```
Here sin(10°)>1/6 follows by tripling. Order the three rays in
this lifted interval of width 200°. Their successive gaps are
at least 60°, putting the middle ray within 40° of −q and the
two adjacent midpoints within 70° of −q. The middle ray cannot
point to a Y-neighbor W: among these three non-hull rays,
v=Z−S must lie between the adjacent midpoints, yet v makes an
acute angle with q since |v−q|≤D and .837²+.96²>D².
Thus ZZ' is the middle ray, so q has direction in [140°,220°]
relative to ZZ'.

### Type B

Choose the three vectors v described above, one for each Y-neighbor.
Write 0,θ₁,θ₂,θ₃ for the four ray directions in increasing order
starting with ZZ'. Consecutive gaps, including the final gap to
360°, are at least 60°. If ν₁,ν₂,ν₃ denote the vector directions
in the respective angular cells, take the lifts
```
       θ₁/2 ≤ ν₁ ≤ (θ₁+θ₂)/2 ≤ ν₂ ≤ (θ₂+θ₃)/2 ≤ ν₃ ≤ (θ₃+360°)/2.
```
Consequently
```
        30° ≤ ν₁ ≤ 210°,     90° ≤ ν₂ ≤ 270°,     150° ≤ ν₃ ≤ 330°.
```

### Comparing both ends, including wraparound

Every two chosen vectors at either or opposite ends differ by at
most D+m<1.306, since their defining centers are in H. All lengths
exceed .837, so the smaller angular distance between any two is
below 108°: at separation at least 108° their difference would have
norm at least
```
             2·.837 sin(54°)=.837(1+sqrt(5))/2 > 1.306.
```
Thus all chosen directions fit into one sector of width below
108°. Indeed lift about any chosen direction; the span is then
below 216°, and a span from 108° to 216° cannot have its endpoints
at smaller angular distance below 108°.

For a B triple the lifts above preserve their order **in this
common sector**. In fact each of ν₂−ν₁ and ν₃−ν₂ is at most
240°, so neither can use a wraparound to have angular distance
below 108°. They are each below 108°; now ν₃−ν₁<216° and hence
also below 108°. Thus the entire triple can only shift together
by a multiple of 360° when placed in the common sector.

* For A–A the two vectors have separation at least 100° since
  the reference directions are opposite. But their lengths
  exceed .96, so their difference exceeds sqrt(2)·.96>1.306.
* For B–A use the B lifts above as the common reference. The A
  vector has direction in [−40°,40°] modulo 360°. A lift at
  most 40° differs from ν₃ by at least 110°; one at least 320°
  differs from ν₁ by at least 110°. These exhaust the lifts and
  neither fits in the sector.
* For B–B place the first triple as above. The second must be
  lifted as 180°+ν'ᵢ+360°k with one integer k. If k≥0 its last
  direction exceeds or equals 330°, at least 120° past ν₁.
  If k≤−1 its first direction is at most 30°, at least 120°
  before ν₃. Again the sector is too narrow.

This proves that two saturated unsupported sites cannot be at
minimum distance. In particular the proof of type B did not
require both supports at any Y-site.

## Finishing the count

At least twenty minimum pairs are needed. Since |E|≤9, at least
eleven touch the three unsupported sites. At most nine are
external, so the internal minimum graph on the three is a path
or a triangle. For a path all three must be saturated; for a
triangle at least two must be saturated. In either case there is
a minimum pair of saturated sites, a contradiction.

Use Python 3.10+ with assertions enabled:
```sh
python3 -B ledger.py | diff -u receipt.txt -
python3 -B ledger.py --ledger > details.txt
```
The optional witness rows give G, M (read in pairs), the ordered
support labels (2i for a single at i, 2i+1 for the junction after
i), L, R, an adjacent pair of matched pivots, and V. Only the
finite ledger for |E|≥10 needs computation.
