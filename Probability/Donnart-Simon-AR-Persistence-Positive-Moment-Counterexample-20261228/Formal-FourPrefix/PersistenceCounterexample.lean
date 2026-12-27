import Mathlib.Data.Real.Basic
import Mathlib.Data.Fintype.Pi
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.MeasureTheory.Measure.Count
import Mathlib.Tactic

namespace PersistenceCounterexample
open MeasureTheory
open scoped ENNReal

abbrev Word := Fin 4 → Fin 4
def center (k : Fin 4) : ℤ := ![-21,-5,5,21] k

def letter (c : Word) (n : ℕ) : ℤ := center (c ⟨n % 4, Nat.mod_lt _ (by decide)⟩)

def Y (c : Word) : ℕ → ℤ
  | 0 => 0
  | n+1 => Y c n + 5^n * letter c n

def survives (c : Word) (n : ℕ) : Prop :=
  ∀ i : Fin 4, i.val < n → 0 ≤ Y c (i.val+1)

instance (c : Word) (n : ℕ) : Decidable (survives c n) :=
  inferInstanceAs (Decidable (∀ i : Fin 4, i.val < n → 0 ≤ Y c (i.val+1)))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem tested_margin : ∀ (c : Word) (i : Fin 4), survives c i.val →
    (5:ℤ)^i.val ≤ 25*|Y c (i.val+1)| := by decide

def count (n : ℕ) : ℕ := (Finset.univ.filter (fun c : Word => survives c n)).card

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem exact_count : count 0 = 256 ∧ count 1 = 128 ∧ count 2 = 64 ∧
    count 3 = 36 ∧ count 4 = 20 := by decide

noncomputable def centered (c : Word) : ℕ → ℝ
  | 0 => 0
  | n+1 => centered c n / 5 + letter c n

noncomputable def actual (c : Word) (u : ℕ → ℝ) : ℕ → ℝ
  | 0 => 0
  | n+1 => actual c u n / 5 + letter c n + u n

theorem scaled (c : Word) (n : ℕ) :
    (Y c (n+1) : ℝ) = 5^n * centered c (n+1) := by
  induction n with
  | zero => simp [Y, centered]
  | succ n ih =>
    rw [Y, Int.cast_add, Int.cast_mul, Int.cast_pow, ih]
    push_cast
    rw [show centered c (n+1+1) = centered c (n+1)/5 + letter c (n+1) from rfl, pow_succ]
    ring

theorem jitter_bound (c : Word) (u : ℕ → ℝ) (hu : ∀ n, |u n| ≤ 1/100) (n : ℕ) :
    |actual c u n - centered c n| ≤ 1/80 := by
  induction n with
  | zero => norm_num [actual, centered]
  | succ n ih =>
    rw [actual, centered]
    have heq : actual c u n / 5 + (letter c n : ℝ) + u n -
        (centered c n / 5 + letter c n) =
        (actual c u n - centered c n)/5 + u n := by ring
    rw [heq]
    calc
      _ ≤ |(actual c u n - centered c n)/5| + |u n| := abs_add_le _ _
      _ = |actual c u n - centered c n|/5 + |u n| := by rw [abs_div]; norm_num
      _ ≤ 1/80 := by linarith [hu n]

theorem real_margin (c : Word) (i : Fin 4) (h : survives c i.val) :
    (1:ℝ)/25 ≤ |centered c (i.val+1)| := by
  have hh := tested_margin c i h
  have hh' : (5:ℝ)^i.val ≤ 25*|(Y c (i.val+1):ℝ)| := by exact_mod_cast hh
  rw [scaled, abs_mul, abs_of_nonneg (by positivity : 0 ≤ (5:ℝ)^i.val)] at hh'
  have hp : 0 < (5:ℝ)^i.val := by positivity
  nlinarith

theorem centered_sign (c : Word) (n : ℕ) :
    0 ≤ centered c (n+1) ↔ 0 ≤ Y c (n+1) := by
  have hp : 0 < (5:ℝ)^n := by positivity
  have hh := scaled c n
  constructor
  · intro h
    have : (0:ℝ) ≤ (Y c (n+1):ℝ) := hh ▸ mul_nonneg hp.le h
    exact_mod_cast this
  · intro h
    have h' : (0:ℝ) ≤ (Y c (n+1):ℝ) := by exact_mod_cast h
    rw [hh] at h'
    exact nonneg_of_mul_nonneg_right h' hp

def actualSurvives (c : Word) (u : ℕ → ℝ) (n : ℕ) : Prop :=
  ∀ i : Fin 4, i.val < n → 0 ≤ actual c u (i.val+1)

theorem robust_survival (c : Word) (u : ℕ → ℝ) (hu : ∀ n, |u n| ≤ 1/100)
    (n : ℕ) (hn : n ≤ 4) : actualSurvives c u n ↔ survives c n := by
  induction n with
  | zero => simp [actualSurvives, survives]
  | succ n ih =>
    have hprev := ih (by omega)
    have hstep (hs : survives c n) :
        0 ≤ actual c u (n+1) ↔ 0 ≤ Y c (n+1) := by
      have hm := real_margin c ⟨n, by omega⟩ hs
      have hb := abs_le.mp (jitter_bound c u hu (n+1))
      rw [← centered_sign]
      rcases le_or_gt 0 (centered c (n+1)) with hp | hp
      · rw [abs_of_nonneg hp] at hm
        constructor <;> intro _ <;> linarith [hb.1, hb.2]
      · rw [abs_of_neg hp] at hm
        constructor <;> intro _ <;> linarith [hb.1, hb.2]
    constructor
    · intro ha
      have hp : actualSurvives c u n := fun i hi => ha i (by omega)
      have hs := hprev.mp hp
      intro i hi
      by_cases h : i.val < n
      · exact hs i h
      · have he : i.val = n := by omega
        have ha' := ha i hi
        rw [he] at ha' ⊢
        exact (hstep hs).mp ha'
    · intro hs
      have hp : survives c n := fun i hi => hs i (by omega)
      have ha := hprev.mpr hp
      intro i hi
      by_cases h : i.val < n
      · exact ha i h
      · have he : i.val = n := by omega
        have hs' := hs i hi
        rw [he] at hs' ⊢
        exact (hstep hp).mpr hs'

noncomputable def p (n : ℕ) : ℝ := count n / 256

theorem exact_p : p 0 = 1 ∧ p 1 = 1/2 ∧ p 2 = 1/4 ∧ p 3 = 9/64 ∧ p 4 = 5/64 := by
  rcases exact_count with ⟨h0,h1,h2,h3,h4⟩
  norm_num [p,h0,h1,h2,h3,h4]

theorem negative_minor : p 2 * p 4 - p 3^2 = -(1/4096) := by
  rcases exact_p with ⟨h0,h1,h2,h3,h4⟩
  norm_num [h2,h3,h4]

theorem no_moment_representation {Ω : Type*} [MeasurableSpace Ω]
    (μ : Measure Ω) (T : Ω → ℝ)
    (h2 : Integrable (fun x => T x ^ 2) μ)
    (h3 : Integrable (fun x => T x ^ 3) μ)
    (h4 : Integrable (fun x => T x ^ 4) μ)
    (e2 : ∫ x, T x ^ 2 ∂μ = p 2)
    (e3 : ∫ x, T x ^ 3 ∂μ = p 3)
    (e4 : ∫ x, T x ^ 4 ∂μ = p 4) : False := by
  have heq : (fun x => T x ^ 4 - (9/8:ℝ)*T x ^ 3 + (81/256:ℝ)*T x ^ 2) =
      (fun x => (T x ^ 2 - (9/16:ℝ)*T x)^2) := by funext x; ring
  have hp : 0 ≤ ∫ x, T x ^ 4 - (9/8:ℝ)*T x ^ 3 + (81/256:ℝ)*T x ^ 2 ∂μ := by
    rw [heq]
    exact integral_nonneg (fun x => sq_nonneg _)
  change 0 ≤ ∫ x, ((fun x => T x^4) - (fun x => (9/8:ℝ)*T x^3) +
      (fun x => (81/256:ℝ)*T x^2)) x ∂μ at hp
  rw [integral_add' (h4.sub (h3.const_mul (9/8))) (h2.const_mul (81/256)),
    integral_sub' h4 (h3.const_mul (9/8))] at hp
  rw [integral_const_mul, integral_const_mul, e2,e3,e4] at hp
  rcases exact_p with ⟨_,_,hp2,hp3,hp4⟩
  rw [hp2,hp3,hp4] at hp
  norm_num at hp

theorem actual_probability {Ω : Type*} [MeasurableSpace Ω]
    [MeasurableSpace Word] [MeasurableSingletonClass Word]
    (μ : Measure Ω) (C : Ω → Word) (hC : Measurable C)
    (hmap : Measure.map C μ = (1/256 : ℝ≥0∞) • Measure.count)
    (u : Ω → ℕ → ℝ) (hu : ∀ x n, |u x n| ≤ 1/100)
    (n : ℕ) (hn : n ≤ 4) :
    (μ {x | actualSurvives (C x) (u x) n}).toReal = p n := by
  let S : Finset Word := Finset.univ.filter (fun c : Word => survives c n)
  have hS : {x | actualSurvives (C x) (u x) n} = C ⁻¹' (S : Set Word) := by
    ext x
    simp only [Set.mem_setOf_eq, Set.mem_preimage, Finset.mem_coe, S, Finset.mem_filter,
      Finset.mem_univ, true_and]
    exact robust_survival (C x) (u x) (hu x) n hn
  rw [hS, ← Measure.map_apply hC S.measurableSet, hmap, Measure.smul_apply,
    Measure.count_apply_finset]
  simp [p, count, S, ENNReal.toReal_mul, div_eq_mul_inv, mul_comm]

theorem actual_not_moments {Ω Ω' : Type*} [MeasurableSpace Ω]
    [MeasurableSpace Ω'] [MeasurableSpace Word] [MeasurableSingletonClass Word]
    (μ : Measure Ω) (C : Ω → Word) (hC : Measurable C)
    (hmap : Measure.map C μ = (1/256 : ℝ≥0∞) • Measure.count)
    (u : Ω → ℕ → ℝ) (hu : ∀ x n, |u x n| ≤ 1/100)
    (ν : Measure Ω') (T : Ω' → ℝ)
    (h2 : Integrable (fun x => T x ^ 2) ν)
    (h3 : Integrable (fun x => T x ^ 3) ν)
    (h4 : Integrable (fun x => T x ^ 4) ν) :
    ¬ ∀ n ≤ 4, (∫ x, T x ^ n ∂ν) =
      (μ {x | actualSurvives (C x) (u x) n}).toReal := by
  intro h
  apply no_moment_representation ν T h2 h3 h4
  · exact (h 2 (by decide)).trans (actual_probability μ C hC hmap u hu 2 (by decide))
  · exact (h 3 (by decide)).trans (actual_probability μ C hC hmap u hu 3 (by decide))
  · exact (h 4 (by decide)).trans (actual_probability μ C hC hmap u hu 4 (by decide))

end PersistenceCounterexample

#print axioms PersistenceCounterexample.Word
#print axioms PersistenceCounterexample.center
#print axioms PersistenceCounterexample.letter
#print axioms PersistenceCounterexample.Y
#print axioms PersistenceCounterexample.survives
#print axioms PersistenceCounterexample.tested_margin
#print axioms PersistenceCounterexample.count
#print axioms PersistenceCounterexample.exact_count
#print axioms PersistenceCounterexample.centered
#print axioms PersistenceCounterexample.actual
#print axioms PersistenceCounterexample.scaled
#print axioms PersistenceCounterexample.jitter_bound
#print axioms PersistenceCounterexample.real_margin
#print axioms PersistenceCounterexample.centered_sign
#print axioms PersistenceCounterexample.actualSurvives
#print axioms PersistenceCounterexample.robust_survival
#print axioms PersistenceCounterexample.p
#print axioms PersistenceCounterexample.exact_p
#print axioms PersistenceCounterexample.negative_minor
#print axioms PersistenceCounterexample.no_moment_representation
#print axioms PersistenceCounterexample.actual_probability
#print axioms PersistenceCounterexample.actual_not_moments
