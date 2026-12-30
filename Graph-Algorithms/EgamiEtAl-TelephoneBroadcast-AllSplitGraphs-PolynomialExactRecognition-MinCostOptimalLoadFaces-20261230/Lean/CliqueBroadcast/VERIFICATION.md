# Verification record

Actual theorem `all_assignments_exact`: existence of a legal normalized clique-first protocol with an admissible parent assignment is equivalent to the minimum finite star-assignment cost being at most 2^T. Also `schedule_iff_Y`, `schedule_iff_power`, `fixed_assignment_protocol`; finite clique activation, injective calls, deadline conditions, parent legality, assigned leaf times. Historical leaf surgery reducing arbitrary split protocols to normalized protocols, min-cost-flow polynomial implementation, and independent-originator dynamic program are outside this module's formalized scope.

Lean 4.30.0-rc1 (714601baf118066cbf3f282361339c6d06665b2a), Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Coordinator portable replay 2026-12-30 exited zero, 39 checked source declarations and 78 matching source/import reports; standard axioms or fewer. No public CI claim. `bash build.sh` with pinned LEAN_BIN and MATHLIB_ROOT.

SHA256 CliqueBroadcast.lean 779018f88f8e058ced234d73b107ffbffeccc4b07cd11536775a7d4c8c05cbf4; Check.lean b5d838e68a1f1363a5ef684e554d72f2fdde97bd0766287c649ec5abbf968b34; build.sh 838e3b55c52ad19a7f29f74f616c8190f6e0cdd08365f724e943b684b347b8fd.
