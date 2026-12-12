# Eight third-step chords rigidify the nine-diameter cycle

**Theorem.** In an exactly-nine-distance counterexample to
Erdős–Pach #132 with nineteen points, suppose all nine strict
hull vertices are centers, i.e. each has a contact at the
second-largest distance to a nonvertex. If there are at most
twelve such contacts (spokes), there must be exactly twelve,
and exactly eight hull pairs at that distance (marks). The
diameter graph cannot be a nine-cycle.

This argument does not require either gap inequality. The
noncyclic twelve-spoke cases are not excluded here.

## Mark counts

Normalize the second-largest distance to one and write D
for the diameter. By the nine-center geometry in
[1452](../n19-h9-six-or-more-marks-nine-centers-at-most-fourteen-spokes-1452/theorem.md)
the ten nonvertices have only low distances (below one)
between them, and each has at most two spokes. Since at least
twenty unit pairs are required, there are at least eight marks.

Use the finite graph and mark conditions of 1452 only. Label
the strict hull cyclically 0 through 8. Every diameter degree
is one or two; disjoint diameter edges cross. Generate the
graphs in edge order keeping the least label in each dihedral
orbit. For disjoint noncrossing edges, a diameter and mark
require two diameter diagonals, two marks at least one. In
each vertex's radial list of diameter and mark neighbors a
mark cannot be intermediate, so there are at most two marks
per vertex and nine in total. Enumerate every mark subset
of size eight or nine passing these checks.

There are fourteen labels, printed as diameter edges and
marks (read each field in pairs). Only the nine-cycle has
a nine-mark assignment. On the cycle the diameters are the
nine step-four chords and the marks are eight or nine of the
step-three chords. The only computation needed to obtain
these incidence statements is, with Python 3.10+ and assertions
enabled:
```sh
python3 verify.py | diff -u receipt.txt -
```
The exclusion of the cycle is analytic.

## Rigidity even with one missing mark

Let H be the counterclockwise hull list. Traverse the cycle
as V_i=H_(4i mod 9) and take the complex unit vectors
E_i=(V_(i+1)−V_i)/D, cyclically indexed. Write α_i for the
angle at V_i between its two incident diameter rays. Their
other endpoints are consecutive hull vertices, at distance
at most one, so 0<α_i<π/3. Each successive triple in this
walk is counterclockwise (its two hull steps sum to eight).
Thus the directed turn from E_(i−1) to E_i is π−α_i:
```
                  E_i = −exp(−i α_i) E_(i−1),
```
where i in an exponential denotes the imaginary unit.

The step-three chords are precisely V_(i−1)V_(i+2).
For angles a=α_i and b=α_(i+1) the squared chord in D units
is
```
          3−2 cos a−2 cos b+2 cos(a+b).
```
This is symmetric and strictly decreasing in each argument:
sin(a+b)−sin a=2 sin(b/2) cos(a+b/2)>0 and likewise with
a,b exchanged. Choose cyclic origin so the eight equal chords
have angle pairs (α_0,α_1) through (α_7,α_8). This is possible
even if all nine are equal; no equation is used for (α_8,α_0).
Comparing consecutive equations forces
```
            α_0,...,α_8 = A,B,A,B,A,B,A,B,A.
```

Set x=(A+B)/2 and q=exp(−2i x). Then E_(2j)=q^j E_0 for
0≤j≤4, and E_(2j+1)=−exp(−i B) q^j E_0 for 0≤j≤3.
Closure of the polygon forces
```
       |1+q+q²+q³+q⁴| = |1+q+q²+q³|.
```
Since 0<x<π/3, this gives sin²(5x)=sin²(4x), hence
sin(9x) sin x=0 and x=π/9 or 2π/9. The sum of the directed
turns is a multiple of 2π. Therefore 8x+A, the sum of the
nine α's, must be an odd multiple of π. At x=2π/9 it lies
strictly between 16π/9 and 19π/9, impossible. At x=π/9 it
must equal π, so A=B=π/9. Thus equal diameter steps turn by
8π/9 each time, yielding a regular nonagon as the hull.

## The remaining points need too many levels

Let θ=π/9. Since a step-three chord is unit, the hull circle
has radius R=1/sqrt(3). Each nonvertex has distances to the
hull at most one: a diameter endpoint must be extreme.
It therefore sees at most eight distinct distances to the
nine vertices. Two agree, placing the point on a perpendicular
bisector, hence on a symmetry axis of the regular nonagon.

The center of the circle has no unit contact. On any axis
there are two possible rays. On a ray toward a vertex, the
two farthest vertices make angles π±θ with the ray. On the
opposite ray the farthest vertex is unique and directly
opposite. Since contacts must be farthest, the only possible
supported sites are thus:
```
  double: toward a vertex, radius X=sqrt(1−R² sin² θ)−R cos θ;
  single: away from a vertex, radius Y=1−R.
```
Each location of the first kind has two unit contacts and
each of the second kind one. There must be a double since
at least eleven spokes are needed.

The following table lists **squared** low distances. Each
entry is within .001 of the displayed rational. Put
c_k=cos(2kθ).
```
  pair                    formula                   k        values
  hull to hull            2 R²(1−c_k)              1,2       .156 .551
  double to hull          X²+R²−2XR c_k            0..3      .019 .138 .437 .778
  single to hull          Y²+R²+2YR c_k            3,4       .268 .053
  double to double        2 X²(1−c_k)              1..4      .090 .317 .575 .743
```
For explicit bounds use .939692<cos θ<.939693 by substitution
in 8z³−6z−1, increasing on [sqrt(3)/2,1]. Then c_1=2cos² θ−1,
c_2=2c_1²−1, c_3=−1/2 and c_4=−cos θ. Substitution gives
.76604<c_1<.76605, .17362<c_2<.17368,
.577350<R<.577351 and .43777<X<.43779. These rational bounds
give the displayed error margins directly.

The first two rows use six different low lengths. A single
would add two, exceeding the seven available. Without singles
there are at least six doubles. From one double each circular
step can account for at most two other doubles, so at least
three of the last row's lengths occur. This again exceeds
seven, excluding the cycle. All remaining mark assignments
have eight marks, so the stated spoke count follows.
