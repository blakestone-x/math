# Six diameter pairs at hull fourteen require at least eight endpoints

**Theorem (computer-assisted).** Any 19-point counterexample to [Erdos–Pach #132](https://www.erdosproblems.com/132) with fourteen strict convex-hull vertices and exactly six diameter pairs has at least eight diameter-active vertices.

[Batch 1186](../n19-h14-m6-six-endpoint-complete-1186/theorem.md) excludes six or fewer. In the necessary 9,409-type six-edge census on fourteen hull vertices, all 1,041 types on seven active endpoints are excluded here. The independent JavaScript and Python orbit sets match, including a fresh JavaScript count of every type's second-distance masks.

The census yields 2,649,707 raw masks, of which simultaneous spoke caps remove 839,600. Grouped propagation uses 2,843,014 visits and leaves 512,759 rows, yielding 213,797 distinct terminal masks within types. There are 131 exact disjoint-nine-cycle certificates. The ten-chamber forward solver handles the other 213,666 terminals in 42,869,457 first-pass visits; 1,308 retry inputs take 7,081,594 additional visits. No open terminal or cutoff remains.

The census and reductions are as in batches 1184 and 1186. Run `python3 audit.py . --recount` and `python3 filter-receipt.py analytic.txt` for census and cap accounting. Run `python3 verify-filtered.py` for the full exact replay without using any prior cache; `--indices` selects subsets. Two representative uncached cases, including a retry, were also replayed against the receipts independently. Types with eight or more endpoints are not covered.
