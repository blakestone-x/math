# Exact greedy row 26 and a stronger local test

Starting from the [verified row 25](https://github.com/blakestone-x/math/blob/4b559540d3ab39c286a81c670f90f2ac847af621/Golden-permutation-patterns/rows-24-25.md), exhaust all 25 rotations and all 26 insertion slots for the new maximum. The unique best total number of distinct nonempty patterns is **45,222,943**; the runner-up has 45,212,056. The best child of linear breadth below four scores 40,457,847, and the best of circular breadth below four scores 43,589,416.

The winner, followed by its exact counts by pattern length, is:

```text
12 25 4 17 9 22 14 1 6 19 11 24 16 3 8 21 13 26 5 18 10 23 2 15 7 20
1 2 6 24 120 720 5038 39271 275509 1252800 3387121 6047199 7987393 8353307 7160335 5117970 3073513 1552348 656467 230121 65776 14950 2600 325 26 1
```

Its linear and circular breadth are both 6. Every deletion of two, three or four positions in this row yields a distinct standardized pattern for that deletion size. In the five-deletion layer it loses four patterns from the unrestricted binomial count. This extends the finite verification of [A371823](https://lefttosolve.com/p/oeis-a371823) to 26, not to arbitrary size.

## Replaying the search

With Node, run `node verify_greedy_26.js` for small literal tests and the independent full winning-profile audit. Use `node verify_greedy_26.js full` for the exhaustive 650-candidate comparison; `node verify_greedy_26.js cut c` replays the designated 0-based rotation in isolation. [Source](verify_greedy_26.js). These are exact counting algorithms: no probabilistic equivalence tests, floating-point comparisons of scores, or heuristic candidate pruning. The full search may take several minutes.

The simultaneous scorer constructs each parent pattern one letter at a time by adding its *maximum*. Removing the maximum recovers the old pattern and its old gap, so pairs (old pattern ID, new maximum slot) form exact keys. At each fixed length it stores one transition table: mark occupied keys in the old parent, then union the insertion gaps supporting every as-yet-unoccupied key over all old occurrences. Add all genuine new keys along each supported gap to the original profile. The bit planes accumulate exact counts for all possible insertion gaps in parallel. Only one length’s transition table is needed at a time. As implemented for the present sizes all bit operations on set masks avoid the sign bit, and IDs and counts fit their integer storage. The full search checks all parent rotations, hence all candidates.

A second encoder instead adds the *rightmost position of the actual child*, using the rank of the new final value amongst the selected values. It ranks the resulting keys by prefix popcounts on a packed bitset and recovers the entire 26-entry profile independently. The simultaneous scorer was also tested directly against literal pattern sets on all 872 insertion children of parent permutations through length 5.

## Local escape at bad slots

The [adjacent-slot reduction](adjacent-slot-flux.md) gives a stronger possible route to the conjecture: each bad slot need only lose to one of its two cyclic neighboring slots in the *same parent rotation*. Let the escape margin of a bad slot be the larger of the two neighboring scores minus its own. A positive minimum across all bad slots and all rotations certifies that none can be globally optimal, even if the optima tie.

The following are exact minima; the unrestricted local statement remains conjectural. Use `node verify_greedy_26.js landscape 26` to replay the entire table through 26. The parent circle for each earlier row is recovered from row 25 by restricting to the smaller labels: insertion and cyclic rotation preserve the pre-existing cyclic order.

| Child row | Bad slots | Minimum escape margin |
|---:|---:|---:|
| 11 | 58 | 3 |
| 12 | 64 | 31 |
| 13 | 70 | 59 |
| 14 | 76 | 163 |
| 15 | 82 | 143 |
| 16 | 88 | 1,101 |
| 17 | 94 | 1,777 |
| 18 | 100 | 4,598 |
| 19 | 106 | 11,851 |
| 20 | 112 | 21,673 |
| 21 | 118 | 48,470 |
| 22 | 124 | 88,915 |
| 23 | 130 | 244,112 |
| 24 | 136 | 483,974 |
| 25 | 142 | 1,033,768 |
| 26 | 148 | 2,143,777 |

At row 10 the local statement fails although the global conjecture still holds, as the [explicit strict local maximum](adjacent-slot-flux.md) shows. At arbitrarily large sizes the local condition fails for some non-greedy parent circles even at circular breadth four; see the [infinite padding family](skew-padding.md). No external validation or novelty priority is claimed.
