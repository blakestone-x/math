# Rank 30: complete ordinary order 20

Subdivide any nineteen distinct links of a simple connected cubic seed of ordinary order 20 and girth at least six. The decorated graph has an acyclic matching of size fourteen.

The exhaustive [canonical order-20 BFS census](../rank28-o20-final/README.md) is reproduced by the same deterministic generator. It yields 32 seed graphs. The program visits every $\binom{30}{19}=54,627,300$ marking per seed by exact bitmap coverage, with an explicit matching cube for each successive uncovered case. A cube specifies sufficient positive and negative marking literals so that its fourteen explicit disjoint edges remain a matching; the verifier checks the universal endpoint superforest on all 28 endpoints. Independently the reversed-coordinate auditor reconstructs a fresh exact-weight bitmap and verifies each claimed incremental union size before requiring full coverage. Greedy misses use exact search, not unchecked omissions.

| Canonical seed types | Distinct seed-mark instances | Independently audited matching cubes |
|---:|---:|---:|
| 32 | 1,748,073,600 | 16,165,402 |

The canonical ledger records each seed's primary and reversed-union checks and its explicit witness-stream digest; ledger SHA-256: `69d244eac2f51fcee18a063269a466f10459075314ef969071cd384d81970c7f`.

```sh
set -eu
g++ -O3 -std=c++20 cubes.cpp -o cubes
g++ -O3 -std=c++20 audit-reverse.cpp -o audit-reverse
python3 run_full.py 0 32 fresh-result > fresh.ndjson
cmp full.ndjson fresh.ndjson
```

Use a fresh output directory with space for two transient witness archives. The lower ordinary girths use the prior [rank-30 portable transfers](../rank30-reduction/README.md); a sterile triangle contracts to complete ordinary order 18. Thus ordinary order 20 is entirely covered, leaving higher-girth triangle-free orders 22, 24, 26 and 28 in the unrestricted proof.
