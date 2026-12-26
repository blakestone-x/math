# MWW actual fixed smooth bump counterexample: independent semantic and kernel replay

26 December 2026. PASS. Independent reviewer did not author either Lean module, and previously audited the independent prose bump and consolidated manuscript.

Exact staged and fresh-root source SHA256, checked by shell and frozen bump note:
- MWWContact.lean 14737 bytes 25ec44200fc4cf4fbeb468d21cffb86a1b5220e263dbef60e8963669521a42d7.
- MWWBump.lean 23281 bytes 835fbd886b143e26dbbc633b72867db8c43f2be1900a6b5f9b174a223f588bc0.
- Check.lean 4294 bytes 77446b22fa4023e63665ff9d12d603613b697ba4367fa66b2b3a3619a0f5e4a7.

Actual root fresh object directory local temporary path MWWContact.olean SHA370c48e63bd0153db230fe5a5b2a1c814a1eabb3054858eca4d8088c3ebc4883; MWWBump.olean SHA4e6a0f2f2c36916cae95ddb28b85fecc638bde4eade7e098a9a8159c2424d73f. Lean 4.30.0-rc1 commit714601baf118066cbf3f282361339c6d06665b2a, pinned Mathlib checkout a090f46da78e9af11fee348cd7ee47bf8dd219d2. I independently elaborated the exact frozen second source via stdin against prior actual fresh MWWContact.olean (local temporary path): EXIT0 45 standard-only reports. Then ran actual standalone importer of newly built two objects with the exact integrated Check.lean, LEAN_PATH including fresh object directory and pinned package .lake/build/lib/lean directories: EXIT0, 61 axiom reports, all solely propext/Classical.choice/Quot.sound. No new theorem axioms or placeholders. No independent clean public GitHub checkout claim yet.

## Scope

The definitions are actual real functions and actual probability measures, not surrogate hypotheses. bump(x)=expNegInvGlue(x) expNegInvGlue(1−x), exact interior exp(−1/x−1/(1−x)), positive on (0,1), zero outside including endpoints, smooth at every order including infinity, compact support and integrable. bumpNorm is the positive integral, density is actual division by it, bumpLaw is volume.withDensity(ENNReal.ofReal bumpDensity). Theorems prove probability, total mass 1, no atoms, a.e. support (0,1), positive mass in every upper tail t<1 and lower tail t>0. StrictConcaveOn of real logarithm of normalized density on its positive interior follows actual second derivative −2/x³−2/(1−x)³. This is strict log-concavity on interior, not global logarithm at zero. No symmetry theorem is stated formally, though formula clearly symmetric in prose and symmetry is unnecessary.

For every n>0, delta=1/(4n+4), cutoff t=1−delta, upper/lower means are actual restricted integrals divided by respective bumpLaw masses, both nonzero. bumpWitness n is actual measurable twoPoint compression, using low mean on x≤t and high mean on x>t. Convex-order theorem universally quantifies real convex functions on all R and compares actual integrals (all such functions continuous and integrable against compactly supported bump law). Therefore it includes affine tests ±identity, proving equal expectation semantically. This is sufficient to represent usual convex order; not limited to one hinge.

Nonrealizability theorem explicitly quantifies arbitrary measurable probability space Ω, measure ν, n positive, random variables X_i with IdentDistrib id (X i) bumpLaw ν for each i. Conclusion negates IdentDistrib bumpWitness n of their average, no dependence restriction, no independence assumption hidden. Actual tail excess upper mean minus t ≤2δ² follows derivative inequality plus integration by parts and actual restricted measure conversion; n*2δ²<δ. MWWContact proves hinge gap identity, expected contact to a.e. synchronization, actual distribution transport and support bound b−t≤n(hi−t), takes b=1. This contradicts strict δ bound. No hypothesis requiring full equality of conditional laws or unproven normalization remains. The theorem is the complete fixed-law identical-marginal all-n smooth bump obstruction, not the eventual equality positive bounded density theorem or stronger endpoint-positive conjecture. Source Mao–Wang–Wang arXiv1811.11981 §2 vague sufficient smoothness speculation; strict log-concavity and smoothness alone insufficient, not a claim disallowing positive uniform lower endpoint bounds. Original prose prior/novelty attribution remains separate.

## Actual standalone importer transcript

MWW.hinge_split (t x : ℝ) : MWW.hinge t x - MWW.hinge x t = x - t
'MWW.hinge_split' depends on axioms: [propext, Classical.choice, Quot.sound]
MWW.hinge_gap_identity {n : ℕ} (hn : 0 < n) (t : ℝ) (x : Fin n → ℝ) :
  MWW.gap t x = min (∑ i, MWW.hinge t (x i)) (∑ i, MWW.hinge (x i) t)
'MWW.hinge_gap_identity' depends on axioms: [propext, Classical.choice, Quot.sound]
MWW.gap_nonneg {n : ℕ} (hn : 0 < n) (t : ℝ) (x : Fin n → ℝ) : 0 ≤ MWW.gap t x
'MWW.gap_nonneg' depends on axioms: [propext, Classical.choice, Quot.sound]
MWW.gap_zero_synchronizes {n : ℕ} (hn : 0 < n) (t : ℝ) (x : Fin n → ℝ) (hg : MWW.gap t x = 0) (i j : Fin n)
  (hi : t < x i) : t ≤ x j
'MWW.gap_zero_synchronizes' depends on axioms: [propext, Classical.choice, Quot.sound]
MWW.upper_support_bound_pointwise {n : ℕ} (hn : 0 < n) (t lo hi : ℝ) (hlo : lo ≤ t) (hhi : t ≤ hi) (x : Fin n → ℝ)
  (hg : MWW.gap t x = 0) (ha : MWW.average x = lo ∨ MWW.average x = hi) (i : Fin n) : x i ≤ t + ↑n * (hi - t)
'MWW.upper_support_bound_pointwise' depends on axioms: [propext, Classical.choice, Quot.sound]
MWW.integrable_hinge.{u_1} {Ω : Type u_1} [MeasurableSpace Ω] {μ : MeasureTheory.Measure Ω}
  [MeasureTheory.IsFiniteMeasure μ] {X : Ω → ℝ} (hX : MeasureTheory.Integrable X μ) (t : ℝ) :
  MeasureTheory.Integrable (fun ω => MWW.hinge t (X ω)) μ
'MWW.integrable_hinge' depends on axioms: [propext, Classical.choice, Quot.sound]
MWW.integrable_average.{u_1} {Ω : Type u_1} [MeasurableSpace Ω] {μ : MeasureTheory.Measure Ω} {n : ℕ}
  (X : Fin n → Ω → ℝ) (hX : ∀ (i : Fin n), MeasureTheory.Integrable (X i) μ) :
  MeasureTheory.Integrable (fun ω => MWW.average fun i => X i ω) μ
'MWW.integrable_average' depends on axioms: [propext, Classical.choice, Quot.sound]
MWW.expected_hinge_contact_zero.{u_1} {Ω : Type u_1} [MeasurableSpace Ω] {μ : MeasureTheory.Measure Ω}
  [MeasureTheory.IsFiniteMeasure μ] {n : ℕ} (hn : 0 < n) (t : ℝ) (X : Fin n → Ω → ℝ)
  (hX : ∀ (i : Fin n), MeasureTheory.Integrable (X i) μ)
  (hcontact : ∑ i, ∫ (ω : Ω), MWW.hinge t (X i ω) ∂μ = ↑n * ∫ (ω : Ω), MWW.hinge t (MWW.average fun i => X i ω) ∂μ) :
  ∀ᵐ (ω : Ω) ∂μ, (MWW.gap t fun i => X i ω) = 0
'MWW.expected_hinge_contact_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
MWW.expected_hinge_contact_sync.{u_1} {Ω : Type u_1} [MeasurableSpace Ω] {μ : MeasureTheory.Measure Ω}
  [MeasureTheory.IsFiniteMeasure μ] {n : ℕ} (hn : 0 < n) (t : ℝ) (X : Fin n → Ω → ℝ)
  (hX : ∀ (i : Fin n), MeasureTheory.Integrable (X i) μ)
  (hcontact : ∑ i, ∫ (ω : Ω), MWW.hinge t (X i ω) ∂μ = ↑n * ∫ (ω : Ω), MWW.hinge t (MWW.average fun i => X i ω) ∂μ)
  (hatomless : ∀ (i : Fin n), ∀ᵐ (ω : Ω) ∂μ, X i ω ≠ t) : ∀ᵐ (ω : Ω) ∂μ, ∀ (i j : Fin n), t < X i ω ↔ t < X j ω
'MWW.expected_hinge_contact_sync' depends on axioms: [propext, Classical.choice, Quot.sound]
MWW.expected_contact_forces_upper_support.{u_1} {Ω : Type u_1} [MeasurableSpace Ω] {μ : MeasureTheory.Measure Ω}
  [MeasureTheory.IsFiniteMeasure μ] {n : ℕ} (hn : 0 < n) (t lo hi : ℝ) (hlo : lo ≤ t) (hhi : t ≤ hi) (X : Fin n → Ω → ℝ)
  (hX : ∀ (i : Fin n), MeasureTheory.Integrable (X i) μ)
  (hcontact : ∑ i, ∫ (ω : Ω), MWW.hinge t (X i ω) ∂μ = ↑n * ∫ (ω : Ω), MWW.hinge t (MWW.average fun i => X i ω) ∂μ)
  (ha : ∀ᵐ (ω : Ω) ∂μ, (MWW.average fun i => X i ω) = lo ∨ (MWW.average fun i => X i ω) = hi) :
  ∀ᵐ (ω : Ω) ∂μ, ∀ (i : Fin n), X i ω ≤ t + ↑n * (hi - t)
'MWW.expected_contact_forces_upper_support' depends on axioms: [propext, Classical.choice, Quot.sound]
MWW.contact_tail_necessary.{u_1} {Ω : Type u_1} [MeasurableSpace Ω] {μ : MeasureTheory.Measure Ω}
  [MeasureTheory.IsFiniteMeasure μ] {n : ℕ} (hn : 0 < n) (t lo hi b : ℝ) (hlo : lo ≤ t) (hhi : t ≤ hi)
  (X : Fin n → Ω → ℝ) (hX : ∀ (i : Fin n), MeasureTheory.Integrable (X i) μ)
  (hcontact : ∑ i, ∫ (ω : Ω), MWW.hinge t (X i ω) ∂μ = ↑n * ∫ (ω : Ω), MWW.hinge t (MWW.average fun i => X i ω) ∂μ)
  (ha : ∀ᵐ (ω : Ω) ∂μ, (MWW.average fun i => X i ω) = lo ∨ (MWW.average fun i => X i ω) = hi) (i : Fin n)
  (hsup : ∀ c < b, μ {ω | c < X i ω} ≠ 0) : b - t ≤ ↑n * (hi - t)
'MWW.contact_tail_necessary' depends on axioms: [propext, Classical.choice, Quot.sound]
MWW.measurable_hinge (t : ℝ) : Measurable (MWW.hinge t)
'MWW.measurable_hinge' depends on axioms: [propext, Classical.choice, Quot.sound]
MWW.two_point_hinge_contact.{u_1} {Ω : Type u_1} [MeasurableSpace Ω] {μ : MeasureTheory.Measure Ω}
  [MeasureTheory.IsFiniteMeasure μ] (Z : Ω → ℝ) (hZ : Measurable Z) (hZi : MeasureTheory.Integrable Z μ) (t lo hi : ℝ)
  (hlo : lo ≤ t) (hhi : t ≤ hi) (hm : ∫ (ω : Ω) in {ω | t < Z ω}, Z ω ∂μ = μ.real {ω | t < Z ω} * hi) :
  ∫ (ω : Ω), MWW.hinge t (MWW.twoPoint Z t lo hi ω) ∂μ = ∫ (ω : Ω), MWW.hinge t (Z ω) ∂μ
'MWW.two_point_hinge_contact' depends on axioms: [propext, Classical.choice, Quot.sound]
MWW.distribution_contact_and_support_necessity.{u_1, u_2} {Ω : Type u_1} {Ω' : Type u_2} [MeasurableSpace Ω]
  [MeasurableSpace Ω'] {μ : MeasureTheory.Measure Ω} {ν : MeasureTheory.Measure Ω'} [MeasureTheory.IsFiniteMeasure μ]
  [MeasureTheory.IsFiniteMeasure ν] {n : ℕ} (hn : 0 < n) (Z : Ω → ℝ) (hZ : Measurable Z)
  (hZi : MeasureTheory.Integrable Z μ) (t lo hi b : ℝ) (hlo : lo ≤ t) (hhi : t ≤ hi)
  (hm : ∫ (ω : Ω) in {ω | t < Z ω}, Z ω ∂μ = μ.real {ω | t < Z ω} * hi) (hsup : ∀ c < b, μ {ω | c < Z ω} ≠ 0)
  (X : Fin n → Ω' → ℝ) (hX : ∀ (i : Fin n), ProbabilityTheory.IdentDistrib Z (X i) μ ν)
  (hY : ProbabilityTheory.IdentDistrib (MWW.twoPoint Z t lo hi) (fun ω => MWW.average fun i => X i ω) μ ν) :
  b - t ≤ ↑n * (hi - t)
'MWW.distribution_contact_and_support_necessity' depends on axioms: [propext, Classical.choice, Quot.sound]
MWW.conditional_jensen_mean.{u_1} {Ω : Type u_1} [MeasurableSpace Ω] {μ : MeasureTheory.Measure Ω}
  [MeasureTheory.IsFiniteMeasure μ] (Z : Ω → ℝ) (hZ : MeasureTheory.Integrable Z μ) (A : Set Ω) (hA : μ A ≠ 0) (m : ℝ)
  (hm : ∫ (ω : Ω) in A, Z ω ∂μ = μ.real A * m) (φ : ℝ → ℝ) (hφ : ConvexOn ℝ Set.univ φ) (hφc : Continuous φ)
  (hφi : MeasureTheory.Integrable (φ ∘ Z) μ) : μ.real A * φ m ≤ ∫ (ω : Ω) in A, φ (Z ω) ∂μ
'MWW.conditional_jensen_mean' depends on axioms: [propext, Classical.choice, Quot.sound]
MWW.two_point_convex_order.{u_1} {Ω : Type u_1} [MeasurableSpace Ω] {μ : MeasureTheory.Measure Ω}
  [MeasureTheory.IsFiniteMeasure μ] (Z : Ω → ℝ) (hZ : Measurable Z) (hZi : MeasureTheory.Integrable Z μ) (t lo hi : ℝ)
  (hlo0 : μ {ω | Z ω ≤ t} ≠ 0) (hhi0 : μ {ω | t < Z ω} ≠ 0)
  (hlo : ∫ (ω : Ω) in {ω | Z ω ≤ t}, Z ω ∂μ = μ.real {ω | Z ω ≤ t} * lo)
  (hhi : ∫ (ω : Ω) in {ω | t < Z ω}, Z ω ∂μ = μ.real {ω | t < Z ω} * hi) (φ : ℝ → ℝ) (hφ : ConvexOn ℝ Set.univ φ)
  (hφc : Continuous φ) (hφi : MeasureTheory.Integrable (φ ∘ Z) μ) :
  ∫ (ω : Ω), φ (MWW.twoPoint Z t lo hi ω) ∂μ ≤ ∫ (ω : Ω), φ (Z ω) ∂μ
'MWW.two_point_convex_order' depends on axioms: [propext, Classical.choice, Quot.sound]
MWW.bump_smooth (n : ℕ∞) : ContDiff ℝ (↑n) MWW.bump
'MWW.bump_smooth' depends on axioms: [propext, Classical.choice, Quot.sound]
MWW.bump_nonneg (x : ℝ) : 0 ≤ MWW.bump x
'MWW.bump_nonneg' depends on axioms: [propext, Classical.choice, Quot.sound]
MWW.bump_pos {x : ℝ} (hx : 0 < x) (hx' : x < 1) : 0 < MWW.bump x
'MWW.bump_pos' depends on axioms: [propext, Classical.choice, Quot.sound]
MWW.bump_eq_exp {x : ℝ} (hx : 0 < x) (hx' : x < 1) : MWW.bump x = Real.exp (-1 / x - 1 / (1 - x))
'MWW.bump_eq_exp' depends on axioms: [propext, Classical.choice, Quot.sound]
MWW.bump_zero_outside {x : ℝ} (h : x ≤ 0 ∨ 1 ≤ x) : MWW.bump x = 0
'MWW.bump_zero_outside' depends on axioms: [propext, Classical.choice, Quot.sound]
MWW.bump_continuous : Continuous MWW.bump
'MWW.bump_continuous' depends on axioms: [propext, Classical.choice, Quot.sound]
MWW.bump_derivative_continuous : Continuous (deriv MWW.bump)
'MWW.bump_derivative_continuous' depends on axioms: [propext, Classical.choice, Quot.sound]
MWW.bump_has_deriv (x : ℝ) : HasDerivAt MWW.bump (deriv MWW.bump x) x
'MWW.bump_has_deriv' depends on axioms: [propext, Classical.choice, Quot.sound]
MWW.bump_interior_derivative {x : ℝ} (hx : 0 < x) (hx' : x < 1) :
  deriv MWW.bump x = MWW.bump x * (1 / x ^ 2 - 1 / (1 - x) ^ 2)
'MWW.bump_interior_derivative' depends on axioms: [propext, Classical.choice, Quot.sound]
MWW.bump_derivative_upper_tail (δ : ℝ) (hδ : 0 < δ) (hδ' : δ ≤ 1 / 3) (x : ℝ) (hx : x ∈ Set.Icc (1 - δ) 1) :
  deriv MWW.bump x ≤ -(1 / (2 * δ ^ 2)) * MWW.bump x
'MWW.bump_derivative_upper_tail' depends on axioms: [propext, Classical.choice, Quot.sound]
MWW.bump_tail_residual_integral (δ : ℝ) (hδ : 0 < δ) (hδ' : δ ≤ 1 / 3) :
  ∫ (x : ℝ) in 1 - δ..1, (x - (1 - δ)) * MWW.bump x ≤ 2 * δ ^ 2 * ∫ (x : ℝ) in 1 - δ..1, MWW.bump x
'MWW.bump_tail_residual_integral' depends on axioms: [propext, Classical.choice, Quot.sound]
MWW.bump_compact : HasCompactSupport MWW.bump
'MWW.bump_compact' depends on axioms: [propext, Classical.choice, Quot.sound]
MWW.bump_integrable : MeasureTheory.Integrable MWW.bump MeasureTheory.volume
'MWW.bump_integrable' depends on axioms: [propext, Classical.choice, Quot.sound]
MWW.bump_norm_pos : 0 < MWW.bumpNorm
'MWW.bump_norm_pos' depends on axioms: [propext, Classical.choice, Quot.sound]
MWW.density_nonneg (x : ℝ) : 0 ≤ MWW.bumpDensity x
'MWW.density_nonneg' depends on axioms: [propext, Classical.choice, Quot.sound]
MWW.density_pos {x : ℝ} (hx : 0 < x) (hx' : x < 1) : 0 < MWW.bumpDensity x
'MWW.density_pos' depends on axioms: [propext, Classical.choice, Quot.sound]
MWW.density_zero_outside {x : ℝ} (hx : x ≤ 0 ∨ 1 ≤ x) : MWW.bumpDensity x = 0
'MWW.density_zero_outside' depends on axioms: [propext, Classical.choice, Quot.sound]
MWW.density_smooth (n : ℕ∞) : ContDiff ℝ (↑n) MWW.bumpDensity
'MWW.density_smooth' depends on axioms: [propext, Classical.choice, Quot.sound]
MWW.density_integrable : MeasureTheory.Integrable MWW.bumpDensity MeasureTheory.volume
'MWW.density_integrable' depends on axioms: [propext, Classical.choice, Quot.sound]
MWW.density_integral : ∫ (x : ℝ), MWW.bumpDensity x = 1
'MWW.density_integral' depends on axioms: [propext, Classical.choice, Quot.sound]
MWW.bumpLaw_probability : MeasureTheory.IsProbabilityMeasure MWW.bumpLaw
'MWW.bumpLaw_probability' depends on axioms: [propext, Classical.choice, Quot.sound]
MWW.density_measurable : Measurable MWW.bumpDensity
'MWW.density_measurable' depends on axioms: [propext, Classical.choice, Quot.sound]
MWW.bumpLaw_set_integral (g : ℝ → ℝ) (A : Set ℝ) (hA : MeasurableSet A) :
  ∫ (x : ℝ) in A, g x ∂MWW.bumpLaw = ∫ (x : ℝ) in A, MWW.bumpDensity x * g x
'MWW.bumpLaw_set_integral' depends on axioms: [propext, Classical.choice, Quot.sound]
MWW.bumpLaw_mass (A : Set ℝ) (hA : MeasurableSet A) : MWW.bumpLaw.real A = ∫ (x : ℝ) in A, MWW.bumpDensity x
'MWW.bumpLaw_mass' depends on axioms: [propext, Classical.choice, Quot.sound]
MWW.bumpLaw_id_integrable : MeasureTheory.Integrable (fun x => x) MWW.bumpLaw
'MWW.bumpLaw_id_integrable' depends on axioms: [propext, Classical.choice, Quot.sound]
MWW.bumpLaw_upper_tail_mass_pos (t : ℝ) (ht : t < 1) : 0 < MWW.bumpLaw.real (Set.Ioi t)
'MWW.bumpLaw_upper_tail_mass_pos' depends on axioms: [propext, Classical.choice, Quot.sound]
MWW.bumpLaw_lower_tail_mass_pos (t : ℝ) (ht : 0 < t) : 0 < MWW.bumpLaw.real (Set.Iic t)
'MWW.bumpLaw_lower_tail_mass_pos' depends on axioms: [propext, Classical.choice, Quot.sound]
MWW.tail_integral_cutoff (f : ℝ → ℝ) (t : ℝ) (h : ∀ (x : ℝ), 1 < x → f x = 0) :
  ∫ (x : ℝ) in Set.Ioi t, f x = ∫ (x : ℝ) in Set.Ioc t 1, f x
'MWW.tail_integral_cutoff' depends on axioms: [propext, Classical.choice, Quot.sound]
MWW.bumpLaw_tail_residual (δ : ℝ) (hδ : 0 < δ) (hδ' : δ ≤ 1 / 3) :
  ∫ (x : ℝ) in Set.Ioi (1 - δ), x - (1 - δ) ∂MWW.bumpLaw ≤ 2 * δ ^ 2 * MWW.bumpLaw.real (Set.Ioi (1 - δ))
'MWW.bumpLaw_tail_residual' depends on axioms: [propext, Classical.choice, Quot.sound]
MWW.actual_upperMean (t : ℝ) (ht : t < 1) :
  ∫ (x : ℝ) in Set.Ioi t, x ∂MWW.bumpLaw = MWW.bumpLaw.real (Set.Ioi t) * MWW.upperMean t
'MWW.actual_upperMean' depends on axioms: [propext, Classical.choice, Quot.sound]
MWW.actual_lowerMean (t : ℝ) (ht : 0 < t) :
  ∫ (x : ℝ) in Set.Iic t, x ∂MWW.bumpLaw = MWW.bumpLaw.real (Set.Iic t) * MWW.lowerMean t
'MWW.actual_lowerMean' depends on axioms: [propext, Classical.choice, Quot.sound]
MWW.lowerMean_le (t : ℝ) (ht : 0 < t) : MWW.lowerMean t ≤ t
'MWW.lowerMean_le' depends on axioms: [propext, Classical.choice, Quot.sound]
MWW.upperMean_ge (t : ℝ) (ht : t < 1) : t ≤ MWW.upperMean t
'MWW.upperMean_ge' depends on axioms: [propext, Classical.choice, Quot.sound]
MWW.upperMean_residual (δ : ℝ) (hδ : 0 < δ) (hδ' : δ ≤ 1 / 3) : MWW.upperMean (1 - δ) - (1 - δ) ≤ 2 * δ ^ 2
'MWW.upperMean_residual' depends on axioms: [propext, Classical.choice, Quot.sound]
MWW.bumpLaw_continuous_integrable (φ : ℝ → ℝ) (hφ : Continuous φ) : MeasureTheory.Integrable φ MWW.bumpLaw
'MWW.bumpLaw_continuous_integrable' depends on axioms: [propext, Classical.choice, Quot.sound]
MWW.delta_properties (n : ℕ) :
  0 < MWW.delta n ∧ MWW.delta n ≤ 1 / 3 ∧ 0 < MWW.cutoff n ∧ MWW.cutoff n < 1 ∧ ↑n * (2 * MWW.delta n ^ 2) < MWW.delta n
'MWW.delta_properties' depends on axioms: [propext, Classical.choice, Quot.sound]
MWW.bumpWitness_convex_order (n : ℕ) (φ : ℝ → ℝ) (hφ : ConvexOn ℝ Set.univ φ) :
  ∫ (x : ℝ), φ (MWW.bumpWitness n x) ∂MWW.bumpLaw ≤ ∫ (x : ℝ), φ x ∂MWW.bumpLaw
'MWW.bumpWitness_convex_order' depends on axioms: [propext, Classical.choice, Quot.sound]
MWW.bumpWitness_not_realizable.{u_1} {Ω : Type u_1} [MeasurableSpace Ω] (ν : MeasureTheory.Measure Ω)
  [MeasureTheory.IsProbabilityMeasure ν] (n : ℕ) (hn : 0 < n) (X : Fin n → Ω → ℝ)
  (hX : ∀ (i : Fin n), ProbabilityTheory.IdentDistrib id (X i) MWW.bumpLaw ν) :
  ¬ProbabilityTheory.IdentDistrib (MWW.bumpWitness n) (fun ω => MWW.average fun i => X i ω) MWW.bumpLaw ν
'MWW.bumpWitness_not_realizable' depends on axioms: [propext, Classical.choice, Quot.sound]
MWW.log_density_formula {x : ℝ} (hx : 0 < x) (hx' : x < 1) :
  Real.log (MWW.bumpDensity x) = -1 / x - 1 / (1 - x) - Real.log MWW.bumpNorm
'MWW.log_density_formula' depends on axioms: [propext, Classical.choice, Quot.sound]
MWW.log_density_first_derivative {x : ℝ} (hx : 0 < x) (hx' : x < 1) :
  deriv (fun y => Real.log (MWW.bumpDensity y)) x = 1 / x ^ 2 - 1 / (1 - x) ^ 2
'MWW.log_density_first_derivative' depends on axioms: [propext, Classical.choice, Quot.sound]
MWW.log_density_second_derivative {x : ℝ} (hx : 0 < x) (hx' : x < 1) :
  deriv (deriv fun y => Real.log (MWW.bumpDensity y)) x = -2 / x ^ 3 - 2 / (1 - x) ^ 3
'MWW.log_density_second_derivative' depends on axioms: [propext, Classical.choice, Quot.sound]
MWW.bump_strict_log_concavity : StrictConcaveOn ℝ (Set.Ioo 0 1) fun x => Real.log (MWW.bumpDensity x)
'MWW.bump_strict_log_concavity' depends on axioms: [propext, Classical.choice, Quot.sound]
MWW.bumpLaw_noAtoms : MeasureTheory.NoAtoms MWW.bumpLaw
'MWW.bumpLaw_noAtoms' depends on axioms: [propext, Classical.choice, Quot.sound]
MWW.bumpLaw_supported : ∀ᵐ (x : ℝ) ∂MWW.bumpLaw, x ∈ Set.Ioo 0 1
'MWW.bumpLaw_supported' depends on axioms: [propext, Classical.choice, Quot.sound]
MWW.bumpWitness_measurable (n : ℕ) : Measurable (MWW.bumpWitness n)
'MWW.bumpWitness_measurable' depends on axioms: [propext, Classical.choice, Quot.sound]


