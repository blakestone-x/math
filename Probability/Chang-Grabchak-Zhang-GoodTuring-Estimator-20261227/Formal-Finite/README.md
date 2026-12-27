# Lean 4: actual finite Good–Turing projected covariance

Independent pinned local replay on 27 December 2026: actual proof module and fresh standalone importer both EXIT 0, all 22 unique named declarations report standard Lean axioms only. No warning, sorry or added axiom. This is not a public clean-checkout CI run.

The formal proof covers Mathlib Poisson-measure moments, actual adjacent cross-order covariance, finite-array projected residual covariance including off-diagonal terms, strict positive definite Gram on nonzero combinations, nonnegative corrected variance for finite observed occupancy counts, and exact heterogeneous missing-mass collision decomposition. It does not claim formal verification of the conditioning CLT, sparse distribution limits or geometric phase.

Run LEAN_BIN=lean GOOD_TURING_FINITE_DEPS=/path/to/pinned/packages bash build.sh. The script checks Lean and all dependency pins before fresh compilation.
