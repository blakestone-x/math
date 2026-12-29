import Mathlib.Tactic
import Mathlib.MeasureTheory.Integral.Lebesgue.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.Normed.Module.Basic

namespace DirectionalCaps
open MeasureTheory Set
noncomputable section
variable {X : Type*} [MetricSpace X] [MeasurableSpace X] [BorelSpace X]

def cap (opp : X → X) (x : X) (r : ℝ) : Set X :=
  Metric.ball x r ∪ Metric.ball (opp x) r

def mass (τ : Measure X) (opp : X → X) (x : X) (r : ℝ) : ℝ :=
  (τ (cap opp x r)).toReal

def moment (τ : Measure X) (p : ℝ) (F : X → ℝ) : ℝ :=
  (∫⁻ y, ENNReal.ofReal (F y ^ p) ∂τ).toReal

theorem cap_measurable (opp : X → X) (x : X) (r : ℝ) :
    MeasurableSet (cap opp x r) :=
  Metric.isOpen_ball.measurableSet.union Metric.isOpen_ball.measurableSet

omit [MeasurableSpace X] [BorelSpace X] in
theorem cap_mono {opp : X → X} {x : X} {s r : ℝ} (h : s ≤ r) :
    cap opp x s ⊆ cap opp x r := by
  intro y hy
  rcases hy with hy | hy
  · exact Or.inl ((Metric.mem_ball.mp hy).trans_le h)
  · exact Or.inr ((Metric.mem_ball.mp hy).trans_le h)

omit [MeasurableSpace X] [BorelSpace X] in
theorem cap_near_subset {opp : X → X} (ho : Isometry opp) {x y : X} {r : ℝ}
    (hxy : dist x y < r/2) : cap opp y (r/2) ⊆ cap opp x r := by
  intro z hz
  have hab : dist y x < r/2 := by simpa [dist_comm] using hxy
  rcases hz with hz | hz
  · apply Or.inl
    exact Metric.mem_ball.mpr (by linarith [dist_triangle z y x,Metric.mem_ball.mp hz])
  · apply Or.inr
    have hc : dist (opp y) (opp x) = dist y x := ho.dist_eq _ _
    exact Metric.mem_ball.mpr (by linarith [dist_triangle z (opp y) (opp x),Metric.mem_ball.mp hz])

omit [MetricSpace X] [MeasurableSpace X] [BorelSpace X] in
theorem positive_finite_min {f : X → ℝ} {s : Set X} (hs : s.Finite)
    (hp : ∀ x ∈ s, 0 < f x) : ∃ c > 0, ∀ x ∈ s, c ≤ f x := by
  induction s,hs using Set.Finite.induction_on with
  | empty => exact ⟨1,by norm_num,by simp⟩
  | @insert a s ha hs ih =>
    obtain ⟨c,hc,hbound⟩ := ih (by intro x hx; exact hp x (Or.inr hx))
    refine ⟨min c (f a),lt_min hc (hp a (Or.inl rfl)),?_⟩
    intro x hx
    rcases hx with rfl | hx
    · exact min_le_right _ _
    · exact (min_le_left _ _).trans (hbound x hx)

omit [BorelSpace X] in
theorem full_caps_uniform [CompactSpace X] (τ : Measure X) [IsFiniteMeasure τ]
    (opp : X → X) (ho : Isometry opp) (r : ℝ) (hr : 0 < r)
    (hp : ∀ x, 0 < mass τ opp x (r/2)) :
    ∃ c > 0, ∀ x, c ≤ mass τ opp x r := by
  obtain ⟨s,hs,hcover⟩ := Metric.totallyBounded_iff.mp
    (isCompact_univ : IsCompact (univ : Set X)).totallyBounded (r/2) (by positivity)
  obtain ⟨c,hc,hbound⟩ := positive_finite_min hs (by intro x _; exact hp x)
  refine ⟨c,hc,?_⟩
  intro x
  have hmem := hcover (mem_univ x)
  obtain ⟨y,hy⟩ := mem_iUnion.mp hmem
  obtain ⟨hys,hxy⟩ := mem_iUnion.mp hy
  have hsub := cap_near_subset ho (Metric.mem_ball.mp hxy)
  exact (hbound y hys).trans (ENNReal.toReal_mono (measure_ne_top τ _) (measure_mono hsub))

omit [MeasurableSpace X] [BorelSpace X] in
theorem cap_high {opp : X → X} {F : X → ℝ} {x : X} {A : ℝ}
    (hF : F x = A) (heven : F (opp x) = F x)
    (hlip : ∀ y z, |F y - F z| ≤ 2 * dist y z) :
    ∀ y ∈ cap opp x (A/4), A/2 ≤ F y := by
  intro y hy
  rcases hy with hy | hy
  · have h := abs_le.mp (hlip y x)
    linarith [h.1, Metric.mem_ball.mp hy]
  · have h := abs_le.mp (hlip y (opp x))
    linarith [h.1, Metric.mem_ball.mp hy]

theorem integral_cap_lower (τ : Measure X) [IsFiniteMeasure τ]
    (opp : X → X) (F : X → ℝ) (p A : ℝ) (x : X)
    (hp : 0 ≤ p) (hA : 0 ≤ A)
    (hFn : ∀ y, 0 ≤ F y) (hFb : ∀ y, F y ≤ 2)
    (hF : F x = A) (heven : F (opp x) = F x)
    (hlip : ∀ y z, |F y - F z| ≤ 2 * dist y z) :
    (A/2)^p * mass τ opp x (A/4) ≤ moment τ p F := by
  have hbound : ∫⁻ y, ENNReal.ofReal (F y ^ p) ∂τ ≤
      ENNReal.ofReal (2^p) * τ univ := by
    rw [← lintegral_const]
    apply lintegral_mono
    intro y
    exact ENNReal.ofReal_le_ofReal (Real.rpow_le_rpow (hFn y) (hFb y) hp)
  have hfinite : (∫⁻ y, ENNReal.ofReal (F y ^ p) ∂τ) ≠ ⊤ :=
    ne_top_of_le_ne_top (ENNReal.mul_ne_top ENNReal.ofReal_ne_top (measure_ne_top τ _)) hbound
  have hhigh := cap_high hF heven hlip
  let C := ENNReal.ofReal ((A/2)^p)
  have hmono : ∫⁻ y, (cap opp x (A/4)).indicator (fun _ => C) y ∂τ ≤
      ∫⁻ y, ENNReal.ofReal (F y ^ p) ∂τ := by
    apply lintegral_mono
    intro y
    by_cases hy : y ∈ cap opp x (A/4)
    · rw [indicator_of_mem hy]
      exact ENNReal.ofReal_le_ofReal (Real.rpow_le_rpow (by positivity) (hhigh y hy) hp)
    · rw [indicator_of_notMem hy]
      exact zero_le _
  rw [lintegral_indicator_const (cap_measurable opp x _)] at hmono
  have hreal := ENNReal.toReal_mono hfinite hmono
  rw [ENNReal.toReal_mul] at hreal
  dsimp [C,mass,moment] at *
  rw [ENNReal.toReal_ofReal (Real.rpow_nonneg (by positivity) _)] at hreal
  exact hreal

omit [BorelSpace X] in
theorem mass_mono (τ : Measure X) [IsFiniteMeasure τ]
    {opp : X → X} {x : X} {s r : ℝ} (h : s ≤ r) :
    mass τ opp x s ≤ mass τ opp x r :=
  ENNReal.toReal_mono (measure_ne_top τ _) (measure_mono (cap_mono h))

theorem uniform_inverse_at_scale (τ : Measure X) [IsFiniteMeasure τ]
    (opp : X → X) (F : X → ℝ) (p A ε c : ℝ) (x : X)
    (hp : 0 ≤ p) (hε : 0 < ε) (hc : 0 < c)
    (hFn : ∀ y, 0 ≤ F y) (hFb : ∀ y, F y ≤ 2)
    (hF : F x = A) (heven : F (opp x) = F x)
    (hlip : ∀ y z, |F y - F z| ≤ 2 * dist y z)
    (hm : c ≤ mass τ opp x (ε/4))
    (hsmall : moment τ p F < (ε/2)^p * c) : A < ε := by
  by_contra h
  have hA : ε ≤ A := le_of_not_gt h
  have hcap := integral_cap_lower τ opp F p A x hp (by linarith) hFn hFb hF heven hlip
  have hpow : (ε/2)^p ≤ (A/2)^p := Real.rpow_le_rpow (by positivity) (by linarith) hp
  have hmass := hm.trans (mass_mono τ (x:=x) (opp:=opp) (show ε/4 ≤ A/4 by linarith))
  have hmul := mul_le_mul hpow hmass hc.le (Real.rpow_nonneg (show 0 ≤ A/2 by linarith) _)
  linarith

theorem power_cap_transfer {p a c A D : ℝ}
    (hp : 0 < p) (ha : 0 < a) (hc : 0 < c) (hA : 0 < A) (hD : 0 ≤ D)
    (h : (A/2)^p * (c*(A/4)^a) ≤ D^p) :
    A ≤ (2^p*4^a/c)^(1/(p+a)) * D^(p/(p+a)) := by
  have H : 0 < p+a := by positivity
  have hp2 : 0 < (2:ℝ)^p := by positivity
  have hp4 : 0 < (4:ℝ)^a := by positivity
  have h1 : (A/2)^p = A^p / 2^p := by rw [Real.div_rpow hA.le (by norm_num)]
  have h2 : (A/4)^a = A^a / 4^a := by rw [Real.div_rpow hA.le (by norm_num)]
  rw [h1,h2] at h
  have lhs : A^(p+a) = A^p*A^a := Real.rpow_add hA _ _
  have hb : A^(p+a) ≤ (2^p*4^a/c)*D^p := by
    rw [lhs]
    rw [div_mul_eq_mul_div]
    apply (le_div_iff₀ hc).2
    -- rearrange from the product inequality
    have hh := (mul_le_mul_of_nonneg_right h (show 0 ≤ (2:ℝ)^p*4^a by positivity))
    have eq : A^p / 2^p * (c * (A^a / 4^a)) * (2^p*4^a) = A^p*A^a*c := by field_simp
    rw [eq] at hh
    calc
      A^p*A^a*c ≤ D^p*(2^p*4^a) := hh
      _ = 2^p*4^a*D^p := by ring
  have hr := Real.rpow_le_rpow (Real.rpow_nonneg hA.le _) hb (show 0 ≤ 1/(p+a) by positivity)
  rw [Real.mul_rpow (by positivity) (Real.rpow_nonneg hD _)] at hr
  rw [← Real.rpow_mul hA.le,← Real.rpow_mul hD] at hr
  have hE : (p+a)*(1/(p+a)) = 1 := by field_simp
  rw [hE,Real.rpow_one] at hr
  have he : p*(1/(p+a)) = p/(p+a) := by ring
  rwa [he] at hr

theorem necessary_cap_power {p β c C r m : ℝ}
    (hp : 0 < p) (hβ : 0 < β) (hc : 0 < c) (hC : 0 < C)
    (hr : 0 < r) (hm : 0 ≤ m)
    (h : c*r ≤ C*2^β*m^(β/p)) :
    (c/(C*2^β))^(p/β)*r^(p/β) ≤ m := by
  have hp2 : 0 < (2:ℝ)^β := by positivity
  have hb : (c/(C*2^β))*r ≤ m^(β/p) := by
    rw [div_mul_eq_mul_div]
    apply (div_le_iff₀ (show 0 < C*2^β by positivity)).2
    linarith
  have hh := Real.rpow_le_rpow (show 0 ≤ c/(C*2^β)*r by positivity) hb
      (show 0 ≤ p/β by positivity)
  rw [Real.mul_rpow (by positivity) hr.le,←Real.rpow_mul hm] at hh
  have he : (β/p)*(p/β)=1 := by field_simp
  rwa [he,Real.rpow_one] at hh

theorem normalized_direction_bound {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    (ξ θ : E) (hξ : ξ ≠ 0) (hθ : ‖θ‖ = 1) :
    ‖(‖ξ‖⁻¹ : ℝ) • ξ - θ‖ ≤ 2*‖ξ-θ‖ := by
  have hn : 0 < ‖ξ‖ := norm_pos_iff.mpr hξ
  have hnorm : ‖(‖ξ‖⁻¹ : ℝ) • ξ - ξ‖ = |1-‖ξ‖| := by
    have he : (‖ξ‖⁻¹ : ℝ) • ξ - ξ = (‖ξ‖⁻¹ - 1 : ℝ) • ξ := by rw [sub_smul,one_smul]
    rw [he,norm_smul,Real.norm_eq_abs]
    calc
      |‖ξ‖⁻¹ - 1| * ‖ξ‖ = |(‖ξ‖⁻¹ - 1) * ‖ξ‖| := by rw [abs_mul,abs_of_pos hn]
      _ = |1-‖ξ‖| := by congr 1; field_simp
  have hrev := abs_norm_sub_norm_le ξ θ
  rw [hθ] at hrev
  have hrev' : |1-‖ξ‖| ≤ ‖ξ-θ‖ := by simpa [abs_sub_comm] using hrev
  have ht := norm_sub_le ((‖ξ‖⁻¹ : ℝ) • ξ - ξ) (θ-ξ)
  rw [show (‖ξ‖⁻¹ : ℝ) • ξ - ξ - (θ-ξ) = (‖ξ‖⁻¹ : ℝ) • ξ - θ by abel,hnorm,norm_sub_rev θ ξ] at ht
  linarith

theorem packet_cone {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    (ξ θ : E) (r : ℝ) (hr : 0 < r) (hr' : r < 1) (hθ : ‖θ‖=1)
    (hξ : ‖ξ-θ‖ < r/8 ∨ ‖ξ-(-θ)‖ < r/8) :
    ξ ≠ 0 ∧
      (‖(‖ξ‖⁻¹ : ℝ) • ξ - θ‖ < r ∨ ‖(‖ξ‖⁻¹ : ℝ) • ξ - (-θ)‖ < r) := by
  have hne : ξ ≠ 0 := by
    intro hz
    subst ξ
    rcases hξ with h | h
    · simp [hθ] at h; linarith
    · simp [hθ] at h; linarith
  refine ⟨hne,?_⟩
  rcases hξ with h | h
  · exact Or.inl (by linarith [normalized_direction_bound ξ θ hne hθ])
  · exact Or.inr (by linarith [normalized_direction_bound ξ (-θ) hne (by simpa using hθ)])


theorem integral_cap_upper (τ : Measure X) [IsFiniteMeasure τ]
    (opp : X → X) (F : X → ℝ) (p r : ℝ) (x : X)
    (hp : 0 < p) (hFn : ∀ y, 0 ≤ F y) (hFb : ∀ y, F y ≤ 2)
    (hz : ∀ y ∉ cap opp x r, F y=0) :
    moment τ p F ≤ (2:ℝ)^p * mass τ opp x r := by
  let C := ENNReal.ofReal ((2:ℝ)^p)
  have hmono : ∫⁻ y, ENNReal.ofReal (F y ^ p) ∂τ ≤
      ∫⁻ y, (cap opp x r).indicator (fun _ => C) y ∂τ := by
    apply lintegral_mono
    intro y
    by_cases hy : y ∈ cap opp x r
    · rw [indicator_of_mem hy]
      exact ENNReal.ofReal_le_ofReal (Real.rpow_le_rpow (hFn y) (hFb y) hp.le)
    · rw [indicator_of_notMem hy]
      change ENNReal.ofReal (F y ^ p) ≤ 0
      rw [hz y hy,Real.zero_rpow (ne_of_gt hp),ENNReal.ofReal_zero]
  rw [lintegral_indicator_const (cap_measurable opp x _)] at hmono
  have hreal := ENNReal.toReal_mono (ENNReal.mul_ne_top ENNReal.ofReal_ne_top
    (measure_ne_top τ _)) hmono
  rw [ENNReal.toReal_mul] at hreal
  dsimp [C,mass,moment] at *
  rw [ENNReal.toReal_ofReal (Real.rpow_nonneg (by norm_num) _)] at hreal
  exact hreal

def sliced (τ : Measure X) (p : ℝ) (F : X → ℝ) : ℝ :=
  (moment τ p F)^(1/p)

omit [MetricSpace X] [BorelSpace X] in
theorem sliced_power (τ : Measure X) (p : ℝ) (F : X → ℝ) (hp : 0 < p) :
    sliced τ p F ^ p = moment τ p F := by
  unfold sliced
  rw [← Real.rpow_mul (show 0 ≤ moment τ p F from ENNReal.toReal_nonneg)]
  have he : 1/p*p=1 := by field_simp
  rw [he,Real.rpow_one]

omit [MetricSpace X] [BorelSpace X] in
theorem sliced_nonneg (τ : Measure X) (p : ℝ) (F : X → ℝ) :
    0 ≤ sliced τ p F := Real.rpow_nonneg ENNReal.toReal_nonneg _

theorem actual_cap_reverse (τ : Measure X) [IsFiniteMeasure τ]
    (opp : X → X) (F : X → ℝ) (p a c A : ℝ) (x : X)
    (hp : 0 < p) (ha : 0 < a) (hc : 0 < c) (hA : 0 ≤ A)
    (hFn : ∀ y, 0 ≤ F y) (hFb : ∀ y, F y ≤ 2)
    (hF : F x = A) (heven : F (opp x) = F x)
    (hlip : ∀ y z, |F y - F z| ≤ 2 * dist y z)
    (hm : c*(A/4)^a ≤ mass τ opp x (A/4)) :
    A ≤ (2^p*4^a/c)^(1/(p+a)) * (sliced τ p F)^(p/(p+a)) := by
  by_cases h : A=0
  · rw [h]
    exact mul_nonneg (Real.rpow_nonneg (by positivity) _) (Real.rpow_nonneg (sliced_nonneg τ p F) _)
  · have hcap := integral_cap_lower τ opp F p A x hp.le hA hFn hFb hF heven hlip
    have hh := mul_le_mul_of_nonneg_left hm (Real.rpow_nonneg (show 0 ≤ A/2 by positivity) p)
    rw [← sliced_power τ p F hp] at hcap
    exact power_cap_transfer hp ha hc (lt_of_le_of_ne hA (Ne.symm h)) (sliced_nonneg τ p F) (hh.trans hcap)

theorem actual_packet_sliced (τ : Measure X) [IsFiniteMeasure τ]
    (opp : X → X) (F : X → ℝ) (p r : ℝ) (x : X)
    (hp : 0 < p) (hFn : ∀ y, 0 ≤ F y) (hFb : ∀ y, F y ≤ 2)
    (hz : ∀ y ∉ cap opp x r, F y=0) :
    sliced τ p F ≤ 2*(mass τ opp x r)^(1/p) := by
  have h := integral_cap_upper τ opp F p r x hp hFn hFb hz
  unfold sliced
  have hh := Real.rpow_le_rpow ENNReal.toReal_nonneg h (show 0 ≤ 1/p by positivity)
  rw [Real.mul_rpow (by positivity) (show 0 ≤ mass τ opp x r from ENNReal.toReal_nonneg),←Real.rpow_mul (by norm_num : 0 ≤ (2:ℝ))] at hh
  have he : p*(1/p)=1 := by field_simp
  rwa [he,Real.rpow_one] at hh

theorem actual_packet_necessity (τ : Measure X) [IsFiniteMeasure τ]
    (opp : X → X) (F : X → ℝ) (p β c C r W : ℝ) (x : X)
    (hp : 0 < p) (hβ : 0 < β) (hc : 0 < c) (hC : 0 < C)
    (hr : 0 < r) (hFn : ∀ y, 0 ≤ F y) (hFb : ∀ y, F y ≤ 2)
    (hz : ∀ y ∉ cap opp x r, F y=0)
    (hl : c*r ≤ W) (hu : W ≤ C*(sliced τ p F)^β) :
    (c/(C*2^β))^(p/β)*r^(p/β) ≤ mass τ opp x r := by
  have h := actual_packet_sliced τ opp F p r x hp hFn hFb hz
  have hh := Real.rpow_le_rpow (sliced_nonneg τ p F) h hβ.le
  rw [Real.mul_rpow (by norm_num) (Real.rpow_nonneg (show 0 ≤ mass τ opp x r from ENNReal.toReal_nonneg) _),
    ← Real.rpow_mul (show 0 ≤ mass τ opp x r from ENNReal.toReal_nonneg)] at hh
  have he : 1/p*β=β/p := by ring
  rw [he] at hh
  apply necessary_cap_power hp hβ hc hC hr ENNReal.toReal_nonneg
  exact (hl.trans hu).trans (by calc
    C * sliced τ p F ^ β ≤ C * (2^β * (mass τ opp x r)^(β/p)) :=
      mul_le_mul_of_nonneg_left hh hC.le
    _ = C*2^β*(mass τ opp x r)^(β/p) := by ring)


theorem ray_normalized {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    (θ : E) (u : ℝ) (hθ : ‖θ‖=1) (hu : u≠0) :
    (‖u • θ‖⁻¹ : ℝ) • (u • θ) = if 0 < u then θ else -θ := by
  rw [norm_smul,Real.norm_eq_abs,hθ,mul_one,smul_smul]
  by_cases h : 0 < u
  · rw [if_pos h,abs_of_pos h,inv_mul_cancel₀ hu,one_smul]
  · have hneg : u < 0 := lt_of_le_of_ne (le_of_not_gt h) hu
    rw [if_neg h,abs_of_neg hneg]
    have he : (-u)⁻¹*u = -1 := by field_simp
    rw [he,neg_one_smul]

theorem outside_cap_no_ray_packet {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    (θ θ₀ : E) (u r : ℝ) (hr : 0 < r) (hr' : r < 1)
    (hθ : ‖θ‖=1) (hθ₀ : ‖θ₀‖=1)
    (hout1 : r ≤ ‖θ-θ₀‖) (hout2 : r ≤ ‖θ-(-θ₀)‖) :
    r/8 ≤ ‖u • θ-θ₀‖ ∧ r/8 ≤ ‖u • θ-(-θ₀)‖ := by
  by_contra h
  have h' : ‖u • θ-θ₀‖ < r/8 ∨ ‖u • θ-(-θ₀)‖ < r/8 := by
    by_cases h1 : r/8 ≤ ‖u • θ-θ₀‖
    · exact Or.inr (lt_of_not_ge (fun h2 => h ⟨h1,h2⟩))
    · exact Or.inl (lt_of_not_ge h1)
  have z := packet_cone (u • θ) θ₀ r hr hr' hθ₀ h'
  have hu : u ≠ 0 := by
    intro he; subst u; simp at z
  rw [ray_normalized θ u hθ hu] at z
  rcases lt_or_ge 0 u with hpos | hneg
  · rw [if_pos hpos] at z
    rcases z.2 with h1 | h2 <;> linarith
  · rw [if_neg (not_lt_of_ge hneg)] at z
    have he1 : ‖-θ-θ₀‖ = ‖θ-(-θ₀)‖ := by rw [←norm_neg (θ-(-θ₀))]; congr 1; abel
    have he2 : ‖-θ-(-θ₀)‖ = ‖θ-θ₀‖ := by rw [←norm_neg (θ-θ₀)]; congr 1; abel
    rw [he1,he2] at z
    rcases z.2 with h1 | h2 <;> linarith

end
end DirectionalCaps

#print axioms DirectionalCaps.cap_measurable
#print axioms DirectionalCaps.cap_mono
#print axioms DirectionalCaps.cap_near_subset
#print axioms DirectionalCaps.positive_finite_min
#print axioms DirectionalCaps.full_caps_uniform
#print axioms DirectionalCaps.cap_high
#print axioms DirectionalCaps.integral_cap_lower
#print axioms DirectionalCaps.mass_mono
#print axioms DirectionalCaps.uniform_inverse_at_scale
#print axioms DirectionalCaps.power_cap_transfer
#print axioms DirectionalCaps.necessary_cap_power
#print axioms DirectionalCaps.normalized_direction_bound
#print axioms DirectionalCaps.packet_cone
#print axioms DirectionalCaps.integral_cap_upper
#print axioms DirectionalCaps.sliced_power
#print axioms DirectionalCaps.sliced_nonneg
#print axioms DirectionalCaps.actual_cap_reverse
#print axioms DirectionalCaps.actual_packet_sliced
#print axioms DirectionalCaps.actual_packet_necessity
#print axioms DirectionalCaps.ray_normalized
#print axioms DirectionalCaps.outside_cap_no_ray_packet
