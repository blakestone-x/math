# Five unit marks on a matched octagon allow at most three doubles

**Local theorem.** Let eight distinct planar sites determine exactly
four disjoint diameter pairs at D>1 and exactly five pairs at one
(marks), every other distance among them being low (below one).
Let at least ten further distinct sites be at distance at most
one from each of the eight, and mutually at low distances. Assume
all low distances in this configuration belong to one palette
```
   0 < m = λ₁ < ⋯ < λ₇ < λ₈ = 1,        λᵢ₊₁ ≤ 2λᵢ,
   p = D²−1,    m ≥ √(3/4+p) − √(3/4).
```
Then at most **three** further sites are doubles, meaning each
has two unit contacts to the eight. No full support is required.

**Application.** In a nineteen-point counterexample to Erdős–Pach
#132 with exactly nine distances and nine strict hull vertices,
normalize the second-largest distance to one. With exactly seven
hull marks and p≤m²+√3 m for minimum m, the entire diameter graph
cannot consist of four disjoint edges. In particular, of the 56
necessary words of [1848](../n19-h9-seven-marks-weak-gap-contact-reduction-1848/theorem.md),
this removes all 15 pure words (61 labels). This argument does not
exclude the 41 nonpure words or settle the nineteen-point problem.

Indeed 1848 proves that if there are only four disjoint diameters,
their eight endpoints have five internal marks. The inactive hull
vertex has two contacts to them, and among the ten nonvertices
there are three doubles. The inactive vertex and ten nonvertices
are mutually at low distances and at most one from each endpoint.
The palette and weak inequality are those of the local theorem;
the four doubles contradict it. The use of 1848 here is only
for the application, not the local proof.

## Fifteen words and four tests

Use the local theorem and census of
[1803](../n19-h9-five-centers-pure-matching-excluded-1803/theorem.md)
with precisely its hypotheses. If there are four doubles, the
eight endpoints are in strict convex position; label them clockwise,
reflecting if necessary. Diameters join opposite indices. Also
p≤3−2√2<.172, m≥1/128. Each double is the actual junction j(U,V)
of successive supports and is low to all the other endpoints. With
J the positive quarter-turn, define
```
 l(s)=√(1−s²/4),    T(v,s)=(1−s²/2)v+s l(s)Jv,
 j(U,V)=(U+V)/2−J(V−U)l(r)/r,      r=UV.
```
The sign in j is the right intersection for clockwise UV, as
in 1803. On a shared disk arc the junctions follow the endpoint
order clockwise. The fifteen rows from the 1803 replay with their
original orbit sizes are literal inputs to masks.py. The first
column encodes the four actual support pairs, the second the five
marks. The replay here shows the chosen reading of all eight labels
and the selected six BPYFQA for each row.

In each reading positions run from 0 to 7. In all tests the selected
six induce precisely BF,PQ,YA at D, BQ,PF at one, one more mark in
the table and no other nonlow pairs. The table gives the measured
junctions by positions in the reading.
```
 mode   BPYFQA   extra mark   actual pairs       words
   3    013457       BY       01 23 34              4
   4    013457       AF       01 23 34              5
   0    124560       AF       01 45                 4
   1    124560       AF       01 56                 2
```
For mode 1 we also require the endpoint W at position 3, marked
to A and low to B,P,Y,F,Q. It is low to both measured junctions
since neither uses position 3. All rows admit the tests by trying
cyclic shifts and reversals, first modes 3 and 4 then 0 and 1.

Modes 3 and 4 are exactly the offset exclusions of
[1841](../n19-h9-six-centers-six-marks-excluded-1841/theorem.md),
not its hull-mark census. The pair 01 gives BP, 34 gives YF,
and 23 gives KY with K at position 2 outside the selected six.
The latter junction is supported only by Y among those six,
preceding the YF contact on the clockwise Y arc. All required
lows therefore hold. There is no extra diameter, the same .172
cap holds and at least seven further mutually low sites remain
besides the three selected junctions, at most one from the six
endpoints and low to the three junctions. These are precisely
the bounds and completion hypotheses used there.

## A shifted pair of junctions: modes 0 and 1

The diameters BF,PQ and cross marks BQ,PF give the same clockwise
isosceles trapezoid frame as in 1841. Indeed, reflection in the
perpendicular bisector of BP exchanges F,Q by their distances
to B,P and the common side of the line. Write
```
 a=BP, b=FQ, L=l(a−b), p=ab, D=√(1+p), h=D−1=p/(1+D),
 B=0, P=(a,0), F=((a+b)/2,−L), Q=((a−b)/2,−L).
```
From AF=1, YA=D, with 0≤u,w≤1 use
```
 A=F+T(B−F,u)/D,    Y=A+D T(F−A,w).
```
At F the ray to A precedes B clockwise and at A the ray to Y
precedes F, in strict interior angles. Thus each signed turn as
written is positive. The unit chord bounds follow from
```
 x²=AB²=h²+D u²<1,   z²=YF²=h²+D w²<1.
```
The code expands
```
 A=F(h+u²/2)/D−JF u l(u)/D,
 d=Y−F=(A−F)(D w²/2−h)−J(A−F)D w l(w).
```
This time use the actual junctions
```
 X=j(A,B)=A/2+JA l(x)/x,
 Z=j(Y,F)=F+d/2+Jd l(z)/z    (mode 0),
 Z=j(F,Q)=(a/2,−L+l(b))      (mode 1).
```
The primary low slots in both cases are a,b,x,z,BY,AP,YP,AQ,YQ,
X to P,Y,F,Q, and Z to B,P,A,X and also Q in mode 0 or Y in
mode 1. In mode 1 add the extra endpoint
```
             W=A+T(Y−A,t)/D,    0≤t≤1.
```
Here the clockwise sequence starts A,B,P,W,Y; at A the ray
to W precedes Y. We have AW=1 and WY²=h²+D t²<1, proving
the range. Test WY and W to B,P,F,Q,X,Z as lows. W is an
octagon endpoint, **not** one of the further sites.

## Exact verification

Use the rank and completion rules of 1841. Intervals for squared
lows must meet [1/16384,1]. On primary lows also impose the weak
lower bound squared. Record all strict comparisons by disjoint
intervals; seven strict steps contradict seven available ranks.
For a strict comparison with squared ratio above 4^k the rank
increase is at least k+1. Propagate these lower bounds; even
incomplete propagation cannot reject a realizable list.

At completion greedily take disjoint squared-low intervals by
least upper endpoint. Eight contradict the palette. Seven give
intervals for its seven lows in order. With e=(Z−X)/b₀ and
b₀=XZ, for every ordered choice r,s of these squared intervals,
including repetition, use both boxes
```
 X+c e ± √(r−c²) Je,       c=(r−s+b₀²)/(2b₀).
```
These cover the at least eight other further sites at low
distances from both anchors. Discard a root only when its
radicand upper bound is negative; require compatibility with a
low or one to each of the six selected endpoints. A box of
squared diagonal strictly below the first low interval contains
at most one site, so fewer than eight such boxes, with no wider
survivor, give a contradiction. Skip this rejection if fewer
than seven ranks are known, the first lower bound is nonpositive,
b₀ has lower bound below 1/256 or a surviving box is too wide.
No low-distance requirement to W is imposed in completion.

Use closed outward dyadics in units 2⁻³⁴ with widened products
and integer-corrected square roots. Clip x,z to [1/128,1],
and X,Z and completion coordinates to [−2,2] since within one
of B. Bisect all four primary variables a,b∈[1/128,1],
u,w∈[0,1] at each depth to cap 14. At depth i≥8 attempt
completion in mode 0; in mode 1 bisect the extension t through
i levels, using rank tests throughout and completion on terminal
extensions. Reject a primary box by extension only if every
branch closes. Both modes have zero unresolved primary leaves.

Run with Python 3 and GCC C++20, assertions enabled:
```sh
g++ -std=c++20 -O3 turns.cpp -o turns
(python3 -B masks.py && ./turns) | diff -u replay.txt -
```
