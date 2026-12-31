import PowerLabels
open Polynomial
open scoped BigOperators
namespace CircuitCertificate
noncomputable section
variable {p:ℕ} [Fact p.Prime]
theorem linearIndependent_mk_of_left_inverse (P:(ZMod p)[X]) (hP:P.Monic)
    (m d:ℕ) (A:Fin m→(ZMod p)[X]) (L:Fin m→Fin d→ZMod p)
    (hdeg:∀ i,(A i).natDegree<P.natDegree)
    (hL:∀ i k,(∑ j,L i j*(A k).coeff j)=if i=k then 1 else 0) :
    LinearIndependent (ZMod p) (fun i=>AdjoinRoot.mk P (A i)) := by
  classical
  let f : Fin m→AdjoinRoot P→ₗ[ZMod p] ZMod p :=
    fun i=>∑ j:Fin d,(L i j) • ((Polynomial.lcoeff (ZMod p) j).comp (AdjoinRoot.modByMonicHom hP))
  have hf : ∀ i k,f i (AdjoinRoot.mk P (A k))=if i=k then 1 else 0 := by
    intro i k
    simp only [f,LinearMap.sum_apply,LinearMap.smul_apply,LinearMap.comp_apply,AdjoinRoot.modByMonicHom_mk,lcoeff_apply,smul_eq_mul]
    rw [(modByMonic_eq_self_iff hP).mpr (degree_lt_degree (hdeg k))]
    exact hL i k
  rw [Fintype.linearIndependent_iff]
  intro g hg i
  have H := congrArg (f i) hg
  simp only [map_sum,map_smul,hf,map_zero,smul_eq_mul] at H
  simpa [mul_ite] using H
#print axioms linearIndependent_mk_of_left_inverse

end
end CircuitCertificate
