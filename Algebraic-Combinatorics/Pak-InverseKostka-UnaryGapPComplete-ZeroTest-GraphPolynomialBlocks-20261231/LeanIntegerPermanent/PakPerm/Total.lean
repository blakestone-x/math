import PakPerm.InverseKostka
namespace PakPerm
open MvPolynomial
variable {I : Type*} [Fintype I] [DecidableEq I]

noncomputable def jt {n : ℕ} (lam : Fin n → ℤ) : Matrix (Fin n) (Fin n) (MvPolynomial ℤ ℤ) :=
  fun i j => X (lam i - (i.val+1:ℤ) + (j.val+1:ℤ))

theorem fixed_zero_partition :
    coeff ((↑([5,1]:List ℤ) : Multiset ℤ).toFinsupp) (jt (fun _ : Fin 2 => (3:ℤ))).det = 0 := by
  classical
  rw [Matrix.det_fin_two]
  have h : (↑([5,1]:List ℤ) : Multiset ℤ).toFinsupp = Finsupp.single 5 1 + Finsupp.single 1 1 := by
    change Multiset.toFinsupp (({5}:Multiset ℤ)+{1}) = _
    rw [Multiset.toFinsupp_add,Multiset.toFinsupp_singleton,Multiset.toFinsupp_singleton]
  rw [h]
  change coeff _ ((X (3:ℤ) * X 3 - X 4 * X 2 : MvPolynomial ℤ ℤ))=0
  simp only [X,monomial_mul,one_mul,coeff_sub,coeff_monomial]
  have hn₁ : Finsupp.single (3:ℤ) 1 + Finsupp.single 3 1 ≠
      Finsupp.single 5 1 + Finsupp.single 1 1 := by
    intro he
    have hh := congrArg (fun f : ℤ→₀ ℕ => f 5) he
    norm_num [Finsupp.add_apply,Finsupp.single_apply] at hh
  have hn₂ : Finsupp.single (4:ℤ) 1 + Finsupp.single 2 1 ≠
      Finsupp.single 5 1 + Finsupp.single 1 1 := by
    intro he
    have hh := congrArg (fun f : ℤ→₀ ℕ => f 5) he
    norm_num [Finsupp.add_apply,Finsupp.single_apply] at hh
  simp only [if_neg hn₁,if_neg hn₂,sub_self]

theorem all_signed_unit_inverse_kostka (D : I→I→ℤ)
    (hD : ∀ i j,D i j ∈ ({-1,0,1}:Finset ℤ)) :
    ∃ (n : ℕ) (lam : Fin n → ℤ) (mu : List ℤ),
      (∀ i,0<lam i) ∧ Antitone lam ∧ mu.Pairwise (· ≥ ·) ∧
      (∀ x ∈ mu,0<x) ∧ mu.length=n ∧ mu.sum=∑ i,lam i ∧
      (∃ ε:ℤ,(ε=1∨ε=-1) ∧ coeff ((↑mu:Multiset ℤ).toFinsupp) (jt lam).det = ε*permanent D) := by
  classical
  by_cases hdeg : ∀ i,0<degree D i
  · exact ⟨_,_,_,by
      have h := signed_unit_inverse_kostka D hD hdeg
      dsimp only at h
      exact ⟨h.1,h.2.1,h.2.2.1,h.2.2.2.1,h.2.2.2.2.1,h.2.2.2.2.2.1,h.2.2.2.2.2.2.2⟩⟩
  · push Not at hdeg
    obtain ⟨i,hi⟩ := hdeg
    have hz := zero_row_permanent D i (Nat.eq_zero_of_le_zero hi)
    refine ⟨2,fun _ => 3,[5,1],by simp, by intro i j _; rfl, by simp,
      ?_, by simp, by norm_num [Fin.sum_univ_two], 1,Or.inl rfl,?_⟩
    · intro x hx
      simp at hx
      rcases hx with rfl|rfl <;> norm_num
    · rw [fixed_zero_partition,hz,mul_zero]
end PakPerm

#print axioms PakPerm.jt
#print axioms PakPerm.fixed_zero_partition
#print axioms PakPerm.all_signed_unit_inverse_kostka
