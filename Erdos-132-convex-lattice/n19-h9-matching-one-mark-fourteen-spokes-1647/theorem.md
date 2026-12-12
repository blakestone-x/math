# Exactly one matched-center mark forces fourteen spokes

**Theorem.** In a nineteen-point exactly-nine-distance counterexample
to Erdős–Pach #132 with nine strict hull vertices, suppose there are
six spoke centers and their induced diameter graph consists of exactly
three disjoint edges. If exactly one pair of centers is at the
second-largest distance, then there are exactly six hull pairs and
fourteen spokes at that distance. All ten nonvertices are supported.

Here normalize the second length to one. A mark is a unit hull pair;
a spoke is a unit pair meeting a nonvertex. A center is a hull vertex
with a spoke. Let D be diameter, p=D²−1, and call lengths below one
low. As in [1632](../n19-h9-matching-augmented-junctions-1632/theorem.md)
we have p≤1/3, seven low lengths in [1/128,1) with successive ratios
through one at most two, full support in this one-center-mark case,
and exactly twenty unit pairs.

## The twelve seven-mark labels

By [the outside-fan reduction](../n19-h9-matching-outside-fan-1644/theorem.md)
there are six or seven marks. Use its last 39 receipt rows, with
clockwise hull indices 0,…,8. In each of the twelve rows with
seven marks the noncenters are 0,1,5, the diameters 26,37,48,
the marks 04,05,15,16,25,58 and one of 27,36,38,47. Three of
the four junctions for center pairs 23,34,67,78 are occupied by
nonvertices: the vacancy word includes center indices 2 and 5
and one other, in center order 2,3,4,6,7,8. In particular either
67,78 or 23,34 are both occupied. By reflection of the hull
labels i↦1−i modulo nine and of the picture if necessary, take
67,78 occupied. This preserves the stipulated choices of marks,
though it need not preserve the extra vacancy.

Use these names in clockwise hull order:

```
       8 0 1 2 3 4 5 6 7
       A E F B M C X Q R
```

The centers in order are A,B,M,C,Q,R with AC=BQ=RM=D.
The sole center mark is one of BR,MQ,MA,CR. The disk arcs
about the centers are positive and short in center order,
with two contacts at every junction. X is itself the AB
junction since XA=XB=1 and all its other center distances
are low. Let Z and J be the occupied junctions at RA and QR.

## Four-ray chart

Set X=(0,0), E=(1,0). The unit rays XA,XE,XF,XB turn clockwise
in that order over less than 60° by convexity and AB<1.
Write the successive angles as α,ω,β with chords a=AE,
z=EF, b=FB. Put s=XC=2 sin(φ/2), t=XQ=2 sin(ψ/2)
for 0<φ,ψ<60°. With rot a positive quarter-turn use
```
 c(r)=sqrt(1−r²/4),
 turn(V,r)=(1−r²/2)V+r c(r)rot(V),
 chord(v,w)=v c(w)+w c(v).
```
The second formula rotates by 2 arcsin(r/2); the third
gives the chord of two successive angles. In particular
AF=chord(a,z), BE=chord(b,z), AB=chord(AF,b).
By EC=FQ=1 and clockwise X,E,C and X,Q,F,
```
 A=turn(E,a), F=turn(E,−z), B=turn(E,−BE),
 C=(s²/2,−s c(s)), Q=turn((t²/2,t c(t)),−z).
```
Thus the two diameters AC,BQ give
```
 p=2as cos((α−φ)/2)=2bt cos((β−ψ)/2).
```
Each expression increases in either angle separately: the
derivative of sin(α/2)cos((α−φ)/2) with respect to α is
cos(α−φ/2)/2>0, and similarly for the other variable.

Temporarily order the two parameter pairs (a,s),(b,t) so
a≤b, hence t≤s. Use free parameters x=a/b,b,s,z.
Recover t by
```
 f=p/(2b)=xs(c(a)c(s)+as/4),
 m=b/2−f=sin(β/2−ψ), k=sqrt(1−m²)=cos(β/2−ψ),
 c(t)=sqrt((1+c(b)k+bm/2)/2),
 t=(bk/2−c(b)m)/c(t),
```
where −60°<β/2−ψ<30°. Restore the actual assignment
before constructing the coordinates: mode 0 uses these
pairs directly; mode 1 exchanges them. This is needed
because the choice of occupied junctions has already used
the reflection. The initial lows are
```
    AE,FB,AF,BE,AB,CQ,EF,XC,XQ,AQ,BC,FC,EQ.
```

## Completion and low tests

1. Z=A+turn(X−A,h), h=XZ. At A we traverse the short
   arc from the following-center junction to the previous
   one, counterclockwise.
2. R=Z+turn(A−Z,r), r=AR. The turn from the later to
   the earlier support at Z is counterclockwise by outward
   normal order.
3. With V=(R−Q)/|R−Q| use J=(Q+R)/2−c(|QR|)rot(V),
   the right intersection for clockwise center order.
4. Put G=D(B−R)/|B−R|. Use M=R+turn(G,−y) for a chord
   y of directions in [0,2] with y²≤2. Indeed RB turns
   clockwise toward RM in strict hull order, and the
   angle is acute since BM<1<RM.

Append distances to previous sites as low except unit
contacts ZA,RZ,JQ,JR, the diameter MR, and possible
marks BR,CR,MA,MQ. When a possible mark interval meets
one, its low measurement is replaced by a duplicate r²,
without imposing that multiple marks coexist. This is
a relaxation. The actual RB length, not that replacement,
is used in G. All distances from J and Z to noncontacts
are low by their exact double supports and nonvertex
status. There are at most 13+6+7+7+9=42 entries in 56 slots.

Clip squared lows to [1/16384,1]. The smallest upper
endpoint bounds the first low square from above. From
a bound H the next is at most 4H and at most each upper
endpoint of an interval starting strictly above H, since
its rank must be later. The seventh bound must cover all
lower endpoints and four times it must reach one.

## Exhaustion

Use [1/128,1] for x,b,s,z (including the ratio since b≤1)
and h,r. Enforce 3p≤1, the low bounds, m in [−1,1],
c(t) in [sqrt(3)/2,1] and t≤s before exchange. Clip V to
[−1,1] and G to [−2,2] componentwise, and RB² to
[1/16384,1]. Bisect the four free parameters together to
depth 12. At primary depth d≥5 try h to binary depth d+1.
At h leaves when d≥8 try r to depth d+1. At surviving r
leaves add J and try y to depth d+2. Retain endpoints;
rejection requires exhausting all alternatives. Success in
an extension only permits further primary subdivision.

Intervals use integer endpoints scaled by 2^34. Products
and positive reciprocals round outward using signed 128-bit
intermediates and C++20 signed shifts. Integer comparisons
correct square-root seeds to enclose the square root of
the nonnegative part. Bounds below 2^61 in magnitude upon
narrowing leave endpoint sums and differences in signed
64-bit range.

With assertions enabled:
```sh
g++ -std=c++20 -O3 ranks.cpp -o ranks
./ranks > actual.txt
diff -u replay.txt actual.txt
```
All 3,049,112 terminal primary boxes close. Thus none of
the twelve seven-mark labels survives. The other 27 labels,
all with six marks, are not tested here.
