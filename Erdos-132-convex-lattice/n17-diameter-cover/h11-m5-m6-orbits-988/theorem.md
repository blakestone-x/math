# Eleven hull vertices: three additional exact shards

Under the existing 17-point reductions for Erdős–Pach #132, the following disjoint shards have no realizable rank word. Here m is the number of diameter pairs, f counts nontrivial diameter trees, and J is the residue of the canonical generator's raw orbit index modulo K. These shards do not settle either full diameter multiplicity.

| m | f | K | J | Diameter types | Hull second-distance masks | Direct candidate rows | Complete first-pass exclusions | Complete retries | Retry visits |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|5|4|4|2|7|15,236|2,869|2,863|6|169,406|
|5|4|4|3|6|11,030|646|646|0|0|
|6|2|8|4|16|9,646|1,356|1,355|1|39,148|

The [eleven-hull rank and six-spoke rules](../h11-seven-diameters-complete-986/theorem.md) apply parametrically: the graph is a forest, the no-three-cover reduction holds, and at least eighteen second-largest-distance pairs must occur. A conservative cap on how many of those pairs can involve a nonextreme site yields the exact independent marking denominator. The pure and accelerated recurrence engines are unchanged from batch 986 and receive only the diameter count, component sector, and disjoint shard parameters. Both use integer arithmetic. All seven retry rows terminate with zero rank words, so no Gram exclusion or uncompleted cap is counted here.

From a checkout of the branch, run `python3 audit-census.py 5 4` and `python3 audit-census.py 6 8` for the independent input crosswalk. Run `python3 verify.py` for hash and ledger checks, or `python3 verify.py --replay` to rebuild the native helper and repeat the three exact rank shards and their seven retries (C++17, Node.js, and Python 3). The sibling directory containing the 986 engines is part of this branch, and its exact files are pinned by SHA-256 in the receipt.
