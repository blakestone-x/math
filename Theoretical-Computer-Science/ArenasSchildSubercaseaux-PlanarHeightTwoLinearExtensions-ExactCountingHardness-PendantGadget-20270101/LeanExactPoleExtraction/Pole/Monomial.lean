import Pole.Prefix
import Pole.Gadget
namespace Pole
noncomputable section
open Classical Finset MeasureTheory
variable {U : Type*} {n : ℕ}
theorem coveredPrefix_mono (S : Fin n→Finset U) (σ : Equiv.Perm (Fin n)) {k l : ℕ} (hkl : k≤l) :
    coveredPrefix S σ k⊆coveredPrefix S σ l:=cover_mono S (prefix_mono σ hkl)
theorem c_mono (S : Fin n→Finset U) (σ : Equiv.Perm (Fin n)) (J : Finset U) : Monotone (c S σ J) := by
  intro a b hab
  exact Finset.card_le_card (Finset.inter_subset_inter (coveredPrefix_mono S σ hab) (Finset.Subset.refl _))
theorem d_mono (S : Fin n→Finset U) (σ : Equiv.Perm (Fin n)) (J : Finset U) : Monotone (d S σ J) := by
  intro a b hab
  apply Finset.card_le_card
  intro x hx
  obtain ⟨h1,h2⟩ := Finset.mem_sdiff.mp hx
  exact Finset.mem_sdiff.mpr ⟨coveredPrefix_mono S σ hab h1,h2⟩
theorem c_zero (S : Fin n→Finset U) (σ : Equiv.Perm (Fin n)) (J : Finset U) : c S σ J 0=0 := by
  simp [c,coveredPrefix,cover,pref]
theorem d_zero (S : Fin n→Finset U) (σ : Equiv.Perm (Fin n)) (J : Finset U) : d S σ J 0=0 := by
  simp [d,coveredPrefix,cover,pref]
/-- Outermost-to-innermost integer exponents for the literal covered prefixes. -/
def increments (S : Fin n→Finset U) (σ : Equiv.Perm (Fin n)) (J : Finset U) (t : ℕ) : ℕ→List ℕ
  | 0=>[]
  | k+1=>(t*(c S σ J (k+1)-c S σ J k)+(d S σ J (k+1)-d S σ J k))::increments S σ J t k

theorem exponentSum_increments (S : Fin n→Finset U) (σ : Equiv.Perm (Fin n)) (J : Finset U) (t k : ℕ) :
    exponentSum (increments S σ J t k)=k+t*c S σ J k+d S σ J k := by
  induction k with
  | zero=>simp [increments,exponentSum,c_zero,d_zero]
  | succ k ih=>
    rw [increments,exponentSum,ih]
    rw [Nat.mul_sub]
    have hc : t*c S σ J k≤t*c S σ J (k+1) := Nat.mul_le_mul_left _ (c_mono S σ J (Nat.le_succ k))
    have hd := d_mono S σ J (Nat.le_succ k)
    simp only [Nat.succ_eq_add_one] at *
    omega

theorem cumulativeDen_increments (S : Fin n→Finset U) (σ : Equiv.Perm (Fin n)) (J : Finset U) (t k : ℕ) :
    cumulativeDen (increments S σ J t k)=∏ i∈Finset.Icc 1 k, (i+t*c S σ J i+d S σ J i:ℕ) := by
  induction k with
  | zero=>simp [increments,cumulativeDen]
  | succ k ih=>
    rw [increments,cumulativeDen,ih,←Finset.Ico_add_one_right_eq_Icc]
    have hh := exponentSum_increments S σ J t (k+1)
    rw [increments,exponentSum] at hh
    rw [hh]
    have hprod : (∏ i∈Finset.Icc 1 (k+1),(i+t*c S σ J i+d S σ J i:ℕ))=
      (∏ i∈Finset.Icc 1 k,(i+t*c S σ J i+d S σ J i:ℕ))*(k+1+t*c S σ J (k+1)+d S σ J (k+1):ℕ) := by
      rw [←Finset.Ico_add_one_right_eq_Icc,←Finset.Ico_add_one_right_eq_Icc,Finset.prod_Ico_succ_top (by omega)]
    rw [Finset.Ico_add_one_right_eq_Icc,hprod,Nat.cast_mul]
    ring
/-- Equation (7) for every natural t: actual ordered-simplex iterated integral. -/
theorem prefix_monomial_integral (S : Fin n→Finset U) (σ : Equiv.Perm (Fin n)) (J : Finset U) (t : ℕ) :
    simplexIntegral (increments S σ J t n) 1=∏ i∈Finset.Icc 1 n,((i+t*c S σ J i+d S σ J i:ℕ):ℝ)⁻¹ := by
  rw [simplex_integral,one_pow,cumulativeDen_increments,one_div,Nat.cast_prod,←Finset.prod_inv_distrib]
end
end Pole

#print axioms Pole.coveredPrefix_mono
#print axioms Pole.c_mono
#print axioms Pole.d_mono
#print axioms Pole.c_zero
#print axioms Pole.d_zero
#print axioms Pole.increments
#print axioms Pole.exponentSum_increments
#print axioms Pole.cumulativeDen_increments
#print axioms Pole.prefix_monomial_integral
