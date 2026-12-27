# Lean 4: exact one-dimensional road-surface Rayleigh minimizer

Independent pinned local replay on 27 December 2026: proof module and fresh standalone importer EXIT 0. All 12 distinct inspected declarations report only standard Lean axioms. No warnings, sorry or new axioms. This is not a public clean-checkout CI run.

The exact theorem RoadSurface.exact_surface_rayleigh includes the actual improper-integral square identity and minimum attained by an exponential profile; rational_surface checks the exact 1/2 fixture. Full heterogeneous PDE, compactness and ecological theorem remain mathematical proofs in the enclosing packet.

Run LEAN_BIN=lean ROAD_SURFACE_DEPS=/path/to/pinned/packages bash build.sh; the script checks Lean and every dependency commit and builds fresh objects.
