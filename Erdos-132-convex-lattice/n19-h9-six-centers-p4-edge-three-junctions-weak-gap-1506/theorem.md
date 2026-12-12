# Both pivots must be vacant, with a weak diameter gap

**Theorem.** In the nineteen-point exactly-nine-distance counterexample
setting of Erdős–Pach #132, suppose nine strict hull vertices, six
second-length spoke centers inducing P₄ plus P₂ at the diameter, and
exactly three occupied junctions. With second length one, diameter D
and minimum m, necessarily
```
                  D²−1 ≤ m²+sqrt(3)m.                         (1)
```
Both center-pivot junctions are vacant. At most 408 of the 594
labels of [1503](../n19-h9-six-centers-p4-edge-three-junctions-noncenter-mark-1503/theorem.md)
remain. This is not a closure or a claim of realizability.

Use its notation: H the nine strict hull vertices, A the
diameter-active ones, Z=H−A, C the six centers with diameter
pairs 02,03,14,25 in cyclic center labels, X_i the junction for
centers i and i+1 modulo six. Every center is active. There are
three center marks, and the total number e of marked (unit) hull
pairs is seven or eight. Of the ten non-hull sites I at most e−7
lack a unit support.

## Strict-gap consequences

Suppose (1) fails. The four-direction argument of
[1441](../n19-h9-six-center-vacancy-path-perimeter-excluded-1441/theorem.md)
gives D<1.2 and xy≥D(D−1) for the two center flank lengths
x=23,y=50. Thus
```
             D>1+.86m,    m<.225,    D+m<sqrt(3).
```
The checker verifies on every input label that no diameter
triangle or four-cycle occurs, a center lies on each open chain of
every diameter, and at most one inactive vertex is unmarked.

Put Y equal to the supported I-sites, J=Y∪Z in convex order.
These sites are exposed by their supporting disks or globally.
All distances touching J are at most one. The local conclusions
of [1486](../n19-h9-six-centers-p4-edge-four-junctions-two-marks-1486/theorem.md)
and [1434](../mixed-minimum-projection-vacant-junctions-1434/theorem.md)
therefore give:

* minima inside A lie among hull sides with identical singleton
  diameter neighborhoods, called candidates below;
* minima from A to I∪Z form a matching. For I targets apply
  1434 part 2; for Z use the hull-neighbor test cited in 1486.
  The same strict 30° cone at an active vertex covers both
  kinds of targets. For a leaf going to Y the target is on
  the open arc of the leaf's sole partner;
* minima inside J are sides by the supporting normals of 1486:
  a diagonal would need two unmarked inactive ends. This only
  uses unit supports on Y, not the inclusion of every I-site.

Let r be the number of A vertices without a mixed minimum to I∪Z
and L the number of sides of J longer than m.

## Seven marks: no occupied pivot assumption

Here Y=I. Of the 478 labels the checker finds 222,176,80 with
respectively zero, one and two candidates. In each label they
are vertex-disjoint, each common partner lies in C and at least
one leaf in each pair has no inactive hull neighbor. With two
candidates there is at most one inactive vertex.

Let M denote the actual minimum pairs inside A. Counting at least
twenty minima gives
```
           L+r ≤ |M|−1.
```
Whenever both leaves of a pair in M have mixed targets, the two
targets are distinct, not both inactive by the adjacency check,
and form a side of J by the linked-pair strip argument of 1441.
We use its two local length consequences without the one-gap
exclusion of two inactive targets.

Suppose both center pivots (0 and 2) have mixed targets. Every
mixed target is in the unit disks at C, so
```
      m ≥ max(w(x),w(y)),   w(s)=sqrt(D²−s²/4)−sqrt(1−s²/4).
```
Indeed w is the distance of the pivot to the intersection of
the two flank disks. The strict gap means m<w(1). By continuity
and strict increase there is a number u in [max(x,y),1) with
```
        w(u)=m,       u≥sqrt(D(D−1))>2m
```
using .86(1+.86m)>4m for m<.225. This u need **not** be the
length of an occupied flank. Consequence 2 in 1441 needs only
the angle ω=asin(u/(2D)) with cos ω=(D²−1+m²)/(2Dm)
and u>2m. Thus every linked side just obtained is longer
than m. Distinct linked pairs give distinct sides by the mixed
matching, so L≥|M|−r, impossible.

If a center pivot misses then |M|=2, r=1 and L=0. The pivot
is not a candidate leaf; both pairs have mixed targets and at
least one pair has both targets in I, since |Z|≤1. By the
equal-chord consequence 1 in 1441 its linked side of length m
implies w(m)=m. The other pivot is mixed, so w of its flank
length is at most m, forcing that flank length to equal m.
This is impossible for an active minimum: one of its ends has
two center diameter partners. This eliminates e=7 under the
strict gap.

## Eight marks: a lower bound on the minimum

Here the checker verifies no candidates and a center support
at each vertex of Z. Thus all J-sites are on the boundary of
the intersection of center disks. If Y=I then even saturation
would yield at most nineteen minima. Let U be the unique
unsupported site and k its number of minimum neighbors in J.
We have
```
            20 ≤ |A|−r + |J|−L + k = 18−r−L+k.
```

In fact k≤3, and k≤2 if U has a minimum neighbor in A.
For clarity, 1434 part 3 extends to these J-neighbors because
every Z has a unit support in C; no limit on how many Z are
present is needed here. For each neighbor W in J take such a
support R and vector q_R=U−R of length at least 1−m>.775.
If there is an active neighbor, take also q_P=U−P for one of
its diameter partners P; |q_P|≥D−m>1−.14m>.96.
All the vectors lie in a single arc of width below 110° by
the cosine estimate of 1434: mutual distances are at most
D<1.2, giving pairwise cosines greater than −.2, and lifting
about any one of them excludes wraparound. Among the J rays
from U each q_R lies in its own ray's angular Voronoi cell
since W is farthest from R among the neighbors in J. Four
rays at least 60° apart would require two whole intervening
cells of widths at least 60°, impossible. With an active
neighbor the J rays lie within 100° of −q_P by their unit
bound to P, exactly as in 1434. For three such rays the
middle cell between angular midpoints lies within 70° of
−q_P by 60° separation. Its vector would make angle at
least 110° with q_P, again impossible.

Consequently r+L≤1. At most one active vertex fails to have
a mixed target in J: if U is used as a target then k≤2,
so r=0 and U is used only once. Of the disjoint diameters
14 and 25 at least one therefore has mixed targets in J at
both ends. The two targets can be joined around J by at
most |J|−1 sides of length m, avoiding the one possible
longer side. Since |J|≤12 this gives
```
       D≤(|J|+1)m≤13m,        m≥1/13.
```
Also m≥D−1 by distance to the disk at a diameter partner.
Thus we may use
```
         1.06<D<1.2,    max(1/13,D−1) ≤ m ≤ 50(D−1)/43.
```

## Aligned charts for the eight-mark rows

Up to the reflection i↦2−i the checker finds exactly the
following center mark sets:
```
        mode    marks       assignments
          0     04 13 15         28
          2     04 13 35         56
          3     04 15 35         24
          5     13 15 35          8
```
Use the circle conventions of
[1500](../n19-h9-six-centers-p4-edge-three-junctions-three-marks-1500/theorem.md):
E_1^+(A,B) is the left unit intersection; F^±(A,B) is the
left/right intersection at distances D,1 respectively from
A,B. Set dir(a)=(1−2a²,2a sqrt(1−a²)), with R the positive
quarter-turn. In all charts take
```
          P₀=(0,0),    P₂=(D,0),    P₃=D dir(a).
```
Here a=23/(2D) lies in [1/512,1/2]. In mode 0 take
P₅=P₂−D dir(−b), b=05/(2D) in [0,1/2]. In other modes
35 is marked, so P₅=F^+(P₂,P₃). In this formula the unit
direction 23 is (−a,sqrt(1−a²)), length 23 is x=2Da and
the projection onto that direction from P₂ is
x/2+(D²−1)/(2x). All signs follow from cyclic order.

* Modes 0 and 5: P₁=E_1^+(P₃,P₅). In mode 5 use the
  equilateral expression (P₃+P₅)/2+sqrt(3)R(P₅−P₃)/2.
  In mode 0 take P₄=F^−(P₁,P₀). In mode 5 use
  P₄=P₁+D(h,sqrt(1−h²)), h=2b−1 with b in [0,1],
  since P₄ is above 02 and P₁ below.
* Modes 2 and 3: P₄=(h,sqrt(1−h²)) with
  h=D/2+b/2, b in [0,1], h≤1. This covers 04=1,
  24≤1. Take P₁=F^−(P₄,P₃) in mode 2 and
  P₁=F^+(P₄,P₅) in mode 3.

Clip the coordinates of P₁,P₄,P₅ to magnitude at most one
by the bound on distances to P₀. Their abscissas are
nonnegative since all are within distance D of P₂; P₁ has negative
ordinate, P₄ and P₅ positive. Use the left unit junctions
and pivot bisector expressions of 1500. The checker tests
all twenty triples together by carrying the surviving masks
down the subdivision tree as in
[1501](../n19-h9-six-centers-p4-edge-three-junctions-exactly-three-marks-1501/theorem.md).
Require the three specified center marks to be unit and all
other nondiameter center pairs low. For each triple add the
twelve nonincident junction-center and three junction-junction
squares as low. Invalidate an index for an impossible junction
construction or center distance, and only the corresponding
masks for an impossible pair of junctions.

Use the 1501 seven-rank interval test with the tighter range of
m above. Clip every low square to [m²,1] using the enclosing
lower endpoint, initialize by the least of the upper endpoints
of m² and all listed squares and update six times by the least
of one, four times the bound and every listed upper endpoint
whose interval starts above it. Reject when the final bound
is below 1/4 or below a listed lower endpoint. Use this test
also on the initial center list. The intervals use units
2^(−34), signed 128-bit products, positive denominators and
integer-corrected square roots of the nonnegative part. As
in 1500, clip circle baselines to [1/128,1], normalized
components to [−1,1] and F projections to [0,D].
Use closed boxes for D,a,b with endpoints rounded out and
bisect all three variables together from depth zero to 18.

With Python 3 and GCC C++20 and assertions enabled:
```sh
g++ -std=c++20 -O3 verify.cpp -o verify
(python3 -B ../n19-h9-six-centers-p4-edge-three-junctions-noncenter-mark-1503/masks.py --residual | python3 -B labels.py && ./verify) | diff -u replay.txt -
```
The input digest is checked. All 42,546,886 leaves close,
completing the strict-gap exclusion.

Finally an occupied X₂ or X₅ would give m≤w(x) or m≤w(y)
respectively. Since neither flank can be marked, w(x),w(y)
are both below w(1), contradicting (1). Thus both must be
vacant. Appending `--residual` to `labels.py` in the pipeline
outputs the remaining 406 seven-mark and two eight-mark
assignments in the same convention as 1503.
