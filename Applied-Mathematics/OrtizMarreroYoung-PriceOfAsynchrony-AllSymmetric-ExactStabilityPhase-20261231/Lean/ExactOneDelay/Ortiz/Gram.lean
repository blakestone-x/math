import Ortiz.Attainment
open scoped BigOperators
namespace Ortiz
variable {V : Type*} [AddCommGroup V] {β : Type*} [Fintype β]

theorem gram_sum (F : V →+ V →+ ℝ) (hpos : ∀ v,F v v ≥ 0) (v : β → V) :
    F (∑ i,v i) (∑ i,v i) ≤ (Fintype.card β:ℝ)*∑ i,F (v i) (v i) := by
  have hpos' : ∀ i j, 0 ≤ F (v i) (v i)+F (v j) (v j)-F (v i) (v j)-F (v j) (v i) := by
    intro i j
    have h := hpos (v i-v j)
    simp only [map_sub,AddMonoidHom.sub_apply] at h
    linarith
  have hsum : 0 ≤ ∑ i, ∑ j, (F (v i) (v i)+F (v j) (v j)-F (v i) (v j)-F (v j) (v i)) :=
    Finset.sum_nonneg (fun i hi=>Finset.sum_nonneg (fun j hj=>hpos' i j))
  simp only [Finset.sum_sub_distrib,Finset.sum_add_distrib,Finset.sum_const,Finset.card_univ,
    nsmul_eq_mul] at hsum
  rw [← Finset.mul_sum,Finset.sum_comm (s:=Finset.univ) (t:=Finset.univ) (f:=fun i j=>F (v j) (v i))] at hsum
  have he : ∑ i, ∑ j,F (v i) (v j)=F (∑ i,v i) (∑ i,v i) := by
    simp only [map_sum,AddMonoidHom.coe_finset_sum,Finset.sum_apply]; exact Finset.sum_comm
  rw [he] at hsum
  nlinarith
end Ortiz

#print axioms Ortiz.gram_sum
