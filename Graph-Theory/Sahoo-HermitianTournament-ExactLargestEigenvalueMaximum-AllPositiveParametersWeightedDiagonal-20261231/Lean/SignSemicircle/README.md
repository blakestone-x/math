# Sign-folding of complex vectors into a strict semicircle

This module proves the precise quantitative finite sign-maximization lemma. Let x_i be any finite family of complex numbers. Choose signs ε_i in {−1,+1} maximizing the squared norm of S=Σ ε_i x_i. Then for every i,

```
Re(conj(S) · ε_i x_i) ≥ |x_i|².
```

The proof flips exactly one sign and expands the squared norm inequality. It follows that a nonzero separating axis and signs exist that put every nonzero signed point strictly in a common open half-plane through the origin. The all-zero family is handled separately. In Lean the signs are represented with Bool and `pick` is the actual signed complex point. The maximum is an actual maximum over the finite family of all functions to Bool, not an axiom or an optimization hypothesis.

The statements are `SignSemicircle.max_sign_projection` and `SignSemicircle.exists_signed_open_semicircle`. This formalizes only the complex sign-folding mechanism: no tournament spectral or matrix-rank theorem is asserted by this file.

Pinned Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2, Lean 4.30.0-rc1. Replay source and separately imported declarations with:

```bash
MATHLIB_ROOT=/path/to/pinned/built/mathlib LEAN_BIN=/path/to/lean bash build.sh
```

## Whole weighted variational reduction

The second module, `TournamentFold.lean`, formalizes the paper's entire sign-folding reduction to transitive tournaments (Section 2). In the actual weighted variational formula, the diagonal and square norm terms use the original complex vector, the real term uses its weighted sum, and the orientation term sums the signed imaginary cross products over each unordered pair. The theorem `SignSemicircle.tournament_variational_reduction` applies on every finite linearly ordered label set and accepts arbitrary real vertex weights and diagonal potentials, nonnegative real edge parameters a,b, an arbitrary original orientation, and an arbitrary vector.

It constructs a folded vector preserving each squared coordinate norm and an explicit strict total transitive ordering such that the original variational Rayleigh value is no greater than the new one. The order is given by the slopes of the rotated complex coordinates, using the positive real parts proved by sign folding; ties and zero coordinates are handled by the original label order. The proof uses exact complex algebra rather than selecting branches of argument functions. The ordered orientation realizes the absolute-imaginary envelope term by term.

Thus the formal result contains both the quantitative separating lemma and the entire reduction from arbitrary orientation to a transitive order. It does not assert formalization of the subsequent transitive weighted eigenvalue recurrence, monotone implicit root, or equality characterization.
