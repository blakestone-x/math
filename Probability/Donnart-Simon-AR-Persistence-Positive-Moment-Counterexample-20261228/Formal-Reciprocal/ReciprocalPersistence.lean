import Mathlib.Data.Real.Basic
import Mathlib.Data.Fintype.Pi
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.MeasureTheory.Measure.Count
import Mathlib.Tactic
namespace ReciprocalPersistence
open MeasureTheory
open scoped ENNReal

abbrev Word := Fin 3 → Fin 4

def Good (b a d : ℝ) : Prop :=
  0 < b ∧ b < 1 ∧ 0 < d ∧ d < a ∧ 2*d < 1-a ∧
  b*(1+d) < a-d ∧ a+d < (b+b^2)*(1-d)

theorem exists_good (b : ℝ) (hb : 0 < b) (hb1 : b < 1) : ∃ a d, Good b a d := by
  let m := min (b+b^2) 1
  have hm : b < m := lt_min (by nlinarith [sq_pos_of_pos hb]) hb1
  let a := (b+m)/2
  have hba : b < a := by dsimp [a]; linarith
  have ha : a < m := by dsimp [a]; linarith
  have ha1 : a < 1 := ha.trans_le (min_le_right _ _)
  have ha2 : a < b+b^2 := ha.trans_le (min_le_left _ _)
  have ha0 : 0 < a := hb.trans hba
  have hden : 0 < 1+b+b^2 := by positivity
  have hd1 : 0 < (1-a)/2 := by linarith
  have hd2 : 0 < (a-b)/(1+b) := div_pos (sub_pos.mpr hba) (by positivity)
  have hd3 : 0 < (b+b^2-a)/(1+b+b^2) := div_pos (sub_pos.mpr ha2) hden
  let D := min (min a ((1-a)/2)) (min ((a-b)/(1+b)) ((b+b^2-a)/(1+b+b^2)))
  have hD : 0 < D := lt_min (lt_min ha0 hd1) (lt_min hd2 hd3)
  let d := D/2
  have hd0 : 0 < d := by dsimp [d]; positivity
  have hdD : d < D := by dsimp [d]; linarith
  have hda : d < a := hdD.trans_le ((min_le_left _ _).trans (min_le_left _ _))
  have hdA : d < (1-a)/2 := hdD.trans_le ((min_le_left _ _).trans (min_le_right _ _))
  have hdB : d < (a-b)/(1+b) := hdD.trans_le ((min_le_right _ _).trans (min_le_left _ _))
  have hdC : d < (b+b^2-a)/(1+b+b^2) := hdD.trans_le ((min_le_right _ _).trans (min_le_right _ _))
  have hB := (lt_div_iff₀ (show 0 < 1+b by positivity)).mp hdB
  have hC := (lt_div_iff₀ hden).mp hdC
  exact ⟨a,d,hb,hb1,hd0,hda,by linarith,by nlinarith,by nlinarith⟩

noncomputable def center (a : ℝ) (k : Fin 4) : ℝ := ![-1,-a,a,1] k

def pos (k : Fin 4) : Prop := 2 ≤ k.val
instance (k : Fin 4) : Decidable (pos k) := inferInstanceAs (Decidable (2 ≤ k.val))

def A (w : Word) : Prop := pos (w 0)
def B (w : Word) : Prop := pos (w 0) ∧ pos (w 1)
def C (w : Word) : Prop := (pos (w 0) ∧ pos (w 1) ∧ pos (w 2)) ∨ w = ![3,3,1]
def D (w : Word) : Prop := pos (w 0) ∧ w ≠ ![2,0,0]
instance (w : Word) : Decidable (A w) := inferInstanceAs (Decidable (pos (w 0)))
instance (w : Word) : Decidable (B w) := inferInstanceAs (Decidable (pos (w 0) ∧ pos (w 1)))
instance (w : Word) : Decidable (C w) := inferInstanceAs (Decidable ((pos (w 0) ∧ pos (w 1) ∧ pos (w 2)) ∨ w = ![3,3,1]))
instance (w : Word) : Decidable (D w) := inferInstanceAs (Decidable (pos (w 0) ∧ w ≠ ![2,0,0]))

def FA : Finset Word := Finset.univ.filter A
def FB : Finset Word := Finset.univ.filter B
def FC : Finset Word := Finset.univ.filter C
def FD : Finset Word := Finset.univ.filter D
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem counts : FA.card = 32 ∧ FB.card = 16 ∧ FC.card = 9 ∧ FD.card = 31 := by decide

noncomputable def z1 (x : Fin 3 → ℝ) := x 0
noncomputable def z2 (t : ℝ) (x : Fin 3 → ℝ) := t*z1 x + x 1
noncomputable def z3 (t : ℝ) (x : Fin 3 → ℝ) := t*z2 t x + x 2

def S1 (x : Fin 3 → ℝ) : Prop := 0 ≤ z1 x
def S2 (t : ℝ) (x : Fin 3 → ℝ) : Prop := S1 x ∧ 0 ≤ z2 t x
def S3 (t : ℝ) (x : Fin 3 → ℝ) : Prop := S2 t x ∧ 0 ≤ z3 t x

def Jitter (a d : ℝ) (w : Word) (x : Fin 3 → ℝ) : Prop :=
  ∀ i, |x i - center a (w i)| ≤ d

theorem jitter_pos {b a d : ℝ} (h : Good b a d) (w : Word) (x : Fin 3 → ℝ)
    (hx : Jitter a d w x) (i : Fin 3) :
    (pos (w i) → a-d ≤ x i ∧ x i ≤ 1+d) ∧
    (¬pos (w i) → -1-d ≤ x i ∧ x i ≤ -a+d) := by
  rcases h with ⟨hb,hb1,hd,hda,ha,_,_⟩
  have ha1 : a < 1 := by linarith
  have hi := abs_le.mp (hx i)
  generalize hk : w i = k at hi ⊢
  fin_cases k <;> norm_num [pos,center] at hi ⊢ <;> constructor <;> linarith

theorem first_sign {b a d} (h : Good b a d) (w : Word) (x : Fin 3 → ℝ)
    (hx : Jitter a d w x) : S1 x ↔ A w := by
  have hh := jitter_pos h w x hx 0
  rcases h with ⟨_,_,_,hda,_,_,_⟩
  by_cases hp : pos (w 0)
  · have hpos := (hh.1 hp).1
    simp only [A, hp, iff_true, S1, z1]
    linarith
  · have hneg := (hh.2 hp).2
    simp only [A, hp, iff_false, S1, z1]
    linarith

theorem small_second {b a d} (h : Good b a d) (w : Word) (x : Fin 3 → ℝ)
    (hx : Jitter a d w x) : S2 b x ↔ B w := by
  have h0 := jitter_pos h w x hx 0
  have h1 := jitter_pos h w x hx 1
  have hf := first_sign h w x hx
  rcases h with ⟨hb,_,_,hda,_,hm,_⟩
  change S1 x ∧ 0 ≤ b*x 0+x 1 ↔ pos (w 0) ∧ pos (w 1)
  rw [hf]
  change pos (w 0) ∧ 0 ≤ b*x 0+x 1 ↔ pos (w 0) ∧ pos (w 1)
  by_cases hp : pos (w 0)
  · have q0 := h0.1 hp
    by_cases hq : pos (w 1)
    · have q1 := h1.1 hq
      simp only [hp,hq,true_and,iff_true]
      nlinarith
    · have q1 := h1.2 hq
      simp only [hp,hq,true_and,iff_false]
      nlinarith
  · simp [hp]

theorem small_third {b a d} (h : Good b a d) (w : Word) (x : Fin 3 → ℝ)
    (hx : Jitter a d w x) (hw : C w) : S3 b x := by
  have h0 := jitter_pos h w x hx 0
  have h1 := jitter_pos h w x hx 1
  have h2 := jitter_pos h w x hx 2
  have hs := small_second h w x hx
  rcases h with ⟨hb,_,_,hda,_,_,hm⟩
  rcases hw with ⟨hp,hq,hr⟩ | hw
  · have q0 := h0.1 hp
    have q1 := h1.1 hq
    have q2 := h2.1 hr
    refine ⟨hs.mpr ⟨hp,hq⟩, ?_⟩
    change 0 ≤ b*(b*x 0+x 1)+x 2
    have hx0 : 0 ≤ x 0 := by linarith
    have hx1 : 0 ≤ x 1 := by linarith
    have hx2 : 0 ≤ x 2 := by linarith
    positivity
  · subst w
    have q0 := abs_le.mp (hx 0)
    have q1 := abs_le.mp (hx 1)
    have q2 := abs_le.mp (hx 2)
    change -d ≤ x 0-1 ∧ x 0-1 ≤ d at q0
    change -d ≤ x 1-1 ∧ x 1-1 ≤ d at q1
    change -d ≤ x 2-(-a) ∧ x 2-(-a) ≤ d at q2
    refine ⟨hs.mpr (by decide), ?_⟩
    change 0 ≤ b*(b*x 0+x 1)+x 2
    nlinarith [mul_nonneg hb.le (show 0 ≤ x 1-(1-d) by linarith),
      mul_nonneg (sq_nonneg b) (show 0 ≤ x 0-(1-d) by linarith)]

theorem large_second {b a d} (h : Good b a d) (w : Word) (x : Fin 3 → ℝ)
    (hx : Jitter a d w x) : S2 (1/b) x ↔ A w := by
  have h0 := jitter_pos h w x hx 0
  have h1 := jitter_pos h w x hx 1
  have hf := first_sign h w x hx
  rcases h with ⟨hb,_,_,hda,ha,hm,_⟩
  constructor
  · intro hh
    exact hf.mp hh.1
  · intro hw
    have hp := h0.1 hw
    have h1low : -1-d ≤ x 1 := by
      by_cases hq : pos (w 1)
      · have := (h1.1 hq).1
        linarith
      · exact (h1.2 hq).1
    refine ⟨hf.mpr hw,?_⟩
    change 0 ≤ 1/b*x 0+x 1
    apply nonneg_of_mul_nonneg_left _ hb
    have heq : (1/b*x 0+x 1)*b = x 0+b*x 1 := by field_simp
    rw [heq]
    nlinarith [mul_nonneg hb.le (show 0 ≤ x 1+1+d by linarith)]

theorem large_third {b a d} (h : Good b a d) (w : Word) (x : Fin 3 → ℝ)
    (hx : Jitter a d w x) (hs : S3 (1/b) x) : D w := by
  have hA := (large_second h w x hx).mp hs.1
  refine ⟨hA,?_⟩
  intro hw
  subst w
  rcases h with ⟨hb,_,_,_,_,_,hm⟩
  have q0 := abs_le.mp (hx 0)
  have q1 := abs_le.mp (hx 1)
  have q2 := abs_le.mp (hx 2)
  change -d ≤ x 0-a ∧ x 0-a ≤ d at q0
  change -d ≤ x 1-(-1) ∧ x 1-(-1) ≤ d at q1
  change -d ≤ x 2-(-1) ∧ x 2-(-1) ≤ d at q2
  have hh := hs.2
  change 0 ≤ 1/b*(1/b*x 0+x 1)+x 2 at hh
  have hpos := mul_nonneg (sq_nonneg b) hh
  have heq : b^2*(1/b*(1/b*x 0+x 1)+x 2) = x 0+b*x 1+b^2*x 2 := by
    field_simp
  rw [heq] at hpos
  nlinarith [mul_nonneg hb.le (show 0 ≤ -1+d-x 1 by linarith),
    mul_nonneg (sq_nonneg b) (show 0 ≤ -1+d-x 2 by linarith)]

theorem word_mass {Ω : Type*} [MeasurableSpace Ω]
    [MeasurableSpace Word] [MeasurableSingletonClass Word]
    (μ : Measure Ω) (W : Ω → Word) (hW : Measurable W)
    (hmap : Measure.map W μ = (1/64 : ℝ≥0∞) • Measure.count)
    (F : Finset Word) :
    μ.real (W ⁻¹' (F : Set Word)) = (F.card : ℝ)/64 := by
  rw [Measure.real, ← Measure.map_apply hW F.measurableSet, hmap, Measure.smul_apply,
    Measure.count_apply_finset]
  simp [ENNReal.toReal_mul, div_eq_mul_inv, mul_comm]

theorem probability_bounds {Ω : Type*} [MeasurableSpace Ω]
    [MeasurableSpace Word] [MeasurableSingletonClass Word]
    (μ : Measure Ω) [IsProbabilityMeasure μ] (W : Ω → Word) (hW : Measurable W)
    (hmap : Measure.map W μ = (1/64 : ℝ≥0∞) • Measure.count)
    (X : Ω → Fin 3 → ℝ) {b a d : ℝ} (h : Good b a d)
    (hX : ∀ ω, Jitter a d (W ω) (X ω)) :
    μ.real {ω | S1 (X ω)} = 1/2 ∧
    μ.real {ω | S2 b (X ω)} = 1/4 ∧
    9/64 ≤ μ.real {ω | S3 b (X ω)} ∧
    μ.real {ω | S2 (1/b) (X ω)} = 1/2 ∧
    μ.real {ω | S3 (1/b) (X ω)} ≤ 31/64 := by
  have hA : {ω | S1 (X ω)} = W ⁻¹' (FA : Set Word) := by
    ext ω
    simp only [Set.mem_setOf_eq, Set.mem_preimage, Finset.mem_coe, FA, Finset.mem_filter,
      Finset.mem_univ, true_and]
    exact first_sign h _ _ (hX ω)
  have hB : {ω | S2 b (X ω)} = W ⁻¹' (FB : Set Word) := by
    ext ω
    simp only [Set.mem_setOf_eq, Set.mem_preimage, Finset.mem_coe, FB, Finset.mem_filter,
      Finset.mem_univ, true_and]
    exact small_second h _ _ (hX ω)
  have hC : W ⁻¹' (FC : Set Word) ⊆ {ω | S3 b (X ω)} := by
    intro ω hω
    simp only [Set.mem_preimage, Finset.mem_coe, FC, Finset.mem_filter, Finset.mem_univ,
      true_and] at hω
    exact small_third h _ _ (hX ω) hω
  have hA' : {ω | S2 (1/b) (X ω)} = W ⁻¹' (FA : Set Word) := by
    ext ω
    simp only [Set.mem_setOf_eq, Set.mem_preimage, Finset.mem_coe, FA, Finset.mem_filter,
      Finset.mem_univ, true_and]
    exact large_second h _ _ (hX ω)
  have hD : {ω | S3 (1/b) (X ω)} ⊆ W ⁻¹' (FD : Set Word) := by
    intro ω hω
    simp only [Set.mem_preimage, Finset.mem_coe, FD, Finset.mem_filter, Finset.mem_univ,
      true_and]
    exact large_third h _ _ (hX ω) hω
  have mA := word_mass μ W hW hmap FA
  have mB := word_mass μ W hW hmap FB
  have mC := word_mass μ W hW hmap FC
  have mD := word_mass μ W hW hmap FD
  rcases counts with ⟨cA,cB,cC,cD⟩
  rw [cA] at mA
  rw [cB] at mB
  rw [cC] at mC
  rw [cD] at mD
  have hc := measureReal_mono (μ := μ) hC
  have hd := measureReal_mono (μ := μ) hD
  rw [mC] at hc
  rw [mD] at hd
  rw [hA,hB,hA',mA,mB]
  norm_num at hc hd ⊢
  exact ⟨hc,hd⟩

theorem zero_variance_third {Ω : Type*} [MeasurableSpace Ω]
    (ν : Measure Ω) [IsProbabilityMeasure ν] (T : Ω → ℝ)
    (h1 : Integrable T ν) (h2 : Integrable (fun x => T x^2) ν)
    (e1 : ∫ x, T x ∂ν = 1/2)
    (e2 : ∫ x, T x^2 ∂ν = 1/4) :
    ∫ x, T x^3 ∂ν = 1/8 := by
  have heq : (fun x => (T x-(1/2:ℝ))^2) =
      ((fun x => T x^2) - T + (fun _ => (1/4:ℝ))) := by
    funext x
    simp only [Pi.add_apply,Pi.sub_apply]
    ring
  have hi : Integrable (fun x => (T x-(1/2:ℝ))^2) ν := by
    rw [heq]
    exact (h2.sub h1).add (integrable_const _)
  have hz : ∫ x, (T x-(1/2:ℝ))^2 ∂ν = 0 := by
    change ∫ x, (fun x => (T x-(1/2:ℝ))^2) x ∂ν = 0
    rw [heq, integral_add' (h2.sub h1) (integrable_const _),integral_sub' h2 h1,
      e1,e2,integral_const]
    norm_num
  have hξ := (integral_eq_zero_iff_of_nonneg (fun x => sq_nonneg _) hi).mp hz
  have ht : T =ᵐ[ν] fun _ => (1/2:ℝ) := by
    filter_upwards [hξ] with x hx
    change (T x-(1/2:ℝ))^2 = 0 at hx
    nlinarith
  calc
    (∫ x, T x^3 ∂ν) = ∫ _ : Ω, (1/2:ℝ)^3 ∂ν := by
      apply integral_congr_ae
      filter_upwards [ht] with x hx
      rw [hx]
    _ = 1/8 := by rw [integral_const]; norm_num

theorem nonnegative_third {Ω : Type*} [MeasurableSpace Ω]
    (ν : Measure Ω) (T : Ω → ℝ) (hpos : ∀ᵐ x ∂ν, 0 ≤ T x)
    (h1 : Integrable T ν) (h2 : Integrable (fun x => T x^2) ν)
    (h3 : Integrable (fun x => T x^3) ν)
    (e1 : ∫ x, T x ∂ν = 1/2)
    (e2 : ∫ x, T x^2 ∂ν = 1/2) :
    1/2 ≤ ∫ x, T x^3 ∂ν := by
  have heq : (fun x => T x*(T x-1)^2) =
      ((fun x => T x^3) - (fun x => (2:ℝ)*T x^2) + T) := by
    funext x
    simp only [Pi.add_apply,Pi.sub_apply]
    ring
  have hp : 0 ≤ ∫ x, T x*(T x-1)^2 ∂ν := by
    apply integral_nonneg_of_ae
    filter_upwards [hpos] with x hx
    exact mul_nonneg hx (sq_nonneg _)
  change 0 ≤ ∫ x, (fun x => T x*(T x-1)^2) x ∂ν at hp
  rw [heq, integral_add' (h3.sub (h2.const_mul 2)) h1,
    integral_sub' h3 (h2.const_mul 2), integral_const_mul,e1,e2] at hp
  linarith

theorem every_positive_nonunit (t : ℝ) (ht : 0 < t) (hne : t ≠ 1) :
    ∃ b a d, Good b a d ∧ (t=b ∨ t=1/b) := by
  rcases lt_or_gt_of_ne hne with hlt | hgt
  · obtain ⟨a,d,h⟩ := exists_good t ht hlt
    exact ⟨t,a,d,h,Or.inl rfl⟩
  · have hp : 0 < 1/t := by positivity
    have hq : 1/t < 1 := (div_lt_iff₀ ht).mpr (by linarith)
    obtain ⟨a,d,h⟩ := exists_good (1/t) hp hq
    refine ⟨1/t,a,d,h,Or.inr ?_⟩
    field_simp

theorem pair_obstruction {Ω Ξ : Type*} [MeasurableSpace Ω] [MeasurableSpace Ξ]
    [MeasurableSpace Word] [MeasurableSingletonClass Word]
    (μ : Measure Ω) [IsProbabilityMeasure μ] (W : Ω → Word) (hW : Measurable W)
    (hmap : Measure.map W μ = (1/64 : ℝ≥0∞) • Measure.count)
    (X : Ω → Fin 3 → ℝ) {b a d : ℝ} (h : Good b a d)
    (hX : ∀ ω, Jitter a d (W ω) (X ω))
    (ν : Measure Ξ) [IsProbabilityMeasure ν] (T : Ξ → ℝ)
    (hnonneg : ∀ᵐ x ∂ν, 0 ≤ T x)
    (h1 : Integrable T ν) (h2 : Integrable (fun x => T x^2) ν)
    (h3 : Integrable (fun x => T x^3) ν)
    (t : ℝ) (ht : t=b ∨ t=1/b) :
    ¬ ((∫ x, T x ∂ν) = μ.real {ω | S1 (X ω)} ∧
      (∫ x, T x^2 ∂ν) = μ.real {ω | S2 t (X ω)} ∧
      (∫ x, T x^3 ∂ν) = μ.real {ω | S3 t (X ω)}) := by
  intro ⟨e1,e2,e3⟩
  obtain ⟨p1,p2,p3,p2',p3'⟩ := probability_bounds μ W hW hmap X h hX
  rw [p1] at e1
  rcases ht with rfl | rfl
  · rw [p2] at e2
    have he := zero_variance_third ν T h1 h2 e1 e2
    rw [e3] at he
    linarith
  · rw [p2'] at e2
    have he := nonnegative_third ν T hnonneg h1 h2 h3 e1 e2
    rw [e3] at he
    linarith

end ReciprocalPersistence

#print axioms ReciprocalPersistence.Word
#print axioms ReciprocalPersistence.Good
#print axioms ReciprocalPersistence.exists_good
#print axioms ReciprocalPersistence.center
#print axioms ReciprocalPersistence.pos
#print axioms ReciprocalPersistence.A
#print axioms ReciprocalPersistence.B
#print axioms ReciprocalPersistence.C
#print axioms ReciprocalPersistence.D
#print axioms ReciprocalPersistence.FA
#print axioms ReciprocalPersistence.FB
#print axioms ReciprocalPersistence.FC
#print axioms ReciprocalPersistence.FD
#print axioms ReciprocalPersistence.counts
#print axioms ReciprocalPersistence.z1
#print axioms ReciprocalPersistence.z2
#print axioms ReciprocalPersistence.z3
#print axioms ReciprocalPersistence.S1
#print axioms ReciprocalPersistence.S2
#print axioms ReciprocalPersistence.S3
#print axioms ReciprocalPersistence.Jitter
#print axioms ReciprocalPersistence.jitter_pos
#print axioms ReciprocalPersistence.first_sign
#print axioms ReciprocalPersistence.small_second
#print axioms ReciprocalPersistence.small_third
#print axioms ReciprocalPersistence.large_second
#print axioms ReciprocalPersistence.large_third
#print axioms ReciprocalPersistence.word_mass
#print axioms ReciprocalPersistence.probability_bounds
#print axioms ReciprocalPersistence.zero_variance_third
#print axioms ReciprocalPersistence.nonnegative_third
#print axioms ReciprocalPersistence.every_positive_nonunit
#print axioms ReciprocalPersistence.pair_obstruction
