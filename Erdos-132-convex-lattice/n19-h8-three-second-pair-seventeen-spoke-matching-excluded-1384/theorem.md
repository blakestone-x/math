# Three second-length hull pairs exclude a diameter matching at eight active vertices

**Theorem.** Consider a nineteen-point exactly-nine-distance
counterexample to Erdős–Pach #132 with eight strict hull vertices
H, all diameter-active. If precisely three pairs among H have
the second-largest length, the diameters cannot form a matching.
This excludes neither nonmatching diameter graphs nor larger
numbers of second-length hull pairs.

Assume a matching. Normalize the second length to 1 and call unit
pairs among H marks. The diameter is D>1. The matching joins
opposite vertices in cyclic order 0 through 7. All eight disks
of radius one centered at H contribute positive short arcs in
cyclic order, including the center with no actual contact when
present. Each occupied junction is one of the eleven other sites
with exactly its two defining unit distances. All other distances
from such sites are low, i.e. below one. We start with the eight
labels of the [matching reduction](../n19-h8-three-second-pair-seventeen-spoke-matching-reduction-1382/theorem.md).

## Four diameter directions

Put p=D²−1. Among four unoriented diameter directions two differ
by an angle θ≤π/4 on the circle of length π. Orient them to get
that angle. The sum of their edge vectors has length
2D cos(θ/2), but can also be written as the sum of two
cross-endpoint vectors, each of length at most one since the
diameters are a matching. Thus
```
             p ≤ sec²(π/8)−1 = 3−2 sqrt(2) < 43/250.
```

## Common frame

Both charts use four hull corners B,P,F,Q in clockwise order
after reflection, with BF=PQ=D and BQ=PF=1, and low bases
a=BP, b=FQ. Write l(r)=sqrt(1−r²/4), L=l(a−b), and R for
counterclockwise quarter-turn. Use the
[full-pair coordinates](../n19-h9-two-second-pair-full-marks-excluded-1347/theorem.md):
```
 B=(0,0),   P=(a,0),  F=((a+b)/2,−L), Q=((a−b)/2,−L),
 X=(a/2,−l(a)),     Y=(a/2,−L+l(b)),        p=ab.
```
Here X,Y are the BP,FQ disk junctions. The indicated signs
are forced by membership in all four disks, even if Y is not an
actual site. X is always occupied. Set
```
 τ=(2a−b)/(4(L+l(a))),   σ=(2b−a)/(4(L+l(b))),
 c(a,w)=l(a)l(w)−aw/4,   s(a,w)=(l(a)w+a l(w))/2.
```
For the junction W following X on the P arc, put w=XW.
The forward clockwise rotation gives
```
 W=X+w(−c(a,w),s(a,w)).
```
For a center C immediately after P sharing W with P, the
exterior normal turn gives
```
 C=P+(r²/2)(W−P)+r l(r) R(W−P),      r=PC.
```
These are the angle signs of
[1367](../n19-h9-three-second-pair-fully-supported-nine-center-excluded-1367/theorem.md):
the outward unit normal turns clockwise, by less than π,
both along each arc and between circles at a junction.

For both charts the common primary low lengths include
BP,FQ,FX=XQ,WX,BW,FW,QW. Their formulas, with c=c(a,w),
s=s(a,w), are
```
 FX²=b²(1/4+τ²),      BW²=1−2awc,
 FW²=FX²+w²+bw(c+2τs),   QW²=FX²+w²+bw(−c+2τs).
```
In particular FX<FQ, QW<FW, WX<FW: |τ|≤1/(2 sqrt(3)),
τ≥−1/(4 sqrt(3)), c≥1/2 and 0≤s≤1.

## Adjacent gaps: 01,07

The marks are any three of 03,05,14,47. Reflecting indices
by i↦−i modulo eight exchanges 03 with 05 and 14 with 47,
so we may take 05 and 14 marked and exactly one of 03,47.
Use
```
     B P C E F Q T S
     4 5 6 7 0 1 2 3.
```
The actual sites are X at 45, W at 56, Z at 34 and V at 12.
The FQ junction Y is vacant. Using h=XZ,
```
 Z=X+h(c(a,h),s(a,h)).
```
Use exactly the twelve primary low lengths of the full chart
of 1367: the seven above, XZ,PZ,FZ,QZ by reflection of the
W formulas (exchange B,P and F,Q), and
```
 WZ²=w²+h²+2wh(c(a,w)c(a,h)−s(a,w)s(a,h)).
```
There is **no** order test between h and w.

Both S and C are required, tested independently using r=PC or
r=BS. The backward formula is
```
 S=B+(r²/2)(Z−B)−r l(r) R(Z−B).
```
Each center has six distances to B,P,F,Q,X,W,Z excluding its
own junction. They must be low except that SF=03 may be 1.
If its squared interval contains one, the checker substitutes
a duplicate BP entry, imposing no rank condition on SF.
The other optional mark 47 does not occur in this test.

For each center trial require V with seven low distances to
the eight sites just constructed other than Q. Its other
support T=2 was not an added center. Use the entire range
0≤z≤2 for z=YV since Y is geometric only:
```
 V=Y−(z²/2)(Y−Q)−z l(z) R(Y−Q).
```
A primary box survives only if both center searches can pass
with V, even allowing unrelated parameter values within the
box. No perimeter filter or requirement of a second opposite
junction is used.

## Opposite gaps: 07,34

The four mark triples are represented by 03,05,14 under
i↦i+4 and i↦7−i modulo eight: the half-turn exchanges 03
with 47 and 05 with 14, while the reflection sends 05,14
to 27,36 and exchanges 03 with 47. Use
```
     B P C E F Q T S
     0 1 2 3 4 5 6 7.
```
Here X,Y,W,V are occupied at 01,45,12,56. The third mark
touches one of the unused vertices E,S. Half-turn interchange
of the bases swaps W,V and C,T and preserves every tested
condition, so take a≤b.

Put v=YV, k=l(a)+l(b)−L>0. Then
```
 V=Y+v(c(b,v),−s(b,v)),     XY=k.
```
Test sixteen primary low lengths. Besides the seven common
ones use PY=BY,XY,WY, the analogous V group YV,FV,BV,PV,XV,
and WV. In detail
```
 PY²=a²(1/4+σ²),
 WY²=k²−w(2k s(a,w)−w),    XV²=k²−v(2k s(b,v)−v),
 WV²=(w c(a,w)+v c(b,v))²+(k−w s(a,w)−v s(b,v))².
```
For FV,BV,PV half-turn the formulas of BW,FW,QW, replacing
(a,b,w,τ) by (b,a,v,σ). This gives the same strict
comparisons, including PY<BP. Also compare WY and XV to
XY using the signs of w−2k s(a,w) and v−2k s(b,v).

Now use C and T **together**. T has the forward formula of
C with P,W replaced by Q,V. For each center add seven low
distances to the original eight sites other than its own
junction. There is no other unit pair in these tests:
the possible step-three pairs CQ=25,TP=16 are unmarked,
and the other supports of W,V are P,Q. Require the squared
CT interval to meet 1+ab, since 26 is a diameter.

## Exact interval verification

Both checkers adapt the arithmetic and rank test of 1367.
They start with four variables (a,b,h,w) or (a,b,w,v)
on [0,1], using closed simultaneous bisections. Endpoints
are integers in units of 2^(−34); products use signed
128-bit arithmetic with outward rounding, and square-root
seeds are corrected by exact integer comparisons. Reject
a primary box if ab exceeds the four-direction bound 43/250,
and in the second chart if a>b is certified. By the
[factor-two bound](../n19-h7-four-pair-final-full-flanks-1318/theorem.md)
all seven low lengths lie in [1/128,1]. Reject impossible
ranges or a walk of seven strict comparisons, using disjoint
squared intervals and the stated strict orders. On the primary
entries also propagate zero-based lower ranks: along a strict
edge increase by at least one, and by at least j+1 if the
squared upper bound times 4^j is below the larger squared
lower bound. Reaching seven is impossible.

From primary depth d≥7, bisect the added low center chords
on [1/128,1] through depth d+2. In the adjacent chart each
accepted center interval is tested with the geometric chord
on [0,2] through depth twelve. In the opposite chart a
successful C interval must admit T. A failed necessary
extension excludes the box; otherwise bisect further down
to primary depth sixteen (adjacent) or seventeen (opposite).
Trials may overlap at closed endpoints. There are zero open
boxes in either chart.

Run GCC C++20 with assertions enabled:
```sh
for b in adjacent opposite; do
  g++ -std=c++20 -O3 "$b.cpp" -o "$b" || exit 1
done
(./adjacent && ./opposite) | diff -u receipt.txt -
```

