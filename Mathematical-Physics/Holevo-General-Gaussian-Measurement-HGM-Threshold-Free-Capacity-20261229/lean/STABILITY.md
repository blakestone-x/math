Reproduce with `bash build-stability.sh` using exact pinned Lean and built dependencies (CLONECHAIN_DEPS if needed); original corrected manuscript Section 5 exact SHA b529c2288ee5cb50986be7625d5960d7a1fce1b791a95e974e8ca85914de5e74, transferred byte-for-byte.

# HGM positive penalty quantitative finite drift formalization



Actual exact finite theorem: trace H=0 for anti-J symmetric variation; subtract bI from B leaves stationarity unchanged; original drift equals reduced drift minus 2b*Excitation, Excitation=(tr C−dim/2+μ·μ)/2. Given B−bI PSD, physical covariance C+iJ/2 PSD, arbitrary b real and stationary trace conditions, manuscript combined drift ≤−2b*Excitation. Excitation itself nonnegative. For positive b gives exact desired finite quantitative integrand. Does not formalize stochastic integrated expectation, oscillator identification N, finite-cutoff approximation, all-state entropy deficit, fidelity/trace-distance, or geodesic optimization. No external review claim. The weighted corollary is audited and attributed; Gao–Adesso and He prior distinguished.

Frozen hashes and checked signatures:
     72 [propext, Classical.choice, Quot.sound]
be4592bd5d7cfe8cc707b051d19b5b1fde6ac4243ab94ca9e444f95310910705  CheckStability.lean
82a9c783c9806d7f29a2b2a06be6e7c10f1f0bca3e45e3696689dab28e83dbd0  Drift.lean
ad2d4615beec9ba25242a3964d917a1d4036fd5310cf22f092115379eaf0bc91  Physical.lean
6dc10abd773c4baed253c1aec5188ecf55f3d357131b0cdd1e52c28847f53d63  Stability.lean
5edb3e08fa84605106584eb981406ad8e370079e0a2b0375a033f6bf859158bd  Stationarity.lean
c4b422409e8dca4205e8cbc07e00bb69e1c81779afc7f7d47ac44bc8db76cf08  Uncertainty.lean
359b7952690e37140f9e81d1a3ec99f794ff98016e77db07bbdbed9dea968fc8  build.sh
HGM.reduced_stationarity.{u_1} {ι : Type u_1} [Fintype ι] [DecidableEq ι] (J A B : HGM.Mat) (b : ℝ)
  (hJ : Matrix.transpose J = -J) (hJJ : J * J = -1)
  (hstat : ∀ (H : HGM.Mat), Matrix.transpose H = H → H * J = -J * H → ((A + B) * H).trace = 0) (H : HGM.Mat) :
  Matrix.transpose H = H → H * J = -J * H → ((A + HGM.Reduced B b) * H).trace = 0
HGM.exact_reduced_drift.{u_1} {ι : Type u_1} [Fintype ι] [DecidableEq ι] (J A B C : HGM.Mat) (μ : ι → ℝ) (b : ℝ) :
  HGM.CombinedDrift J A B C μ = HGM.CombinedDrift J A (HGM.Reduced B b) C μ - 2 * b * HGM.Excitation C μ
HGM.HGM_quantitative_physical_drift.{u_1} {ι : Type u_1} [Fintype ι] [DecidableEq ι] (J A B C : HGM.Mat) (μ : ι → ℝ)
  (b : ℝ) (hJ : Matrix.transpose J = -J) (hJJ : J * J = -1) (hAB : Matrix.transpose (A + B) = A + B)
  (hstat : ∀ (H : HGM.Mat), Matrix.transpose H = H → H * J = -J * H → ((A + B) * H).trace = 0)
  (hB : Matrix.PosSemidef (HGM.Reduced B b)) (hC : Matrix.transpose C = C) (hphys : (HGM.PhysMat C J).PosSemidef) :
  HGM.CombinedDrift J A B C μ ≤ -2 * b * HGM.Excitation C μ
HGM.excitation_nonnegative.{u_1} {ι : Type u_1} [Fintype ι] [DecidableEq ι] (J C : HGM.Mat) (μ : ι → ℝ)
  (hJ : Matrix.transpose J = -J) (hJJ : J * J = -1) (hC : Matrix.transpose C = C)
  (hphys : (HGM.PhysMat C J).PosSemidef) : 0 ≤ HGM.Excitation C μ
PASS proof module and standalone importer (author and director fresh pinned replays).
