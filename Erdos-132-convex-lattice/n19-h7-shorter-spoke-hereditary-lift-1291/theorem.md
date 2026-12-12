# A common endpoint enumeration at seventeen spokes plus nonvertices

**Theorem.** In a nineteen-point exactly-nine-distance counterexample
to Erdős–Pach #132, assume that all seven strict hull vertices H
are diameter-active and each has a spoke to one of the other
twelve sites I. Write e for the number of pairs in H at the
second-largest distance d, n for the number of spokes (d-pairs
joining H and I), and m for the number of nonvertices of I
with respect to its own hull.

* For e=5, the cases (n,m)=(16,1) and (15,2) are impossible.
  In particular at n=16 all sites of I must be strict vertices
  of I, using the [shorter-spoke bound](../n19-h7-active-shorter-spoke-nonvertices-1281/theorem.md).
* For e=4 and (n,m)=(16,1), only the nonvertex is unsupported,
  and there are at most 409 labeled rows under the tests below.
  All contain a full marked trapezoid. The rows are necessary
  conditions, not realizations.

## What transfers at n+m=17

Here m=1 or 2. Write D for the diameter, R for the diameter
of I, t for the number of unsupported sites of I (no spoke),
j for the number of occupied junctions of consecutive hull
contact arcs and s for the number of smooth contacts (single
contacts with occupied flanks on both sides of their own arc).
Use the [seven-center geometry](../n19-h7-spoke-bound-1234/theorem.md)
and the [three-pair reduction](../n19-h7-three-pair-strata-1243/theorem.md).
Each supported site is strict in I; smooth contacts and
nonvertices are R-inactive. We have
```
       n=12−t+j,    m<=t,    j<=7,    s>=n−14.
```
Since there are at least ten strict sites, I determines all
seven lower distances, as in that reduction: if it determined
at most six, any nine strict sites would be cocircular by
Lemma A there (at six lengths all other sites qualify with
zero exceptions). Varying the nine while retaining three gives
ten on one circle, impossible. Thus R is third-largest.

We use two tests whose hypotheses do not require n=17 or e=3:

1. The nine-site test of the three-pair reduction forbids a
   nine-set W in I containing all m nonvertices and at least
   seven specified strict sites, with no R-edge and at least
   two of the three outside sites each having at most two
   R-neighbors in W. This uses the same seven lower lengths,
   strict extensions in I and global ten-circle cap.
2. By the [good-center obstruction](../n19-h7-two-pair-alignments-1237/theorem.md),
   a center with two contacts sharing an R-neighbor C has
   no d-partner in H and every D-partner of that center
   contacts C. This uses that every hull vertex has a spoke
   and R is third-largest. Five good centers are impossible
   since two other vertices cannot carry even three d-pairs.

If s>=5−m choose just 5−m smooth sites, leaving seven other
strict sites. The seven-label crossing enumeration in the
three-pair reduction either finds an independent four-set
with at least two qualifying outside sites, or the step-three
R-cycle. In the first case adjoin the chosen smooth sites and
all m nonvertices for test 1. In the second case the seven
cycle sites receive n−(5−m)=12 spokes. Each center contacts at
most two of them and two give a good center: contacts on the
same arc are consecutive among R-active sites by the short
arc cap, and consecutive cycle sites share an R-neighbor.
Hence at least five good centers, impossible.

Delete all smooth sites and nonvertices from the cyclic
strict-site data, leaving B with b=12−s−m equal to 8 or 9
since 3−m<=s<=4−m. The R-graph E lies on B. Reject any E with
an independent (b−3)-set T having at least two qualifying
outside sites by adjoining all deleted sites to T for test 1.
No stronger independent-set rule is used.

Put u=t−m. Exactly u of B are unsupported and
```
           0<=u<=2,   j=5+u,   n−s=b+5.
```
The last number is the total length of the seven center
lists after smooth deletion, counting a singleton once.
Each nonempty list consists of a first and last contact or a
singleton, hence b=9 gives seven two-site lists and b=8 has
one singleton. Store each singleton twice in its pair C_i.
Number centers cyclically starting at the singleton if present,
and number B cyclically starting at the first contact of
center 0 in the compatible orientation.

These are exactly the **label parameters** of the strict
seventeen-spoke enumeration of the three-pair reduction, with
its unsupported parameter interpreted as **u**, not t. The
5+u shared boundaries and the u additional skips distributed
over the b−u distinct cyclic increments enumerate the same
orders, including a possible skip inside a two-site list.
Such inside skips are R-inactive by the open-cap argument
there, which uses only the strict sites in the cyclic order.
Nonvertices neither occupy list positions nor meet R-edges.

Use its raw `strict.py --strict-rows` output. The crossing and
independent-set tests above, good centers and required
contacts, and the same-start and same-end transfers from
R to D depend only on these lists and E. The transfers
permit intervening inactive sites and do not require the
other endpoint to be active. All seven centers are active
and nonsterile, so the same degree and crossing conditions
hold for the hull D-graph G. For **every triple** of the actual
e hull d-marks, the diagonal and fan tests remain necessary
when recording just that triple; the other tests above do
not become stronger by dropping marks. Thus each triple
occurs in the same (b,u,C,E,G) group of the 115,223 raw rows.
Take every e-set M for which all triples occur in that group.

This is a transfer of necessary labels, not a geometric
replacement of a nonvertex by a smooth contact. In particular
the actual smooth count is 12−b−m, not 12−b. We do not import
the subsequent seventeen-spoke minimum-pair count, strictness
of all twelve sites, or full support.

## Local exclusions

The next tests use the complete M, not individual triples.
Every R-active site is nonsmooth, so its presence or absence
in each endpoint list decides the corresponding contact.

1. Apply the [directional flank test](../n19-h7-active-seventeen-spoke-trapezoids-1276/theorem.md)
   at both ends of each hull d-pair A,L. If L precedes all
   D-partners at A, every R-neighbor of A's first contact must
   contact L; if it follows them use the last. Use only
   two-site source lists; the receiving list may be a singleton.
   The proof uses those endpoints, a spoke of L, a D-partner of
   A and the palette.
2. Normalize d=1. For ZW=R, take distinct hull vertices P,B,Q,F
   with PZ=BZ=QW=FW=1, PQ=BF=D, PB,FQ<=R and BQ,PF<=1. Count
   the marks among BQ and PF. Exclude two marks (full) coexisting
   with zero or one anywhere by the [junction incompatibility](../n19-h7-three-pair-junction-incompatibility-1279/theorem.md).
3. If a one- or two-mark instance occurs, exclude the opposed
   junctions detailed below, then the [two-sided fork](../n19-h7-three-pair-two-sided-fork-1286/theorem.md).
   For the latter, at a center P with D-partners A,F take a
   contact V not contacting A or F. Require two R-neighbors
   X,Y of V such that among A,F,P their contacts are exactly
   A and F respectively. All noncontacts in this test have
   distance at most R. The cited local proof gives
   Δ>p, against Δ<=2p/3 from a marked instance.
4. Exclude [two full trapezoids sharing a diagonal](../n19-h7-active-seventeen-spoke-trapezoids-1276/theorem.md)
   in the specified orientation. The checker verifies the exact
   D- and 1-pairs on the six hull sites and four junctions,
   both required R-edges, and opposite sides of the common
   diagonal. The cited rank test uses only these ten sites
   and seven ranks below 1.

Here p=D²−1 and Δ=1−R². We justify step 3 even for a single
marked leg. The upper-bound argument of the two-sided fork
proof gives p<=PB·FQ<=R² and Δ<=2p/3. Suppose distinct hull
vertices A,P,Q,B in new local notation satisfy
```
        AP=PQ=QB=D,    AQ,PB<1,
        AX=QX=PY=BY=1,    XY=R    (X,Y in I).
```
The perpendicular-bisector calculation of the
[opposed-junction proof](../n19-h7-four-pair-opposed-junctions-1284/theorem.md)
gives
```
 PX²/p, QY²/p < f(p)=(sqrt(3/4+p)−sqrt(3/4))/(sqrt(3/4+p)+sqrt(3/4)),
 Δ >= p−2 PX·QY.
```
Indeed the offsets of P and X from the midpoint of AQ must
have the same sign since PX<=1, and their difference is p
divided by their sum; likewise at Q. The second bound follows
by expanding XY² with offsets X−P and Y−Q. Now f increases,
and p<1 gives f(p)<f(1)<1/4, so Δ>p/2. Since p+Δ<=1 this
implies p<2/3. But f(2/3)=(sqrt(17)−3)/(sqrt(17)+3)<1/6,
whence Δ>2p/3, a contradiction. None of these comparisons
requires the separate witnesses to be disjoint.

## Replay

```
 e    lifted    flank   mixed   opposed   fork   shared   left
 4    76,376   73,717     824       620    102      704    409
 5    29,822   29,616       0         0     16      190      0
```
The middle columns count rejections in order. The e=5 row
applies separately to each stated (n,m). The e=4 survivors
all have u=0, j=5 and full instances only among the tested
junction patterns. By (b, number of R-active sites), there
are 31 at (8,8), 357 at (9,8), and 21 at (9,9).

Use Python 3.10+ with assertions enabled:
```sh
python3 ../n19-h7-three-pair-strata-1243/strict.py --strict-rows > rows.txt
python3 verify.py rows.txt
```
The checker pins the incidence lines in order by digest and
checks group uniqueness. Add `--ledger` for post-flank labels
with junction witnesses by mark count, decision and selected
additional witness, or `--residual` for retained labels only
before summaries. Earlier exact circle, rank and interval
certificates are inherited.
