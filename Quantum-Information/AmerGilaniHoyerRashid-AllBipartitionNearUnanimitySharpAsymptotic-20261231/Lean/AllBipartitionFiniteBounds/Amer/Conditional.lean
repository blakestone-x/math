import Amer.Moments

namespace Amer
open scoped BigOperators
set_option linter.unusedSectionVars false
set_option linter.unnecessarySeqFocus false
variable {V R : Type*} [Fintype V] [DecidableEq V] [Fintype R]

noncomputable def conditionMass (m : ℕ) (P : Finset V → Prop) (D : Finset V) : ℝ := by
  classical
  exact (if P D then U m D else 0) / event m P

theorem event_nonneg (m : ℕ) (P : Finset V → Prop) : 0 ≤ event m P := by
  classical
  apply Finset.sum_nonneg
  intro D _
  split <;> simp [U_nonneg]

theorem condition_total (m : ℕ) (P : Finset V → Prop) (h : 0 < event m P) :
    ∑ D, conditionMass m P D = 1 := by
  classical
  unfold conditionMass
  rw [← Finset.sum_div]
  change event m P / event m P = 1
  exact div_self h.ne'

noncomputable def conditionLaw (m : ℕ) (P : Finset V → Prop) (h : 0 < event m P) : Law (Finset V) where
  mass := conditionMass m P
  nonneg D := by
    unfold conditionMass
    apply div_nonneg _ h.le
    split <;> simp [U_nonneg]
  total := condition_total m P h

theorem condition_density (m : ℕ) (P : Finset V → Prop) (b : ℝ)
    (hb : 0 < b) (h : b ≤ event m P) :
    density (conditionMass m P) m b⁻¹ := by
  intro D
  unfold conditionMass
  have hpos : 0 < event m P := hb.trans_le h
  split
  · rw [div_eq_mul_inv,mul_comm]
    exact mul_le_mul_of_nonneg_right ((inv_le_inv₀ hpos hb).mpr h) (U_nonneg _ _)
  · simp
    exact mul_nonneg (inv_nonneg.mpr hb.le) (U_nonneg _ _)

theorem condition_off (m : ℕ) (P : Finset V → Prop) (D : Finset V)
    (h : ¬ P D) : conditionMass m P D = 0 := by simp [conditionMass,h]

theorem small_condition_bounds (d r : ℕ) (S : Finset V)
    (hn : 4 ≤ Fintype.card V) (hk : 1 ≤ S.card)
    (hbound : d+1+r ≤ Fintype.card V)
    (hmu : (S.card:ℝ)*(d+1:ℕ)/Fintype.card V ≤ 1/4)
    (hr1 : 1/8 ≤ (S.card:ℝ)*r/Fintype.card V)
    (hr2 : (S.card:ℝ)*r/Fintype.card V ≤ 1/4) :
    density (conditionMass d (fun D => (D∩S).card=0)) d (4/3) ∧
    density (conditionMass (d+1) (fun D => (D∩S).card=1)) (d+1) (((d+1:ℕ):ℝ)/Fintype.card V)⁻¹ ∧
    density (conditionMass (d+r) (fun D => (D∩S).card=0)) (d+r) 2 ∧
    density (conditionMass (d+1+r) (fun D => (D∩S).card=1)) (d+1+r) 24 := by
  have hD := source_zero_event d (by omega) S
  have hY := source_zero_event (d+r) (by omega) S
  have hX := small_X_probability (d+1) (by omega) S hn hk hmu
  have hn' : 0 < (Fintype.card V:ℝ) := by positivity
  have hkn : 0 ≤ (S.card:ℝ)/Fintype.card V := by positivity
  have hdm : (S.card:ℝ)*d/Fintype.card V ≤ (S.card:ℝ)*(d+1:ℕ)/Fintype.card V := by
    apply div_le_div_of_nonneg_right _ hn'.le
    push_cast
    nlinarith [show 0 ≤ (S.card:ℝ) by positivity]
  have hrY : (S.card:ℝ)*(d+r:ℕ)/Fintype.card V ≤ 1/2 := by
    push_cast
    rw [mul_add,add_div]
    linarith
  have hrZ : (S.card:ℝ)*(d+1+r:ℕ)/Fintype.card V ≤ 1/2 := by
    push_cast at hmu ⊢
    rw [mul_add,add_div]
    linarith
  have hrZ' : 1/8 ≤ (S.card:ℝ)*(d+1+r:ℕ)/Fintype.card V := by
    push_cast
    rw [mul_add,add_div]
    have hh : 0 ≤ (S.card:ℝ)*(d+1)/Fintype.card V := by positivity
    linarith
  have hZ := small_Z_probability (d+1+r) hbound S hn hrZ' hrZ
  refine ⟨?_,?_,?_,?_⟩
  · have hh : (3/4:ℝ) ≤ event d (fun D => (D∩S).card=0) := by linarith
    convert condition_density d _ (3/4) (by norm_num) hh using 1 <;> norm_num
  · exact condition_density _ _ _ (by positivity) hX
  · have hh : (1/2:ℝ) ≤ event (d+r) (fun D => (D∩S).card=0) := by linarith
    convert condition_density (d+r) _ (1/2) (by norm_num) hh using 1 <;> norm_num
  · convert condition_density (d+1+r) _ (1/24) (by norm_num) hZ using 1 <;> norm_num

theorem small_condition_disjoint (m m' : ℕ) (S D : Finset V) :
    conditionMass m (fun D => (D∩S).card=1) D = 0 ∨
      conditionMass m' (fun D => (D∩S).card=0) D = 0 := by
  by_cases h : (D∩S).card=1
  · right
    apply condition_off
    omega
  · left
    exact condition_off _ _ _ h

end Amer
#print axioms Amer.event_nonneg
#print axioms Amer.condition_total
#print axioms Amer.condition_density
#print axioms Amer.condition_off
#print axioms Amer.small_condition_bounds
#print axioms Amer.small_condition_disjoint
