# Four isolates: the sole diameter joins consecutive centers

**Theorem.** In the nineteen-point exactly-nine-distance counterexample
setting of Erdős–Pach #132, suppose there are nine strict hull
vertices and six second-length spoke centers with just one diameter
among the centers. Its ends must be consecutive **in the six-center
order**. This does not say they form a side of the nine-vertex hull.

The 216 necessary labels of
[1541](../n19-h9-four-isolates-low-flank-saturation-1541/theorem.md)
reduce to 152. In particular all four labels of step three are
excluded; step two was excluded in
[1539](../n19-h9-four-isolates-no-step-two-diameter-1539/theorem.md).
No realizability claim is made for step one.

## Eight selected vertices

Normalize the second length to one and denote the diameter by D,
minimum by m. Call unit hull pairs marks and lengths below one
low. Repeat the 1541 census. For every retained label select
eight of its nine hull vertices, trying all omissions. Number
these 0 through 7 counterclockwise after trying every rotation
and reversal, reflecting the plane as needed. Test the following
exact induced distances on the selected vertices:
```
 mode     diameters           marks                  occupied junctions
   0      03 04 15 26 27      02 05 14 16 25 37      none required
   1      03 04 15 16 27      02 05 14 17 26 37      at least two of 23 45 67
```
All unlisted pairs are low. Only actual occupied junctions of the
**original** six-center system count. Deleting a vertex here just
forgets distances. It never infers a new adjacency or contact.
In particular, each required junction is an original nonvertex
with exactly those two unit contacts and all other distances to
the selected vertices and to the other junction low.

The first matching chart per label gives:
```
 original center step    input     mode 0    mode 1    left
          1               212         0        60       152
          2                 0         0         0         0
          3                 4         4         0         0
```

## Meeting three trapezoids

Use the swapped-distance construction of
[1533](../n19-h9-six-centers-all-isolated-excluded-1533/theorem.md)
on the selected vertices. This does not use the empty-graph
hypothesis there. Write P_i for positions and use two-digit
pairs also for distances. Set
```
 P₀=(0,0),    P₂=(1,0),   P₁=(t,−u),   s=23,   z=07.
```
Here t,u lie in [0,1], since 1 is below 02 and within one
of each endpoint. Vertices 0 and 7 lie on the same side of 23
with swapped distances one and D to its ends. They are reflections
in its perpendicular bisector. Thus P₇−P₀ points along P₃−P₂:
the projection of P₀ on the baseline from 2 is
(s²+1−D²)/(2s), below the midpoint. Hence
```
 p=D²−1=sz,     F=((z−s)/2,sqrt(1−(z−s)²/4)),
 P₃=P₂+sF,      P₇=zF,
```
using 03=D and the positive ordinate at 3.

On directed baselines AB=01 and 12, let U,T be the two points
to the left with AU=BT=D and BU=AT=1. With R a positive
quarter-turn use
```
 x=AB,    y=UT=p/x,      E=(P_B−P_A)/x,
 M=(P_A+P_B)/2 + sqrt(1−(x−y)²/4) RE,
 U=M+(y/2)E,    T=M−(y/2)E.
```
The same reflection gives the parallel bases; the height follows
from BU=1. For 01 the pair U,T is 4,5. For 12 it is 5,6 in
mode 0 or 6,7 in mode 1. Intersect both coordinate enclosures
for the repeated vertex (5 or 7). The abscissa of E is nonnegative
by the range of t. The ordinates at 3 through 7 are in [0,1]:
all are above 02 and each is within one of 0 or 2.

In mode 1 try each pair of required junctions. On the directed
side AB use the left unit intersection
```
          (P_A+P_B)/2 + sqrt(1−x²/4) RE,
```
as in 1539 by center order. Use E=F on side 23.

## Exact replay

As in 1539 the seven low lengths have successive ratios at most
two through one, and 1/128≤m≤1/2. Require every mark interval
to include one. Use low squared distances on the selected vertices,
then in mode 1 include also both junctions' low squared distances
to nonincident selected vertices and the mutual squared distance.
Clip low squares to [1/128²,1]. Start at the least of 1/4 and
listed upper endpoints. Six times take the least of one, four
times the current bound, and each listed upper endpoint whose
interval starts above that bound. This bounds successive squared
ranks. Require the last bound to reach 1/4 and all listed lower
endpoints.

Use dyadic step 2^(−34), signed 128-bit products, positive
divisors and integer-corrected square roots on the nonnegative
part. Clip low baselines to [1/128,1] or their squared range and
unit components to [−1,1]. Bisect s,z in [1/128,1] and t,u in
[0,1] together with closed children from depth zero to 18. Run
with assertions enabled:
```sh
g++ -std=c++20 -O3 verify.cpp -o verify
(python3 -B masks.py && ./verify) | diff -u replay.txt -
```
All 3,994,442 leaves close.
