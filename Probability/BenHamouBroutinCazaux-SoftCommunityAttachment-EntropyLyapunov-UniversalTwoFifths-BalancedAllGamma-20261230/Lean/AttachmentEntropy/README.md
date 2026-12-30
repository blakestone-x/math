# Soft-choice attachment: entropy and exponent threshold

This Lean development establishes the deterministic mathematical core: exact negative-square log-affinity gradient identity, entropy convexity and derivatives, ratio dynamics, the finite weighted entropy derivative, summation by parts and retained strict dissipation, stationary-clock and balanced-affinity identities. It includes the analytic monotonicity of the scalar power product for 0≤γ≤2/5, and decreasing power increments for 0<γ<1.

The infinite-tail uniform limit, compactness of the interpolated stochastic recursion, and almost-sure convergence conclusions of the parent manuscript remain prose.

## Reproduction

Use Lean 4.30.0-rc1 and matching built Mathlib. Set LEAN_PATH to Mathlib and its package build-library paths and run:

```sh
B=$(mktemp -d)
export LEAN_PATH="$B:$LEAN_PATH"
lean -j1 -o "$B/AttachmentEntropy.olean" AttachmentEntropy.lean
lean -j1 CheckAttachmentEntropy.lean
```

Each call reports 40 declarations with standard axioms only; complete logs included.
