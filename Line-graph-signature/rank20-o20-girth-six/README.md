# Rank 20, ordinary order 20: every connected cubic seed of girth at least six

**Theorem.** Every simple connected cubic graph on 20 vertices of girth at least six, after subdividing any nine distinct edges once, has an acyclic matching of size at least nine. Even bridged seeds are harmless in this computation, although the rank-20 reduction needs only the bridgeless case.

The exact BFS completion and isomorphism deduplication from the earlier girth-six checker generate all 32 seeds. To see that the initialization is exhaustive, choose any root: girth at least six forces all vertices in its radius-two cubic neighborhood to be distinct. Order the three first branches and each sibling pair arbitrarily; the initial ten-vertex labelled tree is then a possible BFS labeling of every graph in scope. The generator exhausts all degree-three completions in BFS order, rejecting any new edge which would close a cycle of length less than six. Deduplication inserts the complete set of BFS labelings of each emitted seed; it uses exact structural equality, not hash equality alone. The same generator is rerun in each fixed one-seed invocation.

For each seed, initially set one distinct bit for every nine-mark assignment. An actual nine-edge matching on an uncovered representative yields a cube of allowed assignments. Put the subdivided links used by a selected midpoint in the positive mask, and the direct seed links used by a matched edge in the negative mask. An unforced direct link between selected endpoints is potentially present; if adding it would close a cycle, force that link to stay marked. The original witness remains valid for every marking in the cube: all selected midpoint edges and matched direct edges remain present, and the remaining induced edges are a subset of the acyclic endpoint graph made by treating every potentially direct link as present. The forest test in the independent auditor reconstructs this entire supergraph, verifies that the nine actual matched edges persist, and checks the forest condition by a component/edge count. Midpoint labels refer to the fixed corresponding seed links, not to a presumed label in a different marking.

A bit is counted only upon its first clear. Enumeration of all initial fixed-cardinality marks, positive/negative cube membership, exact capacity accounting, strict representative progression and equality of total bits cleared with total bits seeded give full coverage. All 32 seeds and **457,828,800** markings were covered by **629,673** independently audited matching cubes; no exact-search fallback was needed. This packet does not cover girth four or five.

```sh
set -eu
g++ -std=c++20 -O3 -Wall -Wextra -pedantic cubes.cpp -o cubes
g++ -std=c++20 -O3 -Wall -Wextra -pedantic audit-cubes.cpp -o audit-cubes
python3 replay.py 0 32 > fresh-receipts.ndjson
cmp fresh-receipts.ndjson receipts.ndjson
```

The run is disjointly split into 32 one-seed calls with timed and memory-capped workers. Each canonical row includes the SHA-256 of the deterministically regenerated cube witness stream.
