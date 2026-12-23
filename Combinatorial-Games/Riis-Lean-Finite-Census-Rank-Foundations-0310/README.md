# Finite low-count necessary profile census, actual rank gate, and exact packed residual checker
Actual pinned Lean4.19.0 commit 6caaee842e94 and Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b. All five modules EXIT0; all printed theorems only [propext, Classical.choice, Quot.sound]. Genuine two-/three-one finite candidate coverage (broadened superset), exact actual mean/moment formulas, actual relative rank skip criterion and generic centered-base integer polynomial residual evaluator equivalent to prior mathematically certified evaluator. The latter makes finite direct certificates much cheaper.
Build after prior complete 2/3-one tails and 0248/0250 dependencies with `export LEAN_PATH=.:$(lake env printenv LEAN_PATH)`:
```sh
lean -o RiisLowCountCensusFormal.olean RiisLowCountCensusFormal.lean
lean -o RiisThreeOneCensusFormal.olean RiisThreeOneCensusFormal.lean
lean -o RiisFiniteRelativeGateFormal.olean RiisFiniteRelativeGateFormal.lean
lean -o RiisFiniteProfileFormal.olean RiisFiniteProfileFormal.lean
lean -o RiisPackedResidualFormal.olean RiisPackedResidualFormal.lean
```
Necessary census is genuine coverage; does not claim full arithmetic finite exclusion. Three-one broader superset includes otherwise excluded impossible one-only special configurations; exact Python replay of affected lengths passed, Lean arithmetic still ongoing.

