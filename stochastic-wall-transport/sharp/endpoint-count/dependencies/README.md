# Endpoint dependency repairs

This directory contains a standalone candidate supplement that makes the two
most delicate endpoint dependencies explicit without changing the main endpoint
theorem proof.

## Contents

- `Endpoint-Dependency-Repairs.tex` — the candidate source.
- `Endpoint-Dependency-Repairs.pdf` — compiled review copy, when present.
- `SHA256SUMS` — hashes of the frozen review artifacts.

## What the candidate changes

1. It splits the old D4 into:
   - **D4a**, the global `eta v` stability estimates used by the improved IMS
     proof; and
   - **D4b**, a proved post-saturation statement for the distinct localized
     profiles `beta v`.
2. It defines the localized projected probability measure `mu_beta`
   explicitly and normalizes by its actual mass.
3. It prints the two-wall convention and the molecular estimate
   `epsilon int beta^2/r <= 2 exp(-A)`.
4. It proves the finite rounded-grid endpoint estimate D5 with the stronger
   bound
   
   `int (|e_h|+e_h^2) <= C(exp(-3d)+exp(-(y_-+d)))`.
5. It gives a direct positive-core argument using the lattice nodes in
   `[x,x+1]`; positivity does not depend on first making the Poisson remainder
   small.

## Status and use

**Internally reviewed supplement, 12 December 2026.** Independent
reconstructions of D4b and D5 passed, followed by a fresh review of the
assembled source and a byte-identical PDF rebuild. External specialist review
and formal verification remain outstanding. The parent theorem keeps its other
explicit inherited dependencies.

The candidate deliberately does not restate or alter the main endpoint theorem.
It also does not reprove the matched-strip replacement, the improved IMS bound,
the half-line spectral gap, or the full-projector rank inequality.

## Review checklist

- Verify the two-wall factor in equation (14): `sqrt(32)` per wall and
  `2 sqrt(32)` in total.
- Verify `2 a_0/H=sqrt(32)` in the projected-mass normalization.
- Confirm equation (13) from the printed support of `beta`.
- Confirm that D4a coefficients are never identified with D4b coefficients.
- Check that `A=o(sqrt L)` is used, not merely `A=o(L)`.
- In D5, integrate each omitted tail before summing; do not multiply the
  pointwise tail bound by the full strip length.
- Check the direct positivity window after integer rounding.

