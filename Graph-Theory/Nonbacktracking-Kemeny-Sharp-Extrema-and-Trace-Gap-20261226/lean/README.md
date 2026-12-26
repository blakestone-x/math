# Lean scope and replay

Checked with Lean 4.19.0, commit 6caaee842e94, and mathlib4 v4.19.0 at `c44e0c8ee63ca166450922a373c7409c5d26b00b`. [Replay output](replay.txt) lists the axioms used by the 17 reported results. Only standard Lean axioms occur. No new axioms or proof placeholders are used.

* [Rows.lean](Rows.lean) uses only Std. It formalizes the cross-edge count for an arbitrary nonempty sequence of rows under the overlap premise, the two unbounded integer budgets for the half-flow and all four strict comparisons for its large-cycle interpolation. The units in `cost` are thousandths and `1989/11000 = 2/11 − 1/1000`.
* [Mass.lean](Mass.lean) proves the moment inequality for an arbitrary finite list of nonnegative real numbers, the mass bound, the cubic maximum and the transfer inequality with the center penalty. It also checks the edge equation, the supporting line at degree five and the exact four-clique parallel-flow minimum. The parameter `a` in `mass` is the reciprocal sum of normalized square roots. In `transfer` the graph estimate is an explicit hypothesis.
* [Variance.lean](Variance.lean) proves the through-vertex dissipation inequality in one ordering, a local leverage implication, the subdivided-link estimate, the parallel-link margin and the identity used to charge expected tree degrees. Apply `through` again in the reverse ordering for the absolute value.

The graph constructions, the shortest-cycle premises, electrical equivalence, conditioning on a target, assembly of the blocks, stability, tree summations, spectral argument and full extremal theorems are proved in the manuscript only. The files here verify component lemmas.

## Reproduce

Use Lean and Lake 4.19.0, for example via elan. Prepare an external checkout of [mathlib4](https://github.com/leanprover-community/mathlib4) with its pinned dependencies. The following commands start from this directory.

```bash
here="$PWD"
export MATHLIB_DIR="$(mktemp -d)/mathlib4"
git clone --depth 1 --branch v4.19.0 https://github.com/leanprover-community/mathlib4.git "$MATHLIB_DIR"
cd "$MATHLIB_DIR"
lake build Mathlib.Data.Real.Basic Mathlib.Tactic.Linarith Mathlib.Tactic.Positivity \
  Mathlib.Tactic.Ring Mathlib.Tactic.NormNum Mathlib.Tactic.FieldSimp
cd "$here"
bash replay.sh
```

For the discrete part alone run `lean Rows.lean` with the pinned toolchain. The full [replay script](replay.sh) runs all three files against the external checkout. It rejects a mismatched mathlib revision, compiler failures, warnings or a reported placeholder axiom.
