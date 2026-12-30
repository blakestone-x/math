# Weight-independent CUT queries for structurally small weighted hypergraph cuts

The earlier [deterministic parity certificates](https://github.com/blakestone-x/math/tree/9c2b7c6b8f46437869f0faf803a02c3f88e63f4b/Theoretical-Computer-Science/ChakrabartyLiao-HypergraphCUT-AllBoundedRanks-DeterministicNearLinearSmallCutQueries-20261230) and [fixed-parameter recovery](https://github.com/blakestone-x/math/tree/9d7eb5d52919038c9ccd5f8ac9fac6886ea6591e/Theoretical-Computer-Science/ChakrabartyLiao-HypergraphCUT-FPTRecovery-PositiveParityCertificates-TreewidthReduction-20261230) are strengthened to arbitrary exact nonnegative rational weights.

Let q bound the number of violated positive canonical parity terms. Deterministic O(2^r r(q+1)n log(2n)) CUT queries and FPT(r+q) total computation suffice to optimize exact true cut weight under this count constraint, for either global or terminal cuts. No lower weight normalization is needed.

In particular, if some unrestricted weighted optimum crosses at most k distinct positive-weight original hyperedges, q=2^{r−2}k captures it. The algorithm then recovers an actual optimum in FPT(r+k) computation with query count independent of weight ratios or magnitudes. For ordinary weighted graphs, the parity-count constraint is exactly a bound on the number of distinct positive edges crossed.

[Manuscript](manuscript.pdf) · [TeX](manuscript.tex) · [Verification](VERIFICATION.md)
