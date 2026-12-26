# All-n sharp global EJM radius in the source circuit ansatz

**Status:** actual theorem `EJMCompleteRadius.all_n_sharp_optimum` and all seven exact local modules compiled from fresh pinned Lean 4.30.0-rc1 and Mathlib objects; 311 standard axiom reports. Independent source/statement scope and fresh standalone importer both passed. No clean public dependency bootstrap or external review claim.

For every n≥4 the maximum common absolute local Pauli expectation of any flat phase fiducial in the source CNOT-chain/Hadamard circuit is exactly C(2h,h)/4^h, h=floor(n/2), and all X/Y/Z components at every qubit attain it simultaneously. The corresponding radius within the source tetrahedral ansatz is √3 times this coefficient. The integrated theorem proves both upper bound and attainment. Odd majority phase polygon, n=4 source class159, explicit n=6 certificate, and all larger even n via cyclic tie phase balancing are included. No n=3 claim, no entire interval theorem, no generic arbitrary-flat orbit geometry theorem, and no hardware or arbitrary measurement optimality claim.

[Source](https://arxiv.org/abs/2607.16020v2) · [Integrated theorem](EJMCompleteRadius.lean) · [Build](build.sh) · [Importer](Check.lean) · [Fresh receipt](build-receipt.txt) · [Independent importer](independent-importer.md) · [Scope audit](scope-audit.md)

Run using LEAN_BIN and EJM_COMPLETE_RADIUS_DEPS pointing to the exact git-pinned dependency checkouts with their prebuilt Lean libraries. The script validates every git pin and compiles all seven proof sources into a fresh directory. Does not download dependencies.

## Complete interval follow-on

[Actual full continuous orthonormal measurement interval](../Pauwels-Gisin-EJM-All-n-Actual-Continuous-Measurement-Exact-Radius-Interval-Lean-20261226/README.md) extends the earlier sharp optimum to every intermediate radius and proves actual orbit orthonormality.
