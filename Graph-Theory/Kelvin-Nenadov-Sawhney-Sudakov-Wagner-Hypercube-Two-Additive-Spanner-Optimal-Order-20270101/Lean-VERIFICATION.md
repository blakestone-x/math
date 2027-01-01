# Lean-verified components of the sparse additive-spanner construction

The standalone files [SpannerLines.lean](SpannerLines.lean) and [SpannerFault.lean](SpannerFault.lean) compile with **Lean v4.37.1**, commit 6be762c4573d467cf3159beda61a8e74cc269a36, using only `import Lean` (no Mathlib). The actual author invocation, two nonauthor independent reruns, and coordinator rerun each exited zero for both files. All eleven named declarations report only the standard foundational axioms `propext`, `Classical.choice`, and `Quot.sound`; no admitted proofs or declared additional axioms. See [recorded transcript](verification.log).

### Exact statement scope

- `interval_const`, `nonconsecutive_disjoint`, `consecutive_intersection`, `no_three_lines`: coordinate-line geometry along an itinerary of nontrivial distinct coordinate changes. In particular, no point belongs to more than two such lines, establishing the local degree-two block-direction ingredient.
- `choose_majority_clones`: selects a nodup sublist of exactly f+1 all in the same Boolean class from at least 2f+1 distinct candidates.
- `interval_start_boundary`, `interval_boundary_unique`, `equal_cyclic_intervals_start`, `cyclic_interval_iff_offset`, `cyclic_control_prefix_injective`, `cyclic_control_interior_disjoint`: finite cyclic intervals and their boundary uniqueness, including unequal nonempty proper prefix lengths with distinct last coordinates.

The full bit-vector-to-graph embedding, all control/data intersections, syndrome coverage, global edges, asymptotics and disjoint-path construction remain analytic proofs. This is not a machine-checked end-to-end spanner theorem.

### Reproduce

In an isolated directory, place the two Lean files and [verify.sh](verify.sh). Download the [official Linux x86-64 release](https://github.com/leanprover/lean4/releases/download/v4.37.1/lean-4.37.1-linux.tar.zst) to this directory, verify its SHA-256 `dd354d8f12414de3ca9c53290c70c38f4272bd6d6c9b659da24fd3438873bea1` (matches the official release metadata), extract with `tar --use-compress-program=unzstd -xf lean-4.37.1-linux.tar.zst`, and run `bash verify.sh`. No network is needed for compilation after extraction. The release itself is not committed. Source hashes and transcript are retained.
