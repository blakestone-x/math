# Four hull second-distance pairs cannot have seventeen spokes

**Theorem.** Consider a nineteen-point exactly-nine-distance
counterexample to Erdős–Pach #132 with seven strict hull vertices
H, each diameter-active and each supporting a spoke to one of the
other twelve sites I. A spoke has the second-largest length. If
exactly four pairs in H have that length, there cannot be
seventeen spokes.

We start from the 105 seventeen-spoke rows in the
[opposed-junction proof](../n19-h7-four-pair-opposed-junctions-1284/theorem.md).
By the [trapezoid reduction](../n19-h7-active-seventeen-spoke-trapezoids-1276/theorem.md)
all twelve sites of I are supported and strict in I. Normalize
the second-largest length to 1. Write D for the diameter, R for
the diameter of I (third-largest), and μ for the global minimum.
All hull-inner distances are at most 1. Since the diameter is
rare, a counterexample must have at least twenty pairs at μ.

## Local data

Write G for the full diameter graph, M for the full set of unit
pairs in H and E for the R-graph on I. The cyclic list C_i gives
the first and last spoke contacts at center i, or its singleton
twice. Intermediate contacts are smooth single contacts; every
double contact is a junction and every R-active inner site is
listed wherever it is a contact.

Use first the local [seven-rank chains](../n19-h7-three-pair-seven-rank-chains-1290/theorem.md).
For five distinct hull sites P,B,Q,F,A and three distinct inner
sites X,Y,Z test
```
 PQ=BF=BA=D,    PF=BQ=PX=BX=QY=FY=AZ=FZ=1,    XY=R,
 BP,FQ,FA,AQ,AY <= R,    P,A on the same side of BF.
```
The side follows from cyclic order, and AY<=R is exact from
absence of Y in A's list since Y meets an R-edge. The chain
obstruction uses these local lengths and the seven ranks below
1, not the total number of marked hull pairs. It excludes 91
rows. For the other fourteen the checker verifies:

* A full marked trapezoid P,B,Q,F with X,Y exists (the first
  display without A,Z), with bases a=BP, b=FQ at most R.
* There is a unique degree-two diameter center S. Its two
  partners U,V have h=UV<1 and share an inner contact J.
* Let N(i) be the diameter neighbors and T(i) the neighbors in
  G union M. Among pairs i,j satisfying
  `N(i) subset T(j)` and `N(j) subset T(i)`, the only pair
  outside the two trapezoid bases is UV.
* There are two unshared boundaries. At each, for successive
  centers i,j, the last contact L of i and first contact K of j
  are distinct and each absent from the other's list, and
  ij<=R. Hence jL,iK<=R: a second support would be listed.
  These are consecutive sites of I in the full cyclic order,
  since all sites are supported and any omitted smooth contacts
  lie inside their own lists, not across a boundary.

Here and below symbols for sites in different tests may refer
to the same site unless a distinctness condition is imposed.

## The minimum can only join consecutive inner sites within I

Set p=D²−1, Δ=1−R² and l=sqrt(1−p/4). The full trapezoid
calculation in the opposed-junction proof gives
```
 p=ab<3/4,     R<=2l−1,     Δ/p>=l/(1+l)>9/20.
```
In particular D<4/3. Also Δ>Rp/2, since 0<l<1 and
2l>(1+l)(2l−1).

The perimeter of the strict twelve-gon I lies between 12μ and
πR: integrate its absolute projected edge lengths over a half
turn to obtain twice the perimeter, and the sum at each direction
is twice the width. Thus μ<=πR/12<1/3.

Take XY=μ in I. Choose any supporting unit disk at each endpoint,
with centers A,B respectively. The outward unit normals
u=X−A and v=Y−B satisfy
```
                |u−v| <= μ+D < 5/3 < sqrt(3).
```
Put XY horizontal, with Y on the right. Since each disk contains
the other endpoint, the horizontal components obey
u_x<=−μ/2 and v_x>=μ/2. Take their angles α in (π/2,3π/2)
and β in (−π/2,π/2). Reflect vertically across the line XY
if necessary so that 0<α−β<2π/3, possible by the strict
normal difference bound.

If any site Z of I were above XY, the base angles of XYZ at
X,Y would be at most α−π/2 and π/2−β respectively, by the
two supporting half-planes. Their sum would be below 2π/3.
Then the angle at Z would exceed π/3, impossible even with
ties: the side XY is a shortest side of the triangle. Thus XY
is a hull edge of I. There are at most twelve such pairs.

## At most seven hull-inner minima

The contact J of the two partners of S lies on the perpendicular
bisector of UV. Its offset sqrt(1−h²/4) from the midpoint is on
the same side as S's offset sqrt(1+p−h²/4), since SJ<=1 rules
out the sum. Hence
```
 μ <= SJ = w = p/(sqrt(1+p−h²/4)+sqrt(1−h²/4)) < p/sqrt(3).
```
In particular w²<p and
```
 D−R=(p+Δ)/(D+R) > (29/20)p/(12/5) > p/sqrt(3).
```
For any hull vertex i and a fixed diameter neighbor j, a
minimum neighbor Z in I therefore satisfies jZ=1. The possible
points lie on the two circles of radii μ and 1 about i and j.
The angle θ at i from ij to iZ satisfies
```
             cos θ = (p+μ²)/(2Dμ).
```
The right side decreases up to sqrt(p), so θ is at most the
corresponding angle at w, namely angle USJ, whose sine is
h/(2D) and which is acute. Thus θ<π/6. Two distinct intersections
would be at distance 2μ sin θ<μ. There is at most one such
neighbor per hull vertex.

## A hull-hull minimum costs an inner edge

If there is no minimum pair in H, the total is at most 12+7=19.
Otherwise for any such pair i,j the triangle inequality and
D−μ>R imply N(i) is contained in T(j) and conversely with i,j
exchanged. The trapezoid bases are both larger than μ since
a,b<1, ab=p and μ<p. Therefore only UV can be a minimum pair.

Now h=μ<=w, so h²<p. Putting z=h²/4 in (0,1/4), the denominator
in w is greater than sqrt(1+3z)+sqrt(1−z)>2. For the last
inequality square the sum and use
(1+3z)(1−z)>(1−z)². Hence
```
                       μ < p/2 < Δ/R.
```
At either unshared boundary described above,
```
 2Δ <= iL²+jK²−iK²−jL² = 2(i−j)·(K−L) <= 2R |K−L|.
```
Thus KL cannot be a minimum. Losing even one consecutive inner
pair gives at most 11+7+1=19 minimum pairs. This is the final
contradiction.

## Replay

Use Python 3.10+ with assertions enabled:
```sh
python3 ../n19-h7-three-pair-full-support-1249/verify.py --residual > rows.txt
python3 ../n19-h7-four-pair-opposed-junctions-1284/verify.py rows.txt --residual > cases.txt
python3 verify.py cases.txt
```
The checker pins the 105 incidence lines by digest. Add
`--ledger` to list the one-based row and the chain tuple
(P,B,Q,F,A,X,Y,Z), or the full trapezoid tuple (P,B,Q,F,X,Y),
(S,U,V,J), eligible hull pairs and unshared boundaries
(i,j,L,K) for the minimum argument. The preceding classification
and exact rank certificates are inherited. No smaller spoke
count is excluded by this theorem.
