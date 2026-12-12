# At hull fifteen, six diameter pairs on eight endpoints have maximum degree at most three

**Theorem.** If a nineteen-point counterexample to [Erdős–Pach #132](https://www.erdosproblems.com/latex/132) has fifteen strict hull vertices, exactly six diameter pairs, and exactly eight diameter-active sites, the diameter graph has maximum degree at most three.

[Batch 1113](../n19-h15-m6-low-complete-1113/theorem.md) excludes fewer than eight diameter endpoints in the six-edge case. Of the 1,851 eight-endpoint types, 81 have maximum degree four, 986 have degree three and 784 have degree two. The full necessary graph census contains no type with degree above four in the eight-endpoint class; this is verified by enumeration rather than assumed by the solver. This packet excludes all 81 degree-four types. The other 1,770 remain outside the claim.

The counterexample's second-largest distance d occurs at least twenty times. Use the smaller of the [signed-ear bound](../n19-nine-h14-h15-m3-refined-contact2-1088/theorem.md) and eight from the [degree-two bound](../second-distance-local-degree2-1030/README.md) at the four nonextreme sites. The independent Python and JavaScript mask enumerations agree on 226,596 candidates across the 81 types. Grouped propagation uses 19,456 visits, leaving 54 residual rows, or 33 distinct terminal masks. No terminal requires a C9 exclusion. Every terminal closes all ten rank chambers in 826 visits total, with no retries or final cutoffs.

Run `python3 audit.py . --recount` to verify scope, counts, and receipts and `python3 verify-stream.py` for the exact replay. Receipt columns match the [batch 1113 companion](../n19-h15-m5-complete-1113/theorem.md) packet.

## Shape of the remaining forests

All eight-endpoint types are forests of two components. Indeed any diameter cycle must be odd (disjoint diameter edges cross), and any diameter edge disjoint from its vertex set would have to cross every cycle edge, alternating the cycle vertices across its supporting line, which is impossible. With six edges a cycle can therefore have at most six active vertices including its attachments. A six-edge forest on eight active vertices has exactly two components.

In the following table, Pk is a path on k vertices; Y lists the edge lengths of the arms from its unique branch vertex. The double-star is the tree on six vertices with adjacent degree-three centers and four leaves. These exact type counts are reproduced by `python3 shapes.py`; they classify the necessary cyclic-order types, not actual geometric realizations.

| Degree | Two component shapes | Types |
|---|---|---:|
| 2 | P2 + P6 | 237 |
| 2 | P3 + P5 | 324 |
| 2 | P4 + P4 | 223 |
| 3 | P2 + Y(1,1,3) | 186 |
| 3 | P2 + Y(1,2,2) | 179 |
| 3 | P2 + double-star | 93 |
| 3 | P3 + Y(1,1,2) | 372 |
| 3 | P4 + Y(1,1,1) | 130 |
| 3 | Y(1,1,1) + Y(1,1,1) | 26 |
| 4 (excluded) | P2 + Y(1,1,1,2) | 65 |
| 4 (excluded) | P3 + Y(1,1,1,1) | 16 |
