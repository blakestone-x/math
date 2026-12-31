# Lean: exact sharp linear-size tensor bridge construction for ordered greedy independent sets

Exact parent [sharp linear exponent paper](https://github.com/blakestone-x/math/blob/e076058ea68d9f20eb5a1f8b9cd8a87d99a14e24/Theoretical-Computer-Science/GuptaHuangImpagliazzoWooYe-FactoredLFMIS-SharpLinearExponentLowerBound-ValidatedTensorBridges-20261231/paper.md), 30509 bytes, Git blob `86ed17e511b82d0e75c68945980b76cb554a7797`, SHA-256 `d5fcc53f99a8b2e4cfe405ef6d2a89b950eafe6b64767c514d04e2e7e8f6532f`.

## Exact formal result

`Sharp.Tensor.actual_factored_greedy_simulation` (Tensor/Greedy.lean) constructs the greedy selection on the actual finite ambient graph whose edge relation is that of an honest binary union of 140 pure tensor products with 2d+1 factors each. It also constructs the logical ordered candidate selection and proves equality of all distinguished candidate decisions, for arbitrary four directional incompatibility relations and any radix b≥2 and positive block length d. The formal formula has exactly 140(2d+1) leaf occurrences. No shared subexpression is counted for free.

The ambient vertex set is the full product of ordered digit-coordinate alphabets and the ordered role alphabet, including all malformed tuples. The factor relations are literal coordinate-local predicates and a role predicate, not an abstract graph promised to have a factorization. The term index and both finite alphabets are explicitly defined, and their cardinalities are proved.

### Core validation and logical simulation (185 declarations)

* Sharp/Sentinel: sentinel encoding/decoding and actual flattened lexicographic order.
* Sharp/Validation and ValidatorGreedy: five-bit categories, simultaneous local scan; unique coherent successor, all validation edges decrease every stage even for incoherent tuples, exact NOR rule, terminal inversion and even scan parity.
* Sharp/Radix, Direction, Indexed and ConcreteScan: exact six-state indexed classifier for all four directions, rank-based equality/increment/decrement with no overflow, literal tagged row/column scan, and `exact_concrete_validator` for the actual invalid-proposal bit.
* Sharp/Bridge, Order, Positions and ConcreteBridge: exact typed original/bridge graphs, actual partial predecessor function, query/validator/candidate orders, proof that all invalid queries are blocked, and complete logical greedy equivalence. All classifier and ordering hypotheses discharged in `full_grid_bridge_equivalence`. The previous typed-only verification is incorporated unchanged.
* Sharp/Size: concrete local alphabet and term-index counting.

### Ambient tensor realization and actual greedy existence (106 new declarations)

* Tensor/Alphabet: full product vertices, finite structured local phase alphabet including primary and bounded validator controls, actual encode/decode and inverse reconstruction of every meaningful vertex.
* Tensor/Terms: literal 140-family tensor relations with per-coordinate tests and role relation. Scan/candidate/query/blocking terms match the source individually.
* Tensor/Realization: `ambient_realizes` proves every ambient edge has two meaningful endpoints and the corresponding typed edge; `typed_realizes` proves the converse; `ambient_edge_exact` gives exact iff on embedded vertices; `malformed_isolated` proves every nondecoding vertex is isolated.
* Tensor/Order: `ambient_order_exact` proves preservation of actual lexicographic order on meaningful vertices under globally disjoint role numbering. `restrict_ambient_greedy` and `ambient_grid_simulation` transfer the actual ambient greedy decisions.
* Tensor/Cardinality: explicit finite equivalences establish exactly 140 terms, b²[1+6(m+2)] local digit labels, 9k+4 role labels (k in this count is the number of state-symbol labels), and the full ambient product cardinality.
* Tensor/Formula: enumerates every term into an actual binary union expression of pure tensor terms. `fullFormula_exact` and `fullFormula_count` prove exact graph semantics and leaf occurrence count.
* Tensor/Greedy: strict transitive finite ambient order is well-founded; an actual well-founded-recursive greedy selection exists; `actual_factored_greedy_simulation` combines the complete graph representation and logical recurrence.
* Tensor/Numbering: local sentinel/phase labels and role codes are injective; `ambient_total` proves the ambient lexicographic order is strict total. Consequently the full graph can be processed in the source's actual local-label order.

The final Turing-machine computation-history correctness theorem from Gupta et al., polynomial-time generation of adjacency arrays, and the deterministic time-hierarchy transfer of the sharp n^{o(k)} lower bound remain manuscript prose. The kernel result is the underlying complete finite graph construction, graph representation, ordering, leaf count and exact greedy simulation, not a formal proof of the complexity hierarchy itself.

## Reproduce

The six LFMIS/ modules (56 declarations) are byte-identical dependencies of the [balanced formula result](https://github.com/blakestone-x/math/blob/45e285eb55bf9bcaddcb9441533a49fd7303ec9d/Theoretical-Computer-Science/GuptaHuangImpagliazzoWooYe-FactoredLFMIS-NearlyLinearExponentLowerBound-20261231/paper.md). The twelve Sharp/ modules are unchanged from the earlier typed-core replay (185 declarations). Eight Tensor/ modules provide 106 additional declarations. No copied parent manuscripts.

Lean 4.30.0-rc1; Mathlib commit a090f46da78e9af11fee348cd7ee47bf8dd219d2 with imported dependencies built. Set MATHLIB_ROOT and LEAN_BIN and run ./build.sh. Fresh compilation, source checksums, identical source/fresh-import reports on all 347 named declarations, and rejection of warnings and nonstandard axioms. No overlay.
