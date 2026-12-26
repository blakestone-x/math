# Formal scope · 26 December 2026

[Factor.lean](Factor.lean) checks five finite results for complex-valued data. They cover feasibility of the product equation given an interpolator, cancellation for a fitted map, reconstruction of the test pairing, a row norm inequality and the quantitative localized estimate given the required pointwise bounds. The inputs include the measured identities, vanishing, decomposition and row conclusions used by those statements. There is no machine proof of the Fourier construction, existence of the program's witness with those bounds, bit complexity, merging or lower bounds.

The [receipt](receipt.txt) gives the Lean 4.37.1 version, the Mathlib commit and source hash. Imports are at the top of the source. The script checks all five axiom reports for exactly propositional extensionality, classical choice and quotient soundness, with no unfinished proofs.

With a built Mathlib checkout at `58f6e1abecd1dd1ec62c854c5c1d0aa266502bcf` run from Algorithms

```sh
bash formal/check.sh /path/to/mathlib4 | diff -u formal/receipt.txt -
```
