import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.MeasureTheory.Measure.MeasureSpace
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.Analysis.Convex.Function
import Mathlib.Analysis.Convex.Jensen
import Mathlib.MeasureTheory.Integral.Lebesgue.Map
import Mathlib.MeasureTheory.Integral.Lebesgue.Add
import Mathlib.MeasureTheory.SpecificCodomains.Pi
import Mathlib.Data.Rat.Cast.Order
import Mathlib.Tactic

open Set MeasureTheory
open scoped BigOperators
namespace EnvelopeGap

noncomputable def project {d : ℕ} (u x : Fin d→ℝ) : ℝ := ∑ k, u k*x k

noncomputable def rationalDir {d : ℕ} (i j : Fin d) (q : ℚ) (k : Fin d) : ℝ :=
  if k=i then (q:ℝ)/Real.sqrt ((q:ℝ)^2+1)
  else if k=j then 1/Real.sqrt ((q:ℝ)^2+1) else 0

theorem denominator_pos (q : ℚ) : 0<Real.sqrt ((q:ℝ)^2+1) := by
  apply Real.sqrt_pos.2
  nlinarith [sq_nonneg (q:ℝ)]

theorem denominator_ge_one (q : ℚ) : 1≤Real.sqrt ((q:ℝ)^2+1) := by
  have h := Real.sq_sqrt (show 0≤(q:ℝ)^2+1 by positivity)
  nlinarith [denominator_pos q,sq_nonneg (q:ℝ)]

theorem rationalDir_project {d : ℕ} (i j : Fin d) (hne : i≠j) (q : ℚ) (x : Fin d→ℝ) :
    project (rationalDir i j q) x = ((q:ℝ)*x i+x j)/Real.sqrt ((q:ℝ)^2+1) := by
  classical
  let D := Real.sqrt ((q:ℝ)^2+1)
  have he : ∀ k : Fin d, rationalDir i j q k*x k =
      (if k=i then (q:ℝ)*x i/D else 0) + (if k=j then x j/D else 0) := by
    intro k
    by_cases hki : k=i
    · subst k
      simp [rationalDir,hne,D,div_mul_eq_mul_div]
    · by_cases hkj : k=j
      · subst k
        simp [rationalDir,hne.symm,D,div_eq_mul_inv,mul_comm]
      · simp [rationalDir,hki,hkj]
  unfold project
  simp_rw [he]
  rw [Finset.sum_add_distrib]
  simp [D,add_div]

theorem rationalDir_unit {d : ℕ} (i j : Fin d) (hne : i≠j) (q : ℚ) :
    project (rationalDir i j q) (rationalDir i j q)=1 := by
  rw [rationalDir_project i j hne]
  simp [rationalDir,hne.symm]
  have hD := Real.sq_sqrt (show 0≤(q:ℝ)^2+1 by positivity)
  have hp := denominator_pos q
  field_simp
  nlinarith

def Gap {d : ℕ} (a : ℝ) (u : Fin d→ℝ) : Set (Fin d→ℝ) :=
  {x | 0 < |project u x| ∧ |project u x| < a}

theorem rational_direction_hits {d : ℕ} (hd : 2≤d) (a : ℝ) (ha : 0<a)
    (x : Fin d→ℝ) (hx : x≠0) :
    ∃ i j : Fin d, i≠j ∧ ∃ q : ℚ, x∈Gap a (rationalDir i j q) := by
  have hix : ∃ i, x i≠0 := by
    by_contra h
    push Not at h
    exact hx (funext h)
  obtain ⟨i,hi⟩ := hix
  have hne : ∃ j : Fin d, i≠j := by
    by_cases hz : i=⟨0,by omega⟩
    · exact ⟨⟨1,by omega⟩,by rw [hz]; intro h; have hh := congrArg Fin.val h; change (0:ℕ)=1 at hh; omega⟩
    · exact ⟨⟨0,by omega⟩,hz⟩
  obtain ⟨j,hij⟩ := hne
  let t : ℝ := -x j/x i
  let δ : ℝ := a/(2*|x i|)
  have hδ : 0<δ := by
    unfold δ
    positivity
  obtain ⟨q,hq1,hq2⟩ := exists_rat_btwn (show t<t+δ by linarith)
  refine ⟨i,j,hij,q,?_⟩
  have he : (q:ℝ)*x i+x j = ((q:ℝ)-t)*x i := by
    unfold t
    field_simp
    ring
  have hnum : 0 < |(q:ℝ)*x i+x j| := by
    rw [he,abs_mul,abs_of_pos (sub_pos.mpr hq1)]
    exact mul_pos (sub_pos.mpr hq1) (abs_pos.mpr hi)
  have hnumb : |(q:ℝ)*x i+x j| < a := by
    rw [he,abs_mul,abs_of_pos (sub_pos.mpr hq1)]
    have h := mul_lt_mul_of_pos_right (show (q:ℝ)-t<δ by linarith) (abs_pos.mpr hi)
    have hh : δ*|x i|=a/2 := by
      unfold δ
      field_simp
    linarith
  change 0 < |project (rationalDir i j q) x| ∧ |project (rationalDir i j q) x| < a
  rw [rationalDir_project i j hij,abs_div,abs_of_pos (denominator_pos q)]
  exact ⟨div_pos hnum (denominator_pos q),
    (div_lt_iff₀ (denominator_pos q)).2 (lt_of_lt_of_le hnumb (by
      have := mul_le_mul_of_nonneg_left (denominator_ge_one q) ha.le
      simpa using this))⟩

theorem all_projection_gaps_zero {d : ℕ} (hd : 2≤d) (a : ℝ) (ha : 0<a)
    (μ : Measure (Fin d→ℝ)) (h : ∀ u : Fin d→ℝ, project u u=1 → μ (Gap a u)=0) :
    μ {x | x≠0}=0 := by
  classical
  let S := fun p : Fin d × Fin d × ℚ =>
    if p.1≠p.2.1 then Gap a (rationalDir p.1 p.2.1 p.2.2) else ∅
  have hS : ∀ p, μ (S p)=0 := by
    intro p
    by_cases hh : p.1≠p.2.1
    · simp [S,hh,h _ (rationalDir_unit _ _ hh _)]
    · simp [S,not_ne_iff.mp hh]
  have hsub : {x : Fin d→ℝ | x≠0} ⊆ ⋃ p, S p := by
    intro x hx
    obtain ⟨i,j,hij,q,hx'⟩ := rational_direction_hits hd a ha x hx
    exact mem_iUnion.2 ⟨(i,j,q),by simpa [S,hij] using hx'⟩
  exact measure_mono_null hsub (measure_iUnion_null hS)

noncomputable def hinge (t x : ℝ) : ℝ := max 0 (x-t)

theorem hinge_nonneg (t x : ℝ) : 0≤hinge t x := le_max_left _ _

theorem hinge_convex (t : ℝ) : ConvexOn ℝ univ (hinge t) := by
  refine ⟨convex_univ,?_⟩
  intro x _ y _ a b ha hb hab
  simp only [hinge,smul_eq_mul]
  apply max_le
  · positivity
  · have h1 := mul_le_mul_of_nonneg_left (le_max_right 0 (x-t)) ha
    have h2 := mul_le_mul_of_nonneg_left (le_max_right 0 (y-t)) hb
    have h3 := congrArg (fun z : ℝ => z*t) hab
    nlinarith

theorem hinge_measurable (t : ℝ) : Measurable (hinge t) := by
  unfold hinge
  fun_prop

theorem hinge_integrable {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) [IsFiniteMeasure μ]
    (f : Ω→ℝ) (hf : Integrable f μ) (t : ℝ) :
    Integrable (fun x => hinge t (f x)) μ := by
  exact (integrable_const 0).sup (hf.sub (integrable_const t))

noncomputable def call {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) (f : Ω→ℝ) (t : ℝ) : ℝ :=
  ∫ x, hinge t (f x) ∂μ

noncomputable def tent (a x : ℝ) : ℝ := hinge 0 x-2*hinge (a/2) x+hinge a x

theorem tent_values (a x : ℝ) (ha : 0<a) :
    tent a x = if x≤0 then 0 else if x≤a/2 then x else if x≤a then a-x else 0 := by
  unfold tent hinge
  split_ifs with h₁ h₂ h₃
  · rw [max_eq_left (by linarith),max_eq_left (by linarith),max_eq_left (by linarith)]
    ring
  · rw [max_eq_right (by linarith),max_eq_left (by linarith),max_eq_left (by linarith)]
    ring
  · rw [max_eq_right (by linarith),max_eq_right (by linarith),max_eq_left (by linarith)]
    ring
  · rw [max_eq_right (by linarith),max_eq_right (by linarith),max_eq_right (by linarith)]
    ring

theorem tent_nonnegative (a x : ℝ) (ha : 0<a) : 0≤tent a x := by
  rw [tent_values a x ha]
  split_ifs <;> linarith

theorem tent_pos (a x : ℝ) (ha : 0<a) : 0<tent a x ↔ 0<x ∧ x<a := by
  rw [tent_values a x ha]
  split_ifs with h1 h2 h3
  · constructor
    · intro hh; linarith
    · rintro ⟨hh,_⟩; linarith
  · constructor
    · intro hh; exact ⟨hh,by linarith⟩
    · exact And.left
  · constructor
    · intro hh; exact ⟨by linarith,by linarith⟩
    · rintro ⟨_,hh⟩; linarith
  · constructor
    · intro hh; linarith
    · rintro ⟨_,hh⟩; linarith

theorem tent_integrable {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) [IsFiniteMeasure μ]
    (f : Ω→ℝ) (hf : Integrable f μ) (a : ℝ) :
    Integrable (fun x => tent a (f x)) μ := by
  exact ((hinge_integrable μ f hf 0).sub ((hinge_integrable μ f hf (a/2)).const_mul 2)).add
    (hinge_integrable μ f hf a)

theorem tent_integral {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) [IsFiniteMeasure μ]
    (f : Ω→ℝ) (hf : Integrable f μ) (a : ℝ) :
    (∫ x, tent a (f x) ∂μ)=call μ f 0-2*call μ f (a/2)+call μ f a := by
  unfold tent call
  have hA : Integrable (fun x => hinge 0 (f x)-2*hinge (a/2) (f x)) μ :=
    (hinge_integrable μ f hf 0).sub ((hinge_integrable μ f hf (a/2)).const_mul 2)
  have hB : Integrable (fun x => 2*hinge (a/2) (f x)) μ :=
    (hinge_integrable μ f hf (a/2)).const_mul 2
  rw [integral_add hA (hinge_integrable μ f hf a), integral_sub (hinge_integrable μ f hf 0) hB,
    integral_const_mul]

theorem positive_gap_tent_zero {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) [IsFiniteMeasure μ]
    (f : Ω→ℝ) (hf : Integrable f μ) (a : ℝ) (ha : 0<a) :
    μ {x | 0<f x ∧ f x<a}=0 ↔ (∫ x, tent a (f x) ∂μ)=0 := by
  rw [integral_eq_zero_iff_of_nonneg (fun x => tent_nonnegative a (f x) ha)
    (tent_integrable μ f hf a)]
  rw [Filter.EventuallyEq, ae_iff]
  simp only [Pi.zero_apply]
  have he : {x | ¬tent a (f x)=0}={x | 0<f x ∧ f x<a} := by
    ext x
    change tent a (f x) ≠ 0 ↔ 0<f x ∧ f x<a
    constructor
    · intro h
      exact (tent_pos a (f x) ha).1 (lt_of_le_of_ne (tent_nonnegative a (f x) ha) h.symm)
    · intro h
      exact ((tent_pos a (f x) ha).2 h).ne'
  rw [he]

theorem transfer_positive_gap {Ω Ω' : Type*} [MeasurableSpace Ω] [MeasurableSpace Ω']
    (μ : Measure Ω) (ν : Measure Ω') [IsFiniteMeasure μ] [IsFiniteMeasure ν]
    (f : Ω→ℝ) (g : Ω'→ℝ) (hf : Integrable f μ) (hg : Integrable g ν)
    (a : ℝ) (ha : 0<a) (hgap : ν {x | 0<g x ∧ g x<a}=0)
    (h0 : call μ f 0=call ν g 0) (hmid : call μ f (a/2)=call ν g (a/2))
    (h1 : call μ f a=call ν g a) :
    μ {x | 0<f x ∧ f x<a}=0 := by
  have hv := (positive_gap_tent_zero ν g hg a ha).1 hgap
  apply (positive_gap_tent_zero μ f hf a ha).2
  rw [tent_integral μ f hf a,h0,hmid,h1,← tent_integral ν g hg a,hv]

theorem project_neg {d : ℕ} (u x : Fin d→ℝ) : project (-u) x= -project u x := by
  simp [project,Finset.sum_neg_distrib]

theorem project_neg_unit {d : ℕ} (u : Fin d→ℝ) (hu : project u u=1) :
    project (-u) (-u)=1 := by simpa [project] using hu

theorem directional_hinge_obstruction {d : ℕ} (hd : 2≤d)
    (μ : Measure (Fin d→ℝ)) (ν : Measure ℝ) [IsFiniteMeasure μ] [IsFiniteMeasure ν]
    (hν : Integrable (fun x : ℝ => x) ν) (a : ℝ) (ha : 0<a)
    (hgap : ν {x : ℝ | 0<x ∧ x<a}=0)
    (hi : ∀ u, project u u=1 → Integrable (project u) μ)
    (hc : ∀ u, project u u=1 → ∀ t≥0, call μ (project u) t=call ν (fun x=>x) t) :
    μ {x | x≠0}=0 := by
  apply all_projection_gaps_zero hd a ha μ
  intro u hu
  have hpos := transfer_positive_gap μ ν (project u) (fun x=>x) (hi u hu) hν a ha hgap
    (hc u hu 0 (by norm_num)) (hc u hu (a/2) (by positivity)) (hc u hu a ha.le)
  have hun := project_neg_unit u hu
  have hneg := transfer_positive_gap μ ν (project (-u)) (fun x=>x) (hi (-u) hun) hν a ha hgap
    (hc (-u) hun 0 (by norm_num)) (hc (-u) hun (a/2) (by positivity)) (hc (-u) hun a ha.le)
  have hsub : Gap a u ⊆ {x | 0<project u x ∧ project u x<a} ∪
      {x | 0<project (-u) x ∧ project (-u) x<a} := by
    intro x hx
    change 0 < |project u x| ∧ |project u x| < a at hx
    by_cases hs : 0≤project u x
    · left
      simpa [abs_of_nonneg hs] using hx
    · right
      simpa [project_neg,abs_of_neg (lt_of_not_ge hs)] using hx
  exact measure_mono_null hsub (measure_union_null hpos hneg)

noncomputable def scaledMix (ν : Measure ℝ) (e : ℝ) : Measure ℝ :=
  ENNReal.ofReal (1-e) • Measure.map (fun x : ℝ => x/(1-e)) ν +
    ENNReal.ofReal e • Measure.dirac 0

theorem hinge_scale (s t x : ℝ) (hs : 0<s) :
    s*hinge t (x/s)=hinge (s*t) x := by
  unfold hinge
  rw [mul_max_of_nonneg _ _ hs.le,mul_zero]
  congr 1
  field_simp

theorem scaledMix_call (ν : Measure ℝ) [IsFiniteMeasure ν]
    (hi : Integrable (fun x : ℝ => x) ν) (e t : ℝ) (he : 0≤e) (he1 : e<1) (ht : 0≤t) :
    call (scaledMix ν e) (fun x=>x) t = call ν (fun x=>x) ((1-e)*t) := by
  let s := 1-e
  have hs : 0<s := by dsimp [s]; linarith
  have hm : Measurable (fun x : ℝ => x/s) := by fun_prop
  have hInt : Integrable (fun x : ℝ => hinge t x) (Measure.map (fun x : ℝ => x/s) ν) := by
    apply (integrable_map_measure (hinge_measurable t).aestronglyMeasurable hm.aemeasurable).2
    exact hinge_integrable ν _ (hi.div_const s) t
  have hDirac : Integrable (fun x : ℝ => hinge t x) (Measure.dirac 0) := integrable_dirac (by simp)
  change (∫ x, hinge t x ∂(ENNReal.ofReal s • Measure.map (fun x : ℝ => x/s) ν +
    ENNReal.ofReal e • Measure.dirac 0))=∫ x, hinge (s*t) x ∂ν
  rw [integral_add_measure (hInt.smul_measure ENNReal.ofReal_ne_top)
    (hDirac.smul_measure ENNReal.ofReal_ne_top), integral_smul_measure,integral_smul_measure,
    integral_map hm.aemeasurable (hinge_measurable t).aestronglyMeasurable,integral_dirac]
  simp only [ENNReal.toReal_ofReal hs.le,ENNReal.toReal_ofReal he,smul_eq_mul,hinge]
  rw [max_eq_left (by linarith : 0-t≤0),mul_zero,add_zero,← integral_const_mul]
  apply integral_congr_ae
  exact Filter.Eventually.of_forall (fun x => hinge_scale s t x hs)

theorem hinge_shift_le (t s x : ℝ) : hinge t x≤hinge s x+|s-t| := by
  unfold hinge
  apply max_le
  · positivity
  · linarith [le_max_right 0 (x-s),le_abs_self (s-t)]

theorem call_lipschitz_upper {Ω : Type*} [MeasurableSpace Ω]
    (ν : Measure Ω) [IsProbabilityMeasure ν] (f : Ω→ℝ) (hf : Integrable f ν) (t s : ℝ) :
    call ν f t ≤ call ν f s+|s-t| := by
  unfold call
  have he : (∫ x, hinge s (f x)+|s-t| ∂ν)=(∫ x, hinge s (f x) ∂ν)+|s-t| := by
    rw [integral_add (hinge_integrable ν f hf s) (integrable_const _), integral_const]
    simp
  rw [← he]
  exact integral_mono (hinge_integrable ν f hf t)
    ((hinge_integrable ν f hf s).add (integrable_const _)) (fun x => hinge_shift_le t s (f x))

theorem anisotropic_projection_squeeze {Ω : Type*} [MeasurableSpace Ω]
    (μ : Measure Ω) (ν : Measure ℝ) [IsProbabilityMeasure ν]
    (f : Ω→ℝ) (hν : Integrable (fun x : ℝ => x) ν)
    (t : ℝ) (ht : 0≤t)
    (hlo : call ν (fun x=>x) t ≤ call μ f t)
    (hup : ∀ e : ℝ, 0<e → e<1 → call μ f t ≤ call (scaledMix ν e) (fun x=>x) t) :
    call μ f t=call ν (fun x=>x) t := by
  apply le_antisymm _ hlo
  by_contra! hbad
  let δ := call μ f t-call ν (fun x=>x) t
  have hδ : 0<δ := sub_pos.mpr hbad
  let e := min (1/2) (δ/(2*(t+1)))
  have he : 0<e := by unfold e; positivity
  have he1 : e<1 := lt_of_le_of_lt (min_le_left _ _) (by norm_num)
  have hh := hup e he he1
  rw [scaledMix_call ν hν e t he.le he1 ht] at hh
  have hL := call_lipschitz_upper ν (fun x : ℝ=>x) hν ((1-e)*t) t
  have hL' : call ν (fun x=>x) ((1-e)*t)≤call ν (fun x=>x) t+e*t := by
    have heq : t-(1-e)*t=e*t := by ring
    rwa [heq,abs_of_nonneg (mul_nonneg he.le ht)] at hL
  have hE : e ≤ δ/(2*(t+1)) := min_le_right _ _
  have hE' := (le_div_iff₀ (show 0<2*(t+1) by linarith)).1 hE
  dsimp [δ] at hE'
  nlinarith

theorem no_common_projected_least {d : ℕ} (hd : 2≤d)
    (μ : Measure (Fin d→ℝ)) (ν : Measure ℝ) [IsFiniteMeasure μ] [IsProbabilityMeasure ν]
    (hν : Integrable (fun x : ℝ=>x) ν) (a : ℝ) (ha : 0<a)
    (hgap : ν {x : ℝ | 0<x ∧ x<a}=0)
    (hnonzero : 0<call ν (fun x=>x) 0)
    (hi : ∀ u, project u u=1 → Integrable (project u) μ)
    (hlo : ∀ u, project u u=1 → ∀ t≥0, call ν (fun x=>x) t≤call μ (project u) t)
    (hup : ∀ u, project u u=1 → ∀ t≥0, ∀ e : ℝ, 0<e → e<1 →
      call μ (project u) t≤call (scaledMix ν e) (fun x=>x) t) :
    False := by
  have hc : ∀ u, project u u=1 → ∀ t≥0, call μ (project u) t=call ν (fun x=>x) t :=
    fun u hu t ht => anisotropic_projection_squeeze μ ν (project u) hν t ht
      (hlo u hu t ht) (hup u hu t ht)
  have hzero := directional_hinge_obstruction hd μ ν hν a ha hgap hi hc
  let u := rationalDir (⟨0,by omega⟩ : Fin d) ⟨1,by omega⟩ 0
  have hu : project u u=1 := rationalDir_unit _ _ (by
    intro h
    have hh := congrArg Fin.val h
    change (0:ℕ)=1 at hh
    omega) _
  have hAE : ∀ᵐ x ∂μ, x=0 := by
    rw [ae_iff]
    exact hzero
  have hcall : call μ (project u) 0=0 := by
    unfold call
    calc
      _ = ∫ _x, (0:ℝ) ∂μ := integral_congr_ae (hAE.mono fun x hx => by simp [hx,project,hinge])
      _ = _ := integral_zero _ _
  have he := hc u hu 0 (by norm_num)
  rw [hcall] at he
  linarith

section ConvexOrder

variable {V W : Type*} [AddCommMonoid V] [Module ℝ V] [MeasurableSpace V]
    [AddCommMonoid W] [Module ℝ W] [MeasurableSpace W]

def ConvexLE (μ ν : Measure V) : Prop :=
  ∀ f : V→ℝ, ConvexOn ℝ univ f → Measurable f → (∀ x, 0≤f x) →
    (∫⁻ x, ENNReal.ofReal (f x) ∂μ) ≤ ∫⁻ x, ENNReal.ofReal (f x) ∂ν

theorem convexLE_map (μ ν : Measure V) (g : V→ₗ[ℝ] W) (hg : Measurable g)
    (h : ConvexLE μ ν) :
    ConvexLE (Measure.map g μ) (Measure.map g ν) := by
  intro f hf hfm hfn
  have hm : Measurable (fun x => ENNReal.ofReal (f x)) := hfm.ennreal_ofReal
  rw [lintegral_map hm hg, lintegral_map hm hg]
  exact h (f ∘ g) (by simpa using hf.comp_linearMap g) (hfm.comp hg) (fun x => hfn _)

theorem convex_mixture_upper (μ ν₁ ν₂ : Measure V) (s e : ℝ) (hs : 0≤s) (he : 0≤e)
    (hse : s+e=1) (g₁ g₂ : V→V) (hm₁ : Measurable g₁) (hm₂ : Measurable g₂)
    (hdec : ∀ x, x=s • g₁ x+e • g₂ x)
    (h₁ : ConvexLE (Measure.map g₁ μ) ν₁) (h₂ : ConvexLE (Measure.map g₂ μ) ν₂) :
    ConvexLE μ (ENNReal.ofReal s • ν₁+ENNReal.ofReal e • ν₂) := by
  intro f hfc hfm hfn
  have hm : Measurable (fun x => ENNReal.ofReal (f x)) := hfm.ennreal_ofReal
  have hj : ∀ x, ENNReal.ofReal (f x) ≤
      ENNReal.ofReal s * ENNReal.ofReal (f (g₁ x)) +
      ENNReal.ofReal e * ENNReal.ofReal (f (g₂ x)) := by
    intro x
    have hh := hfc.2 (mem_univ (g₁ x)) (mem_univ (g₂ x)) hs he hse
    rw [← hdec x] at hh
    simp only [smul_eq_mul] at hh
    have hh' := ENNReal.ofReal_le_ofReal hh
    rwa [ENNReal.ofReal_add (mul_nonneg hs (hfn _)) (mul_nonneg he (hfn _)),ENNReal.ofReal_mul hs,ENNReal.ofReal_mul he] at hh'
  rw [lintegral_add_measure,lintegral_smul_measure,lintegral_smul_measure]
  calc
    _ ≤ ∫⁻ x, ENNReal.ofReal s * ENNReal.ofReal (f (g₁ x)) +
       ENNReal.ofReal e * ENNReal.ofReal (f (g₂ x)) ∂μ := lintegral_mono hj
    _ = ENNReal.ofReal s*(∫⁻ x, ENNReal.ofReal (f (g₁ x)) ∂μ) +
        ENNReal.ofReal e*(∫⁻ x, ENNReal.ofReal (f (g₂ x)) ∂μ) := by
      have hm1 : Measurable (fun x => ENNReal.ofReal (f (g₁ x))) := hm.comp hm₁
      have hm2 : Measurable (fun x => ENNReal.ofReal (f (g₂ x))) := hm.comp hm₂
      have hm3 : Measurable (fun x => ENNReal.ofReal s * ENNReal.ofReal (f (g₁ x))) := measurable_const.mul hm1
      rw [lintegral_add_left hm3,lintegral_const_mul _ hm1,lintegral_const_mul _ hm2]
    _ ≤ _ := by
      rw [← lintegral_map hm hm₁,← lintegral_map hm hm₂]
      exact add_le_add (mul_le_mul_right (h₁ f hfc hfm hfn) _) (mul_le_mul_right (h₂ f hfc hfm hfn) _)

end ConvexOrder

noncomputable def projectLinear {d : ℕ} (u : Fin d→ℝ) : (Fin d→ℝ) →ₗ[ℝ] ℝ where
  toFun := project u
  map_add' x y := by simp [project, mul_add,Finset.sum_add_distrib]
  map_smul' a x := by
    simp only [project,Pi.smul_apply,smul_eq_mul,RingHom.id_apply,Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro k _
    ring

theorem project_measurable {d : ℕ} (u : Fin d→ℝ) : Measurable (project u) := by
  unfold project
  fun_prop

noncomputable def lineLinear {d : ℕ} (u : Fin d→ℝ) (s : ℝ) : ℝ →ₗ[ℝ] (Fin d→ℝ) where
  toFun x k := x/s*u k
  map_add' x y := by funext k; simp [add_div,add_mul]
  map_smul' a x := by funext k; simp [mul_div_assoc,mul_assoc]

noncomputable def scaleLinear {d : ℕ} (s : ℝ) : (Fin d→ℝ) →ₗ[ℝ] (Fin d→ℝ) where
  toFun x k := x k/s
  map_add' x y := by funext k; simp [add_div]
  map_smul' a x := by funext k; simp [mul_div_assoc]

theorem line_measurable {d : ℕ} (u : Fin d→ℝ) (s : ℝ) : Measurable (lineLinear u s) := by
  apply measurable_pi_lambda
  intro k
  change Measurable (fun x : ℝ => x/s*u k)
  fun_prop

theorem scale_measurable {d : ℕ} (s : ℝ) : Measurable (scaleLinear (d:=d) s) := by
  apply measurable_pi_lambda
  intro k
  change Measurable (fun x : Fin d→ℝ => x k/s)
  fun_prop

noncomputable def residual {d : ℕ} (u x : Fin d→ℝ) : Fin d→ℝ :=
  fun k => x k-project u x*u k

theorem residual_measurable {d : ℕ} (u : Fin d→ℝ) : Measurable (residual u) := by
  apply measurable_pi_lambda
  intro k
  exact (measurable_pi_apply k).sub ((project_measurable u).mul measurable_const)

theorem project_line {d : ℕ} (u : Fin d→ℝ) (hu : project u u=1) (s x : ℝ) :
    project u (lineLinear u s x)=x/s := by
  unfold project at hu ⊢
  calc
    _ = (x/s)*∑ k, u k*u k := by
      rw [Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro k _
      change u k*(x/s*u k)=_
      ring
    _ = _ := by rw [hu,mul_one]

theorem project_scale {d : ℕ} (u x : Fin d→ℝ) (e : ℝ) :
    project u (scaleLinear e x)=project u x/e := by
  unfold project
  rw [Finset.sum_div]
  apply Finset.sum_congr rfl
  intro k _
  change u k*(x k/e)=_
  ring

noncomputable def anisotropicLaw {d : ℕ} (u : Fin d→ℝ) (ν : Measure ℝ)
    (U : Measure (Fin d→ℝ)) (e : ℝ) : Measure (Fin d→ℝ) :=
  ENNReal.ofReal (1-e) • Measure.map (lineLinear u (1-e)) ν +
    ENNReal.ofReal e • Measure.map (scaleLinear e) U

theorem anisotropic_upper {d : ℕ} (u : Fin d→ℝ) (μ : Measure (Fin d→ℝ))
    (ν : Measure ℝ) (U : Measure (Fin d→ℝ)) (e : ℝ) (he : 0<e) (he1 : e<1)
    (h₁ : ConvexLE (Measure.map (project u) μ) ν)
    (h₂ : ConvexLE (Measure.map (residual u) μ) U) :
    ConvexLE μ (anisotropicLaw u ν U e) := by
  have hline := convexLE_map _ _ (lineLinear u (1-e)) (line_measurable u _) h₁
  have hscale := convexLE_map _ _ (scaleLinear e) (scale_measurable _) h₂
  rw [Measure.map_map (line_measurable u _) (project_measurable u)] at hline
  rw [Measure.map_map (scale_measurable _) (residual_measurable u)] at hscale
  apply convex_mixture_upper μ _ _ (1-e) e (by linarith) he.le (by ring)
    ((lineLinear u (1-e)) ∘ project u) ((scaleLinear e) ∘ residual u)
    ((line_measurable u _).comp (project_measurable u))
    ((scale_measurable _).comp (residual_measurable u)) _ hline hscale
  intro x
  funext k
  change x k = (1-e)*(project u x/(1-e)*u k)+e*((x k-project u x*u k)/e)
  have hne : 1-e≠0 := by linarith
  field_simp
  ring

theorem anisotropic_projected_law {d : ℕ} (u : Fin d→ℝ) (hu : project u u=1)
    (ν : Measure ℝ) (U : Measure (Fin d→ℝ)) (e : ℝ)
    (hU : Measure.map (project u) U=Measure.dirac 0) :
    Measure.map (project u) (anisotropicLaw u ν U e)=scaledMix ν e := by
  unfold anisotropicLaw scaledMix
  rw [Measure.map_add _ _ (project_measurable u),Measure.map_smul,Measure.map_smul,
    Measure.map_map (project_measurable u) (line_measurable u _),
    Measure.map_map (project_measurable u) (scale_measurable _)]
  have he1 : project u ∘ lineLinear u (1-e) = fun x : ℝ => x/(1-e) :=
    funext (project_line u hu (1-e))
  have he2 : project u ∘ scaleLinear e = (fun x : ℝ => x/e) ∘ project u :=
    funext (fun x => project_scale u x e)
  rw [he1,he2,← Measure.map_map (by fun_prop : Measurable (fun x : ℝ=>x/e)) (project_measurable u),
    hU, Measure.map_dirac' (by fun_prop : Measurable (fun x : ℝ=>x/e)) 0]
  simp

section LeastUpper

def Upper {V : Type*} [AddCommMonoid V] [Module ℝ V] [MeasurableSpace V]
    (C : Set (Measure V)) (Y : Measure V) : Prop :=
  ∀ μ∈C, ConvexLE μ Y

def LeastUpper {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] [MeasurableSpace V]
    (C : Set (Measure V)) (Y : Measure V) : Prop :=
  Upper C Y ∧ ∀ W, Upper C W → W univ=1 → Integrable (fun x : V=>x) W → ConvexLE Y W

theorem convexLE_hinge {Ω : Type*} [AddCommMonoid Ω] [Module ℝ Ω] [MeasurableSpace Ω]
    (μ ν : Measure Ω) (f : Ω→ℝ) (hconv : ConvexOn ℝ univ f) (hfm : Measurable f)
    (hfn : ∀x,0≤f x) (hμ : Integrable f μ) (hν : Integrable f ν)
    (h : ConvexLE μ ν) : (∫ x, f x ∂μ) ≤ ∫ x, f x ∂ν := by
  rw [integral_eq_lintegral_of_nonneg_ae (Filter.Eventually.of_forall hfn) hμ.aestronglyMeasurable,
    integral_eq_lintegral_of_nonneg_ae (Filter.Eventually.of_forall hfn) hν.aestronglyMeasurable]
  exact ENNReal.toReal_mono (Integrable.lintegral_lt_top hν).ne (h f hconv hfm hfn)

theorem convexLE_call (μ ν : Measure ℝ) [IsFiniteMeasure μ] [IsFiniteMeasure ν]
    (hμ : Integrable (fun x : ℝ=>x) μ) (hν : Integrable (fun x : ℝ=>x) ν)
    (h : ConvexLE μ ν) (t : ℝ) : call μ id t≤call ν id t :=
  convexLE_hinge μ ν (hinge t) (hinge_convex t) (hinge_measurable t) (hinge_nonneg t)
    (hinge_integrable μ _ hμ t) (hinge_integrable ν _ hν t) h

theorem integrable_project {d : ℕ} (μ : Measure (Fin d→ℝ)) (hi : Integrable id μ)
    (u : Fin d→ℝ) : Integrable (project u) μ := by
  unfold project
  exact integrable_finset_sum _ (fun k _ => (hi.eval k).const_mul (u k))

theorem projected_identity_integrable {d : ℕ} (μ : Measure (Fin d→ℝ)) (hi : Integrable id μ)
    (u : Fin d→ℝ) : Integrable id (Measure.map (project u) μ) := by
  apply (integrable_map_measure measurable_id.aestronglyMeasurable (project_measurable u).aemeasurable).2
  exact integrable_project μ hi u

theorem projected_call {d : ℕ} (μ : Measure (Fin d→ℝ)) (u : Fin d→ℝ) (t : ℝ) :
    call (Measure.map (project u) μ) id t=call μ (project u) t := by
  unfold call
  exact integral_map (project_measurable u).aemeasurable (hinge_measurable t).aestronglyMeasurable

theorem anisotropic_mass {d : ℕ} (ν : Measure ℝ) (U : Measure (Fin d→ℝ))
    (hν : ν univ=1) (hU : U univ=1) (u : Fin d→ℝ) (e : ℝ) (he : 0≤e) (he1 : e≤1) :
    anisotropicLaw u ν U e univ=1 := by
  unfold anisotropicLaw
  rw [Measure.add_apply,Measure.smul_apply,Measure.smul_apply,
    Measure.map_apply (line_measurable u _) MeasurableSet.univ,
    Measure.map_apply (scale_measurable _) MeasurableSet.univ]
  simp only [preimage_univ,hν,hU,smul_eq_mul,mul_one]
  rw [← ENNReal.ofReal_add (by linarith) he]
  simp

theorem anisotropic_integrable {d : ℕ} (ν : Measure ℝ) (U : Measure (Fin d→ℝ))
    (hν : Integrable id ν) (hU : Integrable id U) (u : Fin d→ℝ) (e : ℝ) :
    Integrable id (anisotropicLaw u ν U e) := by
  have hl : Integrable id (Measure.map (lineLinear u (1-e)) ν) := by
    apply (integrable_map_measure measurable_id.aestronglyMeasurable (line_measurable u _).aemeasurable).2
    apply Integrable.of_eval
    intro k
    exact (hν.div_const (1-e)).mul_const (u k)
  have hs : Integrable id (Measure.map (scaleLinear e) U) := by
    apply (integrable_map_measure measurable_id.aestronglyMeasurable (scale_measurable _).aemeasurable).2
    apply Integrable.of_eval
    intro k
    exact (hU.eval k).div_const e
  exact (hl.smul_measure ENNReal.ofReal_ne_top).add_measure (hs.smul_measure ENNReal.ofReal_ne_top)

theorem directional_no_least {d : ℕ} (hd : 2≤d)
    (C : Set (Measure (Fin d→ℝ))) (C₁ : Set (Measure ℝ))
    (ν : Measure ℝ) [IsProbabilityMeasure ν] (hν : Integrable id ν)
    (hScalar : LeastUpper C₁ ν)
    (hproj : ∀ u, project u u=1 → ∀ μ∈C, Measure.map (project u) μ∈C₁)
    (hemb : ∀ u, project u u=1 → ∀ Z∈C₁, Measure.map (lineLinear u 1) Z∈C)
    (hres : ∀ u, project u u=1 → ∃ U : Measure (Fin d→ℝ),
      U univ=1 ∧ Integrable id U ∧ Measure.map (project u) U=Measure.dirac 0 ∧
      ∀ μ∈C, ConvexLE (Measure.map (residual u) μ) U)
    (a : ℝ) (ha : 0<a) (hgap : ν {x : ℝ | 0<x ∧ x<a}=0) (hpos : 0<call ν id 0)
    (Y : Measure (Fin d→ℝ)) [IsProbabilityMeasure Y] (hY : Integrable id Y) :
    ¬LeastUpper C Y := by
  intro hleast
  apply no_common_projected_least hd Y ν hν a ha hgap hpos (fun u _ => integrable_project Y hY u)
  · intro u hu t ht
    let P := Measure.map (project u) Y
    have hP : Integrable id P := projected_identity_integrable Y hY u
    letI : IsProbabilityMeasure P := ⟨by simp [P,Measure.map_apply (project_measurable u) MeasurableSet.univ]⟩
    have hUp : Upper C₁ P := by
      intro Z hZ
      have h := convexLE_map _ _ (projectLinear u) (project_measurable u)
        (hleast.1 _ (hemb u hu Z hZ))
      change ConvexLE (Measure.map (project u) (Measure.map (lineLinear u 1) Z)) P at h
      rw [Measure.map_map (project_measurable u) (line_measurable u 1)] at h
      have he : project u ∘ lineLinear u 1=id := funext (fun x => by simp [project_line u hu])
      simpa [he] using h
    have hh := convexLE_call ν P hν hP (hScalar.2 P hUp (by simp) hP) t
    rw [projected_call Y u t] at hh
    exact hh
  · intro u hu t ht e he he1
    obtain ⟨U,hUm,hUi,hUproj,hUup⟩ := hres u hu
    let W := anisotropicLaw u ν U e
    have hW : Upper C W := fun μ hμ =>
      anisotropic_upper u μ ν U e he he1 (hScalar.1 _ (hproj u hu μ hμ)) (hUup μ hμ)
    have hWm := anisotropic_mass ν U (by simp) hUm u e he.le he1.le
    have hWi := anisotropic_integrable ν U hν hUi u e
    have h := convexLE_map _ _ (projectLinear u) (project_measurable u) (hleast.2 W hW hWm hWi)
    change ConvexLE (Measure.map (project u) Y) (Measure.map (project u) W) at h
    letI : IsProbabilityMeasure W := ⟨hWm⟩
    letI : IsProbabilityMeasure (Measure.map (project u) W) :=
      ⟨by simp [Measure.map_apply (project_measurable u) MeasurableSet.univ]⟩
    letI : IsProbabilityMeasure (Measure.map (project u) Y) :=
      ⟨by simp [Measure.map_apply (project_measurable u) MeasurableSet.univ]⟩
    have hh := convexLE_call _ _ (projected_identity_integrable Y hY u)
      (projected_identity_integrable W hWi u) h t
    rw [projected_call Y u t, anisotropic_projected_law u hu ν U e hUproj] at hh
    exact hh

end LeastUpper
section CoordinateAggregate

noncomputable def axis {d : ℕ} (i k : Fin d) : ℝ := if k=i then 1 else 0

theorem axis_project {d : ℕ} (i : Fin d) (x : Fin d→ℝ) : project (axis i) x=x i := by
  classical
  unfold project axis
  simp [ite_mul]

theorem axis_unit {d : ℕ} (i : Fin d) : project (axis i) (axis i)=1 := by
  rw [axis_project]
  simp [axis]

noncomputable def coordinateLaw (d : ℕ) (ν : Measure ℝ) : Measure (Fin d→ℝ) :=
  ENNReal.ofReal (1/(d:ℝ)) • ∑ i : Fin d, Measure.map (lineLinear (axis i) (1/(d:ℝ))) ν

theorem coordinate_decomp (d : ℕ) (hd : 0<d) (x : Fin d→ℝ) :
    (∑ i : Fin d, (1/(d:ℝ)) • lineLinear (axis i) (1/(d:ℝ)) (x i))=x := by
  have hdn : (d:ℝ)≠0 := by exact_mod_cast hd.ne'
  funext k
  simp only [Finset.sum_apply,Pi.smul_apply,smul_eq_mul]
  have h : ∀ i : Fin d, (1/(d:ℝ))*(lineLinear (axis i) (1/(d:ℝ)) (x i)) k = if k=i then x i else 0 := by
    intro i
    change (1/(d:ℝ))*(x i/(1/(d:ℝ))*axis i k)=_
    by_cases he : k=i
    · simp [axis,he]
      field_simp
    · simp [axis,he]
  simp_rw [h]
  simp

theorem coordinate_upper (d : ℕ) (hd : 0<d) (μ : Measure (Fin d→ℝ)) (ν : Measure ℝ)
    (h : ∀ i : Fin d, ConvexLE (Measure.map (fun x=>x i) μ) ν) :
    ConvexLE μ (coordinateLaw d ν) := by
  let w : ℝ := 1/(d:ℝ)
  have hw : 0<w := by unfold w; positivity
  have hsum : ∑ i : Fin d, w = 1 := by
    have hdn : (d:ℝ)≠0 := by exact_mod_cast hd.ne'
    simp [w,nsmul_eq_mul,hdn]
  intro f hfc hfm hfn
  have hm : Measurable (fun x => ENNReal.ofReal (f x)) := hfm.ennreal_ofReal
  have hj : ∀ x : Fin d→ℝ, ENNReal.ofReal (f x)≤
      ∑ i : Fin d, ENNReal.ofReal w*ENNReal.ofReal (f (lineLinear (axis i) w (x i))) := by
    intro x
    have hh := hfc.map_sum_le (t:=Finset.univ) (w:=fun _ : Fin d => w)
      (p:=fun i => lineLinear (axis i) w (x i)) (fun _ _ => hw.le) hsum
      (fun _ _ => mem_univ _)
    rw [coordinate_decomp d hd x] at hh
    simp only [smul_eq_mul] at hh
    have h' := ENNReal.ofReal_le_ofReal hh
    rw [ENNReal.ofReal_sum_of_nonneg (fun i _ => mul_nonneg hw.le (hfn _))] at h'
    simpa only [ENNReal.ofReal_mul hw.le] using h'
  have hme : ∀ i : Fin d, Measurable (fun x : Fin d→ℝ =>
      ENNReal.ofReal w*ENNReal.ofReal (f (lineLinear (axis i) w (x i)))) := fun i =>
    measurable_const.mul (hm.comp ((line_measurable (axis i) w).comp (measurable_pi_apply i)))
  unfold coordinateLaw
  rw [lintegral_smul_measure,lintegral_finset_sum_measure]
  calc
    _ ≤ ∫⁻ x, ∑ i : Fin d, ENNReal.ofReal w*ENNReal.ofReal (f (lineLinear (axis i) w (x i))) ∂μ :=
      lintegral_mono hj
    _ = ∑ i : Fin d, ENNReal.ofReal w*(∫⁻ x, ENNReal.ofReal (f (lineLinear (axis i) w (x i))) ∂μ) := by
      rw [lintegral_finset_sum _ (fun i _ => hme i)]
      apply Finset.sum_congr rfl
      intro i _
      have hm' : Measurable (fun x : Fin d→ℝ => ENNReal.ofReal (f (lineLinear (axis i) w (x i)))) :=
        hm.comp ((line_measurable (axis i) w).comp (measurable_pi_apply i))
      rw [lintegral_const_mul _ hm']
    _ ≤ _ := by
      change _ ≤ ENNReal.ofReal w * ∑ i : Fin d, ∫⁻ x, ENNReal.ofReal (f x) ∂Measure.map (lineLinear (axis i) w) ν
      rw [Finset.mul_sum]
      apply Finset.sum_le_sum
      intro i _
      apply mul_le_mul_right
      have hh := convexLE_map _ _ (lineLinear (axis i) w) (line_measurable _ _) (h i)
      have hI := hh f hfc hfm hfn
      rw [Measure.map_map (line_measurable _ _) (measurable_pi_apply i)] at hI
      rw [lintegral_map hm ((line_measurable _ _).comp (measurable_pi_apply i))] at hI
      exact hI

theorem coordinate_mass (d : ℕ) (hd : 0<d) (ν : Measure ℝ) (hν : ν univ=1) :
    coordinateLaw d ν univ=1 := by
  unfold coordinateLaw
  rw [Measure.smul_apply,Measure.finset_sum_apply]
  have hdn : (d:ENNReal)≠0 := by exact_mod_cast hd.ne'
  simp only [Measure.map_apply (line_measurable _ _) MeasurableSet.univ,preimage_univ,hν,
    Finset.sum_const,Finset.card_univ,Fintype.card_fin,nsmul_eq_mul,mul_one,smul_eq_mul]
  rw [ENNReal.ofReal_div_of_pos (by exact_mod_cast hd),ENNReal.ofReal_one,
    ENNReal.ofReal_natCast, one_div,ENNReal.inv_mul_cancel hdn (ENNReal.natCast_ne_top d)]

theorem coordinate_integrable (d : ℕ) (ν : Measure ℝ) (hν : Integrable id ν) :
    Integrable id (coordinateLaw d ν) := by
  unfold coordinateLaw
  apply Integrable.smul_measure _ ENNReal.ofReal_ne_top
  apply integrable_finset_sum_measure.2
  intro i _
  apply (integrable_map_measure measurable_id.aestronglyMeasurable (line_measurable _ _).aemeasurable).2
  apply Integrable.of_eval
  intro k
  exact (hν.div_const _).mul_const (axis i k)

noncomputable def residualLinear {d : ℕ} (u : Fin d→ℝ) : (Fin d→ℝ) →ₗ[ℝ] (Fin d→ℝ) :=
  LinearMap.id - (lineLinear u 1).comp (projectLinear u)

theorem residualLinear_apply {d : ℕ} (u x : Fin d→ℝ) : residualLinear u x=residual u x := by
  funext k
  change x k-(project u x/1*u k)=_
  simp [residual]

theorem project_residual_zero {d : ℕ} (u : Fin d→ℝ) (hu : project u u=1) (x : Fin d→ℝ) :
    project u (residual u x)=0 := by
  rw [← residualLinear_apply]
  change projectLinear u (residualLinear u x)=0
  rw [residualLinear,LinearMap.sub_apply,LinearMap.id_apply,LinearMap.comp_apply,map_sub]
  change project u x-project u (lineLinear u 1 (project u x))=0
  rw [project_line u hu]
  ring

theorem residual_projected_law {d : ℕ} (u : Fin d→ℝ) (hu : project u u=1)
    (U : Measure (Fin d→ℝ)) (hU : U univ=1) :
    Measure.map (project u) (Measure.map (residual u) U)=Measure.dirac 0 := by
  rw [Measure.map_map (project_measurable u) (residual_measurable u)]
  have h : project u ∘ residual u = fun _=>0 := funext (project_residual_zero u hu)
  rw [h,Measure.map_const,hU,one_smul]

theorem residual_identity_integrable {d : ℕ} (u : Fin d→ℝ) (U : Measure (Fin d→ℝ))
    (hU : Integrable id U) : Integrable id (Measure.map (residual u) U) := by
  apply (integrable_map_measure measurable_id.aestronglyMeasurable (residual_measurable u).aemeasurable).2
  apply Integrable.of_eval
  intro k
  exact (hU.eval k).sub ((integrable_project U hU u).mul_const (u k))

theorem no_least_from_scalar_class {d : ℕ} (hd : 2≤d)
    (C : Set (Measure (Fin d→ℝ))) (C₁ : Set (Measure ℝ))
    (ν : Measure ℝ) [IsProbabilityMeasure ν] (hν : Integrable id ν) (hScalar : LeastUpper C₁ ν)
    (hproj : ∀ u, project u u=1 → ∀ μ∈C, Measure.map (project u) μ∈C₁)
    (hemb : ∀ u, project u u=1 → ∀ Z∈C₁, Measure.map (lineLinear u 1) Z∈C)
    (a : ℝ) (ha : 0<a) (hgap : ν {x : ℝ | 0<x ∧ x<a}=0) (hpos : 0<call ν id 0)
    (Y : Measure (Fin d→ℝ)) [IsProbabilityMeasure Y] (hY : Integrable id Y) :
    ¬LeastUpper C Y := by
  apply directional_no_least hd C C₁ ν hν hScalar hproj hemb _ a ha hgap hpos Y hY
  let U := coordinateLaw d ν
  have hUm : U univ=1 := coordinate_mass d (by omega) ν (by simp)
  have hUi : Integrable id U := coordinate_integrable d ν hν
  have hUup : Upper C U := by
    intro μ hμ
    apply coordinate_upper d (by omega)
    intro i
    have h := hScalar.1 _ (hproj (axis i) (axis_unit i) μ hμ)
    have he : project (axis i)=fun x=>x i := funext (axis_project i)
    simpa [he] using h
  intro u hu
  refine ⟨Measure.map (residual u) U,by rw [Measure.map_apply (residual_measurable u) MeasurableSet.univ,preimage_univ,hUm],
    residual_identity_integrable u U hUi,residual_projected_law u hu U hUm,?_⟩
  intro μ hμ
  have hr : ⇑(residualLinear u)=residual u := funext (residualLinear_apply u)
  have hm : Measurable (residualLinear u) := by rw [hr]; exact residual_measurable u
  have h := convexLE_map μ U (residualLinear u) hm (hUup μ hμ)
  rwa [hr] at h

end CoordinateAggregate
section RadialClass

noncomputable def radial {d : ℕ} (x : Fin d→ℝ) : ℝ := Real.sqrt (project x x)

theorem project_self_nonneg {d : ℕ} (x : Fin d→ℝ) : 0≤project x x := by
  unfold project
  exact Finset.sum_nonneg fun i _ => mul_self_nonneg _

theorem radial_measurable {d : ℕ} : Measurable (radial (d:=d)) := by
  unfold radial project
  fun_prop

theorem project_le_radial {d : ℕ} (u x : Fin d→ℝ) (hu : project u u=1) :
    |project u x|≤radial x := by
  have hh := Finset.sum_mul_sq_le_sq_mul_sq Finset.univ u x
  have h : (project u x)^2≤project u u * project x x := by
    simpa [project,pow_two] using hh
  rw [hu,one_mul] at h
  have hs := Real.sq_sqrt (project_self_nonneg x)
  have hp := Real.sqrt_nonneg (project x x)
  unfold radial
  nlinarith [sq_abs (project u x),abs_nonneg (project u x)]

theorem radial_line {d : ℕ} (u : Fin d→ℝ) (hu : project u u=1) (x : ℝ) :
    radial (lineLinear u 1 x)=|x| := by
  have he : project (lineLinear u 1 x) (lineLinear u 1 x)=x^2*project u u := by
    unfold project
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro k _
    change (x/1*u k)*(x/1*u k)=_
    ring
  unfold radial
  rw [he,hu,mul_one,Real.sqrt_sq_eq_abs]

def ScalarEnvelope (η : ℝ→ENNReal) : Set (Measure ℝ) :=
  {μ | μ univ=1 ∧ Integrable id μ ∧ (∫ x, x ∂μ)=0 ∧
    ∀ t≥0, μ {x | t < |x|}≤η t}

def VectorEnvelope (d : ℕ) (η : ℝ→ENNReal) : Set (Measure (Fin d→ℝ)) :=
  {μ | μ univ=1 ∧ Integrable id μ ∧ (∀ i : Fin d, (∫ x, x i ∂μ)=0) ∧
    ∀ t≥0, μ {x | t<radial x}≤η t}

theorem project_envelope {d : ℕ} (η : ℝ→ENNReal) (u : Fin d→ℝ) (hu : project u u=1)
    (μ : Measure (Fin d→ℝ)) (hμ : μ∈VectorEnvelope d η) :
    Measure.map (project u) μ∈ScalarEnvelope η := by
  rcases hμ with ⟨hm,hi,hmean,ht⟩
  refine ⟨?_,projected_identity_integrable μ hi u,?_,?_⟩
  · rw [Measure.map_apply (project_measurable u) MeasurableSet.univ,preimage_univ,hm]
  · change (∫ x, id x ∂Measure.map (project u) μ)=0
    rw [integral_map (project_measurable u).aemeasurable (measurable_id : Measurable (fun x : ℝ => x)).aestronglyMeasurable]
    change (∫ x, project u x ∂μ)=0
    unfold project
    have hfun : ∀ i : Fin d, Integrable (fun x : Fin d→ℝ => u i*x i) μ := fun i => (hi.eval i).const_mul _
    rw [integral_finset_sum _ (fun i _ => hfun i)]
    simp [integral_const_mul,hmean]
  · intro t htn
    rw [Measure.map_apply (project_measurable u) (measurableSet_lt measurable_const (continuous_abs.measurable))]
    apply (MeasureTheory.measure_mono _).trans (ht t htn)
    intro x hx
    exact lt_of_lt_of_le hx (project_le_radial u x hu)

theorem embed_envelope {d : ℕ} (η : ℝ→ENNReal) (u : Fin d→ℝ) (hu : project u u=1)
    (ν : Measure ℝ) (hν : ν∈ScalarEnvelope η) :
    Measure.map (lineLinear u 1) ν∈VectorEnvelope d η := by
  rcases hν with ⟨hm,hi,hmean,ht⟩
  refine ⟨?_,?_,?_,?_⟩
  · rw [Measure.map_apply (line_measurable u 1) MeasurableSet.univ,preimage_univ,hm]
  · apply (integrable_map_measure measurable_id.aestronglyMeasurable (line_measurable u 1).aemeasurable).2
    apply Integrable.of_eval
    intro k
    exact (hi.div_const 1).mul_const (u k)
  · intro i
    rw [integral_map (line_measurable u 1).aemeasurable (measurable_pi_apply i).aestronglyMeasurable]
    change (∫ x, x/1*u i ∂ν)=0
    simp [integral_mul_const,hmean]
  · intro t htn
    rw [Measure.map_apply (line_measurable u 1) (measurableSet_lt measurable_const radial_measurable)]
    have he : lineLinear u 1 ⁻¹' {x | t<radial x} = {x : ℝ | t < |x|} := by
      ext x
      change t<radial (lineLinear u 1 x) ↔ t < |x|
      rw [radial_line u hu]
    rw [he]
    exact ht t htn

theorem radial_envelope_no_least (d : ℕ) (hd : 2≤d) (η : ℝ→ENNReal)
    (ν : Measure ℝ) [IsProbabilityMeasure ν] (hν : Integrable id ν)
    (hScalar : LeastUpper (ScalarEnvelope η) ν)
    (a : ℝ) (ha : 0<a) (hgap : ν {x : ℝ | 0<x ∧ x<a}=0) (hpos : 0<call ν id 0)
    (Y : Measure (Fin d→ℝ)) [IsProbabilityMeasure Y] (hY : Integrable id Y) :
    ¬LeastUpper (VectorEnvelope d η) Y :=
  no_least_from_scalar_class hd (VectorEnvelope d η) (ScalarEnvelope η) ν hν hScalar
    (fun u hu μ hμ => project_envelope η u hu μ hμ)
    (fun u hu Z hZ => embed_envelope η u hu Z hZ) a ha hgap hpos Y hY

end RadialClass
section ScalarGap

theorem plateau_gap (ν : Measure ℝ) [IsFiniteMeasure ν] (a : ℝ)
    (h : ∀t≥0, t<a → ν {x : ℝ | t < |x|}=ν {x : ℝ | 0 < |x|}) :
    ν {x : ℝ | 0<x ∧ x<a}=0 := by
  classical
  let S := fun q : ℚ => if 0≤(q:ℝ) ∧ (q:ℝ)<a then
    {x : ℝ | 0 < |x|} \ {x : ℝ | (q:ℝ) < |x|} else ∅
  have hS : ∀ q, ν (S q)=0 := by
    intro q
    by_cases hq : 0≤(q:ℝ) ∧ (q:ℝ)<a
    · unfold S
      rw [if_pos hq]
      have hs : {x : ℝ | (q:ℝ) < |x|} ⊆ {x : ℝ | 0 < |x|} :=
        fun x hx => lt_of_le_of_lt hq.1 hx
      have hm : MeasurableSet {x : ℝ | (q:ℝ) < |x|} :=
        measurableSet_lt measurable_const continuous_abs.measurable
      rw [measure_diff hs hm.nullMeasurableSet (measure_ne_top _ _), h _ hq.1 hq.2, tsub_self]
    · unfold S
      rw [if_neg hq,measure_empty]
  have hsub : {x : ℝ | 0<x ∧ x<a} ⊆ ⋃ q, S q := by
    intro x hx
    change 0<x ∧ x<a at hx
    obtain ⟨q,hq1,hq2⟩ := exists_rat_btwn hx.2
    refine mem_iUnion.2 ⟨q,?_⟩
    have hq : 0≤(q:ℝ) ∧ (q:ℝ)<a := ⟨by linarith [hx.1],hq2⟩
    simp only [S,if_pos hq,mem_diff,mem_setOf_eq,abs_of_pos hx.1]
    exact ⟨hx.1,by linarith⟩
  exact measure_mono_null hsub (measure_iUnion_null hS)

theorem centered_positive_call (ν : Measure ℝ) [IsFiniteMeasure ν]
    (hi : Integrable id ν) (hm : (∫ x, x ∂ν)=0) (hn : ν {x : ℝ | 0 < |x|}≠0) :
    0<call ν id 0 := by
  have hnon : 0≤call ν id 0 := integral_nonneg fun x => hinge_nonneg 0 x
  by_contra! hbad
  have hz : call ν id 0=0 := le_antisymm hbad hnon
  have hpos : ∀ᵐ x ∂ν, hinge 0 x=0 := by
    apply (integral_eq_zero_iff_of_nonneg (fun x => hinge_nonneg 0 x)
      (hinge_integrable ν _ hi 0)).1
    exact hz
  have hident : ∀ x : ℝ, hinge 0 x-hinge 0 (-x)=x := by
    intro x
    unfold hinge
    by_cases h : 0≤x
    · rw [sub_zero,sub_zero,max_eq_right h,max_eq_left (by linarith)]
      ring
    · rw [sub_zero,sub_zero,max_eq_left (by linarith),max_eq_right (by linarith)]
      ring
  have hInt : (∫ x, hinge 0 x ∂ν)-(∫ x,hinge 0 (-x) ∂ν)=0 := by
    have h1 : Integrable (fun x : ℝ=>hinge 0 x) ν := hinge_integrable ν _ hi 0
    have h2 : Integrable (fun x : ℝ=>hinge 0 (-x)) ν := hinge_integrable ν _ hi.neg 0
    rw [← integral_sub h1 h2]
    simpa only [hident] using hm
  have hnegint : (∫ x, hinge 0 (-x) ∂ν)=0 := by
    change (∫ x, hinge 0 x ∂ν)=0 at hz
    linarith
  have hneg : ∀ᵐ x ∂ν, hinge 0 (-x)=0 :=
    (integral_eq_zero_iff_of_nonneg (fun x => hinge_nonneg 0 (-x))
      (hinge_integrable ν _ hi.neg 0)).1 hnegint
  have hae : ∀ᵐ x ∂ν, ¬0 < |x| := by
    filter_upwards [hpos,hneg] with x hp hn'
    have he : x=0 := by linarith [hident x]
    simp [he]
  apply hn
  simpa only [ae_iff,not_not] using hae

theorem scalar_split_gap_and_call (ν : Measure ℝ) [IsFiniteMeasure ν]
    (η : ℝ→ℝ) (ρ : ℝ) (hρ : 0<ρ) (hρ0 : ρ<η 0)
    (hη : ContinuousWithinAt η (Ici 0) 0)
    (hsplit : ∀ t≥0, ν {x : ℝ | t < |x|}=ENNReal.ofReal (2*min (η t) ρ))
    (hi : Integrable id ν) (hm : (∫ x, x ∂ν)=0) :
    ∃ a>0, ν {x : ℝ | 0<x ∧ x<a}=0 ∧ 0<call ν id 0 := by
  have hcont := Metric.continuousWithinAt_iff.mp hη
  obtain ⟨a,ha,hclose⟩ := hcont ((η 0-ρ)/2) (by linarith)
  have hplateau : ∀ t≥0, t<a → ρ<η t := by
    intro t ht ht'
    have h := hclose (show t∈Ici 0 from ht) (by simpa [Real.dist_eq,abs_of_nonneg ht] using ht')
    rw [Real.dist_eq] at h
    linarith [neg_abs_le (η t-η 0)]
  have h0 : ν {x : ℝ | 0 < |x|}=ENNReal.ofReal (2*ρ) := by
    rw [hsplit 0 le_rfl,min_eq_right hρ0.le]
  refine ⟨a,ha,?_,centered_positive_call ν hi hm ?_⟩
  · apply plateau_gap ν a
    intro t ht ht'
    rw [hsplit t ht,min_eq_right (hplateau t ht ht').le,h0]
  · rw [h0]
    exact ne_of_gt (by positivity)

theorem radial_split_no_least (d : ℕ) (hd : 2≤d) (η : ℝ→ℝ) (ρ : ℝ)
    (ν : Measure ℝ) [IsProbabilityMeasure ν] (hν : Integrable id ν) (hm : (∫ x, x ∂ν)=0)
    (hScalar : LeastUpper (ScalarEnvelope (fun t=>ENNReal.ofReal (η t))) ν)
    (hρ : 0<ρ) (hρ0 : ρ<η 0) (hη : ContinuousWithinAt η (Ici 0) 0)
    (hsplit : ∀ t≥0, ν {x : ℝ | t < |x|}=ENNReal.ofReal (2*min (η t) ρ))
    (Y : Measure (Fin d→ℝ)) [IsProbabilityMeasure Y] (hY : Integrable id Y) :
    ¬LeastUpper (VectorEnvelope d (fun t=>ENNReal.ofReal (η t))) Y := by
  obtain ⟨a,ha,hgap,hpos⟩ := scalar_split_gap_and_call ν η ρ hρ hρ0 hη hsplit hν hm
  exact radial_envelope_no_least d hd _ ν hν hScalar a ha hgap hpos Y hY

end ScalarGap
end EnvelopeGap

#print axioms EnvelopeGap.denominator_pos
#print axioms EnvelopeGap.denominator_ge_one
#print axioms EnvelopeGap.rationalDir_project
#print axioms EnvelopeGap.rationalDir_unit
#print axioms EnvelopeGap.rational_direction_hits
#print axioms EnvelopeGap.all_projection_gaps_zero
#print axioms EnvelopeGap.hinge_nonneg
#print axioms EnvelopeGap.hinge_convex
#print axioms EnvelopeGap.hinge_measurable
#print axioms EnvelopeGap.hinge_integrable
#print axioms EnvelopeGap.tent_values
#print axioms EnvelopeGap.tent_nonnegative
#print axioms EnvelopeGap.tent_pos
#print axioms EnvelopeGap.tent_integrable
#print axioms EnvelopeGap.tent_integral
#print axioms EnvelopeGap.positive_gap_tent_zero
#print axioms EnvelopeGap.transfer_positive_gap
#print axioms EnvelopeGap.project_neg
#print axioms EnvelopeGap.project_neg_unit
#print axioms EnvelopeGap.directional_hinge_obstruction
#print axioms EnvelopeGap.hinge_scale
#print axioms EnvelopeGap.scaledMix_call
#print axioms EnvelopeGap.hinge_shift_le
#print axioms EnvelopeGap.call_lipschitz_upper
#print axioms EnvelopeGap.anisotropic_projection_squeeze
#print axioms EnvelopeGap.no_common_projected_least
#print axioms EnvelopeGap.convexLE_map
#print axioms EnvelopeGap.convex_mixture_upper
#print axioms EnvelopeGap.project_measurable
#print axioms EnvelopeGap.line_measurable
#print axioms EnvelopeGap.scale_measurable
#print axioms EnvelopeGap.residual_measurable
#print axioms EnvelopeGap.project_line
#print axioms EnvelopeGap.project_scale
#print axioms EnvelopeGap.anisotropic_upper
#print axioms EnvelopeGap.anisotropic_projected_law
#print axioms EnvelopeGap.convexLE_hinge
#print axioms EnvelopeGap.convexLE_call
#print axioms EnvelopeGap.integrable_project
#print axioms EnvelopeGap.projected_identity_integrable
#print axioms EnvelopeGap.projected_call
#print axioms EnvelopeGap.anisotropic_mass
#print axioms EnvelopeGap.anisotropic_integrable
#print axioms EnvelopeGap.directional_no_least
#print axioms EnvelopeGap.axis_project
#print axioms EnvelopeGap.axis_unit
#print axioms EnvelopeGap.coordinate_decomp
#print axioms EnvelopeGap.coordinate_upper
#print axioms EnvelopeGap.coordinate_mass
#print axioms EnvelopeGap.coordinate_integrable
#print axioms EnvelopeGap.residualLinear_apply
#print axioms EnvelopeGap.project_residual_zero
#print axioms EnvelopeGap.residual_projected_law
#print axioms EnvelopeGap.residual_identity_integrable
#print axioms EnvelopeGap.no_least_from_scalar_class
#print axioms EnvelopeGap.project_self_nonneg
#print axioms EnvelopeGap.radial_measurable
#print axioms EnvelopeGap.project_le_radial
#print axioms EnvelopeGap.radial_line
#print axioms EnvelopeGap.project_envelope
#print axioms EnvelopeGap.embed_envelope
#print axioms EnvelopeGap.radial_envelope_no_least
#print axioms EnvelopeGap.plateau_gap
#print axioms EnvelopeGap.centered_positive_call
#print axioms EnvelopeGap.scalar_split_gap_and_call
#print axioms EnvelopeGap.radial_split_no_least
