# Lean 4 actual one-subdivision geometry and polynomial integer grid

Fresh independently replayed pinned build of the actual construction: 45 distinct theorem checks, 90 axiom reports across module and importer, only standard axioms, no warnings/errors or sorryAx/new axioms observed. The formal code verifies exact incidences for the subdivision of an arbitrary finite simple graph on Fin n, strict supporting linear functionals for each actual drawing vertex and midpoint, all noncoincidence and injectivity conditions, and explicit polynomial-size integer coordinates. The elementary terminology implication from strict exposure to convex-hull vertex and trivial n≤1 cases remain prose. No planarity claim. See AXIOMS.txt for actual declarations.

Reproduce with Lean 4.30.0-rc1 and compiled dependency packages at exact commit pins in build.sh. Set PARABOLIC_SUBDIVISION_DEPS to the package directory and LEAN_BIN to the Lean executable, run bash build.sh.
