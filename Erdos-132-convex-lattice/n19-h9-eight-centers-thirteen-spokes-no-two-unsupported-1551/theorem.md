# A short chord under an occupied pivot

**Theorem.** In the exactly-nine-distance nineteen-point
counterexample setting of Erdős–Pach #132 with nine strict
hull vertices, eight centers and thirteen spokes, exactly
two unsupported nonvertices are impossible.

Suppose there are two. By
[1547](../n19-h9-eight-centers-thirteen-spokes-unsupported-inactive-noncenter-1547/theorem.md)
the sole noncenter T is inactive in the diameter graph G.
Use cyclic hull labels H=0,…,8, T=8, centers C=0,…,7,
neighborhoods N(i), diameter D and minimum m, in units
of the second length. As in 1547 we have 7–10 marks
(unit hull pairs), seven low lengths in [1/128,1), and

    m<w(1),    w(h)=sqrt(D²−h²/4)−sqrt(1−h²/4).

There are eight supported nonvertices Y, five junctions
and three singles in the intersection K of the center unit
disks. At most six minimum pairs touch the two unsupported
sites, including any pair between them, by the saturation
argument of 1547. Thus at least fourteen remain within H
union Y. This argument does not require T active: the cited
saturation proof in
[1502](../n19-h9-eight-centers-fourteen-spokes-no-three-unsupported-1502/theorem.md)
allows a globally extreme inactive T, even without marks.

## Counting contacts

Let q count marks at T. Use the boundary polygon I=Y for
q=0 and I=Y union {T} otherwise. T is in K and has only
low distances to Y. For q>0 its mark set is exactly its
support set on K, so it can be included as a genuine
contact as in
[1544](../n19-h9-eight-centers-thirteen-spokes-no-one-unsupported-1544/theorem.md).
In particular all mutual distances in I are low.
At q=0 the minimum degree of T within C union Y is
at most three by the inward open semicircle (rays are
separated by at least 60°).

Write M,L,R for minimum pairs within C, from C to I and
within I. Set E to their union. The necessary data are

| q | Sites of I | Junctions | Singles | Minimum edge count |
|---:|---:|---:|---:|---:|
| 0 | 8 | 5 | 3 | 11 |
| 1 | 9 | 5 | 4 | 14 |
| 2 | 9 | 6 | 3 | 14 |

Use the local rules in 1544; we detail the transfer
since that note forced a mark at T and this one does not.

* The same 65 inactive-T graphs are used. G on C is a
  union of paths. Its vertices of degree two are the
  pivots, with flank the consecutive pair of center
  partners, length h<1. M uses only eligible hinges
  (hull sides with equal singleton neighborhoods), at
  most two. L is a matching, every support of a target
  a diameter partner of the source. This is the leaf
  projection and four-cycle test, with the marked-T
  extension of
  [1508](../n19-h9-eight-centers-fourteen-spokes-all-supported-1508/theorem.md).
  R consists of polygon sides.
* At a pivot with a mixed edge (edge of L), w(h)≤m by
  the nearest point of its two partner disks. With its
  flank occupied in I, w(h)≥m. Thus a mixed pivot with
  occupied flank must use the unique junction there.
  If any occupied flank belongs to M then m≤w(m),
  forcing every mixed pivot's flank into M by strict
  increase of w.
* By the table L is nonempty. Hence m≥D−1 by comparison
  with a partner, as I lies in every center disk. The
  direction packing proof of 1544 on the 65 graphs
  gives D<1.144 and m<w(1)<.176. It uses only m≥D−1
  and the graph, not the spoke count. For minimum paths
  spanning diameters require at least d=8 steps; for units
  at least d−1. Raise d to nine on profile (2,3,3) if
  an occupied flank belongs to M, exactly as in 1544
  (then D<1.14 and m<1.01(D−1)).
* Not all polygon sides can belong to R: the cycle would
  put a target of a mixed edge within four steps of a
  site its source supports, giving at most five steps
  across a unit. Nor can just one side be absent if
  every center is mixed. A middle vertex of the polygon
  path would be within four steps of the target of
  its support.
* Apply both local span losses of 1544. A side of I
  touches the one or two arcs used by its intervening
  boundary portion (no intervening center lacks contacts).
  An arc with no single needs a side outside R touching
  it when its center has a nonpivot partner, or is an
  occupied pivot with a mixed pivot partner. An arc
  with one single at an occupied pivot needs such a loss
  with two nonpivot partners or a nonpivot partner and
  a mixed pivot partner. The same local arc endpoints
  and comparisons of w apply, with D≤1+m, D<1.19656
  and the strict gap. When marked, T counts on its
  actual arc or junction. At q=0 only Y is used.

## A forbidden side with just one double required

Suppose two targets X,Y₀ of mixed sources i,j share
a support P and X has another support A. Then Pi=Pj=Ai=D
and Aj≤1 since G has no four-cycle (all the letters
i,j,P,A are distinct). Thus P is itself a pivot. If
its flank ij is occupied in I, **XY₀ cannot equal m**,
even when Y₀ is a single.

Indeed write h=PA, r=ij. We have w(h)=m≤w(r), so
h≤r. With origin P, the unit radial projection i/D
satisfies

    D |X−i/D|² = m²−(D−1)² < m²/4,

using D>1+(sqrt(3)/2)m from the strict gap. The
same holds at j,Y₀. If XY₀=m it follows that

    r < (D+sqrt(D))m < 2.23m.

Since i and j have equal norm, subtraction gives

    m²+sqrt(3)m < D²−1 ≤ Ai²−Aj²
      = 2 A·(j−i) ≤ 2hr ≤ 2r².

This implies sqrt(3)<(2·2.23²−1)m, impossible at m<.176.

The scan bans two further sorts of sides:

* When both targets are doubles sharing P, the Share
  test of 1547 works even if P's flank is vacant. With
  second supports A,B the path A,i,P,j,B is simple and
  AB,Aj are not diameters since G is a forest.
* For a hinge ij in M whose ends are both mixed, their
  targets have the common support O, the sole partner
  of both. If the targets are joined in R the four
  points form the rhombus of 1508: the equal parallel
  chords of length m on the two circles about O of radii
  D and one have radial heights differing by m. Thus
  w(m)=m, forcing every mixed pivot's flank into M.
  Ban this side if any mixed pivot violates that condition.

## Unmarked insertion and final tests

If q=0 and |E|=11, T must supply three more minima to
C union Y. Apply the middle-ray test of
[1504](../n19-h9-eight-centers-fourteen-spokes-no-two-unsupported-1504/theorem.md).
The same eight Y sites in that test can be singles or
doubles. At most one m-neighbor is in C by the strict
cone and semicircle argument. At most two are in Y by
insertion in the strictly convex polygon of Y union {T}
and the side rule there. Thus T must join one center u
outside the mixed sources and outside the occupied pivots
(unique nearest junction), and both ends of a Y side
absent from R. In angular order at T the middle neighbor
is in Y, with all its supports in N(u). The argument of
1504 uses only those three rays and a support of that
middle site. Try every such choice and require the paths
after adding those three edges still meet the bounds.
No extra insertion restriction is imposed if |E|>11.

Finally use the two following tests:

1. The hinge and opposite charts with exactly the checked
   incidences of 1544: on five cyclic center letters UVQFP
   up to reversal, the only diameters are UQ,UF,VP and
   only marks UP,VF. The QF junction X has UX=QF=m,
   and a second junction occurs at UV or FP respectively.
   T, if used as a junction, is absent from the five
   letters. Both junctions are low to each other and
   all nonsupporting letters. All bounds of 1544 hold,
   including p=D²−1<.335 and
   p=m²+2m sqrt(1−m²/4)>2m≥1/64. No new chart is run.
2. The Turn test of 1547: adjacent mixed pivots using
   doubles with a marked third-step chord force every
   adjacent pair of mixed pivots to use doubles and
   have its third-step chord marked. Every pivot now
   has exactly two partners and both are centers.
   The angle comparison uses only these diameter paths
   and w at the mixed targets, including any marked T.

## Replay

With Python 3.10+ and assertions enabled run

    python3 -B scan.py | diff -u receipt.txt -

Optional arguments 0, 1 or 2 select the q values. Use
the graph and 7–10 mark enumeration of 1544: the
crossing, fan, diagonal and radial conditions and
consecutive-center condition at double-marked T. The
script checks that no graph with an eligible hinge
admits an unmarked-T assignment. Take all layouts in
the table with singles before the outgoing junction
in center order. Label I from 9, so T if marked has a
polygon index and is **not** an extra site. Its mark
partners must be the support set at some index and
have other contacts; no test depends on distinguishing
identically supported singles.

Choose all eligible hinge subsets, compatible matchings
and side sets meeting the counts, omitting the three
forbidden kinds of sides above. Apply span losses, then
paths for diameters and contacts in I, then also marks
within C and the unmarked insertion test when needed.

| q | Trials | After spans | Initial paths | Final assignments | Hinge | Opposite | Turn |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 0 | 6407488 | 127680 | 24032 | 16 | 0 | 0 | 16 |
| 1 | 5468850 | 328627 | 51704 | 31330 | 19236 | 12066 | 28 |
| 2 | 282894 | 3444 | 316 | 1756 | 1150 | 606 | 0 |

All 33,102 final assignments are excluded. With --ledger
the scan prints q, G, marks, vacancies in I, single
centers, M, L, R, d, test and its witness (UVQFP or
the two turn paths). Read edge strings in digit pairs;
a dash denotes the empty set.
