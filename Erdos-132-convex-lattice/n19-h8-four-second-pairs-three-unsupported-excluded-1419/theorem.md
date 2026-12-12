# At four marks, three unsupported sites are impossible

**Theorem.** In the nineteen-point exactly-nine-distance
counterexample setting for Erdős–Pach #132, suppose the eight
strict hull vertices H are all diameter-active and exactly four
pairs in H have the second length. Then **at most two** of the
eleven remaining sites I have no contact to H at that length.

Normalize the second length to one and call these four hull
pairs marks. By [1413](../n19-h8-four-second-pairs-seventeen-spokes-excluded-1413/theorem.md)
there are sixteen unit contacts from H to I. Suppose there are
three unsupported sites. Then all eight hull vertices are centers,
and the eight supported sites J are precisely the eight occupied
junctions of their unit disks. In particular there is no single
on an open arc. We exclude just this row, not the other counts
in 1413 or larger mark counts.

## Common estimates

Let D be the diameter, m the minimum and p=D²−1. Distances
touching I are at most one and distances in I are below one.
The positive short arcs of the intersection K of the eight
unit disks have cyclic hull order and J is strictly convex in
boundary order. The diameters do not form a matching by 1413.

As in [1411](../n19-h8-at-least-four-second-pairs-1411/theorem.md)
generate the seven nonmatching diameter graphs up to dihedral
symmetry: all degrees one or two, disjoint edges crossing.
The checker now uses **four** marks and the diagonal conditions
of 1413. Again no hull side is a diameter or marked. Every
pivot (degree-two vertex) has its two partners consecutive;
their pair is its flank. For a flank of length h the pivot is at
distance
```
        w(h)=sqrt(D²−h²/4)−sqrt(1−h²/4)
```
from the associated occupied junction, uniquely nearest to
the pivot within the two partner disks. Thus m≤w(h)<w(1).
Each graph contains three disjoint diameters inducing at most
four edges on their ends. The three-direction estimate used in
1411 and then the strict gap give
```
       D<1.19656,   p>sqrt(3)m+m²,   m<.22107,    D>1+.86m.     (1)
```
These arguments do not require a ninth supported site.

The local cone and normal arguments used in 1411 apply under
(1). A hull minimum is a hinge (a side with the same singleton
diameter neighborhood at its ends); there are at most two.
A hull vertex has at most one mixed minimum to I. A pivot having
one is called ordinary, with w(h)=m and its mixed neighbor at
the corresponding junction. Every other pivot is exceptional
with strictly larger flank than any ordinary pivot. A leaf
(degree-one vertex) having a mixed minimum must use an
unsupported site: otherwise the supporting centers would have
to be its partner and the latter's other diameter neighbor, not
consecutive. There are no singles. Minima within J are sides,
since the two normals differ by at most D+m<sqrt(3).

A mixed minimum exists. Otherwise each unsupported site has
at most three J-neighbors at m by the normal argument of
[1406](../n19-h8-three-second-pairs-seven-center-one-unsupported-excluded-1406/theorem.md),
which uses only D+2m<sqrt(3). Let k count hull minima.
Each arc centered at a vertex with a leaf partner loses its
side (it is longer than m), by Loss 1 of
[1377](../n19-h9-three-second-pair-seven-center-strict-cone-excluded-1377/theorem.md):
the projection toward the leaf is interior by D(D−1)<1,
the two margins are each at least π/3−acos(D/2), and the
resulting chord lower bound exceeds w(1). This uses (1),
not the existence of a mixed minimum. The checker finds
more than k such centers in every graph. Hence strictly
fewer than k+(8−k)+3·3+3=20 minima, impossible.
A mixed minimum gives D≤1+m against a diameter partner.

## A two-neighbor bound at the unsupported sites

We prove that any unsupported Z has at most **two** neighbors
in J at m. Suppose there are three. Use the two unit outward
normals Y−S at each such site Y, for its supporting centers S.
All six normals lie in a sector of width less than 120 degrees:
each pair differs by at most D+2m<sqrt(3), so unwrap about
one as in the [four-neighbor test of 1406](../n19-h8-three-second-pairs-seven-center-one-unsupported-excluded-1406/theorem.md).

Take the three sites in this sector order Y₁,Y₂,Y₃. Write
the successive angles about Z as 2α,2γ and put c=(α+γ)/2.
More explicitly, the normals at each Yᵢ expose it strictly
among the three sites on the m-circle. Thus they lie in the
open angular cell around ray ZYᵢ bounded by midpoints to
the adjacent rays. These cells occur in the cyclic order of
the three rays. To see that the cut between the last and
first normals need not split a cell's two chosen normals,
note that each cell has width at most 150 degrees (the other
gap is at least 60 degrees). Hence its chosen normals cannot
straddle the complementary gap longer than 240 degrees.
The lifted cells can therefore be used in this same order.
In particular each of α,γ lies in [π/6,2π/3] by minimum
separation.

Let the first and last normals be Y₁−A and Y₃−D₀, with
counterclockwise span ψ<2π/3. Write h₁,h₃ for the hull-side
lengths of the two supporting pairs at Y₁,Y₃ and b(x)=2 asin(x/2).
The normal turns there are b(h₁),b(h₃). We have
```
 ψ ≥ 2c + asin(m sin α)+asin(m sin γ)+b(h₁)+b(h₃)
   ≥ 2c + m + h₁+h₃.                                           (2)
```
Indeed at Y₁ the later normal n still satisfies
n·(Y₂−Y₁)≤−|Y₂−Y₁|²/2 by disk containment. Relative to ray
ZY₁ the cell's upper endpoint is α, and hence n lies at least
asin(m sin α) short of that endpoint. The analogous lower
endpoint at Y₃ has the other margin. The two cell boundaries
are α+γ apart, proving (2).

Consequently π/6≤c<π/3 and
```
             AD₀ ≥ 2 sin(ψ/2) − 2m sin(2c).                     (3)
```
Here the subtracted term is Y₁Y₃. When substituting a lower
bound ψ/2≥c+a with constant offset a for fixed m, the right
side with c+a increases in c: its derivative is at least
1−2m>0, since c+a<π/3 and cos(2c)≤1/2. Taking a=1.5m
gives AD₀>1; thus AD₀=D.

First suppose there were another site of J strictly between
Y₁ and Y₂ or between Y₂ and Y₃ in this boundary order.
Call it X, taking the first case by symmetry. Between the
last normal at Y₁ and the first at Y₃ the turn is at most
ψ−b(h₁)−b(h₃)<2π/3−2m. The chords Y₁X and XY₂ have
directions between the corresponding forward tangents:
each chord is in the interior half-planes of its two end
tangents, and the tangent directions advance by less than π.
Thus the angle Y₁XY₂ exceeds π/3+2m. Its two adjacent
lengths are at least m, so Y₁Y₂≥2m sin(π/6+m) and
α≥π/6+m. Hence c≥π/6+m/2. With (2) and (3) this gives
```
    AD₀ ≥ 2 sin(π/6+2m)−2m sin(π/3+m) > D,
```
a contradiction.

The three junctions are therefore consecutive, say supported
by AB, BC, CD₀ in consecutive hull order. The graph check
shows that if AD₀ is a diameter then at least one of B,C
has a diameter partner not shared with its corresponding
outer vertex A,D₀. Assume B has such a partner V. The pair
BD₀ is not a diameter by the graph check (no diameter spans
two steps). Hence
```
   2p ≤ BV²−AV² + AD₀²−BD₀² ≤ 2 AB·VD₀,
```
by expanding the squared distances and Cauchy–Schwarz.
Thus h₁≥p/D>1.6m. For the last inequality use monotonicity
of D−1/D and
`(sqrt(3)+m)²>2.56(1+sqrt(3)m+m²)` on (1).
The same lower bound on h₃ applies in the reflected case.
Taking a=1.8m in (2) and (3) yields
```
             AD₀ ≥ 2 sin(π/6+1.8m)−sqrt(3)m > D,
```
again impossible.

For all three scalar comparisons above, take
```
  f(x,a,v)=1−(ax)²/2 + 1.732(ax−(ax)³/6−x) − vx².
```
This lower bound uses the sine and cosine Taylor inequalities,
sin(π/3+x)≤sqrt(3)/2+x/2, and ax−(ax)³/6−x≥0 for the
arguments used. Each f is concave in x on [0,.222] and
equals one at zero. For (a,v)=(1.5,0) it exceeds one at .222.
For (2,1) and (1.8,0) it exceeds 1.19656 at both .19656 and
.222, so exceeds min(1+x,1.19656) in the required range.
This completes the two-neighbor proof.

## Sharing an unsupported minimum

Suppose hull vertices Y₁,Y₂ share the mixed neighbor Z.
As in [1411](../n19-h8-at-least-four-second-pairs-1411/theorem.md)
at most two hull vertices can use Z: each ray ZYᵢ is
within 30 degrees of qᵢ=Z−Vᵢ for its diameter partner Vᵢ,
the qᵢ span less than 90 degrees since |qᵢ|>.96, and
three such rays would force both extreme q-vectors more
than 60 degrees from the middle ray. Also V₁≠V₂ as the
rays are separated by at least 60 degrees.

We need a stronger test: **V₁V₂=D**, even without a hinge.
Here Yᵢ are leaves since ordinary pivots use junctions.
Set rᵢ=|qᵢ|, eᵢ=(1−rᵢ²)/(2m). We have
1≥rᵢ≥D−m>1−.14m>.96 and 0≤eᵢ<.14.
The cosine between qᵢ and ZYᵢ exceeds
`(sqrt(3)/2+eᵢ)/rᵢ` by (1). Thus the angle is less than
π/6−2eᵢ by the tangent bound for acos. Against the other
ray ZYⱼ the cosine is at most
`(eᵢ−m/2)/rᵢ` since VᵢYⱼ≤1, giving angle at least
π/2−1.1eᵢ by the derivative of asin through .14/.96.
Twice applying the angular triangle inequality and averaging
shows the angle of q₁,q₂ exceeds
```
                    π/3+.45(e₁+e₂).
```
If V₁V₂≤1 this angle is at most 2 asin(1/(2r)), where
r=min(r₁,r₂), by the cosine law. This is bounded by
π/3+1.28(1−r)≤π/3+.30(e₁+e₂), by the derivative on
[.96,1] and 1−r≤2m(e₁+e₂)/1.96. This contradiction proves
the sharing test.

## The loss ledger

Let M be the set of hull minima, k=|M|, r the count of hull
vertices without mixed minima, and L the number of lost J-sides.
There are six available minima between the unsupported sites
and J, and three among the unsupported sites. Thus
```
      20 ≤ k+(8−r)+(8−L)+6+3,       r+L ≤ k+5.               (4)
```
If equality holds on the right, the three unsupported sites
form an equilateral triangle of side m and each has two
J-neighbors at m.

Choose every hinge subset M and set U of r unmixed hull
vertices. If M is nonempty then m≤w(m) at the corresponding
occupied flank. Thus all ordinary pivots have their flanks in M.
Assign each mixed leaf one unsupported site, in order of
first use to break symmetry. Use the two-neighbor sharing
limit above, no sharing at distance D or with a common
partner, and the new partner-diameter test.

Each vertex with a leaf partner loses its arc by Loss 1.
A pivot with two pivot partners and flank no shorter than
either partner flank also loses its arc. This is the local
maximum version of Loss 2 in 1377: the proof only requires
the two neighboring flanks to be no longer. Indeed writing
h for the pivot flank, the three-edge direction inequality
gives 2 asin(h/(2D))≥acos((D+1)/(2D)), and the two endpoint
displacements are at most asin(h/2)−asin(h/(2D)).
Thus the arc spans at least 4 asin(h/(2D))−2 asin(h/2),
strictly above 2 asin(m/2) by the same scalar estimate of
1377 under (1) and D≤1+m.

Apply this to pivots whose two partners are ordinary.
In each connected component of the graph induced on
exceptional pivots with no arc charged yet in that component,
also charge one loss: take the largest flank in that
component. Both partners are pivots and any partner outside
the component is ordinary, so this is a local maximum.
All these losses count distinct arcs, each a single side.

Of the resulting assignments admitted by (4), 77 use the
entire budget, and three have one unit of slack. These are
necessary counts ignoring geometric realizability.

### Equality

In all 77, at least two **different** unsupported vertices
have hull minimum neighbors. At either such vertex Z take
a hull minimum neighbor Y and its diameter partner V.
Put q=Z−V. Each of the four rays to the two other unsupported
vertices and the two J-neighbors at m lies within 100 degrees
of −q, since the cosine is at least
`(|q|²+m²−1)/(2|q|m)>−.14/.96>−1/6`.
Use sin(10°)>1/6 by tripling.

Order these four rays along that interval. Neither middle
ray can point to a site of J. Indeed for such a site X,
choose a supporting center S. The vector Z−S must be
in its closed angular cell, since X maximizes the distance
from S among the four sites. Both adjacent gap midpoints
are within 70 degrees of −q by the 60-degree separations.
But |Z−S|≥1−m>.77 and |q|>.96 while .77²+.96²>D²,
so Z−S makes an acute angle with q, impossible.

Thus the two middle rays point to the other two unsupported
vertices. Their midpoint direction points toward the
equilateral triangle's centroid. It is within 10 degrees
of −q: the middle rays are between −40 and 40 degrees
relative to −q, and separated by 60 degrees. At the two
different vertices the inward centroid directions are
120 degrees apart, so their corresponding q-vectors make
angle greater than 100 degrees. Their difference has norm
greater than 2·.96 sin(50°)>1.5·.96 by sin(10°)>1/6.
Yet by the triangle inequality it is at most D+m<1.5·.96.
This excludes equality.

### The three remaining assignments

Each is on P4+P4 with every pivot ordinary, and both ends
of some P4 share an unsupported minimum neighbor. The four
pivot angles therefore equal β for a common flank, and the
three-step end distance D(2 cos β−1) is at most 2m. Hence
β>π/4 since m/D<.2 by (1). But each P4 occupies a direction
interval of length 2β on the circle of unoriented lines
of length π. As in 1406, the two successive turns have
the same sign by crossing, and an edge of the other component
must cross both arms at each turn so its direction cannot
lie inside that turn. The two intervals have disjoint interiors,
contradicting 4β>π.

This proves the theorem. Run with Python 3 assertions enabled:
```sh
python3 verify.py | diff -u receipt.txt -
```
The checker reports path orders, diameter edges, assignment
counts and the rational comparisons used above.

