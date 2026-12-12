# Rank 20, ordinary order 22: girth at least six

**Theorem.** Every simple connected cubic seed on 22 ordinary vertices of girth at least six has an acyclic matching of size at least nine after any eight distinct seed edges are subdivided once. Only this girth tier is claimed.

The regenerated exhaustive BFS census reproduces the earlier canonical bytes with exactly 385 types, all of girth six and cyclically four-edge-connected. The generator exhausts simple degree-three completions in BFS order, anchoring each at a possible radius-two labeling of the cubic tree, and rejects edges creating shorter cycles. It deduplicates by exact graph codes for every BFS relabeling.

On each seed the checker covers all 13,884,156 eight-mark masks. Each new cube begins with a nine-edge forest matching on an uncovered representative. It forces its used midpoint links to stay marked, forbids marks on its matched direct links, and fixes any other mark whose removal could create a cycle among selected endpoints. The separate auditor checks that the same matching survives in every admitted mask: it constructs the maximal possible endpoint graph over the cube's completions and verifies its forest property by connected components and edge counts. Unselected new midpoints cannot add edges to that induced graph.

The coverage bitset has one bit per admissible mask with high assignments indexed by an exact colex/combinadic rank. Its exact cardinality, no duplicate clears, and equality of seeded and cleared counts certify the full domain. The first cube subtraction for every seed is additionally checked with literal mask-by-mask comparison. All **5,345,400,060** masks are covered by **2,440,395** independently audited matching cubes; no exact-search fallback was needed.

```sh
set -eu
g++ -std=c++20 -O3 -Wall -Wextra -pedantic census.cpp -o census
./census --dump > census.txt
echo '62f7fe8969c8b2859528f53332b8cfde4ce856fdcb61bd459c5fa08fa093744f  census.txt' | sha256sum -c
g++ -std=c++20 -O3 -Wall -Wextra -pedantic -Werror cubes.cpp -o cubes
g++ -std=c++20 -O3 -Wall -Wextra -pedantic -Werror audit.cpp -o audit
python3 replay.py 4 > fresh.ndjson
cat receipts-part-?.ndjson > expected.ndjson
cmp fresh.ndjson expected.ndjson
```

Each seed is replayed in its own timed, memory-bounded process. The receipts commit the independently audited cube stream of each seed in canonical order.
