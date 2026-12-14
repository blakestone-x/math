# The first nondegenerate circular-breadth-four maximizing insertion obstruction (3088)

For an oriented permutation circle of order n, insert the new maximum in any of its n gaps and then cut at any of the n+1 child gaps. The score of a cut is its number of distinct **nonempty** standardized subsequences. Adding the empty subsequence changes no comparisons. Circular breadth is the minimum, over distinct pairs, of shorter circular positional distance plus absolute value difference. Linear breadth uses ordinary positional distance.

**Theorem.** The smallest parent order n≥2 at which a circular-breadth-four parent can have any score-maximizing child of circular breadth below four is n=12. Specifically, the oriented circle
```
(1,11,3,6,10,2,8,5,12,7,4,9)
```
has circular breadth four. Its unique maximizing child is
```
(7,13,4,9,1,11,3,6,10,2,8,5,12),
```
of score 3457, circular breadth three and linear breadth four. The greatest score among circular-breadth-four-or-more children is 3443.

**Exact proof.** Rotate the original circle to the displayed representative with 1 first. Index the insertion gap by g=1,…,12, meaning after g listed parent entries, with g=12 the gap closing the circle. After insertion, index the cut by c=0,…,12, meaning cyclic rotation of the resulting word left by c. This recovers all 156 addresses without duplication: the predecessor of 13 in the circle fixes the insertion gap, and the first letter fixes the cut. For each fixed linear child the checker visits every nonempty subset of values. Read the selected values in their linear order, and replace each selected value by the count of selected smaller values. Identical rank tuples are precisely identical standardized subsequences, so counting the set of such tuples gives the exact original score. Breadths are computed by all pairs on each original word, independently of score. The complete gap-by-cut census is frozen in `replay.txt`; its sole global maximum occurs at (g,c)=(10,9), after parent 7 and with child 7 first. In its shorter cyclic direction, 12 and 13 have only 7 between them and differ in value by one, exhibiting breadth three across the cut. Its linear breadth is four; this is not a failure of linear two-deletion prolificness.

For orders 2 through 7, iterate all oriented circles with 1 first and test the exact same circular breadth formula; none attain four. Order one is not included because the minimum over pairs would be empty. At 8 through 11 apply the published positive census [3068, Theorem A][3068], which establishes strict preservation over every parent and all addresses without any choice of tie-break. Therefore no shorter nondegenerate parent can have even one bad maximizing child. At order 12 the exhibited parent has no preserving maximizing child, proving the stated minimum with the stronger strict loss in this example. No other order-12 parents are enumerated or claimed to behave the same.

Reproduction: `sha256sum -c 3088.sha256` and `python3 -IB verify.py | diff -u replay.txt -`. The method is direct per-cut subset enumeration, not the pooled elementary bitset scorer used to find the candidate. The witness is an arbitrary original circle: this does not assert a bad child in the canonical OEIS lineage, a linear breadth obstruction from a circular-breadth-four parent, or a historical priority claim.

[3068]: https://github.com/blakestone-x/math/blob/b5d86e8faa85601a28a54ae74516255c6732760c/OEIS-A371823/circular-breadth-four-finite-census-3068/theorem.md
