# Fixed-parameter recovery of small hypergraph cuts from parity certificates

The [deterministic parity-certificate result](https://github.com/blakestone-x/math/tree/9c2b7c6b8f46437869f0faf803a02c3f88e63f4b/Theoretical-Computer-Science/ChakrabartyLiao-HypergraphCUT-AllBoundedRanks-DeterministicNearLinearSmallCutQueries-20261230) is strengthened from polynomial postprocessing for fixed parameters to genuine FPT computation in rank plus threshold, with no extra CUT queries.

The key is to form a clique support graph. Every true small cut uses only a parameter-bounded number of its edges. Connected-side normalization produces an inclusion-minimal graph cut; treewidth reduction identifies candidate subdivision vertices, and contracting noncandidate edges gives a bounded-treewidth quotient. Each parity penalty remains clique-local after mod-two multiplicity reduction.

This yields deterministic O(4^r r(k+1)n log(2n)) CUT queries and FPT(r+k) total computation for exact global and terminal minimum cuts of value at most k in arbitrary bounded-rank integer-weight hypergraphs.

[Manuscript](manuscript.pdf) · [TeX](manuscript.tex) · [Verification](VERIFICATION.md)
