# Sixteen spokes at seven centers: one unsupported site is impossible

**Theorem.** In the nineteen-point exactly-nine-distance
counterexample setting of Erdős–Pach #132, suppose there are nine
strict hull vertices, sixteen spokes at the second length and
seven centers. Then **every one of the other ten sites has a
spoke**. No count of second-length hull pairs is assumed.

In fact, for t unsupported sites the number of double contacts
would be 6+t by the local two-spoke bound, at most seven. The
two companion results *Sixteen spokes at seven centers with one
unsupported site: an inactive hull vertex is necessary* and
*Sixteen spokes at seven centers with one unsupported site: both
noncenters must be inactive* reduce t=1 to two inactive vertices.
We exclude this last case; we do **not** exclude t=0.

## Two insertions

Let C be the seven centers, T,T' the two inactive hull vertices,
Y the nine supported off-hull sites, Z the unsupported off-hull
site. Normalize the second length to one and use diameter D,
minimum m. At least twenty minima are needed. All seven junctions
of the unit disk intersection K at C are occupied; two singles
complete Y. Both T and T' belong to K, so the eleven points
`J=Y union {T,T'}` are strictly convex: Y retains its exposing
disks, while T and T' are strict hull vertices. Thus these two
vertices insert into one or two sides of Y. Each side XY' of Y
has a common support P in C. The inserted vertices there are
inside the unit disk at P and beyond the chord XY' on its minor
arc side, by convexity and the contact order.

Use the first companion's notation. Here all diameters join
centers. The diameter graph has minimum degree one and maximum
degree two on C. Write N(i) for the partners of i and B for the
degree-two vertices (pivots). As before B is nonempty, each
pivot has a flank consisting of two consecutive centers at
distance x<1, and the unique nearest point in the two flank
disks is the occupied junction, at distance
```
             w(x)=sqrt(D²−x²/4)−sqrt(1−x²/4).
```
Thus m≤w(x)<w(1) and D²−1>m²+sqrt(3)m. Write U for the
pivots with a minimum to Y. All have the same flank length
because w is strictly increasing and every such minimum is at
the nearest junction.

### The graph and size bounds

The checker repeats the graph enumeration of the companions with
exactly the centers active. It verifies the same triangle, four-cycle,
flank and consecutive center conditions. Of 144 labeled graphs,
140 have the three-edge angular certificate of the first companion
(three disjoint diameters with at most one other diameter among
the six ends). Hence D<1.2 and m<.23 there.

The other four are seven-cycles with edges from each center to
the third next one, in center order. In these cases D<1.25 and
m<.26. To see this, let β_i be the angle between the diameter
rays at center i. These angles sum to π. Indeed give the directed
chord from i to i+3 a direction φ_i lifted between the direction
of hull side i to i+1 on the center polygon and that direction
plus π. Lift the side directions by ordinary convex turning.
Successive directed chords cross with positive determinant, so
their lifted increment, in (−π,2π), is in (0,π); the lifts
increase by 2π in seven steps. The increase from φ_i to φ_{i+3}
lies in (0,2π) and equals π−β_{i+3}, by the orientation of
the triple i,i+3,i+6. Summing proves the identity.

Two adjacent pivots in graph order have turns totaling at least
`g=2 acos((D+1)/(2D))`: the two outer diameters of this
three-edge path are disjoint and their smaller line angle is
bounded above by the two turns and below by g as in the first
companion. Hence 7g≤2π and D<1.25 since cos(π/7)>.9. Also
the smallest turn is at most π/7, so its flank has half-length
at most D sin(π/14)<(5/4)(11/49). Substituting in w gives m<.26.
The checker uses π<22/7 and the alternating cosine estimate.

## Which minima can occur?

All local results below are used at the stated size bounds,
not by assuming that T or T' is a center.

* Within C a minimum requires identical singleton diameter
  neighborhoods and adjacency in the full hull, by the local
  normal and projection argument of
  [1342](../n19-h9-two-second-pair-sterile-reduction-1342/theorem.md)
  under the strict inequality above. Write M for the set of
  actual such pairs. They are all flanks. If M is nonempty,
  w(m)≥m forces every pivot in U to have its flank in M.
* Within J all minima except possibly TT' are sides by the
  normal test in the second companion: unit normals at Y-sites
  differ by at most D+m<sqrt(3) at a minimum, and for a minimum
  from T to a supported point X the global outward normal at T
  has dot product greater than −m with a supporting unit normal
  at X. The case of T' is the same.
* Pivots cannot attain minima at T,T' or Z by uniqueness in the
  two flank disks. Nonpivots occur only in the D<1.2 cases. The
  first companion's short-flank and single-site proof applies
  unchanged: it requires only the active vertex, its unique center
  partner, the center graph and occupied disks. The checker
  repeats all 392 relevant short-flank tests. A nonpivot can have
  at most one minimum to Y and needs a single on its own partner's
  arc, not shared with another minimum from C.

### No active minimum to an insertion

Suppose AT=m with A in C. It must be a nonpivot with sole
partner P. The unit projection on the ray PA lies in the open
arc of P: it is within D−1 of A, and strictly within one of
every other center R different from P. Indeed when RP≤1 this
follows by convexity along PA since RA≤1; if RP=D, the squared distance from the projection to R is
`(D−1)²+AR²/D<1` instead. In particular the adjacent centers
of P are within one of both A and P. Each angular margin to
an arc endpoint is at least π/3−acos(D/2), by the margin test
of [1325](../n19-h9-at-least-two-second-pairs-1325/theorem.md).

Since PT≤1 we have angle ATP>150 degrees by the strict cone.
The acute or zero angle APT thus has sine at most m/(2D),
strictly smaller than the sine of the margin by the estimate
in 1342. Hence ray PT also lies strictly within P's arc in
angle. Let n be a strictly exposing unit normal for T in the
whole set. Its angle θ with T−P is less than 90 degrees, but
greater than 60 degrees since A−T lies within 30 degrees of
T−P and n·(A−T)<0. The entire arc at P has angular extent
less than 120 degrees, since it lies inside the unit disk at A
and PA=D>1. Take the endpoint on n's side of the ray PT. Its
angular offset from PT is strictly between zero and 2θ, so
its projection from P onto n exceeds cos θ, at least the
projection of T. This contradicts exposure because the endpoint
is occupied. The same argument works for T'.

### At most four minima at Z

Any four minimum neighbors including at most one insertion are
impossible. In the D<1.2 cases use the second companion's angular
cell argument with that one insertion. This only needs the
selected neighbors and the center geometry: when all selected
neighbors are in J the representatives have pair angles below
120 degrees, impossible for four cells spaced by rays separated
by at least 60 degrees. If an active neighbor is selected there
is at most one by the first companion's partner argument. The
three others lie within 100 degrees of the opposite support
direction and the middle one's representative would be at
angle at least 110 degrees to that support, again impossible.
For this last argument even **both** insertions are allowed,
using a global exposing normal at either one if it is the middle
ray; its cosine with the active support vector is greater than
−.23/.96. Both are in every center disk, so either one can
also be an end ray without affecting the argument.

In the cycle cases there is no active minimum to Z. For a Y-site
at m from Z with support R, its representative q_R=Z−R has
length at least 1−m>.74. Pair angles are still below 120 degrees
since 3(.74)²>1.25². Against either insertion's exposing unit
normal n at a minimum to Z one has n·q_R≥−m, sufficient since
.26/.74<1/2. Thus four selected neighbors with at most one
insertion are again impossible.

It follows that there are at most four minima at Z, with four
requiring both insertions and two Y-sites. If the insertions
are in the same side of Y the bound improves to three. Indeed
the total exterior turn of J at T,T' is at most the angular
extent of that side on its supporting unit circle, strictly
below 60 degrees since the chord is an inner pair below one.
The first and last edges of the inserted chain are bounded by
the endpoint tangents as in the insertion argument of
[1377](../n19-h9-three-second-pair-seven-center-strict-cone-excluded-1377/theorem.md).
The global normals at the two insertions lie within that turn,
so their angle is below 60 degrees. All four representatives
would have pair angles below 120 degrees, impossible as before.

## Protecting lost sides under insertions

Call a center regular if neither single belongs to its arc.
For noncycle graphs count the regular sides lost by the two
tests of the second companion: the center has a partner outside
B, or is a pivot with both partners in B and at least one in U.
These tests only involve center rays and occupied endpoints at
D<1.2, m<.23. For cycles count only centers with both partners
in U, by Loss 2 of 1377, valid since D<1.25 and m<.26. Write
b for this number of counted sides. Before insertion they all
exceed m. Call a counted side **double** if its center has two
partners in U, **weak** if none, and **single-capped** otherwise.

For a side at P, each partner A in U supplies one endpoint X:
the flank junction for A at P and its other center partner.
In particular AX=m and AP=D, so A−X lies within 30 degrees
of X−P. Two such partners supply distinct endpoints by absence
of a diameter four-cycle.

We claim:

1. For a double side XY', neither X nor Y' is at m from any
   insertion in this side.
2. For a single-capped side, one insertion cannot turn it into
   two sides both at m.

For the first claim write α for the arc angle. Then
```
                α ≤ 2 asin(1/(2D)).
```
Indeed if A and A' are the two partners in U, the direction
PA lies beyond the X end of the arc, and PA' beyond its Y' end.
To see the sign, let R be A's other center partner. The unit
projection along PA is outside R's disk (its squared distance
to R is `1+PR²(1−1/D)`), and its angular displacement from PX
is `asin(PR/2)−asin(PR/(2D))<30` degrees by the bisector
triangles. The allowed arc on P's circle from the R constraint
starts at X in the direction of Y' and has length greater than
120 degrees since PR<1. This forces the indicated outward sign.
The total angular span including both displacements is below
180 degrees, since α<60 degrees by the inner chord bound.
Thus α is at most the angle between the two partner rays,
giving the bound since AA'<1.

Suppose now T is an insertion at m from X, where X has the
partner A in U as above. Put η=asin(m/2). Take coordinates
```
 P=(0,0),  X=(1,0),  Y'=(cos α,sin α),
 T=X+m(−sin τ,cos τ),            η≤τ<α/2.
```
The last bounds follow from the unit disk and the exterior side
of the chord; the insertion is strictly beyond that chord.
An outward normal n at T strictly exposing the full set makes
angle θ from the positive horizontal with
```
                        τ < θ ≤ α/2+η.                         (3)
```
Indeed TX and TY' bound the exterior normal cone in the triangle
XY'T; the first chord gives the lower bound. For direction
θ₀=α/2+η the projection of T−X is
`m sin(θ₀−τ)≤m sin(α/2)`, while that of Y'−X is
`2 sin(α/2) sin η=m sin(α/2)`. Thus θ₀ is already outside
the strict normal cone on its upper side: it is above τ and
below τ+π, the interval allowed by the first chord.

In the double case
```
 α/2 ≤ asin(1/(2D)) ≤ π/6−(D−1)/(2D) ≤ π/6−η/2
```
by m<w(1)≤2(D−1)/sqrt(3), the derivative of asin through m/2
below 1.01, and D≤1.25. In the second claim with two minimum
sides the chord XY' is at most 2m, hence α/2≤asin(m)<π/12
since m<.23; this also suffices for α/2≤π/6−η/2. Thus (3)
gives θ≤π/6+τ/2. The angle from n to A−X is at most θ+π/6,
no greater than π/2+τ−θ, the angle to T−X. As both have
length m this contradicts strict exposure at T. Reflect or
exchange T,T' as needed. Both claims follow.

## Final count

Let S be the multiset of the two single centers, and put
```
   r = sum over c of min(number of nonpivots partnered to c,
                         multiplicity of c in S),
   base = 11 + |M| + |U| + r − b,
   gain = max(min(2,number of weak sides),
              indicator(at least two counted sides are not double)).
```
The total number of minimum pairs is at most **base+gain+4**.
Here are the details.

* The first three contributions beyond the eleven J-sides are
  the bounds within C and from C to Y; there is no minimum from
  C to the insertions. Each uninterrupted counted side costs
  one of the eleven. If both insertions are in one side, at
  most one such loss can be saved, offset by the improved
  bound three at Z. In that case TT' is a J-side.
* Otherwise at most two distinct counted sides can be interrupted.
  Without a minimum diagonal TT', only interruptions of weak
  sides can save a loss by the two claims. If TT' is a minimum
  diagonal, at each insertion at least one incident J-side
  exceeds m. Indeed if both were minima, the triangle argument
  for inactive insertions in 1377 puts the other inactive point
  strictly inside the triangle of the two neighboring Y-sites
  and their common center. That local contradiction requires
  just m<.315 and the two adjacent minima; it uses no aggregate
  count. The two losses are distinct. Each interruption of a
  double side costs **two** incident losses instead of one by
  the first claim. Hence even crediting the diagonal itself,
  the savings over b are at most the number of interrupted
  nondouble counted sides minus one, bounded by gain.

For each graph take every M from the candidate hull pairs, U
from the pivots and S from the two single placements. Of 70,392
ledgers only 434 have base+gain at least sixteen. The compulsory
flank test when M is nonempty removes 378. The remaining 56 are
noncycles with base fifteen and just one counted side, weak.
Its center P belongs to U and both its diameter partners are
degree-one. Also there is a pair of adjacent pivots in U.

Thus P's turn β equals that of these adjacent pivots by equality
of their flanks. Using the outer disjoint diameters gives
`β≥acos((D+1)/(2D))≥sqrt((D−1)/D)`. Both partner directions
are inside P's arc with margins at least π/3−acos(D/2) by
Loss 1 of 1377, applied to each partner separately. Thus with
e=D−1<1/5 the arc angle is at least
```
       sqrt(e/D)+2e/sqrt(3) > 2 asin(m).
```
Indeed sqrt(e/D)>2e, the margin bound uses the derivative at
D=1, and asin(m)≤1.04m<2.08e/sqrt(3). Its endpoint chord
therefore exceeds 2m. One insertion cannot split it into two
minimum sides, so gain can be replaced by zero: a minimum
diagonal cannot yield positive savings with just one counted
side, and the same-slot case was already offset at Z.

Run `python3 verify.py` with assertions enabled. The final
upper bound is nineteen, a contradiction. This closes only the
one-unsupported occupancy as stated.
