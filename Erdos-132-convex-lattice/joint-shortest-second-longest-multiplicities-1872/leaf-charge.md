# A second-length charge for repeated diameter leaves

Let the largest and second largest distances in a finite planar set H
be D and 1, respectively, where 1<D<√2. Assume every site in H
meets one of these two lengths. Let A be the set of sites incident
with a diameter, B the rest, with a=|A|≥3, b=|B| and h=a+b.
Let N be the number of unit pairs. A leaf is an active site
(i.e. an element of A) having exactly one diameter mate. Write
k_P for the number of leaves mated to P∈A and put
```
    L = ∑_P max(0,k_P−1).
```
A funded single means a site in B with **exactly one unit neighbor
in H, and this neighbor in A**. Write l for their number.

**Lemma.** In these conventions,
```
                        3h−2N ≥ 2L+l.                       (1)
```
We give the needed charge directly. The jump counting and the
inactive-chord cuts are shared with the companion jump-deficit
argument; the proof here does not require its full theorem or
any assertion about a diameter graph induced by four endpoints.

## Contacts

A lies in strictly convex position: at a diameter endpoint the
disk centered at its mate with radius D exposes that endpoint
alone by its tangent. A site X in B is within one of every site.
It has at most two unit neighbors in A. Otherwise three such
neighbors lie on the unit circle at X on an arc of width <π/2:
all pairwise angular separations are <π/2 since D<√2, so unwrap
around one direction. Take a diameter mate T of the middle
neighbor. The direction opposite XT lies between the first
and last of the three directions. In fact, since the middle
one is farthest from T among the three, this opposite direction
is in its angular nearest-direction cell, bounded by the two
adjacent bisectors. Thus all three directions make angles <π/2
with it, so all three distances to T are >1 and hence D. This
is impossible for three distinct unit-circle points since T≠X.

A unit pair entirely in B will be called a cut. Its two ends
are strict vertices of H, by their respective partners' unit disks.
For any cut XY place X,Y at (±1/2,0). All sites are in the unit
lens of X,Y. Two other sites in the same closed half-lens have
distance <1: if y_U≥y_V≥0 then
```
    |U−V|² ≤ (x_U−x_V)² + y_U² < max(|U−X|²,|U−Y|²) ≤ 1
```
since −1/2<x_V<1/2. Reflect for the lower half. Thus every
diameter or unit pair disjoint from a cut crosses it strictly.

## Charging an active mark to a row exit

Label A cyclically modulo a. List **all** oriented diameters (i,j),
i<j<i+a, including all translates by (a,a), in lexicographic
order. Coordinates are nondecreasing: a decrease in the second
would give nested disjoint diameters, impossible since the two
diagonals of a convex quadrilateral have greater sum than either
pair of opposite sides. Both coordinates take every integer, so
consecutive steps are (1,0),(0,1) or (1,1). A row or column
(the entries with a fixed first or second coordinate) is one
nonempty interval in this list. The map (i,j)↦(j,i+a) preserves
order, exchanging rows and columns with the indicated offset.

Write a unit pair in A as (i,j) with i<j<i+a. Row i and column j
are disjoint, so exactly one precedes the other. Replacing (i,j)
by (j,i+a) if necessary, we may and do suppose row i comes first.
Let (i,v) end the row and (w,j) start the column. An intervening
diameter (k,t) has i<k<t<j. The diagonal-sum inequality then
forces both (i,t) and (k,j) to have length D: their sum exceeds
D+1 and no length lies strictly between 1 and D. Monotonicity
and the choices of v,w give t=v and k=w. So either the step
after row i is (1,1), or it is (1,0) immediately followed by
(0,1). In both cases j=v+1. Thus each active unit pair is
charged injectively to one of the a row exits modulo a.

The diameter neighbors of a pivot P are consecutive in the other
coordinate. Every intermediate neighbor is a leaf, since its row
is bracketed by rows meeting the same column. It follows that
the leaf neighbors of P themselves are consecutive in that fan.
Each successive pair of leaves forbids the row exit from the
first: it is a (1,0) step not followed by (0,1), since the next
leaf has just one diameter neighbor. These L forbidden exits are
distinct, including across the cyclic seam.

For an inactive strict hull vertex Z between i and i+1 in hull
order, use the row exit (i,v) to (i+1,w), where w=v or v+1.
Any unit neighbor of Z that is a strict hull vertex has position
in [v,w], unwrapping after Z and giving intermediate vertices
nonintegral labels. An earlier neighbor would put this unit
chord inside the interval of the diameter (i,v); a later neighbor
would enclose the diameter (i+1,w). In either case the two
diagonals would both have to be diameters, impossible at Z.

Consequently each cut joins a pair of gaps carried by a (1,1)
step: gap i to i+1 and gap v to v+1. Distinct such gap pairs
are disjoint as lists of gaps, by the row/column exchange above.
Let q count gap pairs containing at least one cut. Each forbids
two more row exits: their candidate marks (i,v+1),(i+1,v)
would not cross the cut, or are coincident endpoints. These
exits are not among the L single-coordinate steps. Therefore
```
                # unit pairs within A ≤ a−L−2q.              (2)
```

## Paying for cuts

Let r count sites meeting cuts. In each of the q gap pairs
write r₁,r₂ for these endpoint counts on the two sides. In the
two forward orders, the cuts have weakly increasing coordinate
pairs, since disjoint cuts must cross. Thus there are at most
r₁+r₂−1 cuts there. From these sites to A there are at most
four unit pairs. Indeed the only possible A neighbors on each
side are the bounding endpoints of the other gap. Only the first
cut endpoint on the given side can meet the first opposite
bounding endpoint at unit distance: otherwise this unit pair
would not cross a cut at the earlier endpoint. Similarly only
the last can meet the last. This also works if the two gaps
share a bounding vertex. Thus all unit pairs meeting these r
sites number at most r+3q.

The other sites of B are either funded singles or double contacts
to A; put v=b−r−l for the number of doubles. We claim
```
                              v ≤ a−2q.                      (3)
```
If q=0 and b≥2, intersect the closed unit disks centered at A.
This intersection has interior by the midpoint of two B sites.
Each center contributes at most one nontrivial boundary arc,
since on its circle every other disk cuts out an arc of width
<π (or nothing or a singleton), and intersections of such arcs
are connected. Each double is a transition between two such
arcs, since exactly two constraints are tight and their circles
meet transversely. There are at most a transitions around the
boundary. For b<2 the q=0 bound is immediate.

For q>0 select one cut in each gap pair. These q chords have
distinct ends and cross pairwise. They divide the cyclic list
of A into 2q nonempty blocks, with any two blocks separated by
some selected chord. Indeed the selected ends appear in some
order followed by their mates in the same order, as seen by
cutting at any one chord and using crossing. Moving between
distinct blocks by at most q cuts changes at least one side.
Both supports of any counted double lie in one block by the
half-lens observation, since the double is not a cut endpoint.

A block of k centers supports at most k−1 such doubles. Use
one of the selected cuts horizontally, taking the block above
its line, so all these double sites lie below the line. Each
double lies at a tie for the maximum of the lower circle functions
```
       f_i(x)= y_i − √(1−(x−x_i)²),        −1/2<x<1/2
```
of its block, since it lies in all the disks. For x_i<x_j the
difference f_i−f_j is strictly increasing by differentiation.
Centers with equal abscissas cannot tie. Thus the maximum
changes only from larger to smaller center abscissas, with
at most k−1 tie locations; each location gives only one point.
This proves (3) on summing.

Finally (2) gives
```
 N ≤ a−L−2q+r+3q+l+2v = h−L+q+v.
```
By (3) and r≥2q, we have v+2q≤min(a,b−l), hence
2(v+q)≤h−l. This proves (1).
