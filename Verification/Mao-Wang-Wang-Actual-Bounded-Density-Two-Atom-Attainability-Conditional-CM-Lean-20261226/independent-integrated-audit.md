# MWW actual positive two-atom local law: independent exact semantic and kernel audit

26 December 2026. PASS. I did not author the Lean modules. Independently previously audited the prose local criterion and bounded-density positive argument; this verification is specific to the actual formal theorem, which retains a credited complete mixability premise.

## Exact sources and replay

Frozen `MWWSelectorLaw.lean` (20474 bytes) SHA256 319ba190258204de29957d785f10d9352c4949e08a60ba4f4e6599e01b2fb408, exact bytes read from durable note and hashed independently. Staged prior source `MWWSelector.lean` 27039 bytes SHA256 23860162fe19b8b0c9ddaefe04cde43a6adad37a7265a56e975855d389cff838. Integrated `Check.lean` 4980 bytes SHA256 5685f7b7c37253e730ae2c6c37dd01f3167fd5189c1e0129ffad0751e2e024f0. All match identical fresh-root source files, shell sha256sum performed independently.

Actual pinned Lean4.30.0-rc1 (714601baf118066cbf3f282361339c6d06665b2a) and Mathlib pinned a090f46da78e9af11fee348cd7ee47bf8dd219d2 deps. Independently elaborated full exact frozen second source by stdin against earlier actual object directory local temporary path EXIT0, all 21 new printed axioms standard propext, Classical.choice, Quot.sound only. Then independently ran standalone importer of exact integrated Check against actual fresh root build local temporary path both module logs EXIT0, MWWSelector.olean SHA f7181be4e6555b92b79968250b6906547efc119497dba4381adb35fad6f5aca2 and MWWSelectorLaw.olean SHA4bdbd2a3b24e4be8ff3074df43a5c000a9da069bd707515aae35a2a47af2cfd0. Independent process EXIT0, 58 axiom reports, all standard only. No additional axioms or placeholders; no clean independent public checkout claimed yet.

## Semantic scope

The first module's selector is actual Lebesgue-integrable, measurable weight w supported on a nontrivial interval in (0,1], takes values between h/2 and h on support, also remainder 1_{(0,1]}−w has the same good shape. It proves explicit two-stage left-small-mass selector via continuous intermediate-value and right-small-complement reflection (all p∈(0,1)), exact integral mass p and weighted quantile mean px, and remainder mass1−p and mean (1−p)y. Final sufficient scalar conditions mean px+(1−p)y=Q(q,1) and actual quantile put integral inequality at q(p), x≤y. Convex-order contraction implies those conditions in prose, but formal result uses the explicit sufficient tests, not a full convex-order type.

The second module implements actual rank via sup of {u∈[0,1]:q(u)≤z}, monotonic measurable, inverse rank(q(u))=u for strict q and u∈[0,1]. physicalWeight W(z)=w(rank(q,z)) times indicator (q(0),q(1)], continuous strict q maps left-open right-closed support interval exactly to physical interval (l,r]; ratio h/2..h inherited pointwise, zero outside. unitLaw is actual volume.restrict(Ioc 0 1) probability; quantileLaw q=Measure.map q unitLaw; weightedLaw=map q(unitLaw.withDensity ofReal w). Exact physical law identity weightedLaw=(quantileLaw q).withDensity(ofReal W) established via set-lintegral map, actual nonnegative density measure. Given base density F=q_*unitLaw=volume.withDensity(ofReal f), nonnegative measurable f, and m≤f≤M a.e. on actual support, normalizedWeighted=(ofReal p)^{-1} weightedLaw has actual density g=fW/p. Probability, total mass p for unnormalized weighting, and actual first moment =x for normalized law follow from exact mass/mean integrals. No surrogate measure or formal abstract coupling unlinked to law. The support lower m/(2M(r−l)) is actual a.e. Lebesgue inequality: on support fW≥mh/2 and mass p≤MhL, L=r−l positive; outside g=0 pointwise. Condition 6M≤nm gives g≥3/(nL) directional inequality correct.

MixableBy n F x is actual probability measure on Fin n→ℝ with each coordinate pushforward F and a.e. arithmetic coordinate average x. DensityCM n is a Prop premise, not axiom declaration and not proved in these modules; it explicitly quantifies all measurable nonnegative g supported on (l,r] pointwise, density≥3/(nL) Lebesgue-a.e. there, probability withDensity, concludes MixableBy n at its integrated mean. Credited Puccetti–Wang–Wang *Complete mixability and asymptotic equivalence of worst-possible VaR and ES estimates*, Thm3.4, https://sas.uwaterloo.ca/~wang/papers/2013Puccetti-Wang-Wang-IME.pdf . Original bound is pointwise density on [a,b]; a.e. variant follows choosing representative equal to bound on null exceptional subset and endpoints, same probability law. Actual Lean code assumes hCM; no compilation of PWW theorem itself. n positive and n≥6M/m for target guarantees size≥6 whenever m≤M and nontrivial support.

selector_mixture combines normalized two conditional laws from hCM with weights p and 1−p using actual measure addition/scalar operations: resulting K is probability, coordinate measure maps exact quantileLaw by weighted split, and average map equals ofReal(p) • dirac x + ofReal(1−p) • dirac y. Actual final theorem bounded_density_two_atom_attainability universally quantifies n>0 with 6M≤nm, continuous StrictMono q on R and actual quantile law density relationship, p∈(0,1), x≤y, exact scalar mean and put test. This covers identical marginals bounded density two-component target, including x=y at interior p. It does not derive that every arbitrary bounded positive density law has such an extended globally strict continuous q (straightforward external quantile argument), does not prove hCM or one-atom p=0/1 directly, and does not formalize general local criterion iff or arbitrary target mixture/weak compactness proof. All those pieces outside this formal result. No first novelty/priority claim.

## Actual independent integrated importer transcript

MWWSelector.step_measurable (c : ℝ) : Measurable (MWWSelector.step c)
'MWWSelector.step_measurable' depends on axioms: [propext, Classical.choice, Quot.sound]
MWWSelector.step_nonneg (c u : ℝ) : 0 ≤ MWWSelector.step c u
'MWWSelector.step_nonneg' depends on axioms: [propext, Classical.choice, Quot.sound]
MWWSelector.step_le_one (c u : ℝ) : MWWSelector.step c u ≤ 1
'MWWSelector.step_le_one' depends on axioms: [propext, Classical.choice, Quot.sound]
MWWSelector.step_of_inside (c u : ℝ) (h : 0 < u ∧ u ≤ c) : MWWSelector.step c u = 1
'MWWSelector.step_of_inside' depends on axioms: [propext, Classical.choice, Quot.sound]
MWWSelector.step_of_outside (c u : ℝ) (h : ¬(0 < u ∧ u ≤ c)) : MWWSelector.step c u = 0
'MWWSelector.step_of_outside' depends on axioms: [propext, Classical.choice, Quot.sound]
MWWSelector.step_integrable (c : ℝ) : MeasureTheory.Integrable (MWWSelector.step c) MeasureTheory.volume
'MWWSelector.step_integrable' depends on axioms: [propext, Classical.choice, Quot.sound]
MWWSelector.step_mass (c : ℝ) (hc : 0 ≤ c) : ∫ (u : ℝ), MWWSelector.step c u = c
'MWWSelector.step_mass' depends on axioms: [propext, Classical.choice, Quot.sound]
MWWSelector.Q_continuous (q : ℝ → ℝ) (hq : Continuous q) : Continuous (MWWSelector.Q q)
'MWWSelector.Q_continuous' depends on axioms: [propext, Classical.choice, Quot.sound]
MWWSelector.step_weight_integrable (q : ℝ → ℝ) (hq : Continuous q) (c : ℝ) :
  MeasureTheory.Integrable (fun u => q u * MWWSelector.step c u) MeasureTheory.volume
'MWWSelector.step_weight_integrable' depends on axioms: [propext, Classical.choice, Quot.sound]
MWWSelector.step_weight_integral (q : ℝ → ℝ) (c : ℝ) (hc : 0 ≤ c) :
  ∫ (u : ℝ), q u * MWWSelector.step c u = MWWSelector.Q q c
'MWWSelector.step_weight_integral' depends on axioms: [propext, Classical.choice, Quot.sound]
MWWSelector.first_properties (p d : ℝ) (hp : 0 < p) (hp' : p ≤ 1 / 2) (hd : 0 ≤ d) (hd' : d ≤ p) :
  MWWSelector.GoodWeight (MWWSelector.first p d) ∧
    MWWSelector.GoodWeight (MWWSelector.remainder (MWWSelector.first p d)) ∧
      Measurable (MWWSelector.first p d) ∧
        MeasureTheory.Integrable (MWWSelector.first p d) MeasureTheory.volume ∧ ∫ (u : ℝ), MWWSelector.first p d u = p
'MWWSelector.first_properties' depends on axioms: [propext, Classical.choice, Quot.sound]
MWWSelector.first_moment (q : ℝ → ℝ) (hq : Continuous q) (p d : ℝ) (hp : 0 < p) (hd : 0 ≤ d) (hd' : d ≤ p) :
  ∫ (u : ℝ), q u * MWWSelector.first p d u = (MWWSelector.Q q (p - d) + MWWSelector.Q q (p + d)) / 2
'MWWSelector.first_moment' depends on axioms: [propext, Classical.choice, Quot.sound]
MWWSelector.second_properties (p c : ℝ) (hp : 0 < p) (hc : 2 * p ≤ c) (hc' : c ≤ 1) :
  MWWSelector.GoodWeight (MWWSelector.second p c) ∧
    MWWSelector.GoodWeight (MWWSelector.remainder (MWWSelector.second p c)) ∧
      Measurable (MWWSelector.second p c) ∧
        MeasureTheory.Integrable (MWWSelector.second p c) MeasureTheory.volume ∧ ∫ (u : ℝ), MWWSelector.second p c u = p
'MWWSelector.second_properties' depends on axioms: [propext, Classical.choice, Quot.sound]
MWWSelector.second_moment (q : ℝ → ℝ) (c p : ℝ) (hc : 0 ≤ c) :
  ∫ (u : ℝ), q u * MWWSelector.second p c u = p / c * MWWSelector.Q q c
'MWWSelector.second_moment' depends on axioms: [propext, Classical.choice, Quot.sound]
MWWSelector.good_nonneg {w : ℝ → ℝ} (hw : MWWSelector.GoodWeight w) (u : ℝ) : 0 ≤ w u
'MWWSelector.good_nonneg' depends on axioms: [propext, Classical.choice, Quot.sound]
MWWSelector.good_supported {w : ℝ → ℝ} (hw : MWWSelector.GoodWeight w) (u : ℝ) (hu : u ∉ Set.Ioc 0 1) : w u = 0
'MWWSelector.good_supported' depends on axioms: [propext, Classical.choice, Quot.sound]
MWWSelector.good_weight_integrable (q : ℝ → ℝ) (hq : Continuous q) (w : ℝ → ℝ) (hw : MWWSelector.GoodWeight w)
  (hm : Measurable w) : MeasureTheory.Integrable (fun u => q u * w u) MeasureTheory.volume
'MWWSelector.good_weight_integrable' depends on axioms: [propext, Classical.choice, Quot.sound]
MWWSelector.selectors_from_regimes (q : ℝ → ℝ) (hq : Continuous q) (p x : ℝ) (w : ℝ → ℝ)
  (h :
    MWWSelector.GoodWeight w ∧
      MWWSelector.GoodWeight (MWWSelector.remainder w) ∧
        Measurable w ∧ MeasureTheory.Integrable w MeasureTheory.volume ∧ ∫ (u : ℝ), w u = p)
  (hm : ∫ (u : ℝ), q u * w u = p * x) : MWWSelector.Selector q p x w
'MWWSelector.selectors_from_regimes' depends on axioms: [propext, Classical.choice, Quot.sound]
MWWSelector.selector_path_exists (q : ℝ → ℝ) (hq : Continuous q) (p x : ℝ) (hp : 0 < p) (hp' : p ≤ 1 / 2)
  (hxlo : MWWSelector.Q q p ≤ p * x) (hxhi : p * x ≤ p * MWWSelector.Q q 1) : ∃ w, MWWSelector.Selector q p x w
'MWWSelector.selector_path_exists' depends on axioms: [propext, Classical.choice, Quot.sound]
MWWSelector.selector_remainder_moments (q : ℝ → ℝ) (hq : Continuous q) (p x y : ℝ) (w : ℝ → ℝ)
  (hw : MWWSelector.Selector q p x w) (hmean : p * x + (1 - p) * y = MWWSelector.Q q 1) :
  ∫ (u : ℝ), MWWSelector.remainder w u = 1 - p ∧ ∫ (u : ℝ), q u * MWWSelector.remainder w u = (1 - p) * y
'MWWSelector.selector_remainder_moments' depends on axioms: [propext, Classical.choice, Quot.sound]
MWWSelector.rightStep_exact (c : ℝ) (hc : 0 ≤ c) (hc' : c ≤ 1) (u : ℝ) :
  MWWSelector.rightStep c u = (Set.Ioc (1 - c) 1).indicator (fun x => 1) u
'MWWSelector.rightStep_exact' depends on axioms: [propext, Classical.choice, Quot.sound]
MWWSelector.rightStep_nonneg (c : ℝ) (hc : 0 ≤ c) (hc' : c ≤ 1) (u : ℝ) : 0 ≤ MWWSelector.rightStep c u
'MWWSelector.rightStep_nonneg' depends on axioms: [propext, Classical.choice, Quot.sound]
MWWSelector.rightStep_le_one (c : ℝ) (hc : 0 ≤ c) (hc' : c ≤ 1) (u : ℝ) : MWWSelector.rightStep c u ≤ 1
'MWWSelector.rightStep_le_one' depends on axioms: [propext, Classical.choice, Quot.sound]
MWWSelector.rightStep_integrable (c : ℝ) : MeasureTheory.Integrable (MWWSelector.rightStep c) MeasureTheory.volume
'MWWSelector.rightStep_integrable' depends on axioms: [propext, Classical.choice, Quot.sound]
MWWSelector.rightStep_measurable (c : ℝ) : Measurable (MWWSelector.rightStep c)
'MWWSelector.rightStep_measurable' depends on axioms: [propext, Classical.choice, Quot.sound]
MWWSelector.rightStep_mass (c : ℝ) (hc' : c ≤ 1) : ∫ (u : ℝ), MWWSelector.rightStep c u = c
'MWWSelector.rightStep_mass' depends on axioms: [propext, Classical.choice, Quot.sound]
MWWSelector.rightStep_weight_integrable (q : ℝ → ℝ) (hq : Continuous q) (c : ℝ) :
  MeasureTheory.Integrable (fun u => q u * MWWSelector.rightStep c u) MeasureTheory.volume
'MWWSelector.rightStep_weight_integrable' depends on axioms: [propext, Classical.choice, Quot.sound]
MWWSelector.rightStep_weight_integral (q : ℝ → ℝ) (hq : Continuous q) (c : ℝ) (hc' : c ≤ 1) :
  ∫ (u : ℝ), q u * MWWSelector.rightStep c u = MWWSelector.Q q 1 - MWWSelector.Q q (1 - c)
'MWWSelector.rightStep_weight_integral' depends on axioms: [propext, Classical.choice, Quot.sound]
MWWSelector.rightFirst_properties (p d : ℝ) (hp : 0 < p) (hp' : p ≤ 1 / 2) (hd : 0 ≤ d) (hd' : d ≤ p) :
  MWWSelector.GoodWeight (MWWSelector.rightFirst p d) ∧
    MWWSelector.GoodWeight (MWWSelector.remainder (MWWSelector.rightFirst p d)) ∧
      Measurable (MWWSelector.rightFirst p d) ∧
        MeasureTheory.Integrable (MWWSelector.rightFirst p d) MeasureTheory.volume ∧
          ∫ (u : ℝ), MWWSelector.rightFirst p d u = p
'MWWSelector.rightFirst_properties' depends on axioms: [propext, Classical.choice, Quot.sound]
MWWSelector.rightFirst_moment (q : ℝ → ℝ) (hq : Continuous q) (p d : ℝ) (hp : 0 < p) (hp' : p ≤ 1 / 2) (hd : 0 ≤ d)
  (hd' : d ≤ p) :
  ∫ (u : ℝ), q u * MWWSelector.rightFirst p d u =
    MWWSelector.Q q 1 - (MWWSelector.Q q (1 - (p - d)) + MWWSelector.Q q (1 - (p + d))) / 2
'MWWSelector.rightFirst_moment' depends on axioms: [propext, Classical.choice, Quot.sound]
MWWSelector.rightSecond_properties (p c : ℝ) (hp : 0 < p) (hc : 2 * p ≤ c) (hc' : c ≤ 1) :
  MWWSelector.GoodWeight (MWWSelector.rightSecond p c) ∧
    MWWSelector.GoodWeight (MWWSelector.remainder (MWWSelector.rightSecond p c)) ∧
      Measurable (MWWSelector.rightSecond p c) ∧
        MeasureTheory.Integrable (MWWSelector.rightSecond p c) MeasureTheory.volume ∧
          ∫ (u : ℝ), MWWSelector.rightSecond p c u = p
'MWWSelector.rightSecond_properties' depends on axioms: [propext, Classical.choice, Quot.sound]
MWWSelector.rightSecond_moment (q : ℝ → ℝ) (hq : Continuous q) (c p : ℝ) (hc : c ≤ 1) :
  ∫ (u : ℝ), q u * MWWSelector.rightSecond p c u = p / c * (MWWSelector.Q q 1 - MWWSelector.Q q (1 - c))
'MWWSelector.rightSecond_moment' depends on axioms: [propext, Classical.choice, Quot.sound]
MWWSelector.upper_selector_path_exists (q : ℝ → ℝ) (hq : Continuous q) (p y : ℝ) (hp : 0 < p) (hp' : p ≤ 1 / 2)
  (hylo : p * MWWSelector.Q q 1 ≤ p * y) (hyhi : p * y ≤ MWWSelector.Q q 1 - MWWSelector.Q q (1 - p)) :
  ∃ w, MWWSelector.Selector q p y w
'MWWSelector.upper_selector_path_exists' depends on axioms: [propext, Classical.choice, Quot.sound]
MWWSelector.remainder_involution (w : ℝ → ℝ) : MWWSelector.remainder (MWWSelector.remainder w) = w
'MWWSelector.remainder_involution' depends on axioms: [propext, Classical.choice, Quot.sound]
MWWSelector.all_probabilities_selector (q : ℝ → ℝ) (hq : Continuous q) (p x y : ℝ) (hp : 0 < p) (hp' : p < 1)
  (hxy : x ≤ y) (hmean : p * x + (1 - p) * y = MWWSelector.Q q 1) (hxlo : MWWSelector.Q q p ≤ p * x) :
  ∃ w,
    MWWSelector.Selector q p x w ∧
      ∫ (u : ℝ), MWWSelector.remainder w u = 1 - p ∧ ∫ (u : ℝ), q u * MWWSelector.remainder w u = (1 - p) * y
'MWWSelector.all_probabilities_selector' depends on axioms: [propext, Classical.choice, Quot.sound]
MWWSelector.monotone_quantile_put (q : ℝ → ℝ) (hq : Continuous q) (hmono : Monotone q) (p : ℝ) (hp : 0 ≤ p)
  (hp' : p ≤ 1) : ∫ (u : ℝ) in 0..1, max (q p - q u) 0 = p * q p - MWWSelector.Q q p
'MWWSelector.monotone_quantile_put' depends on axioms: [propext, Classical.choice, Quot.sound]
MWWSelector.convex_order_put_implies_selector (q : ℝ → ℝ) (hq : Continuous q) (hmono : Monotone q) (p x y : ℝ)
  (hp : 0 < p) (hp' : p < 1) (hxy : x ≤ y) (hmean : p * x + (1 - p) * y = MWWSelector.Q q 1)
  (hput : p * max (q p - x) 0 + (1 - p) * max (q p - y) 0 ≤ ∫ (u : ℝ) in 0..1, max (q p - q u) 0) :
  ∃ w,
    MWWSelector.Selector q p x w ∧
      ∫ (u : ℝ), MWWSelector.remainder w u = 1 - p ∧ ∫ (u : ℝ), q u * MWWSelector.remainder w u = (1 - p) * y
'MWWSelector.convex_order_put_implies_selector' depends on axioms: [propext, Classical.choice, Quot.sound]
MWWSelector.rank_bdd (q : ℝ → ℝ) (z : ℝ) : BddAbove {u | u ∈ Set.Icc 0 1 ∧ q u ≤ z}
'MWWSelector.rank_bdd' depends on axioms: [propext, Classical.choice, Quot.sound]
MWWSelector.rank_nonneg (q : ℝ → ℝ) (z : ℝ) : 0 ≤ MWWSelector.rank q z
'MWWSelector.rank_nonneg' depends on axioms: [propext, Classical.choice, Quot.sound]
MWWSelector.rank_monotone (q : ℝ → ℝ) : Monotone (MWWSelector.rank q)
'MWWSelector.rank_monotone' depends on axioms: [propext, Classical.choice, Quot.sound]
MWWSelector.rank_left_inverse (q : ℝ → ℝ) (hq : StrictMono q) (u : ℝ) (hu : u ∈ Set.Icc 0 1) :
  MWWSelector.rank q (q u) = u
'MWWSelector.rank_left_inverse' depends on axioms: [propext, Classical.choice, Quot.sound]
MWWSelector.physicalWeight_measurable (q w : ℝ → ℝ) (hw : Measurable w) : Measurable (MWWSelector.physicalWeight q w)
'MWWSelector.physicalWeight_measurable' depends on axioms: [propext, Classical.choice, Quot.sound]
MWWSelector.physicalWeight_pullback (q w : ℝ → ℝ) (hq : StrictMono q) (u : ℝ) (hu : u ∈ Set.Ioc 0 1) :
  MWWSelector.physicalWeight q w (q u) = w u
'MWWSelector.physicalWeight_pullback' depends on axioms: [propext, Classical.choice, Quot.sound]
MWWSelector.physicalWeight_good (q w : ℝ → ℝ) (hq : Continuous q) (hmono : StrictMono q)
  (hw : MWWSelector.GoodWeight w) : MWWSelector.PhysicalGood q (MWWSelector.physicalWeight q w)
'MWWSelector.physicalWeight_good' depends on axioms: [propext, Classical.choice, Quot.sound]
MWWSelector.unitLaw_probability : MeasureTheory.IsProbabilityMeasure MWWSelector.unitLaw
'MWWSelector.unitLaw_probability' depends on axioms: [propext, Classical.choice, Quot.sound]
MWWSelector.weightedLaw_physical (q w : ℝ → ℝ) (hq : Measurable q) (hmono : StrictMono q) (hw : Measurable w) :
  MWWSelector.weightedLaw q w =
    (MWWSelector.quantileLaw q).withDensity fun z => ENNReal.ofReal (MWWSelector.physicalWeight q w z)
'MWWSelector.weightedLaw_physical' depends on axioms: [propext, Classical.choice, Quot.sound]
MWWSelector.weightedLaw_mass (q w : ℝ → ℝ) (hq : Measurable q) (hw : MWWSelector.GoodWeight w)
  (hint : MeasureTheory.Integrable w MeasureTheory.volume) (p : ℝ) (hp : ∫ (u : ℝ), w u = p) :
  (MWWSelector.weightedLaw q w) Set.univ = ENNReal.ofReal p
'MWWSelector.weightedLaw_mass' depends on axioms: [propext, Classical.choice, Quot.sound]
MWWSelector.normalizedWeighted_probability (q w : ℝ → ℝ) (hq : Measurable q) (hw : MWWSelector.GoodWeight w)
  (hint : MeasureTheory.Integrable w MeasureTheory.volume) (p : ℝ) (hp : 0 < p) (hpint : ∫ (u : ℝ), w u = p) :
  MeasureTheory.IsProbabilityMeasure (MWWSelector.normalizedWeighted q w p)
'MWWSelector.normalizedWeighted_probability' depends on axioms: [propext, Classical.choice, Quot.sound]
MWWSelector.selector_law_split (q : ℝ → ℝ) (hq : Measurable q) (p x : ℝ) (w : ℝ → ℝ)
  (hw : MWWSelector.Selector q p x w) :
  MWWSelector.weightedLaw q w + MWWSelector.weightedLaw q (MWWSelector.remainder w) = MWWSelector.quantileLaw q
'MWWSelector.selector_law_split' depends on axioms: [propext, Classical.choice, Quot.sound]
MWWSelector.weightedLaw_first_moment (q w : ℝ → ℝ) (hq : Continuous q) (hw : MWWSelector.GoodWeight w)
  (hm : Measurable w) : ∫ (z : ℝ), z ∂MWWSelector.weightedLaw q w = ∫ (u : ℝ), q u * w u
'MWWSelector.weightedLaw_first_moment' depends on axioms: [propext, Classical.choice, Quot.sound]
MWWSelector.normalizedWeighted_mean (q w : ℝ → ℝ) (hq : Continuous q) (hw : MWWSelector.GoodWeight w)
  (hm : Measurable w) (p x : ℝ) (hp : 0 < p) (hmean : ∫ (u : ℝ), q u * w u = p * x) :
  ∫ (z : ℝ), z ∂MWWSelector.normalizedWeighted q w p = x
'MWWSelector.normalizedWeighted_mean' depends on axioms: [propext, Classical.choice, Quot.sound]
MWWSelector.normalizedWeighted_scale (q w : ℝ → ℝ) (p : ℝ) (hp : 0 < p) :
  ENNReal.ofReal p • MWWSelector.normalizedWeighted q w p = MWWSelector.weightedLaw q w
'MWWSelector.normalizedWeighted_scale' depends on axioms: [propext, Classical.choice, Quot.sound]
MWWSelector.normalizedWeighted_density (q w f : ℝ → ℝ) (hq : Continuous q) (hm : StrictMono q) (hw : Measurable w)
  (hgood : MWWSelector.GoodWeight w) (hf : Measurable f) (hf0 : ∀ (z : ℝ), 0 ≤ f z)
  (hbase : MWWSelector.quantileLaw q = MeasureTheory.volume.withDensity fun z => ENNReal.ofReal (f z)) (p : ℝ)
  (hp : 0 < p) :
  MWWSelector.normalizedWeighted q w p =
    MeasureTheory.volume.withDensity fun z => ENNReal.ofReal (f z * MWWSelector.physicalWeight q w z / p)
'MWWSelector.normalizedWeighted_density' depends on axioms: [propext, Classical.choice, Quot.sound]
MWWSelector.weighted_density_bound (q w f : ℝ → ℝ) (hq : Continuous q) (hmono : StrictMono q) (hw : Measurable w)
  (hgood : MWWSelector.GoodWeight w) (hint : MeasureTheory.Integrable w MeasureTheory.volume) (hf : Measurable f)
  (hf0 : ∀ (z : ℝ), 0 ≤ f z)
  (hbase : MWWSelector.quantileLaw q = MeasureTheory.volume.withDensity fun z => ENNReal.ofReal (f z)) (m M : ℝ)
  (hm : 0 < m) (hM : 0 < M)
  (hbound : ∀ᵐ (z : ℝ) ∂MeasureTheory.volume.restrict (Set.Ioc (q 0) (q 1)), m ≤ f z ∧ f z ≤ M) (p : ℝ) (hp : 0 < p)
  (hpmass : ∫ (u : ℝ), w u = p) :
  ∃ l r,
    l < r ∧
      q 0 ≤ l ∧
        r ≤ q 1 ∧
          (∀ z ∉ Set.Ioc l r, f z * MWWSelector.physicalWeight q w z / p = 0) ∧
            ∀ᵐ (z : ℝ) ∂MeasureTheory.volume.restrict (Set.Ioc l r),
              m / (2 * M * (r - l)) ≤ f z * MWWSelector.physicalWeight q w z / p
'MWWSelector.weighted_density_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
MWWSelector.coordAverage_measurable {n : ℕ} : Measurable MWWSelector.coordAverage
'MWWSelector.coordAverage_measurable' depends on axioms: [propext, Classical.choice, Quot.sound]
MWWSelector.selector_mixture {n : ℕ} (q w : ℝ → ℝ) (hq : Measurable q) (p x y : ℝ) (hp : 0 < p) (hp' : p < 1)
  (hw : MWWSelector.Selector q p x w) (hlo : MWWSelector.MixableBy n (MWWSelector.normalizedWeighted q w p) x)
  (hhi : MWWSelector.MixableBy n (MWWSelector.normalizedWeighted q (MWWSelector.remainder w) (1 - p)) y) :
  ∃ K,
    MeasureTheory.IsProbabilityMeasure K ∧
      (∀ (i : Fin n), MeasureTheory.Measure.map (fun v => v i) K = MWWSelector.quantileLaw q) ∧
        MeasureTheory.Measure.map MWWSelector.coordAverage K =
          ENNReal.ofReal p • MeasureTheory.Measure.dirac x + ENNReal.ofReal (1 - p) • MeasureTheory.Measure.dirac y
'MWWSelector.selector_mixture' depends on axioms: [propext, Classical.choice, Quot.sound]
MWWSelector.normalized_selector_mixable (n : ℕ) (hCM : MWWSelector.DensityCM n) (q w f : ℝ → ℝ) (hq : Continuous q)
  (hmono : StrictMono q) (hw : Measurable w) (hgood : MWWSelector.GoodWeight w)
  (hint : MeasureTheory.Integrable w MeasureTheory.volume) (hf : Measurable f) (hf0 : ∀ (z : ℝ), 0 ≤ f z)
  (hbase : MWWSelector.quantileLaw q = MeasureTheory.volume.withDensity fun z => ENNReal.ofReal (f z)) (m M : ℝ)
  (hm : 0 < m) (hM : 0 < M)
  (hbound : ∀ᵐ (z : ℝ) ∂MeasureTheory.volume.restrict (Set.Ioc (q 0) (q 1)), m ≤ f z ∧ f z ≤ M) (hsize : 6 * M ≤ ↑n * m)
  (hn : 0 < n) (p x : ℝ) (hp : 0 < p) (hpmass : ∫ (u : ℝ), w u = p) (hmean : ∫ (u : ℝ), q u * w u = p * x) :
  MWWSelector.MixableBy n (MWWSelector.normalizedWeighted q w p) x
'MWWSelector.normalized_selector_mixable' depends on axioms: [propext, Classical.choice, Quot.sound]
MWWSelector.bounded_density_two_atom_attainability (n : ℕ) (hn : 0 < n) (hCM : MWWSelector.DensityCM n) (q f : ℝ → ℝ)
  (hq : Continuous q) (hmono : StrictMono q) (hf : Measurable f) (hf0 : ∀ (z : ℝ), 0 ≤ f z)
  (hbase : MWWSelector.quantileLaw q = MeasureTheory.volume.withDensity fun z => ENNReal.ofReal (f z)) (m M : ℝ)
  (hm : 0 < m) (hM : 0 < M)
  (hbound : ∀ᵐ (z : ℝ) ∂MeasureTheory.volume.restrict (Set.Ioc (q 0) (q 1)), m ≤ f z ∧ f z ≤ M) (hsize : 6 * M ≤ ↑n * m)
  (p x y : ℝ) (hp : 0 < p) (hp' : p < 1) (hxy : x ≤ y) (hmean : p * x + (1 - p) * y = MWWSelector.Q q 1)
  (hput : p * max (q p - x) 0 + (1 - p) * max (q p - y) 0 ≤ ∫ (u : ℝ) in 0..1, max (q p - q u) 0) :
  ∃ K,
    MeasureTheory.IsProbabilityMeasure K ∧
      (∀ (i : Fin n), MeasureTheory.Measure.map (fun v => v i) K = MWWSelector.quantileLaw q) ∧
        MeasureTheory.Measure.map MWWSelector.coordAverage K =
          ENNReal.ofReal p • MeasureTheory.Measure.dirac x + ENNReal.ofReal (1 - p) • MeasureTheory.Measure.dirac y
'MWWSelector.bounded_density_two_atom_attainability' depends on axioms: [propext, Classical.choice, Quot.sound]

