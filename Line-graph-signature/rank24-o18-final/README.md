# Rank 24: the full ordinary-order-18 high-girth packet

The [rank-24 reduction](../rank24-reduction/README.md) leaves only ordinary order 18 with girth at least six and decorated girth at least seven. This packet covers the stronger domain: **all** ordinary-girth-at-least-six order-18 seeds, with any fourteen of their twenty-seven edges subdivided once.

The [completed order-18 census](../rank22-o18-complete/README.md) is deterministic and exhaustive. Its order and representative IDs are retained. An ordinary-girth-at-least-six seed at this order cannot have a two-edge cut by the short-shore count. Nor can a nontrivial three-edge cut have a smaller shore: it would have at most nine vertices, and the three-terminal version of the edge-root count requires at least eleven (the tiny three- or five-vertex cases already have a shorter cycle). Thus restricting the census to the surviving connectivity class loses no high-girth cases. Recreating the complete census and filtering on the girth field gives seed IDs 450 through 454, on the pinned catalogue below.

For each seed initialize each of its $\binom{27}{14}=20,058,300$ mark masks. The builder finds an eleven-edge matching on the first uncovered mask and assigns it a cube of sufficient positive and negative literals. Every midpoint used by the matching forces a positive mark on its seed link and represents the same symbolic endpoint across that cube. Every directly matched ordinary link forces a negative mark. The induced supergraph on the 22 selected endpoints includes every possible remaining direct adjacency and every possible adjacency to a selected midpoint. A forest in this supergraph gives a forest in every completion of the cube.

The independent verifier reconstructs and checks the matching and universal endpoint forest on every cube. It also initializes a separate exact-weight coverage bitmap with reversed link coordinates, uses the literal cubes to clear it independently and checks every newly cleared count. It requires the initiating mask to have been previously uncovered, and requires the full domain to be cleared. A source hash or an aggregate count alone is not used as a proof of coverage. Each of the five exact seed scopes is disjoint.

| ID | Exact fourteen-mark masks | Independently audited cubes |
|---:|---:|---:|
| 450 | 20,058,300 | 113,337 |
| 451 | 20,058,300 | 114,268 |
| 452 | 20,058,300 | 113,596 |
| 453 | 20,058,300 | 114,118 |
| 454 | 20,058,300 | 113,622 |
| **Total** | **100,291,500** | **568,941** |

All verifier and auditor receipts reproduced byte-for-byte on a fresh run, with zero fallback. Compile and replay with assertions enabled:

```sh
set -eu
g++ -O3 -std=c++20 ../rank22-o18-complete/census.cpp -o census
./census | awk '$1=="SEED" && $3>=6' > fresh-seeds.txt
cmp high-seeds.txt fresh-seeds.txt
python3 -B pilot/run_o18_high_pilot.py "$PWD/high-seeds.txt" "$PWD/fresh-pilot"
cmp pilot/aggregate.txt fresh-pilot/aggregate.txt
python3 -B continuation/run_o18_high_other.py "$PWD/high-seeds.txt" "$PWD/fresh-pilot/aggregate.txt" "$PWD/fresh-continuation"
cmp continuation/aggregate.txt fresh-continuation/aggregate.txt
```

The seed catalogue SHA-256 is `3992909842a771309c3c43a35357a6f05eeb684cc4f8cedfa199ede688826ea0`, pilot receipt `b1d6a64eceefa5dbaf98713e701d9e591963eecbbe2a0ca90b1eb3be3f2436cf`, and continuation receipt `6835546b20f3fcd1c55d515864b4eb4511ee44b2185880728f2921e0b900969b`.
