# Complete Lean proof of the A202062 all-length recurrence

The proof is checked on official Lean 4.24.0, without mathlib, `sorry`, or `native_decide`. The main theorem is

    A202062.CountingRecurrence.actual_counting_recurrence (n : Nat) :
      A202062.recurrence (fun k => (A202062.Counting.count k : Int)) n = 0

`actual_counting_initials` gives `[1,1,2,5,15]`. The series counts actual 201-avoiding ascent sequences: `CountingTree.lean` gives the ascending-prefix rule, genuine 201 avoidance by a forbidden three-entry sublist, sound/exhaustive list enumeration and absence of duplicates. In particular the final theorem concerns the actual word counts, not only a series defined by the recurrence.

The proof composes three checked pieces. The integer scalar modules prove that the previous explicit transform characterizes the recurrence with its five initials. The rational kernel modules connect the actual counting series to the kernel, normalize its boundary invariant, and prove the two small and one exceptional critical values lie in the same exact cubic. The final `CountingRecurrence.lean` embeds the true integer counts into rational formal series, identifies the unique zero-constant auxiliary root, and transports the resulting transform to the integer scalar characterization.

Run `bash check_lean.sh` from this directory with Lean 4.24.0 available (or set `LEAN_BIN` to that executable). This rebuilds every required dependency into a fresh temporary cache. The bivariate critical-cubic certificate splits the computation into individually kernel-checked integer tables to avoid a single large reduction. `generate_staged_cubic_tables.py` is optional provenance for those tables and is not needed to compile the proof. The optional SymPy scripts separately document the rational-algebra provenance; they are not dependencies of the Lean proof.

The final three `#print axioms` reports are `[propext, Classical.choice, Quot.sound]`, the standard Lean axioms. This is a machine-checked proof bundle, not a claim of external peer review.
