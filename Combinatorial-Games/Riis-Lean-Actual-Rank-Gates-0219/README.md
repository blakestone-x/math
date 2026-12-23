# Riis genuine-word kernel estimates and rank gates (0208–0219)
Actual Lean 4.19.0 (commit 6caaee842e94), Mathlib pin c44e0c8ee63ca166450922a373c7409c5d26b00b. No sorry/admit or nonstandard axioms. Every source passed compiler (exit 0); printed dependencies in receipts. The actual uniform kernel bound, rank and constant mean gap, prefix dominance are proved on genuine p=1/16 words. Least-period exact overlap description is a structural coverage lemma, not end-to-end catalog exhaustion.
Dependencies: earlier published Riis proof modules with module names matching imports (incl. RiisUnequalFormal, RiisProfileFormal, RiisP16MeanFormal, RiisKernelVariationFormal, RiisP16TailFormal, RiisP16PruningFormal), staged kernel foundations 0156–0206. In same pinned environment with `export LEAN_PATH=.:$(lake env printenv LEAN_PATH)`, copy these exact sources and compile serially:
```sh
lean -o RiisSourceLowerFormal.olean RiisSourceLowerFormal.lean
lean -o RiisKernelShiftFormal.olean RiisKernelShiftFormal.lean
lean -o RiisSourceIncrementFormal.olean RiisSourceIncrementFormal.lean
lean -o RiisP16NormalizationFormal.olean RiisP16NormalizationFormal.lean
lean -o RiisActualUniformKernelFormal.olean RiisActualUniformKernelFormal.lean
lean -o RiisBorderPeriodsFormal.olean RiisBorderPeriodsFormal.lean
lean -o RiisP16ActualRankFormal.olean RiisP16ActualRankFormal.lean
```
Scope: not the full Q2 Lean formalization yet. Residual genuine-profile finite catalog coverage, low-one-count exclusions, unequal-composition comparison and final global assembly remain. The source mathematical proof and Python exhaustive checks exist separately. Formalizing the source kernel increment estimates and actual affine criterion now discharges their prior analytic assumptions. 


Repository filenames map to two historical module import names used in this package: the earlier `RiisP16MeanInjectivity.lean` must be built from that exact source as `RiisP16MeanFormal.olean` and `RiisKernelVariation.lean` as `RiisKernelVariationFormal.olean`. If needed copy the sources to `RiisP16MeanFormal.lean` and `RiisKernelVariationFormal.lean` before compiling. All other previously published dependencies use their source filename as module name. See [earlier Lean kernels](../Riis-Lean-Certificate-Kernels-0144/README.md) and [actual renewal and kernel foundations](../Riis-Lean-Actual-Kernel-Foundations-0206/README.md). These exact mathematical gates are not a formal proof of the global residual catalog exhaustion.
