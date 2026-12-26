import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Group.Finset.Interval
import Mathlib.Data.Real.Basic
import Mathlib.Data.List.TakeDrop
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fin.Tuple.Basic
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NormNum
import Lean.Elab.Tactic.Omega

open Finset
namespace LevyCross

def negativeDistance (xs : List ℝ) : ℝ := (xs.map fun x => max (-x) 0).sum
def absoluteDistance (xs : List ℝ) : ℝ := (xs.map abs).sum

theorem abs_signed_identity (x : ℝ) : |x| = x+2*max (-x) 0 := by
  by_cases h : 0≤x
  · rw [abs_of_nonneg h,max_eq_right (by linarith : -x≤0)]
    ring
  · have hn : x≤0 := le_of_lt (lt_of_not_ge h)
    rw [abs_of_nonpos hn,max_eq_left (by linarith : 0≤-x)]
    ring

theorem total_distance_identity (xs : List ℝ) :
    absoluteDistance xs = xs.sum + 2*negativeDistance xs := by
  induction xs with
  | nil => simp [absoluteDistance,negativeDistance]
  | cons x xs ih =>
      simp only [absoluteDistance,negativeDistance,List.map_cons,List.sum_cons] at *
      linarith [abs_signed_identity x]

def crossingPrefix (a : ℝ) (prior : List ℝ) (last : ℝ) : Prop :=
    (∀ k ≤ prior.length, (prior.take k).sum ≤ a) ∧ a < prior.sum+last

def segmentPosition (a : ℝ) (prior : List ℝ) (k : ℕ) (t : ℝ) : ℝ :=
    (1-t)*(prior.take k).sum + t*(prior.take (k+1)).sum - a

def finalPosition (a : ℝ) (prior : List ℝ) (last t : ℝ) : ℝ :=
    prior.sum+t*last-a

noncomputable def traversalTime (a v : ℝ) (prior : List ℝ) : ℝ :=
    (absoluteDistance prior+(a-prior.sum))/v

theorem prior_segments_no_cross {a : ℝ} {prior : List ℝ} {last : ℝ}
    (h : crossingPrefix a prior last) {k : ℕ} (hk : k<prior.length)
    {t : ℝ} (ht0 : 0≤t) (ht1 : t≤1) :
    segmentPosition a prior k t ≤ 0 := by
  have h₁ := h.1 k (Nat.le_of_lt hk)
  have h₂ := h.1 (k+1) hk
  have h₃ := mul_le_mul_of_nonneg_left h₁ (by linarith : 0≤1-t)
  have h₄ := mul_le_mul_of_nonneg_left h₂ ht0
  unfold segmentPosition
  nlinarith

theorem final_partial_crossing {a : ℝ} {prior : List ℝ} {last : ℝ}
    (h : crossingPrefix a prior last) :
    0<last ∧ 0≤(a-prior.sum)/last ∧ (a-prior.sum)/last<1 ∧
      finalPosition a prior last ((a-prior.sum)/last)=0 ∧
      (∀ t : ℝ, finalPosition a prior last t > 0 ↔ (a-prior.sum)/last<t) := by
  have hs := h.1 prior.length le_rfl
  simp at hs
  have hl : 0<last := by linarith [h.2]
  have hdiff : 0≤a-prior.sum := by linarith
  have hlt : a-prior.sum<last := by linarith [h.2]
  have h0 : 0 ≤ (a-prior.sum)/last := div_nonneg hdiff hl.le
  have h1 : (a-prior.sum)/last<1 := by
    apply (div_lt_iff₀ hl).2
    linarith
  refine ⟨hl,h0,h1,?_,?_⟩
  · unfold finalPosition
    rw [div_mul_cancel₀ _ hl.ne']
    ring
  · intro t
    rw [div_lt_iff₀ hl]
    unfold finalPosition
    constructor <;> intro hh <;> linarith

theorem actual_crossing_time {a v : ℝ} {prior : List ℝ} {last : ℝ}
    (_hv : 0<v) (h : crossingPrefix a prior last) :
    traversalTime a v prior = (a+2*negativeDistance (prior++[last]))/v := by
  have hl := (final_partial_crossing h).1
  have hneg : max (-last) 0=0 := max_eq_right (by linarith)
  unfold traversalTime
  rw [total_distance_identity]
  simp [negativeDistance,List.map_append,List.sum_append,hneg]
  ring

section MarkedLadder
variable {ι : Type*} [Fintype ι]

def ladderWeight (w : ι → ℝ) : ℝ := ∑ i, w i

noncomputable def survivalMass (w h : ι → ℝ) (a : ℝ) : ℕ → ℝ
  | 0 => 1
  | n+1 => ∑ i, if h i≤a then w i*survivalMass w h (a-h i) n else 0

noncomputable def crossingMass (w h : ι → ℝ) (a : ℝ) : ℕ → ℝ
  | 0 => ∑ i, if h i≤a then 0 else w i
  | n+1 => ∑ i, if h i≤a then w i*crossingMass w h (a-h i) n else 0

theorem marked_renewal_step (w h : ι → ℝ) (a : ℝ) (n : ℕ) :
    crossingMass w h a n =
      ladderWeight w*survivalMass w h a n - survivalMass w h a (n+1) := by
  induction n generalizing a with
  | zero =>
    simp only [crossingMass,survivalMass,ladderWeight,mul_one]
    rw [←sum_sub_distrib]
    apply sum_congr rfl
    intro i hi
    by_cases hb : h i≤a <;> simp [hb]
  | succ n ih =>
    simp only [crossingMass,survivalMass]
    rw [mul_sum,←sum_sub_distrib]
    apply sum_congr rfl
    intro i hi
    by_cases hb : h i≤a
    · simp only [hb,if_true,ih,survivalMass]
      ring
    · simp [hb]

theorem marked_renewal_telescope (w h : ι → ℝ) (a : ℝ) (N : ℕ) :
    (∑ j ∈ range N, crossingMass w h a j) =
      1-(1-ladderWeight w)*(∑ j ∈ range N, survivalMass w h a j) -
        survivalMass w h a N := by
  induction N with
  | zero => simp [survivalMass]
  | succ N ih =>
    rw [sum_range_succ,sum_range_succ,ih,marked_renewal_step]
    ring

theorem survivalMass_vanish (w h : ι → ℝ) (b a : ℝ)
    (_hb : 0<b) (hmin : ∀ i, b≤h i) (n : ℕ) (hn : a<(n:ℝ)*b)
    (ha : 0≤a) : survivalMass w h a n = 0 := by
  induction n generalizing a with
  | zero => norm_num at hn; linarith
  | succ n ih =>
    simp only [survivalMass]
    apply sum_eq_zero
    intro i hi
    by_cases hh : h i≤a
    · have h₁ : 0≤a-h i := sub_nonneg.mpr hh
      have h₂ : a-h i<(n:ℝ)*b := by
        push_cast at hn
        nlinarith [hmin i]
      simp [hh,ih (a-h i) h₂ h₁]
    · simp [hh]

theorem finite_marked_renewal_exact (w h : ι → ℝ) (b a : ℝ)
    (hb : 0<b) (hmin : ∀ i, b≤h i) (N : ℕ) (hN : a<(N:ℝ)*b)
    (ha : 0≤a) :
    (∑ j ∈ range N, crossingMass w h a j) =
      1-(1-ladderWeight w)*(∑ j ∈ range N, survivalMass w h a j) := by
  rw [marked_renewal_telescope,survivalMass_vanish w h b a hb hmin N hN ha,sub_zero]

section ProductPaths

def headEquiv (n : ℕ) : (ι × (Fin n → ι)) ≃ (Fin (n+1) → ι) where
  toFun p := Fin.cons p.1 p.2
  invFun q := (q 0,Fin.tail q)
  left_inv := by
    intro p
    rcases p with ⟨i,q⟩
    simp
  right_inv := by
    intro q
    exact Fin.cons_self_tail q

theorem sum_over_cons (n : ℕ) (f : (Fin (n+1) → ι) → ℝ) :
    (∑ p, f p) = ∑ i, ∑ q : Fin n → ι, f (Fin.cons (α := fun _ => ι) i q) := by
  calc
    _ = ∑ p : ι × (Fin n→ι), f ((headEquiv n) p) := by
      exact (Fintype.sum_equiv (headEquiv n) _ f (fun _ => rfl)).symm
    _ = _ := Fintype.sum_prod_type _

noncomputable def directSurvival (w h : ι → ℝ) (a : ℝ) (n : ℕ) : ℝ :=
  ∑ p : Fin n→ι, if (∑ j, h (p j))≤a then ∏ j, w (p j) else 0

theorem directSurvival_eq (w h : ι → ℝ) (hh : ∀ i, 0≤h i) (a : ℝ) (ha : 0≤a)
    (n : ℕ) : directSurvival w h a n=survivalMass w h a n := by
  classical
  induction n generalizing a with
  | zero => simp [directSurvival,survivalMass,ha]
  | succ n ih =>
    unfold directSurvival
    rw [sum_over_cons]
    simp only [survivalMass]
    apply sum_congr rfl
    intro i hi
    by_cases hia : h i≤a
    · rw [if_pos hia,←ih (a-h i) (sub_nonneg.mpr hia)]
      unfold directSurvival
      rw [mul_sum]
      apply sum_congr rfl
      intro p hp
      rw [Fin.sum_univ_succ,Fin.prod_univ_succ]
      simp only [Fin.cons_zero,Fin.cons_succ]
      have he : (h i+∑ j, h (p j)≤a) ↔ (∑ j, h (p j))≤a-h i := by
        constructor <;> intro h <;> linarith
      rw [if_congr he rfl rfl]
      split <;> simp_all
    · rw [if_neg hia]
      apply sum_eq_zero
      intro p hp
      rw [Fin.sum_univ_succ,Fin.cons_zero]
      have hn : 0≤∑ j : Fin n, h (Fin.cons (α := fun _ => ι) i p j.succ) := sum_nonneg (by intro j hj; exact hh _)
      have hno : ¬ h i+∑ j : Fin n, h (Fin.cons (α := fun _ => ι) i p j.succ)≤a := by linarith
      rw [if_neg hno]

noncomputable def directCrossing (w h : ι → ℝ) (a : ℝ) (n : ℕ) : ℝ :=
    ∑ p : Fin (n+1)→ι,
      if (∑ j : Fin n, h (p j.castSucc))≤a ∧ a<(∑ j, h (p j))
        then ∏ j, w (p j) else 0

-- Direct crossing weight is the difference between all weighted extensions
-- of safe length-n paths and the safe extended paths.
theorem directCrossing_eq (w h : ι → ℝ) (hh : ∀ i, 0≤h i) (a : ℝ) (ha : 0≤a)
    (n : ℕ) : directCrossing w h a n=crossingMass w h a n := by
  classical
  induction n generalizing a with
  | zero =>
    simp only [directCrossing,crossingMass]
    rw [sum_over_cons]
    simp [ha]
    apply sum_congr rfl
    intro i hi
    by_cases hia : h i≤a
    · simp [hia,not_lt_of_ge hia]
    · simp [hia,lt_of_not_ge hia]
  | succ n ih =>
    unfold directCrossing
    rw [sum_over_cons]
    simp only [crossingMass]
    apply sum_congr rfl
    intro i hi
    by_cases hia : h i≤a
    · rw [if_pos hia,←ih (a-h i) (sub_nonneg.mpr hia)]
      unfold directCrossing
      rw [mul_sum]
      apply sum_congr rfl
      intro p hp
      have hleft : (∑ j : Fin (n+1), h (Fin.cons (α := fun _ => ι) i p j.castSucc)) =
          h i+∑ j : Fin n, h (p j.castSucc) := by
        rw [Fin.sum_univ_succ]
        simp
      rw [hleft,Fin.sum_univ_succ,Fin.prod_univ_succ]
      simp only [Fin.cons_zero,Fin.cons_succ]
      have he : (h i+∑ j : Fin n, h (p j.castSucc)≤a ∧ a<h i+∑ j,h (p j)) ↔
          ((∑ j : Fin n, h (p j.castSucc))≤a-h i ∧ a-h i<∑ j,h (p j)) := by
        constructor <;> rintro ⟨h1,h2⟩ <;> constructor <;> linarith
      rw [if_congr he rfl rfl]
      split <;> simp_all
    · rw [if_neg hia]
      apply sum_eq_zero
      intro p hp
      have hleft : (∑ j : Fin (n+1), h (Fin.cons (α := fun _ => ι) i p j.castSucc)) =
          h i+∑ j : Fin n, h (p j.castSucc) := by
        rw [Fin.sum_univ_succ]
        simp
      rw [hleft]
      have hn : 0≤∑ j : Fin n, h (p j.castSucc) := sum_nonneg (by intro j hj; exact hh _)
      have hno : ¬ (h i+∑ j : Fin n, h (p j.castSucc)≤a) := by linarith
      simp [hno]

noncomputable def markedWeight (p cost : ι → ℝ) (s : ℝ) (i : ι) : ℝ :=
    p i * Real.exp (-s*cost i)

theorem finite_product_path_renewal (p cost h : ι → ℝ) (s b a : ℝ)
    (hb : 0<b) (hmin : ∀ i, b≤h i) (N : ℕ) (hN : a<(N:ℝ)*b) (ha : 0≤a) :
    let w := markedWeight p cost s
    (∑ j ∈ range N, directCrossing w h a j) =
      1-(1-ladderWeight w)*(∑ j ∈ range N, directSurvival w h a j) := by
  intro w
  have hh : ∀ i, 0≤h i := fun i => le_trans hb.le (hmin i)
  simp only [directCrossing_eq w h hh a ha,directSurvival_eq w h hh a ha]
  exact finite_marked_renewal_exact w h b a hb hmin N hN ha

end ProductPaths
end MarkedLadder
#print axioms abs_signed_identity
#print axioms total_distance_identity
#print axioms prior_segments_no_cross
#print axioms final_partial_crossing
#print axioms actual_crossing_time
#print axioms marked_renewal_step
#print axioms marked_renewal_telescope
#print axioms survivalMass_vanish
#print axioms finite_marked_renewal_exact
#print axioms headEquiv
#print axioms sum_over_cons
#print axioms directSurvival_eq
#print axioms directCrossing_eq
#print axioms finite_product_path_renewal
end LevyCross
