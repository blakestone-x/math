# Lean 4: actual opposite-pivot affine commutator obstruction

Two fresh pinned builds: 12 local theorems, 24 axiom reports (proof module and standalone importer), each exactly `[propext, Classical.choice, Quot.sound]`. No warnings, sorry, admit or additional axioms.

Formalizes the mathematical core of the minimum-degree proof over an arbitrary field: finite-dimensional space, arbitrary codimension subspace H, two coordinate-linear maps, common opposite echelon pivots; triangular bilinear matrices with fixed nonzero diagonal across every affine dual extension yield an actual nonzero functional value on an element of I. The literal final theorem `LimPivots.algebra_commutator_obstruction` specializes to non-unital algebra multiplication and obtains x,y∈H with xy−yx∈I and f₀(xy−yx)≠0. See [source](LimOppositePivots.lean) and [root proof replay](verification.log).

**Scope:** Halasi’s classical monomial-induction theorem, Lim’s pattern algebra triangular submatrix verification, and the group-character/degree consequences remain in the independently audited [prose manuscript](../manuscript.pdf). This is a full formalization of the novel linear-algebraic bridge, not a formalization of the entire representation-theoretic conjecture.

Reproduction: supply the exact Lean binary and pinned Mathlib/dependency builds named in `build.sh` via `LEAN_BIN` and `LIMPIVOT_DEPS`, then `bash build.sh`. It creates a fresh object directory and a standalone importer. Root replay SHA256 `b036442784f402f7f70a9091b2f99ff98ace19e380785d03df117da16ec8c0b0`.
