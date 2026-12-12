# Five diameter pairs at hull fourteen require exactly nine endpoints

**Theorem.** If a 19-point counterexample to [Erdős–Pach #132](https://www.erdosproblems.com/latex/132) has fourteen strict hull vertices and exactly five diameter pairs, its diameter graph has exactly nine endpoints. In particular it consists of one two-edge path and three disjoint single edges.

[Batch 1133](../n19-h14-m5-eight-paths-complete-1133/theorem.md) proves at least nine endpoints. Five edges have at most ten endpoints, and all five edges are disjoint at ten endpoints. The necessary diameter filters give 47 dihedral matching types there. This packet excludes each. At nine endpoints the positive degree sum is ten, so exactly one endpoint has degree two and every other endpoint has degree one. The stated graph follows; nine-endpoint shapes are not excluded.

The [baseline contact and second-distance bounds](../n19-h14-m5-eight-paths-complete-1133/theorem.md) leave 3,021,103 masks, of which the simultaneous spoke cap cuts 414,581. Grouped propagation takes 3,368,970 visits. The 574,157 residual rows become 327,714 distinct terminal masks within types. The disjoint C9 obstruction handles 1,024. All ten chambers for the other 326,690 close, with 37,747,952 initial visits, and 173,391 visits across 15 retried masks. No cutoff remains.

Run `python3 audit.py . --recount` for independent mask counts and exact receipt coverage, `python3 filter-receipt.py analytic.txt` for cap accounting, and `python3 verify-filtered.py` for full proof replay. Use `--indices` with comma-separated type IDs to shard the replay. Old grouped-only traces at the final two IDs were ignored in favor of complete same-attempt grouped and terminal receipts.
