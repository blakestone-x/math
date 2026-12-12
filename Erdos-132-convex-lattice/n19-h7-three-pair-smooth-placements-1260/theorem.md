# Swapping a hull center into an independent eight-set

**Theorem.** In the [seven-hull three-pair sector](../n19-h7-three-pair-full-support-1249/theorem.md) of the nineteen-point exactly-nine-distance problem, mark the arc supporting each smooth site. Of the 554,232 such allocations over the 6,480 residual labels, at most **144,076** remain under the tests below. In the four-smooth stratum, the unique center with only one spoke must be at distance R from the first smooth contact on the adjoining arc that shares its spoke endpoint, starting from that endpoint.

| Smooth | R-active | Coarse labels | Allocations before | After |
|---|---|---|---|---|
| 4 | 8 | 236 | 29,736 | 3,880 |
| 3 | 8 | 5,824 | 489,216 | 130,116 |
| 3 | 9 | 420 | 35,280 | 10,080 |

Every coarse label retains allocations. These are necessary combinatorial data, not counts of realizations, and do not close the sector.

## The swap test

Use the setup of batches [1243](../n19-h7-three-pair-strata-1243/theorem.md) and 1249. Seven strict hull vertices H are all diameter-active with exactly three pairs at the second length d. All twelve other sites I are strictly convex in I, supported at d from H, and have diameter R, the third-largest length. Delete the s smooth contacts from the cyclic lists to get the b=12−s sites B, including any remaining R-isolate. All R-pairs of I occur in B.

**Lemma.** Let K be eight sites of I with no R-pair. Suppose at least three of the other four sites of I each have exactly one R-neighbor in K. For every U in H there is a site in K at distance d or R from U.

Otherwise W=K union {U} has at most six lengths, all strictly less than R. In W the vertex U is strict, and deleting it exposes eight strictly convex sites. This does **not** assume those eight remain strict in W. We prove the lemma by ruling out this situation.

### Six lengths

Use the same [Amit–Claude v3](https://hexagonmath.org/pdf/2610.00534v3) classification, Section 8.2 and Proposition 18, and [g7-v3 tables](https://github.com/alonamit1729/planar-distance-sets/tree/g7-v3/seven-distances) as in [batch 1216](../n19-h6-four-hull-cycle-1216/theorem.md). Completeness is inherited. The two flexible patterns fail: 124 has no strictly convex seven-subset by the diagonal-sum search there, and 520 has three disjoint collinear triples. Neither can leave a strictly convex eight-set upon deletion.

For the rigid labels, recompute the strict vertices of W and try every such vertex as the deleted U. Require the remaining K to have no collinear triple and every site to have a strict supporting line through a second site. Among 814 labels three have a nonpositive length and 725 do not pass the deletion test. These are the remaining counts, classified by **original** hull size:

| Ranks | 7 strict | 8 strict | 9 strict |
|---|---|---|---|
| 4 | 0 | 0 | 3 |
| 5 | 0 | 0 | 7 |
| 6 | 2 | 0 | 74 |

For six ranks there are 668 admissible deletions. Take just one of the stipulated outside sites Y. Its distances to K must consist of seven entries from the six old ranks (which exhaust all lengths below R) and one strictly larger entry. No condition on YU is used. Also K with Y is strictly convex.

The exact checker `verify.py` adapts the root and extension code of batch 1216. It isolates real roots to width at most 10^(-35), evaluates the given squared lengths on outward rational intervals and rounds outward on a scale divisible by 10^21. It verifies separation and signs, detects collinear triples by vanishing triangle-area polynomial modulo the monic defining polynomial f, and obtains orientations in twice-dot-product coordinates. Weak supporting lines with the middle points of all collinear triples removed give the original strict vertices. As in batch 1216 the low-rank surviving rows are certified circular by the four-site squared-distance determinant.

Three of the first four sites of K have old squared radii from Y. Try every such triple i,j,k and all 216 old assignments r,s,t. Skip a triple already realized by a site of W, by uniqueness of trilateration. With squared distances D, put
```
 A=D[i,j], B=D[i,k], U0=A+B-D[j,k], det=4AB-U0²,
 p=A+r-s, q=B+r-t, M=2Bp-U0 q, N=2Aq-U0 p.
```
Require Mp+Nq=2r det by the Gram equations. For x in K with v=D[i,x] the new squared radius times det is
```
 (r+v)det - M(A+v-D[j,x]) - N(B+v-D[k,x]).
```
If an interval overlaps none of the old squared lengths times det, it must be possible for it to exceed the old maximum times det and there may be at most one such forced-new entry. Retain as possible maxima **all** entries whose upper bound exceeds the lower bound for the scaled old maximum, even when overlapping old entries. Test K plus Y in the twice-dot-product map based at i along ij,ik, with Y mapped to (p,q). Reject certified collinearity or failure of support (every line through a given site and a second has certified points on both sides). For every remaining possible maximum, 9,344 visits in all, the expression displayed above minus the old maximum times det has zero remainder modulo f, so it cannot be strictly larger. This rules out the six-rank case.

### Four or five lengths

Now W is circular. By the Kneser argument of batch 1216 it lies on a regular grid of size n=9,10 or 11: if there are r lengths, the difference set has size at most 2r+1, and any nine-subset of such a grid realizes its full palette. So does K alone by intersection of translates. No other site can lie on that circle by the [ten-circle cap](../n19-nine-circle10-1022/theorem.md).

Choose three of the stipulated sites Y. None is the circle center since each has only one R-neighbor in K. Each of its radii occurs at most twice on K. There are at most k=7−r new squared lengths on I, including R², and at most 1+2(k−1)≤5 new entries from Y to K. Thus three old anchors are always available.

Use the modular calculation of batch 1216 on **eight** grid anchors. Represent a grid site by (w^i,w^(−i)) and squared length by the product of coordinate differences. Send the primitive root to one of the same order modulo the indicated prime. Try every triple of anchors a,b,c and every assignment of old squared radii. Subtracting the equations gives the first coefficient row (b[1]−a[1],b[0]−a[0]) with right side the assigned difference, and similarly for c. All determinants are checked invertible; thus any genuine candidate lies in the cyclotomic field and admits this specialization. Check the first radius and the new-value budget to K. A grid residue lifts to that grid site by injectivity on old squared lengths and zero, followed by uniqueness of trilateration, so can be removed.

The checker `grid.py` tests triples of surviving residues **with repetition**, including mutual distances in the new-value budget.

| n | Prime | Eight-subset orbits | Residues | Triples within budget |
|---|---|---|---|---|
| 9 | 1009 | 1 | 27 | 3 |
| 10 | 1021 | 5 | 0 | 0 |
| 11 | 1013 | 10 | 0 | 0 |

Each remaining triple uses the full k new residues, counting zero when distinct sites have coincident reductions. Consequently all k actual new squared lengths must map injectively to those new residues and none can map to an old value. But for every one of the three sites **no new residue occurs exactly once** among its eight squared radii. This contradicts the required single R-neighbor. We have not inferred that coincident residues are equal sites. This completes the lemma.

## Geometry and allocations

Write C_u for the endpoint list at center U, and X for its first site. If AB is an R-edge of I avoiding C_u, then U and X lie in the intersection of the two closed radius-R disks about A,B. Each closed half of this lens cut by AB has diameter R: with AB horizontal the horizontal coordinates lie between those of A,B, and the vertical difference in one half is at most the height of the higher point measured from AB. Bound its squared distance to the other point by the larger of its squared distances to A,B. Since UX=d>R they lie strictly on opposite sides. Thus a B-site Z different from A,B on the opposite side from X has UZ<R (it is on U's side and is not a spoke contact if it is outside C_u). More precisely the half-lens gives UZ≤R, and **equality is impossible** away from A,B: for two non-endpoints their horizontal coordinates lie strictly inside the interval, making the horizontal bound strict. Cyclic order in I supplies the side test.

For each center collect B-sites not excluded by any such edge, endpoints included whenever appropriate. The checker verifies this pool contains C_u. Search for a (b−4)-subset T of B disjoint from the pool, independent for R, with at least three of the other four B-sites each having exactly one R-neighbor in T. For a successful search the lemma with K=T plus all smooth sites forces U to have a smooth neighbor at d or R. Call such a center forced.

A smooth neighbor at d is on U's own arc. One at R on another arc must have an endpoint of that arc in C_u: otherwise both endpoints are within R of U and the short-arc inequality makes the smooth site's distance strictly smaller than R. Thus for every forced center the smooth allocations must include its own arc or one sharing an endpoint. In the four-smooth case the singleton center is always forced, cannot itself support a smooth site, and has just one adjacent arc sharing its endpoint. The R-neighbor must be the first smooth on this arc from the shared endpoint: otherwise a preceding smooth and the other endpoint would give the same strict short-arc inequality.

The checker `placement.py` enumerates multisets of s center indices among the two-endpoint lists. A repeated index represents that many smooth sites in their natural order along one arc, without labeling or permuting them. This gives 126 choices for four sites on six arcs and 84 for three on seven. It imposes only the stated incidence condition, not actual R-equalities. In the four-smooth case at least six centers are forced and each label retains 13 or 20 allocations.

## Replay

Use Python 3.10+ with assertions enabled and SymPy 1.14. From this directory obtain the two pinned tables and the previous indexed residual rows:
```sh
base=https://raw.githubusercontent.com/alonamit1729/planar-distance-sets/g7-v3/seven-distances
curl -fsS "$base/certificates/L9.json" -o L9.json
curl -fsS "$base/fifteen/solutions9.json" -o solutions9.json
python3 ../n19-h7-three-pair-full-support-1249/verify.py --residual > residual.txt
python3 verify.py
python3 grid.py
python3 placement.py residual.txt
```
The last three outputs are in `receipt.txt`. Add `--ledger` after the file argument to list each original row index, its forced centers and its surviving multisets.
