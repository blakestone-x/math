# Two disjoint paths after the last thirteen-spoke turn comparisons

**Theorem.** Assume the exactly-nine-distance nineteen-point
counterexample setting for Erdős–Pach #132, nine strict hull
vertices, eight centers, thirteen spokes and three unsupported
nonvertices. Then among the eight centers the diameter graph
must have **two path components**, with the following exact
center marks up to labelling. A mark is a unit pair after
normalizing the second length to one. Each list A or B below
gives successive vertices along a diameter path, indexed from
zero. The initial three vertices of A have the same orientation
as the initial three of B.

* **P44.** Two paths of order four. Marks A₀A₃, B₀B₃ and
  AᵢBⱼ for (i,j)=(0,3),(1,2),(2,0),(3,1). All four
  internal pivots have a minimum edge to their own
  double junction.
* **P35.** Paths A of order three and B of order five.
  Marks B₀B₃, B₁B₄ and AᵢBⱼ for
  (i,j)=(0,4),(1,0),(1,3),(2,1). The pivots B₁ and B₃,
  and at least one of A₁,B₂, have a minimum edge to
  their own double junction.

There is exactly one more mark, incident to the noncenter.
No center pair realizes the global minimum. These are
necessary conditions only, not claims of existence. The
fully supported row is outside this theorem.

## Local input and enumeration

By [1553](../n19-h9-eight-centers-thirteen-spokes-three-unsupported-one-noncenter-mark-1553/theorem.md)
the noncenter T=8 in cyclic hull 0,…,8 is inactive in
the diameter graph G, and has one mark. Use C=0,…,7
for the centers, N for diameter neighborhoods and U
for the complete set of 7–10 marks. The seven supported
nonvertices Y have six junctions and one single on the
intersection K of the center unit disks. Including T as
its genuine contact, I=Y union {T} has six junctions and
**two** singles. All mutual distances in I are low,
below one. The seven low lengths are in [1/128,1).

Here is the transfer of the screening in 1553 and
[1551](../n19-h9-eight-centers-thirteen-spokes-no-two-unsupported-1551/theorem.md)
to one mark. In particular we do not reuse the census at
zero or two marks.

1. At most ten minimum pairs touch the three unsupported
   sites. Thus for the minimum pairs M within C, L from
   C to I and R within I, |M|+|L|+|R|≥10. M uses at most
   two eligible hinges (hull sides between leaves with
   identical singleton partner sets); L is a matching
   and R uses only polygon sides. By the disk-perimeter
   argument of 1553, not all eight sides are minimum.
   This only uses eight contacts on K and the strict gap
   m<w(1)<.176 for minimum m and diameter D<1.155, where

       w(h)=sqrt(D²−h²/4)−sqrt(1−h²/4).

   Hence L is nonempty, giving D≤1+m. The direction packing
   of 1551 gives D<1.144. Paths of minimum edges need at
   least d=8 steps across a diameter, d−1 across a unit;
   take d=9 on diameter profile (2,3,3) with an occupied
   flank in M. With only one side missing, not every
   center can be mixed, by the middle of the polygon path.
2. A pivot is a vertex of degree two in the diameter
   forest G. Its flank, the pair of its partners, is a
   consecutive center pair of length h<1. Call the pivot
   occupied if its junction belongs to I. It then has
   w(h)≥m. Each mixed source (vertex used in L) has all
   supports of its target among its diameter partners;
   a mixed pivot has w(h)≤m and if occupied must use
   its unique junction. If an occupied flank belongs
   to M, every mixed pivot's flank belongs to M.
   These tests include T as a marked single exactly
   as in [1544](../n19-h9-eight-centers-thirteen-spokes-no-one-unsupported-1544/theorem.md).
3. Apply the three side bans of 1551. Two targets sharing
   support P cannot be joined in R if both are doubles
   or if one is a double and P is an occupied pivot.
   The two targets of a hinge in M cannot be joined in R
   if any mixed pivot has flank outside M. The local
   span tests require a loss (side outside R touching
   the arc) at an arc with no single if its center has
   a nonpivot partner, or if it is an occupied pivot with
   a mixed pivot partner. At an arc with one single,
   require a loss at an occupied pivot with two nonpivot
   partners or with a nonpivot and a mixed pivot partner.
   These local inequalities need D≤1+m, D<1.19656,
   the strict gap, the w comparisons, and one contact
   per center, so that no side crosses both vacancies.
   No span loss is imposed at two singles.
4. Use the exact Hinge, Opposite, Turn, Rank, eight-vertex
   path with all third and sixth steps marked (p8), armP,
   armQ and single tests of 1553. The p8 test still has
   six junctions in Y. Hinge, Opposite and Rank use the
   stated center pairs and actual junctions; Turn uses
   only the two adjacent-pivot paths. The other chart
   calls also require only their specific junctions.
   Additionally use the wing incidence of
   [1504](../n19-h9-eight-centers-fourteen-spokes-no-two-unsupported-1504/theorem.md):
   in cyclic order BPXFQR up to reversal, only BF,PQ,BX
   are diameters, only BQ,PF and optionally RP are marked,
   and FQ,QR,RV are occupied with V the following center
   outside the word. The printed word is BPFQXR followed
   by RV. All measured hull letters are centers. No
   numerical chart uses T as a measured center or a
   perimeter bound from a larger polygon.

For the middle test consider **each** single of I having
the unique marked support of T as its possible location.
If this site has two incident edges in R and a mixed
source i, then at least one of its two polygon neighbors
must have all supports in N(i). This is the 1504
middle-ray argument for three minima at an inactive
hull vertex: the ray to the active neighbor is extreme,
and a support of the middle ray that was not a diameter
partner of i would contain all three endpoints in its
unit disk. The angular-cell contradiction uses just
those rays, not the number of other singles or distances
from T to the centers being strictly below one.
Only reject if no possible location passes.

## Ordering angles by the third-step threshold

Write X for the sources using doubles in L. In the
calls below X is nonempty. Let aᵢ be the angle between
the two diameter rays at a pivot i, in (0,π/3). Its
flank length is 2D sin(aᵢ/2). All i in X have the same
angle τ by w(h)=m. An occupied pivot not in X has
aᵢ>τ, since equality would realize the minimum at
its junction and all minimum edges are included in L.
A mixed pivot outside X has aᵢ<τ, since equality
forces its nearest point, which is a double.

For adjacent pivots i,j the squared third-step chord
in D units is

    F(aᵢ,aⱼ)=3−2 cos aᵢ−2 cos aⱼ+2 cos(aᵢ+aⱼ).

As in 1553 this follows from same-sign turns by crossing;
F is symmetric and strictly decreasing in either variable.
Use a second node a* for each angle a: the solution b
of F(a,b)=1/D² in (0,π/3] when it exists, and
2π/3−a otherwise. This is strictly decreasing in a:
F(a,0)=1 and any missing solutions occur at the lower
end of the a interval. The fallback exceeds π/3.
For all angles in the open interval, the comparisons
between a* and b are exactly those between F(a,b)
and 1/D². Thus reversing an inequality while exchanging
plain and starred nodes is valid: by monotonicity
for comparisons of like nodes, by symmetry for unlike.

For each adjacent pair impose aᵢ*=aⱼ for a marked
third-step chord, aᵢ*<aⱼ otherwise. Indeed the third-step
pair cannot be a diameter in this forest. Together with
the comparisons to τ, close the inequalities transitively
and reject a strict cycle. In xtype, nodes in the first
half are plain, those in the second half starred; entries
1,2 mean weak and strict respectively, 0 no comparison.

## The last eight-vertex paths

After the above tests the scan verifies no edge in M
and exactly six marks within C. If G on C is a single
path V₀,…,V₇, those marks omit just one of the five
third-step and two sixth-step chords. Reverse the path
as needed to put that omission at the smaller possible
index. Write a₁,…,a₆ for the internal angles in order.

**Missing third step.** The scan gives the omission
V₁V₄, with V₁,V₄,V₆ in X. Therefore the angles are

    a,b,b,a,b,a.

Indeed positions 1,4,6 have common angle a and the
remaining angles b are forced equal by the marked
pairs and strict monotonicity. Take complex unit
edge directions E₀,…,E₆ of the path. Choosing reflection
and rotation as needed, Eⱼ=(−1)ʲ exp(i sⱼ) with sⱼ the
first j angles summed (s₀=0). The two sixth chords
are equal, so E₁+⋯+E₅ is perpendicular to E₀−E₆
by squaring the two norms. Rotate by −s₆/2. Then
E₀−E₆ is nonzero and purely imaginary since 0<s₆<2π.
The terms with indices 1,5 are conjugate in this frame,
as are those with indices 2,4. Thus E₃ must be real
in this frame: sin((b−a)/2)=0. This gives b=a,
making the omitted third-step chord marked as well,
a contradiction.

**Missing sixth step.** The omission is V₀V₆. The
angles alternate a,b and a<b: the two sixth-step
lengths are 2DK sin(a/2), 2DK sin(b/2) with
K=1+2 cos(a+b)>0 by 1553. If any even internal index
belongs to X, the scan checks that some odd pivot is
occupied. This contradicts a<b since every occupied
pivot has angle at least τ. Otherwise the scan gives
X={V₁,V₃,V₅}, V₇ mixed and the targets of V₅,V₇
joined in R. They share support V₆ and the former
is a double. The short-chord argument of 1551 only
needed its second support to be at distance no greater
from V₆ than V₅V₇. This holds since V₄V₆=2D sin(a/2)
is shorter than V₅V₇=2D sin(b/2), **even if the flank
of V₆ is vacant**. Indeed V₄V₇≤1 and that argument
gives V₅V₇<2.23m, hence

    m²+sqrt(3)m < D²−1 ≤ 2·V₄V₆·V₅V₇ < 2(2.23m)²,

impossible at m<.176.

## Replay and exact residual

Run Python 3.10+ with assertions enabled:

    python3 -B scan.py | diff -u receipt.txt -
    python3 -B scan.py --residual > residual.txt

Use 1553's graph and mark generation at q=1, with two
vacancies and two single centers, allowing repetition.
Each center must have a contact and the mark partner
of T needs another contact. I is indexed 9 to 16 in
boundary order. Choose all eligible hinge subsets,
compatible matchings and permitted side subsets meeting
the count. The 4,205,220 trials after side bans leave
90,938 after spans, 48,766 after paths against diameters
and all I contacts, and 62,038 assignments with full
mark sets after also checking paths for center marks.

| Test | Trials removed |
|---|---:|
| Hinge / Opposite | 25093 / 10549 |
| Turn / Rank | 7328 / 6458 |
| p8 | 782 |
| armP / armQ / single / wing | 4573 / 2547 / 12 / 52 |
| Middle / order | 2116 / 1834 |
| Missing third / sixth (occupied / end chord) | 34 / 86 / 6 |

For the rest the checker explicitly asserts the two
component orders, relative orientation, exact mark sets
and X conditions in the theorem. The residual contains
**244 P35 and 324 P44 assignments**, then a summary
line. The fields are q, G, marks, vacancies in I,
single centers, M, L, R, d, profile, the two ordered
paths and (for P35) X. Read each edge string in digit
pairs; a dash denotes the empty set. With --ledger the
other trials have test witnesses as in 1553.
