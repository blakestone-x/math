# Five diameter pairs require seven active endpoints at fifteen hull vertices

**Theorem.** If a nineteen-point counterexample to [Erdős–Pach #132](https://www.erdosproblems.com/latex/132) has fifteen strict extreme vertices and exactly five diameter pairs, at least seven hull vertices must be endpoints of those pairs.

This extends [batch 1098](../n19-h15-m4-one-type-left-1097/completion-1098.md), which already eliminated every smaller diameter multiplicity at this hull size. The larger endpoint counts at multiplicity five, larger diameter multiplicities, and the full nineteen-point case are not claimed closed.

## Complete finite scope

The crossing and nine-rank cap rules used in [1097](../n19-h15-m4-one-type-left-1097/theorem.md) are necessary regardless of the diameter multiplicity. With five edges, independently generated Python and JavaScript censuses agree on the complete set of 2,416 dihedral graph types. Their active-endpoint counts are:

| Endpoints | 5 | 6 | 7 | 8 | 9 | 10 |
|---|---:|---:|---:|---:|---:|---:|
| Types | 1 | 105 | 664 | 1,064 | 509 | 73 |

There is no type with fewer than five endpoints. Exactly the first two columns are excluded here, without requiring the diameter graph to be a forest or imposing any extra degree restriction.

## Necessary masks and exact exclusions

A nineteen-point counterexample has exactly nine positive distances and at least twenty occurrences of its second-largest distance. For each selected graph, the [signed-ear triangle-or-cap bound](../n19-nine-h14-h15-m3-refined-contact2-1088/theorem.md) and the [two-neighbor cap](../second-distance-local-degree2-1030/README.md) give a necessary bound on the number of off-hull second-distance pairs. There are four nonextreme sites, so we use the smaller of the signed-ear bound and eight. All necessary complete hull masks, including nonmaximal ones, are generated; independent counts agree on 732,225 masks.

Disjoint chunks of at most 20,000 masks run through all ten inherited rank chambers. In 291,392 grouped visits, the engine produced 10,835 residual rows, deduplicating by graph to 7,197 terminal masks. For 13 masks the solver certifies a 9-cycle of second-largest distances outside a diameter cover. The five diameter edges always admit a cover with at most five vertices; at least fourteen sites therefore remain after cover removal. The nine-cycle is impossible by the inherited [twelve-site cap](../diameter-c9-global-sharp-1064/theorem.md). The other 7,184 masks close all 71,840 terminal chambers in 385,246 visits with zero retries or final cutoffs.

Run `python3 scope.py` for the independent full graph census and exact receipt checks, then `python3 verify.py` for the full proof (Python 3 and Node.js). The two saved run receipts divide exactly at 45,000 raw masks per type (104 below, two at or above). This is an exact computational proof, not a Lean formalization.
