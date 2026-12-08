# Exact greedy row 28

Starting from the [verified row 27](row-27.md), exhaust its 27 rotations and all 28 new-maximum insertion slots for each rotation. The 756 candidates have a unique best total of **187,768,870** distinct nonempty patterns. The runner-up has **187,414,167**. The winner is parent cut 4, insertion slot 21; the runner-up is parent cut 12, slot 13. The cut counts positions from the start of the documented row 27, and the slot is the number of old letters before the new value at the chosen cut. Both candidates are cuts of the same new circle: absolute old-circle insertion edge 25, **after old value 15 and before old value 7**.

The winning word and its exact pattern counts by length are:

~~~text
9 22 14 1 27 6 19 11 24 16 3 8 21 13 26 5 18 10 23 2 15 28 7 20 12 25 4 17
1 2 6 24 120 720 5040 40178 325434 1929347 6848213 15488717 25126749 31760570 32765918 28276971 20677834 12888285 6853479 3099144 1183012 376670 98278 20475 3276 378 28 1
~~~

Linear and circular breadth are both 6. The one-, two-, three-, and four-deletion *linear* layers are complete; at five deletions, the count is 98,278 out of \(\binom{28}{5}=98,280\). This verifies the finite row-28 case of [A371823](https://lefttosolve.com/p/oeis-a371823), not the all-size conjecture.

The best candidate of linear breadth below four scores 166,270,472. The best candidate of circular breadth below four scores 180,671,908. There are 160 bad slots of linear breadth below four, and each loses to a cyclic neighbor slot within its parent cut. The minimum gain is 10,336,627, at cut 17, slot 1.

## Scoring and reproduction

The [checker](verify_greedy_28.js) includes the complete matrix of 27 parent cuts by 28 insertion slots. Its full mode recomputes each matrix entry from scratch, fairly comparing every candidate. Four disjoint shards completed the recorded computation.

The previous simultaneous scoring idea groups a child pattern by its old pattern and by the slot of the new maximum among selected old labels. Its new implementation stores only cardinality layers. View each old subset as a bitmask in increasing numerical order within its cardinality. When its greatest value is fixed at \(v\), its predecessors, the subsets with the greatest value removed, are an initial segment of the preceding layer: all predecessor masks are precisely the masks less than \(2^v\) in zero-based value numbering. A streaming read from the beginning of that layer gives their pattern IDs. The new layer can be produced sequentially by ascending \(v\), then ascending predecessor mask. At each layer the checker marks which extension keys already occur in the parent and unions gap masks over embeddings of the other keys. Counting those masks by gap and adding the parent totals yields all 28 profiles. There is no hashing of patterns.

An independent single-word audit builds a pattern by adding the *rightmost selected position*, constructing the key from the old pattern and the rank of the new final value. It exact-ranks encountered keys by a packed bitset and matches the winning profile at all 28 lengths. The simultaneous implementation also agreed with literal sets for 872 small profiles, and with the older array-by-bitmask implementation for another 816 profiles from rotated prefixes of lengths 7 through 23.

~~~sh
node verify_greedy_28.js winner
node --expose-gc verify_greedy_28.js full
~~~

For parallel replay, use the shard form with each zero-based index below the chosen shard count, e.g. 0 through 3 for four shards:

~~~sh
node --expose-gc verify_greedy_28.js shard INDEX COUNT
~~~

## Circular three-deletions

The [prefix filter](circular-prefix-certificate.md) allows collisions at edge 25. Direct enumeration shows that row 28 has exactly two circular three-deletion collisions, although its linear three-deletions are distinct at every cut. The collisions are \(\{1,2,5\}\leftrightarrow\{3,27,28\}\) and \(\{1,2,18\}\leftrightarrow\{16,27,28\}\). All earlier verified circles from 18 through 27 have exactly the analogous pair of collisions with their own two largest labels. The [shift-defect analysis](shift-defect.md) gives an all-size structural explanation and an exact test for preserving these two circular equalities in a future extension.
