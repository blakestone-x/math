# Fathom proof batch 1112: fixed-step permutation asymptotics

The proof gives a full expansion of the forbidden-step count distribution for every fixed pair of position and value gaps. It works for both directed and absolute steps and is uniform on compact sets of generating-function arguments.

- [A110128](https://oeis.org/A110128): proves all ten listed inverse-power coefficients without assuming the conjectured recurrence, and computes two more. This is not a proof of the [Left to Solve order-24 recurrence](https://lefttosolve.com/p/oeis-a110128).
- [A189281](https://oeis.org/A189281): proves that every directed asymptotic correction polynomial has integer coefficients, not just the ten displayed avoidance coefficients. The published recurrence has [a separate formal proof](https://itsdavis.com/solved-conjectures/results/kauers-koutschan-recurrence/).
- The positive and negative step counts have a joint all-orders expansion, converge to independent Poisson(1) variables, and have covariance −2/n+O(n⁻²).

[Main proof and replay](../A110128/step-avoidance-asymptotics-1112/theorem.md) · [Joint distribution and exact covariance](../A110128/step-avoidance-asymptotics-1112/signs.md)

The leading equal-step absolute asymptotic is due to Tauraso. The longer displayed coefficients are credited to Kotešovec and the operator behind them to Kauers. Padhi's general holonomicity theorem predates this batch.
