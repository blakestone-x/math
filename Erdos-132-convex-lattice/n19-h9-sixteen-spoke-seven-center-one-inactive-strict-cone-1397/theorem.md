# One missing junction and one inactive hull vertex: the strict cone is impossible

**Theorem.** In the nineteen-point exactly-nine-distance counterexample
setting of Erdős–Pach #132, suppose there are nine strict hull vertices,
sixteen spokes at the second length, seven centers and all ten off-hull
sites supported. Suppose exactly one of the nine hull vertices is
diameter-inactive. With second length normalized to one, diameter D
and minimum m, we have
```
                      D²−1 ≤ m²+sqrt(3)m.
```
Consequently every occupied pivot flank (defined below) has length one.
Neither the two-inactive case nor the nonstrict case is excluded here.
There is no hypothesis on the number of hull pairs at one.

## One insertion and one gap

Use the contact setup of
[1388](../n19-h9-sixteen-spoke-seven-center-full-support-strict-cone-excluded-1388/theorem.md),
not its all-active conclusion. H consists of the nine hull vertices,
A the eight diameter-active ones, C the seven centers with spokes.
Write T for the inactive hull vertex, I for the other ten sites
outside H. The intersection K of the seven unit disks at C has
seven positive arcs in center order. The sites I consist of six
occupied junctions (doubles) and four singles on open arcs. Call
the consecutive center pair at the missing junction the gap.
The cyclic polygon of I has one gap side between the last and
first actual contacts on either side of the missing junction.
All its other sides have both ends on one supporting arc. This
follows by traversing the boundary, with each of the other
junctions occupied. Every pair within I has distance below one,
so m<π/10<.315 by the perimeter bound.

T is in K. Thus J=I∪{T} is strictly convex, as the sites of I
remain exposed by their disks and T is globally exposed. It is
obtained by inserting T in one side of I, possibly the gap side.

Repeat the diameter enumeration of
[1377](../n19-h9-three-second-pair-seven-center-strict-cone-excluded-1377/theorem.md)
with exactly eight active, taking noncenters 0,v with 1≤v≤4 up
to dihedral symmetry, disjoint diameters crossing and intermediate
diameter neighbors outside C. Write N(i) for the diameter neighbors
of i, B for the pivots (two partners in C), U for the pivots whose
flank (pair of center partners) is not the gap. In all 648 graphs
the checker confirms no triangle or four-cycle, three disjoint
diameters (hence D<1.37 by 1377), no diameter between consecutive
centers, consecutive center partners at each pivot, and degree
two at a pivot all of whose partners are pivots.

As in 1388 a pivot in U with flank length x has minimum possible
distance to its two flank disks
```
          w(x)=sqrt(D²−x²/4)−sqrt(1−x²/4) ≥ m,
```
attained uniquely at the occupied junction. All such pivots
attaining m in J therefore attain it in I, at their own junction,
and have common x by strict increase. This proves the claimed
consequence once the theorem is established, since x<1 would
give m<w(1).

## The strict ledger

Suppose instead
```
                 p=D²−1>m²+sqrt(3)m,   D>1+.86m.                 (1)
```
The local minimum arguments of 1377 under (1) do not use full
occupation. Actual minima M within A join consecutive hull
vertices with identical singleton diameter neighborhoods. Each
active vertex has at most one minimum to J. Two active vertices
cannot share such a neighbor if at D or with a common partner.
All minima within J are sides: at a minimum two unit supporting
normals at I-sites differ by at most D+m<sqrt(3); at TX=m,
X supported at R, a globally exposing unit normal n at T has
n·(X−R)>−m, again giving the strict normal test.

With L sides of J exceeding m and r active vertices without a
minimum in J, we have
```
     20 ≤ |M| + 8−r + 11−L,       L+r ≤ cap := |M|−1.             (2)
```
Thus M is nonempty and some active vertex has a minimum in J,
giving D≤1+m (there are at most eight candidate hull sides).

Repeat the assignment ledger of 1388 for minima from A to **I**.
For clarity, take each possible gap and nonempty M, assigning
to each active vertex one occupied junction, one single or no
I-minimum. Singles are introduced on first use, allowing repeated
centers and respecting the sharing restrictions. For every support
c of a site assigned to i require
```
      c≠i,   ic not in M,   c in N(i)∪N(v) for every v in N(i).
```
For ic not at D, apply also the `near` test of 1388: by its local
angle argument ic>2−D, so with any disjoint noncrossing diameter
at least one diagonal must be a diameter by strict diagonal sum.
These tests require only that the other distances from the assigned
site to H are at most one. Members of U can use only their own
junction; if any U flank is in M, w(m)≥m means only those members
of U with flanks in M may be assigned. Write X₀ for the assigned
members of U.

## When can iT=m?

An inactive vertex has at most one active minimum neighbor by
1377: for every P in N(i) the angle iTP exceeds 150 degrees
by (1). Two minima must use opposite outer 30-degree zones
of the inward semicircle, putting their partners at angle
above 120 degrees and length at least D−m, too far apart.
Moreover i must be a hull neighbor of T. Otherwise a hull
ray further out than Ti away from TP has length at least m
and makes a larger obtuse angle with TP, exceeding D from P.

Call i eligible if unassigned, not in U, a hull neighbor of T,
and either having no center partner or having a center partner
bordering the gap. Indeed if there are two center partners the
flank must be the gap. If there is just one P and both ends
of P's arc are occupied, the **No active minimum to an insertion**
argument of [1385](../n19-h9-sixteen-spoke-seven-center-one-unsupported-excluded-1385/theorem.md)
applies locally. Here are the hypotheses explicitly. Every other
center R is within one of i, unless R=i in which case the distance
is zero. The unit projection along Pi lies strictly in every
other center disk, by segment convexity if PR≤1 and by the
squared distance (D−1)²+iR²/D<1 otherwise. The adjacent centers
are within one of P and i, so the angular margins are at least
π/3−acos(D/2), larger than the acute or zero angle iPT by
the disk margin estimate of
[1342](../n19-h9-two-second-pair-sterile-reduction-1342/theorem.md)
(sin(iPT)≤m/(2D)). Ray PT thus lies in P's arc in angle.
The two occupied ends lie within one of i, so the arc has span
below 120 degrees: the allowed arc on P's circle at distance
at most one from i has this bound and contains their minor arc.
A globally exposing normal at T makes angle strictly between
60 and 90 degrees with T−P, since i−T is within 30 degrees of
T−P. The occupied endpoint on the normal's side of PT therefore
projects further along the normal than T, impossible.

If u active vertices are unassigned, (2) now gives
```
     L ≤ mc := cap−u+indicator(at least one eligible vertex).
```
Reject negative mc. When u>cap, necessarily mc=0 and some
eligible i satisfies iT=m. We call this the **forced** case.

## Forced insertion geometry

In the forced case T inserts in the gap side. Otherwise its two
J-neighbors X,Y, both at m, lie on one common arc. By the tangent
bound of 1377 the exterior turn at T is at most the angular span
of XY, below 60 degrees since XY<1. Thus TX,TY are separated by
more than 120 degrees. A third minimum ray Ti needs 60 degrees
from both inside the inward semicircle, impossible since it
lies in an outer 30-degree zone.

The vertex i must have a center partner. Otherwise i is in K,
but outside the disk of radius one at its noncenter partner V.
The polygon I∪{T,i} is strictly convex by exposure. Neither TX
nor TY can be interrupted by i, by the same global normal test
as before. Thus i must insert into a nongap side of I. It lies
beyond that chord inside the supporting disk, in the minor
circular segment by the contact order. Both chord ends are
within one of V, so the minor arc and hence its convex hull
are in V's unit disk (the intersection arc on the supporting
circle has span below π). This contradicts iV=D.

Orient the inward semicircle at T starting at Ti, with X,Y
as above ordered by increasing angle, and write θ_R for the
angle of TR. Hull ray order agrees with cyclic vertex order
starting towards i. Since Ti,TX,TY are minima, θ_Y≥120 degrees.
Choose Q the gap center supporting Y. Neither gap center can
be i or at m from i, as its distance to the corresponding X
or Y would be at most 3m<1. Put η=asin(m/2)<10 degrees.
Since s=TQ≤1,
```
           cos(QTY)=(s²+m²−1)/(2sm) ≤ m/2.
```
Thus Q precedes Y and θ_Q≤90 degrees+η. In particular Q
precedes every P in N(i), whose θ_P exceeds 150 degrees.
The other gap center is therefore a partner of i.

For each such P we also have PQ>2−D. Indeed h=TP≥D−m>1−.14m
and s≥1−m. If s<1−.2m then s²+m²−1<0, so θ_Q<90 degrees
and angle PTQ exceeds 60 degrees. Hence
```
     PQ² > hs ≥ (1−.14m)(1−m) > (1−.86m)².
```
Otherwise angle PTQ exceeds 60 degrees−η, giving
```
     PQ² ≥ 2hs(1−cos(60 degrees−η))
          ≥ (1−.2m)²(1−.87m) > (1−.86m)².
```
The last inequalities follow by expansion for m<.315.
Thus the checker keeps the forced case only with a possible
triple (i,P,Q), P the other gap center, satisfying this order
and the `near` diagonal tests for Q with every partner of i.

## Protecting the side losses

Use both independent loss tests of 1388, never adding them.

* For a center with neither endpoint missing and no assigned
  single, count a regular loss if a partner is outside B, or if
  the center is in U with all partners in X₀. These are exactly
  the local regular tests of 1388: consecutive centers are not
  at D, both required endpoints are occupied and the size bounds
  D≤1.315, m<.315 hold. Each unassigned single can cancel one
  loss; T can cancel one more unless forced, when its insertion
  is at the gap. The remainder cannot exceed mc.
* If a member of X₀ has flank outside M, count each pair in M
  both of whose endpoints are assigned to sites supported by
  their common diameter partner P. By **Linked minima** in
  1388 these give distinct sides XY of I on their respective
  P-arcs with XY>m. They still cost one each even with T.
  Indeed if TX=TY=m in an interruption, write α for the angle
  XPY. Then α/2≤asin(m), and by (3) in 1385 any globally
  exposing unit normal n at T makes angle at most
  α/2+η≤(1.06+1.013/2)m<π/6 with X−P. That normal estimate
  uses only the chord, minor segment and TX=m. For the active
  neighbor W assigned to X, we have PW=D and W−X within 30
  degrees of X−P by (1), giving n·(W−X)>m/2. But the angle
  of T−X to X−P is at least 90 degrees by PT≤1, hence
  n·(T−X)<m/2, impossible. The linked count is therefore
  also at most mc.

## The four final obstructions

The checker leaves 76 assignments. Each graph now has three
disjoint diameters with at most one additional diameter on
their ends. By the three-line packing calculation of 1388,
D<1.2 and m<.23. Put
```
     θ=2 asin(m/2),   b=2 asin(m/(2D)).
```
Whenever two members of X₀ are diameter neighbors, their
common flank length x satisfies
```
                x ≥ sqrt(D(D−1)) > 2m.                          (3)
```
Indeed each is a center, so the two other center partners
give the outer edges of a three-edge path, disjoint by no
triangle. Their smaller line angle is at most twice the
common turn 2 asin(x/(2D)) and at least 2 acos((D+1)/(2D))
as in 1377. The strict bound follows from .86(1+.86m)>4m.

1. **Short fan (64).** Two members of X₀ are diameter neighbors,
   yet some member has three diameter neighbors linked by two
   edges of M, forcing x≤2m. This contradicts (3).

All remaining cases are forced with four assigned singles and
X₀ nonempty. For every retained triple the checker confirms
P in N(i) and PQ≤1.

2. **Gap angle (4).** Here x=m since a member of X₀ has flank
   in M. Thus w(m)=m gives
   `p=m²+2m sqrt(1−m²/4)` and
   `cos(iTP)≤(m²−p)/(2m)=−cos η`.
   Consequently θ_P≥180 degrees−η while θ_Q≤90 degrees+η.
   We get
   ```
       PQ² ≥ 2(1−.14m)(1−m)(1−sin(2η))
           ≥ 2(1−.14m)(1−m)² > 1,
   ```
   impossible since m<.23.

In the remaining eight cases two members of X₀ are diameter
neighbors, so (3) applies. Put ω=asin(x/(2D))>b, since
x>2m. For any mixed minimum WY=m with Y on the arc of a
diameter partner R of W, let τ be the acute angle WRY.
As w(x)=m, we have
```
   p=m²+2m sqrt(1−x²/4),    sin τ=mx/(2D),
```
by the cosine law at Y and the sine rule. In particular
θ≤1.01m and τ≤1.01mx/(2D) by the derivative bound through
m/2 (x≤1).

3. **Close singles (6).** A member R of X₀ has precisely two
   singles on its arc, assigned one to each of its two center
   partners. The singles are consecutive in J since T inserts
   at the gap. Their distance is m, so their angle at R is θ.
   The two partner rays are therefore separated by at most
   θ+2τ. This implies
   ```
             x ≤ D(θ+2τ) ≤ 1.01m(D+x),
   ```
   incompatible with x>2m because 1.01(D+2m)<2.

4. **Forced rhombus (2).** In each remaining triple write A₀=i.
   Its sole diameter partner P is in X₀. P has exactly three
   diameter partners A₀,B₀,F with A₀,F centers, B₀ a noncenter,
   A₀B₀=m. Two singles on P's arc are assigned respectively to
   B₀ and F. Both PB₀ and PF are on the opposite side of PA₀
   from PT by cyclic order. These are assertions in the checker.

   The neighbor X of T supported by P at the gap must be one of
   these singles. It cannot be assigned to F, since
   ```
      angle FPT > angle FPA₀ = 2ω > 2m/D
   ```
   whereas FX=m would give angle FPT≤τ+asin(m)≤(.505+1.04)m
   by TX=m, PX=1 and the derivative bound through .23.
   Hence B₀X=m. The four sides A₀B₀,B₀X,XT,TA₀ all equal m.
   Thus A₀−T=B₀−X: the distinct points B₀,T are the two
   intersections of equal-radius circles about A₀,X.

   Give PA₀ direction zero, PB₀ direction b and PT negative
   direction. The vector A₀−T has positive angle σ from PA₀,
   with
   ```
       cos σ=(D²+m²−PT²)/(2Dm) ≥ (p+m²)/(2Dm) = cos ω
   ```
   by PT≤1 and w(x)=m. But B₀−X makes angle exactly ω with
   PB₀ by PX=1. This would give σ=b±ω, impossible since
   0<σ≤ω and b<ω.

Run `python3 verify.py` with assertions enabled. The receipt
counts labeled necessary assignments, not realizations. This
finishes the stated strict-cone exclusion only.
