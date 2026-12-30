# Verification

## Analytic review

The finite-block theorem and its three proof steps were independently reconstructed by two nonauthor reviewers. Both returned full analytic PASS after checking the exact source and immutable earlier acyclic-support theorem.

| Component | Review outcome |
|---|---|
| Feasibility characterization | Both reviewers verified that **both** pointwise finite graphic-rank constraints and a fractional endpoint allocation are necessary and jointly sufficient. Neither condition alone is claimed sufficient. Checked finite-component mass transport, weak-star compactness and separation, and null saturation. |
| Tight finite connected subsystems | Both verified finite graphic base-polytope integrality, Borel finite decomposition, independent root law preserving local loads, exact midpoint of edge marginals, submodular tight-subset substitution, and simultaneous disjoint edits. |
| Finite-block path exchange | Both verified residual graph acyclicity, unique-port mass transport, distinct edited edges, zero-length cases, finite block slack, measurable conflicts including entire affected blocks, and rank additivity over blocks. |
| Conclusion and scope | Both verified the extreme-base-face argument, exposure by an indicator-derived bounded witness, source hyperfinite forest and essential-spanning-forest characterization, and absence of an unrestricted Question 1.4 claim. |

Editorial clarifications requested by reviewers (feasibility conjunction and the explicit adjective “hyperfinite” for essential spanning forests) appear in the final manuscript.

## Source and overlap

- Primary source arXiv:2406.08945v3: Theorem 1.2, Question 1.4, edge-measure normalization and graphing rank.
- arXiv:2608.16464v1 explicitly records the general question as still open, not solved by the density of independent/base measures.
- Direct canonical earlier acyclic-support theorem dated December 23, immutable revision 49cabd42f5919cec98aabc7a503cedc858983603, was inspected; its orientation and path-port exchange arguments are expressly credited. The new result is restricted to finite fractional blocks and is not a separate resolution of the earlier source.
- Targeted recent and older source searches found no exact equivalent finite-cyclic-block extremality theorem; external priority remains provisional.

## Build

`pdflatex -interaction=nonstopmode -halt-on-error manuscript.tex` twice: completed, six pages, no warnings or overfull/underfull boxes on final pass. The build checks typesetting, not the proof.

- SHA-256 manuscript.tex: `dfae43aa96e999e9b5617ee3e9a5be2a8fa21a9d84163848fd97d3c5d877cc20`
- SHA-256 built manuscript.pdf: `c5dce5f81b1f323626c21f9fdaa6021628eaccd7b5f0771594fb969a3c9bddbb`

No numerical test or formal Lean compilation is asserted. No external peer-reviewed acceptance is claimed.

