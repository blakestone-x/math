import Mathlib.Data.Rat.Cast.Order
import Mathlib.Data.Real.Sqrt
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic

open Finset
open scoped BigOperators

namespace GHVTriangle

set_option maxRecDepth 2000
set_option maxHeartbeats 0

/-- Three labelled agents and three opinions, with opinion 0 best. -/
abbrev State := Fin 3 → Fin 3

def counts (s : State) (a : Fin 3) : ℕ :=
  (if s 0=a then 1 else 0)+(if s 1=a then 1 else 0)+(if s 2=a then 1 else 0)

theorem counts_card (s : State) (a : Fin 3) : counts s a = (univ.filter (fun i => s i=a)).card := by
  rw [Finset.card_filter]
  simp only [counts, Fin.sum_univ_three]

def tuple (a b c : Fin 3) : State := fun i => if i=0 then a else if i=1 then b else c

def copy (s : State) (i j : Fin 3) : State := Function.update s i (s j)

def relativeRate (s : State) (i j : Fin 3) : ℕ :=
  if i=j then 0 else (s i).val+1

/-- Source CT generator, multiplied by common denominator 2 (the number
of neighbours). Includes same-opinion updates, whose increments vanish. -/
def gen {R : Type*} [Ring R] (f : State → R) (s : State) : R :=
  ∑ i : Fin 3, ∑ j : Fin 3, (relativeRate s i j : R) * (f (copy s i j) - f s)

def constantState (a : Fin 3) : State := fun _ => a

/-- Exact fixation table in rational arithmetic. -/
def value (s : State) : ℚ :=
  if counts s 0 = 0 then 0
  else if counts s 0 = 3 then 1
  else if counts s 2 = 0 then (if counts s 0 = 1 then 4/7 else 6/7)
  else if counts s 1 = 0 then (if counts s 0 = 1 then 9/13 else 12/13)
  else 57/91

theorem tuple_harmonic (a b c : Fin 3) : gen value (tuple a b c) = 0 := by
  fin_cases a <;> fin_cases b <;> fin_cases c <;>
    simp (config := { decide := true }) only [gen, Fin.sum_univ_three, value, counts, copy, Function.update_apply, relativeRate, tuple] <;> norm_num

theorem state_tuple (s : State) : s = tuple (s 0) (s 1) (s 2) := by
  funext i
  fin_cases i <;> rfl

theorem value_harmonic (s : State) : gen value s = 0 := by
  rw [state_tuple s]
  exact tuple_harmonic _ _ _

theorem value_boundary (a : Fin 3) :
    value (constantState a) = if a=0 then 1 else 0 := by
  fin_cases a <;> norm_num [value, counts, Fin.sum_univ_three, constantState]

theorem value_initial : value (tuple 0 1 2) = 57/91 := by
  norm_num [value, counts, tuple, Fin.ext_iff]

noncomputable section

def valueReal (s : State) : ℝ := value s

theorem gen_cast (f : State → ℚ) (s : State) :
    gen (fun x => (f x : ℝ)) s = ((gen f s : ℚ) : ℝ) := by
  push_cast [gen]
  rfl

theorem valueReal_harmonic (s : State) : gen valueReal s = 0 := by
  change gen (fun x => (value x : ℝ)) s = 0
  rw [gen_cast, value_harmonic]
  norm_num

theorem valueReal_boundary (a : Fin 3) :
    valueReal (constantState a) = if a=0 then 1 else 0 := by
  unfold valueReal
  rw [value_boundary]
  split_ifs <;> norm_num

theorem relative_positive (s : State) (i j : Fin 3) (h : i≠j) :
    0 < relativeRate s i j := by simp [relativeRate, h]

theorem gen_sub (f g : State → ℝ) (s : State) :
    gen (fun x => f x-g x) s = gen f s - gen g s := by
  unfold gen
  rw [← sum_sub_distrib]
  apply sum_congr rfl
  intro i hi
  rw [← sum_sub_distrib]
  apply sum_congr rfl
  intro j hj
  ring

theorem gen_neg (f : State → ℝ) (s : State) :
    gen (fun x => -f x) s = -gen f s := by
  unfold gen
  rw [← sum_neg_distrib]
  apply sum_congr rfl
  intro i hi
  rw [← sum_neg_distrib]
  apply sum_congr rfl
  intro j hj
  ring

/-- Maximum principle directly on the actual labelled finite state space. -/
theorem max_copy (f : State → ℝ) (s : State)
    (hmax : ∀ t, f t ≤ f s) (hh : gen f s = 0)
    (i j : Fin 3) (hij : i≠j) : f (copy s i j) = f s := by
  let v := fun i j : Fin 3 => (relativeRate s i j : ℝ)*(f (copy s i j)-f s)
  have hnonpos : ∀ i j, v i j ≤ 0 := by
    intro a b
    exact mul_nonpos_of_nonneg_of_nonpos (by positivity) (sub_nonpos.mpr (hmax _))
  have hsum : (∑ a : Fin 3, ∑ b : Fin 3, v a b) = 0 := hh
  have hrow : ∑ b : Fin 3, v i b = 0 := by
    apply le_antisymm
    · exact sum_nonpos (fun b hb => hnonpos i b)
    · have hall : ∀ a ∈ (univ : Finset (Fin 3)), 0 ≤ -(∑ b : Fin 3, v a b) := by
        intro a ha
        exact neg_nonneg.mpr (sum_nonpos (fun b hb => hnonpos a b))
      have hh' := single_le_sum hall (mem_univ i)
      rw [sum_neg_distrib, hsum, neg_zero] at hh'
      linarith
  have hv : v i j = 0 := by
    apply le_antisymm (hnonpos i j)
    have hh' := single_le_sum (f := fun b : Fin 3 => -v i b)
      (fun b hb => neg_nonneg.mpr (hnonpos i b)) (mem_univ j)
    rw [sum_neg_distrib, hrow, neg_zero] at hh'
    linarith
  have hp : 0 < (relativeRate s i j : ℝ) := by exact_mod_cast relative_positive s i j hij
  have hz : (relativeRate s i j : ℝ)*(f (copy s i j)-f s) = 0 := hv
  have hh' := (mul_eq_zero.mp hz).resolve_left (ne_of_gt hp)
  linarith

/-- Every state reaches a constant assignment via two actual allowed
copies: agents 1 and 2 copy agent 0. -/
theorem two_copies_constant (s : State) :
    copy (copy s 1 0) 2 0 = constantState (s 0) := by
  funext i
  fin_cases i <;> simp [copy, constantState, Function.update]

theorem nonpositive_of_zero_boundary (f : State → ℝ)
    (hb : ∀ a, f (constantState a) = 0) (hh : ∀ s, gen f s = 0) :
    ∀ s, f s ≤ 0 := by
  classical
  obtain ⟨s,hs,hmax⟩ := exists_max_image (univ : Finset State) f univ_nonempty
  have hm : ∀ t, f t ≤ f s := fun t => hmax t (mem_univ t)
  have h1 := max_copy f s hm (hh s) 1 0 (by decide)
  have hm' : ∀ t, f t ≤ f (copy s 1 0) := by intro t; rw [h1]; exact hm t
  have h2 := max_copy f (copy s 1 0) hm' (hh _) 2 0 (by decide)
  rw [two_copies_constant, hb] at h2
  intro t
  linarith [hm t]

theorem harmonic_unique (f : State → ℝ)
    (hb : ∀ a, f (constantState a) = if a=0 then 1 else 0)
    (hh : ∀ s, gen f s = 0) : ∀ s, f s = valueReal s := by
  let d := fun s => f s - valueReal s
  have hd0 : ∀ a, d (constantState a) = 0 := by
    intro a
    dsimp [d]
    rw [hb, valueReal_boundary]
    ring
  have hdh : ∀ s, gen d s = 0 := by
    intro s
    dsimp [d]
    rw [gen_sub, hh, valueReal_harmonic]
    ring
  have hn := nonpositive_of_zero_boundary d hd0 hdh
  have hp := nonpositive_of_zero_boundary (fun s => - d s)
    (by intro a; change -d (constantState a) = 0; rw [hd0, neg_zero])
    (by intro s; rw [gen_neg, hdh, neg_zero])
  intro s
  have h1 := hn s
  have h2 := hp s
  dsimp [d] at h1 h2
  linarith

theorem actual_initial_fixation (f : State → ℝ)
    (hb : ∀ a, f (constantState a) = if a=0 then 1 else 0)
    (hh : ∀ s, gen f s = 0) : f (tuple 0 1 2) = 57/91 := by
  rw [harmonic_unique f hb hh]
  unfold valueReal
  rw [value_initial]
  norm_num

/-- The source upper bound for N=3 and equal top populations is
(2 sqrt 2 - 1)/7. The exact error is strictly larger. -/
theorem exact_counterexample (f : State → ℝ)
    (hb : ∀ a, f (constantState a) = if a=0 then 1 else 0)
    (hh : ∀ s, gen f s = 0) :
    1 - f (tuple 0 1 2) = 34/91 ∧
      (2*Real.sqrt 2-1)/7 < 1-f (tuple 0 1 2) := by
  rw [actual_initial_fixation f hb hh]
  constructor
  · norm_num
  · have hsq := Real.sq_sqrt (by norm_num : (0:ℝ)≤2)
    have hn := Real.sqrt_nonneg 2
    nlinarith


/-- Actual embedded copy-event probabilities, including same-opinion
copy events. The common CT denominator cancels at normalization. -/
def totalRate (s : State) : ℝ := ∑ i : Fin 3, ∑ j : Fin 3, (relativeRate s i j : ℝ)

def eventProbability (s : State) (i j : Fin 3) : ℝ :=
  (relativeRate s i j : ℝ)/totalRate s

theorem totalRate_pos (s : State) : 0 < totalRate s := by
  unfold totalRate
  apply sum_pos'
  · intro i hi
    exact sum_nonneg (fun j hj => by positivity)
  · refine ⟨(0:Fin 3),mem_univ _,?_⟩
    apply sum_pos'
    · intro j hj
      positivity
    · refine ⟨(1:Fin 3),mem_univ _,?_⟩
      exact_mod_cast relative_positive s 0 1 (by decide)

theorem eventProbability_valid (s : State) :
    (∀ i j, 0 ≤ eventProbability s i j) ∧
      (∑ i : Fin 3, ∑ j : Fin 3, eventProbability s i j) = 1 := by
  constructor
  · intro i j
    unfold eventProbability
    exact div_nonneg (by positivity) (totalRate_pos s).le
  · unfold eventProbability
    simp_rw [← Finset.sum_div]
    change totalRate s / totalRate s = 1
    exact div_self (ne_of_gt (totalRate_pos s))

theorem embedded_harmonic_iff (f : State → ℝ) (s : State) :
    gen f s=0 ↔
      (∑ i : Fin 3, ∑ j : Fin 3, eventProbability s i j * f (copy s i j)) = f s := by
  have hsum : (∑ i : Fin 3, ∑ j : Fin 3, (relativeRate s i j : ℝ)*f s) =
      totalRate s * f s := by
    unfold totalRate
    simp_rw [sum_mul]
  have hgen : gen f s = (∑ i : Fin 3, ∑ j : Fin 3, (relativeRate s i j : ℝ)*f (copy s i j)) -
      totalRate s * f s := by
    unfold gen
    simp_rw [mul_sub, sum_sub_distrib]
    rw [hsum]
  have hstep : (∑ i : Fin 3, ∑ j : Fin 3, eventProbability s i j * f (copy s i j)) =
      (∑ i : Fin 3, ∑ j : Fin 3, (relativeRate s i j : ℝ)*f (copy s i j)) / totalRate s := by
    unfold eventProbability
    simp_rw [div_mul_eq_mul_div, ← Finset.sum_div]
  rw [hgen,hstep, div_eq_iff (ne_of_gt (totalRate_pos s))]
  constructor <;> intro h <;> nlinarith

theorem actual_initial_totalRate : totalRate (tuple 0 1 2) = 12 := by
  simp (config := { decide := true }) only [totalRate, relativeRate, Fin.sum_univ_three, tuple]
  norm_num

theorem actual_initial_event (i j : Fin 3) (h : i≠j) :
    eventProbability (tuple 0 1 2) i j = ((i.val+1:ℕ):ℝ)/12 := by
  rw [eventProbability, actual_initial_totalRate]
  have hi : tuple 0 1 2 i = i := by fin_cases i <;> rfl
  simp [relativeRate,h,hi]

theorem exact_embedded_counterexample (f : State → ℝ)
    (hb : ∀ a, f (constantState a) = if a=0 then 1 else 0)
    (hh : ∀ s, (∑ i : Fin 3, ∑ j : Fin 3, eventProbability s i j*f (copy s i j)) = f s) :
    1-f (tuple 0 1 2)=34/91 ∧ (2*Real.sqrt 2-1)/7 < 1-f (tuple 0 1 2) :=
  exact_counterexample f hb (fun s => (embedded_harmonic_iff f s).mpr (hh s))
end
end GHVTriangle

#print axioms GHVTriangle.counts_card
#print axioms GHVTriangle.tuple_harmonic
#print axioms GHVTriangle.state_tuple
#print axioms GHVTriangle.value_harmonic
#print axioms GHVTriangle.value_boundary
#print axioms GHVTriangle.value_initial
#print axioms GHVTriangle.gen_cast
#print axioms GHVTriangle.valueReal_harmonic
#print axioms GHVTriangle.valueReal_boundary
#print axioms GHVTriangle.relative_positive
#print axioms GHVTriangle.gen_sub
#print axioms GHVTriangle.gen_neg
#print axioms GHVTriangle.max_copy
#print axioms GHVTriangle.two_copies_constant
#print axioms GHVTriangle.nonpositive_of_zero_boundary
#print axioms GHVTriangle.harmonic_unique
#print axioms GHVTriangle.actual_initial_fixation
#print axioms GHVTriangle.exact_counterexample
#print axioms GHVTriangle.totalRate_pos
#print axioms GHVTriangle.eventProbability_valid
#print axioms GHVTriangle.embedded_harmonic_iff
#print axioms GHVTriangle.actual_initial_totalRate
#print axioms GHVTriangle.actual_initial_event
#print axioms GHVTriangle.exact_embedded_counterexample
