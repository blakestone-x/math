# Five-deletion optimality in the full code space, and further moves from neutral neighbors

Start from the [pinned original](code643.txt) code of 643 words of length 32, weight 15 and minimum distance 12. Two exhaustive candidate generators scan all \(\binom{32}{15}=565{,}722{,}720\) weight-15 words. The incoming words may be anywhere in that layer, not just in the old affine hull.

**Results.**
1. No gain is possible with at most five deletions from the original seed.
2. Start at any of the 96 neutral four-for-four neighbors of the original seed. From any one of those specific neighbors, no gain is possible with at most three further deletions, again allowing the entire weight layer. This does **not** rule out arbitrary seven-deletion moves from the original seed.
3. Exactly 31 of the 96 neutral four-for-four neighbors have affine dimension 20, 45 have dimension 21, and 20 have dimension 22. These are neutral exits, not larger codes.

For a word outside the original seed, a blocker is a seed word at distance less than 12. The original blocker histogram through seven is
\[
 (0,7,200,1118,4680,12466,25121,44268).
\]
A set of incoming words must be internally compatible. Its minimum deletions equal the size of its combined blocker set. An improving set under budget \(b\) always has an improving subset of size at most \(b+1\). Therefore the exact compatible-set counts, restricted to unions of blockers within budget, suffice when strict gain is tested at each visited node.

| Starting point and deletion budget | One incoming | Two | Three | Four | Five | Six |
|---|---:|---:|---:|---:|---:|---:|
| Original, five | 18,471 | 298,875 | 207,532 | 15,496 | 130 | 0 |
| 96 neutral neighbors combined, three each | 113,492 | 148,324 | 6,854 | 0 | n/a | n/a |

The 130 feasible size-five original sets are all exactly neutral. No new size record or bound on arbitrary codes is claimed.

## Why the follow-on scan is exhaustive

At one of the neutral neighbors, any nonmember with at most three blockers there had at most seven originally if it was outside the original seed: only the four originally dropped words can erase old blockers. The four originally dropped words are tested separately as possible additions. Thus the one full original scan through seven blockers supplies every possible follow-on candidate. For each neighbor, we exclude its incumbents and recompute exact blockers against that neighbor. No assumption is made that the affine span stays fixed. The largest follow-on pool contains 1,334 candidate words.

## Replays

The [C++20 checker](verify-code643-ambient-five-796.cpp) implements two modes. The default enumerates increasing 15-coordinate tuples, using exact intersections for conflict tests; for a follow-on neighbor it subtracts removed blockers and adds conflicts with incoming words. Compile with the additional flag `-DALT` to use next-mask generation over each upper-eight-bit bank, Hamming distances tested by XOR, a different scan order and blocker ordering, the opposite pivot convention for affine rank, and full follow-on blocker recomputation against the updated 643 words. Both search by maintaining literal blocker union reference counts; both must reproduce every row, the neutral rank distribution and the follow-on pool maximum. [Combined replay](code643-ambient-five-796.out).

Before compiling and running, check SHA-256 `2965e01080a94d7f5cb8ff6e8409d2397231bc6e6e2a034eb0ba020bb4239522` for the unchanged seed. Compile with a C++20 compiler using optimization, optionally `-march=native`; run both binaries with the seed path.
