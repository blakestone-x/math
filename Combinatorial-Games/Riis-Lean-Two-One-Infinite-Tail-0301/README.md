# Complete actual two-one infinite-tail mean ordering
Pinned Lean 4.19.0 commit 6caaee842e94, Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b. All four modules actually compile EXIT0 with standard axioms only. Every actual equal-length p=1/16 pair with exactly two ones and n≥260 follows strict mean order, so no strict triangle in this entire range. It is the complete infinite-tail two-one theorem of the prior mathematical proof, not the finite n<260 cases or full Q2.
Dependencies: earlier verified Riis modules including low-count mean formula, actual rank gates, stronger Sparse module, low-count tail gate, actual catalog module. Use exact original module names from prior packages. In pinned environment `export LEAN_PATH=.:$(lake env printenv LEAN_PATH)`, build:
```sh
lean -o RiisSparseUnscaledFormal.olean RiisSparseUnscaledFormal.lean
lean -o RiisTwoOneProfileFormal.olean RiisTwoOneProfileFormal.lean
lean -o RiisTwoOnePairFormal.olean RiisTwoOnePairFormal.lean
lean -o RiisTwoOneTailFormal.olean RiisTwoOneTailFormal.lean
```
Exact sparse gap, genuine lengthwise profile, signed L1, largest cross-type cancellation, and actual order/no-cycle are all proved. No source numerical bounds or profile hypotheses remain in the final actual two-one theorem.

