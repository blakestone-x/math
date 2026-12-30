# Lean: uniform polynomial-exponential zero counts

Companion to the [recognizable Hadamard quotient density theorem](../../manuscript.pdf).

- Exact finite pair-difference counting and pigeonhole argument.
- Actual polynomial shift/difference identities, including the selected root's degree drop and all other roots' preserved leading degrees.
- `uniform_zero_bound`: for arbitrary characteristic-zero field, roots with pairwise distinct positive powers, a nonzero finite polynomial-exponential sum of order at most D, and any length-N interval containing K selected zeros, if M ≥ 1 and N ≥ M^(2^D), then KM ≤ 4DN.
- Uniform zero-density conclusion independent of the coefficients and interval, and exponential-polynomial independence.

- `HadamardMulti.multivariate_zero_bound` and `multivariate_zero_density`: actual filtered finite boxes for arbitrary-dimensional recursive polynomial-exponential coefficient tensors, with uniform bound zeros*M ≤ 4(r*d)t N^t under N ≥ M^(2^(r*d)), and a coefficient-independent density cutoff.

The padding/reindexing of general finite root expansions into the tensor model and the deep Subspace Theorem / Lang–Weil sieve remain prose.

## Reproduce

Lean 4.30.0-rc1 (714601b), Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2 and built dependencies.

```sh
LEAN_BIN=/path/to/lean MATHLIB_ROOT=/path/to/mathlib bash build.sh
```
