# Independent clean checkout verification
The original author-only build instructions are preserved for reproducibility of that historical package. The new clean checkout procedure resolves and verifies all 92 transitive Riis modules, pins Lean and Mathlib, compiles every source module independently, and checks the final standard axiom report.

Run `bash reproduce-clean.sh` here, or run the GitHub Actions workflow "Riis p16 two-one Lean proof". See [the pinned clean-build project](../../Verification/Riis-Two-One/README.md). This is the two-one all-length result, not the entire Q2 theorem.

**Independent CI status: PASS.** [Run 51250378566](https://github.com/blakestone-x/math/actions/runs/51250378566) on commit `e2b123dc83e45874e096fa308f736bbd306b6fbf` completed with all 92 locked modules and exact final theorem `RiisTwoFullActual.two_no_triangle_all`, axioms only `[propext, Classical.choice, Quot.sound]`, at 2026-12-23 05:04:51 UTC. [Exact CI receipt](../../Verification/Riis-Two-One/CI-PASS-51250378566.txt). Historical source hashes and author-only README/build script have not been changed.
