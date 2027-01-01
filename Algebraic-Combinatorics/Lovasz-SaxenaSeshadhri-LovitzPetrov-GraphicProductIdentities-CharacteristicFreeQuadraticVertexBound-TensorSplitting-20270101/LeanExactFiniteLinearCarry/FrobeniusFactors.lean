import VectorDigits




namespace GraphicCarry
open MvPolynomial
variable {V E : Type*} [Fintype E]
variable {p:ℕ} [Fact p.Prime]
noncomputable def edgeProduct (ends:E→V×V) (m:E→ℕ) : MvPolynomial V (ZMod p) :=
  ∏ e, (X (ends e).1-X (ends e).2)^m e
noncomputable def digitProduct (ends:E→V×V) (A:List (E→ℕ)) (p:ℕ) [Fact p.Prime] :
    MvPolynomial V (ZMod p) :=
  ∏ l∈Finset.range A.length, ∏ e, (X (ends e).1^(p^l)-X (ends e).2^(p^l))^(A[l]?.getD (fun _=>0) e)
theorem edge_frobenius (u v:V) (l:ℕ) :
    ((X u: MvPolynomial V (ZMod p))-X v)^(p^l)=X u^(p^l)-X v^(p^l) := by
  exact sub_pow_char_pow _ _ _
theorem edgeProduct_digits (ends:E→V×V) (A:List (E→ℕ)) :
    edgeProduct (p:=p) ends (fun e=>∑ l∈Finset.range A.length, p^l*(A[l]?.getD (fun _=>0) e)) =
      digitProduct ends A p := by
  classical
  unfold edgeProduct digitProduct
  simp_rw [←Finset.prod_pow_eq_pow_sum,Finset.prod_comm (s:=Finset.univ),pow_mul,edge_frobenius]
end GraphicCarry

#print axioms GraphicCarry.edgeProduct
#print axioms GraphicCarry.digitProduct
#print axioms GraphicCarry.edge_frobenius
#print axioms GraphicCarry.edgeProduct_digits
