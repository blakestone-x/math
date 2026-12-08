# Exact unrooted catalogue of cyclically-four order-18 cubic cores of girth four

**Result.** There are exactly **5,646** connected simple cubic order-18 graphs of girth exactly four with no cut of size one or two and no nontrivial three-edge cut (cyclically four-edge-connected in this census). They are explicitly represented once each by exact canonical adjacency. The independently known high-girth slice is also reproduced as **the identical set of 454 exact canonical adjacencies**, not merely as a matching total. This is an ordinary-order-18 **core catalogue**. No order-22 expansion, marking census, or matching claim is made here.

## Complete candidate stream without an order-18 BFS table

The [proved smoothing lemma](https://github.com/blakestone-x/math/blob/020998331464e20057666b8344f5c8168c208dc1/Line-graph-signature/rank18-o22-two-triangles-highcore-exact/o18-cyclic4-smoothing-lemma.md) shows that smoothing the endpoints of any edge of such a child gives a simple connected 3-edge-connected cubic order-16 parent. To invert, subdivide two disjoint parent links and join the new subdivision vertices. The child is triangle-free if every parent triangle is hit by the pair, and its cyclic connectivity is exact if each nontrivial parent three-cut has the chosen links internal to opposite shores. The [published prospective sizing](https://github.com/blakestone-x/math/blob/9fd18130e6370266f64818154f2288aacb7e2030/Line-graph-signature/rank18-o18-smoothing-workload/README.md) verifies those tests and the exact parent-side square criteria: surviving square, hit triangle, or a cross edge between opposite chosen-link endpoints.

Regenerate only the known 4,060 order-16 connected cubic parents and their 3,311,918 exact BFS codes. The 2,828 parents without a bridge or two-edge cut contribute exactly 644,784 disjoint pairs. In each allowed pair class (child would have girth four or child would have higher girth), retain one pair per exact parent automorphism orbit and independently verify the count by Burnside on that parent. A pair orbit corresponds exactly to a child with its added connector distinguished as an unordered edge: smoothing this edge gives the inverse. Thus this generates **134,783** square-child and **9,214** high-child edge-rooted isotypes before unrooted canonicalization. No order-18 BFS labeling table is generated.

When a child is actually constructed, verify its exact degree-three simple adjacency, zero triangles, and whether its literal common-neighbor square test agrees with the parent-side criterion. Independently smooth its new edge from its constructed adjacency and require literal equality with the original parent. A dispersed set of constructed children also receives literal cut checks before unrooted deduplication.

## Exact canonical adjacency, not a numerical invariant

Initial vertex classes are ordered by the exact tuple of graph-distance shell sizes and closed-walk counts of lengths four through nine. Both are invariant under relabeling. Iteratively refine by the existing ordered color and the sorted colors of the three neighbors; colors split but never merge. If the partition is not discrete, choose the smallest nonsingleton color class, breaking ties by its invariant class index. Branch on **every** vertex in that class, making the chosen vertex a singleton and putting the other members in the next class. Repeat until a discrete leaf. At a leaf the complete adjacency, relabeled in singleton order, is encoded in its **153 exact upper-triangular bits** (three 64-bit words). Keep the least complete code over all leaves.

An isomorphism preserves the initial ordered tuple classes, the exact refinement, and the selected branching class. It therefore transports one full search tree onto the other, including the set of complete adjacency strings at its leaves. Isomorphic inputs give the same least code. Conversely an equal code is literal equality of their relabeled edge sets, and hence a genuine isomorphism. No hash, spectral number, or coarse refinement cell is used as equality of unrooted graphs. The checker decodes the returned canonical code and independently requires it to equal the original adjacency relabeled by the chosen leaf permutation. It also permutes dispersed inputs and rechecks the complete canonical equality.

## Bounded pilot and complete independent checks

The pilot constructs **only the first 2,048** square-child edge-rooted inputs, giving 1,221 unrooted keys in that prefix; this is not a square-class count. Separately construct all 9,214 high-child inputs and compare their entire canonical key set to the known 454 high cores. The high reference is extracted by contracting the first expanded representative of each core in the [independently regenerated exact 217 catalogue](https://github.com/blakestone-x/math/blob/f02307b5fa6238c77a49f0c349fb5c3f135d818c/Line-graph-signature/rank18-o22-two-triangles-highcore/README.md). The high canonical sets are equal. This exact set agreement passed both the pilot and full replay.

After that measured pilot, the bounded complete run constructs all 134,783 square and 9,214 high edge-rooted inputs. It retains **5,646** distinct square and **454** distinct high unrooted keys. There are 561 explicit relabeling checks and 284 dispersed literal cut checks during construction. The construction phase uses 213,419 exact canonical-search nodes with a maximum of 379 on an individual child, well within the budgets.

As a separate full-output check, decode every retained unrooted key and run literal deletion tests of one, two, or three links; all **6,100** pass, allowing at size three only cuts isolating a vertex. A second exact automorphism algorithm then works directly on the decoded adjacency: it assigns source vertices to same-color unused targets, chooses the next source with fewest permissible images, and tries all mappings consistent with **all assigned adjacencies and non-adjacencies**. Coarse colors prune only maps that cannot be automorphisms. Every complete map is rechecked by relabeling full adjacency. Use the exact permutations found to unite each edge with all its images. The sum of edge-orbit counts over unrooted outputs must recover the original edge-rooted workload, and it does exactly: **134,783** for the square group and **9,214** for the high group. The separate automorphism search visits 164,258 nodes and finds 9,328 exact automorphisms across the two groups.

## Digest-bound replay

Regenerate `o22-t2-high-census-final.txt` through the frozen high-core source and digest in [217](https://github.com/blakestone-x/math/blob/f02307b5fa6238c77a49f0c349fb5c3f135d818c/Line-graph-signature/rank18-o22-two-triangles-highcore/README.md). Keep assertions enabled. The full stdout has canonical square-core graph rows in lexicographic key order and can be regenerated rather than archived.

~~~sh
printf '%s  %s\n' ef1c9af32371c5d5cfa732f5969b28ed73d79bb57780a5f1e139356a01020bc0 o22-t2-high-census-final.txt | sha256sum -c -
g++ -O3 -std=c++20 -Wall -Wextra -pedantic canonicalize_o18_smoothing_children.cpp -o canonicalize_o18_smoothing_children
(ulimit -v 120000; ulimit -t 20; timeout 25 ./canonicalize_o18_smoothing_children --pilot o22-t2-high-census-final.txt > smoothing-child-pilot-final.txt)
(ulimit -v 120000; ulimit -t 50; timeout 60 ./canonicalize_o18_smoothing_children --complete o22-t2-high-census-final.txt > smoothing-child-complete-final.txt)
sha256sum canonicalize_o18_smoothing_children.cpp smoothing-child-pilot-final.txt smoothing-child-complete-final.txt
~~~

~~~text
f44918c15c412be4a240a0d9ccebf783d91cb255c0ffc3cd599d5b4c968c7ce7  canonicalize_o18_smoothing_children.cpp
cc1212ac46a0f8b89c54e21fc13810b020845a90d0d30f42e9a046e1500ded7b  smoothing-child-pilot-final.txt
75a40de735394ec669ea31e7745a42e6ae37d2418072747e85c92b5de3115084  smoothing-child-complete-final.txt
~~~

Measured single-threaded times were 4.389 s pilot and 6.894 s complete, with peak child RSS 68,224 KiB. Hard limits include the exact child counts (2,048 square pilot, 134,783 square complete, and 9,214 high), 20,000 search nodes per graph in either exact routine, 20 million total canonical nodes and ten million total independent automorphism nodes. The generation and both structural checks are bounded by the stated time/memory settings. **No order-22 expansion or mark masks are included in these bounds or in this result.**
