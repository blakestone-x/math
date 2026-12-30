# Build and scope

Fresh source compile and separate import-only checker succeeded: 51 declarations and 102 matching standard-or-fewer axiom reports. No admissions or warnings. The main actual proposition is BandwidthSorted.DPTrace.fixed_bucket_layout_iff_accepted_trace. The full graph preprocessing and XP time bound remain mathematical arguments in the paper, not part of this package.

Pinned Lean 4.30.0-rc1 (714601baf118066cbf3f282361339c6d06665b2a) and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. The source imports Mathlib.Tactic and Mathlib.Data.Finset.Sort only. Prepare the pinned Mathlib dependencies and cache, then run MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean bash build.sh; if the dependencies are sibling checkouts, set MATHLIB_DEPS to that directory. The script checks revisions and tracked files, compiles in a fresh temporary directory, and compares all source and independent import axiom reports. See replay.log.
