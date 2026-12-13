# A nonagon needs at least six contact centers

**Theorem.** In a nineteen-point counterexample to Erdős–Pach
#132 with exactly nine distances and nine strict hull vertices,
at least **six hull vertices** have a second-length contact to
a nonvertex.

[1778](../n19-h9-at-least-five-contact-centers-1778/theorem.md)
already gives five. We exclude exactly five, not the cases with
more centers or the entire nineteen-point problem.

## The last occupation

Normalize the second-largest length to one, calling a smaller
length low. Denote by H the strict hull vertices in cyclic
order, by I the ten remaining sites, by C the five contact
centers, by G the diameter pairs, by A their endpoints, and
by M the marks (unit hull pairs). Use D for the diameter,
p=D²−1 and m for the minimum. By
[1838](../n19-h9-five-centers-strict-gap-excluded-1838/theorem.md)
and [1819](../n19-h9-five-centers-weak-gap-four-doubles-excluded-1819/theorem.md)
we need only consider
```
   |A|≥8,    |M|=7,    p≤m²+√3 m,
   ten supported sites in I, exactly three with two contacts.
```
All I distances are low and all distances from I to H are
at most one. By
[1319](../rich-planar-distance-sharp-gap-1319/theorem.md)
the seven low lengths satisfy
```
    m=λ₁<⋯<λ₇<λ₈=1,   λᵢ₊₁≤2λᵢ,   m≥1/128,
```
since all nondiameter lengths occur at least twenty times.

The census in masks.py uses the initial geometric tests of
1819, **not** the four-transition run condition.

1. Generate G by requiring disjoint edges to cross and taking
   the least edge list under the nonagon symmetries. Omit
   graphs with just four edges: these are pure matchings,
   covered by [1803](../n19-h9-five-centers-pure-matching-excluded-1803/theorem.md).
   Delete the intermediate partners in each diameter fan from
   A, ordering partners cyclically starting after the pivot.
   Call the surviving list L. As in 1819, using the fan and
   insertion arguments of
   [1766](../n19-h9-five-centers-full-occupation-excluded-1766/theorem.md),
   the deleted disks strictly contain the intersection of the
   remaining closed unit disks. Thus C⊆L, so |L|≥5. In that
   range D≤√2 by the graph bound there, and D(D−1)<1 gives
   a positive short arc for every surviving disk, arranged
   in cyclic order with exactly two supports at transitions.
   The checker confirms no diameter triangle or four-cycle.
2. Try seven marks off G up to the stabilizer of G. Disjoint
   noncrossing pairs require two diameter diagonals for a
   diameter and mark, at least one for two marks, by strict
   diagonal sum. Choose any three distinct transitions J₀
   of L for the doubles in I. Try every five-subset C of L
   containing their ends. At an active vertex a marked
   neighbor intermediate among all marked and diameter
   neighbors cannot be a center by the radial projection
   argument of 1766. The centers cannot meet every edge of
   G and M: the fourteen remaining sites would use at most
   seven lengths, contrary to
   [1024](../n19-nine-core14-unrestricted-1024/README.md).
3. The possible sole inactive vertex of H lies in the
   intersection, is low to every member of I by strict
   convexity of squared distance, and has at most two mark
   neighbors, all in L. If two, they form another transition,
   not already in J₀. Adjoin this pair to J₀ to obtain V;
   otherwise V=J₀. **Each pair in V has its own actual site**
   unit to just those two among A and low to every other
   active vertex. All these sites are mutually low.
4. Reject a pair in V made of the two reduced partners of a
   reduced pivot if the pair is unmarked. Its separation f is
   then low (no diameter triangle), so the nearer intersection
   of its unit circles lies at distance
   ```
     √(D²−f²/4)−√(1−f²/4) < √(3/4+p)−√(3/4) ≤ m
   ```
   from the pivot, and the farther one is over one away.

There are **2,820 labels**; no symmetry is removed after the
G,M step. In all applications needing ten further sites,
use I if all measured sites are in I. If the inactive hull
vertex is measured, use it and nine members of I including
every measured nonvertex. These ten are mutually low and
within one of every active vertex.

## Earlier local obstructions

Apply these tests in order.

* **234** labels have eight vertices inducing four disjoint
  diameters, six or seven internal marks, and at least three
  V pairs internal to the eight. The three corresponding sites
  satisfy [1794](../matched-octagon-three-junction-mark-cap-1794/theorem.md).
* **2,075** further labels have six cyclic letters B,P,K,F,Q,R
  inducing just BF,PQ,KR as diameters, with BP,PK,FQ low
  and in V, and BQ or PF marked. Use the local theorem of
  [1832](../three-diameter-three-junction-mark-obstruction-1832/theorem.md).
* **12** more have the same witness with extra diameters.
  Use the local result of 1838, for which D≤6/5 is needed.
  The script verifies a triple of disjoint diameters (not
  necessarily the witness triple) for which at least two of
  the three edge pairs induce no extra diameter on their
  four ends. For those two pairs the projective angular gaps
  are at least 2 acos(1/D), for the third at least
  2 acos((1+1/D)/2). Indeed orient each pair at the smaller
  line angle θ; the vector sum of length 2D cos(θ/2) is
  bounded by two opposite cross lengths, at most one of
  them a diameter. Each cyclic gap is at least that smaller
  angle. If D≥6/5 the bounds exceed 1.17 and .82 respectively
  (cos(.585)>5/6 and cos(.41)>11/12 by the alternating series
  through degree six), contradicting 2·1.17+.82>π.

For each of the **499** remaining labels the script checks
two induced triples of disjoint diameters sharing two edges,
with their third edges sharing one endpoint. Thus
```
                       p<8/25,     m≥p/2
```
by the interchangeable-diameters argument of 1819. To recall
it, with δ=2 acos(1/D) each triple requires 3δ≤π so D≤2/√3.
For p≥8/25 one has δ>1.02. The two third directions must fit
the same gap of the shared directions (only one can have
length at least 2δ), thus within π−3δ<.083 of each other.
Their actual angle equals the smaller line angle since they
share an endpoint and subtend a chord at most D. But this
angle is at least m/D with m≥√(3/4+p)−√(3/4)>.16, impossible.
For p<8/25 rationalizing the same lower bound gives m≥p/2.

## The remaining witnesses

Read six cyclic letters B,P,K,F,Q,R clockwise, reflecting
if necessary, inducing **exactly** the three diameters
BF,PQ,KR. Require BQ and PF marked. Here is the exhaustive
table of additional marks among these six; **all remaining
pairs of the six are low**. All modes have actual BP,PK
junctions X,W from V. Mode 8 also requires QR in V.
```
   mode     additional marks      labels
     0           KQ PR              288
     1           KQ PR BK            33
     2           KQ PR FR            21
     3           KQ                 100
     4           KQ FR                2
     5           PR                  22
     6           PR FR                7
     7           PR BK                6
     8           none                20
```

**Mode 8 only.** These twenty labels have eight active vertices
with four disjoint diameters and one extra, checked independently
of the six chosen letters. Thus p<.21 by the angular argument of
[1841](../n19-h9-six-centers-six-marks-excluded-1841/theorem.md):
among four projective gaps at most one needs the weaker bound
above, and D≥1.1 would give 3·.858+.60>π. Apply exactly its
**mode 0 local chart**, not its six-center conclusion. Its
inputs are the induced diameter and mark list of these six
letters, the three stated occupied low pairs with exact
supports, ten further sites as above (seven unmeasured), the
palette and weak minimum bound, and p≤.21. The orientation
comes from cyclic order of the active disk arcs as in 1819;
the chosen BP,PK transitions are consecutive on the P arc.
No number of centers or extra support to unmeasured sites
is used in that chart.

The other 479 labels are covered by the following fresh charts.

## Common trapezoid

Let J rotate by a positive quarter-turn. Write
```
    l(x)=√(1−x²/4),     T(v,x)=(1−x²/2)v+x l(x)Jv,
    t(a,b)=(a−b/2)/(l(a)+l(a−b)).
```
T rotates through signed unit chord x. In clockwise order
each junction is the right intersection of its oriented
support pair, since the corresponding outward normals turn
clockwise through less than π. Put a=BP, b=FQ, g=PK. The
interchanged distances of F,Q to B,P and their common side
of BP make them reflections in its perpendicular bisector.
Consequently
```
    B=0,    P=(a,0),    F=((a+b)/2,−l(a−b)),
    Q=((a−b)/2,−l(a−b)),      p=ab,       D=√(1+p),
    X=(a/2,−l(a)),      QX²=FX²=b²(1+t(a,b)²)/4 .
```
For the last formula rationalize l(a−b)−l(a)=b t(a,b)/2.
We use the rationalized slot and also the direct FX slot.

### Modes 0–4: KQ marked

Let h=p/g and v=(K−P)/g. We have h≤2 since g≥m≥p/2.
From KQ=1, v·(Q−P)=(g+h)/2. As K is left of PQ,
```
    v=((Q−P)(g+h)/2+J(Q−P)l(g−h))/(1+p),
    K=P+g v,          W=P+(g/2)v−l(g)Jv .
```
Indeed in the v,Jv basis Q−P has coordinates
((g+h)/2,−l(g−h)). Hence
```
    QW²=h²(1+t(g,h)²)/4,     BK²=a²+g²+2ag vₓ,
    KF²=1−p−2bg vₓ ,
```
using F=Q+(b,0).

In modes 0–2, PR=1 makes PKQR another full trapezoid
by the same reflection argument, so QR=h≤1 and
```
    R=Q−h v,    BR²=1−p−2ah vₓ,   FR²=b²+h²+2bh vₓ.
```
In modes 3,4 h is **not** assumed to be a distance.
The ray KR follows KQ clockwise in the strict inward angle.
Use
```
       R=K+D T(Q−K,−z),        QR²=(D−1)²+D z² .
```
Since QR is low we need only 0≤z≤1.

### Modes 5–7: KQ low and PR marked

Use w=XW. W follows X clockwise on P's short arc and the
supports P,K at W follow each other clockwise. Thus
```
   d=T(X−P,−w),      W=P+d,     K=W+T(P−W,−g)=P+g v,
   v=(g/2)d+l(g)Jd,  vᵧ<0,     BK²=a²+g²+2ag vₓ.
```
The sign of vᵧ follows from clockwise BPK. Expand the turns:
```
   BW²=1−2aw(l(a)l(w)−aw/4),
   KX²=1−2gw(l(g)l(w)−gw/4).
```
For instance in a positive orthonormal frame at W with
P=(1,0), K=(1−g²/2,−g l(g)) and X=(w²/2,−w l(w)).
Finally |R−P|=1 and |R−K|=D give
```
   i=(g−p/g)/2,       R=P+i v−√(1−i²)Jv .
```
Intersect i with [−1,1] and take the negative sign because
R is right of PK.

## The certificate

Record all low squared distances among the six endpoints
and X,W, using the expansions above. In particular BK is
tested for compatibility with one instead of used as low
in modes 1,7; FR likewise in 2,4,6. Added slots have fixed
roles; each z trial starts from the primary comparisons.
Require low squares in [1/16384,1] and at least p²/4.
Disjoint intervals give strict comparisons. A walk of seven
strict edges is impossible. Across such an edge a squared
ratio above 4^r forces at least r+1 steps in the low ranks;
propagate these lower bounds, rejecting any gain of seven.

The two measured junctions leave at least **eight** sites
low to X,W and at most one from the six endpoints. Select
pairwise strictly separated low squared intervals greedily
by least upper endpoint. Eight are impossible. With seven,
they contain the seven low ranks in order. For every ordered
choice r,s of squared anchor distances to U=X,V=W let
```
     d=UV,    e=(V−U)/d,     h₀=(d²+r−s)/(2d).
```
Test both positions U+h₀e±√(r−h₀²)Je for compatibility
with a known low or one at each endpoint. Each fixed choice
of ranks and sign supplies at most one site per realization,
even if its interval enclosure is broad.

With six known lows, allow one missing low and use the three
anchors X,W,P. Treat unit as known too (required to be low
at X,W, but extra choices can only overcount). For every
cyclic reading U,V,S of the anchors:
* If both base distances to U,V are known, use the two-sign
  formula above. With base X,W do not constrain the third
  status; with any other base prescribe the third distance
  missing, since all-known was covered by X,W.
* If only the distance to S is known, with square r, put
  x=(S−(U+V)/2)·e. The bases must both be missing and equal;
  test S−xe±√(r−x²)Je on their perpendicular bisector.

If all three distances are missing allow one extra site
(the circumcenter; the anchors are noncollinear since
PX=PW=1 and 0<XW<1). For each candidate, intersect
[1/16384,1] with the prescribed missing squares and every
tested square to the anchors and remaining endpoints that
cannot hit an allowed known value. Reject an empty
intersection. Count one slot per surviving choice and sign,
merging slots only if their combined axis-aligned enclosure
has squared diagonal below 1/16384, since at most one
site fits. As soon as eight slots are available the test
makes no rejection. Skip the completion test if fewer than
six separated intervals are known, their first lower bound
is nonpositive or a needed base lower bound is below 1/256.

Closed outward intervals use units 2⁻³⁴, widened signed
integer products and integer-corrected square roots.
Completion coordinates can be clipped to [−2,2] since B
is the origin. Bisect every primary variable at each step,
each initially in [1/128,1]. Modes 0–4 use a,b,g through
depth 19; modes 5–7 use a,b,g,w through depth 13. Modes
3,4 at depth n≥7 try z in [0,1] through n+2 halvings,
requiring every z child to close for this rejection.
Try completion at terminal z boxes or directly in the
other modes from primary depth 10; six-known completion
is used only from primary depth 10. An open extension
allows primary subdivision. All eight open counts vanish.

Run Python 3 and GCC C++20 with assertions:
```sh
g++ -std=c++20 -O3 turns.cpp -o turns
(python3 -B masks.py && ./turns) | diff -u replay.txt -
```
With `--ledger`, masks.py prints G, M, C, J₀, V, test
and witness word (the octagon for 1794, otherwise BPKFQR).
Choose the first applicable earlier test as above; otherwise
choose least mode then least word. The 20 uses of 1841
are chart 8 in the census, separate from the eight new
zero-open counts here; its sibling replay checks that chart.
