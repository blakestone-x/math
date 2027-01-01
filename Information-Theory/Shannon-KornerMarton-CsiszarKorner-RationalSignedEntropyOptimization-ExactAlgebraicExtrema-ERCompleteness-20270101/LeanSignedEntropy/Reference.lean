import Derivative
namespace SignedEntropy
open scoped BigOperators
variable {X J I L:Type*} [AddCommGroup X] [Module ℝ X]
variable [Fintype J] [Fintype I] [Fintype L]

noncomputable def reference (S:J→Finset I) (a:J→ℝ) (p:J→I→Aff X)
    (b:L→Aff X) (α:L→ℝ) (x x₀:X):ℝ :=
  (∑j,-a j*(∑i∈S j,value (p j i) x₀*Real.log (value (p j i) x)))+
    (∑l,value (b l) x₀*Real.log (α l))

theorem affine_difference (g:Aff X) (x y:X) :
    g.1 (x-y)=value g x-value g y := by unfold value; rw [map_sub]; ring

omit [Fintype I] in
theorem tangent_reference_difference (S:J→Finset I) (a:J→ℝ) (p:J→I→Aff X)
    (b:L→Aff X) (α:L→ℝ) (x x₀:X) :
    tangent S a p b α x (x-x₀)=supportObjective S a p b α x-reference S a p b α x x₀ := by
  unfold tangent supportObjective reference
  simp_rw [affine_difference,sub_mul,Finset.sum_sub_distrib,mul_sub,Finset.sum_sub_distrib]
  ring

omit [Fintype I] in
noncomputable def tangentLinear (S:J→Finset I) (a:J→ℝ) (p:J→I→Aff X)
    (b:L→Aff X) (α:L→ℝ) (x:X) : X→ₗ[ℝ]ℝ where
  toFun v:=tangent S a p b α x v
  map_add' v w:=by
    unfold tangent
    simp_rw [map_add,add_mul,Finset.sum_add_distrib,mul_add,Finset.sum_add_distrib]
    ring
  map_smul' r v:=by
    have ht (j:J) (i:I):
        (p j i).1 (r•v)*Real.log (value (p j i) x)=r*((p j i).1 v*Real.log (value (p j i) x)) := by
      rw [map_smul,smul_eq_mul]
      ring
    have HJ (j:J):
        -a j*(∑i∈S j,(p j i).1 (r•v)*Real.log (value (p j i) x))=
          r*(-a j*(∑i∈S j,(p j i).1 v*Real.log (value (p j i) x))) := by
      simp_rw [ht,←Finset.mul_sum]
      ring
    have HL (l:L):
        (b l).1 (r•v)*Real.log (α l)=r*((b l).1 v*Real.log (α l)) := by
      rw [map_smul,smul_eq_mul]
      ring
    unfold tangent
    simp_rw [HJ,HL,←Finset.mul_sum,smul_eq_mul,RingHom.id_apply]
    ring

omit [Fintype I] in
theorem tangent_of_span_zero {κ:Type*} (S:J→Finset I) (a:J→ℝ) (p:J→I→Aff X)
    (b:L→Aff X) (α:L→ℝ) (x v:X) (basis:κ→X)
    (hv:v∈Submodule.span ℝ (Set.range basis))
    (hcrit:∀k,tangent S a p b α x (basis k)=0) :
    tangent S a p b α x v=0 := by
  let T:=tangentLinear S a p b α x
  have H:Submodule.span ℝ (Set.range basis)≤LinearMap.ker T := by
    rw [Submodule.span_le]
    rintro _ ⟨k,rfl⟩
    exact LinearMap.mem_ker.mpr (hcrit k)
  exact LinearMap.mem_ker.mp (H hv)

theorem critical_reference {κ:Type*} (S:J→Finset I) (a:J→ℝ) (p:J→I→Aff X)
    (b:L→Aff X) (α:L→ℝ) (x x₀:X) (basis:κ→X)
    (hzero:∀j i,i∉S j→value (p j i) x=0)
    (href:x-x₀∈Submodule.span ℝ (Set.range basis))
    (hcrit:∀k,tangent S a p b α x (basis k)=0) :
    objective a p b α x=reference S a p b α x x₀ := by
  rw [objective_eq_support S a p b α x hzero]
  have H:=tangent_of_span_zero S a p b α x (x-x₀) basis href hcrit
  rw [tangent_reference_difference] at H
  linarith

end SignedEntropy

#print axioms SignedEntropy.affine_difference
#print axioms SignedEntropy.tangent_reference_difference
#print axioms SignedEntropy.tangent_of_span_zero
#print axioms SignedEntropy.critical_reference
