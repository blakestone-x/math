# Twelve spokes require at least three unsupported sites and a marked noncenter

**Theorem.** In the exactly-nine-distance nineteen-point
counterexample setting of Erdős–Pach #132 with nine strict hull
vertices, eight centers and exactly twelve spokes, the sole
noncenter hull vertex has one or two marks and exactly three
or four nonvertices are unsupported.

By [1573](../n19-h9-eight-centers-inactive-noncenter-1573/theorem.md)
the noncenter T is inactive in the diameter graph G. Use
cyclic hull labels 0,…,8 with T=8, centers C=0,…,7 and
diameter neighborhoods N. Normalize the second length to
one. Write U for unit hull pairs (marks), q for their
number at T, and D,m for diameter and minimum. The remaining
unit pairs are the twelve spokes to nonvertices. There
are seven low lengths in [1/128,1), and at least eight
marks. By [1570](../n19-h9-eight-centers-weak-gap-one-junction-1570/theorem.md)
the gap is strict:

    m<w(1),     w(h)=sqrt(D²−h²/4)−sqrt(1−h²/4).

Write Y for the supported nonvertices, Z for the t unsupported
ones. In the intersection K of unit disks centered at C,
the sites of Y occupy 2+t junctions of consecutive arcs
and 8−2t open-arc positions (singles). The occupancy bound
in 1570 gives 1≤t≤4. T lies in K, has q=0,1 or 2, and
is low to every nonvertex.

## The minimum budget

Use the local rules of
[1544](../n19-h9-eight-centers-thirteen-spokes-no-one-unsupported-1544/theorem.md)
and [1551](../n19-h9-eight-centers-thirteen-spokes-no-two-unsupported-1551/theorem.md).
The 65 inactive-T graphs on C are path forests, all centers
active, with no diameter between consecutive centers.
The broad bounds D<1.155, m<.176 and D>1+.86m apply.
Each diameter has a center on either open hull chain.

A site of Z has at most three minimum neighbors outside Z.
Two attaining three cannot be minimum neighbors of one
another. This uses the saturation argument of
[1502](../n19-h9-eight-centers-fourteen-spokes-no-three-unsupported-1502/theorem.md)
with the inactive T allowed, using only the two sites
and their external neighbors, and at least one support
per neighboring Y site. With b sites attaining three,
the number of minimum pairs meeting Z is therefore at
most 2t+b+binom(t,2)−binom(b,2). Subtract from twenty
to obtain the required minimum pairs among the remaining
sites, **including T**:

| t | Y sites | Junctions | Singles | Required pairs |
|---:|---:|---:|---:|---:|
| 1 | 9 | 3 | 6 | 17 |
| 2 | 8 | 4 | 4 | 14 |
| 3 | 7 | 5 | 2 | 10 |
| 4 | 6 | 6 | 0 | 5 |

Within C the minimum pairs M are eligible hinges (hull
sides with identical singleton diameter neighborhoods),
at most two. Minimum pairs from C to Y form a matching;
every target support is a diameter partner of the source
by the leaf projection and four-cycle tests. All minimum
pairs of Y are polygon sides.

Generate the 65 graphs by disjoint-diameter crossing,
active centers, inactive T, at most two partners per
center. Generate complete sets U of size eight through
ten, with the radial and diagonal tests of 1573; for
q=2 require consecutive centers at T's two marks.
The initial scan counts 1,54,157 labels for q=0,1,2
respectively. The only unmarked-T graph retained is
a perfect matching (no other diameters). Every label
with any eligible hinge has q=2.

## Unmarked T

Suppose q=0. Then M is empty. At most three minimum
pairs connect T to C union Y by the open inward semicircle.
At most 8−2t join C to Y since each target is a single.

All eight centers have a leaf diameter partner.
At least 2t arcs have no singles. Each such arc forces
a missing minimum side in Y by the leaf-partner loss
of 1573. This uses no mixed minimum: the two neighboring
centers are each within one of both the arc center and
its partner, as diameters of the matching join opposite
centers. Each whole arc has an occupied endpoint because
every center has a spoke; a side can pay for at most
two. Thus at most 10−2t minimum pairs lie within Y.
The total is at most 21−4t, insufficient at t=2,3.
At t=4 all Y sites are junctions, so **each** boundary
portion between consecutive Y sites contains at least
one whole arc. Every center has a leaf partner, hence
there are no minimum sides at all. With no singles
and no hinges, the total is at most three from T,
strictly below five.
At t=1 equality requires eight minimum sides of the
nine-site polygon and six mixed edges. The direction
bound for four independent diameters in 1573 gives
D<1.083 and m<.100. A mixed target is connected in
the polygon path to a site supported by its source;
a unit would span at most nine minimum steps, impossible.

## Marked T and t at most two

Put I=Y union {T}. All distances within I are low.
As in 1551, T is a genuine boundary contact, with
its mark neighbors as supports. They must also have
contacts in Y. The minimum edges L between C and I
are still a matching with each target support among
the source's diameter partners, using global extremality
of T and the marked insertion argument of 1544. Minimum
pairs R in I are polygon sides. Thus |M|+|L|+|R| meets
the table, and L is nonempty. This gives D≤1+m from
a diameter partner and the center disks.

Use the direction packing of 1544 on the same 65 graphs
with D≤1+m. It gives D<1.144, and paths of minimum edges
must have at least d=8 steps across a diameter, d−1
across a unit. No full cycle of polygon sides is minimum:
a mixed target would be within five steps of a contact
of its source. With only one missing side and every
center mixed, a middle polygon site would be within
five steps of the mixed target of one of its supports,
again spanning a unit in at most six steps. Consequently
at t=1, when I has ten sites, M cannot be empty:
otherwise eight mixed edges and nine minimum sides
would be required. Thus q=2 there. The layouts to test
are as follows; junctions and singles now refer to I.

| t | q | Sites | Junctions | Singles |
|---:|---:|---:|---:|---:|
| 1 | 2 | 10 | 4 | 6 |
| 2 | 1 | 9 | 4 | 5 |
| 2 | 2 | 9 | 5 | 4 |

For clarity we list the exact local tests imported
from 1551, rather than its earlier census.

* A pivot is a degree-two center, its flank the pair
  of its partners of distance h. Call a pivot occupied
  if I includes that junction. Then w(h)≥m by the
  junction distance, whereas a mixed pivot has w(h)≤m
  from its two partner disks. A mixed occupied pivot
  must use that unique junction. If an occupied flank
  is in M, then m≤w(m), forcing every mixed pivot's
  flank into M by strict increase. In this case take
  d=9 when the path orders are 2,3,3: as in 1544,
  D<1.14 and m<1.01(D−1).
* Ban a minimum side between mixed targets sharing a
  support if both are doubles, or one is a double and
  the shared support is an occupied pivot. These are
  the Share and short-chord tests in 1551, using just
  the forest, w comparisons and D,m bounds. Also ban
  the side between targets of both ends of a minimum
  hinge if some mixed pivot's flank is outside M, by
  the hinge rhombus test there which forces w(m)=m.
* Each arc with `a` singles touches `a+1` polygon sides,
  counting a side crossing a vacancy on both arcs.
  No side crosses two vacancies, since each center
  supports a site. A minimum side has normal turn
  below 90° by D+m<sqrt(2), so its partial chords
  are at most m. If all sides touching the arc are
  minimum, its span is at most (a+1)·2 asin(m/2).
  Use the two span losses of 1544 with the same
  D<1.19656, D≤1+m, strict gap and w conditions.
  For a=0 require a missing side at a center with a
  leaf partner or an occupied pivot with a mixed
  pivot partner. For a=1 require one at an occupied
  pivot with two leaf partners or a leaf partner and
  a mixed pivot partner.

## Witnesses and replay

Apply these certificates in order.

1. Hinge and Opposite from 1544. On five cyclic center
   letters UVQFP up to reversal, require exactly diameters
   UQ,UF,VP and marks UP,VF. The QF junction X has
   UX=QF=m, and a second junction occurs at UV or FP
   respectively. Both junctions are mutually low and
   low to nonsupporting letters, including when one is T.
   As before D²−1=m²+2m sqrt(1−m²/4)>2m≥1/64
   and D²−1<.335. No new chart is required.
2. Turn from 1551. If adjacent mixed pivots both use
   doubles and have a marked third-step chord, every
   adjacent pair of mixed pivots must also use doubles
   with a marked third-step chord. This uses the
   projections on the common diameter, all pivots
   having two center partners, and the same comparison
   w(h)≤m.
3. Regular. Require an eight-vertex diameter path with
   all five third-step and both sixth-step chords marked.
   By [1553](../n19-h9-eight-centers-thirteen-spokes-three-unsupported-one-noncenter-mark-1553/theorem.md)
   the alternating turns are equal and these centers
   are eight of a regular nonagon of radius 1/sqrt(3).
   We do **not** assume as many doubles as in 1553.
   Index path vertices by 4i modulo 9 for i=0,…,7,
   allowing reflection. For every occupied junction of
   neighboring regular indices a,b take its inward
   intersection, which lies on ray 5(a+b) modulo 9
   (the midpoint ray reversed; the outward choice is
   outside a center disk as in 1553). Check that one
   such ray has its center present and that among these
   junctions at least two circular steps occur.
   The two center steps 1 and 2, the selected junction's
   distances to centers at steps 0 through 3 (each
   positive step has two possible centers), and two
   junction-pair steps give eight distinct low lengths
   by 1553's squared-distance intervals.

With Python 3.10+ and assertions enabled run

    python3 -B scan.py | diff -u receipt.txt -

Take every layout of I in the table, assigning labels
from 9 in center order with singles before the outgoing
junction. The hull label 8 for T is not an extra vertex
of the minimum graph. Choose all allowed hinge subsets,
mixed matchings and side sets meeting the budget and
side bans. Apply spans, then minimum paths for diameters
and contacts in I, then additionally for all center marks.
With --ledger each final assignment prints t,q,G,U,
vacancies in I, single centers, M,L,R,d,test and witness.
Read hull edge strings in digit pairs. The witness is
UVQFP, two pivot paths or the regular path with junction
rays and steps.

| t,q | Trials | After spans | Initial paths | Final | Hinge | Opposite | Turn | Regular |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 1,2 | 1432720 | 467444 | 16582 | 1212 | 722 | 490 | 0 | 0 |
| 2,1 | 3205664 | 292148 | 6076 | 296 | 0 | 0 | 52 | 244 |
| 2,2 | 2514990 | 156902 | 26184 | 12710 | 7423 | 5277 | 10 | 0 |

All final assignments fail. No claim is made about
the remaining cases with t=3 or 4 and q=1 or 2.
