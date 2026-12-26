# Exact finite annihilating-arrow parity and density identities in Lean

The exact source module and standalone importer independently compiled in fresh objects (Lean 4.30.0-rc1 and pinned Mathlib). The theorems formalize forward annihilating particle mod-2 arrow updates, reverse voter marks and pathwise parity duality for arbitrary deterministic finite directed histories; independent inhomogeneous Bernoulli initial parity and density; actual interval endpoint updates on a finite nearest-neighbor line; the finite-line density identity; half-filled survival; and arbitrary finite weighted mixtures of histories. Only standard axioms are used, no sorry or admit. Infinite-lattice stochastic clocks, local-limit asymptotics and full reversible-disorder theorem remain in prose, not formalized here.

[Actual proof](ParityArrow.lean) · [Check](Check.lean) · [Build](build.sh) · [Root replay](root-build.txt) · [Checksums](SHA256SUMS) · [Parent paper](../../Probability/Schutz-Mussawisade-Uniformly-Elliptic-Reversible-Disorder-Factorization-Density-20261226/README.md).

Set PARITY_ARROW_DEPS to pinned compiled dependency packages and LEAN_BIN to Lean 4.30.0-rc1.
