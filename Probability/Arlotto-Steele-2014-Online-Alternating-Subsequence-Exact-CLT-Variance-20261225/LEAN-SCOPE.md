# Formal analytic components — Lean 4.19.0 and pinned Mathlib

The exact real-variable Poisson equation, stationary rate integral, covariance correction integral, and its optimal closed-form evaluation are kernel-checked using the actual pinned Mathlib checkout. The theorem covers the valid threshold interval 0<a≤1/2. Markov chain construction, reversibility, martingale variance identity, and source finite-horizon transfer are independently reviewed prose mathematics, **not** mechanically checked. See [scope and reproducibility receipt](LEAN-RECEIPT.md) and [exact source](ArlottoSteele.lean).

Use the pinned lakefile and manifest, then select only needed Mathlib cache modules listed in the receipt. Build and import the stated module. Expected standard axioms only (propext, Classical.choice, Quot.sound), no sorryAx.
