import Mathlib
open scoped BigOperators ENNReal
open Finset MeasureTheory Filter ProbabilityTheory
namespace MWW

noncomputable def hinge (t x : ℝ) : ℝ := max (x-t) 0
noncomputable def average {n : ℕ} (x : Fin n → ℝ) : ℝ := (∑ i,x i)/(n:ℝ)
noncomputable def gap {n : ℕ} (t : ℝ) (x : Fin n → ℝ) : ℝ :=
  (∑ i,hinge t (x i))-(n:ℝ)*hinge t (average x)

theorem hinge_split (t x : ℝ) : hinge t x-hinge x t=x-t := by
  unfold hinge
  by_cases h : t≤ x
  · rw [max_eq_left (by linarith : 0 ≤ x-t),max_eq_right (by linarith : t-x≤0)]
    ring
  · rw [max_eq_right (by linarith : x-t≤0),max_eq_left (by linarith : 0≤ t-x)]
    ring

theorem hinge_gap_identity {n : ℕ} (hn : 0 < n) (t : ℝ) (x : Fin n → ℝ) :
    gap t x = min (∑ i,hinge t (x i)) (∑ i,hinge (x i) t) := by
  let U := ∑ i,hinge t (x i)
  let V := ∑ i,hinge (x i) t
  have hn' : 0<(n:ℝ) := by exact_mod_cast hn
  have he : U-V=(n:ℝ)*(average x-t) := by
    unfold U V average
    rw [←sum_sub_distrib]
    simp only [hinge_split,sum_sub_distrib,sum_const,card_univ,Fintype.card_fin,nsmul_eq_mul]
    field_simp
  have hs : (n:ℝ)*hinge t (average x)=max (U-V) 0 := by
    unfold hinge
    rw [mul_max_of_nonneg _ _ hn'.le,mul_zero,←he]
  unfold gap
  rw [hs]
  change U-max (U-V) 0=min U V
  by_cases h : V≤U
  · rw [max_eq_left (by linarith : 0≤U-V),min_eq_right h]
    ring
  · rw [max_eq_right (by linarith : U-V≤0),min_eq_left (le_of_not_ge h)]
    ring

theorem gap_nonneg {n : ℕ} (hn : 0 < n) (t : ℝ) (x : Fin n → ℝ) :
    0≤gap t x := by
  rw [hinge_gap_identity hn]
  apply le_min <;> apply sum_nonneg <;> intro i hi <;> exact le_max_right _ _

theorem gap_zero_synchronizes {n : ℕ} (hn : 0 < n) (t : ℝ) (x : Fin n → ℝ)
    (hg : gap t x=0) (i j : Fin n) (hi : t< x i) : t≤ x j := by
  by_contra! hj
  have hU : 0<∑ k,hinge t (x k) := by
    apply sum_pos' (fun k _ => le_max_right _ _) ⟨i,mem_univ _,?_⟩
    exact lt_of_lt_of_le (sub_pos.mpr hi) (le_max_left _ _)
  have hV : 0<∑ k,hinge (x k) t := by
    apply sum_pos' (fun k _ => le_max_right _ _) ⟨j,mem_univ _,?_⟩
    exact lt_of_lt_of_le (sub_pos.mpr hj) (le_max_left _ _)
  rw [hinge_gap_identity hn] at hg
  have h := lt_min hU hV
  linarith

theorem upper_support_bound_pointwise {n : ℕ} (hn : 0 < n) (t lo hi : ℝ) (hlo : lo≤ t)
    (hhi : t≤ hi) (x : Fin n → ℝ) (hg : gap t x=0)
    (ha : average x=lo ∨ average x=hi) (i : Fin n) :
    x i≤ t+(n:ℝ)*(hi-t) := by
  have hn' : 0<(n:ℝ) := by exact_mod_cast hn
  by_cases h : t< x i
  · have hsync := fun j => gap_zero_synchronizes hn t x hg i j h
    have hsum : (n:ℝ)*t < ∑ j,x j := by
      have hsum' : (∑ j : Fin n,t)<∑ j,x j :=
        sum_lt_sum (fun j _ => hsync j) ⟨i,mem_univ _,h⟩
      simpa [sum_const,card_univ,Fintype.card_fin,nsmul_eq_mul] using hsum'
    have havg : t<average x := (lt_div_iff₀ hn').mpr (by simpa [mul_comm] using hsum)
    have hA : average x=hi := by
      rcases ha with h1|h2
      · linarith
      · exact h2
    have hsum' : (∑ j,x j)=(n:ℝ)*hi := by
      unfold average at hA
      exact (div_eq_iff hn'.ne').mp hA |>.trans (mul_comm _ _)
    have hbound : x i-t≤∑ j,(x j-t) := single_le_sum
      (fun j _ => sub_nonneg.mpr (hsync j)) (mem_univ _)
    rw [sum_sub_distrib,sum_const,card_univ,Fintype.card_fin,nsmul_eq_mul,hsum'] at hbound
    linarith
  · have hh := mul_nonneg hn'.le (sub_nonneg.mpr hhi)
    linarith

theorem integrable_hinge {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}
    [IsFiniteMeasure μ] {X : Ω → ℝ} (hX : Integrable X μ) (t : ℝ) :
    Integrable (fun ω => hinge t (X ω)) μ := by
  have hsub : Integrable (fun ω => X ω-t) μ := hX.sub (integrable_const t)
  have h := (hsub.abs.add hsub).div_const 2
  apply h.congr
  filter_upwards with ω
  unfold hinge
  simp only [Pi.add_apply]
  by_cases hh : t≤ X ω
  · rw [abs_of_nonneg (sub_nonneg.mpr hh),max_eq_left (sub_nonneg.mpr hh)]
    ring
  · rw [abs_of_nonpos (sub_nonpos.mpr (le_of_not_ge hh)),max_eq_right (sub_nonpos.mpr (le_of_not_ge hh))]
    ring

theorem integrable_average {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}
    {n : ℕ} (X : Fin n → Ω → ℝ) (hX : ∀ i,Integrable (X i) μ) :
    Integrable (fun ω => average (fun i => X i ω)) μ := by
  unfold average
  apply Integrable.div_const
  exact integrable_finset_sum _ (fun i _ => hX i)

theorem expected_hinge_contact_zero {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}
    [IsFiniteMeasure μ] {n : ℕ} (hn : 0 < n) (t : ℝ)
    (X : Fin n → Ω → ℝ) (hX : ∀ i,Integrable (X i) μ)
    (hcontact : (∑ i, ∫ ω,hinge t (X i ω) ∂μ)=
      (n:ℝ)*(∫ ω,hinge t (average (fun i => X i ω)) ∂μ)) :
    ∀ᵐ ω ∂μ, gap t (fun i => X i ω)=0 := by
  let g := fun ω => gap t (fun i => X i ω)
  have hgi : Integrable g μ := by
    unfold g gap
    exact (integrable_finset_sum _ (fun i _ => integrable_hinge (hX i) t)).sub
      ((integrable_hinge (integrable_average X hX) t).const_mul (n:ℝ))
  have hge : ∫ ω,g ω ∂μ=0 := by
    unfold g gap
    rw [integral_sub (integrable_finset_sum _ (fun i _ => integrable_hinge (hX i) t))
      ((integrable_hinge (integrable_average X hX) t).const_mul (n:ℝ)),
      integral_finset_sum _ (fun i _ => integrable_hinge (hX i) t),integral_const_mul,hcontact,sub_self]
  have hg0 : g =ᵐ[μ] 0 := (integral_eq_zero_iff_of_nonneg (fun ω => gap_nonneg hn t _) hgi).mp hge
  exact hg0

theorem expected_hinge_contact_sync {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}
    [IsFiniteMeasure μ] {n : ℕ} (hn : 0 < n) (t : ℝ)
    (X : Fin n → Ω → ℝ) (hX : ∀ i,Integrable (X i) μ)
    (hcontact : (∑ i, ∫ ω,hinge t (X i ω) ∂μ)=
      (n:ℝ)*(∫ ω,hinge t (average (fun i => X i ω)) ∂μ))
    (hatomless : ∀ i, ∀ᵐ ω ∂μ, X i ω ≠ t) :
    ∀ᵐ ω ∂μ, ∀ i j : Fin n, t< X i ω ↔ t< X j ω := by
  have hz := expected_hinge_contact_zero hn t X hX hcontact
  have ha := ae_all_iff.mpr hatomless
  filter_upwards [hz,ha] with ω hw hnzero
  intro i j
  constructor
  · intro hi
    exact lt_of_le_of_ne (gap_zero_synchronizes hn t _ hw i j hi) (Ne.symm (hnzero j))
  · intro hj
    exact lt_of_le_of_ne (gap_zero_synchronizes hn t _ hw j i hj) (Ne.symm (hnzero i))

theorem expected_contact_forces_upper_support {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}
    [IsFiniteMeasure μ] {n : ℕ} (hn : 0 < n) (t lo hi : ℝ) (hlo : lo≤ t) (hhi : t≤ hi)
    (X : Fin n → Ω → ℝ) (hX : ∀ i,Integrable (X i) μ)
    (hcontact : (∑ i, ∫ ω,hinge t (X i ω) ∂μ)=
      (n:ℝ)*(∫ ω,hinge t (average (fun i => X i ω)) ∂μ))
    (ha : ∀ᵐ ω ∂μ, average (fun i => X i ω)=lo ∨ average (fun i => X i ω)=hi) :
    ∀ᵐ ω ∂μ, ∀ i, X i ω≤ t+(n:ℝ)*(hi-t) := by
  have hz := expected_hinge_contact_zero hn t X hX hcontact
  filter_upwards [hz,ha] with ω hg hs
  intro i
  exact upper_support_bound_pointwise hn t lo hi hlo hhi _ hg hs i

theorem contact_tail_necessary {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}
    [IsFiniteMeasure μ] {n : ℕ} (hn : 0 < n) (t lo hi b : ℝ) (hlo : lo≤ t) (hhi : t≤ hi)
    (X : Fin n → Ω → ℝ) (hX : ∀ i,Integrable (X i) μ)
    (hcontact : (∑ i, ∫ ω,hinge t (X i ω) ∂μ)=
      (n:ℝ)*(∫ ω,hinge t (average (fun i => X i ω)) ∂μ))
    (ha : ∀ᵐ ω ∂μ, average (fun i => X i ω)=lo ∨ average (fun i => X i ω)=hi)
    (i : Fin n) (hsup : ∀ c< b, μ {ω | c< X i ω} ≠ 0) :
    b-t≤(n:ℝ)*(hi-t) := by
  by_contra! h
  have he := expected_contact_forces_upper_support hn t lo hi hlo hhi X hX hcontact ha
  have he' : ∀ᵐ ω ∂μ, X i ω≤ t+(n:ℝ)*(hi-t) := he.mono (fun ω hω => hω i)
  rw [ae_iff] at he'
  apply hsup (t+(n:ℝ)*(hi-t)) (by linarith)
  simpa only [not_le] using he'

noncomputable def twoPoint {Ω : Type*} (Z : Ω → ℝ) (t lo hi : ℝ) (ω : Ω) : ℝ :=
  if Z ω≤ t then lo else hi

theorem measurable_hinge (t : ℝ) : Measurable (hinge t) :=
  (measurable_id.sub measurable_const).max measurable_const

theorem two_point_hinge_contact {Ω : Type*} [MeasurableSpace Ω]
    {μ : Measure Ω} [IsFiniteMeasure μ] (Z : Ω → ℝ)
    (hZ : Measurable Z) (hZi : Integrable Z μ) (t lo hi : ℝ)
    (hlo : lo≤ t) (hhi : t≤ hi)
    (hm : (∫ ω in {ω | t< Z ω}, Z ω ∂μ)= μ.real {ω | t< Z ω}*hi) :
    (∫ ω,hinge t (twoPoint Z t lo hi ω) ∂μ)=∫ ω,hinge t (Z ω) ∂μ := by
  classical
  let A : Set Ω := {ω | t< Z ω}
  have hA : MeasurableSet A := measurableSet_lt measurable_const hZ
  have h1 : (fun ω => hinge t (Z ω))=A.indicator (fun ω => Z ω-t) := by
    funext ω
    by_cases h : t< Z ω
    · simp [A,h,hinge,max_eq_left (sub_nonneg.mpr h.le)]
    · simp [A,h,hinge,max_eq_right (sub_nonpos.mpr (le_of_not_gt h))]
  have h2 : (fun ω => hinge t (twoPoint Z t lo hi ω))=A.indicator (fun _ => hi-t) := by
    funext ω
    by_cases h : t< Z ω
    · simp [A,h,twoPoint,not_le.mpr h,hinge,max_eq_left (sub_nonneg.mpr hhi)]
    · simp [A,h,twoPoint,le_of_not_gt h,hinge,max_eq_right (sub_nonpos.mpr hlo)]
  rw [h1,h2,integral_indicator hA,integral_indicator hA,
    integral_sub hZi.integrableOn (integrable_const t),setIntegral_const,setIntegral_const]
  change (μ.real A)*(hi-t) = (∫ ω in A,Z ω ∂μ)-(μ.real A)*t
  change (∫ ω in A,Z ω ∂μ)=μ.real A*hi at hm
  rw [hm]
  ring

theorem distribution_contact_and_support_necessity {Ω Ω' : Type*}
    [MeasurableSpace Ω] [MeasurableSpace Ω']
    {μ : Measure Ω} {ν : Measure Ω'} [IsFiniteMeasure μ] [IsFiniteMeasure ν]
    {n : ℕ} (hn : 0 < n) (Z : Ω → ℝ) (hZ : Measurable Z) (hZi : Integrable Z μ)
    (t lo hi b : ℝ) (hlo : lo≤ t) (hhi : t≤ hi)
    (hm : (∫ ω in {ω | t< Z ω}, Z ω ∂μ)=μ.real {ω | t< Z ω}*hi)
    (hsup : ∀ c< b, μ {ω | c< Z ω} ≠ 0)
    (X : Fin n → Ω' → ℝ)
    (hX : ∀ i, IdentDistrib Z (X i) μ ν)
    (hY : IdentDistrib (twoPoint Z t lo hi) (fun ω => average (fun i => X i ω)) μ ν) :
    b-t≤(n:ℝ)*(hi-t) := by
  have hXi : ∀ i, Integrable (X i) ν := fun i => (hX i).integrable_iff.mp hZi
  have hcontact := two_point_hinge_contact Z hZ hZi t lo hi hlo hhi hm
  have hYh : (∫ ω,hinge t (twoPoint Z t lo hi ω) ∂μ)=
      ∫ ω,hinge t (average (fun i => X i ω)) ∂ν :=
    (hY.comp (measurable_hinge t)).integral_eq
  have hXX : ∀ i, (∫ ω,hinge t (X i ω) ∂ν)=∫ ω,hinge t (Z ω) ∂μ :=
    fun i => ((hX i).comp (measurable_hinge t)).integral_eq.symm
  have hct : (∑ i, ∫ ω,hinge t (X i ω) ∂ν)=
      (n:ℝ)*(∫ ω,hinge t (average (fun i => X i ω)) ∂ν) := by
    simp only [hXX,sum_const,card_univ,Fintype.card_fin,nsmul_eq_mul]
    rw [←hcontact,hYh]
  have hya : ∀ᵐ ω ∂ν, average (fun i => X i ω)=lo ∨ average (fun i => X i ω)=hi := by
    apply hY.ae_mem_snd (t:={lo,hi}) (by simp)
    filter_upwards with ω
    unfold twoPoint
    split <;> simp
  let i : Fin n := ⟨0,hn⟩
  have hsup' : ∀ c< b, ν {ω | c< X i ω} ≠ 0 := by
    intro c hc
    have h := (hX i).measure_mem_eq (s:=Set.Ioi c) measurableSet_Ioi
    exact h ▸ hsup c hc
  exact contact_tail_necessary hn t lo hi b hlo hhi X hXi hct hya i hsup'

theorem conditional_jensen_mean {Ω : Type*} [MeasurableSpace Ω]
    {μ : Measure Ω} [IsFiniteMeasure μ] (Z : Ω → ℝ) (hZ : Integrable Z μ)
    (A : Set Ω) (hA : μ A ≠ 0) (m : ℝ)
    (hm : (∫ ω in A,Z ω ∂μ)=μ.real A*m)
    (φ : ℝ → ℝ) (hφ : ConvexOn ℝ Set.univ φ) (hφc : Continuous φ)
    (hφi : Integrable (φ ∘ Z) μ) :
    μ.real A*φ m ≤ ∫ ω in A,φ (Z ω) ∂μ := by
  letI : NeZero (μ.restrict A) := ⟨fun h => hA (Measure.restrict_eq_zero.mp h)⟩
  have hpos : 0<μ.real A := ENNReal.toReal_pos hA (measure_ne_top μ A)
  have h := hφ.map_average_le (μ:=μ.restrict A) hφc.continuousOn isClosed_univ
    (Filter.Eventually.of_forall (fun _ => Set.mem_univ _)) hZ.integrableOn hφi.integrableOn
  rw [MeasureTheory.average_eq,MeasureTheory.average_eq,Measure.real_def,Measure.restrict_apply_univ] at h
  have he : ((μ A).toReal)⁻¹ • (∫ ω in A,Z ω ∂μ)=m := by
    rw [hm,smul_eq_mul,Measure.real_def]
    have hpos' : 0<(μ A).toReal := hpos
    field_simp [hpos'.ne']
  rw [he] at h
  simp only [smul_eq_mul,←Measure.real_def] at h
  have h' := mul_le_mul_of_nonneg_left h hpos.le
  have he' : μ.real A*((μ.real A)⁻¹*(∫ ω in A,φ (Z ω) ∂μ))=∫ ω in A,φ (Z ω) ∂μ := by
    field_simp [hpos.ne']
  rw [he'] at h'
  exact h'

theorem two_point_convex_order {Ω : Type*} [MeasurableSpace Ω]
    {μ : Measure Ω} [IsFiniteMeasure μ] (Z : Ω → ℝ) (hZ : Measurable Z) (hZi : Integrable Z μ)
    (t lo hi : ℝ)
    (hlo0 : μ {ω | Z ω≤ t} ≠ 0) (hhi0 : μ {ω | t< Z ω} ≠ 0)
    (hlo : (∫ ω in {ω | Z ω≤ t},Z ω ∂μ)=μ.real {ω | Z ω≤ t}*lo)
    (hhi : (∫ ω in {ω | t< Z ω},Z ω ∂μ)=μ.real {ω | t< Z ω}*hi)
    (φ : ℝ → ℝ) (hφ : ConvexOn ℝ Set.univ φ) (hφc : Continuous φ)
    (hφi : Integrable (φ ∘ Z) μ) :
    (∫ ω,φ (twoPoint Z t lo hi ω) ∂μ) ≤ ∫ ω,φ (Z ω) ∂μ := by
  classical
  let A : Set Ω := {ω | Z ω≤ t}
  have hA : MeasurableSet A := measurableSet_le hZ measurable_const
  have hAc : Aᶜ={ω | t< Z ω} := by ext ω; simp [A,not_le]
  have hJlo := conditional_jensen_mean Z hZi A hlo0 lo hlo φ hφ hφc hφi
  have hJhi := conditional_jensen_mean Z hZi Aᶜ (by rw [hAc];exact hhi0) hi
      (by rw [hAc];exact hhi) φ hφ hφc hφi
  have he : (fun ω => φ (twoPoint Z t lo hi ω)) =
      A.piecewise (fun _ => φ lo) (fun _ => φ hi) := by
    funext ω
    simp [A,Set.piecewise,twoPoint]
    split <;> rfl
  rw [he,integral_piecewise hA (integrable_const _).integrableOn (integrable_const _).integrableOn,
    setIntegral_const,setIntegral_const]
  simp only [smul_eq_mul]
  have hsplit := integral_add_compl hA hφi
  exact calc
    _ ≤ (∫ ω in A,φ (Z ω) ∂μ)+(∫ ω in Aᶜ,φ (Z ω) ∂μ) := add_le_add hJlo hJhi
    _ = _ := hsplit

#print axioms hinge_split
#print axioms hinge_gap_identity
#print axioms gap_nonneg
#print axioms gap_zero_synchronizes
#print axioms upper_support_bound_pointwise
#print axioms integrable_hinge
#print axioms integrable_average
#print axioms expected_hinge_contact_zero
#print axioms expected_hinge_contact_sync
#print axioms expected_contact_forces_upper_support
#print axioms contact_tail_necessary
#print axioms measurable_hinge
#print axioms two_point_hinge_contact
#print axioms distribution_contact_and_support_necessity
#print axioms conditional_jensen_mean
#print axioms two_point_convex_order
end MWW
