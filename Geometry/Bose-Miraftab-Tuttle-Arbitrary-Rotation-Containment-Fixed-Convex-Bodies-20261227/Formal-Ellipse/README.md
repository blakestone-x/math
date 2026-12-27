# Lean 4 actual ellipse direct-similarity pair isolation

Fresh independently replayed pinned build passed 25 distinct theorem checks, 50 axiom reports across module and importer, all standard axioms only, no warnings/errors or sorryAx/new axioms observed. Actual theorem gives a positive orientation-preserving direct similarity of the semiaxis-form ellipse, enclosing disk, exactly two prescribed contacts on any cocircular sample, and membership of both in the actual Mathlib topological frontier. Algebraic half-chord construction avoids the angular intermediate-value step. Elementary normalization of an arbitrary geometric ellipse to semiaxis form remains prose. The separate full analytic-body and rotation-only infinite VC claims are not formalized here.

Reproduce with Lean 4.30.0-rc1 and the precompiled pinned packages in build.sh; set ELLIPSE_PAIR_DEPS and LEAN_BIN, then run bash build.sh. See AXIOMS.txt.
