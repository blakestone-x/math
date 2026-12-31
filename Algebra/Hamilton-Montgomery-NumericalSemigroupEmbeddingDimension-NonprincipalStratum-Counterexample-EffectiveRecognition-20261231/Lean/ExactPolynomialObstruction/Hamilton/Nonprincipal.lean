import Hamilton.Stratum
import Mathlib.FieldTheory.IsAlgClosed.Basic
import Mathlib.Algebra.Polynomial.Roots
namespace Hamilton
open Polynomial
variable {K : Type*} [Field K] [IsAlgClosed K]

noncomputable def eval2 (P : Polynomial (Polynomial K)) (x y : K) : K :=
    (P.map (evalRingHom x)).eval y

theorem origin_not_principal (P : Polynomial (Polynomial K)) :
    ¬ (∀ x y : K, eval2 P x y=0 ↔ x=0 ∧ y=0) := by
  intro h
  have hcoeff : ∀ n>0,P.coeff n=0 := by
    intro n hn
    apply eq_zero_of_infinite_isRoot
    have Hinf : ({0}:Set K)ᶜ.Infinite := (Set.finite_singleton 0).infinite_compl
    apply Hinf.mono
    intro x hx
    have hxn : x≠0 := by simpa using hx
    let Q := P.map (evalRingHom x)
    have hdeg : Q.degree=0 := by
      by_contra hd
      obtain ⟨y,hy⟩ := IsAlgClosed.exists_root Q hd
      exact hxn ((h x y).1 hy).1
    have H : Q.coeff n=0 := coeff_eq_zero_of_degree_lt (by rw [hdeg]; exact_mod_cast hn)
    rw [coeff_map] at H
    exact H
  have hP : P=C (P.coeff 0) := by
    ext n
    by_cases hn : n=0
    · simp [hn]
    · rw [hcoeff n (Nat.pos_of_ne_zero hn),coeff_C,if_neg hn]
  have he0 := (h 0 0).2 ⟨rfl,rfl⟩
  have he1 : eval2 P 0 1=0 := by
    unfold eval2 at he0 ⊢
    rw [hP,map_C,eval_C] at he0 ⊢
    exact he0
  exact one_ne_zero ((h 0 1).1 he1).2

end Hamilton

#print axioms Hamilton.origin_not_principal
