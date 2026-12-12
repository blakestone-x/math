# Rank 16 with fourteen ordinary vertices

This addendum removes \(O=14\) from the remaining cases in [the rank-16 short-chain note](rank-sixteen-short-chains.md). It covers **all** chain lengths at this seed order. The only cases outside the combined proofs now have loop-only cubic expansions with \(O=16\) or \(O=18\), and no pair of consecutive units that can be deleted legally.

## Reduce by an ordinary free edge

At cycle rank 16 with \(O=14\), there are eight units in the seed expansion. The [free-edge lemma](https://github.com/blakestone-x/math/blob/67666328eed1961f72931e4b22afc6e710ab423d/Line-graph-signature/bridgeless-ranks-14-15.md) ensures at least \(O/2+2=9\) free seed edges, so one has length zero. The corresponding central edge between ordinary vertices can be deleted and both its endpoints suppressed. As in [the rank-15 unit proof](https://github.com/blakestone-x/math/blob/66eddb1c5080dfebd45f3496e32ab6b7abe04995/Line-graph-signature/exact-rank-fifteen.md), this preserves a bridgeless center and cannot create a double pair using a loop port. It reduces rank by one; it removes two ordinary vertices, and at most two new double pairs can reduce the ordinary count by two more each. Thus the reduced rank is 15 and \(O'\in\{8,10,12\}\). A seven-edge acyclic matching in its unit graph lifts to its cubic kernel and then survives undoing the ordinary-edge smoothing, exactly as in the rank-15 proof.

## Catalog the lower exceptions and invert smoothing

Run the preceding uncolored unit matcher with a target of **seven**, not six, on all rank-15 length orbits at those orders:

| Smaller \(O'\) | Seeds | Rank-15 length orbits | Without a seven-edge acyclic matching |
| ---: | ---: | ---: | ---: |
| 8 | 16 | 434,922 | 95 |
| 10 | 66 | 5,555,912 | 30 |
| 12 | 365 | 51,114,711 | 4 |

These 129 smaller exceptions are not signature counterexamples. For each, invert ordinary-edge smoothing on the possible actual larger compressed unit graph. Let \(q=(12-O')/2\), the number of newly created double pairs in the smaller cubic kernel. Mark \(q\) degree-two vertices of the smaller unit graph and expand each of them to a double pair with one external link at each endpoint. Choose two distinct edge copies to subdivide; require that these two copies hit at least one of the parallel copies of every expanded pair. Subdivide them at two new vertices and join the new vertices. This is exactly the [inverse reconstruction](https://github.com/blakestone-x/math/blob/66eddb1c5080dfebd45f3496e32ab6b7abe04995/Line-graph-signature/rank14-loop-only.md) used for rank 14: it includes all choices of the two smoothed edges and allows the case where the two edges were parallel copies of the same pair. All unmarked units may remain compressed, as their types and ports do not affect the resulting unit graph.

The complete inverse test gave **31,630 raw parents**, or **12,325 distinct labeled parents** after deduplicating by sorted labeled edge list separately within the replay. All 12,325 have a seven-edge acyclic matching; the program also independently checked that every listed smaller exception really lacks such a matching. No signature counterexample was obtained.

## Exact replay

The [unit matcher](verify_rank16_short_chains.cpp) defaults to target seven, and applies the short-chain restriction only at rank 16. To produce every smaller exception with the six blocks split if desired:
```sh
g++ -O3 -std=c++17 verify_rank16_short_chains.cpp -o verify_rank16_short_chains
{
  ./verify_rank16_short_chains 8 15
  ./verify_rank16_short_chains 10 15
  ./verify_rank16_short_chains 12 15
} 2>/dev/null | grep -E '^(done|FAIL|catalog)' > rank15-loss-seven-support.txt
node reconstruct_rank16_o14.js rank15-loss-seven-support.txt
```
The optional seed arguments and order-twelve cache from the short-chain note may be used to reproduce the lower scan in disjoint blocks. The published lower log contains all 129 exception descriptions. The inverse solver asserts that the listed failures and summed failure counts agree before enumerating parent graphs.
