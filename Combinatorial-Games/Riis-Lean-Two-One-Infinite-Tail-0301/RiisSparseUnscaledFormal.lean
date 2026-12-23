import Mathlib
import RiisP16SparseFormal
import RiisLowCountMeansFormal
/-! Sparse powers under an unscaled maximum exponent. This arithmetic lemma
    is independent of border profiles and exposes exact cancellation guards. -/
noncomputable section
namespace RiisSparseUnscaled
open RiisLowCountMeans

def term (s : Option Nat) : Real := match s with | none=>0 | some a=>beta^a
def lift (M : Nat) (s : Option Nat) : Option Nat := s.map (fun x=>M-x)
def bounded (M : Nat) (s : Option Nat) : Prop := ∀ a,s=some a→a ≤ M
def strictBounded (M : Nat) (s : Option Nat) : Prop := ∀ a,s=some a→a < M

theorem beta_inv : beta⁻¹=RiisP16Sparse.q := by norm_num [beta,RiisP16Sparse.q]
theorem beta_pos : 0 < beta := by norm_num [beta]
theorem beta_ge_one : 1 ≤ beta := by norm_num [beta]

theorem term_lift (M : Nat) (s : Option Nat) (H : bounded M s) :
    term s=beta^M*RiisP16Sparse.powerTerm (lift M s) := by
  cases s with
  | none => simp [term,lift,RiisP16Sparse.powerTerm]
  | some a =>
    have Hle := H a rfl
    simp only [term,lift,Option.map,RiisP16Sparse.powerTerm]
    rw [←beta_inv,inv_pow,show beta^M=beta^a*beta^(M-a) by rw [←pow_add,Nat.add_sub_of_le Hle]]
    field_simp [(pow_pos beta_pos _).ne']

theorem lift_strict (M : Nat) (s : Option Nat) (H : strictBounded M s) :
    ∀ i,lift M s=some i→1 ≤ i := by
  intro i hi
  cases s with
  | none => simp [lift] at hi
  | some a =>
    have K:=H a rfl
    have E : M-a=i := by simpa [lift] using hi
    omega

theorem term_bounded (s : Option Nat) (M : Nat) (H : bounded M s) : term s ≤ beta^M := by
  cases s with
  | none => exact pow_nonneg beta_pos.le _
  | some a => exact pow_le_pow_right₀ beta_ge_one (H a rfl)

theorem maximum_gap (P A B : Option Nat) (M : Nat)
    (hP : bounded M P) (hA : strictBounded M A) (hB : strictBounded M B) :
    RiisP16Sparse.c*beta^M < |beta^M+term P-term A-term B| := by
  have hA' : bounded M A := fun a ha=>(hA a ha).le
  have hB' : bounded M B := fun a ha=>(hB a ha).le
  rw [term_lift M P hP,term_lift M A hA',term_lift M B hB']
  have E : beta^M+beta^M*RiisP16Sparse.powerTerm (lift M P)-
      beta^M*RiisP16Sparse.powerTerm (lift M A)-beta^M*RiisP16Sparse.powerTerm (lift M B) =
      beta^M*(1+RiisP16Sparse.powerTerm (lift M P)-RiisP16Sparse.powerTerm (lift M A)-RiisP16Sparse.powerTerm (lift M B)) := by ring
  rw [E,abs_mul,abs_of_pos (pow_pos beta_pos _),mul_comm RiisP16Sparse.c]
  exact mul_lt_mul_of_pos_left (RiisP16Sparse.normalized_sparse_gap _ _ _ (lift_strict M A hA) (lift_strict M B hB)) (pow_pos beta_pos _)

end RiisSparseUnscaled
#print axioms RiisSparseUnscaled.maximum_gap

