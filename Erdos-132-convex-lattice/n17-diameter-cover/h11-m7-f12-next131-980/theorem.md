# Eleven hull vertices, seven diameters: 131 more forest orbits excluded

**Theorem.** No 17-point Erdős–Pach #132 counterexample with eleven strict hull vertices and seven diameters can belong to the one-tree shard 1 or two-tree shards 4 and 5 of eight in the [batch 977 engine](https://github.com/blakestone-x/math/blob/d0d56558c71c9d4188b964715e212e1f8dad085c/Erdos-132-convex-lattice/n17-diameter-cover/h11-m7-first250-977/theorem.md). The six-spoke and exact strict polygon rank constraints are unchanged. Sharding uses the raw ordered diameter orbit index modulo eight, before the no-three-cover exclusion.

| Scope | Admitted types | Hull d markings | Terminals | Direct exclusions | Complete empty retries |
|---|---:|---:|---:|---:|---:|
| One tree, shard 1 | 25 | 12,225 | 7,225 | 7,167 | 58 |
| Two trees, shard 4 | 48 | 13,756 | 5,247 | 5,238 | 9 |
| Two trees, shard 5 | 58 | 13,920 | 4,592 | 4,578 | 14 |
| Total | 131 | 39,901 | 17,064 | 16,983 | 81 |

The independent unseeded Python diameter and mask census reconciles every shard with the exact JavaScript ordinals. Total direct visits are 54,963,608. Every one of the remaining 81 marking rows was re-run in all ten chambers at the exact larger cutoff: all report completion and zero full labels. No budget flag or numerical failure is a proof of exclusion.

Run python3 verify-all.py for the pure rank engine or python3 verify-all.py --accelerated for the C++17 accelerator. The independent denominator and both raw and retry ledgers are checked. Across all prior disjoint n=17 results, 78 of 250 admitted one-tree orbits and 303 of 420 two-tree orbits are excluded, and 544 of 833 forest orbits overall. Neither of the two remaining sectors is wholly resolved.
