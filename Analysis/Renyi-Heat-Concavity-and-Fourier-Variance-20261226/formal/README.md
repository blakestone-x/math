# Lean supporting lemmas

The file `Variance.lean` uses Lean 4.37.1 with `Std` and no mathlib. Run `sh replay.sh` in this directory. The recorded run in `receipt.txt` reports only `propext`, `Classical.choice` and `Quot.sound` for the ordered-ring lemmas. The arithmetic inequality in `exact_radial` needs no axioms.

- `trace_bound` derives the explicit trace estimate on the ratio from Cauchy and the trace-free square. The scalar parameter r stands for the square root of dimension.
- `localized` proves the step from the localized integral inequalities to the bound J ≤ 20 V^(3/4) for 0 < V ≤ 1 in an arbitrary linearly ordered commutative ring in Lean's Grind hierarchy. Here v stands for the positive fourth root of V, h for the square root of U, i for the square root of I and k for the square root of J. Its Bochner premise uses π < 22/7.
- `scale_small` and `scale_large` give J³ ≤ 40000 n V³ in their respective ranges. The dimension n is a scalar satisfying n ≥ 1. The small-variance lemma takes 4 ≤ n J and the bound from `localized`. The large-variance lemma takes the fourth moment and Cauchy bounds.
- `exact_radial` checks the final integer comparison in the n=94 example of `verify.py`. After the gamma reflection and recurrence, the ratio Γ(53/4)Γ(47/4)/Γ(25/2)² is √2 times P/Q with P=∏(4i+1)∏(4i+3), Q=2²⁴∏(2i+1)² and product lengths 13, 11 and 12 respectively. The desired comparison is 9542 √2 P < 10000 Q.

These are conditional algebraic steps and exact finite arithmetic. The heat-flow identities, trace-free square construction, analytic inequalities, gamma-function reduction, asymptotic limits and link to real functions on Euclidean space are in the written proof. There is no claim that Lean verifies the full theorems.
