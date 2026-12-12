# Excluding the inner nine-cycle for four hull second-distance pairs

**Theorem.** No nineteen-point exactly-nine-distance counterexample to
Erdős–Pach #132 with six strict hull vertices has exactly four hull
pairs at the second-largest distance. This closes the residual case of
[the four-pair reduction](../n19-h6-four-hull-cycle-1216/theorem.md).
It does not by itself rule out five hull pairs.

## Contact accounting

Write H for the six strict hull vertices and I for the other thirteen
sites. Distinguish the two largest distances D>d of the whole set from
R, the diameter of I. Write B for the nine sites of I incident to its
diameter pairs. By the four-pair reduction:

* I is in strictly convex position;
* in the cyclic order on B the R-pairs are precisely the nine step-four
  chords, and the four sites of I outside B are smooth single contacts.

The latter four sites have exactly one d-neighbor each, in H.
By the [cyclic contact theorem](../n19-nine-h6-cyclic-spokes-1031/README.md),
all distances in I are below d, and every site of I lies in every
closed radius-d disk centered at H. In fact I determines all seven
distances below d: otherwise the odd equality case of Altman's theorem
([Amit–Claude v3, Theorem 9, p. 7](https://hexagonmath.org/pdf/2610.00534v3))
would make I a regular thirteen-gon, contrary to the
[ten-circle bound](../n19-nine-circle10-1022/theorem.md). Thus R is
the third-largest distance of the whole set. In particular for V in H
and C in I the alternatives are exactly |V-C|=d or |V-C|<=R.

For any U in H, at most two sites of B can lie on its radius-d circle.
Indeed all contact sites are on one arc shorter than a semicircle.
Given two of them A and E, every point P of the open short arc between
them has distance strictly less than R from **every** Z in I.
To see this, translate U to zero. The condition |P-Z|<=R on that
circle is
```
       Z · P >= (|Z|² + d² - R²)/2 > 0.
```
It defines a closed arc shorter than a semicircle since Z is nonzero.
It holds at A and E and is strict on the open short arc between them.
A third contact in B between A and E would have no R-neighbor.

The d-pairs consist of four within H, four from I outside B, and at
most 6 times 2 from B to H. Since d must occur at least twenty times,
all bounds are equalities. Each U in H has exactly two contacts A,E in B.
In particular, writing t for the number of unsupported sites of I and
j for the number of occupied junctions, we have
```
    20 = 4 + 13 - t + j,    j = 3 + t,    0 <= t <= 3.
```
We do not assume t=0.

## Every hull center projects onto a cycle vertex

Fix U and its contacts A,E in B. The whole closed circular cap beyond
the chord AE, on the side opposite U, except A and E, has distance
strictly less than R from every Z in I. This follows from the preceding
open-arc inequality: the cap is the convex hull of the closed short
arc, and a nontrivial convex combination of distinct points in a
closed radius-R disk is in its interior. Thus no other site of B
lies in the cap, including on the chord. All lie in the radius-d disk
about U, so every other member of B is on the same open side of AE
as U. This step also handles unsupported cycle vertices.

Consequently A,E are consecutive in the convex order on B. The step-four
description gives a unique C in B whose two R-neighbors are A,E:
for cyclic indices i,i+1 it is i+5 modulo nine.

Take coordinates
```
     C=(0,0),    A=(c,s),    E=(c,-s),    c,s>0,    c²+s²=R².
```
This is possible since |A-E|<=R and |C-A|=|C-E|=R. The center U is
on the perpendicular bisector of AE and on C's side of AE. Since
d>R, it follows that U=(-w,0), where
```
     w = sqrt(d²-s²)-c > 0,      d² = R² + 2cw + w².
```
For every X in B, |X-A| and |X-E| are at most R. Adding the squared
inequalities gives 2c X_x >= |X|². Thus conv(B) lies in x>=0 and
contains C, making C the unique closest point of conv(B) to U.
In particular the projection is a cycle vertex and its two R-neighbors
are precisely the two B-contacts of U. This conclusion applies to
every hull center and requires no regularity of the cycle.

## No hull pair can have length d

Let V be another hull center and retain the coordinates just chosen.

If |V-C|=d, then |V|=d and |V-A|,|V-E|<=d because A,E belong to I.
Adding the two squared inequalities gives 2c V_x >= R². Hence
```
     |V-U|² = d² + 2w V_x + w² > d².
```

Otherwise |V-C|<=R, that is |V|<=R. If |V-U|>=d then
```
     2w(V_x-c) >= R²-|V|² >= 0.
```
Therefore V_x>=c and |V_y|<=s. The perpendicular foot (c,V_y) is
on the segment AE. This foot is the nearest point of conv(B) to V,
since that polygon is contained in x<=c and contains the segment.
By the projection result for V, this foot must be a vertex of B.
Thus it is A or E. In either case C is one of its two R-neighbors
and hence a B-contact of V. That would give |V-C|=d, a contradiction.
So in this case |V-U|<d.

Neither case permits |V-U|=d. This contradicts the prescribed four
hull pairs, proving the theorem.

Run `python3 verify.py` for the finite incidence accounting, cyclic
indices, and polynomial identities. These checks are companions to
the analytic argument, not a proof-assistant formalization.
