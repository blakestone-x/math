# Rank 30, ordinary order 22: the deficiency-two branch with no exposable ordinary vertex

**Theorem.** Let $K$ be a connected bridgeless simple cubic graph on 22 vertices of girth at least six. Subdivide 18 distinct seed links once to form $U$, and suppose $U$ has girth at least seven. If a maximum matching of $U$ exposes exactly two vertices and no maximum matching exposes an ordinary vertex, then $U$ has a fourteen-edge acyclic matching. This is the final deficiency branch complementary to the order-22 higher-girth shore proof. The finite argument does not enumerate any subdivision assignments or any choices of exposed links.

## Projection onto three ordinary pairs

Fix any maximum matching $M$. It has 19 edges, and its two exposed vertices are subdivision units. Hence 16 matching edges have an ordinary endpoint and a unit endpoint, and the other three are ordinary–ordinary pairs. Denote their three disjoint seed links by $X$. Denote the distinct seed links bearing the two exposed units by $L$. No endpoint of $L$ meets $X$: if a unit at $a$ is exposed and $ab$ is an ordinary–ordinary matched edge, replace $ab$ by the edge from $a$ to the unit. This preserves maximal cardinality and exposes ordinary $b$, contrary to hypothesis.

Delete the two exposed units and contract each edge of $M$. The result $Q$ is $(K-L)/X$. Indeed every occupied seed link not in $L$ has its unit matched to one of its ordinary endpoints, so that contraction recovers the seed adjacency, and then the three ordinary pairs are contracted as well. All ordinary vertices were matched. Any induced forest on 14 vertices of $Q$ lifts to the needed acyclic matching by expanding its 14 matching pairs. The graph $Q$ is triangle-free, since a triangle would expand to an ordinary decorated cycle of length at most six in $U$.

Instead examine the larger graph $H=K/X$, before deleting $L$. It has 19 vertices, 30 edges, three degree-four vertices and sixteen degree-three vertices. It is simple: parallel edges between contraction classes would lift to an ordinary seed cycle of length at most four. Crucially $H$ is triangle-free as well. Every triangle in $H$ would expand to an ordinary seed cycle of length at most six. Girth at least six forces length exactly six, with **all three** contracted pairs present on that triangle. No link from $L$ has an endpoint in one of those contracted pairs, so that triangle would persist in $Q$, impossible. Hence it suffices to find a 14-vertex induced forest of each triangle-free $K/X$. One forest covers **every** possible exposed-link pair $L$ in that profile, because deleting edges cannot spoil a forest.

## Finite projection and separate witness audits

Use the [complete ordinary-order-22 girth-six seed census](https://github.com/blakestone-x/math/blob/2ab12238df21ff21891744fd33683850c64fa5ff/Line-graph-signature/rank20-o22-girth-six/README.md), pinned by `census.txt` (reuse the identical file from `../rank30-o22-complete/`). It contains all 385 isotypes of girth at least six. Enumerate exactly all triples of distinct pairwise vertex-disjoint links in each seed; there are 3,586 per isotype. Each triple is then either triangle-excluded as above or required to have an induced forest of size 14.

If deleting five vertices $D$ from $H$ leaves a forest, its remaining edge count is $15-d_4+|E(H[D])|$, where $d_4$ is the number of degree-four vertices deleted. This is at most 13. Therefore $D$ contains two degree-four vertices and no induced edge, or all three degree-four vertices and at most one induced edge. Before that edge filter there are at most $3\binom{16}{3}+\binom{16}{2}=1800$ candidates. The exact search checks candidates by leaf stripping and fails closed if none succeeds.

For each admitted triple, a separate audit reconstructs the retained subset **in the original ordinary seed**, recovering the pair members independently from the triple and the five deleted quotient labels. It checks size accounting, then counts literal induced edges and connected components by flood fill to verify forestness. Splitting each selected contracted pair into its two original vertices and link preserves the forest criterion. This does not reuse the search's quotient adjacency or leaf stripping. For each triangle exclusion a literal six-endpoint audit checks the six ordinary vertices all have degree two in their original induced graph, so girth at least six verifies the alternating hexagon. The independent Python first-block audit applies both literal checks to the frozen pilot witness stream, without repeating witness discovery.

| Scope | Seed isotypes | Ordinary triples | Triangle-excluded | Independently audited forests | Unresolved |
|---|---:|---:|---:|---:|---:|
| Frozen first ten | 10 | 35,860 | 358 | 35,502 | 0 |
| Fifteen blocks of 25 | 375 | 1,344,750 | 8,972 | 1,335,778 | 0 |
| Total | 385 | 1,380,610 | 9,330 | 1,371,280 | 0 |

The first-ten transcript is reproducible from `pilot.cpp` with a pinned decompressed digest. The remaining blocks are the consecutive half-open ranges $[10,35),[35,60),\ldots,[360,385)$, run in waves of no more than two. Each block lists every triple in deterministic increasing order and records its exclusion or forest certificate. `ledger.tsv` stores block endpoints, projections, triangle exclusions, independent forest audits, unresolved count, exact candidate visits, and the SHA-256 of the complete reconstructed block stream. No vertex mask or certificate success is inferred merely from a hash.

## Replay

Keep assertions enabled and use a fresh block output directory. A failed block stops launches for subsequent waves. Limits per block are 90,000 KiB virtual memory, 20 CPU seconds and 27 wall seconds; the full replay uses at most two workers and an outer wall cap of 150 seconds.

```sh
set -eu
cp ../rank30-o22-complete/census.txt .
g++ -O3 -std=c++20 -Wall -Wextra -pedantic pilot.cpp -o pilot
(ulimit -v 90000; ulimit -t 20; timeout 27 ./pilot census.txt) > pilot.txt
printf '%s  %s\n' 9cd4361323b4331ed54674c49b300ee0c6bdda25ef152d98d3d59fe9824c16d1 pilot.txt | sha256sum -c
gzip -n -9 -c pilot.txt > pilot.txt.gz
g++ -O3 -std=c++20 -Wall -Wextra -pedantic verify_x.cpp -o verify_x
python3 check_scope.py ledger.tsv
timeout 150 python3 waves.py replay-blocks > replay-ledger.tsv
diff -u ledger.tsv replay-ledger.tsv
python3 check_scope.py replay-ledger.tsv
```

```text
62f7fe8969c8b2859528f53332b8cfde4ce856fdcb61bd459c5fa08fa093744f  census.txt
9cd4361323b4331ed54674c49b300ee0c6bdda25ef152d98d3d59fe9824c16d1  pilot.txt (uncompressed)
1b68a2b086d0f71a533e58eed96d004e4fa934b4f6364519067cecf90c0b34c3  ledger.tsv
```

This gives the fourteen-edge acyclic matching throughout the stated branch, independently of any analytic strict forest bound.

The root replay independently reauthenticated the saved pilot through `check_scope.py`, rebuilt all fifteen later blocks from the compiled verifier, and reproduced `ledger.tsv` and `totals.txt` byte-for-byte. The [analytic proof](../rank30-o22-complete/two-exposed-units.md) remains a separate route to the same result; the unrestricted rank-30 theorem does not require both.
