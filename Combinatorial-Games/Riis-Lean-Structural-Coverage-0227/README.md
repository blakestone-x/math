# Genuine structural border descriptor coverage, exact tie, corrected-rank cycle assembly (0222–0227)
Lean 4.19.0 commit 6caaee842e94, Mathlib pin c44e0c8ee63ca166450922a373c7409c5d26b00b, actual exit 0 for all source files. Axiom reports standard [propext, Classical.choice, Quot.sound].
These depend on the previous 0208–0219 and 0156–0206 Riis kernel proof packages and previously published modules. Use same pinned environment, copy sources, `export LEAN_PATH=.:$(lake env printenv LEAN_PATH)`, compile serially:
```sh
lean -o RiisP16ActualMeanFormal.olean RiisP16ActualMeanFormal.lean
lean -o RiisBorderDescriptorCapsFormal.olean RiisBorderDescriptorCapsFormal.lean
lean -o RiisP16RankAssemblyFormal.olean RiisP16RankAssemblyFormal.lean
lean -o RiisDescriptorCoverageFormal.olean RiisDescriptorCoverageFormal.lean
```
Not a full Lean proof of Q2. Genuine structural descriptor coverage, exact actual-mean ties, and cycle gate assembly are formal. The finite arithmetic search exhaustion of all descriptor completions, two/three-one cases, source common-composition and final theorem are not claimed here.

Prerequisites: [earlier exact certificate kernels](../Riis-Lean-Certificate-Kernels-0144/README.md), [actual renewal/kernel foundations](../Riis-Lean-Actual-Kernel-Foundations-0206/README.md), [actual rank gates](../Riis-Lean-Actual-Rank-Gates-0219/README.md). In the earlier kernel package, source filenames RiisP16MeanInjectivity.lean and RiisKernelVariation.lean correspond to imported module names RiisP16MeanFormal and RiisKernelVariationFormal.
