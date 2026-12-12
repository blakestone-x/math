# Seven diameter endpoints cannot have exactly five spoke centers

**Theorem.** In the nineteen-point exactly-nine-distance
counterexample setting of Erdős–Pach #132, with nine strict
hull vertices and exactly seven diameter endpoints, exactly
five centers are impossible. A center has a unit contact to
a nonvertex, normalizing the second-largest length to one.
This is not an exclusion of all nine-hull configurations.

Use [1679](../n19-h9-seven-active-five-centers-weak-gap-excluded-1679/theorem.md)
to reduce to p=D²−1>m²+sqrt(3)m, for diameter D and
minimum m. By the [active minimum proposition](minimum.md),
```
       D−1 ≤ m ≤ π/12,    p<3/5,
```
and at least two minimum pairs lie within the seven active
sites (diameter endpoints), each joining leaves with the
same diameter partner. The seven low lengths below one
have consecutive ratios through one at most two, so start
at or above 1/128 by
[1319](../rich-planar-distance-sharp-gap-1319/theorem.md).

## The exact incidence reduction

Use the 290-profile scan of 1679 **before** its weak-gap
flank test. The checker repeats the scan. Label the hull
cyclically 0,…,8 with inactives X=0 and Y=v, 2≤v≤4.
G is the diameter graph, M the seven unit hull pairs,
including XY. The two active noncenters are recorded as T.
The three slots of the five centers not containing X,Y
on their open chains give J, all three occupied by actual
nonvertices. This follows from the counting and insertion
proof of 1679, without using its gap assumption.

For each active vertex with r leaf neighbors add
max(0,r−1) to the cap on active minimum pairs, as proved
in minimum.md. The profile counts for caps 0,1,2,3
are 75,186,3,26 respectively. Thus 29 profiles remain.
All have v=3 or 4. The diagonal-sum eligibility check
leaves exactly six possible marks besides XY, so all
six must occur. The ledger checks the following incidence
facts in every one of these profiles.

Write clockwise, orienting the picture as needed,
```
    B,Y,P,F,X,Q = v−1,v,v+1,8,0,1.
```
Then BF=PQ=D and XB=XP=YF=YQ=XY=1.
BP and FQ are at most one, **not necessarily low**.
Every other pair in this list is low.
Call B,P,F,Q the corners, indexed by 0,1,2,3. The
two side lists run from Q to B and P to F clockwise;
the same-list mate of corner j has index 3−j.

* At least one occupied slot joins a corner C to a
  noncorner active center E. Let W be its nonvertex.
  For every such choice, E lies strictly on C's side
  list. E is low to both ends of its list and to X,Y.
  At least one of E's two distances to the opposite list
  ends is D. If **both** are D, the slot joining those
  two opposite ends belongs to J.
* A second occupied slot uses a different corner. Its
  nonvertex U is distinct from W. The only possible
  two-corner slots of J are BQ and PF. Thus for a
  chosen supporting corner of U the only other possible
  unit distances of U to the six initial sites and E
  are to that corner's same-list mate or E. When both
  opposite distances above are D, take U specifically
  at the indicated opposite slot.

In particular W is low to the initial sites outside C,
and UW is low. These are actual nonvertex junctions of
the **five** center disks. No inserted disk or assumed
contact at a noncenter is needed.

## Reciprocal chart with a forced opposite slot

Use the six-site coordinates of
[1665](../n19-h9-seven-active-reciprocal-arms-1665/theorem.md)
with its larger-scale restrictions replaced as follows.
Let R be the positive quarter-turn and l(a)=sqrt(1−a²/4).
Set x=YB, y=YP, z=XF, w=XQ. By simultaneously exchanging
B,P and F,Q with reflection, or shifting the six-cycle
by three, we may take x largest. These permutations
preserve the side lists up to exchange and reversal.
The initial coordinates are
```
 X=(0,0), Y=(1,0),
 B=(1−x²/2,x l(x)),    P=(1−y²/2,−y l(y)),
 F=(z²/2,−z l(z)),     Q=(w²/2,w l(w)).
```
With f(a,b)=ab(l(a)l(b)+ab/4), the two diameters give
```
  p/2=f(y,w)=f(x,z),     p≤2x,      z≤min(y,w).
```
Indeed f is increasing in either argument on (0,1]
and f(x,z)≤xz. Put d=p/(2x), h=dx/2+l(x)². As in 1665
```
  z=d sqrt(2/(h+sqrt(h²−d²))).
```
Squaring gives a quadratic in z² whose larger root is
at least 2h≥3/2. No p≤1/4 clip is used. Record the
eight slots x,y,w,z,BP,FQ,BQ,PF, replacing the BP or
FQ slot by a duplicate x if its interval contains one.
Here BP=x l(y)+y l(x), FQ=z l(w)+w l(z).

For a trial corner C of index j let O=X for B,P and
O=Y for F,Q; take σ=+1 for B,F and −1 for P,Q.
As in 1665 with r=OW and t=CE,
```
   W=O+(r²/2)(C−O)−σ r l(r) R(C−O),
   E=C+(t²/2)(W−C)+σ t l(t) R(C−W).
```
To verify the first sign **without** a positive arc at
the paired corner, let C′ be the other corner at
unit distance from O in its defining pair BP or FQ.
For C=B,F the ray OC′ is clockwise from OC by the
strict hull order. On the C circle, O is an endpoint
of the short arc inside the disk at C′. The tangent
−R(C−O) points into this disk by the clockwise sign,
and C′W<1. This forces the indicated sign; the reverse
holds for C=P,Q. For the second sign use the actual
junction at W. For j even, E precedes C in clockwise
center order on its side list; thus WE is obtained from
WC by the counterclockwise short turn by contact normal
order. For j odd the turn is clockwise. Require
det(B−Q,E−Q)≥0 on the Q-to-B list, or det(F−P,E−P)≥0
on the P-to-F list; strict hull order gives strict
inequality, relaxed to include equality.

Append five lows from W to the initial list outside C.
Append E's six distances to the initial sites, allowing
its two opposite distances to meet one or D. Require at
least one opposite squared interval to meet 1+p. When
**both lower endpoints strictly exceed one** these are
necessarily both diameters, so enforce the opposite
junction. Merely meeting a diameter interval does not
activate this extra condition.

For U repeat the W formula at another corner with its own
O, sign and chord length g. Append its five distances to
the initial sites except that corner, plus UW and UE.
Allow unit length to the same-list mate and E. When the
opposite slot is forced, use the opposite corner indexed
2 if E is between Q,B and 0 otherwise, and require that
the mate distance interval contain one. This chooses just
one parametrization of the required double.

## Exact replay

Use integer intervals in units of 2⁻³⁴, outward signed
128-bit products, positive reciprocals, and integer-corrected
square roots as in 1665. For each trial an optional squared
interval meeting an allowed high value is replaced by
a duplicate t² in the extensions (x² on the primary list).
Optional entries are overwritten per trial and no
comparisons from a rejected trial are inherited.
Squared low slots are clipped to [1/16384,1] and from
below by (D−1)². The first squared rank is bounded above
by the least upper endpoint and by 121/1764 using π<22/7.
Each subsequent upper bound is at most four times the
previous and at most the upper endpoint of every interval
starting strictly above that previous bound. The seventh
must cover the listed lower endpoints and four times it
must reach one.

Bisect x,y,w simultaneously from [1/128,1] to depth 15.
From depth n≥7 try r,t,g successively on [1/128,1],
each to binary depth n+2. All splits retain both closed
halves. The four W choices and all eligible U choices
are tried with rejection only on exhaustion. In the
unforced case an unresolved extension merely permits
more primary subdivision, as in the forced case.

With assertions on, Python 3 and GCC C++20:
```sh
python3 -B incidence.py > actual.txt
g++ -std=c++20 -O3 rank.cpp -o rank
./rank >> actual.txt
diff -u replay.txt actual.txt
python3 -B incidence.py --ledger
```
The optional ledger lists v,T,G,M,J, the cap, then
the eligible (C,E) choices by hull labels. The common
chart closes all 104,952 primary leaves. This proves the
strict exclusion, completing the five-center case here.
