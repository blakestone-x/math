# Actual-word catalog gate and exact sparse rational separation (0241)
Lean 4.19.0 commit 6caaee842e94, Mathlib pin c44e0c8ee63ca166450922a373c7409c5d26b00b. Both actual EXIT0, only [propext, Classical.choice, Quot.sound]. 
Dependencies: previous source kernel, rank, exact mean and structural coverage packages, and 0147 `RiisP16ListedParentRealGate.lean` compiled under exact original module name.
Build in same pinned workspace, `export LEAN_PATH=.:$(lake env printenv LEAN_PATH)`, with earlier modules compiled:
```sh
lean -o RiisP16ListedParentRealGate.olean RiisP16ListedParentRealGate.lean
lean -o RiisCatalogActualFormal.olean RiisCatalogActualFormal.lean
lean -o RiisP16SparseFormal.olean RiisP16SparseFormal.lean
```
RiisCatalogActualFormal proves correct integer data representation and actual race rank order for a genuine word pair matching a listed catalog row and eligible parent. Listed parent and exact profile equality hypotheses are explicit; arithmetic search exhaustion is not asserted. Sparse power separation checks all 55×55 exact nearest-power brackets by kernel decide and proves the relevant scalar separation for all unbounded exponent triples at q=15/16. This is the core of the low-count long-tail proof, not the complete low-count no-cycle result. Full Q2 absence half is still not end-to-end Lean.


The sparse module shipped here is the stronger exact 0243 normalized four-power separation proof, superseding the initial 0241 version under the same module name. Its independent author compiler receipt is included; the catalog-specific actual rank comparisons source is unchanged.
