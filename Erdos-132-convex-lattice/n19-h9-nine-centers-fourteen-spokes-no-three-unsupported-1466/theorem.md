# Three unsupported sites are impossible at fourteen spokes and nine centers

**Theorem.** In a nineteen-point exactly-nine-distance counterexample
to Erdős–Pach #132 with nine strict hull vertices, all nine supporting
spokes, and fourteen spokes, exactly three unsupported sites are
impossible. Together with
[1458](../n19-h9-nine-centers-fourteen-spokes-no-one-unsupported-1458/theorem.md)
and [1462](../n19-h9-nine-centers-fourteen-spokes-no-two-unsupported-1462/theorem.md),
this forces all ten other sites supported, four occupied junctions,
six singles, and the weak gap with every pivot flank vacant.
That remaining row is not excluded.

## Geometry and two three-path cases

Normalize the second length to one. Suppose three of the ten
nonvertices are unsupported. By 1458 the other seven, Y, are
all junctions of the nine unit disks centered at the strict hull
vertices H, with no singles. The two vacant junctions cannot
share a center since all centers are used. There are at least
six marks (unit hull pairs), since the ten nonvertices have
pairwise distances below one. Let G be the diameter graph, D
the diameter, m the minimum, B the set of pivots (degree two)
and X the pivots with occupied flanks. Each diameter partner
pair of a pivot is consecutive in cyclic H. We have
```
      X nonempty,   D<1.18,   p=D²−1>m²+sqrt(3)m.
```

For the two possible graphs G consisting of three isolated
three-vertex paths use just the forced mark lists in 1458.
These lists were obtained from the diagonal condition without
using the minimum matching or occupancy. For each graph all
27 pairs of disjoint vacancies are excluded by the arm tests
of [1452](../n19-h9-six-or-more-marks-nine-centers-at-most-fourteen-spokes-1452/theorem.md)
and [1431](../n19-h9-five-second-pairs-nine-center-excluded-1431/theorem.md).
For clarity, B in an arm word denotes a vertex, not a set.
In either cyclic orientation take B,P,A,F,Q in that order,
P immediately after B and Q immediately after F. The only high
distances among them are BF=BA=PQ=D and BQ=PF=1. Require
occupied BP,FQ and the junction between Q and its next center
(armQ) or P and its next center (armP), with that next center
outside the word. We check exactly these hypotheses; they use
no lower bound on the number of singles, no smaller packing
clip and no other incidences. There are 51 armQ and 3 armP
calls. No old interval leaves are counted as new.

## First minimum ledger on the other eleven graphs

As in 1462, four disjoint diameters inducing at most seven
edges give D<1.143, m<.163, D/m>7. Let M,L,R respectively
be the minimum edges in H, from H to Y, and within Y, and
put E=M union L union R. The local rules in 1462 hold unchanged:
M uses only hinges, L is a matching, and R uses only polygon
sides. Every member of L now joins a pivot in X to its own
junction, since there are no singles. If an occupied flank is
in M, all pivots contributing to L have occupied flanks in M
by monotonicity and uniqueness of the nearest point. Each
unsupported site has at most three minimum neighbors in H
union Y, by [1434](../mixed-minimum-projection-vacant-junctions-1434/theorem.md)
with the same graph and metric hypotheses as in 1462. We allow
all three pairs among the unsupported sites, so
```
                          |E| ≥ 20−9−3 = 8.                 (1)
```

Each side of Y follows one center arc or two with a vacancy
between. If a side is minimum, **each** of those arcs has chord
at most m. Indeed its endpoint normals differ by at most D+m
in norm, less than sqrt(2). The short normal turn must follow
the portion without an intervening Y vertex, since such a
vertex would subtend a minimum chord at more than 90 degrees.
All forward chord vectors on this portion lie between the
corresponding forward tangents, in a sector narrower than
90 degrees. The full chord is at least as long as each piece.
This is the local argument of
[1438](../n19-h9-five-second-pairs-eight-center-two-unsupported-excluded-1438/theorem.md);
the vacancies cannot be consecutive and the argument is
separate for each side.

Remove the side touching an arc centered at i if any of the
following holds; a side is removed only once.

1. i has a diameter partner of degree one.
2. i belongs to X and has a diameter partner used by L.
3. i has two diameter partners, both used by L.

For 1 use the endpoint margin calculation of
[1369](../n19-h9-three-second-pair-nine-center-one-unsupported-excluded-1369/theorem.md).
It concerns the full geometric arc, not the occupancy of its
ends: the unit projection toward the leaf has angular margin
at least π/3−acos(D/2) at each end, so the chord exceeds
w(1)>m, where w(h)=sqrt(D²−h²/4)−sqrt(1−h²/4).
For 2, unless 1 applies, both partners are pivots. Their
geometric flank junctions give the two ends of this arc.
If the chord were at most m the turn between the two diameter
rays at i would be at most
```
      2 asin(m/2)+2(asin(1/2)−asin(1/(2D))) < acos((D+1)/(2D))
```
by the short-turn bound of 1369. The displacement of either
ray to its arc endpoint is bounded by the indicated asin
difference even at a vacancy, as in 1438. The mixed partner's
turn is no larger than i's, since that partner's w equals m
and i in X has w at least m. The two turns cannot be this
small: the two disjoint outer diameters require their sum at
least 2 acos((D+1)/(2D)) by the vector-sum bound. For 3 the
two actual mixed junctions share i, so use the shared-center
loss of 1462 whether or not i lies in X.

Generate graphs with degrees one or two and crossing disjoint
edges, retaining the least labeling under dihedral symmetry.
For each allowed vacancy pair with X nonempty, try all hinge
subsets M, all allowed subsets of X giving L, and all subsets R
of the unremoved sides satisfying (1). Check shortest paths in
E: diameter endpoints need at least eight steps and unit spoke
endpoints at least seven. The 291 graph-vacancy rows give 73
trials and 31 survivors. The verifier checks that each survivor
has L nonempty, so D≤1+m by comparison with a diameter
partner. Thirty survivors have |E|=8 and one has |E|=9.

## Two supported neighbors at most

In each survivor an unsupported site Z has at most two
minimum neighbors in Y. We detail the transfer of the
two-neighbor argument of
[1419](../n19-h8-four-second-pairs-three-unsupported-excluded-1419/theorem.md),
including where its graph check changes.

Suppose Z has three such neighbors U,V,W. Each has two
unit outward normals to the disk intersection. These six
normals lie in a sector of width below 120 degrees since
each pair differs by at most D+2m<sqrt(3). Use U,V,W in
sector order. The normals at each point are in its open
angular cell among the three rays from Z, so the order
agrees with the boundary order. Write 2α,2γ for the
successive angles about Z, c=(α+γ)/2. Write AB and CF for
the supporting pairs at U,W in that order, and h=AB, k=CF.
Here letters denote vertices. If ψ is the normal span from
U−A to W−F, equations (2),(3) of 1419 give
```
  π/6 ≤ c < π/3,       ψ ≥ 2c+m+h+k,
  AF ≥ 2 sin(ψ/2)−2m sin(2c).
```
Indeed the two interior cell boundaries differ by 2c, with
additional normal margins asin(m sin α), asin(m sin γ)
whose sum is at least m, plus both junction turns
2 asin(h/2), 2 asin(k/2). Neither inequality uses occupancy
of the other junctions.

Thus AF>1 and AF=D. An intervening **supported site**
between U,V or V,W would force c≥π/6+m/2 by the tangent
angle argument in 1419: the intervening angle exceeds
π/3+2m since the two exterior junction turns subtract at
least 2m from the normal span. This would force AF>D.
Also if either h or k is at least 1.6m then the initial
bound gives ψ/2≥c+1.8m and AF>D. These are the three scalar
comparisons in 1419, using respectively offsets 1.5m,
2m (after the increase in c) and 1.8m. Their domain
D<1.19656, m<.22107, D≤1+m contains this one.

Consequently we need check only triples of consecutive
**occupied** junctions, which need not be consecutive among
all geometric junctions. For every such triple in every
survivor, A,B,C,F are distinct and the verifier checks at
least one of the following.

* **Short:** AF is not a diameter.
* **Left:** BF≤1 and B has a diameter partner T not shared
  with A. Then, assuming AF=D,
  `2p≤BT²−AT²+AF²−BF²≤2h·TF`. Hence h≥p/D>1.6m by
  the same estimate as in 1419 (or use D>1+.86m and the
  monotonicity of D−1/D together with the stronger
  D>sqrt(1+sqrt(3)m+m²)).
* **Right:** the reflected condition at C with AC≤1, giving
  k≥p/D>1.6m.
* **Both:** BF and AC are both diameters. Now B,F,A,C is a
  three-edge diameter path. Its turns at F and A are
  2 asin(h/(2D)) and 2 asin(k/(2D)). Their sum is at least
  2 acos((D+1)/(2D)), so max(h,k)≥sqrt(D(D−1))>1.6m
  since D−1>.86m and m<.163.

This exhausts the 217 ordered boundary triples (one orientation
suffices by symmetry). Thus at most two Y-neighbors are possible.

## A path or a triangle among unsupported sites

At least eleven minimum edges touch the three unsupported
sites. Their internal edges therefore form either a path or a
triangle. In the path case all three sites have three minimum
neighbors each in H union Y; in the triangle case at least
two do. In either case there are adjacent unsupported sites
Z,Z' both with three such neighbors. Each has one hull and
two Y minimum neighbors by mixed injectivity and the
two-neighbor result.

At Z let P be the diameter partner of its hull minimum neighbor
(choose any if necessary) and q=Z−P. Then 1≥|q|≥D−m>1−.14m>.96.
Use the rays of length m from Z to its two Y-neighbors and all
its unsupported minimum neighbors. All lie within 100 degrees
of −q, since their ends are in P's unit disk and
```
      (|q|²+m²−1)/(2m|q|)>−.14/.96>−1/6.
```
Here sin(10 degrees)>1/6. Their pairwise separations are at
least 60 degrees. In the lifted interval from −100 to 100
degrees neither Y-neighbor can be interior in the list of
three or four rays. Indeed an interior ray has both adjacent
angular midpoints within 70 degrees of −q. For a Y-neighbor
with support S, the vector Z−S lies in that ray's angular
cell, between these midpoints, since the neighbor maximizes
distance to S among the ray ends. But |Z−S|≥1−m>.83
and .83²+.96²>D², so the vector makes an acute angle with q.
This is impossible.

Thus the ray to Z' is interior, within 40 degrees of −q.
Likewise its reverse is within 40 degrees of −q' defined
at Z'. Hence q,q' are separated by at least 100 degrees,
implying
```
       |q−q'| ≥ 2·.96 sin(50 degrees) > 1.44 > D+m,
```
contrary to the triangle inequality. This argument extends
the equality test of 1419 to the path, so it also disposes
of the single survivor with one unit of slack.

## Replay

With Python 3.10+ and assertions enabled:
```sh
python3 verify.py | diff -u receipt.txt -
python3 verify.py --ledger > details.txt
```
Columns after G are armQ, armP, graph-vacancy rows for the
minimum ledger, trials, survivors with eight and nine edges,
and triple counts short, left, right, both. The optional
details print each arm call (G, vacancies, marks, name,
BPFQA, continuation) and each path survivor (G, vacancies,
M,L,R; Y numbered from 9 in outgoing junction order, skipping
vacancies). This replay uses the earlier arm certificates
and scalar estimates without rerunning them.
