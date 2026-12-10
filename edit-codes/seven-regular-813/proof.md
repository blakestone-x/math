# No seven mutually regular rows, at any half defect

A hypothetical nine-word quaternary $(12,10)$ code has exactly two aligned agreements between each distinct pair, and its restriction to each half of length six is Hamming-geodesic on each pair. Say that a pair is regular when its two agreements split $1+1$. The graph of regular pairs contains no seven-clique. Equivalently, at least three vertices are needed to cover all irregular pairs, regardless of the defect $t$.

If there were seven mutually regular rows, each half would have a seven-set in the graph of length-six words at both edit distance and Hamming distance five. The usual 4096-vertex seven-clique enumeration therefore applies without fixing $t$. Enumerate ordered columns for two additional rows that complete the column counts to $(3,2,2,2)$; insist that every pair agrees at most twice and is Hamming-geodesic. Prefix checks are safe: a shortcut on any equal-length prefix followed by straight substitutions on the residual suffix is a shortcut on the full half. Prepending equal zero-padding to two prefixes preserves their distance, so one 4096-word distance table suffices for each prefix check. The least member of the seven-set can be normalized under all 24 symbol permutations. Canonicalize the resulting nine-set only under row order and a single global alphabet permutation.

Only 15 unordered pairs involve the two additional words. Exactly $t$ pairs have no matches and $t$ pairs have two, all among these 15; hence $t\le7$. In one standalone run the complete classification and common-phase test yield:

| $t$ | Canonical halves | Ordered paired halves tested | Bijections and phases surviving one gap |
|---|---:|---:|---:|
|0|0|0|0|
|1|32|544|0|
|2|1,552|196,412|0|
|3|18,144|10,428,124|0|
|4|65,272|53,994,804|0|
|5|50,306|28,394,708|0|
|6|17,294|4,266,820|0|
|7|442|0|0|

Counts are after preprocessing; three rounds of neighbor-label refinement supply a necessary complementary-signature test. Full pairwise Hamming checks and the [exact suffix/prefix one-gap test](seam.md) do not rely on uniqueness of a hash. Hash collisions could only add candidates. The right half must also contain the same regular seven-set, because regularity is complementary across the cut; the search actually allows all row bijections between the retained half-sets. Thus none of the regular-seven cases survives. This is a structural obstruction independent of the code's symmetries, not a proof of the unrestricted maximum.

Build both C++ programs with `g++ -O3 -std=c++17`. Run `./halves 0 65 0 > a.log` and `./halves 0 4096 65 > b.log`. Run `./hall a.log b.log` to check the final phase counts.

[Half-class enumerator](halves.cpp) · [Gluing checker](hall.cpp) · [Half enumeration output](half-replay.txt) · [Gluing output](glue-replay.txt).
