# Lean 4: exact finite-index heat Gramian Rayleigh lower bound

Independent pinned local replay on 27 December 2026: actual proof module and fresh standalone importer EXIT 0. All 17 distinct named declarations depend only on standard Lean axioms. No warnings, sorry or added axiom. This is not a public clean-checkout CI run.

The formal theorem true_finite_index_lower proves the actual sorted finite Hermitian Gramian eigenvalue bound under the subspace support and energy premises, using exact finite matrix heat integrals, Jensen/Cauchy, Parseval, and the finite submodule dimension argument. The infinite-dimensional PDE, measurable Weyl coefficient and all-index PDE statement remain mathematical prose.

Run LEAN_BIN=lean HEAT_GRAMIAN_FINITE_DEPS=/path/to/pinned/packages bash build.sh to reproduce the fresh pinned build.
