# Sharp all-player justified-versus-LPT makespan factor in Lean

Formal companion to B. Arslan, *Balancing a decreasing sequence under a round-robin constraint* (arXiv:2612.46879v1, Section 9, Question 2) and the all-player sharp-makespan manuscript in the parent directory. This packet proves the exact result for arbitrary finite real job sequences, nonnegative and nonincreasing, all valid tie choices, and every integer player count n≥2.

The formal main theorem is `ArslanAllN.exact_sharp_factor`:
```lean
theorem exact_sharp_factor (n : ℕ) (hn : 2≤n) (C : ℝ) :
    UniversalFactor n C ↔ (7*(n:ℝ)-3)/(6*(n:ℝ)-2) ≤ C
```
Here `UniversalFactor n C` quantifies over every finite horizon m, real job function x, two allocation functions into Fin n, all LPT and justified run conditions, every final upper bound J for the justified loads, and every LPT player's final load. The required inequality is load ≤ C*J. Thus taking J equal to the justified maximum gives exactly the makespan comparison. Taking any valid common upper bound is no stronger when C is positive, and the explicit attaining example forces C to be positive. Jobs outside the finite horizon do not enter any predicate or sum.

## Proof contents

- `load`, `jobs`, `LPT`, `Justified`: literal finite-prefix definitions.
- `LPT_perm`: any two LPT runs on the same prefix have identical multisets of loads, expressed by a bijection of player types. The swap at each minimum tie is formal.
- `extend_LPT`: extend any valid LPT prefix, preserving all earlier player choices.
- `critical_job`: choose the last positive job of a player with positive final load and prove it already attains that load when assigned.
- `first_nonminimum_base`: at the first strict nonminimum justified choice, the shared base loads are at least twice that job.
- `residual_capacity`: use actual justified residual job counts instead of floors; K is their maximum. Summed counts, the two cases of a critical player's residual count, and the residual load budget are proved with actual finite sums.
- `residual_critical_bound`, `scalar_sharp`, `critical_continuation_sharp`: derive the exact constant, including the critical-job average bound, with no numerical cases beyond K=2, K=3, and K≥4.
- `all_player_makespan_upper`: combines these for arbitrary finite player types and arbitrary valid LPT/justified schedules. No common-prefix or critical-capacity assumption remains in this theorem.
- `stairJob`, `stairJ`, `stairL`: explicit 2n+2-job staircase and allocations into Fin n, matching the manuscript.
- `staircase_attains`, `stair_integer`: every job is a positive integer; all schedules satisfy the actual stepwise rule predicates. Every justified final load equals 6n−2; every LPT load is at most 7n−3 and the designated low player attains it. The proof includes n=2 without a separate computational certificate.
- `exact_sharp_factor`: the universal factor iff theorem; it incorporates both the unrestricted upper proof and the literal all-n witness.

This formalization does not assert minimum-load or partial-sum factors. The source's round-robin comparison is a different comparator. Prior two-player and finite all-player LP results are credited in the manuscript.

## Reproduction

Use Lean 4.30.0-rc1 (commit `714601baf118066cbf3f282361339c6d06665b2a`) and a built Mathlib checkout pinned to `a090f46da78e9af11fee348cd7ee47bf8dd219d2`, with their dependency oleans already built.

```bash
MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean ./build.sh
```

The script pins source and checker SHA256, verifies toolchain and Mathlib revision, builds the source in a fresh temporary olean directory, imports it in a separate process, compares all 63 axiom reports, and rejects any nonstandard axioms or warnings/errors. The only permitted mathematical axioms are the standard Lean `propext`, `Classical.choice`, and `Quot.sound`. No `sorry`, `admit`, `native_decide`, or external numerical checker is used.

## Source definition and proof mapping

The source's Section 4.1 (arXiv HTML, source extraction lines 648–654) defines justified choice by comparing the selected player's total against every player with at most as many items. This is precisely `Justified`; `LPT` instead compares with all players. Section 9 Question 2 asks the improvement over LPT. The companion proof audited before formalization is the 9,534-byte all-player proof freeze, SHA256 `a528dc42c7c22a28392d0c43aaf60b2e76a4e672a724788d46cb696da8f7c505`. The formal residual cardinal argument chooses actual justified continuation counts rather than the floor capacities in that proof; since their sum equals the residual job count and each satisfies the cap, the same two-case argument applies. The numerical denominator optimization is equivalently derived by the K=2, K=3 and K≥4 cases. The staircase jobs and schedules are identical to the proof freeze (zero-based player and job indexing; final LPT job is assigned to the designated low player).
