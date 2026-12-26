# Finite certificate implication

[Positive.lean](Positive.lean) proves six results over finite real matrices, ending in the residual-minimizer estimate under the predicate `Certificates`. For each bounded output test the predicate assumes a measured part, a nonnegative measured envelope annihilating the true masses, and a bounded multiplier of that envelope representing the remainder. This is the algebraic step in the one-support proof of the manuscript. It makes no assumption of equal mass. It does not construct the Fourier polynomials, prove the infinite-dimensional estimates or verify optimality.

With a working Mathlib checkout at commit `58f6e1abecd1dd1ec62c854c5c1d0aa266502bcf`, its dependencies and build products, and Lean 4.37.1 on PATH, run from the project root

```sh
bash formal/check.sh /path/to/mathlib4 | diff -u formal/receipt.txt -
```

The [recorded run](receipt.txt) includes the source hash and all six axiom reports. The imports are listed at the top of the source. No unproved declaration is used. The reported axioms are propositional extensionality, classical choice and quotient soundness.
