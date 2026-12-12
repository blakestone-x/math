# Four second-length hull pairs exclude eight centers

**Theorem.** Consider a nineteen-point exactly-nine-distance
counterexample to Erdős–Pach #132 with nine strict hull vertices.
If exactly four hull pairs have the second-largest length, then
the number of hull vertices with contacts at that length to the
ten remaining sites cannot be eight.

The point of the argument is that the graph of shortest pairs
cannot make a short path between two distant sites. The only
patterns that pass the path test require two disjoint diameter
paths each using more than half of the circle of line directions.
This theorem does not exclude other center counts.

## Setup

Suppose there are eight centers. Use the
[occupancy theorem](../n19-h9-four-second-pairs-eight-center-occupancy-1408/theorem.md).
Normalize the second length to one. Label the hull cyclically
0,...,8; the centers are C={0,...,7}, and T=8 has no spoke
(unit contact off the hull). The diameter graph G has neighborhoods
N(i); A denotes its active vertices, including C, and B the
pivots, those vertices with two diameter partners in C. The pair
of center partners of a pivot is its flank. Each flank consists of
consecutive centers at distance below one, and no center side is
a diameter.

There are sixteen spokes. The nine supported off-hull sites Y
consist of seven occupied junctions of the unit disk intersection
in cyclic center order and two singles on open arcs, possibly on
the same arc. Write Z for the one unsupported site and call the
unoccupied junction the gap. Let X be the set of pivots whose
flanks are occupied; X is nonempty.

Write D for the diameter, m for the minimum. The packing and
strict-cone bounds from 1408 are
```
       D<1.18,          m<w(1)<.21,        D²>1+sqrt(3)m+m²,
       w(h)=sqrt(D²−h²/4)−sqrt(1−h²/4).
```
Indeed the same 211 graphs with pivots have the same packing
bound, irrespective of which junction is missing. For a pivot
with flank h the nearest point in the two partner disks is at
distance w(h), by the perpendicular bisector projection, and is
unique. For i in X that point is the actual occupied junction.
In particular such an i can have an off-hull minimum only there,
and never at Z. This is **not** asserted for a pivot with missing
flank. The function w is strictly increasing for positive h.

## Pairs counted in the test

The checker records a minimum subgraph E on the hull and Y:
```
 M = minimum pairs within A,
 L = minimum pairs from A to Y,
 R = minimum pairs within Y,         E=M union L union R.
```
We recall the following local rules from 1408 and the
[regular-side argument of 1372](../n19-h9-three-second-pair-eight-center-one-unsupported-excluded-1372/theorem.md).
They need the strict cone and the indicated local supports, not
eight occupied junctions.

* A pair in M is a hull side with identical singleton diameter
  neighborhoods; call it a hinge. Each i in A has at most one
  off-hull minimum. If i has such a minimum to j in Y, then
  every center c supporting j must satisfy
  ```
      c≠i,    ic not in M,    c in N(i) union N(v) for each v in N(i).
  ```
  Also, if any pivot in X has flank in M, then w(m)≥m by
  occupancy. No pivot with larger flank can have a minimum
  in Y, by the disk bound.
* Two vertices i,j of A sharing an off-hull minimum neighbor
  must not be at D from each other, and every diameter partner
  of i must be a diameter partner of **every** member of N(j).
  Call these two tests the sharing condition. The proof in
  1408 for an unsupported common neighbor applies unchanged
  even to a supported common neighbor: the distances to the
  diameter partners only need to be at most one. In particular
  the open 30-degree cone follows from the strict bound on D²,
  not from a strict unit-disk inequality.
* Y is strictly convex and each minimum within Y is a side,
  by the supporting-normal bound D+m<sqrt(3).
* An inactive T can have at most three minimum neighbors in
  the entire set, by 60-degree separation in an open semicircle.
  At most four minima join Z to A and Y, and four require two
  active minimum neighbors by the angular test of 1408. The
  latter uses only the chosen neighboring rays and support
  bounds, not a count of unsupported sites.

Thus a necessary inequality is
```
        20 ≤ |E| + 3[T inactive] + 3 + b,                    (1)
```
where b=1 if there exists a pair of vertices of A outside X
and not used by L satisfying the sharing condition, and b=0
otherwise. In fact those two neighbors at Z cannot be in X or
have already used their unique off-hull minimum. When T is
inactive the term 3[T inactive] includes any TZ pair.

## Where a side of Y is lost

Call a center P regular if its two flank-side junctions (the
junctions on its own arc, not a putative flank of P) are occupied
and it has no single on that arc. The two junctions then form one
side of Y. The 1372 endpoint loss applies if P has a diameter
partner W not in B. Its proof needs just that W has no center
partner other than P and that both ends of P's arc are occupied:
the unit projection on PW is interior to P's arc, each angular
margin is at least π/3−acos(D/2), and the resulting endpoint
chord exceeds w(1)>m.

If P is regular, P belongs to X and some diameter partner W in
B has a minimum to Y, then P also loses its side. Here we
explicitly require P's **own** flank to be occupied. To see the
transfer, assume every partner of P is in B, as otherwise the
first loss already suffices. Each such partner has P and a
center adjacent to P as its center partners. These adjacent
centers must be distinct by the diameter four-cycle obstruction,
so there are just two partners. Their junctions at P are
occupied by regularity. If the side had length m, the turn
angle β_P between P's diameter rays would satisfy
```
 β_P ≤ 2 asin(m/2)+2(asin(1/2)−asin(1/(2D))) < acos((D+1)/(2D)).
```
This is the short-turn inequality of 1372: the two ray offsets
are bounded by the asin difference, and the last inequality
uses D<1.18 and m<w(1). The other diameter at W to its second
center and the other diameter at P are disjoint. Their line
angle is at most β_W+β_P, and at least 2 acos((D+1)/(2D)) by
the vector-sum bound below. Thus β_W>β_P, so W's flank is longer.
Its disk distance strictly exceeds w at P's flank, which is at
least m since P belongs to X. This contradicts W's minimum.

Only these two loss rules are used. In particular the computation
permits all nine sides in R when no side is charged.

## Distance lower bounds in E

If a pair has distance greater than q m, every path in E
between its endpoints must have more than q edges. We use the
following thresholds d: **at least d edges for diameters and
at least d−1 for spokes**. The graph may be disconnected. No
minimum involving Z or an inactive T is needed in E.

**Basic bound, d=6.** Since w(1) as a function of D is positive
for D>1 and D/w(1) is decreasing (differentiate), the upper
endpoint D=1.18 and w(1)<.21 there imply D/m>5 and 1/m>4.

**Four disjoint diameters inducing at most seven diameter edges,
d=8.** Put
```
            ε=2 acos((D+1)/(2D)),      δ=2 acos(1/D).
```
For disjoint diameters orient the two vectors to the smaller line
angle. Their sum has length twice D times the half-angle cosine,
and equals a sum of two opposite sides of the quadrilateral.
At most one such side is a diameter by crossing. Thus the line
angle is at least ε and is at least δ when there is no diameter
joining their two endpoint pairs. On the circle of unoriented
directions of length π there are four successive gaps. At most
three have an additional diameter joining their endpoint pairs.
Hence 3ε+δ≤π. At D=1.143 one has ε>.711 and δ>1.011, giving a
sum greater than 22/7; both angles increase with D. Therefore
D<1.143. At this endpoint w(1)<.163, giving D/m>7 and 1/m>6.

**Inactive T with two hinges in M, d=9.** The two hinges require
two disjoint three-vertex paths, since the eight active vertices
have maximum degree two. The other two must form an edge. The
two flanks of length m are distinct so at least one is occupied,
giving m≤w(m). There must be an L edge, since otherwise (1)
gives at most 2+9+3+4=18. Its active endpoint has a diameter
partner and the Y endpoint is within one of that partner,
so D≤1+m.

We need a direction observation, also used at the end. The two
arms of a pivot enclose an angle β<π/3 since its flank is below
one. A line crossing both arms strictly cannot have direction
in the open shorter interval between their directions: the
parallel through the pivot would put the two open arms on
opposite sides. Nor can it be parallel to either arm.
Thus between components, the open pivot intervals are disjoint:
neither contains an endpoint of the other, and both are short.
Here the two intervals have length 2 asin(m/(2D))≥m/D each.
The other three cyclic gaps separate edges in different components
and are at least δ. Therefore
```
                π ≥ 3δ+2m/D ≥ 3δ+2(D−1)/D.
```
At D=1.14 we have δ>1 and the right side exceeds 22/7, so D<1.14.
Rationalizing and using m<.21 gives
```
        m ≤ w(m) ≤ (D−1)/sqrt(1−m²/4) < 1.01(D−1).
```
In the middle inequality use
`sqrt(D²−m²/4) ≥ D sqrt(1−m²/4)`.
This proves D/m>8 and 1/m>7. All decimal thresholds are rational
and checked with the degree-six alternating lower polynomial for
cosine, 1.732<sqrt(3), and π<22/7.

## Exact ledger and the remaining two paths

The checker generates the same possible diameter graphs as in
1408, with every center active, at most two center partners per
vertex, mutually meeting or crossing edges and T the only possible
intermediate diameter neighbor. It chooses every gap leaving X
nonempty. For each subset M of hinges it tries every unordered
pair of single-support centers with repetition. The sites Y are
numbered 9 through 17 in center traversal order, putting singles
before the outgoing junction and skipping the gap. Distinct
singles on the same arc are thereby labeled in their actual order.

For each i in A choose no edge or one permitted edge to Y,
respecting the support, pivot and sharing restrictions. Charge
losses at regular centers as above. During the recursion an upper
bound in (1) counts all unprocessed vertices having any L option
and all uncharged Y sides, allowing b=1 whenever any active pair
passes the sharing condition. Once L is chosen, compute b with
its exclusions and try every subset R of uncharged sides large
enough for (1). Breadth-first traversal from each hull vertex
checks the minimum path lengths against all diameters and spokes.

There are 1,680 graph-gap pairs. Counts below include M and
single placement in a layout, and both L and R in a path trial.

| d | Layouts | Path trials |
|---|---:|---:|
| 6 | 65,088 | 1,058 |
| 8 | 65,700 | 24,892 |
| 9 | 3,456 | 1,296 |

Of these 27,246 trials, 24 pass, three for each graph-gap pair
in the receipt. In every one the checker verifies that T is
inactive, the diameter graph consists of two four-vertex paths,
and **the two ends of each path have a common minimum neighbor
in Y**. Indeed every active vertex has exactly one degree-two
neighbor, forcing adjacent degree-two pairs with a leaf at
each end, and the checker compares the two leaf assignments.

For either path U,P,Q,V put α=angle UPQ and β=angle PQV.
The end distance UV is at most 2m. Projecting onto PQ gives
```
            D(cos α+cos β−1) ≤ UV ≤ 2m.
```
Here the sparse-four bound applies (the four leaf edges induce
only six diameter edges), so 2m/D<2/7. If α+β≤π/2, with
0≤α,β≤π/3, then cos α+cos β≥cos(π/3)+cos(π/6)>1+2/7.
Indeed one can increase the angles to total π/2 within those
bounds and the concave sum on that segment has its minimum at
an endpoint. This contradicts the projection.

Consequently each path uses more than π/2 in its two pivot
intervals. They are on opposite sides of the common line direction
PQ, since the outer diameters UP and QV cross and thus U,V
are on the same side of the line PQ (the two crossing open
segments would otherwise lie in opposite half-planes). The
two intervals therefore have disjoint interiors. Across the two
components the intervals are disjoint by the direction observation
above. Four disjoint intervals cannot total more than π on the
circle of line directions. This excludes every remaining trial.

Run Python 3.10+ with assertions enabled:
```sh
python3 verify.py | diff -u receipt.txt -
python3 verify.py --ledger > ledger.txt
```
Each optional ledger line gives the diameter edge list in digit
pairs, gap, two single centers, L and R. The computation does not
use individual mark placements or insert a site at the gap.
