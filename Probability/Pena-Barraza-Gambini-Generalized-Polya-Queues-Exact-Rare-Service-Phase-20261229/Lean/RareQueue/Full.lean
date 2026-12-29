import Mathlib.Tactic
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals

open MeasureTheory intervalIntegral

namespace RareQueue

noncomputable def fluidProfile (a b u z x : ℝ) : ℝ :=
  u*(1-x^a)-z*(1-x^b)

theorem fluid_upper (a b u z x : ℝ) (ha : 0 < a) (hab : a≤b)
    (hz : 0 ≤ z) (hx : 0 ≤ x) (hx' : x≤1) :
    fluidProfile a b u z x ≤ max 0 (u-z) := by
  have hpow : x^b ≤ x^a := by
    by_cases h : x=0
    · subst x
      rw [Real.zero_rpow (by linarith : b≠0),Real.zero_rpow ha.ne']
    · have hp : 0 < x := lt_of_le_of_ne hx (Ne.symm h)
      have hq : x^(b-a) ≤ 1 := by
        calc
          _ ≤ (1:ℝ)^(b-a) := Real.rpow_le_rpow hx hx' (sub_nonneg.mpr hab)
          _ = _ := Real.one_rpow _
      rw [show b=a+(b-a) by ring,Real.rpow_add hp]
      exact mul_le_of_le_one_right (Real.rpow_nonneg hx _) hq
  have hxa : x^a≤1 := by
    simpa using Real.rpow_le_rpow hx hx' ha.le
  have hn : 0 ≤ x^a := Real.rpow_nonneg hx _
  have hf : fluidProfile a b u z x ≤ (u-z)*(1-x^a) := by
    unfold fluidProfile
    nlinarith [mul_le_mul_of_nonneg_left hpow hz]
  calc
    _ ≤ (u-z)*(1-x^a) := hf
    _ ≤ max 0 (u-z)*(1-x^a) :=
      mul_le_mul_of_nonneg_right (le_max_right _ _) (sub_nonneg.mpr hxa)
    _ ≤ max 0 (u-z) :=
      mul_le_of_le_one_right (le_max_left _ _) (by linarith)

theorem fluid_attainment (a b u z : ℝ) (ha : 0 < a) (hab : a≤b) :
    ∃ x ∈ Set.Icc 0 1, fluidProfile a b u z x=max 0 (u-z) := by
  by_cases h : 0 ≤ u-z
  · refine ⟨0,by norm_num,?_⟩
    simp [fluidProfile,Real.zero_rpow ha.ne',Real.zero_rpow (show b≠0 by linarith),max_eq_right h]
  · refine ⟨1,by norm_num,?_⟩
    simp [fluidProfile,Real.one_rpow,max_eq_left (le_of_not_ge h)]

theorem rare_integral (s u : ℝ) (hs : 0 < s) (hu : 0 < u) :
    (∫ x in (0:ℝ)..u, (u-x)*x^(s-1))=u^(s+1)/(s*(s+1)) := by
  have h1 : IntervalIntegrable (fun x : ℝ => x^(s-1)) volume 0 u :=
    intervalIntegrable_rpow' (by linarith)
  have h2 : IntervalIntegrable (fun x : ℝ => x^s) volume 0 u :=
    intervalIntegrable_rpow' (by linarith)
  have he : Set.EqOn (fun x : ℝ => (u-x)*x^(s-1))
      (fun x => u*x^(s-1)-x^s) (Set.uIcc 0 u) := by
    intro x hx
    rw [Set.uIcc_of_le hu.le] at hx
    by_cases hz : x=0
    · subst x
      simp [Real.zero_rpow hs.ne']
    · have hh : x^s=x*x^(s-1) := by
        rw [mul_comm x,← Real.rpow_add_one hz,show s-1+1=s by ring]
      change (u-x)*x^(s-1)=u*x^(s-1)-x^s
      rw [hh]
      ring
  rw [integral_congr he,integral_sub (h1.const_mul u) h2,intervalIntegral.integral_const_mul]
  rw [integral_rpow (Or.inl (by linarith : -1 < s-1)),integral_rpow (Or.inl (by linarith : -1 < s))]
  rw [show s-1+1=s by ring,Real.zero_rpow hs.ne',Real.zero_rpow (show s+1≠0 by linarith),sub_zero,sub_zero,Real.rpow_add_one hu.ne']
  field_simp
  ring

theorem rare_positive_part_integral (s u K : ℝ) (hs : 0 < s) (hu : 0 < u) (hK : 1≤K) :
    (∫ x in (0:ℝ)..(K*u), max 0 (u-x)*x^(s-1))=u^(s+1)/(s*(s+1)) := by
  have hKu : u≤K*u := by nlinarith
  let f : ℝ → ℝ := fun x => max 0 (u-x)*x^(s-1)
  have hA : Set.EqOn f (fun x => (u-x)*x^(s-1)) (Set.uIcc 0 u) := by
    intro x hx
    rw [Set.uIcc_of_le hu.le] at hx
    simp [f,max_eq_right (sub_nonneg.mpr hx.2)]
  have hB : Set.EqOn f (fun _ => (0:ℝ)) (Set.uIcc u (K*u)) := by
    intro x hx
    rw [Set.uIcc_of_le hKu] at hx
    simp [f,max_eq_left (sub_nonpos.mpr hx.1)]
  have hAint : IntervalIntegrable f volume 0 u := by
    have h1 : IntervalIntegrable (fun x : ℝ => x^(s-1)) volume 0 u := intervalIntegrable_rpow' (by linarith)
    have h2 : IntervalIntegrable (fun x : ℝ => x^s) volume 0 u := intervalIntegrable_rpow' (by linarith)
    apply IntervalIntegrable.congr (f:=fun x => u*x^(s-1)-x^s) (g:=f) ?_ ((h1.const_mul u).sub h2)
    intro x hx
    have hx' := Set.uIoc_subset_uIcc hx
    have hhA := hA hx'
    change (u*x^(s-1)-x^s)=f x
    rw [hhA]
    by_cases h : x=0
    · subst x; simp [Real.zero_rpow hs.ne']
    · have hh : x^s=x*x^(s-1) := by rw [mul_comm x,← Real.rpow_add_one h,show s-1+1=s by ring]
      rw [hh]
      ring
  have hBint : IntervalIntegrable f volume u (K*u) := by
    apply IntervalIntegrable.congr (f:=fun _ => (0:ℝ)) (g:=f) ?_ (by simp)
    intro x hx
    exact (hB (Set.uIoc_subset_uIcc hx)).symm
  change (∫ x in (0:ℝ)..(K*u), f x)=_
  rw [← integral_add_adjacent_intervals hAint hBint,integral_congr hA,integral_congr hB,intervalIntegral.integral_zero,add_zero,rare_integral s u hs hu]

def queue (l : List ℤ) : ℤ := l.foldl (fun q d => max 0 (q+d)) 0

theorem queue_nonnegative (l : List ℤ) : 0≤queue l := by
  induction l using List.reverseRecOn with
  | nil => rfl
  | append_singleton l d ih => simp [queue,List.foldl_append]

theorem queue_snoc (l : List ℤ) (d : ℤ) : queue (l++[d])=max 0 (queue l+d) := by
  simp [queue,List.foldl_append]

theorem snoc_injective {l u : List ℤ} {d e : ℤ} (h : l++[d]=u++[e]) :
    l=u ∧ d=e := by
  have hh := congrArg List.reverse h
  simp only [List.reverse_append,List.reverse_singleton,List.singleton_append,List.cons.injEq] at hh
  exact ⟨List.reverse_injective hh.2,hh.1⟩

theorem queue_suffix_upper (l : List ℤ) :
    ∀ u v, l=u++v → v.sum≤queue l := by
  induction l using List.reverseRecOn with
  | nil =>
    intro u v h
    have hv : v=[] := (List.append_eq_nil_iff.mp h.symm).2
    simp [hv,queue]
  | append_singleton l d ih =>
    intro u v h
    induction v using List.reverseRecOn with
    | nil => simpa using queue_nonnegative (l++[d])
    | append_singleton v e _ =>
      have he := snoc_injective (show l++[d]=(u++v)++[e] by simpa [List.append_assoc] using h)
      rw [← he.2,List.sum_append,List.sum_singleton,queue_snoc]
      exact le_trans (add_le_add_left (ih u v he.1) _) (le_max_right _ _)

theorem queue_suffix_attained (l : List ℤ) :
    ∃ u v, l=u++v ∧ queue l=v.sum := by
  induction l using List.reverseRecOn with
  | nil => exact ⟨[],[],rfl,rfl⟩
  | append_singleton l d ih =>
    obtain ⟨u,v,he,hq⟩ := ih
    by_cases h : 0≤queue l+d
    · refine ⟨u,v++[d],?_,?_⟩
      · rw [he,List.append_assoc]
      · rw [queue_snoc,max_eq_right h,hq,List.sum_append,List.sum_singleton]
    · exact ⟨l++[d],[],by simp,by rw [queue_snoc,max_eq_left (le_of_not_ge h)]; rfl⟩

theorem golden_ratio_transition (a : ℝ) (ha : 0 < a) :
    let φ := (Real.sqrt 5-1)/2
    (a-(1-a)/a > 0 ↔ φ < a) ∧ (a-(1-a)/a=0 ↔ a=φ) := by
  let φ := (Real.sqrt 5-1)/2
  have hs : (Real.sqrt 5)^2=5 := Real.sq_sqrt (by norm_num)
  have hs' : 0≤Real.sqrt 5 := Real.sqrt_nonneg _
  have hφ : 0 < φ := by dsimp [φ]; nlinarith
  have hroot : φ^2+φ-1=0 := by dsimp [φ]; nlinarith
  have he : a*(a-(1-a)/a)=(a-φ)*(a+φ+1) := by
    have he' : a*((1-a)/a)=1-a := mul_div_cancel₀ _ ha.ne'
    rw [mul_sub,he']
    nlinarith
  have hpos : 0 < a+φ+1 := by linarith
  constructor
  · constructor
    · intro h
      have hh := mul_pos ha h
      rw [he] at hh
      exact sub_pos.mp ((mul_pos_iff_of_pos_right hpos).mp hh)
    · intro h
      have hh := mul_pos (sub_pos.mpr h) hpos
      rw [← he] at hh
      exact (mul_pos_iff_of_pos_left ha).mp hh
  · constructor
    · intro h
      have hh : (a-φ)*(a+φ+1)=0 := by rw [← he,h,mul_zero]
      exact sub_eq_zero.mp ((mul_eq_zero.mp hh).resolve_right hpos.ne')
    · intro h
      have hh : a*(a-(1-a)/a)=0 := by rw [he,h,sub_self,zero_mul]
      exact (mul_eq_zero.mp hh).resolve_left ha.ne'

theorem rare_beta_scaling (s p u : ℝ) (_hs : 0 < s) (_hp : 0 < p) (hu : 0 < u) :
    (∫ x in (0:ℝ)..u, (u-x)^p*x^(s-1)) =
      u^(s+p)*(∫ x in (0:ℝ)..1, x^(s-1)*(1-x)^p) := by
  let f : ℝ → ℝ := fun x => (u-x)^p*x^(s-1)
  have hsub := intervalIntegral.integral_comp_mul_left (a:=0) (b:=1) f hu.ne'
  simp only [mul_zero,mul_one,smul_eq_mul] at hsub
  have he : Set.EqOn (fun x => f (u*x))
      (fun x => (u^p*u^(s-1))*(x^(s-1)*(1-x)^p)) (Set.uIcc 0 1) := by
    intro x hx
    rw [Set.uIcc_of_le (by norm_num : (0:ℝ)≤1)] at hx
    change (u-u*x)^p*(u*x)^(s-1)=_
    rw [show u-u*x=u*(1-x) by ring,
      Real.mul_rpow hu.le (sub_nonneg.mpr hx.2),Real.mul_rpow hu.le hx.1]
    ring
  rw [intervalIntegral.integral_congr he,intervalIntegral.integral_const_mul] at hsub
  have hpow : u*(u^p*u^(s-1))=u^(s+p) := by
    calc
      _ = u^p*(u^(s-1)*u) := by ring
      _ = u^p*u^s := by rw [← Real.rpow_add_one hu.ne',show s-1+1=s by ring]
      _ = _ := by rw [← Real.rpow_add hu,add_comm p s]
  change (∫ x in (0:ℝ)..u, f x)=_
  calc
    _ = u*((u^p*u^(s-1))*(∫ x in (0:ℝ)..1, x^(s-1)*(1-x)^p)) := by
      rw [hsub]
      field_simp
    _ = _ := by rw [← mul_assoc,hpow]

theorem rare_tail_integral (s y : ℝ) (hs : 0 < s) (_hy : 0 ≤ y) :
    (∫ x in (0:ℝ)..y, x^(s-1))=y^s/s := by
  rw [integral_rpow (Or.inl (by linarith : -1 < s-1)),show s-1+1=s by ring,Real.zero_rpow hs.ne',sub_zero]

theorem rare_high_tail_integral (s k K K0 u : ℝ) (_hs : 0 < s) (hks : s < k)
    (hK : 0 < K) (hK0 : 0 < K0) (hu : 0 < u) :
    (∫ z in Set.Ioi (K*u), z^(s-1)*(K0*u/z)^k) =
      (K*u)^s*(K0/K)^k/(k-s) := by
  have hc : 0 < K*u := mul_pos hK hu
  have hd : 0 < K0*u := mul_pos hK0 hu
  have he : Set.EqOn (fun z : ℝ => z^(s-1)*(K0*u/z)^k)
      (fun z => (K0*u)^k*z^(s-1-k)) (Set.Ioi (K*u)) := by
    intro z hz
    have hz' : 0 < z := lt_trans hc hz
    change z^(s-1)*(K0*u/z)^k=(K0*u)^k*z^(s-1-k)
    rw [Real.div_rpow hd.le hz'.le,Real.rpow_sub hz' (s-1) k]
    ring
  rw [setIntegral_congr_fun measurableSet_Ioi he,MeasureTheory.integral_const_mul,
    integral_Ioi_rpow_of_lt (by linarith : s-1-k < -1) hc]
  rw [show s-1-k+1=s-k by ring,Real.rpow_sub hc]
  have hr : K0/K=(K0*u)/(K*u) := by field_simp
  rw [hr,Real.div_rpow hd.le hc.le]
  have hnon : (K*u)^k≠0 := (Real.rpow_pos_of_pos hc _).ne'
  rw [show k-s=-(s-k) by ring,div_neg]
  ring

end RareQueue
#print axioms RareQueue.fluid_upper
#print axioms RareQueue.fluid_attainment
#print axioms RareQueue.rare_integral
#print axioms RareQueue.rare_positive_part_integral
#print axioms RareQueue.queue_nonnegative
#print axioms RareQueue.queue_snoc
#print axioms RareQueue.snoc_injective
#print axioms RareQueue.queue_suffix_upper
#print axioms RareQueue.queue_suffix_attained
#print axioms RareQueue.golden_ratio_transition
#print axioms RareQueue.rare_beta_scaling
#print axioms RareQueue.rare_tail_integral
#print axioms RareQueue.rare_high_tail_integral
