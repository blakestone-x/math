# Nine strict hull vertices exclude five diameter endpoints

**Theorem.** In the exactly-nine-distance nineteen-point
counterexample setting of Erdős–Pach #132, suppose there
are nine strict hull vertices. Exactly five sites incident
with diameter pairs are impossible.

We treat only this endpoint count. The diagrams here are
specified by cyclic order and distances, never by assuming
regularity or requiring a nonvertex contact at every active
site.

## What must be tested

Normalize the second-largest distance to one. Use D for
diameter, m for minimum and p=D²−1. Call a length below one
low. The seven low lengths have consecutive ratios through
one at most two and m≥1/128, by
[1319](../rich-planar-distance-sharp-gap-1319/theorem.md).
Hull letters run from 0 to 8 in cyclic order. Write G and M
for hull diameter and unit pairs. Pairs are given as two
digits; write P_i for the point at letter i, and in formulas
with lengths write |ij| for its distance to P_j.

Apply [1726](../n19-h9-five-endpoints-twenty-five-masks-1726/theorem.md).
In particular D<4/3: a star has already been removed.
Let S be its support slots, K the subset left by its weak
gap test, J the actual slots occupied by nonvertices with
two unit contacts, and t the unsupported nonvertex count.
Thus J is a subset of S, and
```
            t ≤ |J| + |M| − 10.
```
A nonvertex is within one of all sites and low to every
other diameter-inactive site. At a double its only two unit
contacts are its designated supports.

The 25 rows of 1726 satisfy |S|+|M|≥11. There are two
alternatives: in the weak gap J is contained in K, and
otherwise t≥1. We therefore take **all** J satisfying
```
    ( J ⊆ K and |J|+|M|≥10 )  or  |J|+|M|≥11.
```
This does not require t to be maximal or every possible slot
occupied. The script `cover.py` reruns the earlier enumeration,
reporting G,M and counts by chart per row. The 55 choices all
have t≤2; the kite choices have t≤1. The supported nonvertices
and the four inactive hull letters are individually exposed
in their set by the unit disks at their supports or their
inactive unit neighbors. Perimeter therefore gives
(14−t)m≤π, so m²<1/12 and for the kite m²<1/16.

## Conventions for the three charts

Write R for positive quarter-turn and put
```
 c(z)=sqrt(1−z²/4),
 T_z v=(1−z²/2)v + z c(z) Rv .
```
T_z is a rotation by signed angle 2 asin(z/2). Hull ray
orders from a hull letter agree with the cyclic order starting
just after it, inside an open semicircle. Thus signs in the
charts can be read off from the order. For a directed segment
from H to U of length f<1, the common unit intersection on
its left is
```
      (H+U)/2 + c(f) R((U−H)/f)
```
and on its right take the minus sign.

An operation used repeatedly takes hull letters l,r with
|lr|=D, a letter u with |lu|=1, |ru|=f low, and a letter v
at unit distance from both r,u. With the indicated sign ε,
```
 P_u = P_l + T_(εh) ((P_r−P_l)/D),  f²=(D−1)²+D h².
```
In particular 0≤h≤1. The indicated side of r→u determines
P_v. In each use we retain all distances from these new
letters to previously retained points as low except the
declared unit pairs or explicit exceptions below. This
classification follows from M,G, the nonvertex slots and
the inactive status of u,v. Unused letters are not imposed.

## Path chart: nine rows, fifteen choices

Here G=05 15 16 26. Orient the labels clockwise. When
58 is absent first replace i by 2−i modulo nine, also
reflecting J and renormalizing orientation. These two
rows are printed with suffix R. In every resulting row
```
   04 06 48 58 ∈ M,
   M ⊆ {04,06,25,27,36,37,38,47,48,58}.
```
Slots 5,6,7 in the code stand for 01,12,56 respectively.
If 25 is low, all three slots are occupied (mode 0).
Otherwise at least two are occupied; mode 5,6 or 7 omits
the corresponding slot and requires both others. At three
occupied slots omit 5. Mode 7 always has 27,36,37 and at
least one of 38,47 marked. These are checked implications,
not assumptions from the path alone.

Place P_1 at the origin, E=(1,0), and use x,y,z in [0,1]:
```
 q=T_(−x) E,   r=T_y E,   t'=T_(−z) q,
 P_5=D E,   P_6=D q,   P_0=D(E−r),   P_2=D(q−t').
```
Indeed 6 follows 5 at 1, 0 precedes 1 at 5, and 2 follows
1 at 6. The turn chords multiplied by D give the low lengths
|56|,|01|,|12|. By expanding |06|²=1,
```
 s=2xy(c(x)c(y)−xy/4),    D²=1/(1−s).
```
Here 0<s<7/16. Similarly |25|² is D² times one minus
the expression for s with y replaced by z. If 25 is marked
then z=y: reflection across the perpendicular bisector of
56 fixes 1 and interchanges 0,2 by their distances to 5,6
and their common side of the line. No such equality is
imposed in mode 0.

For a retained slot at flank distance f=Dw the common
unit contact is offset from its diameter pivot by
```
        p/(D c(w)+c(f))
```
along the bisector toward the flanks. This is the difference
of the two bisector heights; the other intersection would
be farther than one from the pivot. The directions for
01,12,56 are respectively
```
      −(c(y),y/2),   −(c(z)q−(z/2) Rq),   (c(x),−x/2).
```
Use all low pairs of this core. Extend with
(l,r,u,v)=(0,5,4,8) with ε positive and 8 to the right of
**4→5** (equivalently left of 5→4). This uses the order
4 before 5 at 0. In mode 7 extend further with (2,6,7,3),
ε negative and 3 left of 7→6, since 7 follows 6 at 2.
Check |78|,|34| as low; for |38|,|47| require only that
one interval include one.

## Wing chart: fifteen rows, 38 choices

Here G=05 15 26 and M is contained in
```
      {04,16,25,27,36,37,38,47,48,58}.
```
The core B,P,F,Q consists of letters 1,2,5,6 respectively,
except in mode 1 where it is 2,1,6,5. Orient the core
counterclockwise. Always BF=PQ=D and BQ=1.

* Modes 0 and 1: 25 or 16 respectively is low, so PF is low.
  Both nonvertex slots BP,FQ are retained.
* Modes 4,5,6: both 16 and 25 are marked. Mode 4 retains
  both slots; mode 5 retains only FQ, mode 6 only BP.
  In particular a single occupied slot suffices in the last
  two modes.

Write a=BP,b=FQ and u=p/(ab). By Ptolemy 0<u≤1 and in
the full case PF=1 we have u=1: F and Q are reflections
across the perpendicular bisector of BP by same-side
placement and exchanged distances. Thus the quadrilateral
is a cyclic isosceles trapezoid (the distinct F,Q give
the parallel base). We do not set u=1 in the low PF modes.

Use the angular coordinates from
[1678](../n19-h9-matching-single-leg-rank-1678/theorem.md),
only its four-corner identities. With Q=(0,0), B=(1,0),
```
 i=(a−ub)/2,    j=(b−ua)/2,
 P=(1−ai,a sqrt(1−i²)),   F=(bj,b sqrt(1−j²)).
```
A retained BP contact X is
```
       (1−cos δ,sin δ),     δ=asin(a/2)−asin(i).
```
These are the unit rays at B making angle acos(a/2)
with BP, selecting the difference from the BQ ray as
in 1678: the sum is in [120°,240°], violating QX<1.
Use the reflected expression about the vertical midpoint
line with a,b exchanged for a retained FQ contact Y.
This computation is independent of the other contact and
also holds at u=1. The stable evaluations use
```
   t=(a/2+i)/(c(a)+sqrt(1−i²)),   QX²=(ub)²(1+t²)/4,
   X=(QX²/2,(ub/2)(c(a)+at/2))
```
and the reflected analog. These follow by subtracting
the corresponding unit vectors as in 1678. Neither the
strict QX<FX comparison nor the matching hypothesis of
that paper is used.

Restore indices 1,2,5,6 for these points. Add 0 by turning
P_1−P_5 about 5 with chord parameter in [0,1], negative
except positive in mode 1. This uses |05|=|15|=D and
|01| low; 0 precedes 1 in increasing order at 5.
All remaining core pairs are low. Use the extension
(l,r,u,v)=(2,6,7,3) except in mode 4. Here ε is positive
and 3 left of 6→7, reversed in mode 1. Mode 4 instead uses
(0,5,4,8) with ε negative and 8 right of 5→4. The required
triples of marks are verified in the ledger.

## Kite chart: one row, two choices

No nonvertex slot is used. Here
```
          G=05 15 37,  M=04 16 25 26 27 36 38 47 48 58.
```
Orient clockwise, take a=|28|,b=|56|,d=|45|, all low.
```
    P_2=(0,0),   P_8=(a,0),    P_5=(a/2,c(a)),
    P_6=T_(−b) P_5,   P_4=P_8+T_d(P_5−P_8).
```
At 2 the letter 6 follows 5, while at 8 the letter 4
precedes 5. Place 3 at the right unit intersection of
6→8, and 7 at the right unit intersection of 2→4. Now
p=|37|²−1. For (i,j)=(4,0),(6,1), put z=|i5|,
v=(P_5−P_i)/z and f=(z²−p)/(2z). Then
```
        P_j=P_i+fv ± sqrt(1−f²) Rv
```
with minus for (4,0) and plus for (6,1), since 0 is to
the right of 4→5 while 1 is to the left of 6→5. This uses
|ij|=1 and |5j|=D. Test the 23 low pairs among the nine
letters.

For extra pruning, sort these squared intervals by upper
endpoint and greedily select disjoint ones. Eight are
impossible. Seven enclose the **whole** low palette,
one rank per interval. For any nonvertex its squared
distances to inactive letters 2,8 must lie in some ordered
pair r,t of these seven intervals, allowing repetition.
Enclose its coordinates by
```
       x=(r−t+a²)/(2a),       y=±sqrt(r−x²).
```
Allow a box only if the other hull distances can all be
low or, except at inactive 4,6, unit. If every surviving
box has squared diameter below the first interval's lower
end, each holds at most one nonvertex. At least ten boxes
are then necessary. Counting overlapping or duplicate
boxes separately only weakens the test.

## Arithmetic and replay

All squared low intervals are clipped to [1/16384,1].
The upper bound U for the first squared rank starts at
1/12 (kite: 1/16), lowered to the smallest low-interval
upper endpoint. The rounded-down implementation of 1/12
is safe since m²≤(π/12)²<.07. From rank i to i+1,
take the minimum of 4U, one, and all upper endpoints of
intervals starting strictly above U. Each such interval
has rank at least i+1, so the minimum is a valid upper
bound. After seven ranks reject if an interval starts above
the bound, or if multiplying it by four cannot reach one.

The interval arithmetic uses integer endpoints in units
of 2^(−34), widened products and directed shifts, reciprocal
enclosures for positive divisors and square-root rounding
corrected by integer squares. A square-root lower endpoint
may be clipped to zero. Clipping to component bounds for
unit vectors is used only on normalized directions.
Bisections are closed with shared endpoints. The path
parameters x,y,z and all turn chords run over [0,1],
and wing a,b and kite a,b,d over [1/128,1]; wing u
runs over [0,1] unless fixed above. Primary caps are
20,14,17 for path, wing, kite. At primary depth d≥6
(path) or d≥5 (wing) test the first extension to depth
d+2, with path mode 7's second extension to depth 14.
An extension reaching its cap only allows further primary
subdivision. Child extension intervals recompute their
variable slots; only the preceding fixed core is reused.
No primary box remains open.

Run with assertions, comparing concatenated output with
`replay.txt`:
```
python3 -B cover.py
for f in path kite wing; do
  g++ -std=c++20 -O3 "$f.cpp" -o "$f"
  "./$f"
done
```
The Python script defaults to the sibling 1726 directory;
an optional directory argument selects an identical copy
containing its `masks.py`. Earlier theorems are dependencies,
not reproved by these calculations.

