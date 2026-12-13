# Three disjoint diameters are impossible at nine strict hull vertices

**Theorem.** In the exactly-nine-distance nineteen-point
counterexample setting of Erdős–Pach #132 with nine strict
hull vertices, the **entire** diameter graph cannot consist
of three disjoint edges and otherwise isolated vertices.

This concerns exactly six diameter endpoints and three
diameters. It does not rule out three disjoint diameters
as a subgraph with other diameters present. There is no
assumption that every diameter endpoint has a spoke.

## Reduction to an eight-site obstruction

Normalize the second length to one; write D for diameter
and p=D²−1. Use the notation of
[1702](../n19-h9-three-disjoint-diameters-four-marks-1702/theorem.md).
By that result the six active vertices (diameter endpoints)
have exactly four unit pairs, all step-two pairs apart from
an opposite pair of starts. The other three hull vertices
X,E,F have XE=XF=1, EF low, where low means below one.
Count u unit contacts of X to active vertices, and v from
E,F combined to active vertices. Then u,v≤2, with E,F
each contributing at most one. Also 0<p<1/4 from the
three matching lines and XE.

The six active unit disks have a common intersection K
with six positive short boundary arcs in center order,
even at an active vertex without a spoke: its diameter
mate is outside its disk but in all five others. This
and the two-contact junction property are proved in 1702.
Among the ten nonvertices write a for the number with
one contact, j for the number with two. By 1702, j≤3.
An inactive hull vertex has low distances to all
nonvertices, since a nonvertex cannot be farthest from
it. Include the a+j supported nonvertices, and also X
if u=2. Put q=1 in that case, zero otherwise. These
a+j+q sites lie on the boundary of K, are pairwise low
and low to all active vertices except their own contacts.
Exactly j+q are junctions. Counting units gives
```
  20 ≤ 4+2+u+v+a+2j,    a+2j+q ≥ 11,
  a+j+q ≥ 8,            j+q ≥ 1.
```
Indeed u−q≤1 and a+j≤10. The seven low lengths
have successive ratios through one at most two by
[1319](../rich-planar-distance-sharp-gap-1319/theorem.md).
The following local lemma now contradicts this configuration.

## Local lemma

Take six strictly convex planar sites called centers with
three opposite pairs at length D>1, 0<p=D²−1≤1/4.
Of the step-two pairs, all but two with opposite starts
have length one; all remaining center pairs are low.
The six closed unit disks intersect in a body K with
six positive short arcs in cyclic center order, two
supports at each junction.

Suppose at least eight sites of the boundary of K, at
least one a junction, have pairwise low distances and
are low to every center except their unit supports.
All low distances measured here, including among the six
centers, must be in one list of seven positive lengths
below one, with consecutive ratios through one at most two.

**These conditions are incompatible.** In particular one
does not have to prescribe a site on every arc.

## Coordinates and rank comparisons

We transfer the six-center inversion and comparisons from
[1605](../n19-h9-matching-four-opposite-missing-excluded-1605/theorem.md),
not its extension requirements or its global theorem.
The relevant parts of its proof concern six strictly
convex vertices only. We recall them to specify the exact
comparisons and their scope.

Write the two alternating triples as P₀,P₁,P₂ and Q₀,Q₁,Q₂
with matched pairs PᵢQᵢ at D and missing marks
P₁P₂=u and Q₁Q₂=t (fresh notation). Choose t≤u, and
label the matched indices 1,2 so
b₁=|Q₀−P₁|≤b₂=|Q₀−P₂|. Orient with P₀=0,
Q₀=(D,0) and P₁ above, P₂ below the axis. This is
possible by the cyclic order, with reflection if necessary.
Then the clockwise order is
```
            C₀,...,C₅=P₀,Q₂,P₁,Q₀,P₂,Q₁ .
```
By the unit and diameter constraints
```
   Qᵢ=p (Q₀−Pᵢ)/bᵢ²,    aᵢ=|Qᵢ|=p/bᵢ,    t=pu/(b₁b₂)
```
for i=1,2 in the first two identities. The other circle
choice Pᵢ+Q₀ would make parallel matched diameters, which
cannot occur since the diagonals cross. With x=t/u,
y=b₁/b₂, b=b₂ we have x,y,b in [1/128,1]. Put
```
 a₁=xb, b₁=yb, a₂=xyb, p=a₁b₁,
 f=(a₁+b₁)/(2D),  g=(a₂+b)/(2D),
 U=(f,−sqrt(1−f²)),   W=(g,sqrt(1−g²)).
```
Then by projection,
```
 P₁=Q₀−b₁ U,  P₂=Q₀−b W,  Q₁=a₁ U,  Q₂=a₂ W,
 u²=b² |W−yU|² .
```
For L₁=P₁Q₂, L₂=P₂Q₁ use these eight initial low
measurements in order:
```
              t, a₂, L₁, b₁, b, L₂, a₁, u .
```
The comparisons are
```
  b₁<L₂, b<L₁, b<u, a₁<t, a₂<t;
  a₂≤b₁, a₁≤b, t≤u   (strict exactly for x<1);
  a₂≤a₁, b₁≤b, L₂≤L₁ (strict exactly for y<1).
```
For x<1 use “Strict chains for unequal missing lengths”
of 1605. In that proof the two unit rays P₀P₁,P₀P₂
straddle the axis, enclosing less than 60° since u<1;
the sign b₁≤b fixes their angle order about the axis in
the half-angle parameterization. The proof uses
b₁² b²>p², these angles and the displayed unit and
diameter identities, not contacts elsewhere. For x=1
use its equality calculation u=(a₁+b₁)/D,
L₁=(1−b₁²)/D, L₂=(1−b²)/D. Thus no strict comparisons
are inferred just by taking limits.

## Using one free arc, not six occupied arcs

Let J be positive quarter-turn, and Jᵢ the junction for
Cᵢ,Cᵢ₊₁ (indices modulo six). The outward normals at the
junction turn clockwise in this order, giving
```
 Jᵢ=(Cᵢ+Cᵢ₊₁)/2−sqrt(1−s²/4) J(Cᵢ₊₁−Cᵢ)/s,
 s=|Cᵢ₊₁−Cᵢ|.
```
The unit side directions at 0,2,3,5 are W,U,−W,−U.
For the other two use the displayed quotient. An open
arc site on the circle at Cᵢ can be written
```
 Cᵢ + T(Jᵢ−Cᵢ,h),   T(v,h)=(1−h²/2)v+h sqrt(1−h²/4)Jv,
 0≤h≤|Jᵢ−Jᵢ₋₁|.
```
Indeed this turns counterclockwise from the end of
the short arc to its start. The parameters h need
not be distances in the palette.

Select one of the required junctions X=Jₖ. Every
measured low length is at least 1/128. Each open
disk of radius 1/256 about any junction therefore
contains at most one of the eight boundary sites.
There are only six disks; choose one of the uncovered
sites Z, necessarily on an open arc, say l. Record
as low the four distances of X to noncontact centers,
the five of Z to noncontact centers, and XZ. Impose
all six junction clearances on Z.

At least six further distinct boundary sites remain.
The proof tests their joint availability, not a separate
witness on each arc. This replaces both extensions of
1605, including the special treatment near its regular
octagon.

## Exact packing certificate

All measurements use squared intervals clipped to
[1/16384,1]. Starting with the least upper endpoint as
a bound on the first squared rank, proceed six times:
from H use the minimum of 4H, one and every measured
upper endpoint whose lower endpoint exceeds H for the
next bound. The final bound must cover every lower
endpoint and four times the bound must reach one.
In parallel propagate rank lower bounds starting at
one: an interval strictly below another advances by
one, as does each strict comparison displayed above;
weak comparisons advance by zero. Reaching eight is
impossible. Stopping after seven rounds or at stability
is safe as only necessary inequalities are used.

Each other site can be any junction except Jₖ or a
point on any of the six open arcs. Test each candidate
against the previous eighteen measurements, appending
its four or five low distances to noncontact centers and
both low distances to X,Z. For an open arc use the same
chord formula without junction clearances. Record each
surviving candidate box and its new measurement intervals.

* If a box has squared diagonal at least 1/16384 or
  more than 200 candidates accumulate, this packing
  test makes no rejection. Otherwise each box can hold
  at most one site.
* Join two candidate boxes if their mutual squared
  distance can be low and the two sets of new
  measurements together with the mutual measurement and
  the common eighteen pass the rank tests. Thus any
  six further sites require six pairwise adjacent
  boxes, even if some boxes overlap.
* Assign each vertex greedily to the first color having
  no earlier neighbor there. If a sixth color is needed
  allow further subdivision. A coloring with at most
  five colors contradicts the six required sites.

The maximum rank array use is 18+7+7+1=33 in 40 slots.
The candidate comparisons store at most seven new
entries per box. Only the first eighteen common entries
are retained across alternatives; no candidate-dependent
rank or placeholder edges propagate to the next test.

Run with assertions enabled:
```sh
g++ -std=c++20 -O3 ranks.cpp -o ranks
./ranks > actual.txt
diff -u replay.txt actual.txt
```

The arithmetic uses integer endpoints in units of 2⁻³⁴,
signed 128-bit products and C++20 right shifts, outward
positive reciprocals and integer-corrected square roots
for the nonnegative part. Narrowings are checked below
2⁶¹, leaving room for endpoint sums and differences.
Unit components are bounded by [−1,1] and f,g by [0,1].

Try all six k and all six l in each of four cases:
eq=1 means x=1, otherwise x<1; sym=1 means y=1,
otherwise y<1. The strict modes use closed boxes reaching
one but impose only comparisons valid on their actual
domains. Bisect each free variable among x,y,b together
from [1/128,1] to depth 16, or depth 20 with both flags
one. At primary depth d≥6 try the chord of Z by binary
subdivision from [0,2] through depth d+1; at its leaves
for d≥13 apply the packing test with arc chords bisected
from [0,2] through depth d. Both closed halves are kept;
an allowed extension permits further primary subdivision.
No boxes are delegated to another search.

All 144 runs close: 4,579,917 terminal primary boxes,
21,069,529 Z-chord visits, 119,384 packing tests, zero
unresolved. This proves the lemma and finishes the
exclusion of the specified three-edge diameter graph.
