# A path plus an edge on six centers leaves at most three junctions

**Theorem.** In the nineteen-point exactly-nine-distance counterexample
setting of Erdős–Pach #132, let the nine strict hull vertices have
exactly six second-length spoke centers inducing the diameter graph
P₄ plus P₂. Then at most **three** junctions of their six disks are
occupied. Thus there are at most thirteen spokes and at least seven
second-length hull pairs. This does not exclude the induced graph.

## Reduction

Normalize the second length to one, diameter D and minimum m.
Use [1480](../n19-h9-six-centers-p4-edge-at-most-four-junctions-1480/theorem.md)
for the bound of four junctions and
[1486](../n19-h9-six-centers-p4-edge-four-junctions-two-marks-1486/theorem.md)
for the following necessary conditions if exactly four are occupied.
Number centers P₀,...,P₅ counterclockwise. Their diameters are
02,03,14,25, and at least two of
```
                         04 13 15 24 35
```
are unit pairs (marks). All other nondiameters on the centers are
low, i.e. shorter than one. By reflection i↦2−i we may assume
13 marked (mode 0) or 04 marked (mode 1); these possibilities
may overlap. Write X_i for the junction of centers i and i+1
modulo six, and omit every possible pair of indices as gaps.
This gives 30 charts. No assumption on support of the six
remaining non-hull sites is made.

The center-only four-direction bound D<1.2 of
[1441](../n19-h9-six-center-vacancy-path-perimeter-excluded-1441/theorem.md)
applies independently of the gaps. The seven low lengths
d₀=m<...<d₆ and d₇=1 obey d_(i+1)≤2d_i by the rich factor-two
argument in [1430](../n19-h9-six-centers-full-junctions-excluded-1430/theorem.md).
Hence m≥1/128. Also m≤1/2: the ten non-hull sites have
pair distances below one so lie in a unit square; some two
lie in a common third-by-third subsquare, diameter sqrt(2)/3.

If at least one of X₂,X₅ is occupied, the distance from its
diameter pivot to that junction is
```
          w(d)=sqrt(D²−d²/4)−sqrt(1−d²/4)
```
at the corresponding center spacing d≤1. Thus m≤w(d) and
D≥1+sqrt(3)m/2 by squaring, so m≤50(D−1)/43.
**When the gaps are 2 and 5 this last bound is not used.**

## The chart, including the extension

Use the ordinary coordinates of 1480, now with two junctions
omitted. The primary parameters are D,a,q,c, with q=01.
Put P₀=(0,0), P₁=(q,0), and
```
    dir(u)=(1−2u²,2u sqrt(1−u²)),       A=dir(a),
    h=(D²−1+q²)/(2Dq),                  F=(h,sqrt(1−h²)).
    mode 0: B=F,      T=dir(c).
    mode 1: B=dir(c), T=F.
    P₂=D A,   P₃=D B,   P₄=P₁+D(−T_x,T_y).
```
The directions 02,03 make acute angles in increasing order above
the horizontal since 12,13≤1<D and by convexity. Similarly 14
makes an acute angle above the negative horizontal since 04≤1.
Use half-angle sines a,c for the free angles; h is the cosine
fixed by the mark. Require 0≤h≤1, B_y≥A_y, A_x≥B_x.

At extension set z=05/(2D). With R positive quarter-turn,
```
             P₅=2z² P₂ + 2z sqrt(1−z²) R(P₂).
```
Indeed P₂P₅=D and P₅ lies to the left of the ray 02. Since
1/128≤05≤1, take z in [1/512,1/2].

For every retained X_i, with U=P_i, V=P_(i+1), d=|V−U|,
the outward normals at the junction turn positively in center
order, giving the left intersection
```
           X_i=(U+V)/2 + sqrt(1−d²/4) R(V−U)/d.
```
Use X₀=(q/2,sqrt(1−q²/4)). For i=2,5 equivalently take pivot
P=P₀,P₂ respectively and
```
      f=d²/4,    l=sqrt(D²−f),    w=(D²−1)/(l+sqrt(1−f)),
      X_i=P+(U+V−2P)w/(2l).
```
The other intersection would be farther than one from P.

The primary slots are P₀ through P₄ at 0 through 4, then X₀
through X₃ at 5 through 8, omitting gaps. The extension adds
P₅ at 9, X₅ at 10 and X₄ at 11, again omitting gaps. The
primary stage tests all pairs of retained sites apart from
diameters and junction contacts. The extension tests all new
such pairs; 05 uses the interval for 2Dz. Clip each tested
square to [m²,1] using the lower bound on m². All tested pairs
involving a junction must be low. Center pairs must be low
except for the five possible marks. Among those five list a
pair as low if its squared interval ends below one; otherwise
count it as a potential mark. Reject the extension if fewer than
two potential marks survive. Each new z-subbox restarts with
just the primary list and primary mark count. The full list
has at most 45−4−8=33 entries.

## Rank certificate and replay

At both stages bound d₀² by the least upper endpoint among
m² and all listed squared intervals. Six times replace the
current bound B by the least of 1, 4B and the upper endpoints
of intervals starting strictly above B. This bounds the next
squared rank by the factor-two rule, since each such interval
represents a strictly higher rank. Reject if the final bound
is less than any listed lower endpoint or less than 1/4.

Take D in [1,6/5] rounding the right endpoint up, q in
[1/128,1], a,c in [0,.708] with slack since sin(45°)<.7072.
Clip f to [0,1/4], w,d to [m,1] and normalized perpendicular
components to [−1,1]. Use dyadic intervals in units of 2^(−34),
signed 128-bit products, positive denominators and integer-corrected
square roots on the nonnegative part. Bisect all four primary
parameters together through depth 14 starting at zero. At primary
depth k≥7 test z by bisection through depth k+1, rejecting on
extension only if all subboxes fail. Children are closed. A
primary box surviving the last depth would count as open.

With GCC C++20 and assertions enabled:
```sh
g++ -std=c++20 -O3 verify.cpp -o verify
./verify | diff -u replay.txt -
```
Across 30 mode-gap charts, 167,167,725 primary leaves close,
with 89,116,606 z trials and none open. This excludes four
occupied junctions. The total spoke count is the number of
supported non-hull sites plus the occupied junction count, at
most 10+3=13. The unit distance needs at least twenty pairs.
