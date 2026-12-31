import Ortiz.Complex
import Mathlib.Data.Matrix.Basic

open scoped BigOperators Matrix
namespace Ortiz
set_option linter.unnecessarySeqFocus false
variable {ι β : Type*} [Fintype ι] [DecidableEq ι] [Fintype β] [DecidableEq β]

noncomputable def rankOne (a b : ℝ) (u : ι → ℝ) : Matrix ι ι ℝ :=
  fun i j => (if i=j then a else 0)+(b-a)*u i*u j

noncomputable def blockPart (B : ι → β) (M : Matrix ι ι ℝ) : Matrix ι ι ℝ :=
  fun i j => if B i=B j then M i j else 0

noncomputable def companion (B : ι → β) (M : Matrix ι ι ℝ)
    (p : (ι → ℝ) × (ι → ℝ)) : (ι → ℝ) × (ι → ℝ) :=
  ((blockPart B M).mulVec p.1 + (M-blockPart B M).mulVec p.2, p.1)

omit [Fintype ι] in theorem rankOne_symm (a b : ℝ) (u : ι → ℝ) (i j : ι) :
    rankOne a b u i j=rankOne a b u j i := by
  unfold rankOne
  by_cases h : i=j
  · subst j; rfl
  · simp [h,Ne.symm h]; ring

theorem rankOne_action (a b : ℝ) (u v : ι → ℝ) (i : ι) :
    (rankOne a b u).mulVec v i =
      a*v i+(b-a)*u i*(∑ j, u j*v j) := by
  simp only [Matrix.mulVec, dotProduct, rankOne, add_mul, Finset.sum_add_distrib, mul_assoc,
    ← Finset.mul_sum]
  congr 1
  simp [ite_mul]

theorem rankOne_interval (a b : ℝ) (hab : a ≤ b) (u : ι → ℝ)
    (hu : ∑ i,u i^2=1) (v : ι → ℝ) :
    a*(∑ i,v i^2) ≤ ∑ i,v i*((rankOne a b u).mulVec v i) ∧
    ∑ i,v i*((rankOne a b u).mulVec v i) ≤ b*(∑ i,v i^2) := by
  have hq : ∑ i,v i*((rankOne a b u).mulVec v i) =
      a*(∑ i,v i^2)+(b-a)*(∑ i,u i*v i)^2 := by
    simp_rw [rankOne_action,mul_add]
    rw [Finset.sum_add_distrib]
    congr 1
    · rw [Finset.mul_sum]; apply Finset.sum_congr rfl
      intro i hi; ring
    · rw [pow_two,Finset.mul_sum,Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro i hi; ring
  have hc := Finset.sum_mul_sq_le_sq_mul_sq Finset.univ u v
  rw [hu,one_mul] at hc
  rw [hq]
  have hpos : 0≤b-a := sub_nonneg.mpr hab
  constructor
  · nlinarith [mul_nonneg hpos (sq_nonneg (∑ i,u i*v i))]
  · nlinarith [mul_le_mul_of_nonneg_left hc hpos]

theorem rankOne_eigen (a b : ℝ) (u : ι → ℝ) (hu : ∑ i,u i^2=1) :
    (rankOne a b u).mulVec u = fun i => b*u i := by
  funext i
  rw [rankOne_action]
  simp_rw [← pow_two]
  rw [hu]; ring

theorem blockRankOne_eigen (a b : ℝ) (B : ι → β) (u : ι → ℝ)
    (hblock : ∀ i, ∑ j, (if B i=B j then u j^2 else 0)=1/(Fintype.card β:ℝ)) :
    (blockPart B (rankOne a b u)).mulVec u =
      fun i => center a b (Fintype.card β) * u i := by
  funext i
  simp only [Matrix.mulVec, dotProduct, blockPart, rankOne, ite_mul, zero_mul, add_mul]
  have he (j : ι) : (if B i=B j then ((if i=j then a else 0)+(b-a)*u i*u j)*u j else 0) =
      (if i=j then a*u i else 0)+(b-a)*u i*(if B i=B j then u j^2 else 0) := by
    by_cases hij : i=j
    · subst j; simp; ring
    · by_cases hB : B i=B j <;> simp [hij,hB] <;> try ring
  have he' : (∑ j, (if B i=B j then ((if i=j then a else 0)+(b-a)*u i*u j)*u j else 0)) =
      center a b (Fintype.card β)*u i := by
    simp_rw [he]
    rw [Finset.sum_add_distrib,←Finset.mul_sum,hblock]
    simp [center]; ring
  simpa [add_mul] using he'

theorem companion_rankOne_root (a b : ℝ) (B : ι → β) (u : ι → ℝ)
    (hu : ∑ i,u i^2=1)
    (hblock : ∀ i, ∑ j, (if B i=B j then u j^2 else 0)=1/(Fintype.card β:ℝ))
    {z : ℝ} (hz : z^2=b+center a b (Fintype.card β)*(z-1)) :
    companion B (rankOne a b u) ((fun i=>z*u i),u) =
      ((fun i=>z*(z*u i)),fun i=>z*u i) := by
  have hb := blockRankOne_eigen a b B u hblock
  have hm := rankOne_eigen a b u hu
  unfold companion
  congr 1
  funext i
  simp only [Pi.add_apply,Matrix.sub_mulVec,Pi.sub_apply]
  have hscale : (blockPart B (rankOne a b u)).mulVec (fun i => z*u i) =
      fun i => z*((blockPart B (rankOne a b u)).mulVec u i) := by
    funext i
    simp only [Matrix.mulVec,dotProduct,Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro j hj; ring
  rw [hscale,hm,hb]
  linear_combination -u i*hz

end Ortiz

#print axioms Ortiz.rankOne_symm
#print axioms Ortiz.rankOne_action
#print axioms Ortiz.rankOne_interval
#print axioms Ortiz.rankOne_eigen
#print axioms Ortiz.blockRankOne_eigen
#print axioms Ortiz.companion_rankOne_root
