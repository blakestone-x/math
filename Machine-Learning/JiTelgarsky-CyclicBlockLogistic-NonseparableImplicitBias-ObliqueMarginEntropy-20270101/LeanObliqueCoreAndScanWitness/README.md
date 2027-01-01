# Oblique finite variational inequality: exact algebra and logistic scan-order witness

This package provides a finite-dimensional formalization for two manuscripts. It does not claim that their analytic convergence, iteration-asymptotics, existence of a separating recession direction for arbitrary data, support-boundary exponent or algorithmic hardness theorems have themselves been formalized.

## Immutable manuscript sources

1. [Cyclic multimarginal scaling: oblique variational margin](https://github.com/blakestone-x/math/blob/d6a04be885723a7f2b0d323a01aafe4b6680f813/Numerical-Analysis/PanagiotasUcar-BaradatVentre-Wang-Sinkhorn-AllEntryDecayRates-WeightedDAGMargin-20270101/MultimarginalExactEntryExponents-ObliqueVariationalMargin-ScanOrderHardness/paper.md) — SHA-256 `2b616dc98cdd079207d8af2f2469afb63ddb6fc4ef88e8cff24c66a6dc2c8fed`, Git blob `758afa5bd30d5ba080953b0b52a3a0978d326ec7`.
2. [Cyclic block logistic descent: nonseparable implicit bias](https://github.com/blakestone-x/math/blob/b93721b2d840efa35728a35c9898447a9c6f5c5f/Machine-Learning/JiTelgarsky-CyclicBlockLogistic-NonseparableImplicitBias-ObliqueMarginEntropy-20270101/paper.md) — SHA-256 `03975e1007efb9b00f6baf53271cb0ae577e9899b63d2a3610f5270ab9259881`, Git blob `4cea116ec5af95207a070076daae0031597f04db`.

## Checked propositions

- `MatrixCore.lean`: actual finite real matrices and Euclidean dot products; the scan-block Gauss–Seidel identity B+Bᵀ=H+2D−H_block; its compression C=PBP to the P-fixed Hessian-kernel space. The scaling case has 2zᵀCz=zᵀDz with diagonal coercivity; the logistic case transfers a quadratic block-safety bound. 
- `KKT.lean`: literal constrained VI on the P-fixed space with inequalities Vᵀz≥1 and nonnegative complementary multipliers satisfying Cz=Vλ. KKT implies VI; strong coercivity proves uniqueness. The multiplier mass equals zᵀCz. Multipliers of a common ray have identical mass and identical V-weighted sum. The exact dissipative identity is (X−λ)·(1−AX)=−(X−λ)ᵀA(X−λ)−Σ X_i(m_i−1), when Aλ=m and complementarity holds.
- `Interaction.lean`: for an inverse W of C on the P-fixed space, A=VᵀWV, with V mapping into that space, the interaction has the explicit bound μ/(1+||C||_F²)||Vx||²≤xᵀAx. This is a conditional finite matrix theorem given those inverse hypotheses, not an assertion of ambient invertibility.
- `Entropy.lean`: exact scalar entropy term x log(x/a)−x+a, including zero, strict nonnegativity away from x=a when a>0, Bregman identity, strict global selection on comparisons with the specified support and stationarity condition; exact cancellation of the logarithm of the exponential affine factors for multipliers of a common ray. These are the finite entropy-selection and dissipation mechanisms, not the analytic proof that an iteration converges to a selected multiplier.
- `LogisticWitness.lean`: literal Section 7 data (1,1,1), −(1,1,1), (1,−1,0), (2,0,−2). The data span all of ℝ³; the separable indices are exactly the last two. The active Hessian entries are the two unit-weight logistic curvatures 1/4 at zero times the signed coordinate products. The coordinate Lipschitz constants are 7/4, 3/4, 3/2 <2. The exact kernel projector, both order-dependent matrices B, their compressions and actual inverse columns are verified by finite matrix equalities. Both literal interaction matrices, both KKT multipliers, rays, margins and multiplier risk masses are checked. The theorem `Oblique.Logistic.exact_scan_difference` proves both unique VIs and unique multipliers for this same full-span data set, with forward margins (1,1), reverse margins (1,4/3), masses 3/8 versus 7/18, and different rays. Interpreting these algebraic masses and margins as iteration risk asymptotics depends on the manuscript's analytic theorem, not on this formal package.

## Reproduce

Lean 4.30.0-rc1 and Mathlib commit `a090f46da78e9af11fee348cd7ee47bf8dd219d2` with built dependencies:
```sh
MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean ./build.sh
```
The script verifies source hashes and the pinned Mathlib commit; it builds all modules into a fresh temporary output tree, then independently imports them and compares declaration-axiom reports. Standard Lean axioms only; no placeholders, native decision axioms or imported package binaries.
