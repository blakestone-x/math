# Lean: exact dual-deficit clipping and Fisher parity-chain core

Companion to the [matching gap compression manuscript](../../manuscript.pdf).

- Exact finite integer-multiplicity nonnegative coefficient gap window, ceiling recovery, and zero-gap preservation.
- Multiplicative rounding error and accepted-guess bound, geometric guesses and simultaneous coordinatewise gap-Pareto guarantees.
- Literal finite-set matching odd-cut and matroid complementary-rank cost and baseline identities and bounded per-edge cost.
- Actual Fisher triangle unique Boolean completion, chain link recurrence, and exact parity condition for external incidence flags.

The matching/matroid LP dual extraction, algorithmic complexity, Pfaffian/determinant interpolation, and planar graph embedding remain prose.

## Reproduce

Lean 4.30.0-rc1 (714601b), Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2 and built dependencies.

```sh
LEAN_BIN=/path/to/lean MATHLIB_ROOT=/path/to/mathlib bash build.sh
```
