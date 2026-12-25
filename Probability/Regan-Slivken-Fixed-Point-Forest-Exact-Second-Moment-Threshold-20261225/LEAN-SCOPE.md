# Lean-checked finite structural component

The exact indexed-subset symmetrization, distinguished-coordinate inclusion formula, and finite path coefficient majorant are checked in official Lean 4.19.0. The last theorem applies for all finite depth n and all coordinate state lists, with p^n times the original recursion bounded by the scaled symmetric recursion. The Poisson factorial moment reduction, scalar analytic ODE, reverse radius and critical endpoint probabilistic argument are **not** formally checked.

Reproduce with Std only:
```sh
lean --version
lean -o SubsetSymmetry.olean SubsetSymmetry.lean
printf 'import SubsetSymmetry\n#print axioms FixedPointForest.original_path_majorant\n#print axioms FixedPointForest.scaled_inclusion_law\n' | LEAN_PATH="$PWD" lean --stdin
```
Expected axioms propext and Quot.sound only; no sorryAx. See [source](SubsetSymmetry.lean) and [receipt](LEAN-RECEIPT.md).
