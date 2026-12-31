import Aff.AffineExtension
namespace Aff
open scoped BigOperators
open Equiv
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
set_option linter.unnecessarySimpa false
variable {I F K : Type*} [Fintype I] [DecidableEq I] [Field F] [Field K] [Algebra K F]

theorem power_span_detect (ℓ : F →ₗ[K] K) (E : Subfield F) (a : F) (p : ℕ)
    (hn : ∃ x ∈ powerSpan E a p, ℓ x ≠ 0) : ∃ m : Fin p, ∃ e : E, ℓ (a^m.val*e.val) ≠ 0 := by
  by_contra H
  push Not at H
  obtain ⟨x,hx,hne⟩ := hn
  apply hne
  have hh : ∀ e : E, ℓ (e.val*x) = 0 := by
    unfold powerSpan at hx
    clear hne
    induction hx using Submodule.span_induction with
    | mem y hy =>
      obtain ⟨m,rfl⟩ := hy
      intro e; simpa [mul_comm] using H m e
    | zero => simp
    | add y z hy hz ihy ihz => intro e; rw [mul_add,map_add,ihy,ihz,add_zero]
    | smul c y hy ih =>
      intro e
      change ℓ (e.val*(c.val*y)) = 0
      rw [← mul_assoc]
      exact ih (e*c)
  simpa using hh 1

def productSet (H : Set F) (D : Finset I) : Set F :=
  {x | ∃ h : I → F, (∀ i, h i ∈ H) ∧ x = ∏ i ∈ D, h i}

theorem coefficient_from_span (ℓ : F →ₗ[K] K) (E : Subfield F) (a : F) (p : ℕ) [CharP F p] (_hp : p.Prime)
    (hsize : p-1 ≤ Fintype.card I) (H : Set F)
    (hspan : ∀ D : Finset I, Dᶜ.card < p → ∀ e : E, e.val ∈ Submodule.span K (productSet H D))
    (hn : ∃ x ∈ powerSpan E a p, ℓ x ≠ 0) :
    ∃ D : Finset I, ∃ h : I → F, (∀ i, h i ∈ H) ∧ ℓ (diagCoefficient a h D) ≠ 0 := by
  classical
  obtain ⟨m,e,he⟩ := power_span_detect ℓ E a p hn
  have hm : m.val ≤ Fintype.card I := by have := m.isLt; omega
  obtain ⟨C,_,hC⟩ := Finset.exists_subset_card_eq (s := (Finset.univ : Finset I)) (by simpa using hm)
  let D := Cᶜ
  have hD : Dᶜ.card = m.val := by simp [D,hC]
  have hmf : (m.val.factorial : F) ≠ 0 := by
    have hfac : ∀ t : ℕ, t < p → (t.factorial : F) ≠ 0 := by
      intro t; induction t with
      | zero => simp
      | succ t ih =>
        intro ht
        rw [Nat.factorial_succ,Nat.cast_mul]
        apply mul_ne_zero _ (ih (by omega))
        rw [ne_eq,CharP.cast_eq_zero_iff F p]
        exact fun hd => (not_le_of_gt ht) (Nat.le_of_dvd (by omega) hd)
    exact hfac m.val m.isLt
  let c : E := m.val.factorial
  have hc : c.val ≠ 0 := by simpa [c] using hmf
  let L : F →ₗ[K] K := ℓ.comp (LinearMap.mulLeft K (a^m.val*c.val))
  have hL : L ((c⁻¹*e : E).val) ≠ 0 := by
    change ℓ ((a^m.val*c.val)*(c.val⁻¹*e.val)) ≠ 0
    rw [mul_assoc,←mul_assoc c.val,mul_inv_cancel₀ hc,one_mul]
    exact he
  by_contra Hnot
  push Not at Hnot
  have hker : Submodule.span K (productSet H D) ≤ L.ker := by
    rw [Submodule.span_le]
    rintro x ⟨h,hh,rfl⟩
    apply LinearMap.mem_ker.mpr
    have hh0 := Hnot D h hh
    simpa [L,diagCoefficient,hD,c,mul_assoc] using hh0
  exact hL (LinearMap.mem_ker.mp (hker (hspan D (hD ▸ m.isLt) (c⁻¹*e))))

theorem actual_support_bootstrap (ℓ : F →ₗ[K] K) (E : Subfield F) (a : F) (p : ℕ) [CharP F p] (_hp : p.Prime)
    (hsize : p-1 ≤ Fintype.card I) (H : Set F) (hzero : 0 ∈ H)
    (hspan : ∀ D : Finset I, Dᶜ.card < p → ∀ e : E, e.val ∈ Submodule.span K (productSet H D))
    (S : I × I → Set F) (hS : ∀ v, ∀ x ∈ H, a+x ∈ affineSpan K (S v))
    (hn : ∃ x ∈ powerSpan E a p, ℓ x ≠ 0) :
    ∃ A : I × I → F, (∀ j, A j ∈ S j) ∧ ℓ (permanent (fun i j => A (i,j))) ≠ 0 := by
  obtain ⟨D,h,hh,hcoeff⟩ := coefficient_from_span ℓ E a p _hp hsize H hspan hn
  obtain ⟨T,_,hT⟩ := projected_diagonal_nonzero ℓ a h D hcoeff
  by_contra Hnot
  push Not at Hnot
  have Hext := projected_permanent_extend ℓ S Hnot (fun v => a + diagZ h T v.1 v.2)
  apply hT
  apply Hext
  intro v
  apply hS
  unfold diagZ
  split <;> simp_all

end Aff

#print axioms Aff.power_span_detect
#print axioms Aff.productSet
#print axioms Aff.coefficient_from_span
#print axioms Aff.actual_support_bootstrap
