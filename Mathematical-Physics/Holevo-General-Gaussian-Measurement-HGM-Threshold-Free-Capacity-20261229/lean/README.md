**Lean-checked finite algebraic core.** [Reproducible formal proof](lean/README.md) of literal finite stationary combined-drift inequality from the complex physical covariance, symplectic stationarity and PSD penalty, with 28 declarations/56 reports and two fresh pinned replays. The exact corrected manuscript Section 5 is byte-identical to the previously audited Section 5. The stochastic entropy derivation, Gaussian infimum, convex roof and capacity are not formally verified.

# HGM actual finite stationarity and physical covariance drift formalization



Actual theorem: arbitrary finite real matrices, J transpose=-J and J²=-I. Stationarity trace[(A+B)H]=0 for every symmetric H anticommuting with J yields Jᵀ(A+B)J=A+B. Complex physical covariance PSD(C+iJ/2) directly implies PSD(C+JᵀCJ−I) using exact quadratic form expansion evaluated at x−iJx; this supplies uncertainty trace inequality without passive diagonalization. B PSD and this physical covariance with stationarity imply actual combined entropy/quadratic drift expression (trace[(JᵀAJ−A)C])/2−trace(BC)−μᵀBμ+trace B/2≤0. PSD product trace via Mathlib C*-algebra factorization. This formalizes a substantive alternate finite-dimensional algebraic proof of central Section5 sign cancellation; no stochastic derivation, entropy regularity, energy limits, covariance optimization/geodesic or HGM convex roof/capacity proof formalized. No external review claim.

Frozen hashes and final checked signatures:
cc952e9e553cbe93ba40e20def2733f9a5685f36f3148aa5183e4ce1c8c70a2a  CheckHGM.lean
82a9c783c9806d7f29a2b2a06be6e7c10f1f0bca3e45e3696689dab28e83dbd0  Drift.lean
ad2d4615beec9ba25242a3964d917a1d4036fd5310cf22f092115379eaf0bc91  Physical.lean
5edb3e08fa84605106584eb981406ad8e370079e0a2b0375a033f6bf859158bd  Stationarity.lean
c4b422409e8dca4205e8cbc07e00bb69e1c81779afc7f7d47ac44bc8db76cf08  Uncertainty.lean
558d237b15a7d50b0637308c50025029f8f5cda49d77ac9a9bd1ac61988b214e  build.sh
'HGM.bilin_J_square' depends on axioms: [propext, Classical.choice, Quot.sound]
'HGM.physical_uncertainty' depends on axioms: [propext, Classical.choice, Quot.sound]
'HGM.HGM_finite_stationary_physical_drift' depends on axioms: [propext, Classical.choice, Quot.sound]
HGM.stationarity_balance.{u_1} {ι : Type u_1} [Fintype ι] [DecidableEq ι] (J T : HGM.Mat) (hJ : Matrix.transpose J = -J)
  (hJJ : J * J = -1) (hT : Matrix.transpose T = T)
  (hstat : ∀ (H : HGM.Mat), Matrix.transpose H = H → H * J = -J * H → (T * H).trace = 0) : HGM.Tau J T = T
HGM.physical_uncertainty.{u_1} {ι : Type u_1} [Fintype ι] [DecidableEq ι] (J C : HGM.Mat) (hJ : Matrix.transpose J = -J)
  (hJJ : J * J = -1) (hC : Matrix.transpose C = C) (hphys : (HGM.PhysMat C J).PosSemidef) :
  Matrix.PosSemidef (C + HGM.Tau J C - 1)
HGM.HGM_finite_stationary_physical_drift.{u_1} {ι : Type u_1} [Fintype ι] [DecidableEq ι] (J A B C : HGM.Mat)
  (μ : ι → ℝ) (hJ : Matrix.transpose J = -J) (hJJ : J * J = -1) (hAB : Matrix.transpose (A + B) = A + B)
  (hstat : ∀ (H : HGM.Mat), Matrix.transpose H = H → H * J = -J * H → ((A + B) * H).trace = 0)
  (hB : Matrix.PosSemidef B) (hC : Matrix.transpose C = C) (hphys : (HGM.PhysMat C J).PosSemidef) :
  HGM.CombinedDrift J A B C μ ≤ 0
PASS proof module and standalone importer.


[Positive penalty uniqueness/stability corollary](../../Holevo-WeightedGaussianMeasurements-PositiveDefinitePenalty-QuantitativeVacuumStability-20261229/README.md) (weighted theorem prerequisite, not independent novelty). [Lean quantitative finite drift](STABILITY.md), 36 combined declarations, no full all-state stability formalization.
