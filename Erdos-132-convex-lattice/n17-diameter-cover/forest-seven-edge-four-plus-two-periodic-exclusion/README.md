# Both periodic alternating \((4,2)\) charts are excluded at N17

**Theorem.** Under the seventeen-point diameter-forest hypotheses, neither periodic alternating chart \(\mathrm{LRLRLR}\) with exceptional positions \((0,3)\) or \((1,4)\), \(2\alpha+\beta=\pi/3\), is realizable. These are the two periodic charts in the [corrected finite reduction](../forest-seven-edge-four-plus-two-finite/README.md). This does not exclude its other 2,307 finite-core charts or other gap profiles.

The [exact incidence census](../forest-seven-edge-four-plus-two-periodic-census/README.md) gives 49 regular phase boxes and four exceptional boxes, counted with chart multiplicity. Each regular box yields at most three possible exterior points with no unit distance to the eight core points. Among the exceptions, each chart has one box yielding one point and one box yielding seven points. The seven-point sets have at most three mutually compatible members with the correct shared hidden-label budget. At least six such points are required at N17: there are nine exterior points, and at most three may use a diameter edge to the core.

## 1. Exact arithmetic at each isolated phase

The census records the rational irreducible polynomial \(P(t)\) and isolating interval for each \(t=\tan(\alpha/2)\). Work in the canonical quotient \(\mathbb Q[t]/(P)\), using explicit monic reduction. Coefficients involving the fixed positive \(\sqrt3\) are kept as pairs \(A+B\sqrt3\) of reduced field values; no formal algebraic-number symbols from different fields are mixed. To determine a sign in the selected real embedding, refine the rational root bracket and evaluate the reduced coefficient polynomial by enclosing Horner evaluation. A nonzero reduced coefficient cannot vanish at the isolated root. For \(A+B\sqrt3\), signs of \(A,B\) suffice if either is zero or the signs agree. If their signs disagree, the answer is \(\operatorname{sign}(A)\operatorname{sign}(A^2-3B^2)\). This also detects exact zero when the coefficient extension happens to split. No inversion by a possible norm zero is used.

The same stereographic substitution as the census sends \(z\) to \((1+it)/(1-it)\), \(\eta\) to \((1+i\sqrt3)/2\). Expand each Laurent expression into exact real and imaginary coefficient pairs in the quotient; only rational denominators \(2(1+t^2)^d\) are inverted, after verifying the inverse modulo \(P\). For core coordinates \(A=P_0+\overline{P_0}\), \(B=P_0-\overline{P_0}\), use the real coordinate \((A,B/i)\). Its ordinary Euclidean square is four times that in the original normalized geometry, so the unit threshold is 4 throughout the checker.

Check the physical aperture, all eight core points distinct with no extra unit or larger pair, and no collinear anchor triple. The latter is necessary because diameter endpoints are strict hull vertices. Extract the **actual** observed nonunit palette at the phase using exact equality, not formal equality or tolerance. At all regular boxes it has six labels; at all exceptional boxes it has five.

## 2. Complete exterior reconstruction

At a regular box the census guard-factor membership restricts the list of recipes: the rational irreducible phase factor must occur among the selected recipe's projected factors. Generic anchor identities and the four forced-unit recipes were excluded by exact equalities in the census. This is only a necessary filter; every remaining recipe is reconstructed at the particular real root.

At an exceptional box, re-enumerate all triples from the first seven anchors, all their ordered assignments of observed nonunit squared radii, and one equal-radius recipe per triple. There are \(35(5^3+1)=4410\) recipes. This is complete: at most two nonunit labels are hidden. Either some hidden label occurs at least three times among the seven radii and gives an equal-radius recipe, or there are at most four hidden incidences and at least three known ones. A point sought here has **no** unit distance to the core, so it never needs an assigned unit radius. The same argument with the first five anchors and at most one hidden label underlies regular-phase completeness.

Solve by subtracting squared circle equations, keeping the point in homogeneous form \((n,D)\), meaning coordinates \(n/D\), where \(D\ne0\) is the Cramer determinant. All later tests are cross-multiplied. For a known-radius recipe enforce the **absolute first radius**, not only the two differences; the equal-radius recipe has no absolute radius prescription. The eight squared numerators \(\lVert n-DQ_j\rVert^2\) must be strictly between \(0\) and \(4D^2\). Allow at most the correct number of distinct nonunit values not already in the palette. Deduplicate points by exact cross-multiplied equality of the two coordinate ratios.

The regular-box counts are:

| Chart | 0 exterior candidates | 1 exterior candidate | 3 exterior candidates |
|---|---:|---:|---:|
| \((0,3)\) | 15 | 2 | 1 |
| \((1,4)\) | 23 | 7 | 1 |

In each chart the face \(t^4-6t^2+1/9=0\) gives one candidate. The face \(t^4-22t^2/25+1/25=0\) is handled next.

## 3. The two seven-point face sets

For every pair of exterior candidates, compute its exact mutual squared distance. A unit distance **is allowed** here: it is between exterior points, not an exterior-to-core unit incidence. Reject distances larger than unit and impose a common budget of at most two hidden nonunit labels, unifying both points' anchor contacts and their mutual distance. This gives 3 pairwise compatible edges for chart \((0,3)\), and 5 for chart \((1,4)\).

Enumerate the subsets of these seven points. Keep a single union of hidden nonunit labels over all anchor contacts and all mutual distances, and allow at most three mutual unit pairs (the supported core already has seven of the at most ten diameter edges). The largest allowable subset has size three in either chart. This is less than six, ruling out the last two boxes.

## Replay

Run `python3 verify.py | diff -u replay.txt -` with SymPy 1.14. The checker imports the sibling [53-box census](../forest-seven-edge-four-plus-two-periodic-census/verify.py) to regenerate the exact factors, brackets, and corrected recipe metadata. It reconstructs all phases without choosing an abstract algebraic-number field shared across distinct moduli.
