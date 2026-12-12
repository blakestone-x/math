# Twelve diameter pairs are impossible at hull fifteen

**Theorem.** A 19-point counterexample to [Erdős–Pach #132](https://www.erdosproblems.com/latex/132) with fifteen strict convex-hull vertices has a diameter graph that is a forest with between seven and eleven edges inclusive.

[Batch 1167](../n19-h15-m13-complete-1167/theorem.md) establishes the same assertion with upper bound twelve. In particular it suffices to exclude twelve-edge forests. These have 13, 14 or 15 endpoints. The diameter bounds retained from the [baseline](../n19-h15-m9-nine-cycles-1149/theorem.md) give respectively 7,640, 6,661 and 1,398 dihedral types in those classes. Independent Python and JavaScript enumerations recover the same canonical types.

The inherited geometric test gives 43,464 raw masks in 3,494 nonzero types. The simultaneous spoke cap removes 483 masks. Grouped propagation takes 77,126 visits and leaves 9,982 rows, representing 5,949 terminal masks within types. All ten chambers for every terminal mask close in 361,258 visits, with no separate C9 exclusions, retries or cutoffs.

Run `python3 audit.py . --recount` to independently recount the masks, `python3 filter-receipt.py analytic.txt` to reconcile the cap ledger, and `python3 verify-filtered.py` to replay the full proof. The independent masks are archived as base64-wrapped gzip; both readers verify the SHA-256 of the uncompressed data. The seven- through eleven-edge forests and the unrestricted 19-point case remain open.
