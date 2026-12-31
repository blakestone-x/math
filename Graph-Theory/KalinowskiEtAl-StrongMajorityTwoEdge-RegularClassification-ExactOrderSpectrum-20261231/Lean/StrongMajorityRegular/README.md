# Strong-majority edge-coloring of regular graphs: formal proof

The module gives a finite graph formalization of the regular graph structural classification associated with Kalinowski–Kamyczura–Pilśniak–Woźniak, arXiv:2605.23828v1, §3. It uses arbitrary finite vertex types and an explicit, symmetric, loopless Boolean adjacency relation, with finset neighborhoods. Reachability and connectedness are defined by inductive edge walks.

## Checked results

* `StrongMajority` literally counts the plus and minus edges adjacent to an edge, each excluding that edge from both endpoint counts. For a regular graph these counts must both be at most d−1. `majority_iff_balance` proves the equivalent endpoint-score equation s(u)+s(v)=2σ(uv) for every sign-symmetric edge.
* `normalized_balanced` obtains a vertex of maximal score d after possible global reversal; `chain_val_injective`, `chain_neighbor`, `all_scores_chain` establish the score chain (-1)^i(d−2i), stopping at i=d if d is even or floor(d/2) if odd. Connectedness propagates the chain.
* `regular_majority_iff`: on every nonempty finite connected d-regular graph, existence of a strong-majority two-sign assignment is equivalent to existence of an equitable level map. Allowed edges join consecutive levels, with same-level edges permitted only at the odd terminal layer. Each vertex in layer i has exactly i backward neighbors; every level is nonempty. The converse constructs the edge sign from the lower endpoint layer.
* `forward_count`, `terminal_count`: the remaining d−i neighbors go forward, or lie in the odd terminal layer. `layer_cross_count` counts crossing edges both ways, and `layer_binomial` proves |P_i|=choose(d,i)|P_0|. `order_formula` proves |V|=2^d|P_0| for even d, and |V|=2^(d−1)|P_0| for odd d. `order_divisibility` gives the corresponding order obstruction for every strong-majority assignment.
* `cubic_majority_iff_code`: on nonempty finite connected cubic graphs, strong-majority two-edge-colorability is equivalent to an independent set meeting each outside vertex's neighborhood exactly once. `K4_majority` gives the actual complete four-vertex graph counterexample to a parity restriction on original vertex degrees.

The hypercube/folded-hypercube and connected covering constructions realizing every allowed graph order are in the paper, not in this module. Neither complexity classification nor any external perfect-code hardness theorem is formalized here.

## Reproduce

Use Lean 4.30.0-rc1 (commit 714601ba) and built Mathlib commit a090f46da78e9af11fee348cd7ee47bf8dd219d2, including its pinned dependencies. Run `MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean ./build.sh`. The builder compiles the module in a fresh temporary directory, runs the independent import-only `CheckStrongMajorityRegular.lean`, compares all 53 axiom reports byte-for-byte and rejects warnings, errors and nonstandard axioms. No admissions or native_decide. Author source compile exited 0 with exactly 53 reports (only propext, Classical.choice, Quot.sound or subsets); independent source/import check is performed by the builder.
