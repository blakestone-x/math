# The shorter sixth chord and a displaced leaf

**Theorem.** In the exactly-nine-distance nineteen-point
counterexample setting of Erdős–Pach #132 with nine strict
hull vertices, eight centers, thirteen spokes and one
unsupported nonvertex, the sole noncenter hull vertex must
be **inactive** in the diameter graph. This does not exclude
the inactive case.

## Minimum pairs

Normalize the second length to one. Use cyclic strict hull
H=0,…,8, centers C=0,…,7 and T=8, the vertex with no
unit contact (spoke) to a nonvertex. A unit hull pair is
a mark. There are at least seven marks. Suppose T active.
Let G be the diameter graph, N its neighborhoods, B the
pivots (vertices with two center partners). Each pivot's
pair of center partners is its flank.

By [1538](../n19-h9-eight-centers-weak-gap-at-most-three-junctions-1538/theorem.md)
the nine supported sites Y are five singles and four
occupied junctions. We have the strict gap, for minimum m
and diameter D,

    m < w(1),     w(h)=sqrt(D²−h²/4)−sqrt(1−h²/4).

Use [1504](../n19-h9-eight-centers-fourteen-spokes-no-two-unsupported-1504/theorem.md)
and [1508](../n19-h9-eight-centers-fourteen-spokes-all-supported-1508/theorem.md)
for the local strict-gap rules. Their diameter list
gives D<1.155, so m<.176 and D>1+(sqrt(3)/2)m. Thus
minimum paths require at least seven steps between
diameter partners and six between unit pairs. There is no
diameter triangle or four-cycle and each open hull chain
of a diameter contains a center. By
[1434](../mixed-minimum-projection-vacant-junctions-1434/theorem.md)
the unsupported site has at most three minimum neighbors.
For the remaining pairs at m write

* M inside H, necessarily eligible hinges (hull sides
  with identical singleton diameter neighborhoods);
* L from H to Y, a matching. Every support of a target
  is a diameter partner of the source, by the leaf
  projection and four-cycle tests of 1504. If a pivot
  has occupied flank, its only possible target is that
  junction, the unique nearest point of the two partner
  disks. Conversely a double target requires its pivot;
  the flank length h satisfies w(h)=m;
* R inside Y, necessarily sides of the exposed polygon
  in center-arc order.

Twenty minimum pairs require |M|+|L|+|R|≥17. By
[1537](../n19-h9-eight-centers-full-support-weak-gap-1537/theorem.md)'s
seven-mark count, which does not require full support,
at most one eligible hinge exists for active T. Thus
|L|≥7 and some center is matched. The nine Y-sides cannot
all be minimum edges: that center's target would be at
most four steps from a site it supports, giving at most
five steps across a unit. Similarly if |R|=8 and all
nine hull vertices are matched, the middle of the path
in Y has distance at most four from the target of its
own support. Therefore

    (|M|,|L|,|R|)=(1,8,8) or (1,9,7).

At least |L|−5≥3 mixed targets are doubles. In particular
there are at least three pivots. None of those targeted
doubles can have its support pair in M: otherwise w(m)=m,
forcing all these distinct flanks to have length m by
strict increase of w. There is only one such hull pair.

## Local losses and enumeration

Here is the precise transfer of the two span tests of
1504. Each center arc with q singles touches q+1 polygon
sides in Y (their corresponding boundary portions have
positive length on the arc). A side across a vacancy
touches both adjacent arcs. No side crosses two vacancies,
even here with four: the intervening arc would have no
contact, whereas every center must have one. For a
minimum side the short normal turn is below 90° by
D+m<sqrt(2), and each constituent chord is at most m
by the short-turn argument of 1504. Thus if every
touching side were minimum the span could not exceed
(q+1)·2 asin(m/2).

Call a partner loose if outside B; let P be the pivots
with occupied flanks. Require a side outside R touching
the arc at i in these two cases:

1. q=0 and either a loose partner, or i in P with a
   pivot partner used by L;
2. q=1 and i in P with either at least two loose
   partners or a loose center partner and a center
   pivot partner used by L.

These are the local span inequalities of 1504 and
[1438](../n19-h9-five-second-pairs-eight-center-two-unsupported-excluded-1438/theorem.md),
using the geometric endpoints even at vacant junctions.
Their scalar conditions D<1.19656, m<w(1) and D≤1+m
hold, the last by any mixed edge and a diameter partner.
The comparisons w(h)≥m at an occupied pivot and w(h)≤m
at a mixed pivot still apply. No restriction is imposed
for q≥2, and a missing side may serve both its arcs.

With Python 3.10+ and assertions enabled run

    python3 -B scan.py | diff -u receipt.txt -

The scan uses 1537's diameter generator (149 active-T
graphs), retaining an eligible hinge and at least three
pivots. Choose complete sets of seven to ten marks by
the radial and diagonal tests of 1504. For a vertex
having sole partner T, use only the necessary condition
that any marks there fit inside one consecutive center
pair, relaxing its vacancy. There are 34 graph-mark
masks.

For each permissible size of L, choose its sources and
the subset X of sources using doubles, with |L|−5≤|X|≤4.
Occupy their flanks and leave vacant the flanks of every
other matched pivot. Complete the four junctions and
five singles: each other source specifies a center partner
as a single support, and there is at most one extra site.
Use all single multisets and require each center represented.
Label Y from 9 through 17 with singles on each arc before
its outgoing junction. Try all injective mixed assignments
with the chosen sources and type, then all side subsets of
the required size. Test minimum paths in M union L union R
against all diameters, marks and spokes, then the span
conditions and the exclusion of targeted hinge flanks.

There are 15,380 mixed layouts and 145,656 trials with
side sets. The path tests leave 472, the two span steps
116 then 26, and the hinge test 24. The receipt gives G,
marks, vacancies, single centers, L, R and X. No interval
chart is used. The scan checks that after reflecting
i to 7−i modulo 9 if needed, every remaining trial has

    diameters  03 04 14 15 25 26 37 38
    marks      05 13 16 24 27 36 48
    hinge      78
    X meets    {0,1,2}.

## One alternating path

Read the labels counterclockwise. Use complex coordinates
and the eight-vertex diameter path

    (V₀,…,V₇)=(8,3,0,4,1,5,2,6).

Its five three-step chords are all one. For
eᵢ=(−1)ⁱ(Vᵢ₊₁−Vᵢ)/D, consecutive directions turn
counterclockwise through angles in (0,π/3). Indeed at
each intermediate vertex its preceding path neighbor
comes before its following neighbor in the counterclockwise
fan, and every two-step chord is low. The same signed
scalar takes both rays there to the e vectors.
As in [1531](../n19-h9-eight-centers-fourteen-spokes-alternating-path-subcases-1531/theorem.md),
the normalized squared three-step chord for turns u,v is

    3−2 cos u−2 cos v+2 cos(u+v),

symmetric and strictly decreasing in either variable on
this square. Hence the six turns are 2x,2y,2x,2y,2x,2y.
Write z=x+y and K=1+2 cos(2z)>0, since z<π/3. In these
coordinates take V₀=0 and e₀=1. Summing the three
two-step vectors, which rotate successively by 2z, gives

    V₆ = −2iD sin(x) exp(i(x+2z)) K,
    |V₇−V₁| = 2D sin(y) K.

The sixth-step pair 82 is low but 36 is a mark. Thus
x<y. Also K>1 since the two-step chord 34 has length
2D sin(y)<1.

The pivots 0,1,2 have flank length 2D sin(y) and the
pivots 4,5 have the strictly shorter length 2D sin(x).
Because X meets the first group, no member of the second
can belong to X. Consequently X, of size at least three,
is contained in {0,1,2,3}. If 3 is not in X then X
must be exactly {0,1,2}. The receipt shows this does
not occur: each displayed three-source X contains 4 or
5 after reflection. Hence 3 must be in X.

The flank at 3 is 07, not 08. Its chord equals the
flank at a targeted member of the first group, so the
angle at 3 across 07 is 2y. In the fan at 3 the rays
towards 7,8,0 occur in this order. The turn from 7 to
8 is thus 2d with d=y−x>0. Let W be the position of
vertex 7, distinct from V₇. Then

    W = D(1−exp(−2id)) = 2iD sin(d) exp(−id).

We show |V₆−W|<2D sin(y) K=1, contradicting the mark
27. For z≤π/5 one has K≥1+2 cos(2π/5)>3/2 and
K cos(z/2)>1. Thus

    K(sin y−sin x) = 2K cos(z/2) sin(d/2) > sin d,

and the triangle inequality suffices. For z>π/5 we have
π/2<2z+y<5π/6 because y>z/2 and x,y<π/6. Hence

    |V₆−W|²/(4D²)
      = K² sin²x + sin²d + 2K sin x sin d cos(2z+y)
      < K² sin²y,

using K²(sin²y−sin²x)=K² sin z sin d>sin²d. This
excludes the last trials.
