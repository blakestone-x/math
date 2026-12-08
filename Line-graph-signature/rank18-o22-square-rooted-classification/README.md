# Rank 18: complete structural classification of the remaining order-22 girth-four seeds

**Result.** Perform the symmetry-reduced completion of the [exact 43,747-orbit rooted square template](https://github.com/blakestone-x/math/blob/6395f2f59d13addf660a88373dd903cc419384ef/Line-graph-signature/rank18-o22-square-rooted-workload/README.md). After the previously proved exclusions and cuts, there are exactly **2,742 rooted graphs, giving 2,504 unrooted seed types**. This is a structural census of the prior residual, not a result on which six-edge decorations admit matchings. No matching was searched.

The pinned upstream [square/square and square/pentagon](https://github.com/blakestone-x/math/blob/3be2ced24b9bcb5acc4db1db20c7bdda735fc174/Line-graph-signature/rank18-o22-square-motifs/square-pentagon.md) and [two-edge](https://github.com/blakestone-x/math/blob/cd5a7a683766761f37ac9b651fbbd7b16951b7ab/Line-graph-signature/rank18-o22-square-hexagon-two-edge/README.md) and [one-edge](https://github.com/blakestone-x/math/blob/78ce45889cda6eae317b60fd8acbdd0ebf8d07c5/Line-graph-signature/rank18-o22-square-hexagon-one-edge/README.md) square/hexagon theorems imply that every surviving square is vertex-disjoint from every other cycle of length four through six. The prior cut theorems cited there cover all one-/two-edge cuts and all nontrivial three-edge cuts in this triangle-free lane. The labels are four root vertices, four ports, eight arms, and six leftovers. In a triangle-free simple cubic seed satisfying those exclusions and containing a square, those layers exist uniquely once the root square is chosen; the shape of the arm and leftover edges is as in the pinned workload proof.

## Exhaustive representative generation within pre-counted caps

The C++ checker independently generates the ten canonical arm patterns and the 1/2/4/6/7 six-vertex leftover types by edge count; it does not take any list from the Burnside code. Generate cross-layer incidence row by row. For any fixed arm pattern and representative \(H\), explore column subsets in increasing order, subject to the row demand. Use a memoized exact remaining degree-feasibility predicate; for each row it tries every subset of columns with positive remaining demand and has no graph filter. Once a prefix is fixed, let \(A\) be its column stabilizer in \({\rm Aut}(H)\). Keep precisely the smallest subset of each \(A\)-orbit of extensions and restrict \(A\) to its stabilizer on that subset. By induction, the complete matrices are precisely the lexicographically minimal representatives under column automorphisms. Every retained prefix is extendible because of the exact feasibility test; and every possible extension can be further normalized under its own prefix stabilizer. Thus the number of prefix nodes is at most nine times the complete column count (eight rows plus the initial row boundary, including all per-template root nodes with an extension). Each row tries at most \(\binom62=15\) subsets. No labeled whole-graph catalogue is generated.

Next normalize for arm automorphisms. For every arm permutation preserving the chosen pattern, compute the smallest possible transformed matrix under the leftover automorphisms, one row at a time with the same stabilizer argument. Reject the candidate if any has smaller full matrix. This gives exactly one representative of each combined rooted orbit. The code independently checks its canonical decision using literal product-group relabeling for all candidates emitted in the TT pilot and a distributed sample of full-run candidates. **Before any final graph filters**, all 582,785 column representatives and all 43,747 rooted orbits are reached, matching every per-type independent Burnside count.

## Graph tests and their independent validation

On each normalized rooted graph, test triangles, then apply square isolation to every square. The fast square test checks independent distinct ports, pairwise-distinct arms, and absence of edges between neighboring-position arm pairs. In a triangle-free cubic graph these checks are equivalent to vertex-disjointness from distinct cycles of length 4, 5, or 6, as proved in the workload note. Independently, on **all 43,747 rooted graphs**, enumerate every ordinary triangle by literal cyclic traversal and compare to the fast triangle test. On each of the 23,726 triangle-free rooted graphs, compare the fast square isolation predicate to literal cyclic enumeration of all squares, pentagons, and hexagons; also recover the prescribed rooted layers and every residual edge directly from its full adjacency. The independent checks agree. Finally delete every set of one, two, and three edges on a remaining graph; a disconnection that isolates a single vertex is allowed only at size three. Having already excluded smaller cuts, deleting the third edge can create at most two components, so the reachable-side size tests exactly the desired cuts.

The TT pilot stops at the predeclared first 128 rooted TT orbits; it emits one cut-surviving graph and does not exhaust TT. It takes 553 column-complete representatives, 1,664 prefixes, and 6,716 row options. Thirty have a triangle and 97 more fail the square test. This pilot is distinct from the subsequently completed full classification below.

| Blocks | Column reps | Rooted reps | Triangle | Other square/5/6 conflict | Cut | Remaining rooted |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| EE | 128,800 | 1,352 | 379 | 923 | 0 | 50 |
| ES | 139,035 | 9,805 | 4,294 | 4,968 | 0 | 543 |
| EM | 94,011 | 3,658 | 1,820 | 1,631 | 0 | 207 |
| ET | 42,255 | 3,360 | 1,498 | 1,815 | 0 | 47 |
| SS | 94,011 | 12,178 | 6,043 | 5,000 | 0 | 1,135 |
| SM | 43,025 | 5,879 | 2,829 | 2,450 | 0 | 600 |
| ST | 19,398 | 5,529 | 2,481 | 2,996 | 0 | 52 |
| MM | 13,377 | 567 | 186 | 279 | 1 | 101 |
| MT | 6,090 | 946 | 331 | 609 | 0 | 6 |
| TT | 2,783 | 473 | 160 | 312 | 0 | 1 |
| Total | 582,785 | 43,747 | 20,021 | 20,983 | 1 | **2,742** |

The full replay has 1,537,567 prefix nodes and 10,054,031 row options, below the fixed theoretical caps of 5,245,065 and 78,675,975. It uses only the 582,785 column-normalized complete templates, not the 412,155,000 unreduced labeled completions. It is explicitly capped at those values, the 43,747 rooted orbits, and 30 internal wall seconds; reaching a work or time cap before complete exploration fails the replay.

## Independent unrooted quotient and exact output scope

The Python checker parses the fixed 2,742 rooted survivors. For each, independently enumerate its actual squares, pentagons, hexagons, and triangles by literal cycles and confirm the isolation conditions. Re-root at every actual square. Determine the four ports, eight arms, and six leftovers of that root by inspection of full adjacency, not the C++ canonical labels. For this independently chosen root, minimize the arm adjacency under all 128 rooted arm permutations, minimize the leftover adjacency under all 720 six-vertex permutations, then minimize the incidence rows over all mappings achieving those two minima. The resulting triple is a complete key for rooted isomorphism: an isomorphism of rooted graphs preserves each layer, and equality of the triple gives a literal root-preserving isomorphism. The whole seed canonical key is the minimum of these triples over all its actual squares, because any seed isomorphism takes a square to a square. This independent quotient does not use the C++ column-stabilizer normalization.

Every input root has a distinct independent rooted key. For each unrooted class, the set of independently found root keys equals the set that actually appears in the full input, not merely a subset. All 2,742 inputs are audited, with 3,431 actual square choices and 991,888 final matrix relabelings. Five dispersed graphs also independently pass direct edge-deletion cut audit in Python. There are **2,504 types**, with the following square counts:

| Number of squares | 1 | 2 | 3 | 4 | 5 |
| --- | ---: | ---: | ---: | ---: | ---: |
| Unrooted types | 2,217 | 241 | 36 | 4 | 6 |

This covers the entire previously reduced, simple, short, triangle-free order-22 girth-four lane *structurally*. Hypotheses of earlier transfer theorems are not treated as matching witnesses on these 2,504 surviving types. A future matching audit has to handle every still-admissible six-edge marking on them. The exact-girth-three lane is not included, and the unrestricted rank-18 bound remains open.

## Digest-bound replay

Keep assertions enabled. The bulky listings are reproducible and need not be stored in the repository.

~~~sh
g++ -O3 -std=c++20 -Wall -Wextra -pedantic census_rooted_square.cpp -o census_rooted_square
(ulimit -v 100000; ulimit -t 8; timeout 10 ./census_rooted_square --tt-pilot > tt-pilot-final.txt)
(ulimit -v 100000; ulimit -t 35; timeout 40 ./census_rooted_square --complete > rooted-square-survivors-final.txt)
(ulimit -v 100000; ulimit -t 35; timeout 40 python3 quotient_square_survivors.py rooted-square-survivors-final.txt > square-unrooted-final.txt)
sha256sum census_rooted_square.cpp quotient_square_survivors.py tt-pilot-final.txt rooted-square-survivors-final.txt square-unrooted-final.txt
~~~

~~~text
bb7712dede4b437171816ab4f7efe8bb356a70d4aea4ef7dccc4e7841c89ee37  census_rooted_square.cpp
68d2a3a682b0bbe099ee161dd4603208cbca68e54395d860f42f89bb443a8288  quotient_square_survivors.py
00c2186dcfcafa2eb1b8d473192b6a28c1458e0413435836e44b017218753a9a  tt-pilot-final.txt
5c1ee7709a576c631d726ec4685bc666742895be03438c3dc43195982c3ec2c7  rooted-square-survivors-final.txt
ea91c4147b857f50d9c58fab39cd50f196f32bd877d7a81bdf99bab4e5eed3de  square-unrooted-final.txt
~~~
