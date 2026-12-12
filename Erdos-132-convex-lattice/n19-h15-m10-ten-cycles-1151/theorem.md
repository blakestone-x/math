# Ten diameter pairs force a forest at hull fifteen

**Theorem.** If a 19-point counterexample to [Erdős–Pach #132](https://www.erdosproblems.com/latex/132) has fifteen strict hull vertices and exactly ten diameter pairs, its diameter graph is a forest supported on at least eleven vertices.

The diameter edges form a convex thrackle. By the [classical classification](../antipodal-shape-census-1146/theorem.md), a cyclic alternative is an odd cycle with leaves, with the same number of edges and nonisolated vertices. Thus that alternative has exactly ten endpoints. This packet excludes all 732 such types satisfying the necessary hull-step and forced-pair conditions. A remaining forest with ten edges needs at least eleven endpoints.

The contact and off-hull degree bounds give 5,906 raw masks, including 181 zero-mask types. The simultaneous spoke cap removes 23 masks. Grouped rank propagation in 12,992 visits leaves 3,910 residual rows, representing 1,975 distinct terminal masks within types. All ten chambers for every terminal close in 132,152 visits, without separate C9 exclusions, retries or cutoffs.

Run `python3 audit.py . --recount` for independent census and mask counts, `python3 filter-receipt.py analytic.txt` for cap accounting, and `python3 verify-filtered.py` for the full proof replay. Forests on eleven or more endpoints are outside this packet.
