# Rank 26: the full ordinary-order-18 high-girth packet

The [rank-26 reduction](../rank26-reduction/README.md) leaves an ordinary-order-18 high-girth case. This packet covers the stronger domain: **all** ordinary-girth-at-least-six order-18 seeds, with any sixteen of their twenty-seven edges subdivided once.

The [completed order-18 census](../rank22-o18-complete/README.md) is deterministic and exhaustive. Its order and representative IDs are retained. An ordinary-girth-at-least-six seed at this order cannot have a two-edge cut by the short-shore count. Nor can a nontrivial three-edge cut have a smaller shore: it would have at most nine vertices, and the three-terminal version of the edge-root count requires at least eleven (the tiny three- or five-vertex cases already have a shorter cycle). Thus restricting the census to the surviving connectivity class loses no high-girth cases. Recreating the complete census and filtering on the girth field gives seed IDs 450 through 454, on the pinned catalogue below.

For each seed initialize each of its $\binom{27}{16}=13,037,895$ mark masks. The builder finds a twelve-edge matching on the first uncovered mask and assigns it a cube of sufficient positive and negative literals. Every midpoint used by the matching forces a positive mark on its seed link and represents the same symbolic endpoint across that cube. Every directly matched ordinary link forces a negative mark. The induced supergraph on the 24 selected endpoints includes every possible remaining direct adjacency and every possible adjacency to a selected midpoint. A forest in this supergraph gives a forest in every completion of the cube.

The independent verifier reconstructs and checks the matching and universal endpoint forest on every cube. It also initializes a separate exact-weight coverage bitmap with reversed link coordinates, uses the literal cubes to clear it independently and checks every newly cleared count. It requires the initiating mask to have been previously uncovered, and requires the full domain to be cleared. A source hash or an aggregate count alone is not used as a proof of coverage. Each of the five exact seed scopes is disjoint.

| ID | Exact sixteen-mark masks | Independently audited cubes |
|---:|---:|---:|
| 450 | 13,037,895 | 120,190 |
| 451 | 13,037,895 | 120,655 |
| 452 | 13,037,895 | 120,461 |
| 453 | 13,037,895 | 120,230 |
| 454 | 13,037,895 | 119,806 |
| **Total** | **65,189,475** | **601,342** |

All verifier and auditor receipts reproduced byte-for-byte on a fresh run, with zero fallback. Compile and replay with assertions enabled:

```sh
set -eu
g++ -O3 -std=c++20 ../rank22-o18-complete/census.cpp -o census
./census | awk '$1=="SEED" && $3>=6' > fresh-seeds.txt
cmp high-seeds.txt fresh-seeds.txt
python3 -B pilot/run_rank26_o18_high_pilot.py "$PWD/high-seeds.txt" "$PWD/fresh-pilot"
cmp pilot/aggregate.txt fresh-pilot/aggregate.txt
python3 -B continuation/run_rank26_o18_high_other.py "$PWD/high-seeds.txt" "$PWD/fresh-pilot/aggregate.txt" "$PWD/fresh-continuation"
cmp continuation/aggregate.txt fresh-continuation/aggregate.txt
```

The seed catalogue SHA-256 is `3992909842a771309c3c43a35357a6f05eeb684cc4f8cedfa199ede688826ea0`, pilot receipt `1422d39f3cb55ee098c70298c9a48b3d0f6ac0a7e2fb6f010861cc6c332c7409`, and continuation receipt `b399d9f5a15532e55dc022b321c58c33c2b51c506f99375f44d57cf0891ec546`.

Lower ordinary girths follow from the [portable rank-26 transfers](../rank26-reduction/README.md); a sterile triangle contracts to full [ordinary order 16](../rank26-o16/README.md). This completes all ordinary order 18 in the rank-26 reduction.
