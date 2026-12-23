# Genuine two-/three-one sparse profile structure (0248)
Actual Lean4.19.0 commit 6caaee842e94, Mathlib pin c44e0c8ee63ca166450922a373c7409c5d26b00b, all three source modules compiler EXIT0, only standard axioms. In same pinned environment with previously compiled Riis modules `RiisDescriptorCoverageFormal` and `RiisP16ActualMeanFormal`, `export LEAN_PATH=.:$(lake env printenv LEAN_PATH)`, build:
```sh
lean -o RiisLowCountShapeFormal.olean RiisLowCountShapeFormal.lean
lean -o RiisThreeOneLeadingFormal.olean RiisThreeOneLeadingFormal.lean
lean -o RiisLowCountMeansFormal.olean RiisLowCountMeansFormal.lean
```
Actual low-count structural and mean formulas, notably zero border chain and unique possible positive counts, exact 3-one two-border leading geometry via periods. These support the already checked sparse numerical separation and n≥260 actual gates. Exact per-pair profile gap bounds and full finite two-/three-one exclusion remain; no full Lean Q2 claim.

