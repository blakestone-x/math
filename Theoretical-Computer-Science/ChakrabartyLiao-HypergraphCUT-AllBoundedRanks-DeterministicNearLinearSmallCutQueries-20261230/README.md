# Deterministic near-linear small-cut queries for bounded-rank hypergraphs

The cut-oracle identification barrier for odd hyperedges does not prevent exact low-cut certificates. This paper extends the near-linear small-cut query order of [Chakrabarty–Liao, ESA 2026 Article 150](https://doi.org/10.4230/LIPIcs.ESA.2026.150) beyond even and linear hypergraphs.

For every rank bound r and integer threshold k, the deterministic algorithm uses O(4^r r(k+1)n log(2n)) CUT queries and returns at most (2^{r−1}k+1)n positive parity constraints. Their sum exactly preserves every cut of value at most k, simultaneously. Fixed-rank, fixed-threshold global and terminal minimum cuts can be recovered in polynomial time without more queries.

The mechanism combines positive parity expansion, exact sign-preserving mixed differences, Vandermonde parity-check masks, and amortized dual-space basis peeling. It avoids odd-edge recovery entirely. The resulting certificate is a sparse parity-cost representation, not a conventional sparse subhypergraph.

[Read the manuscript](manuscript.pdf) · [TeX source](manuscript.tex) · [Verification](VERIFICATION.md)
