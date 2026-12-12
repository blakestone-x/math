# The fifteen-hull branch at nineteen points is excluded

**Theorem (computer-assisted).** Any set of nineteen distinct planar points with exactly fifteen strict convex-hull vertices determines two different positive distances that each occur on at most nineteen unordered pairs.

[Batch 1203](../n19-h15-m8-complete-1203/theorem.md) proves that a counterexample in this branch would have a seven-edge diameter forest. [Batch 1224](../n19-h15-m7-ten-complete-1224/theorem.md) excludes all cases with at most ten active endpoints. This packet covers the entire remainder: 3,269 types on eleven endpoints, 664 on twelve, 49 on thirteen, and one on fourteen, for 3,983 dihedral types. Seven edges cannot have fifteen endpoints.

The separately enumerated mask census gives 7,892,249 masks, with nonempty masks in every type. Simultaneous spoke caps remove 600,857 masks. Grouped propagation uses 1,427,936 visits, leaving 66,445 rows and 53,866 distinct terminal masks within types. Of these, 664 admit exact disjoint-nine-cycle certificates; the other 53,202 close by the ten-chamber terminal search in 2,838,768 visits. No retries or unresolved cutoffs remain. Each of the six exact shards ended with every assigned type closed.

Run `python3 audit.py . --recount` for the independent JavaScript/Python census and receipt reconciliation, `python3 filter-receipt.py analytic.txt` for the analytic caps, and `python3 verify-filtered.py` for a full fresh exact search (or select subsets with `--indices`). The compressed masks and ledgers verify their uncompressed SHA-256. The methods and prerequisites are the same as in batches 1203 and 1224. Three representative types were also freshly replayed, including a disjoint-nine-cycle and a direct terminal branch.

This completes exactly the fifteen-hull branch of the 19-point problem. It does not assert the unrestricted 19-point case or the all-sizes conjecture.
