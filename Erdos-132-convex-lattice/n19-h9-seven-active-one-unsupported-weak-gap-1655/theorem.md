# Midpoints and a single short exception

**Theorem.** In a nineteen-point exactly-nine-distance
counterexample to Erdős–Pach #132 suppose the strict hull
has nine vertices, exactly seven are diameter endpoints,
and each of those seven is a center (has a contact to a
nonvertex at the second-largest length, normalized to one).
If exactly one of the ten nonvertices is unsupported, then
the diameter D and minimum m satisfy
```
                  D²−1 ≤ m²+sqrt(3)m.
```
There are exactly seven unit hull pairs, four nonvertex
doubles, five singles and thirteen spokes. The diameter
paths have sizes 3+2+2 and the unique pivot flank junction
is vacant of nonvertices. This does not exclude this weak-gap
case, or address two unsupported sites.

## Counting minima

Use the notation and estimates of
[1653](../n19-h9-seven-active-four-directions-1653/theorem.md).
Write C for the seven centers (all diameter endpoints),
X,Y for the other hull vertices, Z for the unsupported
nonvertex, B for the other nine nonvertices and X,Y together.
Then XY=1. Six unit hull pairs force full support by 1653,
and only six or seven pairs are possible as recalled in
[1650](../n19-h9-seven-active-full-support-weak-gap-1650/theorem.md).
Thus there are seven, so at least thirteen spokes. If j
nonvertices each have two spokes, the count is 9+j.
By [1641](../n19-h9-seven-active-two-vacant-junctions-1641/theorem.md)
j≤5, and 1653 excludes j=5. Hence j=4 and five of the
supported sites are singles.

Assume for contradiction the strict gap
```
                  D²−1 > m²+sqrt(3)m.
```
Part 1 of 1653 gives D<8/7, so m<1/6. We recall the
minimum bounds used in 1653, **without** assuming all
pivot flanks occupied.

* B is strictly convex by supporting unit disks. A minimum
  inside B must be a side since its endpoint normals differ
  by at most D+m<sqrt(3), giving the shorter normal turn
  below 120°. Not all eleven sides can be minima, since the
  shorter polygonal chain by edge count joining X to Y has
  at most five edges. Write b≤10 for the number of minima
  inside B.
* Within C at most one minimum is possible, between the two
  leaves U,V of a three-vertex path U,P,V. No minimum joins
  C to X or Y. These are the exclusive-partner and strict
  cone estimates in
  [1646](../n19-h9-seven-active-at-least-six-marks-1646/theorem.md).
* The minima between C and B form a matching, of size r≤7;
  a leaf i with such a minimum has as its minimum neighbor
  Sᵢ a single supported by its unique diameter partner.
  At most three minima touch Z. As in 1653 these statements
  use [1434](../mixed-minimum-projection-vacant-junctions-1434/theorem.md),
  parts 2–3: the graph is a path forest, both open chains
  of every diameter contain centers by the degree bound
  and crossing, D<1.2 and the gap is strict. At most one
  of X,Y can be at minimum distance from Z.

At least twenty minima are required. If b=10, number B along
its path of minimum sides from 0 to 10. If r=7 the middle
site W at position 5 cannot be X or Y, since 5m<1. Thus
W has a unit support i in C. But Sᵢ is at most five
minimum edges away from W; this gives iW≤6m<1, impossible.

It follows there **must** be a minimum UV inside C, with
notation as above, and
```
               (r,b) = (6,10) or (7,9).
```
Only path sizes 3+2+2 and 4+3 qualify.

## The hinge and the turns

Recall from 1653 that for a pivot with partners at distance f,
the nearest possible distance to a site of B is bounded below by
```
          w(f)=sqrt(D²−f²/4)−sqrt(1−f²/4),
```
by projection onto the partners' lens axis. Here f<1.
If the flank junction is occupied by a nonvertex, w(f) is
attained there, so m≤w(f). If the pivot has a minimum
neighbor in B, m≥w(f), regardless of occupancy.

In sizes 3+2+2, D²<5/4 by 1653 and hence m<1/7, since
1/49+sqrt(3)/7>1/4. Also r≤6 since there are six leaves
but only five singles.

Consider sizes 4+3. At least one of the two pivots of the
four-vertex path has a minimum neighbor in B, since r≥6.
Its flank has length f>m (the only minimum in C is UV),
so m≥w(f)>w(m). In particular the flank UV is vacant of
nonvertices. The two distinct slots of X,Y are also vacant
and neither is a pivot flank, as proved in 1646 using only
the existence of actual spokes at C and the hull order.
This uses all three vacancies, so both four-vertex path
pivot flanks are occupied.

If both U,V have minimum neighbors S,T respectively in B,
then ST is a side of B with
```
                        m < ST < 2m.
```
Indeed S,T are distinct singles supported by P. The equal
parallel chord argument of 1650 uses only the strict gap,
UV=US=VT=m, PU=PV=D, PS=PT=1, and the supporting disk
and minimum properties here. Explicitly with
θ=asin(m/(2D)), η=asin(m/2), and β₀=angle UPS=angle VPT,
one has β₀<θ by the strict cone. The rays PS,PT must
both turn outward from PU,PV since their separation is at
least 2η>2θ. Thus ST=2 sin(θ+β₀)<4 sin η=2m.
The short cap at P cut off by ST allows no intervening site:
each half lies within distance less than m from its nearer
end by θ+β₀<2η, as in 1650. If ST=m, parallel equal
chords give US=w(m), contrary to m>w(m).

The other ten sides cannot all be minima: even allowing one
exception of length below 2m, the shorter chain by edge count
between X,Y would have length less than 6m<1. Therefore if
both U,V have minimum neighbors in B then b≤9 and r=7.
In particular for r=6 the sole center missing a minimum to B
is one of U,V. In **both** cases the two pivots of the
four-vertex path have minima to B. Since their junctions are
occupied their flanks have the same length f with w(f)=m.

We show m<1/7 in this partition too. Suppose m≥1/7, so
D>sqrt(5)/2. With g,h,γ as in 1653 set
```
          β=2 asin(f/(2D)),    β'=2 asin(m/(2D)).
```
The successive diameter turns give gaps β,β in the four-vertex
path and β' in the three-vertex path. The proof in 1653 that
these are gaps modulo π uses only crossing and incidence,
not equality of all turns. The first and third edges of the
longer path give 2β≥g. There is one gap between the two path
blocks not incident to XY, costing h, and two at XY costing
γ each. Hence
```
           2β+β'+2γ+h ≤ π,      β'≥m/D>1/8.
```
Use the rational angle estimates of 1653. If D≥25/22 then
g/2>.345, γ>.71 and h>.91, giving a total above
.69+.125+1.42+.91=3.145>22/7. Therefore D<25/22.
Since γ>.65 and h>.91,
```
      β < (22/7−.125−1.30−.91)/2 < .405,
      f ≤ Dβ < .47.
```
Consequently
```
      m=w(f) ≤ (D−1)/sqrt(1−f²/4) < (3/22)/.97 < 1/7,
```
a contradiction.

## The middle three sites

If r=7 then b=9, the path sizes are 4+3 and one nonminimum
side ST has length below 2m. Delete the other nonminimum
side. From the middle vertex of the resulting ten-edge path,
all vertices are now at distance below 6m. As before the
middle vertex cannot be X or Y and is at distance less
than 7m<1 from its own support, impossible.

If r=6 then b=10. At **each** position 4,5,6 on the
minimum path all sites are at distance at most 6m<1.
These three sites are not X or Y, and none has a support i
with Sᵢ present since 7m<1. Thus they are three singles
supported by the same sole missing center.

In 3+2+2 at least five leaves have minima in B. They use
up all five singles, with at most two supported by any
center, by the degree bound. In 4+3 the missing center
is a leaf U or V, so the three other leaves use three
distinct singles supported by centers **other than** that
leaf: no leaf is its diameter partner. This would require
at least six singles. Both alternatives are impossible.

This proves the weak gap. No pivot flank can now be occupied
since m≤w(f)<w(1) would give the strict gap. The two slots
of X,Y are vacant independently and distinct pivot flanks
are distinct, so there is at most one pivot. Only the sizes
3+2+2 remain, as claimed.
