# Rank 18, ordinary order 18: exact witness cubes

This note describes an exact batching method for the ordinary-order-18 branch of the rank-18 line-graph signature reduction. At this seed order the simple cubic seed \(K\) has 27 edges; exactly eight are marked and subdivided, giving a unit graph on 26 vertices. A matching of eight edges whose endpoints induce a forest suffices for the signature bound. This work does not test ordinary orders 20 or 22 and does not prove the unrestricted rank-18 statement.

## The certificate

Label a possible subdivision vertex by the seed edge containing it, so its identity is independent of its numeric index in an individual subdivided graph. Fix one matching template \(M\) consisting of direct edges between original vertices and edges between original vertices and subdivision vertices. Let \(A\) be its selected original vertices and \(Q\) the seed-edge labels of its selected subdivision vertices.

A literal cube is a pair \((P,N)\) of disjoint sets of seed edges that must be marked and unmarked, respectively. Require \(Q\subseteq P\) and require every direct matched seed edge of \(M\) to lie in \(N\). Then the same matching template exists in every subdivision belonging to the cube, with the same selected endpoint identities \(A\cup Q\). Define one graph on those identities by retaining both potential selected links incident to every unit in \(Q\), and putting in every direct seed edge between two vertices of \(A\) for which the seed edge is not in \(P\). This graph contains every possible induced endpoint graph of \(M\) over the cube; a mask can only remove some of its direct edges. Thus if the single graph is a forest, \(M\) witnesses the entire cube. This is an exact sufficient condition, not a claim that every successful template has a unique or largest cube.

To find a cube, start at an actual uncovered seed mark mask and find an eight-edge acyclic matching there. Initially force its direct matched edges unmarked and its matched unit labels marked. In the actual induced endpoint forest, add each further potential direct edge between selected original vertices that is currently omitted by a mark, except edges whose selected unit is already forced. An addition is accepted when it joins distinct forest components; otherwise force that link marked. This constructs one universe forest. The checker then independently rebuilds that forest from the matching and the cube literals, including every potentially direct original adjacency, and validates both the matching and acyclicity from scratch. The optional stronger cube also forces absent every link disallowed by local profiles and every conflicting partner of a required mark; this only restricts a valid cube and retains the chosen source mask. Several deterministic greedy orders are compared by cube cardinality. The exact increasing-edge recursion supplies a witness or a genuine obstruction if greedy orders miss it. This recursion cannot prune any prefix of a valid acyclic matching: such prefixes also have a forest of endpoints.

## Exact coverage and generation

The exact set of all admissible masks begins in a bitset split into low six marking bits (one machine word at each index) and high 21 bits (the index). The seed generator uses exact BFS isomorphism deduplication from the rank-16 checkers: every seed admits a discovery labeling with the forced initial root links, every compatible BFS relabeling is inserted into the exact adjacency-code set, and all marks on the retained seed are covered. The girth-at-least-five generator forbids adding an edge that closes a path of length at most three, and starts with the root and its six distinct second-layer neighbors. Girth-four mode instead forbids closing paths of length at most two and retains seeds with a square. Girth-three mode fixes a root triangle and prunes overlaps when adding a new triangle, covering exactly the needed nonoverlapping-triangle seed isotypes. Girth-four and girth-three modes include every mark subset consistent with the prior verified local exclusions: no marked link on or incident to any triangle, no marked internal square link, and no pair of marked opposite square spokes, whenever the corresponding cycles exist. In the residual rank-18 order-18 class the two-edge cuts are covered separately, so the 3-edge-connectivity needed by those exclusions is already available. The 5-vertex side result ensures four distinct square ports; bridgelessness together with 3-edge-connectivity forces a connected square exterior. The all-eight-marked square was included in the extended rank-18 local profile check. The finite cube solver may also check graphs already settled by separators.

The preliminary bitset contains exactly one entry per admissible 8-mark mask. The marking DFS walks strictly increasing indices, excluding forbidden links and already-determined conflicts; every admissible set has a unique such branch. When removing a certified cube, split \((P,N)\) into their high and low parts. For each possible low weight \(k\), fetch a precomputed 64-bit word containing exactly the low patterns with weight \(k\) satisfying the low literals. Visit every high pattern of weight \(8-k\) satisfying the high literals. Clear those low bits in its word, counting only bits that were set before this subtraction; therefore one mask is never counted twice. As a check, the source also compares the full cube's counting identity
\[
\sum_{k=0}^6 \#\{\text{its low patterns of weight }k\}\binom{f_{\rm high}}{8-k-|P_{\rm high}|}
=\binom{27-|P|-|N|}{8-|P|}
\]
for every applied cube. A second summary bitset records exactly which words remain nonempty. Each operation removes the uncovered mask from which its template was constructed, and the total actually removed must equal the number initially set. Hence termination with no bits set is an exact coverage proof; sampling or the theoretical cube size alone is not used.

## Replay and pilot

```sh
g++ -O3 -std=c++20 -Wall -Wextra -pedantic verify_rank18_o18_cubes.cpp -o verify_rank18_o18_cubes
./verify_rank18_o18_cubes 5 0 3
./verify_rank18_o18_cubes 3 25761 25781
```

Arguments are minimum seed girth (5 means at least five, 4 and 3 select the exact-girth classes), optional half-open seed index interval, and optional deterministic greedy trial cap (default eight). Keep assertions enabled. The cutoff intervals partition the exact deterministic seed catalogs and are only for replay convenience. Count of actual covered masks and number of audited cubes are different statistics. Some cubes may overlap masks removed before, and word touches are not a count of witnesses.

At the first three girth-at-least-five seeds, there were exactly 6,660,225 admitted masks, all covered by 18,681 certified cubes (6,187, 6,248 and 6,246 per seed). This is about 356 masks per audited certificate. There were 147,037 greedy trial attempts and no exact fallback. In the last 20 triangle-rooted seed slots, of which 19 had an admissible mask, 2,906,775 masks were covered by 25,555 cubes, with no fallback. The ratio varies across seed classes and is measured on actually removed masks, not extrapolated from maximum cube capacity.

## Completed girth-at-least-five class

The full run `./verify_rank18_o18_cubes 5` verified all 455 connected simple cubic seeds of girth at least five (with 1,116,304 exact BFS codes). The number of admitted masks is exactly
\[
455\binom{27}{8}=1{,}010{,}134{,}125.
\]
All were removed by 2,827,999 valid matching cubes; there were 22,284,087 greedy trials, 4,111,765,585 machine-word touches, and no exact fallback. Thus the measured rate was about 357 masks per certified witness template, or about 45 masks per greedy trial. The authoring run took 2 minutes 14 seconds CPU and 2 minutes 31 seconds wall time. This closes the entire order-18 girth-at-least-five subfamily, independent of factor existence or deficiency of the unmarked seed. The replay file also reran the first three seeds with the sparse word summary and matched all pilot counts exactly.

## Completed triangle class

The full mode-3 run generated 25,781 connected, simple triangle-containing cubic seed isotypes with no overlapping triangles (3,029,273 exact restricted BFS codes). Of these, 15,692 yielded an admissible choice of eight marks under the previous local filters. All 233,876,847 admitted masks were covered by 3,199,257 audited cubes (about 73 masks per cube); this took 25,594,056 greedy trials and 1,502,752,856 machine-word touches. No fallback was needed. The CPU time was 99.1 seconds. Use `./verify_rank18_o18_cubes 3` for the whole class.

## Completed square class and exact order-18 closure

The full mode-4 run generated 7,805 connected simple cubic seeds of girth at least four, of which 7,350 contain a square. There were 16,369,762 exact BFS codes. The 6,531 active seeds yielded 581,773,100 admissible markings. All were covered by 5,049,793 audited witness cubes, with 40,398,344 greedy trials, 3,961,720,109 machine-word touches, and no exact fallback. The CPU time was 207.5 seconds.

Combining the three seed-girth classes gives the complete result for ordinary seed order 18. In the table, each admitted mask has an eight-edge acyclic matching, even though a single verified template often proves it simultaneously for many different masks.

| Seed girth class | Active seeds | Admitted mark masks | Audited cubes | Exact fallbacks |
|---|---:|---:|---:|---:|
| At least 5 | 455 | 1,010,134,125 | 2,827,999 | 0 |
| Exactly 4 | 6,531 | 581,773,100 | 5,049,793 | 0 |
| Exactly 3, nonoverlapping triangles | 15,692 | 233,876,847 | 3,199,257 | 0 |
| Total | 22,678 | 1,825,784,072 | 11,077,049 | 0 |

This is about 165 masks per audited matching cube overall. Exact admissibility is cross-checked by a separate include/exclude census on the conflict graph of possible marks. With a nonisolated conflict vertex, the recurrence splits into omitting it or choosing it and deleting its neighbors; when only isolated vertices remain the result is a binomial coefficient. Its count must equal the number of bits actually set by the increasing-index initialization. It does not alter the witness sequence, cube definition, or bitset subtraction. The canonical replay asserts all three full default totals, including active seeds, cube counts, trial counts, word visits, and zero fallbacks.

```sh
g++ -O3 -std=c++20 -Wall -Wextra -pedantic verify_rank18_o18_cubes.cpp -o verify_rank18_o18_cubes
for g in 5 4 3; do ./verify_rank18_o18_cubes "$g"; done
```

The earlier analytic reductions and exact order-10, order-12, order-14, and order-16 certificates now leave only ordinary seed orders 20 and 22. The present result does not cover either of them and is not an unrestricted answer at cyclomatic number 18.
