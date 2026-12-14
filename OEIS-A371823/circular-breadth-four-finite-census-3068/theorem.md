# Finite breadth preservation and a nine-letter obstruction for greedy maximum insertion (3068)

Regard a permutation of [n] as an oriented circle, without identifying reversal. A child is obtained by inserting n+1 in any one of the n circular gaps and cutting at any of the n+1 child gaps. Score means the number of distinct nonempty standardized subsequences of the resulting linear word. This gives the same maximizing addresses as the score including the empty subsequence.

For a linear word, its breadth is the minimum of |i−j|+|a_i−a_j| over distinct positions. For a circle, use min(|i−j|, n−|i−j|) for the position distance, but keep ordinary absolute value distance. Bevan, Homberger and Tenner's Theorem 2.25 [BHT] identifies linear breadth at least four with two-deletion prolificness (all two-deletion patterns distinct).

**Theorem A (finite exact census).** For every circular parent of length 8, 9, 10 or 11 and circular breadth at least four, every score-maximizing child still has circular breadth at least four, and hence has linear breadth at least four. In fact, for each parent compare the greatest score among children meeting the indicated threshold to the greatest score among children failing it. Both classes occur for each threshold. The least score differences over all these parents are:

| Parent order | Oriented circles | Gap/cut children | Linear threshold four | Circular threshold four |
|---:|---:|---:|---:|---:|
| 8 | 2 | 144 | 7 | 7 |
| 9 | 4 | 360 | 14 | 14 |
| 10 | 62 | 6820 | 34 | 18 |
| 11 | 816 | 107712 | 70 | 33 |

**Theorem B (the linear hypothesis does not suffice).** The original linear parent (1,6,9,4,7,2,5,8,3) has linear breadth four and circular breadth three. Its unique score-maximizing child among all gap/cut choices is
```
(7,2,10,5,8,3,1,6,9,4)     score 438, linear and circular breadth 3.
```
There is nevertheless a unique best child of linear breadth at least four:
```
(7,2,5,8,3,10,1,6,9,4)     score 431, linear and circular breadth 4.
```
Thus even preserving both breadths is available, and nevertheless no maximizer remains two-deletion prolific. The checker additionally rules out such a strict gap (when a breadth-preserving child exists) for every parent through length eight having a linear cut of breadth at least four.

## Exhaustive method

For Theorem A, rotate the minimum to the first position, selecting exactly one representative of each oriented circle. Generate all linear words from that start by requiring each appended value differ from its immediate predecessor by at least three and from the predecessor two positions back by at least two. These are exactly the linear breadth-four constraints: distances between positions at least three apart add at least three to a positive value difference. On a completed parent test the full circular breadth condition, including the wrap. No symmetry quotient other than rotation is used. For the search through length eight with a qualifying linear cut, instead start with every possible value, apply the same exact linear constraints, then rotate each successful word to put its minimum first and deduplicate. For either condition, there are n(n+1) distinct children for each representative: the relative cyclic neighbors of the unique largest entry recover the insertion gap and the first entry recovers the cut.

The score can be computed for all cuts of a fixed child circle without regenerating every subset for every cut. Use zero-based letter labels in the checker. For each nonempty subset of values, find its selected positions and standardize their ranks. In increasing order of those positions, regard the standardized sequence cyclically. A position b is the first selected position of a cut exactly when the cut's position lies strictly after the previous selected position and at or before b, interpreted around the circle. Thus its associated linear rank pattern occurs on precisely that interval of cuts for this subset. Encoding each linear pattern as a base-16 integer with leading digit 1 distinguishes all lengths and rank sequences in the whole tested range (children have at most 12 values, so all integers are exact at 53-bit precision). For each pattern take the union of all these cut intervals via a bitset; one contribution for each cut in the union gives exactly the number of distinct patterns at that cut. The accompanying independent direct subset scorer checks all cuts for orders through nine, including the explicit witness, and may be enabled at every order. Breadths are evaluated over all pairs. The printed table addresses strict scores, so no choice of tie-breaking can circumvent either conclusion.

Reproduction: `sha256sum -c 3068.sha256` and `node verify.js | diff -u replay.txt -`. Use `node verify.js --cross-check` for the additional full direct subset check. No library or network input is used by the checker.

[OEIS A371822](https://oeis.org/A371822) uses the lexicographically earliest maximizing child along its particular greedy lineage. The finite arbitrary-parent census and counterexample do **not** determine whether the canonical A371822/A371823 rows preserve prolificness. In different scope, public [1359] already gives an asymptotic arbitrary circular-breadth-three obstruction with a linear distance-three birth, and does not claim canonical rows. Here the distinction is the exact small two-prolific linear parent, strict loss despite a preserving child, and exhaustive bounded positive result under the stronger circular parent hypothesis. No priority claim.

[BHT]: https://arxiv.org/abs/1608.06931v3
[1359]: https://github.com/blakestone-x/math/blob/8ca104bd8ca49bfa0a7a82a8f4ee5e539bc247ae/OEIS/A371823-breadth-three-global-obstruction-1359/theorem.md
