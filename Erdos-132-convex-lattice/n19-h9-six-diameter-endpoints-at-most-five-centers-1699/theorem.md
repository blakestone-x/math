# Six diameter endpoints cannot all have spokes at nine hull vertices

**Theorem.** In a nineteen-point exactly-nine-distance
counterexample to Erdős–Pach #132 with nine strict hull
vertices, if there are exactly six diameter endpoints then
**at most five** vertices have a contact to a nonvertex
at the second-largest length.

This is not an exclusion of all cases with six diameter
endpoints or a closure of the nine-hull case.

## The two blocks

Normalize the second-largest length to one. Call a unit
hull pair a mark and a unit pair touching a nonvertex a
spoke. The diameter D is already rare by the planar diameter
bound. Thus one and the seven lower lengths are each realized
at least twenty times. By
[1319](../rich-planar-distance-sharp-gap-1319/theorem.md)
consecutive ratios through one are at most two, so the
minimum m is at least 1/128.

Any site with a spoke is a diameter endpoint (active) if
it is the hull endpoint of the spoke; otherwise the
nonvertex would be farthest from it. Nonvertex pairs are
low (shorter than one), since both ends are inactive.
Assume all six active vertices have spokes; call them
centers. By [1532](../n19-h9-six-centers-diameter-graph-census-1532/theorem.md)
their diameter graph is a perfect matching. By
[1690](../n19-six-diameter-endpoints-two-inactive-pairs-1690/theorem.md)
the three inactive hull vertices X,E,F have precisely
XE=XF=1, and both edges cross every active diameter and
every active mark. Thus the matched centers form two
blocks of three separated by X and the pair E,F:
a center between E and F on the chain avoiding X could
have no partner across both XE and XF. Disjoint diameters
cross, so they join opposite centers.

Start with clockwise order
```
                R A E F B M C X Q .
```
The centers in order are
```
          H₀,...,H₅ = R,A,B,M,C,Q,     RM=AC=BQ=D.
```
A side between consecutive centers cannot be marked:
against the disjoint diameter through the remaining
opposite pair (for RA take BQ), the strict diagonal sum
would require two more diameter pairs. Of the step-two
pairs only BR, AM, CR and MQ cross XE. The cases with
zero, one or two center marks are excluded by
[1628](../n19-h9-matching-zero-marks-excluded-1628/theorem.md),
[1654](../n19-h9-matching-one-center-mark-excluded-1654/theorem.md)
and [1689](../n19-h9-matching-two-marks-eight-endpoints-1689/theorem.md)
respectively. Four would miss opposite step-two starts,
excluded by [1605](../n19-h9-matching-four-opposite-missing-excluded-1605/theorem.md).

There are therefore three. Reflecting the picture and
reversing labels by A↔B, M↔R, C↔Q, E↔F exchanges AM with
BR, and CR with MQ. Thus take the missing pair to be
MQ or BR. If it is BR shift the center labels by three
positions (without moving X,E,F). We now have
```
        BR=AM=CR=1,   MQ low,
        i=1:   R A E F B M C X Q,
        i=4:   R A X B M C E F Q.
```
Here i is the slot of E,F (slot r is between Hᵣ and
Hᵣ₊₁, modulo six); write l=5−i for the slot of X.

## Exhaustive local modes

An inactive-to-center mark must intersect every diameter.
Indeed if disjoint and noncrossing, the strict diagonal
sum requires two diameter diagonals, one impossible at
the inactive endpoint. At i=1 this permits X to contact
only A or B and E,F only C or Q: for instance a ray
from the AB slot must meet all three opposite diameters,
so it ends at C or Q. EQ is impossible against XF, and
FC against XE, since a noncrossing pair would need a
diameter diagonal. Shift by three for i=4. Thus the only
possible extra marks are
```
           XHᵢ, XHᵢ₊₁, EHₗ, FHₗ₊₁.
```

As in [1623](../n19-h9-matching-effective-junction-bounds-1623/theorem.md)
the intersection of the six closed center unit disks has
positive short arcs in center order. Every nonvertex has
at most two unit contacts; each double is a distinct
junction supported by two successive centers. X belongs
to the intersection too. If X has both its possible center
marks it occupies the junction in slot i. Neither slot
i nor l admits a nonvertex double: every center-to-nonvertex
unit pair crosses XE and XF. In the four-point set with
either edge both chords are diameters, since only one
of the four sites is active. All four sites are strict
in that set: a farthest site cannot be a nontrivial
convex combination of the others by strict convexity of
squared distance. Disjoint diameters therefore cross by
strict diagonal sum. Thus the center and nonvertex are
in opposite open half-planes for each edge. A common contact of two centers separated by XE
is impossible. Only slots 0,2,3,5 remain.

Let j count nonvertex doubles, t unsupported nonvertices,
u the number of center marks at X and v their number at
E,F combined. Counting units gives
```
          20 ≤ 5+u+v+10−t+j,   hence   j≥5−u−v+t.
```
Both u and v are at most two. In particular j≥1.

* **Mode 0: j≥3.** Slots 2 and 5 (BM and QR) cannot
  both be occupied: use the local theorem of
  [1678](../n19-h9-matching-single-leg-rank-1678/theorem.md)
  with its ordered Q,A,B,P,U,F equal to our R,A,B,M,C,Q.
  The single marked leg is BR, the missing one MQ,
  and all additional step-two pairs are at most unit.
  All nonvertex junctions are low to one another and
  all centers except their supports. Thus both 0 and 3
  must be occupied, with one of 2,5. The chart uses
  no inactive coordinates.
* **Mode 1: j≤2 and u=2.** Slot i contains X.
  As v≥1, at least one of EHₗ, FHₗ₊₁ is unit. Use X,
  one such inactive contact and a nonvertex double.
* **Mode 2: j≤2 and u≤1.** Necessarily u=1, v=2,
  j=2, t=0. Both inactive contacts and either single
  center mark at X are tested, with each pair of the
  four possible nonvertex slots. Here alone we use
  full support and hence
  [1590](../n19-h9-matching-full-support-weak-gap-1590/theorem.md):
  m≥sqrt(3/4+p)−sqrt(3/4) for p=D²−1.

In all modes p<1/4. Indeed use the three matching lines
and XE in the four-line calculation of
[1653](../n19-h9-seven-active-four-directions-1653/theorem.md).
Only the three disjoint diameters with no extra diameter
on their ends and inactivity of X,E are needed. The two
gaps incident with XE cost at least acos((3−D²)/(2D))
each, the other two at least 2 acos(1/D) each, by
summing suitably oriented vectors. Their total would
exceed π from D=sqrt(5)/2 onward as in 1653.

## Coordinates

Let J be positive quarter-turn and write
```
 c(r)=sqrt(1−r²/4),
 turn(V,r)=(1−r²/2)V+r c(r)JV,
 right(U,V)=(U+V)/2−c(g) J(V−U)/g,     g=|UV|.
```
The turn is through 2 asin(r/2). For consecutive
clockwise centers the junction equals right(U,V):
the outward normals from U,V turn clockwise there.

Put a=RA and b=MC. The vector joining the midpoints
of RA and CM is nonzero by convexity and perpendicular
to both the sum and difference of their directed vectors,
since RM=AC and RC=AM. The bases are parallel and
directed alike, so
```
  R=(0,0),    A=(a,0),   g=c(a−b),
  M=((a+b)/2,−g),    C=((a−b)/2,−g),    p=ab.
```

At R, the rays RB,RM,RC occur in clockwise order.
Since RB=RC=1 and BC<1 the whole angle is below 60°.
Take x to be the unit chord of angle BRM, and let t₀
be the unit chord of MRC. From b²=(D−1)²+D t₀²,
```
 t₀=b sqrt((1−(a/(1+D))²)/D),
 z=BC=x c(t₀)+t₀ c(x),        B=turn(M,x)/D.
```
B has negative ordinate and positive abscissa (AB<1).
At B the turn from BR to BQ is counterclockwise.
With y the unit chord of that turn, RQ²=(D−1)²+D y²
gives 0≤y≤1 and
```
 Q=B(1−D+D y²/2)−JB D y c(y).
```
Use all nine low center pairs, in this order:
```
     RA MC BC AB BM RQ AQ MQ CQ.
```
For stability AB²=1+a²−2a Bₓ and BM²=(D−1)²+D x².
Test clockwise ABM, BMC, MCQ, CQR and Q below RA.
All junctions are as above. In particular slots 0
and 3 have coordinates (a/2,−c(a)) and (a/2,c(b)−g).
In slot 2 use
```
 B−M=B(1−D+D x²/2)+JB D x c(x).
```
For each chosen junction measure distances to the other
four centers as low, and all mutual distances among
chosen junctions as low.

In mode 1, X is the junction in slot i. Define
```
 E₀=right(Hₗ,X),    F₀=right(X,Hₗ₊₁).
```
If EHₗ is unit then E=E₀, and if FHₗ₊₁ is unit then
F=F₀, by the strict hull orientations Hₗ,X,E and
X,Hₗ₊₁,F. Even if just one is actual,
**E₀F₀≥EF≥1/128**. Indeed at X the rays toward Hₗ₊₁,
E,F,Hₗ occur in that clockwise order in an open semicircle.
Put angle zero at XHₗ₊₁, increasing clockwise, and let
β<π be the position of XHₗ. A point on the unit circle
at X with direction θ in [0,β] is in both flanking disks
only if
```
   β−acos(XHₗ/2) ≤ θ ≤ acos(XHₗ₊₁/2).
```
These limiting directions are exactly those of E₀,F₀.
The interval is nonempty since it contains E,F, and its
length is below π. Chord monotonicity proves the claimed
bound; no unoccupied intersection is treated as a site.
For the chosen actual endpoint, measure all its distances
to centers except the prescribed contact, and to the chosen
nonvertex junction, as low. Check its position between Hᵢ
and Hᵢ₊₁ and X between Hₗ and Hₗ₊₁ by the clockwise triples.

In mode 2, choose its sole support Hᵣ of X among r=i,i+1
and put P=Hᵣ₊₃. Use
```
     X=Hᵣ+turn((P−Hᵣ)/D,ε h)
```
with ε negative at i and positive at i+1 by cyclic order,
0≤h≤1 since XP²=(D−1)²+D h² is low. Measure all X-to-center
distances except its support and both X-to-junction lengths
as low. Use E=E₀, F=F₀ as above, testing clockwise
Hₗ X Hₗ₊₁, Hᵢ E F and E F Hᵢ₊₁. Both new sites are low
to all centers except the indicated contacts, low to the
nonvertex junctions and low to each other.

## The missing fourth mark and a rank disjunction

The following four equalities cannot all hold:
```
          RA=MC,   RA=BM,   RA=RQ,   BC=AB.
```
Indeed then b=a, M=(a,−1), C=(0,−1). Put B=(u,−v)
with u,v positive and u²+v²=1. From BM=a we get
au+v=1, hence u=2a/(1+a²). From BC=AB we get
4au=1+a². Therefore 8a²=(1+a²)², so a=sqrt(2)−1
since 0<a<1. This gives u=v=1/sqrt(2). Since RQ=a
and BQ²=1+a², RQ is perpendicular to RB; clockwise
order gives Q=(−a/sqrt(2),−a/sqrt(2)). Substitution
gives MQ=1, contrary to the missing fourth mark.

Thus in modes 1 and 2 we may also reject if each of
these four pairs of low measurements is separately
forced equal by the palette. The sufficient test for
one pair finds six pairwise disjoint closed squared
intervals strictly outside the interval hull of the
two. They already use six other low lengths. The code
finds a disjoint chain by repeatedly taking the least
right endpoint among qualifying intervals starting
strictly after the preceding right endpoint. No claim
of completeness of this test is needed.

## Exact replay

Run with assertions enabled:
```sh
g++ -std=c++20 -O3 ranks.cpp -o ranks
./ranks > actual.txt
diff -u replay.txt actual.txt
```

The checker uses integer interval endpoints in units of
2⁻³⁴. Signed 128-bit products with C++20 right shifts,
outward positive reciprocals and integer-corrected square
root seeds give enclosures. Square roots include the
nonnegative part, and direction components may always
be clipped to [−1,1]. Checked narrowing below 2⁶¹ in
magnitude keeps sums in signed 64-bit range.

Clip squared lows to [1/16384,1], also using the lower
bound from 1590 in mode 2. For the first squared rank
use the smallest listed upper endpoint as an upper
bound. Given an upper bound H, use as the next one
the minimum of 4H, one, and each upper endpoint whose
lower endpoint exceeds H: that entry has strictly later
rank. The seventh bound must reach every listed lower
endpoint and four times that bound must reach one.
The octagon disjunction uses the fixed first nine
entries; no rank assignment propagates between boxes.
The largest list has 9+9+7+15=40 entries in 48 slots.

On each primary box bisect a,b in [1/128,1] and x in
[0,1] together, retaining both halves; depth 11 in mode
0 and 15 otherwise. From primary depth d≥3 try y by
binary subdivision from [0,1] through depth d+1.
The mask on 0,2,3,5 may first drop a slot failing
low tests against the five known centers before Q.
All required junction choices must survive for an
actual placement; the code permits any qualifying choice.
In mode 2 at y leaves try h from [0,1] through depth
d+1, including E and F from h depth five onward. Thus
some coarse tests omit E and F. Success in any extension
allows deeper subdivision, and only exhaustion rejects.
The receipt records terminal primary boxes, unresolved
primary boxes, and y-box visits. The i=1 label in mode
0 covers both placements since no X,E,F coordinates enter.

All five runs close with zero unresolved boxes. This
finishes the case of exactly six active sites all having
spokes, not the smaller center counts.
