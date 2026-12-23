# Actual original root-window certificates 12 and 13

Actual local ordinary Lean 4.19.0 kernel compilation, only standard axioms as printed in the final successful logs.

- `RiisRootStdBridge.actual_window_of_std_tagged` is a general exact transfer from checked Std mirror rows, descriptors, restricted DFS, tags, order and swept pairs to the original Mathlib root-window checker.
- It is instantiated for actual original `RiisRootWindowActual.windowCheck 12=true` and `windowCheck 13=true` by `RiisRootStdActualWindow.windowCheck12` and `windowCheck13`. Numeric mirror PASS alone was not treated as source-level proof.

No all-windows 0–55 proof, no all-five practical-scale certificate conjunction, no external Matveev kernel proof, and no full Riis Question 2 formalization is claimed here. This packet contains only windows 12/13, not the previously certified windows 0–11 or low-count theorem bundle. Historical failed retries do not constitute proof; exact final PASS logs and source/object hashes distinguish the successful modules. Independent mathematical source-scope and compiler-receipt audit PASS for the universal transfer and both actual windows is included in `Riis-Root-Std-Universal-Bridge-Windows12-13-Independent-Scope-Audit.md`. This confirms exact source propositions, dependencies, completeness interfaces and final object/source hashes; no independent clean-checkout kernel replay or external peer review is claimed.

Reproduction: official Lean 4.19.0 commit 6caaee842e94 and pinned Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b. Run `bash build.sh` from a writable clean checkout to verify manifest, concatenate and verify 2 source archive parts in order, extract exact 525 modules, retrieve pinned Mathlib cache and recompile in dependency order. Local object hashes are author build evidence, not distributed executables.
