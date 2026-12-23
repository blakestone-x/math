# Genuine sorted profile and normalized sparse-tail gates (0243–0246)
Actual compiler EXIT0, standard axioms only, pin Lean4.19.0 commit 6caaee842e94 and Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b. The stronger `RiisP16SparseFormal.lean` supersedes the same-named 0241 file (not an additional module to import alongside the older version). 
Dependencies: actual 0241 catalog bridge and structural descriptor / rank earlier modules. Build in pinned environment `export LEAN_PATH=.:$(lake env printenv LEAN_PATH)`:
```sh
lean -o RiisP16SparseFormal.olean RiisP16SparseFormal.lean
lean -o RiisActualProfileListFormal.olean RiisActualProfileListFormal.lean
lean -o RiisP16LowCountTailFormal.olean RiisP16LowCountTailFormal.lean
```
All listed actual profile representation and numerical gap thresholds hold for genuine words. Actual low-count tail theorem still requires profile-specific sparse pair bounds; finite two/three-one, full residual catalog exhaustion and general ≥4 tail gap remain. These are actual formally proved modules, not a full Q2 Lean claim.


The exact stronger sparse module itself is already published in [Riis-Lean-Actual-Catalog-and-Sparse-Separation-0243](../Riis-Lean-Actual-Catalog-and-Sparse-Separation-0243/README.md); use that unchanged source as the prerequisite, rather than recompiling a duplicate under a different module name.
