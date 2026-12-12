# Seven active hull vertices: exclusion of exactly two hull d-pairs

**Theorem.** A nineteen-point exactly-nine-distance counterexample
to Erdős–Pach #132 with seven strict hull vertices, all diameter-active,
cannot have exactly two pairs inside the hull vertex set at the
second-largest distance d. This result does not rule out other
numbers of such pairs.

We prove the theorem directly from the 312 labeled rows of the
[two-pair alignment reduction](../n19-h7-two-pair-alignments-1237/theorem.md).
The intermediate path-order filter is not needed.

## Setup and witness

Normalize the diameter to one. Write H for the seven strict vertices
and I for the twelve remaining sites, whose diameter R is the
third-largest distance by the alignment reduction. Every distance
other than one occurs at least twenty times, since the diameter
is rare. In particular this applies to the minimum distance mu.
We have 1/2<d<1: each site of I is within d of both ends of a
diameter, and these sites cannot all be its midpoint.

Every site of I has a nonempty support set of vertices at distance
d. The seven centers contribute a total of eighteen contacts on
their respective radius-d arcs of angle less than pi. The eight
R-active sites B_0,...,B_7 are labeled so that among these eight,
H_i has exactly B_i,B_{i+1} as contacts for 0<=i<=6.

In each of the 312 rows the exact checker verifies:
* Every hull vertex has one or two diameter neighbors. For a
  degree-two vertex P, the distance between those neighbors
  (its flank) is strictly below d.
* For any adjacent degree-two vertices P,Q of the diameter graph,
  the path A,P,Q,F through their other diameter neighbors consists
  of four distinct sites and AF<=d.
* There is a **witness**: a degree-two vertex P with diameter
  neighbors A,F and two sites X,Y in I such that
```
          AX=FX=d,   PY=d,   AY,FY<=R,   XY=R.
```
For this last check take P=H_i with diameter neighbors H_a,H_b,
b=a+1, so X=B_b is an occupied junction. Try both y=i,i+1
for Y=B_y. Require B_b and B_y to be at distance R and Y
not to be a contact of H_a or H_b. No unoccupied junction is used.
Here and below adjacent vertices of a graph are joined by an edge,
not necessarily consecutive in the cyclic order.

## The witness forces a gap

For any degree-two vertex write 2t for the angle between its two
diameter edges. Its flank length is 2 sin t<d, so 0<t<pi/6.
For the witness place P at zero and A,F at (cos t,±sin t).
The two radius-d circle intersections lie on the horizontal axis.
Since X is within d of P it must be X=(w,0) with
```
 w = w(t) = cos t - sqrt(d²-sin²t)
          = (1-d²)/(cos t + sqrt(d²-sin²t)) > 0.
```
The plus root exceeds d since cos t>sqrt(3)/2 and
sqrt(d²-sin²t)>d sqrt(3)/2. The same estimates give
```
   mu <= w < (2/sqrt(3))(1-d),    w² < 1-d²,
```
using (4/3)(1-d)<1+d for d>1/2.

Let y be the horizontal coordinate of Y. Average the two squared
bounds AY²,FY²<=R²=XY² to get
```
 d²+1-2y cos t <= d²+w²-2wy,
 2y(cos t-w) >= 1-w².
```
Since 0<cos t-w<1-w this forces 2y>1+w. Consequently
```
             d²-R² = w(2y-w) > w >= mu.
```
Also 1-d²=2w cos t-w², so 1-R²>2w-w² since cos t>1/2.
Hence R<1-w and 1-R>mu.

## Counting minimum pairs

**Inside I.** Two sites S,T at distance mu cannot have incomparable
support sets. Otherwise choose U,V with US=VT=d and UT,VS<=R.
Subtracting squared distances,
```
 2(d²-R²) <= US²+VT²-UT²-VS²
           = 2(U-V) · (T-S) <= 2 mu,
```
a contradiction. Thus each minimum pair in I shares a center.
On each of the seven contact arcs of angle less than pi, only
consecutive contacts can be at minimum distance by strict chord
monotonicity. There are exactly eighteen contacts in total,
so at most 18-7=11 minimum pairs in I.

**At H, except shared partners.** Count H-I pairs together with
H-H pairs having no common diameter neighbor. Fix a hull vertex U
and any one diameter partner V. For every minimum pair US of
these kinds, VS cannot be one, and VS>=1-mu>R. Thus VS=d.
There is at most one such S. To see this, let theta be angle VUS.
For the circles centered at U,V of radii mu,d,
```
 cos theta = (1+mu²-d²)/(2 mu).
```
This expression decreases with mu below sqrt(1-d²).
At mu=w the angle equals the witness half-angle t, by the
triangle PAX. Thus theta<=t<pi/6. Two distinct such points S
would be 2 mu sin theta<mu apart. Consequently the two kinds
**jointly** contribute at most seven pairs, counting incidences
at H even if some pairs are counted from both ends.

**At H with a shared partner.** Such a pair is a flank. Let
gamma be the largest half-angle among all degree-two vertices,
whether or not the corresponding junction is occupied.
The function w(t) increases by its positive decreasing denominator,
so mu<=w(gamma). Suppose a degree-two vertex P has a degree-two
diameter neighbor Q, and use A,P,Q,F as in the second check
above. Write t,u for the half-angles at P,Q and p=2 sin t for
the flank at P. The disjoint diameters AP,QF cross, so A,F lie
on the same side of PQ. With P=(0,0), Q=(1,0), we can thus
take A=(cos(2t),sin(2t)), F=(1-cos(2u),sin(2u)). Therefore
```
 1-d² <= 1-AF² = 8 sin t sin u cos(t+u)
       < p · 2 sin(2u) <= p · 2 sin(2 gamma)
       < p · 2d cos gamma.
```
Here sin is increasing up to 2 gamma<pi/3, and 2 sin gamma<d.
Also
```
 (d²-sin² gamma) - (2d-1)² cos² gamma
    = (1-d)(3d-1-4d sin² gamma) > 0
```
since sin gamma<1/2 and d>1/2. This gives
sqrt(d²-sin² gamma)>(2d-1) cos gamma and hence
```
   mu <= w(gamma) < (1-d²)/(2d cos gamma) < p.
```
Only the middle vertex of an isolated three-vertex path can
therefore contribute a minimum flank. There is at most one such
component because all seven vertices are active and degrees are
at most two. This adds at most one pair.

Together at most 11+7+1=19 pairs have length mu, impossible.

## Exact replay

Run `python3 verify.py` with Python 3.10+ and assertions enabled.
The checker imports `incidence.py` from the linked alignment
reduction. It verifies the stated flank and path hypotheses and
finds at least one witness in each original row; see `receipt.txt`.
Use `--ledger` for every row and every witness (i,a,b,y) in the
notation above, in the same order as the original 312 rows.

