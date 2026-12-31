import Amer.Law

namespace Amer
open scoped BigOperators
set_option linter.unusedSectionVars false
variable {V : Type*} [Fintype V] [DecidableEq V]

noncomputable def U (m : ℕ) (D : Finset V) : ℝ :=
  if D.card=m then (Nat.choose (Fintype.card V) m : ℝ)⁻¹ else 0

theorem U_nonneg (m : ℕ) (D : Finset V) : 0 ≤ U m D := by
  unfold U; split <;> positivity

theorem U_off (m : ℕ) (D : Finset V) (h : D.card ≠ m) : U m D = 0 := by simp [U,h]

theorem U_total (m : ℕ) (hm : m ≤ Fintype.card V) : ∑ D : Finset V,U m D = 1 := by
  classical
  have he : (Finset.univ.filter (fun D : Finset V => D.card = m)) =
      (Finset.univ : Finset V).powersetCard m := by ext D; simp
  rw [show (∑ D : Finset V,U m D) = ∑ D ∈ (Finset.univ.filter (fun D : Finset V => D.card=m)),
      (Nat.choose (Fintype.card V) m : ℝ)⁻¹ by simp only [U,Finset.sum_filter]]
  rw [he]
  simp only [Finset.sum_const, nsmul_eq_mul,Finset.card_powersetCard,Finset.card_univ]
  exact mul_inv_cancel₀ (by exact_mod_cast (Nat.choose_pos hm).ne')

def wz (H : Finset ℕ) (eta : ℝ) : ℝ := 1 - 100*eta*H.card

def countWeight (H : Finset ℕ) (z : ℕ) (eta : ℝ) (m : ℕ) : ℝ :=
  if m=z then wz H eta else if m ∈ H then 100*eta else 0

noncomputable def hardMass (H : Finset ℕ) (z : ℕ) (eta : ℝ) (D : Finset V) : ℝ :=
  countWeight H z eta D.card * U D.card D

theorem hard_eq_sum (H : Finset ℕ) (z : ℕ) (eta : ℝ) (D : Finset V) :
    hardMass H z eta D = ∑ m ∈ insert z H,countWeight H z eta m * U m D := by
  classical
  by_cases h : D.card ∈ insert z H
  · rw [Finset.sum_eq_single D.card]
    · rfl
    · intro m _ hm
      rw [U_off m D (Ne.symm hm),mul_zero]
    · exact fun hn => (hn h).elim
  · have hh : D.card ≠ z ∧ D.card ∉ H := by simpa using h
    rw [hardMass,countWeight,if_neg hh.1,if_neg hh.2,zero_mul]
    symm
    apply Finset.sum_eq_zero
    intro m hm
    have h' : D.card ≠ m := fun he => h (he ▸ hm)
    simp [U_off m D h']

theorem weight_total (H : Finset ℕ) (z : ℕ) (eta : ℝ) (hz : z ∉ H) :
    ∑ m ∈ insert z H,countWeight H z eta m = 1 := by
  rw [Finset.sum_insert hz]
  have he : ∑ m ∈ H,countWeight H z eta m = ∑ m ∈ H,(100*eta) := by
    apply Finset.sum_congr rfl
    intro m hm
    have hn : m ≠ z := fun eq => hz (eq ▸ hm)
    simp [countWeight,hn,hm]
  rw [he]
  simp [countWeight,wz]
  ring

noncomputable def hardLaw (H : Finset ℕ) (z : ℕ) (eta : ℝ)
    (hz : z ∉ H) (hbound : ∀ m ∈ insert z H,m ≤ Fintype.card V)
    (he : 0 ≤ eta) (hw : 0 ≤ wz H eta) : Law (Finset V) where
  mass := hardMass H z eta
  nonneg D := mul_nonneg (by unfold countWeight; split <;> first | exact hw | split <;> positivity) (U_nonneg _ _)
  total := by
    simp_rw [hard_eq_sum H z eta]
    rw [Finset.sum_comm]
    simp_rw [← Finset.mul_sum]
    have h' : ∑ m ∈ insert z H,countWeight H z eta m * (∑ D : Finset V,U m D) =
        ∑ m ∈ insert z H,countWeight H z eta m := by
      apply Finset.sum_congr rfl
      intro m hm
      rw [U_total m (hbound m hm),mul_one]
    rw [h',weight_total H z eta hz]

theorem hard_at_z (H : Finset ℕ) (z : ℕ) (eta : ℝ) (D : Finset V) (h : D.card=z) :
    hardMass H z eta D = wz H eta * U z D := by simp [hardMass,h,countWeight]

theorem hard_at_H (H : Finset ℕ) (z : ℕ) (eta : ℝ) (D : Finset V)
    (hm : D.card ∈ H) (hz : z ∉ H) :
    hardMass H z eta D = 100*eta*U D.card D := by
  have hn : D.card ≠ z := fun he => hz (he ▸ hm)
  simp [hardMass,countWeight,hm,hn]

theorem hard_nonneg (H : Finset ℕ) (z : ℕ) (eta : ℝ) (D : Finset V)
    (he : 0 ≤ eta) (hw : 0 ≤ wz H eta) : 0 ≤ hardMass H z eta D := by
  apply mul_nonneg _ (U_nonneg _ _)
  unfold countWeight
  split
  · exact hw
  · split <;> positivity

def density (p : Finset V → ℝ) (m : ℕ) (c : ℝ) : Prop :=
  ∀ D,p D ≤ c*U m D

theorem density_off (p : Finset V → ℝ) (m : ℕ) (c : ℝ)
    (hp : ∀ D,0 ≤ p D) (hd : density p m c) (D : Finset V) (h : D.card ≠ m) :
    p D = 0 := by
  have hh := hd D
  rw [U_off m D h,mul_zero] at hh
  exact le_antisymm hh (hp D)

theorem scaled_density (p : Finset V → ℝ) (m : ℕ) (c q b : ℝ)
    (hd : density p m c) (hq : 0 ≤ q) (hc : q*c ≤ b) (D : Finset V) :
    q*p D ≤ b*U m D := by
  calc
    q*p D ≤ q*(c*U m D) := mul_le_mul_of_nonneg_left (hd D) hq
    _ = (q*c)*U m D := by ring
    _ ≤ _ := mul_le_mul_of_nonneg_right hc (U_nonneg _ _)

end Amer
#print axioms Amer.U_nonneg
#print axioms Amer.U_off
#print axioms Amer.U_total
#print axioms Amer.hard_eq_sum
#print axioms Amer.weight_total
#print axioms Amer.hard_at_z
#print axioms Amer.hard_at_H
#print axioms Amer.hard_nonneg
#print axioms Amer.density_off
#print axioms Amer.scaled_density
