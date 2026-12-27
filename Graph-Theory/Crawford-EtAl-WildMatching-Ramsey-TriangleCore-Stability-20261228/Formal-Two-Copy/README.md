# Actual finite wildcard-matching and odd-cycle transfer

Built in two separate fresh runs with Lean 4.30.0-rc1 and pinned Mathlib dependencies. All 36 distinct declarations are kernel-checked; all axioms are standard (`propext`, `Classical.choice`, `Quot.sound`) or fewer. No placeholders. The actual graph walk contraction, odd closed walk to shorter odd simple cycle, exact twin wildcard matching, finite doubling, triangle immunity and full odd-cycle class avoidance are formalized. Ramsey number existence, the asymptotic pruning argument and Steiner lower-bound growth remain analytical, not Lean claims.

Run `LEAN_BIN=lean WILD_MATCHING_DEPS=/path/to/pinned/.lake/packages bash build.sh` once the pinned dependencies in the script are built. [Source](WildMatching.lean) · [checker](Check.lean) · [replay](replay.log).
