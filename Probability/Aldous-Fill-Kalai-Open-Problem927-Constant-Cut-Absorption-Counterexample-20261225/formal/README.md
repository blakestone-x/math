# Lean verification of the finite-kernel sharp κ=1 boundary

**Status:** actual checked finite-matrix/tail-sum theorem, and independent + director Lean replays passed. This is a partial formalization of the original Kalai problem, not a Lean proof of the K>1 counterexample.

The exact source defines a strictly downward stochastic transition kernel, finite cut sums, survival recurrence and finite mean as a survival tail sum. The top theorem derives the uniform mean bound e^(2a+4) from the two-state cut-ratio hypothesis κ≤1+a/n (which follows from the original all-cut bound). It checks the sharp endpoint κ≤1 uniform bound e^4. The measure-theoretic stochastic-process realization and polynomially long absorption construction for κ>1 remain prose-verified.

All eight printed theorem axiom reports depend only on propext, Classical.choice, Quot.sound. Lean 4.19.0 and Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b are pinned. Actual independent replays used the pinned local dependency cache, not a verified clean public checkout yet.

- [Exact Lean source](KalaiBoundary.lean)
- [Author receipt](author-receipt.md)
- [Independent actual replay](independent-replay.md)
- [Director actual replay stdout](director-replay.log)

To reproduce from a clean checkout with official Lean/elan installed:

```sh
lake update
lake exe cache get
git -C .lake/packages/mathlib rev-parse HEAD
lake env lean KalaiBoundary.lean
```


## Actual counterexample

The [numeric finite-kernel negative answer](counterexample/README.md) also now passes author and independent Lean source replay; this endpoint page alone does not constitute that proof.
