# A202062: primitive defect budget and the next-to-top strict-ascent coefficient

This is separate from the already formalized recurrence for actual
unrefined A202062 counts. The unrefined proof is verified to exist
at immutable Git commit 66eddb1c5080dfebd45f3496e32ab6b7abe04995,
theorem A202062.CountingRecurrence.actual_counting_recurrence.
The main-branch README inspected at 1fb9376dd79394b7e9b0d27d148b9aa0322c22b3
describes an older classical-only version; that does not invalidate
the published Lean batch. The pinned bivariate top-coefficient
input is at 7687b8745a273f2f1dae1041ed5da29da9408def.

**New machine-checked bridge.** PrimitiveDefect.lean imports the
published duplicate-free actual-word enumeration and proves the
exact four-term defect budget, the length bound for positive ascent
count, and the exhaustive four-way defect-one classification. It
also defines the actual primitive bivariate coefficient by filtering
the duplicate-free word list and proves it vanishes above length
three times the ascent count. The imported dependency is exactly
CountingTree.lean from immutable 66eddb1c5080dfebd45f3496e32ab6b7abe04995,
Git blob c5405f8226172e48878d44cfbce16e236b1791e1, byte SHA-256
7237167ed18ccefeb1ff3204492e3e9cd7d5ad31f1c5376ba24843b99f1bc9a2.
Only Lean's Std is required.

**New classical theorem, distinct from the Lean scope.** For
primitive 201-avoiding words with k strict ascents, the coefficient
at length 3k−1 is 1 for k=1 and
$(k+1)a_{k-1}+A_{k-1}$ for k≥2. Here $a_n$ is the known Catalan
determinant, and $A_n$ is a marked ordered-Dyck-pair count with
the explicit integer recurrence in proof.md. The four counting
bijections and the uncompressed second-order consequence are
proved in the manuscript, not in Lean. The finite verifier checks
all four defect classes by literal enumeration through five
ascents and compares two different exact compressed recurrences
through sixteen ascents. It is not an all-index proof by testing.

From this directory, with Python 3 and official Lean 4.24.0:

    python3 -B verify.py
    bash check_lean.sh

Set LEAN_BIN to the official executable if it is not on PATH.
The clean check rebuilds the single pinned dependency and this
new module in an empty temporary directory. It does not rebuild
or claim an extension of the scalar recurrence stack. No Mathlib,
sorry, or native_decide occurs in the new proof. The axiom reports
are recorded in verification.txt. No claim about the latest stage
of every unrelated review branch, external acceptance, or
published novelty is made.
