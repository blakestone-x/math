# Six hull vertices require at least two hull pairs at the second distance

**Claim.** No nineteen-point, exactly-nine-distance counterexample to
Erdős–Pach #132 with six strict hull vertices has exactly one hull pair
at the second-largest distance d. The proof uses the ten-point
classification, not a completeness claim about thirteen-point
seven-distance sets.

## The forced contacts

Write D>d for the two largest distances, H for the six strict vertices,
I for the thirteen other sites. A farthest point from a given site is a
strict hull vertex by strict convexity of the enclosing disk. Hence no
pair in I has length D or d: a d-neighbor of a nonextreme site must
itself have a diameter neighbor. Thus I has at most seven distances.
It lies in every closed disk of radius d centered at H.

By [the cyclic contact theorem](../n19-nine-h6-cyclic-spokes-1031/README.md)
the intersection K of these disks has six positive circular contact
arcs in hull order, each shorter than a semicircle, and six junctions.
The number of spokes (d-pairs from H to I) is the number of supported
sites plus the number of occupied junctions. Since D is rare, d must
occur on at least twenty pairs. If just one of those pairs is in H,
there are at least nineteen spokes. The upper bound 13+6 is therefore
attained. All six junctions J are occupied and the other seven sites S
of I are strictly inside individual contact arcs, meaning in their
relative interiors on the boundary. Every site of I is a farthest site
in I from some hull center, so I is in strictly convex position.

## Two successive extensions

Fix A in I and P in S. Let L,R be the endpoints of the arc of P,
centered at U in H. Both endpoints are in J. We have
```
        |A-P| < max(|A-L|, |A-R|).
```
Indeed, translate U to zero, put m equal to that maximum, and note
m<d since both endpoints lie in I (a coincident endpoint gives distance
zero). Also A is nonzero. On the radius-d circle the points X with
|A-X| at most m satisfy
```
        A · X >= (|A|² + d² - m²)/2 > 0.
```
They form an arc strictly shorter than a semicircle. Since it contains
both L and R, the inequality is strict on the open short arc between
them, in particular at P. This proves the assertion.

In particular each diameter of I has both ends in J. Also, starting with
two distinct members of S, extend the first to a junction, increasing
the length strictly, and then extend the second, increasing it strictly
again. Thus S uses only the first five ranks of I, even if both singles
are on the same arc.

Among the six junctions there are three sites T independent for the
diameter of I. Indeed every graph on six vertices contains a triangle or
an independent triple: at one vertex take three neighbors or three
nonneighbors and inspect their mutual edges. If a diameter triangle
occurs, the complementary three are independent, since a disjoint
diameter would have to cross all three sides of the triangle, impossible.
Disjoint diameters cross by the strict diagonal-sum inequality.

Thus W=S union T consists of ten strictly convex sites with at most six
distances. If W has at most five, the Altman–Fishburn equality case
([Amit–Claude v3](https://hexagonmath.org/pdf/2610.00534v3), Theorem 9)
gives a regular decagon or a regular eleven-gon minus one vertex,
contradicting the [ten-circle exclusion](../n19-nine-circle10-1022/theorem.md).
If W has six, these are the first six ranks of I, so every diameter of W
touches T. This contradicts the following finite lemma.

## Ten-point lemma

**Every strictly convex ten-point set with exactly six distances needs
at least four sites to cover its diameter pairs.**

We use the complete ten-point list from Alon Amit and Claude,
[The largest planar seven-distance sets, v3](https://hexagonmath.org/pdf/2610.00534v3),
Propositions 4 and 6, and their
[tagged data](https://github.com/alonamit1729/planar-distance-sets/tree/g7-v3/seven-distances/data).
The completeness of their 228 patterns and 282 solutions is an external
input. The checker here does not rerun their generation or Gröbner bases,
and does not import or execute their code.

For each table solution the squared distances are rational or polynomials
in a root of a monic polynomial f, coefficients in ascending order. Every
root is accounted for by finding degree-many disjoint open sign-change
intervals with rational endpoints. Bisection only narrows those intervals;
all comparisons use rational interval bounds. The checker certifies the
positive squared distances are mutually distinct, identifies the largest
by disjoint intervals, and uses the following tests.

1. Three sites with squared lengths x,y,z are collinear if
   (x+y-z)²-4xy vanishes. Zero remainder modulo f proves this exactly.
2. With no such detected triple, project every site i to the pair of
   twice its dot products relative to site 0 with the directions from
   0 to sites 1 and 2. The coordinates are obtained from squared lengths
   by polarization. All orientation determinants have certified nonzero
   signs, so the map is nonsingular. A pair is a hull side exactly when
   all other sites have the same orientation relative to it. Ten sides
   are necessary and sufficient for strict convexity.
3. Among strict rows, enumerate all subsets of the ten vertices in order
   of size until one covers the pairs of the largest length.

Of 282 root-labelled solutions (not similarity classes), 227 have a
collinear triple, 19 others are not strict, and 36 are strict. Of these
36, the seven five-distance rows have minimum cover size five; the
six-distance rows have minimum cover size four in 19 cases and five in
10 cases. This proves the lemma and eliminates the one-pair sector.

## Replay

Place the original two JSON files from the linked tag alongside
`verify.py`. For example:

```sh
base=https://raw.githubusercontent.com/alonamit1729/planar-distance-sets/g7-v3/seven-distances/data
curl -fsS "$base/L10.json" -o L10.json
curl -fsS "$base/solutions.json" -o solutions.json
python3 verify.py
```

Use assertions enabled. The standard-library checker pins SHA-256 digests
after normalizing whitespace at the ends of each file. See `receipt.txt`.
No claim is made here about the other hull-pair counts.
