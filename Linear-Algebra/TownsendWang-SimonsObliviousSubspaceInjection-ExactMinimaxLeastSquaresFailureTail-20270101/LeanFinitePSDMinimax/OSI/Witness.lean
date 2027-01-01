import OSI.Budget
import Mathlib.Data.Matrix.Basic
import Mathlib.Data.Fintype.Option
open scoped BigOperators Matrix
namespace OSI
abbrev Idx (d : ℕ) := Option (Fin d)

noncomputable def amp {d : ℕ} (x y : ℝ) (j : Fin d) (sign : Bool) (i : Idx d) : ℝ :=
  match i with
  | none => if sign then Real.sqrt y else -Real.sqrt y
  | some k => if k=j then Real.sqrt x else 0
noncomputable def activeGram {d : ℕ} (α x y : ℝ) (j : Fin d) (sign : Bool) :
    Matrix (Idx d) (Idx d) ℝ :=
  fun i k => (if i=k then α else 0) + amp x y j sign i*amp x y j sign k

noncomputable def fillGram {d : ℕ} (α cA cR : ℝ) : Matrix (Idx d) (Idx d) ℝ :=
  fun i k => if i=k then α+(if i.isSome then cA else cR) else 0

noncomputable def avgActive {d : ℕ} (α x y : ℝ) : Matrix (Idx d) (Idx d) ℝ :=
  fun i k => (∑ j : Fin d, (activeGram α x y j true i k+activeGram α x y j false i k))/(2*(d:ℝ))

theorem avgActive_formula {d : ℕ} (hd : 0<d) {α x y : ℝ} (hx : 0 ≤ x) (hy : 0 ≤ y)
    (i k : Idx d) :
    avgActive α x y i k = if i=k then α+(if i.isSome then x/(d:ℝ) else y) else 0 := by
  have hD : (d:ℝ) ≠ 0 := by exact_mod_cast hd.ne'
  have hsx := Real.sq_sqrt hx
  have hsy := Real.sq_sqrt hy
  cases i with
  | none =>
    cases k with
    | none =>
      simp [avgActive,activeGram,amp,←sq,hsy]
      field_simp
      ring
    | some k =>
      simp [avgActive,activeGram,amp]
      left
      apply Finset.sum_eq_zero
      intro j _
      split <;> simp_all
  | some i =>
    cases k with
    | none =>
      simp [avgActive,activeGram,amp]
    | some k =>
      by_cases h : i=k
      · subst k
        simp only [avgActive,activeGram,amp,if_true,Option.isSome_some]
        have E : (∑ j : Fin d, (α+(if i=j then Real.sqrt x else 0)*(if i=j then Real.sqrt x else 0)+
               (α+(if i=j then Real.sqrt x else 0)*(if i=j then Real.sqrt x else 0)))) =
               (d:ℝ)*(2*α)+2*x := by
          calc
            _ = ∑ j : Fin d, (2*α+(if i=j then 2*x else 0)) := by
              apply Finset.sum_congr rfl
              intro j _
              split <;> simp_all [←sq] <;> ring
            _ = _ := by simp [Finset.sum_add_distrib]
        rw [E]
        field_simp
      · simp only [avgActive,activeGram,amp,Option.some.injEq,if_neg h,zero_add]
        apply (div_eq_zero_iff).2
        left
        apply Finset.sum_eq_zero
        intro j _
        by_cases hi : i=j
        · have hk : k ≠ j := by aesop
          simp [hi,hk]
        · simp [hi]

theorem active_quadratic {d : ℕ} (α x y : ℝ) (j : Fin d) (sign : Bool) (v : Idx d→ℝ) :
    (∑ i, ∑ k, v i*activeGram α x y j sign i k*v k) =
      α*(∑ i,v i^2)+(∑ i,v i*amp x y j sign i)^2 := by
  classical
  unfold activeGram
  calc
    _ = ∑ i, ((α*v i^2)+ (v i*amp x y j sign i)*(∑ k, v k*amp x y j sign k)) := by
      apply Finset.sum_congr rfl
      intro i _
      calc
        _ = ∑ k, ((if i=k then α*v i*v k else 0)+(v i*amp x y j sign i)*(v k*amp x y j sign k)) := by
          apply Finset.sum_congr rfl
          intro k _
          split <;> ring
        _ = _ := by rw [Finset.sum_add_distrib,Finset.mul_sum]; simp; ring
    _ = _ := by rw [Finset.sum_add_distrib,←Finset.mul_sum,←Finset.sum_mul]; ring

theorem fill_quadratic {d : ℕ} (α cA cR : ℝ) (v : Idx d→ℝ) :
    (∑ i, ∑ k, v i*fillGram α cA cR i k*v k) =
      ∑ i, (α+(if i.isSome then cA else cR))*v i^2 := by
  classical
  apply Finset.sum_congr rfl
  intro i _
  unfold fillGram
  calc
    _ = ∑ k, if i=k then (α+(if i.isSome then cA else cR))*v i^2 else 0 := by
      apply Finset.sum_congr rfl
      intro k _
      by_cases h : i=k <;> simp [h] ; ring
    _ = _ := by simp

theorem active_lower {d : ℕ} (α x y : ℝ) (j : Fin d) (sign : Bool) (v : Idx d→ℝ) :
    α*(∑ i,v i^2) ≤ ∑ i, ∑ k, v i*activeGram α x y j sign i k*v k := by
  rw [active_quadratic]
  exact le_add_of_nonneg_right (sq_nonneg _)
theorem fill_lower {d : ℕ} (α : ℝ) {cA cR : ℝ} (ha : 0 ≤ cA) (hr : 0 ≤ cR) (v : Idx d→ℝ) :
    α*(∑ i,v i^2) ≤ ∑ i, ∑ k, v i*fillGram α cA cR i k*v k := by
  rw [fill_quadratic,Finset.mul_sum]
  apply Finset.sum_le_sum
  intro i _
  have hc : 0 ≤ (if i.isSome then cA else cR) := by split <;> assumption
  exact mul_le_mul_of_nonneg_right (le_add_of_nonneg_right hc) (sq_nonneg _)

end OSI

#print axioms OSI.avgActive_formula
#print axioms OSI.active_quadratic
#print axioms OSI.fill_quadratic
#print axioms OSI.active_lower
#print axioms OSI.fill_lower
