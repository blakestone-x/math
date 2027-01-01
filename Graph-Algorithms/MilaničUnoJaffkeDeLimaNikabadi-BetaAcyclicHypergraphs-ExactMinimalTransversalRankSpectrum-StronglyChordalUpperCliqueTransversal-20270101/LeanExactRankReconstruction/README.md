# Exact minimal-transversal rank reconstruction

Source: **Exact minimal-transversal rank spectra on beta-acyclic hypergraphs: upper clique transversals of strongly chordal graphs**, Milanič–Uno / Jaffke–de Lima–Nikabadi research packet, January 1, 2027 ([immutable primary manuscript](https://github.com/blakestone-x/math/blob/3b51349f2bed19361c1a5ce0100692600dcc9a0f/Graph-Algorithms/Milani%C4%8DUnoJaffkeDeLimaNikabadi-BetaAcyclicHypergraphs-ExactMinimalTransversalRankSpectrum-StronglyChordalUpperCliqueTransversal-20270101/paper.pdf)).

This package formalizes the actual combinatorial and polynomial reconstruction mechanism of Theorem 1:
- finite hypergraphs with genuine finite-set transversals and inclusion-minimality; literal sigma-type multiplicity twins, one selected representative per vertex, equivalence of a minimal twin transversal with an original minimal transversal and dependent representative choices; exact enumeration `twin_count` for arbitrary multiplicities (even zero);
- `Beta` defined by exclusion of literal long induced alternating incidence cycles; the twin and trace operations preserve that condition;
- exact `rankPoly` degree, evaluation by twin count and coefficient by rank cardinality; exact rational Lagrange reconstruction from n+1 count samples;
- trace minimal-family restriction and marked two-variable polynomial evaluation/restricted-size coefficient; nested Lagrange reconstruction from (n+1)^2 count samples; exact prescribed-inclusion/exclusion count including impossible-size case;
- actual finite witness fold maintaining feasible completions, and exact maximum-size witness certified by the recovered rank polynomial degree.

The imported classical BCK polynomial-time counting theorem, structural Farber and leaf-power results, bit-time bound and complexity classification remain in the manuscript; this package does not formalize them or claim a machine-verified time bound. It verifies all newly used finite mathematical identities and the constructive witness rule, with no additional axioms.

Pinned Lean 4.30.0-rc1, Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Set MATHLIB_ROOT and LEAN_BIN; build checks source manifest, compiles nine modules independently with a clean output path and compares 79 source axiom reports with 79 separate fresh-import reports.
