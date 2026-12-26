# Actual finite affine crossing and torus distance kernel in Lean

Two independent pinned local builds passed. This verifies actual affine crossing orbit count, lift shift Lipschitz, and normalized finite symmetrized kernel approximation error at most 1/(2n) for admissible finite weights. The 21 distinct axiom reports are standard-only/subsets. Jerrum optimality, stochastic dynamics, balanced lift selection, continuum heat kernel and Fourier limit remain mathematical prose. No public CI verification claimed.

Run `bash build.sh` with pinned Lean/dependency checkouts; set `AFFINE_CIRCLE_DISTANCE_DEPS` if needed.
