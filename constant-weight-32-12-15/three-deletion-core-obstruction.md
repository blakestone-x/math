# A three-deletion obstruction for the 551-word checkpoint core

**Conditional theorem.** Let C be the intersection of seven published 646-word codes for A(32,12,15), listed in the verifier. Any length-32 binary code of weight 15 and minimum distance 12 that retains at least 548 words of C contains at most 646 words. There are 646-word codes retaining all of C. In particular, any improving construction must omit at least four of these 551 common words. The unrestricted bounds do not change.

## The finite certificate

The reference data are [the seven alternative checkpoints](https://github.com/AppleLamps/codeword-research/tree/755b0e740e0ad8ada5997c80ab3225344c732f9c/results/a32.12.15-646-checkpoints), at the pinned commit in AppleLamps/codeword-research. The SHA-256 of C, sorted unsigned and rendered as eight lowercase hexadecimal digits and LF per word, is `b5f6092222433c2ce7bf08032ed6aa8828af126207d7882ad1782225b267ecdb`. Earlier work checked the same obstruction for at most two deletions.

For each weight-15 word outside C, its blocker set consists of the words of C at distance less than 12. Enumerate all 565,722,720 ambient words by their high 16 bits and complementary low-half weight. Hamming distance adds across these halves, so a candidate can be discarded as soon as its fourth blocker is found. Excluding C itself, there are exactly 224, 274, 1,647 and 5,624 words with respectively zero, one, two and three blockers. The zero-blocker conflict graph has 573 edges and independence number 95.

Suppose a code of size at least 647 retains at least 548 core words. Add back every omitted core word not blocked by any selected outside word. This never spoils the distance constraint. In the resulting code let R be the omitted core set and let S be its selected nonzero-blocker words. We then have R equal to the union of the blocker sets of S. If R is empty, the zero-blocker graph gives an upper bound of 551 + 95 = 646. For k = |R| between one and three, the outside code must have at least 96 + k words. Since at most 95 can be picked from the zero-blocker graph, |S| is at least k+1.

The verifier loops over each k-subset R of the core for k = 1, 2, 3. It lists all nonzero-blocker words whose blockers lie within R. By extending cliques in the pairwise compatibility graph it enumerates every compatible S of size at least k+1 whose blocker union is exactly R. Let G(S) be the subgraph of the zero-blocker graph induced on vertices compatible with every word of S. For each such S the verified inequality is `|S| + α(G(S)) ≤ 95 + k`. A greedy clique partition of G(S) often suffices. Otherwise the verifier computes the exact independence number: an isolated vertex or leaf can be selected, closed-neighborhood containment allows the larger-neighborhood vertex to be discarded, components are additive, and the remaining recursion branches on whether a chosen vertex is included. These are integer and bit-set operations only. The inequality gives a total size of at most 551 − k + 95 + k = 646.

The checker evaluated 2,934,272 mutually compatible subsets at radius three with blocker union of size three (from 2,689,360 removal lists that had at least four possible new words). Of those subsets, 597,738 required the exact recursion after the clique bound. The observed wall time was about 3 minutes 25 seconds including ambient enumeration.

## Reproduce

Run `python3 verify_548_core.py` with the sibling `verify_548_core.cpp`, Python 3.10+, Node.js, and a C++17 compiler (g++). No solver packages or network access are needed. To also verify the seven source checkpoints and their exact intersection, pass the directory containing them as the optional argument.
