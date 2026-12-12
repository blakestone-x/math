# Four second-length hull pairs allow at most one unsupported site

**Theorem.** In the nineteen-point exactly-nine-distance
counterexample setting for Erdős–Pach #132, suppose the eight
strict hull vertices H are all diameter-active and exactly four
pairs in H have the second length. At least **ten of the other
eleven sites** have hull contacts at this length.

By [1413](../n19-h8-four-second-pairs-seventeen-spokes-excluded-1413/theorem.md),
[1419](../n19-h8-four-second-pairs-three-unsupported-excluded-1419/theorem.md)
and [1423](../n19-h8-four-second-pairs-seven-center-two-unsupported-excluded-1423/theorem.md)
it suffices to exclude two unsupported sites with eight centers.
Normalize the second length to one and call its four hull pairs
marks and sixteen hull-to-other pairs spokes. Let D be the
diameter, m the minimum and Z,W the unsupported sites. The
supported nine sites J are strictly convex on the intersection
K of all eight unit disks at H, with seven occupied junctions,
one vacant junction g and two singles on open arcs. Arcs have
cyclic center order. All pairs touching J,Z,W have length at
most one; among those eleven all are below one (low). There
are just seven low lengths. We make no exclusion here of
fewer unsupported sites or more marks.

## Direction and matching bounds

For disjoint diameters let φ be the smaller line angle.
Orient to that angle and take the vector sum. Its length
2D cos(φ/2) is at most D+1 since it is also the sum, as
vectors, of two opposite sides and at most one can be a
diameter by crossing. It is at most two when there is no
diameter joining their endpoint sets.

Suppose first there is a diameter matching and no further
diameter edges. On the line circle of length π the four
directions are separated by at least 2 acos(1/D). Thus
D≤sec(π/8)<1.083. We claim m≤1/4.

For each of the six arcs with both junctions occupied, let P
be its center, A its diameter partner and Q the unit projection
from P toward A. Q is interior to the arc: the other centers
are within one of both P,A. For any J-site Y on this arc,
```
            D·QY² = AY²−(D−1)².
```
If m>1/4 then QY>.226. The two sites bracketing Q on
this arc therefore make a side longer than
.452 sqrt(1−.226²/4)>.449 by adding the two angular gaps
on a short unit arc. These six distinct sides and three
others longer than .25 violate per(J)<π, proving the claim.

Now use the **single-vacancy matching** witness ledger in
1413, not that paper's seventeen-spoke conclusion. Normalize
the gap to 07. Of the 70 four-mark sets (diameters
04,15,26,37), 64 have its Single witness and six have
its Full witness. The hull, marks and occupied junctions
are identical inputs. The only extra polygon-size use in
the Full calculation of
[1367](../n19-h9-three-second-pair-fully-supported-nine-center-excluded-1367/theorem.md)
was a sufficient test for m≤57/200 to append an interval
containing m². Here this inequality holds **throughout**
by m≤1/4, so every append remains valid despite only nine
supported sites. Single uses no such perimeter test. All
used distances have the same seven-low-length and factor-two
conditions. This excludes the matching.

## Nonmatching graphs and path thresholds

Label H cyclically from 0 to 7. Use the diameter graph
enumeration of 1419: all degrees one or two, disjoint edges
cross, there are seven nonmatching graphs up to dihedral
symmetry. As there, test every set of four marks with
two diameter diagonals required for a noncrossing disjoint
diameter and mark, at least one for two such marks. There
are no marks or diameters on hull sides, nor diameters at
cyclic step two. Each degree-two pivot has consecutive
partners making its flank. There are at least two distinct
flanks and hence an occupied one.

Each graph contains either three disjoint diameters inducing
no further diameter, or four disjoint diameters with at most
seven diameter edges total. In the former case D≤sec(π/6).
In the latter the four gaps on the line circle are each at
least 2 acos((D+1)/(2D)), with at least one at least
2 acos(1/D): at most three pairs of successive directions
can have additional diameters joining their endpoints.
At D=1.155 the first bound exceeds 2π/9 and the second π/3.
Hence in both cases D<1.155.

Use b(x)=2 asin(x/2) and the occupied flank bound
```
        m≤w(h)=sqrt(D²−h²/4)−sqrt(1−h²/4)
```
for flank length h. As in
[1409](../n19-h8-three-second-pairs-eight-center-one-unsupported-excluded-1409/theorem.md)
this is the nearest distance to the two partner disks, achieved
uniquely at the near junction. Even for a vacant flank the
geometric junction on K is this intersection (the other is
farther than one from the pivot), but m≤w(h) need not hold.
Any pivot with a mixed minimum (hull to non-hull) satisfies
w(h)≤m, and uses the flank junction when occupied. Thus
```
         m<w(1)<.176,       D²>1+sqrt(3)m+m².                (1)
```

In any subgraph of minimum pairs we require at least d
edges between diameter partners and at least d−1 between
spoke endpoints. Take d=7 by (1): D/w(1) decreases by
differentiation and 1.155/.176>6. If an occupied flank
has length m use d=8: then
```
    m≤w(m)≤(D−1)/sqrt(1−m²/4)<1.01(D−1),
```
by rationalization. At the upper bound D=1.155 this gives
D/m>7 and 1/m>6. These thresholds follow by triangle
inequality and are used also for disconnected subgraphs
(where absent paths impose no restriction).

## Minimum assignments

Use the cone, normal and unsupported-site tests in 1423.
Their inputs are (1), diameter partners, unit bounds and
the supported normal order, not full junction occupation.
Hull minima M are hinges (sides with identical singleton
diameter neighborhoods), at most two and themselves flanks.
There is at most one mixed minimum per hull vertex.
Minima within J are sides by D+m<sqrt(3). Each unsupported
site contributes at most three minimum pairs to J, at most
two if it has a hull minimum neighbor. Put k=|M|, r the
number of unmixed hull vertices, L the number of J-sides
longer than m, ε the number of Z,W having mixed minima.
Allow ZW as one more minimum. Thus
```
       20 ≤ k+(8−r)+(9−L)+(6−ε)+1,     r+L+ε ≤ k+4.       (2)
```
There is a mixed minimum, hence D≤1+m.

We detail the gap convention. The side crossing g, if at m,
traverses parts of two arcs of total length at most
2 asin((1+m)/2)−π/3, by the two-piece chord bound of
[1395](../n19-h8-three-second-pair-seven-center-excluded-1395/strict.md)
used in 1409 (normal turn at g at most π/3). Thus L≥1:
otherwise per(K)≤8b(m)+2 asin((1+m)/2)−π/3<2.46, against
the same difference-polygon lower bound as in 1409.
Moreover, **each piece** has chord at most m. Indeed
the angle between their forward chords is at most π/3
plus half their total arc length, less than π/2, so neither
can exceed the combined chord.

For mixed pivots with occupied flank the assigned site
is known. By monotonicity, if any hinge in M has occupied
flank then all mixed pivots have flanks in M, even if vacant.
For other mixed vertices assign distinct slots among the
two singles and Z,W. A single must be centered at a diameter
partner. Here are details including the vacancy.

* By the support test of 1409 a pivot of vacant flank may
  use only a single at either of its partners or an unsupported
  site. For a leaf A at diameter from P, the only alternative
  support besides P would be another diameter neighbor of P,
  not jointly with P because no side is a diameter.
  But for mixed AY=m the projection Q on PA satisfies
  QY<m/(2 sqrt(D)) by (3) of 1423. If Y were on that
  alternative arc, follow the short normal turn from Q
  to Y. It spans less than π/2 as D+m/2<sqrt(2).
  Since the two centers form a diameter (cyclic step at
  least three), there are at least three intervening
  junctions, at least two occupied. Even one is impossible
  by the chord monotonicity of 1423, since its distance
  to Y would be below m.
* Two leaves cannot share a slot. For distinct diameter
  partners the sharing test of 1419 forces those partners
  to form a diameter. Again their projections are less
  than m/sqrt(D) apart, with normals differing by less
  than sqrt(2). Two occupied intervening junctions give
  a shorter than minimum chord, as in 1423. A common
  diameter partner is already forbidden by the strict cone.
* There is at most one pivot with a vacant flank. It cannot
  share with a leaf: the sharing proof of 1419 applies to
  each choice of partners separately, including supported
  shared sites. Indeed its bounds only require the partners
  to be within one of the shared site, to have no common
  partner in the two neighborhoods, and (1). Thus the
  leaf's partner must be at D from both pivot partners.
  If that partner is the pivot itself it would have a
  third neighbor (a leaf at D cannot share by 2m<D);
  otherwise this gives a four-cycle.

## Losses including the vacant side

Use these span rules from 1423, writing O for pivots
whose **own** flank is occupied.

* An arc with no single is charged if the center has a
  leaf partner, or is in O and has a mixed pivot partner.
  Its span exceeds b(m).
* Also charge a center in O with at most one single if
  it has two leaf partners or a leaf and a mixed pivot
  partner. Its span exceeds 2b(m).

To verify the transfer, a leaf projection still has both
margins at least π/3−acos(D/2). A partner pivot's ray
still has the same geometric endpoint offset
asin(h/2)−asin(h/(2D)), since the endpoint need not be
an actual site to compute that offset. In rules 2 and 3
of 1423 the partner's ordinary status was used to bound
its flank by the current flank. A mixed partner, even
across a vacancy, has w(h)≤m; the current center in O
has w at least m, giving this comparison. Rule 4 uses
only m≤w at the center with two leaf partners. All
scalar estimates apply on the smaller domain (1).

A charged arc must have a lost J-side touching it.
Otherwise every piece on it has chord at most m, including
a possible piece of the side across g by the preceding
gap convention, contradicting its span. Distinct charges
need distinct losses **except** that the loss crossing g
may pay for both incident arcs. The checker allows this
overlap, checking the actual set of lost sides against
all charged arcs.

## Enumeration

For each graph try every gap, M, set of r≤k+3 unmixed
vertices, and pair of single centers with repetition.
Use the assignment tests above, calling the first unsupported
slot used Z. Number J from 8 through 16 in boundary order,
placing any singles before their center's outgoing occupied
junction (two on one arc are indexed in their actual order).
Try all loss subsets allowed by (2) and the arc charges.
Use the stated path thresholds on the graph of M, mixed
pairs and retained J-sides only; no paths through unassigned
unsupported-site incidences are required.

There are 110 surviving labeled assignments including
loss subsets, all on P2+P3+P3 (subscripts count vertices).
In every one **both hinges are at m, both pivots are mixed,
and both flank junctions are occupied**. Consequently with
```
                a=sqrt(1−m²/4),     D²=1+m²+2ma              (3)
```
we have m<1.01·.155<.157. Two small rank obstructions
finish the proof.

### 88 square assignments

At one P3 pivot P the arc endpoints U,V are occupied and
the two singles X,Y there are mixed to the leaves A,F
respectively. All three sides along U,X,Y,V have length m.
We may reverse the order and rename the leaves if needed.
Take P=0, X=(1,0), Y=(1−m²/2,ma), v=(a,m/2).
The quadrilateral X,Y,F,A is a rhombus (four equal edges,
with Y,A distinct intersections of the two radius-m circles
about X,F). Its parallel chords XY and AF have perpendicular
bisectors through P, so their displacement is normal to XY.
Since D>1, this gives A=X+mv and F=Y+mv. The occupied
flank junction is Q=mv by (3).
Now U=(1−m²/2,−ma), and V is one further turn b(m) beyond Y.
For the pairs XY, AY, AU, UY, FU, UV respectively, the
squared lengths divided by m² are
```
           1,  2,  2+2ma,  4−m²,  5−m²+2ma,  (3−m²)².
```
They strictly increase, all lengths below 3m. But QX and
QU have distinct squared lengths 1+m²−2ma and
1+m²−2ma+2m³a; both lengths are low (within J) and
at least 1−m>3m. This gives eight low lengths.

### 22 opposite assignments

At the isolated diameter AB the A arc is U,X,V and the
B arc has single Y between its two occupied endpoints.
All four sides along these arcs are at m, with BX=AY=m.
Take A=0, X=(1,0); by (3) and reflection B=X+mv with
v=(a,m/2). Name U,V so that
U=(1−m²/2,ma), V=(1−m²/2,−ma).
The lengths BX, BU, BV, UV have squared ratios to m²
```
                  1,  2,  2+2ma,  4−m².
```
These are four distinct low lengths at most 2m.

Let T be identity or reflection in AB. The three sites
on the B arc are B−TX, B−TU, B−TV. Indeed Y=B−TX by
the two choices in the triangle with sides 1,m,D, and
its neighbors are at the two signed turns b(m).
For identity, three cross-arc squared lengths are
```
 |U+V−B|²=(1−m²−ma)²+m⁴/4,
 |2X−B|²=1+m²−2ma,
 |2U−B|²=1+3m²−2ma.
```
They strictly increase. For reflection take the three
lengths |R+TR−B| with R=X,U,V. Projecting onto AB gives
(1−|R−B|²)/D, strictly decreasing. In either case the
three lengths are low since both ends belong to J,
and each exceeds .8: in the identity case use
2−m²−D>.8 by triangle inequality; in the reflection case
use (1−(2+2ma)m²)/D>.8. This would leave exactly
seven low lengths, with a jump from at most 2m to above
.8, a ratio greater than two, contrary to the
[adjacent factor-two bound](../n19-h7-four-pair-final-full-flanks-1318/theorem.md).

This proves the theorem. Use the linked matching ledger
and local certificates of 1413, and run with assertions enabled:
```sh
python3 verify.py | diff -u receipt.txt -
```
The output lists nonmatching component orders, diameter edges
and retained counts, followed by the two obstruction counts.
