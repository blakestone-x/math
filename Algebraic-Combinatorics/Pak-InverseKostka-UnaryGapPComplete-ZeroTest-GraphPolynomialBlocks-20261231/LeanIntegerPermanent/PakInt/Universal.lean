import PakInt.Binary
namespace PakInt
open PakPerm
universe u

theorem permanent_reindex {I J : Type*} [Fintype I] [DecidableEq I] [Fintype J] [DecidableEq J]
    (e : I ≃ J) (A : I→I→ℤ) :
    permanent (fun a b : J => A (e.symm a) (e.symm b)) = permanent A := by
  classical
  unfold permanent
  rw [← e.permCongr.sum_comp]
  apply Finset.sum_congr rfl
  intro σ _
  rw [← e.prod_comp]
  apply Finset.prod_congr rfl
  intro i _
  simp [Equiv.permCongr_apply]

theorem nonunit_abs {w : ℤ} (h : w∉({-1,0,1}:Finset ℤ)) : 2≤w.natAbs := by
  by_contra! hn
  apply h
  simp only [Finset.mem_insert,Finset.mem_singleton]
  omega

/-- Reduction by two inserted vertices per lost binary digit, preserving the exact
signed cycle-cover sum. The dimension bound depends logarithmically on entry magnitudes. -/
theorem reduce_aux (k : ℕ) :
    ∀ (I : Type u) [Fintype I] [DecidableEq I] (A : I→I→ℤ),
    complexity A ≤ k →
    ∃ (N : ℕ) (D : Fin N→Fin N→ℤ), N≤Fintype.card I+2*k ∧
      (∀ i j,D i j∈({-1,0,1}:Finset ℤ)) ∧ permanent D=permanent A := by
  induction k using Nat.strong_induction_on with
  | h k ih =>
    intro I _ _ A hk
    classical
    by_cases hA : ∀ i j,A i j∈({-1,0,1}:Finset ℤ)
    · let e := Fintype.equivFin I
      exact ⟨Fintype.card I,fun a b => A (e.symm a) (e.symm b),by omega,
        fun a b => hA _ _,permanent_reindex e A⟩
    · push Not at hA
      obtain ⟨i,j,hij⟩ := hA
      have habs := nonunit_abs hij
      let B := splitEntry A i j
      have hcost : complexity B+1 = complexity A := splitEntry_cost A i j habs
      have hlt : complexity B<k := by omega
      obtain ⟨N,D,hN,hD,he⟩ := ih (complexity B) hlt (Option (Option I)) B (le_refl _)
      refine ⟨N,D,?_,hD,he.trans (splitEntry_permanent A i j)⟩
      rw [Fintype.card_option,Fintype.card_option] at hN
      omega

theorem integer_permanent_signed_unit {I : Type u} [Fintype I] [DecidableEq I] (A : I→I→ℤ) :
    ∃ (N : ℕ) (D : Fin N→Fin N→ℤ),
      N ≤ Fintype.card I+2*complexity A ∧
      (∀ i j,D i j∈({-1,0,1}:Finset ℤ)) ∧ permanent D = permanent A :=
  reduce_aux (complexity A) I A (le_refl _)

/-- Full finite coefficient reduction for arbitrary integer matrices, without a
complexity-class assertion. -/
theorem integer_permanent_inverse_kostka {I : Type u} [Fintype I] [DecidableEq I] (A : I→I→ℤ) :
    ∃ (n : ℕ) (lam : Fin n → ℤ) (mu : List ℤ),
      (∀ i,0<lam i) ∧ Antitone lam ∧ mu.Pairwise (· ≥ ·) ∧
      (∀ x ∈ mu,0<x) ∧ mu.length=n ∧ mu.sum=∑ i,lam i ∧
      (∃ ε:ℤ,(ε=1∨ε=-1) ∧ MvPolynomial.coeff ((↑mu:Multiset ℤ).toFinsupp) (jt lam).det =
        ε*permanent A) := by
  obtain ⟨N,D,_,hD,he⟩ := integer_permanent_signed_unit A
  obtain ⟨n,lam,mu,h₁,h₂,h₃,h₄,h₅,h₆,ε,hε,hcoeff⟩ := all_signed_unit_inverse_kostka D hD
  exact ⟨n,lam,mu,h₁,h₂,h₃,h₄,h₅,h₆,ε,hε,hcoeff.trans (congrArg (ε*·) he)⟩
end PakInt

#print axioms PakInt.permanent_reindex
#print axioms PakInt.nonunit_abs
#print axioms PakInt.reduce_aux
#print axioms PakInt.integer_permanent_signed_unit
#print axioms PakInt.integer_permanent_inverse_kostka
