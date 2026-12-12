# A shortest-edge budget forces strict inner convexity at sixteen spokes

**Theorem.** In a nineteen-point exactly-nine-distance counterexample
to Erdős–Pach #132 let H be its seven strict hull vertices and I the
other twelve sites. Assume each hull vertex is diameter-active and
has at least one spoke, meaning a pair to I at the second-largest
length. If there are exactly four pairs in H at that length and
sixteen spokes, then **all twelve sites are strict vertices of I**.
This does not assert that all twelve are supported by spokes.

By the [opposed-junction bound](../n19-h7-four-pair-opposed-junctions-1284/theorem.md)
it suffices to rule out exactly one nonvertex T of I. By the
[hereditary lift](../n19-h7-shorter-spoke-hereditary-lift-1291/theorem.md),
T would be the only unsupported site of I and 409 incidence rows
remain. Use units in which the second-largest length is 1. Write
D for the diameter, R for the diameter of I (the third-largest
length), and μ for the minimum distance, which must occur at least
twenty times. All hull-inner lengths are at most 1.

## The local data

Write G,M for the diameter and unit pairs in H, respectively.
The lists C give the first and last contacts on each center's
arc, a singleton repeated. Omitted smooth contacts are single
contacts internal to a list. Every junction (double contact) is
listed at both centers, and the inner R-graph E has all its
endpoints among the listed sites.

As in the [seventeen-spoke closure](../n19-h7-four-pair-seventeen-closed-1292/theorem.md)
first use the [seven-rank chains](../n19-h7-three-pair-seven-rank-chains-1290/theorem.md).
Their proof uses five hull sites P,B,Q,F,A and three distinct
inner sites X,Y,Z with
```
 PQ=BF=BA=D,    PF=BQ=PX=BX=QY=FY=AZ=FZ=1,    XY=R,
 BP,FQ,FA,AQ,AY <= R,    P,A on the same side of BF.
```
It does not require all inner sites to be supported or strict.
Absence of Y in A's list certifies AY<=R, since Y is R-active.
The checker finds this obstruction on 281 rows.

On each of the 128 remaining rows the checker verifies the
following facts.

* There is a full trapezoid P,B,Q,F with X,Y as above, dropping
  A,Z and the same-side condition. Its bases are a=BP and b=FQ.
* Five boundaries of cyclically successive lists are shared,
  i.e. the preceding end is the following start. At each, at
  least one list has two distinct entries. There is at most one
  singleton center. For each unshared boundary the two centers
  are at distance at most R, and the two endpoints each lack the
  opposite contact. Those endpoints are consecutive among the
  eleven strict sites in the full cyclic order, by the contact
  arc order, since only T is unsupported.
* Call a degree-two diameter center occupied if its two diameter
  partners share a contact J. There is at least one such center
  S, and for each the two partners U,V give a shared boundary,
  with h=UV<=R.
* For a vertex i let N(i) be its diameter neighbors and L(i)
  its neighbors in G union M. Among pairs i,j with
  `N(i) subset L(j)` and `N(j) subset L(i)`, exactly one
  pair remains after removing the two bases. Call it rs.
* On 98 rows with four diameters, S is the only degree-two
  center, rs=UV, and **both bases are shared boundaries**.
  On 30 rows with five diameters, one degree-two center is not
  occupied. It is neither r nor s, and N(r) differs from N(s).

## Three shortest-edge bounds

Set
```
 p=D²−1=ab,    Δ=1−R²,    l=sqrt(1−p/4),    K=l/(1+l).
```
The [full trapezoid bounds](../n19-h7-four-pair-opposed-junctions-1284/theorem.md)
give 0<p<3/4, R<=2l−1, Δ>=pK, and thus
Δ>Rp/2 since 2l>(1+l)(2l−1). Also Δ>p²/2 since K>9/20.

**Strict inner pairs.** The perimeter of a convex polygon of
diameter R is at most πR, by integrating twice its width over
a half turn. Thus 11μ<=πR and μ<2R/7. A minimum pair among
the eleven supported sites must be consecutive among them:
the supporting unit normals differ by at most D+μ<4/3+2/7<sqrt(3).
As proved in the seventeen-spoke closure, this makes the
smaller normal angle less than 120 degrees. A strict inner
site on the corresponding side of the chord would see it
under an angle greater than 60 degrees, impossible for a
shortest side even with ties. Thus there are at most eleven
such minimum edges.

**The nonvertex.** At most **three** supported sites can be
at distance μ from T. Indeed
```
 1−μ > 1−2R/7 >= (10+p)/14 > D/sqrt(3).
```
Here R<=2l−1<=1−p/4 and the last inequality reduces to
104−136p+3p²>0 on the stated range. For every such neighbor
X_i take a supporting center U_i. Then TU_i>=1−μ and every
two centers are at distance at most D. Consequently the
directions of T−U_i have pairwise separation strictly below
120 degrees, by the cosine law. They lie on one arc of length
less than 120 degrees: measured from any one direction with
signed angles in (−120,120), a spread of at least 120 but less
than 240 would violate the pairwise condition.

The directions x_i=(X_i−T)/μ are separated by at least 60
degrees by minimality. Since U_i X_i=1>=U_i X_j, the direction
of T−U_i is in the **closed** circular Voronoi cell of x_i,
where the dot product with x_i is maximal among these directions.
If there were four or more directions, every such cell would
have width at least 60 degrees (half the sum of its neighboring
angular gaps). An arc meeting four cells, even at their endpoints,
must contain two whole intervening cells. This is impossible on
the short arc just found.

**Pairs meeting H.** At an occupied center S put
```
 w=SJ=p/(sqrt(1+p−h²/4)+sqrt(1−h²/4)).
```
The offsets on the perpendicular bisector of UV must have the
same sign since SJ<=1. Hence μ<=w<p/sqrt(3), w²<p, and
```
 D−R=(p+Δ)/(D+R) > (29/20)p/(12/5) > p/sqrt(3).
```
If i in H has a minimum neighbor X in I, every diameter
neighbor j of i must satisfy jX=1 by triangle inequality.
In particular X is not T and an unoccupied degree-two center
has no mixed minimum. For a fixed such diameter neighbor j,
all minimum neighbors X of i with jX<=1, including any in H,
are in a cone about ij with
```
 cos(angle jiX) >= (p+μ²)/(2Dμ) >= (p+w²)/(2Dw).
```
The middle expression decreases up to sqrt(p). The final
expression is the cosine of angle USJ, acute with sine
h/(2D)<1/2. Thus the cone has half-angle less than 30 degrees
and holds at most one minimum neighbor. In particular there are
at most seven mixed minimum pairs.

A minimum pair in H must have the two neighborhood containments
above, since D−μ>R. Neither base can be minimum as a,b>p. Thus
only rs is possible. On a five-diameter row this costs a mixed
slot: one endpoint has a diameter neighbor not shared by the
other, hence at distance at most 1 from the other. Use that
neighbor for the cone. A separate mixed slot is already absent
at the unoccupied center. Hence at most seven pairs meet H on
such a row, even counting rs.

## A possible extra edge

On four-diameter rows only, suppose h=rs=μ. Then μ<p/2.
Indeed h<=w gives h²<p, so with z=h²/4 in (0,1/4), the
denominator of w exceeds sqrt(1+3z)+sqrt(1−z)>2.

At an unshared boundary of i,j write X,Y for their respective
end and start. The opposite contacts are absent, so
```
  2Δ <= iX²+jY²−iY²−jX² = 2(i−j)·(Y−X) <= 2R |X−Y|.
```
Thus XY>μ since Δ>Rp/2. Both unshared boundaries are lost.
Also at J, choose the next contact W from J along a nonsingleton
list of U,V, say U. The two centers cannot share W as well.
Hence
```
  Δ <= VJ²−VW²−UJ²+UW² <= 2h |W−J|.
```
Since Δ>p²/2>2μ², this loses another strict inner side, internal
to a list. Even allowing eight minimum pairs meeting H gives
at most 8+3+(11−3)=19 pairs. This rules out the extra edge.

## Two perimeter costs

We now have at most seven minimum pairs meeting H and three
from T to supported sites. At least ten of the eleven strict
inner sides must therefore be minimum. Put
```
                     κ = Δ/(2μ).
```
The two displayed inequalities above work without h=μ and
at **any** shared boundary, with h denoting the corresponding
distance between centers. They give the following costs in
the perimeter of H, at most πD.

* Each unshared minimum side costs at least 2κ in its hull side.
* A shared boundary costs at least κ if the adjacent step from
  its junction along either of its lists is a minimum side.
  Take the actual next contact there, including a smooth one
  when present. This step is a strict inner side by support
  order. Any junction with two nonsingleton lists has two
  distinct such steps and therefore pays, since at most one
  strict inner side is not minimum.

At least one unshared side is minimum, so 2κ<=R. If both are
minimum, at least four of the five shared boundaries pay:
at most one has a singleton list, which cannot be shared on
both sides since a site has at most two spokes. Thus the
perimeter of H is at least **8κ**.

If only one unshared side is minimum, every step within a list
is minimum and all five shared boundaries pay. On the
five-diameter rows the unoccupied center alone removes a mixed
slot; if rs is minimum the further loss proved above offsets
that edge. Hence at most **six** minimum pairs meet H there,
requiring all eleven strict inner sides minimum. So the case
of just one unshared minimum only occurs on four-diameter rows.
Both bases pay, so p>=κ². Counting the occupied flank h separately
from the other four shared hull sides and the unshared minimum
gives perimeter at least **6κ+h**.

## Numerical inequalities with rational certificates

We verify that both lower bounds exceed πD in their applicable
ranges. Write U=2l−1. From h<=R<=U, μ<=w and Δ>=pK,
```
 κ >= t = (K/2)(sqrt(1+p−U²/4)+sqrt(1−U²/4)).
```
When an unshared side is minimum, μ>=Δ/R>=pK/U. Therefore
```
 sqrt(4−h²) = p/w−w <= U/K−pK/U.
```
This uses decrease of p/x−x for positive x. Use the last
inequality to lower-bound h in the one-boundary case.

The checker covers 0<=p<=3/4 by 75 closed intervals of length
1/100. It rounds square roots outward to multiples of 10^(-8)
by integer square roots and otherwise uses exact fractions.
On a bin [lo,hi], use the upper bound u for U at lo and lower
bound k for K at hi. Form a lower bound t0 on t by replacing
K,U,p by k,u,lo respectively. Discard a bin if 2t0>u;
otherwise check 8t0>(22/7)sqrt(1+hi). If hi>=t0², also set
c=u/k−lo·k/u and check
```
           6t0+sqrt(4−c²) > (22/7)sqrt(1+hi).
```
All square roots are evaluated only on nonnegative radicands.
There are 49 discarded bins, 21 requiring only the first
perimeter test and five requiring both. All checks pass.
This proves the theorem.

## Replay

Run with assertions enabled, Python 3.10+:
```sh
python3 ../n19-h7-three-pair-strata-1243/strict.py --strict-rows > rows.txt
python3 ../n19-h7-shorter-spoke-hereditary-lift-1291/verify.py rows.txt --residual > cases.txt
python3 verify.py cases.txt
```
Use `--ledger` for row numbers and local witnesses: the chain
tuple (P,B,Q,F,A,X,Y,Z), or the trapezoid tuple (P,B,Q,F,X,Y)
and occupied triples (S,U,V), plus the unoccupied center and
rs on five-diameter rows. The earlier classification and exact
rank checks are inherited; the 409 input lines are pinned by
digest.
