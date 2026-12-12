# Nine marks force at most seven diameter endpoints

**Theorem.** In an exactly-nine-distance nineteen-point
counterexample to Erdős–Pach #132 with nine strict hull
vertices, if at least nine hull pairs have second-largest
length, at most seven hull vertices are diameter-active.

There is **no** hypothesis on the number of centers,
the support of the ten nonvertices, or the gap at the
minimum. In particular, when there are seven centers
and at least nine marks, both noncenters are inactive.
The theorem does not rule out this last possibility.

## Counting with only diagonal sums

Normalize the second length to one. Write D for diameter,
G for the diameter graph, U for hull marks (unit pairs)
and e=|U|. A diameter-active vertex is an endpoint of G.
The diameter is rare by the planar diameter bound.
Consequently every other length occurs at least twenty
times. There are seven low lengths, below one, starting
at or above 1/128 with ratios at most two up to one,
as in [1589](../n19-h9-eight-centers-low-spokes-excluded-1589/theorem.md).

Every diameter endpoint is a strict hull vertex.
A unit neighbor of a nonvertex must be diameter-active,
else that nonvertex is a farthest point, impossible by
strict convexity of squared distance. A nonvertex has
at most two unit neighbors by the nonextreme-site
corollary of [1030](../second-distance-local-degree2-1030/README.md);
a second nonvertex exists. Thus at **nine** marks at
least eleven spokes (unit pairs from hull to nonvertices)
force a nonvertex with precisely two active supports
and low distances to all remaining sites. Call this a
double. The proof will not require a nonvertex double
at ten marks.

Suppose there are eight or nine diameter endpoints.
On the cyclic hull labels 0,…,8 take all diameter sets
with this endpoint condition and all mark sets of size
**at least nine** outside G, imposing only these tests
on disjoint noncrossing pairs:

* two diameters are impossible;
* a diameter and a mark require both crossing diagonals
  to be diameters;
* two marks require at least one diameter diagonal.

Indeed the diagonal sum strictly exceeds the given
sum. No assumption on radial lists, active degree
or spoke counts enters the enumeration. Keep the least
diameter edge list over rotations and reflections and
then the least mark list under its stabilizer. There
are 293 and 98 diameter lists on eight and nine endpoints
respectively before marks, and sixteen combined lists.

With nine active, the sole row is the nine-cycle of
step-four diameters with all step-three chords marked.
The rigidity and regular-hull exclusion of
[1485](../n19-h9-nine-centers-twelve-spokes-noncyclic-1485/theorem.md)
apply. They use the step-four and step-three chords,
then at least eleven spokes and the seven low lengths,
not that every vertex supplies a spoke.

## Replacing centers by active points

Let there now be eight active hull vertices and call
the unique remaining hull vertex T. In particular T
is low to every nonvertex and in the intersection of
the unit disks of the active points. Number the active
vertices in cyclic order 0,…,7 starting just after T.
In every list the mark neighbors of T are 3 or 4 or
both; at ten marks they are both. In the following table
retain only pairs among the eight active points, which
are indexed in **path** order for P8 and otherwise in
a new cyclic order up to rotation and reflection. Write

    G₀=04 15 26 37,        U₀=03 05 14 16 25 27 47.

| Row | Diameters | Active marks | e=9 | e=10 |
|---|---|---|---:|---:|
| P8 | successive path edges | all third and sixth path steps | 2 | 0 |
| P6 | 03 04 14 15 26 37 | 05 13 16 25 27 36 47 | 2 | 0 |
| chain0 | G₀ | U₀ | 5 | 0 |
| chain1 | G₀ | U₀ and 36 | 1 | 1 |
| chain2 | G₀ and 36 | U₀ | 4 | 0 |

Use the local coordinates, signs, direction bounds
and rank tests of 1589 with the eight active points
in place of its eight centers. In particular their
strict cyclic order and exact pair lists are unchanged.
In P8 these chords force eight regular nonagon points;
the lens calculation there puts the whole intersection
of their unit disks inside their convex hull, impossible
for T. This needs no spoke.

The remaining charts require care: an active vertex
need **not** supply a spoke. We do not assume all
eight disks have boundary arcs. The two supports of
a double need not be consecutive in active order.
The following broader replays replace the junction
tests of 1589.

* **P6.** Use the same alternating path 7,3,0,4,1,5
  in counterclockwise active order. As there, divide
  by D and let A=1/D². For a nonvertex double try
  every unordered pair u,v of the eight points,
  q=|v−u|² in [1/65536,1]. Try both signs of

      (u+v)/2 ± sqrt(A/q−1/4) J(v−u),

  where J is counterclockwise quarter-turn. A double
  has six additional low distances to active points;
  require some choice compatible with all those lows
  and the fifteen low active pairs.
* **Chains.** Use second-length units and the clockwise
  order B,P,K,Y,F,Q,R,A of 1589. In particular the three
  full trapezoids, the recovery of A from its two marks,
  Y=F+(B−A)(D²−1)/|B−A|², and YR low, unit, diameter
  respectively are unchanged. For a point at unit
  distance from u,v use

      j(u,v)=(u+v)/2−sqrt(1−z²/4) J(v−u)/z,    z=|v−u|.

  For an arbitrary double try **all 56 ordered pairs**:
  reversing the pair gives the opposite sign. Use
  z in [1/128,2] so the two supports may themselves
  be a unit or diameter pair. Distances from the
  double to the remaining six letters must be low.

  In chain0 and chain2 T has two marks at consecutive
  active points i,i+1, and lies beyond the opposite
  side i+4,i+5 modulo eight, checked in the incidence
  scan. Indeed before relabeling T is inserted between
  7 and 0 with marks to 3,4. Thus in clockwise active
  order T is right of the directed support chord by
  strict convexity, giving **j(i,i+1)**, and left
  of the opposite directed side. Try all eight cyclic
  choices with those sign conditions. Include T's
  six low active distances. Also require the arbitrary
  nonvertex double above with low distance to T.
  No support pair is skipped, even T's own.

  In chain1 use the exterior width test of 1589: some
  directed choice of opposite sides has the second
  width more than twice the first, else every point
  in all eight disks lies inside the active polygon.
  Require a double with six active lows, trying all
  ordered pairs as above. At nine marks it exists
  among the nonvertices. At ten marks **T itself**
  supplies these distances, and no further point is
  required.

## Replay

Use Python 3.10+ and GCC C++20 with assertions enabled.

    g++ -O3 -std=c++20 p6.cpp -o p6
    g++ -O3 -std=c++20 chain.cpp -o chain
    (python3 -B scan.py && ./p6 && ./chain) | diff -u receipt.txt -

Use --ledger on scan.py to print all sixteen G,U
lists in digit pairs and the original vertices in
local chart order. The two chart programs use the
same closed bisections through depth 18, additional
contact tests from depth seven and outward integer
intervals in units of 2^−34 as 1589. Relative to
that code only the contact choices and corresponding
denominator guards just described change. P6 uses
strictly separated squared low intervals; chain
also propagates the minimum rank gaps forced by
successive length ratios at most two. Choices are
independent and a box survives if any choice passes.

After P6 the receipt gives open, initial bounds,
intersection denominator, completion, low miss,
palette and double failure counts. Each chain row
gives open, bounds, comparison walk, rank, high miss
and exterior or double failure counts. All open
counts are zero, proving the theorem.
