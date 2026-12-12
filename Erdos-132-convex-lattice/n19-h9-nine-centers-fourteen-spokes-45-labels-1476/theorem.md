# Nine centers and fourteen spokes: 72 labels reduce to 45

**Theorem.** In a nineteen-point exactly-nine-distance
counterexample to Erdős–Pach #132 with nine strict hull
vertices, all nine serving as spoke centers, and fourteen spokes,
at most **45** of the 72 necessary labels of
[1469](../n19-h9-nine-centers-six-marks-fourteen-spokes-72-labels-1469/theorem.md)
remain. Each has the third-mark configuration described
below. These 45 are not asserted realizable.

## Setup and assignment

Normalize the second-largest length to one, write D for the
diameter, p=D²−1 and m for the minimum. Use the hypotheses
and conclusions of 1469. All distances among the ten
nonvertices are low (below one). There are six unit pairs
among hull vertices, called marks.

At fourteen spokes the ten nonvertices are supported, with
exactly four occupied junctions. Each such junction has unit
spokes precisely to its two indicated centers, consecutive in
cyclic hull order. Every center has a diameter partner. The
seven low lengths are in [1/128,1) by the rich factor-two
bound, and the weak gap gives
```
                 m ≥ w = p/(sqrt(3/4+p)+sqrt(3/4)).
```
Four disjoint diameters inducing at most five diameter edges
are checked in every label, so p<.21 by sparse-four packing
in [1431](../n19-h9-five-second-pairs-nine-center-excluded-1431/theorem.md). No assumptions are made on the locations of singles.

The Python verifier assigns each label once. The orientation
in the following words may be chosen by reflection. We give
all high pairs (diameter or unit) within each specified hull
word; other pairs there are low. Write J for counterclockwise
quarter-turn and set
```
  l(z)=sqrt(1−z²/4),     rot(v,z)=(1−z²/2)v+z l(z) Jv.
```
This rotates by signed angle 2 asin(z/2). The adjacent directions
toward hull vertices from a fixed hull vertex occur in cyclic
order in an open half-plane, which fixes rotation signs.

## A third mark and a diameter partner (45 labels)

Take B,P,E,F,Q clockwise with diameters BF,PQ and marks
BQ,PF,BE. BP and EF are occupied at X and V, respectively.
FQ is vacant and Q has no occupied junction with B,P,E.
Thus any site W on a spoke of Q has low distances to B,P,E,F
and is different from X,V. E has a diameter partner outside
these five letters.

These 45 assignments are **open**; we do not test the
geometry of this configuration here.

## One marked corner and another spoke (24 labels)

Take B,P,E,F,Q **counterclockwise**, with BF=PQ=D, BQ=1
and BE=ρ. In halfD (14 labels) ρ=D; in halfU (10) ρ=1.
In particular PF is low. Both BP and FQ are occupied at X,Y.
E has no occupied junction with the other four. Choose a
site W on any E spoke; it has low distances to B,P,F,Q,X,Y.

Use the one-mark coordinates and strict inequalities from
[1404](../n19-h9-four-second-pairs-sixteen-spoke-eight-center-excluded-1404/theorem.md),
section “Single marks with only three junctions,” retaining
only the two corner junctions. With a=BP,b=FQ and u=p/(ab),
Ptolemy gives 0<u<1 since D²≤ab+PF. Put
```
 i=(a−ub)/2,   j=(b−ua)/2,   g=sqrt(1−i²),   k=sqrt(1−j²),
 B=(1,0),   Q=(0,0),   P=(1−ai,ag),    F=(bj,bk),
 t=(a/2+i)/(l(a)+g),   M=(1+t²)/4,
 X=((ub)² M/2, (ub/2)(l(a)+at/2)).
```
Obtain Y by exchanging a,b in X and reflecting the first
coordinate about 1/2. The eight primary low lengths are
BP,FQ,QX,FX,BY,PY,PF,XY. Here QX²=(ub)²M, and BY² follows
by exchange. Also
```
 PF²=1−2ab(gk−ji−u),    XY²=1−2 X·(Y−B).
```
The comparisons QX<FX and BY<PY are four-corner facts from
[1358](../n19-h9-two-second-pair-complete-1358/theorem.md)
as used in 1404. They do not need a third occupied junction.

Extend first by E, then by W:
```
       v=rot((F−B)/D,−z),         E=B+ρ v,      0≤z≤1,
       W=E+rot(−v,r),                         −1≤r≤1.
```
E precedes F in the counterclockwise fan at B. The chord
ranges follow from EF²=(D−ρ)²+Dρ z²<1 and
BW²=(ρ−1)²+ρ r²<1. Include EP,EF,EQ,EX,EY and then the
six stated low entries at W.

## Two full pairs sharing the pivot (3 labels)

Here the diameter list is 04 05 16 27 38. Read the seven
letters B,P,U,E,F,Q,T in clockwise order: 0,1,3,4,5,6,8
or the images of those labels under negation modulo nine.
The only high pairs in this word are
```
        BF=PQ=BE=TU=D,         BQ=PF=BU=TE=1.
```
The pairs BPFQ and BTEU are full, but in opposite orientations.
Let a=BP, b=FQ, c=BT, d=EU. Then p=ab=cd. In both tests
FQ is occupied at X. In fork0 the second junction Z is at EU;
in fork1 it is at BT.

Write t=EF/D so 0<t<1. Use p<1/6 as in 1469 for this
diameter graph. The two arms at B have turn 2 asin(t/2),
and each of the three other diameters crosses both arms.
No such direction lies inside the smaller arm interval modulo
π: the parallel through B would separate the open arms.
The other four gaps are between components and each at
least δ=2 acos(1/D)=2 atan(sqrt(p)). Hence
```
    2 asin(t/2)+4δ ≤ π,      t(1+p)² ≤ 2(1−6p+p²),
```
using the cosine of 4 atan(sqrt(p)).

With F on the positive horizontal axis and B at the origin,
write
```
 F=(D,0),       E=rot(F,t),
 e=((a+b)/2,l(a−b))/D,      f=((c+d)E/2−l(c−d) JE)/D²,
 P=a e,   Q=F−b e,          T=c f,   U=E−d f.
```
Indeed E precedes F about B. The full-pair frame makes e
the unit direction of BP, counterclockwise from BF, and
f the unit direction of BT, clockwise from BE. The occupied
junctions from the same frames are
```
 X=F−(b/2)e+l(b) Je,
 Z=E−(d/2)f−l(d) Jf    (fork0),   or   Z=(c/2)f+l(c) Jf    (fork1).
```
Use all 24 low distances on these nine sites: omit only
the eight high hull pairs and four unit spokes.

In fork0 the center T has no occupied junction with the other
six displayed hull vertices. Take any T-contact W, which has
low distances to those six and X,Z. Its representation
```
           W=T+rot(E−T,z),      −1≤z≤1
```
uses the same signed rotation function, with z in range
since TE=1 gives EW²=z²<1. Fork1 requires no further site.

For both tests let h=max(a,b,c,d). The lists for
(a,b,c,d)/h are exactly covered by
```
   (1,uv,u,v),  (uv,1,v,u),  (u,v,1,uv),  (v,u,uv,1)
```
with 0≤u,v≤1, by ab=cd. These are the four width cases
in code order. The minimum width is h u v.

## Verification

Use Python 3.10+ and GCC C++20 with assertions enabled:
```sh
python3 masks.py ../n19-h9-nine-centers-six-marks-fourteen-spokes-72-labels-1469/receipt.txt > actual.txt
g++ -O3 -std=c++20 verify.cpp -o verify
./verify >> actual.txt
diff -u receipt.txt actual.txt
```

The first three fields of each assignment line are diameter
edges, vacancies and marks, all read in pairs. The test and
its ordered word follow, then `open` on each third-mark
assignment. The program requires exactly 72
different input rows. It checks the incidences above in either
cyclic orientation, without presuming an additional unit contact.

The numerical replay uses the outward integer intervals of
1469, scaled by 2^34, signed 128-bit products and integer
correction of square-root seeds. Each low length must lie
in [max(w,1/128),1], with one included for the interval
relaxation. Disjoint squared intervals and stated strict
comparisons give directed edges. A chain of eight low levels
is impossible. On primary entries propagate factor-two rank
bounds as in 1469. An enclosing interval's strict comparisons
remain valid after subdivision because the indices of the
lengths in each extension are fixed.

Use closed simultaneous primary bisections. An extension at
depth is only a local possibility; subdivision of the primary
box continues unless all extension choices fail. In the table
j is primary depth. Each extension variable uses its full
stated interval; extension depths are counted from zero.

| Test | Primary domain | Cap | First extension | Second extension |
|---|---|---:|---|---|
| halfD, halfU | a,b in [1/128,1], u in [0,1] | 16 | j≥6, depth j+3 | depth j+4 |
| fork0 | h in [1/128,1], u,v,t in [0,1] | 12 | j≥8, depth j+3 | none |
| fork1 | same as fork0 | 12 | none | none |

The numbers of terminal primary boxes were 147,449 for halfD,
122,347 for halfU, 5,189,884 for fork0 and 4,733,074 for fork1.
Of the 10,192,754 boxes none are open. This excludes the 24
half assignments and three fork assignments, leaving only
the 45 third-mark labels.
