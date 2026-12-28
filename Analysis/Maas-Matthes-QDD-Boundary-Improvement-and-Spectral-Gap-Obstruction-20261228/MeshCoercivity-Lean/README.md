# Lean: actual all-positive finite path nonlinear mesh-uniform coercivity

Source: Maas–Matthes *Long-Time Behavior of a Finite Volume Discretization for a Fourth Order Diffusion Equation*, arXiv1505.03178v2 §4.4.2, and new manuscript `Maas-Matthes-QDD-AllFixedBoxes-AllMeshSizes-FullyDiscrete-Uniform-Additive-CDI-Boundary-Gain-WeightedLogSlope-Jensen-Poincare-Companion-20261229.md`, Section 3, exact estimate (5). This module proves the entire **actual finite unweighted nonlinear boundary coercivity theorem**, not merely a numerical comparison or a conditional scalar estimate.

Use n+1=N≥2 cells indexed 0 through n and arbitrary positive real function f on those cells, with no normalization or uniform lower bound. Define Ψ(x,y)=(y−x)(log y−log x) and I0 as sum over the n neighboring edges. The actual Bregman expression Bregman(x,y,a,b) is Ψ(x,y)−Ψ(a,b) minus its two exact linear terms at (a,b). The source R is sum of forward and reverse Bregman divergences between consecutive edge pairs, plus both endpoint Ψ terms (both counted on the single edge if N=2). The theorem `actual_all_positive_path_coercivity` asserts I0/(1458 N²)≤R universally.

The proof kernel checks the following substantive steps:
- Real exponential remainder H(d)=exp(−d)−1+d is nonnegative; exact tangent inequality and weighted finite Jensen; derivative-certified quadratic bound H(x)≥exp(−b)x²/2 for x≤b, b≥0, and large-energy and boundary inequalities.
- Actual finite log slopes s with zero values at both boundaries, d their backward differences, exact summation by parts I0=Σ f_jd_j and positive total mass. Large-energy regime uses Jensen and the proved H bound.
- Derivative-certified log lower bound log t≥2(t−1)/(t+1) for t≥1. Actual Ψ≥4(√y−√x)², and Ψ≤U(log y−log x)² for positive x,y≤U. Finite path range estimate via prefix triangle inequality and squared-sum Cauchy–Schwarz. Actual small-energy condition forces every f_j between M/(4N) and 9M/(4N), proved by comparison to root mean square through existence of samples above/below mean.
- Discrete Dirichlet Poincaré for actual slopes by exact telescoping, finite Cauchy, and summation. Exact exponential factor exp(−2 log9)=1/81; small-energy weighted H inequality and both-regime theorem with exact numerical denominator 1458.
- Perspective identity for actual Bregman expression, its lower bound by scalar H of log ratio via convex logarithm inequality, exact dominance in each interior pair and both endpoints. Summation yields final **actual R** coercivity theorem with no assumptions beyond finite positive f and N≥2.

The mesh-weighted edge rate decomposition, Markov generator/dissipation identity, product tensorization, continuum limits, positivity and implicit Euler transfer remain the mathematical manuscript's prose. We do not label them formalized. This module directly establishes the load-bearing new estimate, whose mesh-independent 1458 factor is used in the proof to get additive gain exp(−3O/2−λ/2)/2916. Separate TwoCellQDD Lean module verifies the actual N=2 spectral-gap counterexample, not this theorem's general weighted transfer.

## Reproduction and exact receipt
Save exact files MeshCDI.lean, Check.lean and build.sh together. Script checks Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a, Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2 and all eight transitive git pins. Set LEAN_BIN to pinned executable and MESHCDI_DEPS to pinned dependency directory including mathlib checkout and prebuilt dependency artifacts. Run `bash build.sh`. Wrapper creates fresh object directory, compiles module and checks separate importer of all theorem declarations.

Exact proof: 26840 bytes, SHA256 fbe0180227f5030126e0571f0f36b0c251507f73ccf1cd986c781172ad85f1b9.
Check: 2542 bytes, SHA256 d02cddc2dc2f842157ba5a1414b0c135c434a52bc8398cbadfbf9269c5ca04d3.
Build: 1623 bytes, SHA256 f66be1c36353b54d3629e9ee0e84ba3b9efa676b5813a2e49fd3e652c819820e.

Author actual fresh proof object and importer EXIT0, fresh separate object directory. 36 unique theorem declarations, 72 total axiom reports all exactly {propext, Classical.choice, Quot.sound}, zero warnings or errors, no admissions or additional axioms. Log SHA256 a4c6e164920d5a0cb8d584b4fffb56f85079f3cef80ca3f3c12b2596658a3f0b. Local pinned prebuilt dependency replay, not public CI or independent external acceptance. Root independent replay completed (see below). No external contacts or external acceptance.

## Independent fresh object and importer replay, 28 December 2026

Exact input SHA-256 hashes matched. Pinned Lean 4.30.0-rc1, pinned Mathlib artifacts and a fresh object directory. Module and separate importer both exited 0. All 36 declarations independently inspected on replay twice; all 72 reports exactly [propext, Classical.choice, Quot.sound]. No warnings, errors, sorry, admissions, or custom axioms. Module log SHA 4d663d81fbb979c4673a419a042b19a27de13a7a4e1d8f0135767a7bb9d7aab2; importer log SHA c91781adb26ea4f002a3e1418bfd8d9c6e18e92008ccc82d922451c1dd54cff4. [Module checks](module.log) · [Importer checks](importer.log). This proves the exact nonlinear finite positive path coercivity estimate; the weighted generator/dissipation transfer remains prose, not end-to-end Lean.
