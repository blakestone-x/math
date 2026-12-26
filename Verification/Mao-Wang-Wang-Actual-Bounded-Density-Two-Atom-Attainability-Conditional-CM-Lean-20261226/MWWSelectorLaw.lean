import MWWSelector
open scoped BigOperators ENNReal Topology
open MeasureTheory Set Filter Finset
namespace MWWSelector

noncomputable def rank (q : ℝ → ℝ) (z : ℝ) : ℝ :=
  sSup {u : ℝ | u ∈ Set.Icc 0 1 ∧ q u≤ z}

theorem rank_bdd (q : ℝ → ℝ) (z : ℝ) :
    BddAbove {u : ℝ | u ∈ Set.Icc 0 1 ∧ q u≤ z} := ⟨1,fun _ h => h.1.2⟩

theorem rank_nonneg (q : ℝ → ℝ) (z : ℝ) : 0 ≤ rank q z := by
  by_cases h : ({u : ℝ | u ∈ Set.Icc 0 1 ∧ q u≤ z}).Nonempty
  · obtain ⟨u,hu⟩ := h
    exact le_trans hu.1.1 (le_csSup (rank_bdd q z) hu)
  · unfold rank
    rw [Set.not_nonempty_iff_eq_empty.mp h,Real.sSup_empty]

theorem rank_monotone (q : ℝ → ℝ) : Monotone (rank q) := by
  intro z z' hz
  by_cases h : ({u : ℝ | u ∈ Set.Icc 0 1 ∧ q u≤ z}).Nonempty
  · unfold rank
    apply csSup_le h
    intro u hu
    exact le_csSup (rank_bdd q z') ⟨hu.1,le_trans hu.2 hz⟩
  · unfold rank
    rw [Set.not_nonempty_iff_eq_empty.mp h,Real.sSup_empty]
    exact rank_nonneg q z'

theorem rank_left_inverse (q : ℝ → ℝ) (hq : StrictMono q)
    (u : ℝ) (hu : u ∈ Set.Icc 0 1) : rank q (q u)=u := by
  apply le_antisymm
  · unfold rank
    apply csSup_le (show ({v : ℝ | v ∈ Set.Icc 0 1 ∧ q v≤ q u}).Nonempty from ⟨u,hu,le_rfl⟩)
    intro v hv
    exact hq.le_iff_le.mp hv.2
  · exact le_csSup (rank_bdd q (q u)) ⟨hu,le_rfl⟩

noncomputable def physicalWeight (q w : ℝ → ℝ) (z : ℝ) : ℝ :=
  (Set.Ioc (q 0) (q 1)).indicator (w ∘ rank q) z

theorem physicalWeight_measurable (q w : ℝ → ℝ) (hw : Measurable w) :
    Measurable (physicalWeight q w) :=
  (hw.comp (rank_monotone q).measurable).indicator measurableSet_Ioc

theorem physicalWeight_pullback (q w : ℝ → ℝ) (hq : StrictMono q) (u : ℝ)
    (hu : u ∈ Set.Ioc 0 1) : physicalWeight q w (q u)=w u := by
  unfold physicalWeight
  rw [indicator_of_mem (show q u ∈ Set.Ioc (q 0) (q 1) from
      ⟨hq hu.1,hq.monotone hu.2⟩)]
  simp [rank_left_inverse q hq u ⟨hu.1.le,hu.2⟩]

def PhysicalGood (q w : ℝ → ℝ) : Prop :=
  ∃ l r h : ℝ, q 0≤ l ∧ l < r ∧ r≤ q 1 ∧ 0 < h ∧
    (∀ z ∈ Set.Ioc l r, h/2≤w z ∧ w z≤ h) ∧ (∀ z ∉ Set.Ioc l r, w z=0)

theorem physicalWeight_good (q w : ℝ → ℝ) (hq : Continuous q) (hmono : StrictMono q)
    (hw : GoodWeight w) : PhysicalGood q (physicalWeight q w) := by
  obtain ⟨l,r,h,hl,hlr,hr,hh,hin,hout⟩ := hw
  refine ⟨q l,q r,h,hmono.monotone hl,hmono hlr,hmono.monotone hr,hh,?_,?_⟩
  · intro z hz
    have hz' : z ∈ Set.Icc (q 0) (q 1) :=
      ⟨le_trans (hmono.monotone hl) hz.1.le,le_trans hz.2 (hmono.monotone hr)⟩
    obtain ⟨u,hu,rfl⟩ := intermediate_value_Icc (by norm_num : (0:ℝ)≤1) hq.continuousOn hz'
    have hul : l<u := hmono.lt_iff_lt.mp hz.1
    have hur : u≤r := hmono.le_iff_le.mp hz.2
    rw [physicalWeight_pullback q w hmono u ⟨lt_of_le_of_lt hl hul,hu.2⟩]
    exact hin u ⟨hul,hur⟩
  · intro z hz
    by_cases hz0 : z ∈ Set.Ioc (q 0) (q 1)
    · obtain ⟨u,hu,rfl⟩ := intermediate_value_Icc (by norm_num : (0:ℝ)≤1) hq.continuousOn ⟨hz0.1.le,hz0.2⟩
      rw [physicalWeight_pullback q w hmono u ⟨hmono.lt_iff_lt.mp hz0.1,hu.2⟩]
      apply hout
      intro hU
      exact hz ⟨hmono hU.1,hmono.monotone hU.2⟩
    · exact indicator_of_notMem hz0 _

noncomputable def unitLaw : Measure ℝ := volume.restrict (Set.Ioc 0 1)
noncomputable def quantileLaw (q : ℝ → ℝ) : Measure ℝ := Measure.map q unitLaw
noncomputable def weightedLaw (q w : ℝ → ℝ) : Measure ℝ :=
  Measure.map q (unitLaw.withDensity (fun u => ENNReal.ofReal (w u)))
noncomputable def normalizedWeighted (q w : ℝ → ℝ) (p : ℝ) : Measure ℝ :=
  (ENNReal.ofReal p)⁻¹ • weightedLaw q w

theorem unitLaw_probability : IsProbabilityMeasure unitLaw := by
  constructor
  rw [unitLaw,Measure.restrict_apply_univ,Real.volume_Ioc]
  norm_num

theorem weightedLaw_physical (q w : ℝ → ℝ) (hq : Measurable q)
    (hmono : StrictMono q) (hw : Measurable w) :
    weightedLaw q w = (quantileLaw q).withDensity (fun z => ENNReal.ofReal (physicalWeight q w z)) := by
  apply Measure.ext
  intro A hA
  unfold weightedLaw quantileLaw
  rw [Measure.map_apply hq hA,withDensity_apply _ hA,withDensity_apply _ (hq hA),
    setLIntegral_map hA (physicalWeight_measurable q w hw).ennreal_ofReal hq]
  apply lintegral_congr_ae
  have h := ae_restrict_mem (μ:=volume) (measurableSet_Ioc (a:=(0:ℝ)) (b:=1))
  change ∀ᵐ u ∂unitLaw, u ∈ Set.Ioc 0 1 at h
  have h' := ae_restrict_of_ae (s:=q ⁻¹' A) h
  filter_upwards [h'] with u hu
  rw [physicalWeight_pullback q w hmono u hu]

theorem weightedLaw_mass (q w : ℝ → ℝ) (hq : Measurable q) (hw : GoodWeight w)
    (hint : Integrable w volume) (p : ℝ) (hp : (∫ u,w u)=p) :
    weightedLaw q w Set.univ=ENNReal.ofReal p := by
  unfold weightedLaw
  rw [Measure.map_apply hq MeasurableSet.univ,preimage_univ,withDensity_apply _ MeasurableSet.univ,
    Measure.restrict_univ]
  have hnon : 0≤ᶠ[ae unitLaw] w := Filter.Eventually.of_forall (good_nonneg hw)
  have hint' : Integrable w unitLaw := hint.integrableOn
  rw [←ofReal_integral_eq_lintegral_ofReal hint' hnon]
  have he : ∫ u,w u ∂unitLaw=∫ u,w u := setIntegral_eq_integral_of_forall_compl_eq_zero (good_supported hw)
  rw [he,hp]

theorem normalizedWeighted_probability (q w : ℝ → ℝ) (hq : Measurable q) (hw : GoodWeight w)
    (hint : Integrable w volume) (p : ℝ) (hp : 0 < p) (hpint : (∫ u,w u)=p) :
    IsProbabilityMeasure (normalizedWeighted q w p) := by
  constructor
  rw [normalizedWeighted,Measure.smul_apply,weightedLaw_mass q w hq hw hint p hpint,smul_eq_mul]
  exact ENNReal.inv_mul_cancel (by simpa using hp) ENNReal.ofReal_ne_top

theorem selector_law_split (q : ℝ → ℝ) (hq : Measurable q) (p x : ℝ) (w : ℝ → ℝ)
    (hw : Selector q p x w) :
    weightedLaw q w+weightedLaw q (remainder w)=quantileLaw q := by
  unfold weightedLaw quantileLaw
  rw [←Measure.map_add _ _ hq,←withDensity_add_left hw.2.2.1.ennreal_ofReal]
  suffices h : unitLaw.withDensity
      ((fun u=>ENNReal.ofReal (w u))+(fun u=>ENNReal.ofReal (remainder w u)))=unitLaw by rw [h]
  conv_rhs => rw [←withDensity_one (μ:=unitLaw)]
  apply withDensity_congr_ae
  have hu := ae_restrict_mem (μ:=volume) (measurableSet_Ioc (a:=(0:ℝ)) (b:=1))
  change ∀ᵐ u ∂unitLaw,u ∈ Set.Ioc 0 1 at hu
  filter_upwards [hu] with u hu'
  change ENNReal.ofReal (w u)+ENNReal.ofReal (remainder w u)=1
  rw [←ENNReal.ofReal_add (good_nonneg hw.1 _) (good_nonneg hw.2.1 _)]
  have he : w u+remainder w u=1 := by unfold remainder; rw [step_of_inside 1 u hu']; ring
  rw [he,ENNReal.ofReal_one]

theorem weightedLaw_first_moment (q w : ℝ → ℝ) (hq : Continuous q) (hw : GoodWeight w)
    (hm : Measurable w) :
    (∫ z,z ∂weightedLaw q w)=∫ u,q u*w u := by
  unfold weightedLaw
  change (∫ z,id z ∂Measure.map q (unitLaw.withDensity (fun u=>ENNReal.ofReal (w u))))=_
  rw [integral_map hq.measurable.aemeasurable continuous_id.aestronglyMeasurable]
  rw [integral_withDensity_eq_integral_toReal_smul hm.ennreal_ofReal
    (Eventually.of_forall (fun u => ENNReal.ofReal_lt_top))]
  have he : (fun u => (ENNReal.ofReal (w u)).toReal • (id ∘ q) u)=(fun u => q u*w u) := by
    funext u
    rw [ENNReal.toReal_ofReal (good_nonneg hw u),smul_eq_mul]
    simp [mul_comm]
  change (∫ u,(ENNReal.ofReal (w u)).toReal • (id ∘ q) u ∂unitLaw)=_
  rw [he]
  exact setIntegral_eq_integral_of_forall_compl_eq_zero (fun u hu => by rw [good_supported hw u hu,mul_zero])

theorem normalizedWeighted_mean (q w : ℝ → ℝ) (hq : Continuous q) (hw : GoodWeight w)
    (hm : Measurable w) (p x : ℝ) (hp : 0 < p) (hmean : (∫ u,q u*w u)=p*x) :
    (∫ z,z ∂normalizedWeighted q w p)=x := by
  unfold normalizedWeighted
  rw [integral_smul_measure,ENNReal.toReal_inv,ENNReal.toReal_ofReal hp.le,smul_eq_mul,
    weightedLaw_first_moment q w hq hw hm,hmean]
  field_simp

theorem normalizedWeighted_scale (q w : ℝ → ℝ) (p : ℝ) (hp : 0 < p) :
    ENNReal.ofReal p • normalizedWeighted q w p=weightedLaw q w := by
  unfold normalizedWeighted
  rw [smul_smul,ENNReal.mul_inv_cancel (by simpa using hp) ENNReal.ofReal_ne_top,one_smul]

theorem normalizedWeighted_density (q w f : ℝ → ℝ) (hq : Continuous q)
    (hm : StrictMono q) (hw : Measurable w) (hgood : GoodWeight w)
    (hf : Measurable f) (hf0 : ∀ z,0 ≤ f z)
    (hbase : quantileLaw q=volume.withDensity (fun z=>ENNReal.ofReal (f z)))
    (p : ℝ) (hp : 0 < p) :
    normalizedWeighted q w p = volume.withDensity (fun z =>
      ENNReal.ofReal (f z*physicalWeight q w z/p)) := by
  unfold normalizedWeighted
  rw [weightedLaw_physical q w hq.measurable hm hw,hbase,
    ←withDensity_mul volume hf.ennreal_ofReal (physicalWeight_measurable q w hw).ennreal_ofReal]
  change (ENNReal.ofReal p)⁻¹ • volume.withDensity (fun z=>ENNReal.ofReal (f z)*ENNReal.ofReal (physicalWeight q w z)) = _
  rw [←withDensity_smul _ (hf.ennreal_ofReal.mul (physicalWeight_measurable q w hw).ennreal_ofReal)]
  congr 1
  funext z
  have hphys : 0≤physicalWeight q w z := by
    unfold physicalWeight
    exact indicator_nonneg (fun _ _ => good_nonneg hgood _) _
  change (ENNReal.ofReal p)⁻¹*(ENNReal.ofReal (f z)*ENNReal.ofReal (physicalWeight q w z))=_
  rw [←ENNReal.ofReal_mul (hf0 z),ENNReal.ofReal_div_of_pos hp,div_eq_mul_inv,mul_comm]

theorem weighted_density_bound (q w f : ℝ → ℝ) (hq : Continuous q) (hmono : StrictMono q)
    (hw : Measurable w) (hgood : GoodWeight w) (hint : Integrable w volume)
    (hf : Measurable f) (hf0 : ∀ z,0 ≤ f z)
    (hbase : quantileLaw q=volume.withDensity (fun z=>ENNReal.ofReal (f z)))
    (m M : ℝ) (hm : 0 < m) (hM : 0 < M)
    (hbound : ∀ᵐ z ∂(volume.restrict (Set.Ioc (q 0) (q 1))), m≤ f z ∧ f z≤ M)
    (p : ℝ) (hp : 0 < p) (hpmass : (∫ u,w u)=p) :
    ∃ l r : ℝ, l < r ∧ q 0≤ l ∧ r≤ q 1 ∧
      (∀ z ∉ Set.Ioc l r, f z*physicalWeight q w z/p=0) ∧
      (∀ᵐ z ∂(volume.restrict (Set.Ioc l r)), m/(2*M*(r-l))≤ f z*physicalWeight q w z/p) := by
  obtain ⟨l,r,h,hl,hlr,hr,hh,hin,hout⟩ := physicalWeight_good q w hq hmono hgood
  let I := Set.Ioc l r
  let W := physicalWeight q w
  have hWm := physicalWeight_measurable q w hw
  have hW0 : ∀ z,0 ≤ W z := by
    intro z
    by_cases hz : z ∈ I
    · have h1 := (hin z hz).1
      linarith
    · exact (hout z hz).ge
  have hmprod : Measurable (fun z => f z*W z) := hf.mul hWm
  have hprod0 : ∀ z,0 ≤ f z*W z := fun z => mul_nonneg (hf0 z) (hW0 z)
  have hmeasure : weightedLaw q w=volume.withDensity (fun z=>ENNReal.ofReal (f z*W z)) := by
    rw [weightedLaw_physical q w hq.measurable hmono hw,hbase,
      ←withDensity_mul volume hf.ennreal_ofReal hWm.ennreal_ofReal]
    congr 1
    funext z
    exact (ENNReal.ofReal_mul (hf0 z)).symm
  have hmass := weightedLaw_mass q w hq.measurable hgood hint p hpmass
  rw [hmeasure,withDensity_apply _ MeasurableSet.univ,Measure.restrict_univ] at hmass
  have hpi : Integrable (fun z=>f z*W z) volume :=
    (lintegral_ofReal_ne_top_iff_integrable hmprod.aestronglyMeasurable
      (Eventually.of_forall hprod0)).mp (by rw [hmass];exact ENNReal.ofReal_ne_top)
  have hmass' : (∫ z,f z*W z)=p := by
    rw [←ofReal_integral_eq_lintegral_ofReal hpi (Eventually.of_forall hprod0)] at hmass
    have hn := integral_nonneg (μ:=volume) (f:=fun z => f z*W z) hprod0
    exact (ENNReal.ofReal_eq_ofReal_iff hn hp.le).mp hmass
  have hsub : I⊆Set.Ioc (q 0) (q 1) := fun z hz=>⟨lt_of_le_of_lt hl hz.1,le_trans hz.2 hr⟩
  have hbound' : ∀ᵐ z ∂(volume.restrict I), m≤ f z ∧ f z≤ M :=
    ae_mono (Measure.restrict_mono hsub le_rfl) hbound
  have hupper : p≤ M*h*(r-l) := by
    have hrestrict : (∫ z in I,f z*W z)=p := by
      rw [setIntegral_eq_integral_of_forall_compl_eq_zero (fun z hz=>by change f z*physicalWeight q w z=0; rw [hout z hz,mul_zero]),hmass']
    have hconst : Integrable (fun _ : ℝ => M*h) (volume.restrict I) := continuous_const.integrableOn_Ioc
    have hle : (∫ z in I,f z*W z)≤∫ _z in I,M*h := by
      apply integral_mono_ae hpi.integrableOn hconst
      filter_upwards [hbound',ae_restrict_mem (μ:=volume) (measurableSet_Ioc (a:=l) (b:=r))] with z hz hzI
      have hh1 := (hin z hzI).2
      exact mul_le_mul hz.2 hh1 (hW0 z) hM.le
    rw [hrestrict,setIntegral_const,Measure.real_def,Real.volume_Ioc,ENNReal.toReal_ofReal (sub_nonneg.mpr hlr.le),smul_eq_mul] at hle
    linarith
  refine ⟨l,r,hlr,hl,hr,fun z hz=>by rw [hout z hz,mul_zero,zero_div],?_⟩
  filter_upwards [hbound',ae_restrict_mem (μ:=volume) (measurableSet_Ioc (a:=l) (b:=r))] with z hz hzI
  have h1 : m*(h/2)≤ f z*W z :=
    mul_le_mul hz.1 (hin z hzI).1 (by positivity) (hf0 z)
  have hL : 0 < r-l := sub_pos.mpr hlr
  have hH : 0 < M*h*(r-l) := by positivity
  have hlo : m/(2*M*(r-l))≤(m*(h/2))/(M*h*(r-l)) := by
    have hde : 2*M*(r-l) ≠ 0 := by positivity
    apply le_of_eq
    field_simp
  have he : (m*(h/2))/(M*h*(r-l))≤(m*(h/2))/p :=
    div_le_div_of_nonneg_left (by positivity) hp hupper
  exact le_trans hlo (le_trans he (div_le_div_of_nonneg_right h1 hp.le))

noncomputable def coordAverage {n : ℕ} (v : Fin n → ℝ) : ℝ := (∑ i,v i)/(n:ℝ)

theorem coordAverage_measurable {n : ℕ} : Measurable (coordAverage (n:=n)) := by
  unfold coordAverage
  fun_prop

def MixableBy (n : ℕ) (F : Measure ℝ) (x : ℝ) : Prop :=
  ∃ K : Measure (Fin n → ℝ), IsProbabilityMeasure K ∧
    (∀ i : Fin n, Measure.map (fun v => v i) K=F) ∧
    ∀ᵐ v ∂K, coordAverage v=x

-- Precisely the credited density-lower-bound CM premise; not a new axiom.
def DensityCM (n : ℕ) : Prop :=
  ∀ (g : ℝ → ℝ) (l r : ℝ), l < r → Measurable g → (∀ z,0≤ g z) →
    (∀ z ∉ Set.Ioc l r,g z=0) →
    (∀ᵐ z ∂(volume.restrict (Set.Ioc l r)),3/((n:ℝ)*(r-l))≤ g z) →
    IsProbabilityMeasure (volume.withDensity (fun z=>ENNReal.ofReal (g z))) →
    MixableBy n (volume.withDensity (fun z=>ENNReal.ofReal (g z)))
      (∫ z,z ∂volume.withDensity (fun z=>ENNReal.ofReal (g z)))

theorem selector_mixture {n : ℕ} (q w : ℝ → ℝ) (hq : Measurable q) (p x y : ℝ)
    (hp : 0 < p) (hp' : p < 1) (hw : Selector q p x w)
    (hlo : MixableBy n (normalizedWeighted q w p) x)
    (hhi : MixableBy n (normalizedWeighted q (remainder w) (1-p)) y) :
    ∃ K : Measure (Fin n → ℝ), IsProbabilityMeasure K ∧
      (∀ i : Fin n, Measure.map (fun v => v i) K=quantileLaw q) ∧
      Measure.map coordAverage K=ENNReal.ofReal p • Measure.dirac x+
        ENNReal.ofReal (1-p) • Measure.dirac y := by
  obtain ⟨Klo,hKlo,hloMarg,hloMean⟩ := hlo
  obtain ⟨Khi,hKhi,hhiMarg,hhiMean⟩ := hhi
  letI : IsProbabilityMeasure Klo := hKlo
  letI : IsProbabilityMeasure Khi := hKhi
  let K := ENNReal.ofReal p • Klo+ENNReal.ofReal (1-p) • Khi
  have hpos : 0<1-p := by linarith
  refine ⟨K,?_,?_,?_⟩
  · constructor
    unfold K
    rw [Measure.add_apply,Measure.smul_apply,Measure.smul_apply,smul_eq_mul,smul_eq_mul,
      measure_univ,measure_univ,mul_one,mul_one,←ENNReal.ofReal_add hp.le hpos.le]
    norm_num
  · intro i
    unfold K
    rw [Measure.map_add _ _ (measurable_pi_apply i),Measure.map_smul,Measure.map_smul,
      hloMarg i,hhiMarg i,normalizedWeighted_scale _ _ _ hp,
      normalizedWeighted_scale _ _ _ hpos,selector_law_split q hq p x w hw]
  · have helo : Measure.map coordAverage Klo=Measure.dirac x := by
      rw [Measure.map_congr hloMean,Measure.map_const,measure_univ,one_smul]
    have hehi : Measure.map coordAverage Khi=Measure.dirac y := by
      rw [Measure.map_congr hhiMean,Measure.map_const,measure_univ,one_smul]
    unfold K
    rw [Measure.map_add _ _ coordAverage_measurable,Measure.map_smul,Measure.map_smul,helo,hehi]

theorem normalized_selector_mixable (n : ℕ) (hCM : DensityCM n)
    (q w f : ℝ → ℝ) (hq : Continuous q) (hmono : StrictMono q)
    (hw : Measurable w) (hgood : GoodWeight w) (hint : Integrable w volume)
    (hf : Measurable f) (hf0 : ∀ z,0 ≤ f z)
    (hbase : quantileLaw q=volume.withDensity (fun z=>ENNReal.ofReal (f z)))
    (m M : ℝ) (hm : 0 < m) (hM : 0 < M)
    (hbound : ∀ᵐ z ∂(volume.restrict (Set.Ioc (q 0) (q 1))), m≤ f z ∧ f z≤ M)
    (hsize : 6*M≤ (n:ℝ)*m) (hn : 0 < n)
    (p x : ℝ) (hp : 0 < p) (hpmass : (∫ u,w u)=p)
    (hmean : (∫ u,q u*w u)=p*x) :
    MixableBy n (normalizedWeighted q w p) x := by
  obtain ⟨l,r,hlr,hl,hr,hout,hlower⟩ := weighted_density_bound q w f hq hmono hw hgood
    hint hf hf0 hbase m M hm hM hbound p hp hpmass
  let g := fun z => f z*physicalWeight q w z/p
  have hmeas : Measurable g := (hf.mul (physicalWeight_measurable q w hw)).div_const _
  have hnon : ∀ z,0≤ g z := by
    intro z
    have hphys : 0≤physicalWeight q w z := by
      unfold physicalWeight
      exact indicator_nonneg (fun _ _ => good_nonneg hgood _) _
    exact div_nonneg (mul_nonneg (hf0 z) hphys) hp.le
  have hden : normalizedWeighted q w p=volume.withDensity (fun z=>ENNReal.ofReal (g z)) :=
    normalizedWeighted_density q w f hq hmono hw hgood hf hf0 hbase p hp
  have hpi : IsProbabilityMeasure (volume.withDensity (fun z=>ENNReal.ofReal (g z))) := by
    rw [←hden]
    exact normalizedWeighted_probability q w hq.measurable hgood hint p hp hpmass
  have hL : 0<r-l := sub_pos.mpr hlr
  have hn' : 0<(n:ℝ) := by exact_mod_cast hn
  have hthreshold : 3/((n:ℝ)*(r-l))≤ m/(2*M*(r-l)) := by
    apply (div_le_div_iff₀ (mul_pos hn' hL) (by positivity)).mpr
    have h := mul_le_mul_of_nonneg_right hsize hL.le
    nlinarith
  have hlower' : ∀ᵐ z ∂(volume.restrict (Set.Ioc l r)),3/((n:ℝ)*(r-l))≤ g z :=
    hlower.mono (fun z hz=>le_trans hthreshold hz)
  have h := hCM g l r hlr hmeas hnon hout hlower' hpi
  rw [←hden,normalizedWeighted_mean q w hq hgood hw p x hp hmean] at h
  exact h

theorem bounded_density_two_atom_attainability (n : ℕ) (hn : 0 < n) (hCM : DensityCM n)
    (q f : ℝ → ℝ) (hq : Continuous q) (hmono : StrictMono q)
    (hf : Measurable f) (hf0 : ∀ z,0 ≤ f z)
    (hbase : quantileLaw q=volume.withDensity (fun z=>ENNReal.ofReal (f z)))
    (m M : ℝ) (hm : 0 < m) (hM : 0 < M)
    (hbound : ∀ᵐ z ∂(volume.restrict (Set.Ioc (q 0) (q 1))), m≤ f z ∧ f z≤ M)
    (hsize : 6*M≤ (n:ℝ)*m)
    (p x y : ℝ) (hp : 0 < p) (hp' : p < 1) (hxy : x≤ y)
    (hmean : p*x+(1-p)*y=Q q 1)
    (hput : p*max (q p-x) 0+(1-p)*max (q p-y) 0≤
      ∫ u in (0:ℝ)..1,max (q p-q u) 0) :
    ∃ K : Measure (Fin n → ℝ), IsProbabilityMeasure K ∧
      (∀ i : Fin n, Measure.map (fun v => v i) K=quantileLaw q) ∧
      Measure.map coordAverage K=ENNReal.ofReal p • Measure.dirac x+
        ENNReal.ofReal (1-p) • Measure.dirac y := by
  obtain ⟨w,hw,hRmass,hRmean⟩ := convex_order_put_implies_selector q hq hmono.monotone
    p x y hp hp' hxy hmean hput
  have hpos : 0<1-p := by linarith
  have hlo : MixableBy n (normalizedWeighted q w p) x :=
    normalized_selector_mixable n hCM q w f hq hmono hw.2.2.1 hw.1 hw.2.2.2.2.1
      hf hf0 hbase m M hm hM hbound hsize hn p x hp hw.2.2.2.2.2.2.1 hw.2.2.2.2.2.2.2
  have hRmeas : Measurable (remainder w) := (step_measurable 1).sub hw.2.2.1
  have hRint : Integrable (remainder w) volume := (step_integrable 1).sub hw.2.2.2.2.1
  have hhi : MixableBy n (normalizedWeighted q (remainder w) (1-p)) y :=
    normalized_selector_mixable n hCM q (remainder w) f hq hmono hRmeas hw.2.1 hRint
      hf hf0 hbase m M hm hM hbound hsize hn (1-p) y hpos hRmass hRmean
  exact selector_mixture q w hq.measurable p x y hp hp' hw hlo hhi

#print axioms rank_bdd
#print axioms rank_nonneg
#print axioms rank_monotone
#print axioms rank_left_inverse
#print axioms physicalWeight_measurable
#print axioms physicalWeight_pullback
#print axioms physicalWeight_good
#print axioms unitLaw_probability
#print axioms weightedLaw_physical
#print axioms weightedLaw_mass
#print axioms normalizedWeighted_probability
#print axioms selector_law_split
#print axioms weightedLaw_first_moment
#print axioms normalizedWeighted_mean
#print axioms normalizedWeighted_scale
#print axioms normalizedWeighted_density
#print axioms weighted_density_bound
#print axioms coordAverage_measurable
#print axioms selector_mixture
#print axioms normalized_selector_mixable
#print axioms bounded_density_two_atom_attainability
end MWWSelector
