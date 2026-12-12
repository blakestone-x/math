# A six-center matching needs a center mark

**Theorem.** In a nineteen-point exactly-nine-distance counterexample
to Erdős–Pach #132 with nine strict hull vertices and six spoke centers,
suppose the diameter graph **induced** by these centers consists of
exactly three disjoint edges. At least one pair of centers realizes the
second-largest distance.

Normalize that second distance to one, calling a unit pair of hull
vertices a mark and a hull vertex with a unit contact to a nonvertex
a center. Suppose there is no center mark. By
[the two-pattern reduction](../n19-h9-matching-zero-marks-two-patterns-1624/theorem.md)
the only hull possibilities in clockwise order are

```
     diameter pairs      marks
 I   05 26 37 48         04 06 15 16 25 58
 II     26 37 48         04 05 15 16 25 58.
```

Use these names in hull order starting at 8:

```
      8 0 1 2 3 4 5 6 7
      A E F B M C X Q R
```

The centers in order are A,B,M,C,Q,R. Write D for diameter and
p=D²−1, so 0<p≤1/3. Low lengths are the seven lengths below one.
They are all at least 1/128, with successive ratios through one at
most two. We use the disk and junction facts from the same reduction:
the unit disks about the centers intersect in a convex body with
positive short arcs in center order, two contacts at each junction.
In particular the junctions for RA and QR are occupied by
nonvertices, called Z and J respectively. **In both rows X itself
is the AB junction**: it is at unit distance from A and B and at
low distance from every other center. In row I its diameter partner
E is not a center.

For vectors write rot for counterclockwise quarter-turn and

```
  c(r) = sqrt(1−r²/4),
  turn(V,r) = (1−r²/2)V + r c(r) rot(V).
```

This turns V by 2 arcsin(r/2). Set X=(0,0), with E on the
positive horizontal axis. We first reconstruct the seven vertices
A,B,C,Q,X,E,F.

## Row I: two trapezoids

Here XE=AC=BQ=D, XA=XB=EC=EQ=XF=FQ=1. Put
u=AE, v=BE, s=XC and t=XQ. The quadrilateral XAEC is an
isosceles trapezoid: reflection across the perpendicular bisector
of AE takes X to C by the two prescribed distances to A and E
and their lying on the same side of AE. Thus the directed
segments XC and AE are parallel with the same direction U.
Similarly XQ and BE have a common direction W. Subtracting
the squared equalities |E−uU|²=|E−sU|²=1 is not needed, so
equal bases pose no exception: |E−(s+u)U|=AC=D gives
2E·U=s+u, then |E−uU|=1 gives us=p. Likewise vt=p.

By the clockwise triples X,E,C and X,Q,E the signs are

```
 q=(s+u)/(2D),   w=(t+v)/(2D),
 U=(q,−sqrt(1−q²)),   W=(w,sqrt(1−w²)),
 A=E−uU, B=E−vW, C=sU, Q=tW.
```

F is a unit vector with projection t/2 onto W, on the clockwise
side by the triple X,Q,F. Hence F=(t/2)W−c(t)rot(W).
With a=max(s,t), b=max(u,v) and x=min(u,v)/b, use

```
 mode 0: (u,v,s,t)=(bx,b,a,ax),
 mode 1: (u,v,s,t)=(b,bx,ax,a).
```

Both include ties. In either case p=abx. The initial low list is
AE,BE,AF,BF,AB,CQ,EF,XC,XQ,AQ,BC,CF.

## Row II: four unit rays

Now XE=XF=XA=XB=EC=FQ=1 and AC=BQ=D. By strict convex
order the rays XA,XE,XF,XB turn clockwise in that order in a
sector of less than 60° (AB is low). Write the three successive
angles as α,ω,β with chords a=AE, z=EF, b=FB. The reflection
of labels i↦1−i modulo nine preserves this row and swaps a,b,
so take a≤b. Put s=XC=2 sin(φ/2), t=XQ=2 sin(ψ/2),
where 0<φ,ψ<60°. With E=(1,0), we have

```
 A=turn(E,a),  F=turn(E,−z),  B=turn(E,−BE),
 C=(s²/2,−s c(s)),  Q=turn((t²/2,t c(t)),−z).
```

Indeed C is below XE by X,E,C; Q is on the positive side of
XF by X,Q,F. For any two successive angles with chords r,l
write chord(r,l)=r c(l)+l c(r). Thus AF=chord(a,z),
BE=chord(b,z), AB=chord(AF,b).

Computing AC² and BQ² gives

```
 p=2as cos((α−φ)/2) = 2bt cos((β−ψ)/2).
```

Each expression increases strictly in either angle separately:
the derivative of sin(α/2)cos((α−φ)/2) in α is
cos(α−φ/2)/2>0, and similarly for the other variable. Thus
t≤s. In mode 2 use parameters x=a/b, b,s,z, and set a=bx.
Recover t as follows:

```
 f=p/(2b)=xs(c(a)c(s)+as/4),
 m=b/2−f=sin(β/2−ψ),  k=sqrt(1−m²)=cos(β/2−ψ),
 c(t)=cos(ψ/2)=sqrt((1+c(b)k+bm/2)/2),
 t=(bk/2−c(b)m)/c(t).
```

The cosine sign follows from −60°<β/2−ψ<30°.
Use the same initial low list as row I, augmented by EQ.

## Common extension

1. Z=A+turn(X−A,h), h=XZ. At A the short circle arc from
   the junction with the following center B to that with the
   preceding center R travels counterclockwise, the reverse of
   clockwise boundary order.
2. R=Z+turn(A−Z,r), r=AR. At Z the contact directions toward
   the centers turn clockwise from R to A by the short angle:
   they are negatives of outward disk normals in clockwise
   boundary order. The formula uses the reverse turn.
3. With G=(R−Q)/|R−Q| take J=(Q+R)/2−c(|QR|)rot(G).
   This is the right-hand intersection for QR by the same
   clockwise normal order.

Append distances to all earlier sites at each step, except
the unit contacts ZA,RZ,JQ,JR. All appended lengths are low:
R has no marks and its diameter partner M is not used;
junctions Z,J are nonvertices with just the indicated contacts,
and all nonvertex pairs are low. There are at most 33 entries.

## Certificate

`ranks.cpp` uses only these low lengths and the displayed bounds.
Clip squared low intervals to [1/16384,1]. Bound the first low
square above by the least listed upper endpoint. If the current
rank has upper bound B, the next is at most 4B and at most the
upper endpoint of each interval starting strictly above B, since
that interval cannot be assigned to the current or an earlier
rank. Require the seventh bound to cover every lower endpoint
and four times that bound to cover one.

Use [1/128,1] for all primary parameters and for h,r, including
the ratios x since their numerators are low and denominators
below one. Enforce p≤1/3 and the indicated low bounds; clip
q,w to [0,1], m and each component of G to [−1,1], c(t) to
[sqrt(3)/2,1], and t≤s in mode 2. Bisection retains endpoints.
Split all primary parameters together to depth 12. At primary
depth d≥5 require some h surviving binary subdivision to depth
d+1. At h leaves when d≥8 require some r surviving to depth
d+1, with J tested at those leaves. Rejection requires exhausting
all alternatives; a surviving extension merely permits deeper
primary subdivision.

As in the two-pattern reduction, intervals have integer endpoints
scaled by 2^34. Products and positive reciprocals round outward
using signed 128-bit intermediates; C++20 signed right shift
rounds down. Square-root seeds are corrected by integer comparisons
to enclose the square root of the nonnegative part. Endpoint
arithmetic is bounded below 2^61 in magnitude on narrowing, so
pairwise endpoint sums and differences fit signed 64 bits.

Run with assertions enabled:

```sh
g++ -std=c++20 -O3 ranks.cpp -o ranks
./ranks > actual.txt
diff -u replay.txt actual.txt
```

All 1,853,690 terminal primary boxes close. This excludes both
rows, proving the theorem. It does not exclude positive numbers
of center marks in general or any other induced graph.
