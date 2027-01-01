# Exact deterministic synchronization and rational decoding for spanning H-colorable subgraph counts

Companion to the [fixed-target complexity trichotomy manuscript](https://github.com/blakestone-x/math/tree/54100607430aa932cdb6ac13b464444e9eabce5f), parent immutable commit 54100607430aa932cdb6ac13b464444e9eabce5f.

This kernel formalization proves two central finite mechanisms in the paper and the exact projected assignment bijection:

- **`HAnchor.synchronized_automorphism`**: for any finite simple target graph J with every endomorphism injective, an actual coloring of a retained anchor graph R on J×I satisfying the precise q-subset mixing and D-neighbor conditions of §4 has all groups monochromatic, and their colors define a bijective graph automorphism, preserving and reflecting adjacency. The explicit cardinality hypotheses are |J|(q−1)<|I| and |J|(q−1)<D. The proof derives dominant classes by pigeonhole, excludes every alternate color using the core condition, and proves all alternate classes too small to satisfy minimum retained degree. It makes no vertex-transitivity/projectivity assumption.
- **`HProjected.exact_projected_count`**: for any finite variable type J and arbitrary predicate P of Boolean assignments (including existential completion), projected satisfying assignments are in explicit bijection with feasible sets of exactly |J| forced literals. This is the exact count identity (17), not a statement about numbers of existential witnesses.
- **`HRadix.top_unique`, `tail_recovery`, `radix_injective`**: for any coprime integers A,B with B positive, the literal signed coefficient polynomial numerator in (23) is injective on fixed-length coefficient lists satisfying 2|c_i|<B. Each leading digit is uniquely recovered by its modular residue, and subtracting it and dividing by B gives precisely the tail numerator.
- **`HRadix.triangular_injective`**: the exact signed binomial transform (18) is invertible as an injection on the finite coefficient interval 0,…,M; diagonal entries are literally one.
- **`HRadix.unique_rounding`**: an integer within 1/4 of the scaled exact rational answer is the unique nearest integer, proving the decoding precision step.

The probability amplification/independence estimates, pp interpretation theorem, selector and clause gadget construction, complexity-class reductions, and polynomial-time bounds remain prose. No formal proof of the entire counting trichotomy or NP/SPP equivalence is claimed.

## Reproduce

Lean 4.30.0-rc1 and Mathlib commit a090f46da78e9af11fee348cd7ee47bf8dd219d2 with built dependencies:
```sh
MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean ./build.sh
```
Four separate modules, 23 source reports and 23 matching fresh-import reports, standard axioms only.
