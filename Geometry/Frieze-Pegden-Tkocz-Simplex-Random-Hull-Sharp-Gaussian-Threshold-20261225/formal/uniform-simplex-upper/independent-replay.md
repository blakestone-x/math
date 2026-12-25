# Final three-module independent Lean replay: original uniform simplex expected missing volume threshold

**PASS**. All three exact author source files independently staged in fresh object directory and compiled sequentially with the pinned official Lean 4.19 and Mathlib. Separate import-only final theorem check and axiom report passed. This completes independent replay of 27-module chain (15 by Recovery4, 4 by Taranenko2, 5 by Taranenko3, 3 by Taranenko2 here); previous independently rebuilt objects reused, not falsely claimed as freshly rebuilt 24 predecessors in this run.

Exact author-manifest.md. All 24 predecessor source byte counts and SHA256 verified against three exact author manifests, matching each respective verified .olean in independent object directories. No source modifications. Actual toolchain `Lean (version 4.19.0, x86_64-unknown-linux-gnu, commit 6caaee842e94, Release)`; actual Mathlib git HEAD c44e0c8ee63ca166450922a373c7409c5d26b00b. Sole compiler slot explicitly obtained from Geometry2 and released after final exit.

## Actual modules, bytes, checksums and exits

1. FPTProductLebesgueDensity.lean, 4503 bytes, SHA256 5498c7083e7d5eb6b7228f7b2f405cf775c35f1631e3e00a19724c30c3b913ed. Exit 0, 57.044s; object SHA256 d7dd54b191d3885fb4e1b79322daa8c001493d13b18bebd3de9cae9b5392817e. Printed:
   'FPT.unitExpProduct_lebesgue_density' depends on axioms: [propext, Classical.choice, Quot.sound]
   'FPT.volume_pi_scale' depends on axioms: [propext, Classical.choice, Quot.sound]
2. FPTIntrinsicUniform.lean, 15096 bytes, SHA256 c03aaa54209b2088e696006487cec431cf0357942951574e9205b39a2c296cdb. Exit 0, 65.741s; object SHA256 15fc6ff9c4a721d321757a63c0e06cd5e3aecce388d5d2cb844a731013d71b53. Printed:
   'FPT.normalizedExpMeasure_eq_chart_uniform' depends on axioms: [propext, Classical.choice, Quot.sound]
   'FPT.normalized_exp_reduced_uniform' depends on axioms: [propext, Classical.choice, Quot.sound]
3. FPTUniformHullTransfer.lean, 10508 bytes, SHA256 3c55b4b80151bbfa98919a13ead8c9015e34ae151728525d10f261a1b0fa84aa. Exit 0, 72.643s; object SHA256 f80c724a8cb13a30f9c5916ecd3c612a3985561f9d38384ba43f57f4a1705be5. Printed:
   'FPT.uniform_chart_expected_missing_mass_upper_dimension' depends on axioms: [propext, Classical.choice, Quot.sound]
   'FPT.uniform_chart_simplex_sharp_upper_limit' depends on axioms: [propext, Classical.choice, Quot.sound]

Independent import-only ColdCheck.lean exit 0, printed actual:
```lean
FPT.uniform_chart_expected_missing_mass_upper_dimension (N : ℕ → ℕ) (δ : ℝ) (hδ : 0 < δ)
  (hN : ∀ᶠ (d : ℕ) in Filter.atTop, Real.exp (↑d * (Real.eulerMascheroniConstant + δ)) ≤ ↑(N d)) :
  Filter.Tendsto
    (fun d =>
      ∫⁻ (Y : Fin (N d) → Fin (d + 1) → ℝ),
        (FPT.uniformBarycentricChart d)
          ((convexHull ℝ) (Set.range Y))ᶜ ∂MeasureTheory.Measure.pi fun x => FPT.uniformBarycentricChart d)
    Filter.atTop (nhds 0)
'FPT.uniform_chart_expected_missing_mass_upper_dimension' depends on axioms: [propext, Classical.choice, Quot.sound]
```
No sorry/admit/axiom/unsafe declaration tokens found in three exact final source files. Final axiom check excludes sorryAx and new mathematical axioms.

## Reproduction

The independent replay used the pinned Lean binary, Mathlib cached objects and exact independently rebuilt predecessor objects in a separate object directory. It compiled the three named modules in order and then a separate import-only ColdCheck.lean. The public relative-path equivalent recipe is build.sh; its clean public-checkout execution remains to be performed.

## Statement and scope
Checked theorem is actual sharp upper expected missing mass for iid uniform points in d-simplex affine chart. The measure is literally `uniformBarycentricChart d := Measure.map simplexEmbed ((d.factorial:ℝ≥0∞) • volume.restrict (coordinateSimplex d))`; coordinateSimplex strict positivity and sum<1, simplexEmbed=(1−Σz,z), full-dimensional open simplex boundaries have zero Lebesgue measure. The exact chart-law identification is proved from independent Exp(1) product density, change of scalar translation, finite-volume scaling, Tonelli and Gamma integral; normalized exponential measure equality and probability instance are actual checked statements. This affine coordinate pushforward is normalized intrinsic affine-volume law in ordinary mathematical interpretation via constant Jacobian, not a separate Lean theorem comparing Hausdorff/intrinsic volume library objects. Actual sample normalization via product map proved, finite convex hull membership event closed from projection of compact standard simplex weights, Fubini equates joint miss probability to expected actual missing mass. Dimension shift m=d+1 rigorously absorbed by eventual exponential bound; EulerMascheroniConstant exact Mathlib constant. Thus no unproved abstract depth, VC/HLO, sampling, concentration or normalized exponential-to-uniform chart hypothesis in final theorem. This is full original sharp upper threshold (strict exponential base above e^γ); lower threshold credited prior, Gaussian critical window not formalized, no theorem at exact e^γ, no general all-polytope extension. Public GitHub clean build not performed by this independent replay (exact source notes and pinned dependency cache were built), so do not call public clean checkout verified yet. No human-expert review or priority claim.

Compiler slot released to Geometry2 after exit 0, 25 December 2026.
