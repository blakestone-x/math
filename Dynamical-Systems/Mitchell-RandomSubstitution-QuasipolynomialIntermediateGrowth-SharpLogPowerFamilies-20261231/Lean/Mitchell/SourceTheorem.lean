import Mitchell.Leading
import Mathlib.Algebra.BigOperators.Intervals
namespace Mitchell
noncomputable section
open scoped BigOperators

theorem factorT_product (P : Params) (a : ℕ) (ha : 1≤a) :
    factorT P a = ∏ j ∈ Finset.Icc 2 a, P.t j := by
  induction a,ha using Nat.le_induction with
  | base => simp [factorT]
  | succ a ha ih =>
    rw [factorT_step P (a+1) (by omega),Nat.add_sub_cancel,ih,Finset.prod_Icc_succ_top (by omega),mul_comm]

theorem sourceCoefficient_pos (P : Params) : 0<sourceCoefficient P := by
  unfold sourceCoefficient
  have hT : (0:ℝ)<factorT P P.r := by exact_mod_cast factorT_pos P P.r
  have hs : (1:ℝ)<P.S.card := by exact_mod_cast (show 1<P.S.card by have := P.hs; omega)
  have hk : (1:ℝ)<P.k := by exact_mod_cast (show 1<P.k by have := P.hk; omega)
  have hsp := Real.log_pos hs
  have hkp := Real.log_pos hk
  have hrf : (0:ℝ)<P.r.factorial := by exact_mod_cast Nat.factorial_pos P.r
  positivity

theorem sourceCoefficient_exact (P : Params) :
    sourceCoefficient P =
      (Real.log P.S.card)*((∏ j ∈ Finset.Icc 2 P.r,P.t j : ℕ):ℝ)/
        ((P.r.factorial:ℝ)*(Real.log P.k)^P.r) := by
  unfold sourceCoefficient
  rw [factorT_product P P.r (by have := P.hr; omega)]
  ring

/-- Full source logarithmic-power asymptotic, represented as an exact
uniform error inequality for the actual bi-infinite language, with strictly
positive leading coefficient given by the source's product. -/
theorem mitchell_exact_quasipolynomial (P : Params) :
    0<sourceCoefficient P ∧
    sourceCoefficient P =
      (Real.log P.S.card)*((∏ j ∈ Finset.Icc 2 P.r,P.t j : ℕ):ℝ)/
        ((P.r.factorial:ℝ)*(Real.log P.k)^P.r) ∧
    ∃ D : ℝ, 0<D ∧ ∀ n : ℕ, P.k^P.r≤n →
      |Real.log (p P n)-sourceCoefficient P*(Real.log n)^P.r| ≤
        D*(Real.log n)^(P.r-1) :=
  ⟨sourceCoefficient_pos P,sourceCoefficient_exact P,exact_source_asymptotic_error P⟩

end
end Mitchell

#print axioms Mitchell.factorT_product
#print axioms Mitchell.sourceCoefficient_pos
#print axioms Mitchell.sourceCoefficient_exact
#print axioms Mitchell.mitchell_exact_quasipolynomial
