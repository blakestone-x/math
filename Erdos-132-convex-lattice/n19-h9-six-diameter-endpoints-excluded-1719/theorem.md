# Nine strict hull vertices exclude six diameter endpoints

**Theorem.** In the exactly-nine-distance nineteen-point
counterexample setting of Erdős–Pach #132, with nine
strict hull vertices, exactly six sites incident with
diameter pairs are impossible.

This completes one diameter-endpoint count at this hull
size. It does not exclude other counts, settle the whole
nineteen-point case or assume that every diameter endpoint
has a contact to a nonvertex.

## Reduction to seventeen labeled assignments

Normalize the second length to one. Use the setup of
[1710](../n19-h9-six-diameter-endpoints-strict-gap-1710/theorem.md).
Assume six active sites (diameter endpoints). Write D for
the diameter, p=D²−1 and m for the minimum. The seven
low lengths below one are at least 1/128 and have
successive ratios through one at most two. Every length
except D occurs at least twenty times. By 1710
```
                     p > m²+sqrt(3)m.
```

The inactive sites are three strict hull vertices and
the ten nonvertices. The former have a two-edge unit path,
both edges crossing all diameters. Its common endpoint
is 0 and the other two are v,v+1 in cyclic order, taking
2≤v≤4 by reflection. All distances touching inactive
sites are at most one, and those from nonvertices to
any other inactive site are low. A nonvertex is supported
if it has a unit contact, necessarily to an active vertex.
Each has zero, one or two. Let t count unsupported sites,
j doubles (nonvertices with two contacts), and e marks
(unit hull pairs). Then
```
                   j ≥ 10−e+t.
```
Use [1714](../n19-h9-six-endpoint-full-support-excluded-1714/theorem.md)
for t≥1.

On the six active vertices the crossing diameter graph is
a forest with no isolates. Three edges would be exactly
the graph ruled out by
[1706](../n19-h9-three-disjoint-diameters-excluded-1706/theorem.md).
At four or five edges omit P₄ + P₂ and P₆ by
[1711](../n19-h9-six-endpoint-path-forests-excluded-1711/theorem.md).
There are two disjoint diameters: a star would have a
single vertex in one block, no active marks and at most
six hull marks. Only its pivot and two outer leaves could
supply nonvertex contacts by the fan bound of 1710;
even two leaves could supply at most one common double
as their other unit intersection is more than one away.
Thus j≥5 would be impossible. Hence D<4/3 by the
two-diameter and one inactive line bound in 1714.

Apply 1710's reduced-arc argument **before excluding any
pivot slots**. Its positivity proof uses just D(D−1)<1.
Intermediate leaves of diameter fans are deleted from the
disk list. All remaining active disks supply positive
arcs of the intersection, in hull order, with no triple
junction. The possible doubles occupy distinct slots
between successive remaining sites within each block.
No deletion here removes a hull letter from distance
tests.

The ledger starts with exactly the hull enumeration of
1710 (all four- and five-edge possibilities, strict
diagonal tests, inactive degree bounds). Use **all**
same-block slots, including flanks, even though the
size of the nonflank subset is checked as a consistency
test. Omit the two path types above: at maximum degree
two, five edges mean P₆, and at four edges two adjacent
degree-two vertices mean P₄ + P₂. Choose every slot set
of size at least 11−e. If its supports include all six
active vertices discard it by
[1699](../n19-h9-six-diameter-endpoints-at-most-five-centers-1699/theorem.md).

The seventeen remaining labels all have
```
        e=8,     j=3,     t=1.
```
The counts by diameter degree list are 111113: two,
111122: eleven, 111223: four. The checker also verifies
the cap on active minimum pairs used next.

## A lower bound without full support

Let B₀ consist of the twelve inactive sites other than
the unique unsupported nonvertex T. They are exposed in
the intersection of all unit disks at hull vertices, using
the two inactive unit edges for the three inactive hull
vertices. Hence m≤π/12<11/42 by the perimeter bound.
Their internal minimum pairs are sides, at most twelve:
the chosen unit normals at the endpoints differ by at
most D+m<sqrt(3), so an intervening site on the shorter
normal turn would see the minimum chord under more than
60°, as in 1714. The exclusive-partner test of 1714
applies with m<11/42, D<4/3 and the strict gap. Thus
within the active vertices a minimum joins leaves with
the same diameter partner. For each active vertex with
r leaf neighbors count max(0,r−1) possible minima, since
the neighbors occupy a short arc. The ledger checks that
the sum is at most two in every label.

At most five minima join T to B₀. Six would require
all six angles of 60° around T, producing a regular
hexagon whose sides are minima. These sides would all
be sides of the twelve-site polygon on B₀, which cannot
contain a proper cycle. More than six is impossible by
minimum angular separation.

Since 12+2+5=19, a minimum joins some active vertex to an
inactive one. Compare through its inactive endpoint to a
diameter partner. This gives the required bounds
```
             D−1 ≤ m < 11/42,      D < 53/42.
```

## Incidences used

For each label read seven selected hull vertices clockwise
in order X,Q,A,E,F,B,C, allowing reflection. The three
inactive ones are X=0,E,F. Their complete high pairs
among the seven are
```
         AC=BQ=D,   XA=XE=XF=XB=EC=FQ=1,
         AB,CQ low or unit.
```
All unlisted pairs are low. Here is the additional
requirement, always involving **two genuine nonvertex
doubles** W,Z:

* Kind 1 (eight labels): W is supported by Q,A. Site Z
  has support Y=B or Y=C and an additional active support
  R outside the seven selected letters.
* Kind 0 (nine labels): W is supported by B and a site
  outside the seven. Site Z is supported by Y=C and an
  additional active support R outside the seven.

In both cases R lies strictly between B and C in the
chosen order. At least one of RA,RQ is D. Each can be
low, one or D subject to this condition. R is low to
X,E,F,B,C. In kind 1 RW is low; in kind 0 we impose no
RW condition, since the other support of W might be R.
All noncontact distances of W,Z to the seven are low,
as is WZ.

Receipt fields are diameter pairs, marks, occupied
nonvertex slots, kind, the word XQAEFBCYR (Y repeats
one letter) and the two used slots. Read the pair lists
in digit pairs. The extra incidences are checked in
masks.py, not inferred from a count alone.

## Four unit rays and two short turns

Use the four-ray calculation of
[1647](../n19-h9-matching-one-mark-fourteen-spokes-1647/theorem.md),
not its completion or diameter bound. Put X=(0,0),
E=(1,0). The rays to A,E,F,B turn clockwise over at
most 60° by AB≤1; write a,z,b for their successive
angle chords, namely AE,EF,FB, and s=XC, t₀=XQ.
Write J for positive quarter-turn and
```
 c(r)=sqrt(1−r²/4),   H(r,u)=r c(u)+u c(r),
 turn(V,r)=(1−r²/2)V+r c(r) J V.
```
Then AF=H(a,z), BE=H(b,z), AB=H(AF,b), and
```
 A=turn(E,a),   F=turn(E,−z),   B=turn(E,−BE),
 C=(s²/2,−s c(s)),   Q=turn((t₀²/2,t₀ c(t₀)),−z).
```
In particular C is on the clockwise side of XE and
Q on the counterclockwise side of XF. The equal diameter
squares give
```
      p/2 = as(c(a)c(s)+as/4) = bt₀(c(b)c(t₀)+bt₀/4).
```
As in 1647 this function is increasing in each argument
on (0,1]. Temporarily order the two pairs so a≤b and
therefore t₀≤s. Use x=a/b,b,s,z as primary variables.
Recover t₀ by
```
 f=p/(2b)=xs(c(a)c(s)+as/4),   n=b/2−f,   k=sqrt(1−n²),
 c(t₀)=sqrt((1+c(b)k+bn/2)/2),   t₀=(bk/2−c(b)n)/c(t₀).
```
Indeed n=sin(β/2−ψ) for angle chords b,t₀ of β,ψ
in (0,60°), respectively. Its cosine is positive.
Keep the ordered assignment in mode 0 and swap the
pairs back in mode 1. This is separate from the
incidence reflection.

Use the thirteen squared measurements of
```
     AE FB AF BE AB CQ EF XC XQ AQ BC FC EQ.
```
Replace either optional squared interval AB²,CQ² by a
duplicate AE² if it meets one.

In kind 1 construct W directly as the clockwise support
junction
```
     W=(Q+A)/2−c(|AQ|) J(A−Q)/|AQ|.
```
In kind 0 construct W by the following contact formula
at B; in both kinds construct Z by this formula at Y:
```
     contact(Y,h)=Y+turn(O−Y,σh),
          Y=B: O=X, σ=−1;      Y=C: O=E, σ=+1.
```
Here h is the distance to O, low in each case. On the
B circle, X is an intersection with the unit circle at A.
The turn must go into the A disk, clockwise since
det(X−B,A−B)<0. On the C circle, E is an intersection
with the unit circle at X; the turn goes into X's disk,
counterclockwise since det(E−C,X−C)>0. These disk cuts
are short, so the signs are unambiguous.

Finally, with r=YR low,
```
                  R=Z+turn(Y−Z,σr).
```
This follows from the clockwise order of the outward
normals at the actual double Z: R immediately follows B
when paired with B, and immediately precedes C when
paired with C. The order refers to the reduced disk
list, not to actual hull adjacency.

Append the stated lows to the seven for W, then Z,
including WZ. For R, require at least one of the two
intervals RA²,RQ² to overlap the interval for D².
Whenever either overlaps that interval or contains
one, use a duplicate r² in its slot. Append the other
required lows including RW only in kind 1.

## Exact check

Clip squared lows to [1/16384,1] and from below by
(D−1)². Start an upper bound on the least squared rank
at the minimum of all upper endpoints and an upward
rounding of 121/1764. From H replace it six times by
the least of 4H, one and all upper endpoints whose
lower endpoint exceeds H. Each replacement bounds the
next squared rank by the factor-two property and rank
order. At the seventh rank the result must reach every
lower endpoint and four times it must reach one.
The 56 slots suffice: at most 13+6+7+8=34 are used.
No rank information from optional slots passes to
a finer primary or R box; each trial overwrites the
extension slots it uses.

Use [1/128,1] for x,b,s,z, each contact chord and r.
Bisect the primary variables together to depth fourteen.
At primary depth d≥5 use W (in kind 0 bisect its chord
to depth d+1). At d≥8 extend a surviving kind 0 W leaf
by the Z chord; in kind 1 the Z trial runs from d≥5
on both corner choices. Bisect the Z chord to depth
d+1, and at its leaves for d≥8 try r to depth d+2.
Both closed halves are kept. A possible extension permits
further primary subdivision; failure of all applicable
choices is required for rejection.

Use 1647's integer intervals in units 2⁻³⁴, signed
128-bit products, outward positive reciprocals and
integer-corrected square roots. C++20 signed shifts
and checked narrowing below 2⁶¹ leave room for endpoint
sums. Normalize the QA direction in [−1,1] componentwise.
Use assertions:
```sh
python3 -B masks.py > actual.txt
g++ -std=c++20 -O3 outer.cpp -o outer
./outer >> actual.txt
diff -u replay.txt actual.txt
```
All 10,051,639 terminal primary boxes close. This finishes
the six-endpoint exclusion at nine strict hull vertices.
