# Pre-assignment for unique Hamiltonian cycles and paths

This manuscript answers the inner-logarithm running-time question of Nagao–Ono–Seto–Umebayashi (arXiv:2612.18364v1, §5): all three clue models have exact optimization time `2^{2^{O(w)}} n^{O(1)}`. The two-basis clipped multiplicity argument is compatible with the common pre-assignment dynamic program; a fixed number of surviving cycles is also supported. A companion transfers the source's designated-edge hardness to unique Hamiltonian paths and obtains the same parameterized upper bound. This original upper-bound manuscript alone does not claim ETH tightness. The independently audited companion below establishes the matching conditional lower bound.

See `manuscript.pdf` or `manuscript.tex`. Run `python verify.py` for an exact finite diagnostic of the rank compression, not a substitute for the proof. See `VERIFICATION.md` for scope and checks.


**[ETH-tight lower bound](ETHTightLowerBound/README.md).** Under ETH none of the three cycle models admits 2^{2^{o(w)}} poly(n), even cubic bipartite graphs with supplied logarithmic-width path decompositions. Exact source-derived path transfer yields same lower. Together with this upper theorem, both source §5 treewidth-dependence questions are answered, with matching exponent order under ETH. No planar lower or Lean complexity claim.


**[Line-graph source question](LineGraphsExactClueTransfer/README.md).** Classical triangle expansion preserves all-model exact clue optima for positive survivor counts. Sigma2P-complete even planar cubic line graphs of bipartite subdivisions; ETH-tight bound transfers to cubic line graphs (not planar ETH). Classical cycle bijection and graph construction credited.


**[PAU finite rank-compression and compatibility component in Lean](lean/README.md).** Arbitrary-level clipped distinct-token row bases, exact F2 cut parity connectivity, literal disjoint edge-set join and filter. 28 declarations, 56 matching source/importer reports, root portable local build EXIT0. Hamiltonian contraction premise, full structural compiler and complexity remain prose; not full PAU theorem formalization.


**[Induced grid-graph source question](InducedGridGraphsExactMixedClueTransfer/README.md).** All three PAU-HC models Σ₂ᴾ-complete on finite induced square-lattice graphs. Exact mixed source clue cost maps to either pure polarity in target via repaired IPS clusters and unique tentacles. Classical ordinary grid HC and parsimonious reductions credited. Positive surviving counts only; no solid/rectangular/degree-three or grid ETH lower claimed.
