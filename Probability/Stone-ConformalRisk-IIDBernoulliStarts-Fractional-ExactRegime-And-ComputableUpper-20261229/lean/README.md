# Lean proof of the low-fractional conformal-risk regime and the three-path transition core

Exact pinned build: Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a, Mathlib and dependencies pinned in build-product.sh. The author and an independent fresh replay each compiled all 19 proof modules and the standalone importer. 121 theorem declarations, 242 axiom reports: 238 using only propext, Classical.choice, Quot.sound and 4 using only propext, Quot.sound. No warnings, errors, admissions or new axioms. Independent replay log is provided (temporary path redacted).

What is actually formalized:
- Right-continuous bounded decreasing LossPath and attainment of the infimum threshold. Actual deterministic subset deficit inequality for every finite subset K≥3, ties allowed and normalized 0<d<1.
- Finite iid law, exact pair averaging, Bernoulli flag/active-count expectation and explicit low-regime upper bound. Actual general probability-space iid product law with projection measure-preserving lemma, pair and subset integrability hypotheses stated explicitly.
- Two-layer actual separated distinct clocks, exact Bernoulli flag integral, and explicit uniform iid product clock attainment (first/second clocks in separated windows, atomless across independent paths).
- N=3 exact one-late 0/1/2-departure patterns and polynomial derivative/strict improvement of the baseline when p>d; exact 21/16 example and low-regime condition.

Limits: this does not formalize general stochastic-process measurability automatically, smooth approximation, the integrated continuous p>d five-window perturbation law, or all-threshold finite algebraic optimization. The actual formal inequalities, exact uniform attainment and finite pattern/derivative pieces are stronger than a scalar formula check; claims beyond them remain the prose theorem. No external peer review.

To reproduce, obtain the pinned compiled dependencies listed in build-product.sh, set CLONECHAIN_DEPS to their directory and LEAN_BIN to the pinned Lean executable, then run ./build-product.sh. The script copies the exact sources into a fresh temporary object directory and compiles a separate CheckProduct.lean importer. No unpublished dependencies or machine-specific source paths are required.
