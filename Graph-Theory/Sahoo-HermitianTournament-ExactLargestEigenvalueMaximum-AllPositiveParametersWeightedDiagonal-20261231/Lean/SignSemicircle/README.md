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
