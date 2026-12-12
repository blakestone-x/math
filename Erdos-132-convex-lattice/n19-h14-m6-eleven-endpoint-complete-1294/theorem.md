# Six diameter pairs at hull fourteen: the eleven-endpoint sector

**Computer-assisted theorem.** A nineteen-point counterexample to Erdős–Pach #132 with fourteen strict hull vertices and exactly six diameter pairs cannot have exactly eleven distinct diameter endpoints. This is the single endpoint-count sector in which one vertex has diameter degree two and ten other vertices have degree one.

Use the geometric necessities and rank-chamber tests of [1186](../n19-h14-m6-six-endpoint-complete-1186/theorem.md), [1205](../n19-h14-m6-seven-active-1205/theorem.md) and [1248](../n19-h14-m6-eight-and-twelve-endpoint-1248/theorem.md). Eleven endpoints means a two-edge path and four disjoint diameter pairs. Select those and only those types from the full 9,409-type dihedral census; both the Python and independent JavaScript enumeration select the same 146 orbits. The proof driver regenerates the possible second-distance masks per type and checks every raw count and spoke cap against the JS census, aligning the types by canonical diameter-edge keys.

The census contains 1,143,205 raw masks. Simultaneous spoke caps remove 48,744; the remaining 1,094,461 require 1,217,560 grouped visits yielding 230,768 rows. Deduplication within each type leaves 136,504 terminal masks. None was removed by a disjoint-nine-cycle certificate. Every terminal closes across all ten rank chambers at the first 2,000-node-per-chamber budget, with 14,071,427 solver visits altogether, no retries and no final cutoffs. Thus no candidate geometric configuration survives. Other endpoint counts are not addressed here.

**Evidence.** The complete single-execution receipt is run0936.txt, with one block per type; coverage.txt records cap eliminations, rank counts and terminal accounting by canonical Python index. The checker independently regenerates the diameter types and verifies all 146 unique blocks against the census, including raw minus filtered equals retained and exact expected fresh cumulative checkpoint endpoints 512, 1024, … plus the final possibly partial chunk. All 331 required checkpoints occur, in order and inside their own type blocks. The two independently rerun cases, 7183 and 7220, exercise both filtering and live terminal search over 1,061 raw masks and 32 terminal inputs. No previous terminal cache is required by the packet.

**Reproduce.** Use Python 3.10+ with assertions and Node. From this directory:
```sh
python3 -B replay.py
python3 -B replay.py --full
```
The default regenerates masks.json, verifies the entire original receipt, and re-solves the selected two cases in an empty temporary directory. The second command instead repeats the full 146-type search from scratch. Either accepts the twelve-endpoint source directory from [immutable batch 1248](https://github.com/blakestone-x/math/tree/fa9b57e3e88cff34b3a37fc1ea7b91e65951ec22/Erdos-132-convex-lattice/n19-h14-m6-eight-and-twelve-endpoint-1248/twelve) as a positional argument. The dependency hashes are pinned; only the new endpoint selector, expected census size and report label differ. All solver files and geometric tests are unchanged.
