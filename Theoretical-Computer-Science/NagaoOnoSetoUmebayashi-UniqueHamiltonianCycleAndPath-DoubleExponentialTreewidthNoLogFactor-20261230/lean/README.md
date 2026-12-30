# Kernel-checked clipped-multiplicity rank compression

This supplementary Lean package formalizes the finite mathematical core of the Nagao–Ono–Seto–Umebayashi PAU-HC manuscript. It deliberately does not claim full Hamiltonian-cycle dynamic-programming verification.

## What is proved

* `span_basis_tokens`: for an arbitrary finite set of distinct tokens carrying vectors over an arbitrary field in a finite-dimensional module, a spanning subset of tokens of cardinal at most the module dimension exists. Duplicate vectors are allowed because the tokens, not the vectors, form the finite set.
* `clipped_basis_layers`: for every natural clipping level `q`, there is a retained subset of at most `q * finrank` tokens preserving `min q` of the number of nonzero responses to **every** linear functional. The inductive proof removes a spanning subset, restricts the remaining pool, and proves the simultaneous query identity. This includes the manuscript's two-basis lemma and its arbitrary-level extension.
* `stableEquiv`, `stable_count`, `cut_dot`, `cut_connected`: given two arbitrary relations on a finite endpoint set with a specified anchor vertex, the actual binary cut rows have F2 dot product 1 exactly when their union is connected, with connectivity defined by equivalence closure (the usual undirected path-component relation). Stable cuts are explicitly equivalent to Boolean label assignments on non-anchor quotient classes. The parity proof applies in particular to two perfect matchings; no matching property is needed.
* `anchor_card`, `all_connectivity_clipped`: the number of anchor-fixed cuts is exactly 2^(|S|-1); for every finite token family carrying endpoint relations, a subset of at most q·2^(|S|-1) preserves all clipped counts of connected unions with arbitrary query relations. For q=2 this is the source's nonempty endpoint degree-class bound.
* `compatibility_compression`: if each outside query is either incompatible with every token or agrees with the connected-union test for a query relation, one common retained subset preserves every clipped count. The manuscript's reduction of actual Hamiltonian completion to these two cases is a separate prose step.
* `join_completion_replace`: for finite families of distinct edge sets on disjoint carriers A and B, replacing both families with ones preserving their clipped completion counts against all outside edge sets preserves the joined family's actual completion counts. This counts edge sets rather than derivations: the map (X,Y)↦X∪Y on disjoint carriers is injective, and the proof uses this to transfer the product-count identity to literal union sets. The target completion predicate is arbitrary.
* `edge_status_replace`: the single-edge introduction case, with any fixed allowed-use family on {e}; includes free, required and forbidden status. `valid_filter_preserves` gives the general valid-parent filter step when every full completion implies local validity.

These statements are checked over arbitrary finite input types, not enumerated instances. Extraction of actual path-endpoint matchings from Hamiltonian restrictions, structural signature transitions and DP minimum-cost/backpointer and machine/time-complexity theorems remain prose. The finite compression proof is an existence proof using Mathlib's linear-independence extension; it does not implement Gaussian elimination. The source manuscript explains the algorithm and the classical cut-factorization attribution.

## Reproduction

Use Lean 4.30.0-rc1 commit `714601baf118066cbf3f282361339c6d06665b2a` and Mathlib commit `a090f46da78e9af11fee348cd7ee47bf8dd219d2`, with Mathlib's pinned dependencies and prepared compiled cache (ordinary Lake setup). Run:

```bash
LEAN_BIN=/path/to/lean MATHLIB_ROOT=/path/to/pinned/mathlib bash build.sh
```

If dependencies are stored outside Mathlib's default .lake/packages directory, set MATHLIB_DEPS. The script validates pins and tracked source cleanliness, compiles into a fresh directory, executes a standalone import check, and requires all 28 source axiom reports to match 28 importer reports exactly. Only propext, Classical.choice and Quot.sound or subsets are allowed. The script has no public CI claim; a fresh local replay is the verification procedure.

Independent portable-wrapper local replay passed: 28 declarations and 56 matching standard-or-fewer source/importer axiom reports. [Receipt](portable-replay-receipt.txt).
