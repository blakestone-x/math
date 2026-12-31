import QRAC.Cube
namespace QRAC
set_option linter.unusedSectionVars false
open Finset
variable {ι:Type*} [Fintype ι] [DecidableEq ι]

def parity (y:Word ι):ℝ := ∏ j,eps y j

theorem parity_flip (i:ι) (y:Word ι) : parity (flip i y)= -parity y := by
  unfold parity
  rw [←Finset.prod_erase_mul _ _ (Finset.mem_univ i),←Finset.prod_erase_mul _ _ (Finset.mem_univ i)]
  have hp : ∏ j∈(univ:Finset ι).erase i,eps (flip i y) j =
      ∏ j∈(univ:Finset ι).erase i,eps y j := by
    apply Finset.prod_congr rfl
    intro j hj
    exact eps_flip_other y i j (Finset.mem_erase.mp hj).1
  rw [hp,eps_flip_self,mul_neg]

/-- A retained word z on all coordinates except deleted index i. -/
def retained (i:ι) (z:({j:ι // j≠i}→Bool)) (y:Word ι):Prop :=
  ∀ j:{j:ι // j≠i}, y j.val=z j

theorem retained_flip (i:ι) (z:({j:ι // j≠i}→Bool)) (y:Word ι) :
    retained i z (flip i y) ↔ retained i z y := by
  unfold retained
  constructor
  · intro h j; have hh:=h j
    rw [flip,Function.update_of_ne j.property] at hh
    exact hh
  · intro h j; rw [flip,Function.update_of_ne j.property]; exact h j

/-- Exact coordinate of the unnormalized coherent omission vector. -/
noncomputable def omissionCoord (i:ι) (z:({j:ι // j≠i}→Bool)) (y:Word ι):ℝ :=
by
  classical
  exact if retained i z y then 1 else 0

theorem omission_parity_cancellation (i:ι) (z:({j:ι // j≠i}→Bool)) :
    ∑ y:Word ι,parity y*omissionCoord i z y=0 := by
  apply sum_flip_neg i
  intro y
  unfold omissionCoord
  rw [parity_flip,retained_flip]
  ring

/-- All basis coefficients of the coherent normalized omission sum are zero. -/
theorem source_omission_vector_zero (L:ℕ) (_hL:0<L) :
    ∀ i:Fin L,∀ z:({j:Fin L // j≠i}→Bool),
      ∑ y:Word (Fin L),parity y*((Real.sqrt L)⁻¹*omissionCoord i z y)=0 := by
  intro i z
  calc
    ∑ y:Word (Fin L),parity y*((Real.sqrt L)⁻¹*omissionCoord i z y) =
      ∑ y:Word (Fin L),(Real.sqrt L)⁻¹*(parity y*omissionCoord i z y) := by
      apply Finset.sum_congr rfl; intro y _; ring
    _ = 0 := by rw [←Finset.mul_sum,omission_parity_cancellation,mul_zero]

theorem retained_iff_eq (i:ι) (z:({j:ι // j≠i}→Bool)) (y:Word ι) :
    retained i z y ↔ z=(fun j=>y j.val) := by
  constructor
  · intro h; funext j; exact (h j).symm
  · rintro rfl; intro j; rfl

theorem omission_sq_sum (i:ι) (y:Word ι) :
    ∑ z:({j:ι // j≠i}→Bool), (omissionCoord i z y)^2=1 := by
  classical
  rw [Finset.sum_eq_single (fun j:{j:ι // j≠i}=>y j.val)]
  · simp [omissionCoord,retained_iff_eq]
  · intro z _ h; simp [omissionCoord,retained_iff_eq,h]
  · simp

theorem source_omission_unit (L:ℕ) (hL:0<L) (y:Word (Fin L)) :
    ∑ i:Fin L,∑ z:({j:Fin L // j≠i}→Bool),
      ((Real.sqrt L)⁻¹*omissionCoord i z y)^2=1 := by
  have hL':(0:ℝ)<L:=by exact_mod_cast hL
  have hs:=Real.sqrt_pos.2 hL'
  have hsq:=Real.sq_sqrt hL'.le
  simp only [mul_pow,←Finset.mul_sum,omission_sq_sum,mul_one,Finset.sum_const,Finset.card_univ,
    Fintype.card_fin,nsmul_eq_mul]
  field_simp
  linarith

end QRAC

#print axioms QRAC.parity_flip
#print axioms QRAC.retained_flip
#print axioms QRAC.omission_parity_cancellation
#print axioms QRAC.source_omission_vector_zero
#print axioms QRAC.retained_iff_eq
#print axioms QRAC.omission_sq_sum
#print axioms QRAC.source_omission_unit
