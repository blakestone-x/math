# Even vs. odd uniformity in hypergraph CUT queries

[Five-page paper (PDF)](manuscript.pdf) · [TeX source](manuscript.tex) · [Verification and prior art](VERIFICATION.md)

For weighted even-uniform hypergraphs, a weight-proportional edge can be sampled exactly using cut queries alone. After a shared singleton-query pass, the expected number of queries is logarithmic in the number of vertices at any fixed even rank. This enables a near-linear cut-only approximation scheme for densest subhypergraph, without an edge-sampling oracle.

For odd uniformity, the picture reverses even for simple hypergraphs. On orders admitting a Steiner system, the minimax probability of finding an actual edge from cut data is exactly 1/(n−r+1). Linear triple systems give growing-cardinality lower bounds, and simple fixed-rank parity-trade constructions give an unrestricted densest-subhypergraph finding lower bound of order n^((r−1)/(2r−1)) at constant success probability.

The paper credits the weighted sampling transfer and mixed-rank barriers of Aksoy–Friedman–Veldt–Young, and Chakrabarty–Liao's parity-trade and even-rank learnability results.

[Lean proof of even-rank exact sampling and odd-rank finite minimax (64 declarations)](Lean/UniformCut/README.md).
