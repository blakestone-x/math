# Full marks across two crossing diameters in the nine-hull reduction

Consider a nineteen-point exactly-nine-distance counterexample to
Erdős–Pach #132 with nine strict hull vertices and exactly two hull
pairs at the second-largest distance. Normalize this length to one,
write D>1 for the global diameter, and call the seven lengths below
one low. A unit hull pair is a mark. A *full* pair of disjoint
diameters has two opposite sides of its quadrilateral marked.
The diameters necessarily cross.

**Theorem.** For the two all-supported rows below no full
pair is possible. The necessary labeled two-mark lists reduce
from 128 to 112 as follows. Counts are before identifying
reflections and are not counts of realizable shapes.

| Centers | Diameter graph | Eligible | Full | Remaining |
|---|---|---:|---:|---:|
| 9 | 04 05 16 27 38 | 28 | 4 | 24 |
| 8 | 04 15 26 37 | 44 | 4 | 40 |
| 8 | 04 15 26 37 38 | 28 | 4 | 24 |
| 8 | 04 15 26 37 48 | 28 | 4 | 24 |

We use the [missing-junction reduction](../n19-h9-two-second-pair-endpoint-reduction-1329/theorem.md)
for nine centers and the [sterile reduction](../n19-h9-two-second-pair-sterile-reduction-1342/theorem.md)
for eight centers. A center here is a hull vertex with a unit
contact to one of the other ten sites. A junction occupied between
successive centers is such an inner site with unit contacts to
both. Every inner site in either of these cases has at most two
contacts. The one-unsupported-site case is not used.

## Incidence data

In hull order label the vertices 0 through 8. In the nine-center
case with a missing junction, take the middle vertex of the
three-vertex diameter path as 0. Its neighbors are consecutive.
The remaining three disjoint diameters each cross both arms
and one another; hence three vertices lie on each remaining
side, and their partners are in the same order. This gives
diameters 04,05,16,27,38 and only junction 45 missing. For the
eight-center rows, 8 has no inner unit contact, and all eight
junctions between cyclically consecutive centers 0 through 7
are occupied.

For each diameter graph G the checker tries all two-element
subsets of nondiameter hull pairs. Disjoint noncrossing diameter
and unit pairs require both diagonals to be diameters, and two
such unit pairs need at least one diameter diagonal, by the strict
diagonal-sum inequality. The [fan theorem](../n19-h6-diameter-fan-1198/theorem.md)
forbids a unit neighbor strictly between two diameter-or-unit
neighbors in angular order when that intermediate neighbor
is a center. The order at each vertex starts at the next hull
vertex and runs cyclically. If 8 has no diameter, it cannot
belong to both marks: otherwise it lies in every center's
closed unit disk, on two of the circles. By the cyclic contact
geometry it would have to be their boundary junction, already
occupied by a different site.

We use three tests below. All start from hull sites in clockwise
order B,P,F,Q with BF=PQ=D, BQ=PF=1. Put a=BP and b=FQ.
For the first two tests X,Y are the occupied junctions of BP
and FQ respectively. No assumption is made that XY is an
inner diameter or that any particular low length is the largest.

## Formulas for a full pair

Write
```
 l(z)=sqrt(1−z²/4),     L=l(a−b),       p=D²−1=ab,
 R=l(a)+l(b)−L,         K=(1+R)(1/2−p/(8(1+l(a))(1+l(b))))/(L+l(a)+l(b)−1),
 tₓ=(2a−b)/(4(L+l(a))), tᵧ=(2b−a)/(4(L+l(b))).
```
In a frame with B=(0,0), P=(a,0), one has
```
 F=((a+b)/2,−L),    Q=((a−b)/2,−L),
 X=(a/2,−l(a)),     Y=(a/2,−L+l(b)).
```
Indeed F,Q are reflections about the perpendicular bisector of
BP by the exchanged radii and their common side of BP. Their
order follows from BF>PF. Subtracting squared lengths yields
p=ab. The other signs for X or Y violate the hull-inner bound
one. In particular XY=R, and by rationalizing as in the
[full-trapezoid calculation](../n19-h7-four-pair-final-full-flanks-1318/theorem.md),
```
 XY²=1−pK,       FX²=QX²=b²(1/4+tₓ²),      PY²=BY²=a²(1/4+tᵧ²).
```
In particular FX<b and PY<a since |tₓ|,|tᵧ|≤1/(2 sqrt(3)).
The formulas retain the same algebraic meaning if Y is only an
auxiliary circle intersection, not an actual site; its distances
must then be omitted from the low lengths.

## Wing test

The full pairs 03,48 and 06,15 in the nine-center row are
reflections. For 03,48 put
```
           (B,P,F,Q,A,U) = (0,8,4,3,5,2).
```
Here and below a reflection of the plane makes the indicated
order clockwise. BA=D is the additional arm, with A between
P and F. The junction AF is **not** assumed occupied.
Instead Z is the junction QU, following Y clockwise on the
unit circle about Q. It is at distance one from Q and at low
distances from B,P,A,F,X,Y. This uses the exact two contacts
of Z, not any assumption about the intermediate single sites.

Use the bisector frame of the linked full-trapezoid calculation:
```
 g=FA,  s=g/(2D),   c=sqrt(1−s²), H=(a+b)/(2D), k=L/D,
 u=Hc+ks, v=kc−Hs, e=(u,v), f=(v,−u),
 X₀=e/2+tₓf,   Y₀=e/2+tᵧf,
 B=0, F=(Dc,−g/2), A=(Dc,g/2), P=ae, Q=F−be,
 X=F−bX₀,     Y=aY₀.
```
These are the preceding coordinates rotated so BF,BA are
symmetric about the horizontal axis; e points from B toward
P, so F=D(He+kf). For the four low lengths involving A
other than g, direct subtraction gives
```
 AQ²=g²+b²+2gbv,     AX²=g²+FX²+2gb(X₀)y,
 1−AP²=2agv,         1−AY²=2ag(Y₀)y.
```
Here (V)y denotes the vertical component. The variables are
x,y,h,w in [0,1], with h=max(a,b,g), w=YZ and
```
   (a,b,g)/h = (1,y,x), (x,1,y), or (x,y,1).
```
As in the linked calculation, also compare the squared lengths
BP,FQ,FX,PY,FA,AQ,AX divided by h² and the deficits from one
of squared XY,AP,AY divided by h², reversing order for deficits.
The three extra comparisons use the signs of
```
 (AP²−AY²)/(2ag)  = (Y₀)y−v,
 (AX²−AQ²)/(bh)   = (b/h)(|X₀|²−1)+2(g/h)((X₀)y−v),
 (FA²−AX²)/(bh)   = −(b/h)|X₀|²−2(g/h)(X₀)y.
```
All canceled variables are positive for actual configurations.
With J denoting counterclockwise quarter-turn, the final point is
```
      Z=Y−(w²/2)(Y−Q)−w l(w) J(Y−Q).
```
Indeed the contact arcs follow center order, clockwise on their
unit circles, and are shorter than a semicircle. The six extra
low lengths are YZ,BZ,AZ,FZ,XZ,PZ.

## Joint test

Here both X and Y have flanking junctions on both sides.
Write W for the next junction on the circle about P after
X, and Z for the preceding one on the circle about B. Likewise
U precedes Y on the circle about F and V follows Y on the
circle about Q. Each is an actual double contact. The four
additional centers at these junctions are distinct, different
from the four corners and have no diameter or unit pair to
any corner. Thus each has low distances to all ten sites
B,P,F,Q,X,Y,W,Z,U,V except its own junction. This is checked
from labels, not inferred from the trapezoid alone.

Choose the smaller base at BP, so a≤b, and by reflection
and exchange B with P and F with Q if needed take w=XW≥h=XZ.
These choices are allowed because all four additional centers
satisfy the same stated tests. In the initial horizontal frame,
put
```
 c(a,t)=l(a)l(t)−at/4,   s(a,t)=(l(a)t+a l(t))/2.
 W=X+w(−c(a,w),s(a,w)),  Z=X+h(c(a,h),s(a,h)).
```
This is the same unit-circle rotation as in the wing test.
The second pair U,V has the analogous displacements from Y with
a replaced by b, U to the left and V to the right and both
vertical components negated. Test both assignments of the
sorted Y-distances to U,V.

In the side test use the five basic squared lengths BP,FQ,FX,PY,XY
and eleven more as follows. Write c=c(a,w), s=s(a,w) in the
W row. Subtraction gives
```
 WX²=w²,  BW²=1−2awc,   WY²=R²−w(2Rs−w),
 WF²=FX²+w²+bw(c+2tₓs), WQ²=FX²+w²+bw(−c+2tₓs).
```
For Z use h and exchange B,P and F,Q in these expressions.
Finally WZ²=w²+h²+2wh(c(a,w)c(a,h)−s(a,w)s(a,h)).
In addition to disjoint squared intervals use WQ<WF, ZF<ZQ
and the factored comparisons of WF with WX and WY with XY
and their reflected counterparts. In particular c(a,w)>0.
The side computation also applies around Y with the bases
exchanged by a half-turn and, if necessary, reflection.

Bisect all four variables a,b,h,w down to depth eleven unless
already excluded. Join surviving boxes in pairs where the
base intervals match after exchange. A true pair on a dyadic
boundary is covered: the bisections are closed and one can
choose the same interval for each shared coordinate on both
sides. In the joined test use 31 squared lengths (the five basic
ones, eleven from each side and four cross-distances from
W,Z to U,V). The four cross terms have vertical difference
R minus both vertical displacement magnitudes, and horizontal
difference given by adding magnitudes on opposite sides or
subtracting on the same side.

Finally require the next center C after P, sharing W with P,
and the preceding center E before F, sharing U with F.
At W the outward unit normal W−P rotates clockwise to W−C;
at U reverse the rotation from U−F to U−E. Thus
```
 C=P+(r²/2)(W−P)+r l(r) J(W−P),     r=CP,
 E=F+(z²/2)(U−F)−z l(z) J(U−F),     z=EF.
```
The rotations are the exterior normal turns at transverse
junctions of the disk intersection, strictly below π. The
nine low squared distances of each new center are tested with
the 31 entries above. Each accepted r interval must have
some accepted z interval with CE≥1/128. We impose no stronger
requirement on CE and do not require all the other new lengths
for both centers to be jointly compatible. This relaxation
suffices. Both searches start from [0,1] and bisect to depth
fourteen or close earlier. No further splitting of the joined
boxes is needed.

## Sterile-corner test

In the eight-center row with extra diameter 38 and marks 03,48
put
```
         (B,P,F,Q,A)=(3,4,8,0,7).
```
The row with extra diameter 48 and marks 38,47 is its reflection
under i↦7−i modulo 9. We have BA=D and X at BP, but F has
no spoke, so **Y is not used**. Instead E is the occupied
junction AQ, and Z is the junction between P and vertex 5
(in the displayed labeling) following X on P's arc.

Use the wing frame, the same three scale charts, and w=XZ.
The first seven low lengths are BP,FQ,FX,FA,AQ,AX,AP with
the same within-block and factored comparisons except those
involving Y. Write q=AQ. We have q>b: indeed AP<1 gives
v>0 and q²=g²+b²+2gbv. Define
```
 d=q/2,     j=p/(2q),    i=d−j,    e₀=sqrt(1−d²),    f₀=sqrt(1−i²),
 t=(d+i)/(e₀+f₀),       r²=j²(1+t²).
```
In particular 0<j<a/2<1/2. For the angle AQB the cosine is
i by the cosine law; for AQE it is d. Both E and B are on
the same side of AQ: otherwise angle BQE is the sum of those
angles, greater than 120 degrees since i<d<1/2 and less than
240 degrees since i>−1/2. This contradicts BE≤1. In the
clockwise order B,P,A,F,Q the turn from QB toward QA is
clockwise. Therefore QE is obtained from QB by clockwise
rotation through δ=asin(d)−asin(i)>0. Since f₀−e₀=jt,
```
  2(1−cos δ)=r²,     sin δ=j(e₀+dt),
  E=(r²/2)Q + j(e₀+dt)J(Q).
```
The four added low lengths are BE=r, EP, EF, EX. Finally
take Z=X−(w²/2)(X−P)−w l(w)J(X−P) and add XZ, BZ, AZ,
FZ, EZ, QZ. All these are low by the exact double contacts.

## Rank tests and replay

The [factor-two lemma](../n19-h7-four-pair-final-full-flanks-1318/theorem.md)
gives a lower bound 1/128 on every length and ensures that for
two positive low lengths u<v with 4^k u²<v² their low ranks
differ by at least k+1. The checkers reject a certified range
violation or eight strictly ordered low lengths. The latter
test builds edges for disjoint squared intervals and the stated
extra strict comparisons; a walk of seven strict comparisons
is impossible. At the initial rank stages the checkers also
propagate lower bounds on zero-based ranks, initially zero,
along strict edges, increasing by the ratio gaps when certified;
a lower bound at least seven excludes a box. Stopping propagation
early is harmless. The final center search in the joint test
just takes disjoint squared intervals greedily by increasing
right endpoint; any eight suffice.

Use positive variables at actual configurations even where
their closed boxes include zero. Every nonterminal bisection
splits each search coordinate into equal closed halves. Both
wing variants use depth at most fourteen. The sterile-corner
calculation intersects the q² enclosure with [1/16384,1]
and bounds j above by a/2 with outward rounding. Arithmetic
uses integer endpoints in units of 2^(-34), signed 128-bit
products, only positive denominator intervals and square-root
seeds corrected by exact integer comparison.

The wing and sterile-corner checks take 1,164,933 and 2,585,343
leaves respectively. The joint side test has 2,235,946 leaves
including 52,983 for joining. After matching bases and testing
the two alignments, the 649,484 paired visits leave 3,808
requiring the two extra centers, none unresolved. These counts
are visits with boundary overlap, not geometric solutions.

For the mask-to-test correspondence, the script prints each
full mark pair with its test. The joint cases have BP and FQ
as oriented consecutive center pairs with the four other centers
identified by taking the predecessor of B, successor of P,
predecessor of F and successor of Q. The checker verifies all
six required junctions and absence of any further diameter to
a corner from the four additional centers. No further marks
exist because both are already on the full pair.

Run Python 3 and GCC C++20 with assertions enabled:
```sh
python3 masks.py > actual.txt
for c in wing sterile joint; do
    g++ -std=c++20 -O3 "$c.cpp" -o "$c" && "./$c" >> actual.txt || exit 1
done
diff -u receipt.txt actual.txt
```
No exclusion of the 112 other labeled rows is inferred here.
