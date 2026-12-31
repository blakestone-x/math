import LabelCert
open Polynomial
open scoped BigOperators
namespace CircuitCertificate
variable {p d:ℕ} [Fact p.Prime]
noncomputable def rowPoly (v:Fin d→ZMod p) : (ZMod p)[X] :=
  ∑ i:Fin d,monomial i (v i)

theorem rowPoly_coeff (v:Fin d→ZMod p) (j:Fin d) :
    (rowPoly v).coeff j=v j := by
  classical
  rw [rowPoly,finset_sum_coeff,Finset.sum_eq_single j]
  · simp
  · intro i hi hij
    simp [coeff_monomial,show (i:ℕ)≠j from fun h=>hij (Fin.ext h)]
  · simp
#print axioms rowPoly_coeff

theorem rowPoly_natDegree_lt (v:Fin d→ZMod p) (hd:0<d) :
    (rowPoly v).natDegree<d := by
  rw [rowPoly]
  have h : (∑ i:Fin d,monomial (i:ℕ) (v i)).natDegree≤d-1 := by
    apply natDegree_sum_le_of_forall_le
    intro i hi
    exact (natDegree_monomial_le (v i)).trans (by omega)
  omega
#print axioms rowPoly_natDegree_lt
end CircuitCertificate
