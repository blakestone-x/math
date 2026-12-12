# Three marks and an eight-hull matching force full support and special gaps

**Theorem.** In a nineteen-point exactly-nine-distance counterexample
to Erdős–Pach #132 let the eight strict hull vertices H all be
diameter-active. Assume exactly three pairs in H have the second
length and the diameters form a matching. Normalize the second
length to 1; call those three pairs marks. A unit pair from H to
the eleven other sites I is a spoke.

All eleven sites in I must have spokes. The eight hull vertices
are numbered 0 through 7 cyclically, so the diameters are
04,15,26,37. Consider the eight unit disks centered at H,
**including** any center with no spoke. Exactly two of the
eight consecutive-center junctions are unoccupied. The necessary
labels up to the gap normalizations below are:

| Centers with spokes | Missing junctions | Possible three marks |
|---:|---|---|
| 7 | 01,07 | any three of 03,05,14,47 |
| 8 | 07,34 | 03 05 14; 03 27 36; 05 14 47; 27 36 47 |

In the first row the vertex without spokes is 0. We do not
assert realizability, exclude these eight labels or address
a nonmatching diameter graph here.

## Using all eight disks

By [1376](../n19-h8-eighteen-spokes-excluded-1376/theorem.md)
there are seventeen spokes. Write D>1 for the diameter and m for
the minimum. All distances from I are at most 1 and all within I
are below 1. As in
[1375](../n19-h8-at-least-three-second-pairs-1375/theorem.md),
the intersection K of the unit disks at H contains the
noncollinear I. In particular D<2. Each of the eight centers P
contributes a positive arc: take the point on the ray toward its
diameter partner U at distance one from P. Every disk except
those of P and U contains both endpoints of PU, so contains this
point strictly. The U disk does too since D−1<1. Thus even a
center without a spoke has an open piece of its circle on the
boundary. The usual dot-product and normal argument of
[1355](../n19-h8-eight-active-nineteen-spoke-matching-1355/theorem.md)
gives short connected arcs in cyclic hull order. The centers
are all genuine hull vertices; disjoint diameters cross, giving
the stated opposite matching.

A supported site of I lies on an arc or at a junction and is a
strict vertex among the supported sites. By the local bound of
two spokes per I-site, if t sites are unsupported then 6+t
junctions are occupied and t≤2. In particular t=2 would give
eight occupied junctions. This is impossible by the matching
test in 1376: its forced mark or full quadrilateral uses only
a nonempty mark set, all eight junctions and the matching, not
the number of extra singles. There are three marks here. Each
is a step-three chord by the same diagonal-sum test: for 01 or
02 against 37 both diagonals would have to be diameters.

## Incidence and interval transfer

For t=1 there is a single missing junction, normalized to 07.
For t=0 rotate and reflect to make the two missing junctions
07 and one of 01,12,23,34. In each row we test all 56 triples
of step-three chords against the actual occupied junction set.
We use two local certificates from the
[nine-center test](../n19-h9-three-second-pair-fully-supported-nine-center-excluded-1367/theorem.md)
without relying on its global graph reduction.

* **Single.** The five-letter word ABPFQ is cyclic in one
  sense, and AB,BP,FQ are occupied junctions. Within the five
  letters only BF,PQ are diameters, and BQ is the only mark
  except possibly AF. The next pair denotes an occupied
  junction PT following P or FT preceding F in that sense,
  with T outside the word. These are the single-leg hypotheses
  of 1367, including its allowance for AF. The extra mark
  elsewhere cannot change any of the tested low lengths:
  each junction has just its two indicated supports.
* **Full.** The four corners B,P,F,Q are cyclic, with exactly
  BF,PQ diameters and BQ,PF marks. The four other centers
  S,C,E,T respectively precede B, follow P, precede F and
  follow Q. All eight are distinct. Junctions SB,BP,PC and
  at least two of EF,FQ,QT are occupied. The fifth letter
  names S or C with only low distances to the corners. The
  other-center hypotheses of the full-pair calculation use
  just this selected center, its own junction, and the stated
  occupancies. In particular an unoccupied FQ still denotes
  the geometric junction in the rotation formulas, and the
  verifier allows every chord in [0,2] from it to an actual
  opposite flanking junction. No assertion of an extra spoke
  or distance from an unoccupied point is used.

The unit arcs and their boundary order justify the same rotation
signs as in 1367. In both tests all seven low levels satisfy
the same factor-two bound since every length below D occurs
at least twenty times. For the perimeter test of 1367, take
the supported sites only. Their strict polygon has 11−t≥10
vertices and perimeter below π by diameter below one. The two
chains on the SB-to-BP and BP-to-PC arcs have disjoint sides
and every side is at least m. Thus the proof using M=57/200
and at least seven or eight remaining sides applies unchanged;
having one extra supported site only strengthens the count.
An unsupported point need not be a vertex of this polygon.

The script gives the first witness found, or records the triple
as a residual. Counts before the minimum-pair argument are:

| Gaps | Single | Full | Residual |
|---|---:|---:|---:|
| 07 | 50 | 6 | 0 |
| 01,07 | 44 | 8 | 4 |
| 07,12 | 30 | 8 | 18 |
| 07,23 | 44 | 8 | 4 |
| 07,34 | 50 | 2 | 4 |

This excludes t=1. Hence I has six junctions and five singles.
A center without spokes needs both adjacent junctions missing;
there can be at most one. If present, the first two-gap row
is forced. It remains to justify the restriction to opposite
gaps when every center has spokes.

## Two nonopposite gaps, with all eight centers used

We extend the [one-gap calculation](../n19-h8-eighteen-spoke-eight-center-full-support-excluded-1373/theorem.md)
by tracking each vacancy separately. Assume all eight arcs
have actual contacts. There are eleven inner sides or *slots*,
m<π/11<2/7. A minimum pair within H is consecutive by the
normal test, and its opposite side (joining the partners)
must have a missing junction by the bisector test in 1373.
There are therefore at most two hull minima. Mixed minima
must exist, since without them there are at most sixteen
inner minima by strict convexity and 60-degree separation.
So D≤1+m, and by the same normal test each inner minimum
uses one slot.

For a missing OC with partners A,B respectively, let X,Y be
the contacts on O,C immediately bracketing the vacant junction.
Such a slot exists even for adjacent vacancies: by hypothesis
the intervening arc has at least one actual contact. In
particular the two gap slots are distinct, and neither is
a slot within a single arc.

As in 1373 a mixed minimum is ordinary when its inner site
is on the closed arc of the hull vertex's partner. Otherwise
the short-side chain from the inner site to where the segment
enters K contains a junction and no intervening actual site.
It can pass only one missing junction: between any two such
junctions lies an actual site, also when the vacancies are
adjacent. Thus this minimum belongs to one gap OC and is
AY or BX. The two local angular comparisons in 1373 use
only this one gap, the actual bracketing X,Y, the matching
distances and m<2/7. In particular YE<m for AY=m and XE<m
for BX=m by that chain argument. Hence at most one of AY,BX
is a minimum, and if it is, XY>m. Charge each such nonordinary
minimum to its own lost gap slot.

There are at most two ordinary minima per hull vertex. If two,
the inner sites are consecutive on its partner's arc. The
equilateral exception in 1373 would force every ordinary
minimum to a single, at most five ordinary minima overall.
Even counting eleven inner, two nonordinary and two hull
minima this gives at most twenty. In fact each nonordinary
minimum already costs a gap slot, giving at most eighteen.
Thus each second ordinary minimum costs its own lost slot
within an arc; these charges are distinct from each other
and from the two gaps. This bounds the total **apart from
hull minima** by 11+8=19. Call a slot unused if it is longer
than m and was not charged by either rule. Each unused slot
decreases that upper bound by one.

## An unused slot for each hull minimum

Suppose the two gaps are not opposite. For every hull
minimum AB, the junction AB itself is then occupied,
since its opposite OC is missing. Hence h=OC>m by the
bisector test applied in reverse roles. We can assign to
each such AB a distinct endpoint A whose arc is intact
(both of its incident junctions occupied), exchanging
the names A,B and O,C if needed. Explicitly rotate to
missing 01 and k(k+1) for k=1,2,3. The opposite sides are
45 and (k+4)(k+5) modulo eight. For k=1,2,3 respectively
use the two endpoints (4,6), (4,6), (5,7), retaining only
the assignment for each actual hull minimum.

Ptolemy gives p=D²−1≤mh<m. On A's arc take the two
consecutive contacts bracketing the ray AO. The radial
point is interior to the arc by the disk argument above.
The two contacts span an angle at least 2t₀, where
```
          cos t₀=(D²+1−m²)/(2D),       t₀>asin(m/2)
```
by the intact-arc calculation in 1373. This loses a slot.
Unless charged by **two ordinary minima of O**, the slot
is unused and assigned to AB.

If charged, the two mixed rays at O straddle OA at equal
angles θ. Since OC is a hull side it cannot lie strictly
inside their wedge. But
```
 cos(angle COA) ≥ (p+h²)/(2Dh) ≥ (p+m²)/(2Dm) = cos θ.
```
Therefore AC=1 and p=mh as h>m. Ptolemy then forces
BO=1 too. One of the two inner neighbors of O lies
on OC at distance m from O. This deduction uses only
the one assigned intact arc.

For clarity, in coordinates O=(0,0), C=(h,0) the two
partners are A=((h+m)/2,l), B=((h−m)/2,l), with
l=sqrt(1−(h−m)²/4). The neighbor (m,0) is in B's
unit disk, so h≥2m. The occupied junction AB is at
height l−sqrt(1−m²/4), nonnegative since OC is a hull
side (the other intersection is above height one).
Thus h=2m. By the final strip estimate of 1373, every
C contact has x<m/2 and every O contact x>3m/2:
a C contact would have x<m, and if x≥m/2 it would
be closer than m to B, using the positive height
sqrt(1−(2m−x)²). The reflected argument applies to O.
Hence XY>m and neither AY nor BX is a minimum, by
comparison with BY or AX respectively. The gap slot
is unused; assign it to AB instead.

These assignments are distinct: the intact arcs were chosen
distinct, gap slots correspond to different opposite sides,
and no gap slot lies on an intact arc. Therefore hull
minima cannot raise the total above nineteen, the final
contradiction. This removes all nonopposite gaps with eight
centers and proves the table.

## Replay

Run Python 3 with assertions enabled:
```sh
python3 verify.py | diff -u receipt.txt -
```
This checks the local incidences and preliminary residuals.
Use the linked 1367 single and full interval replays for
the negative geometric tests. No interval result is inferred
from a label count.

