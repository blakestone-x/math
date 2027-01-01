import GraphCoefficient


namespace GraphicCarry
open MvPolynomial Classical
variable {V E:Type*} [Fintype E] {p:ℕ} [Fact p.Prime]
noncomputable def incident (ends:E→V×V) (i:V) : Finset E :=
  Finset.univ.filter (fun e=> (ends e).1=i∨(ends e).2=i)
theorem edge_degree_bound (ends:E→V×V) (a:E→ℕ) (i:V) :
    degreeOf i (edgeProduct (p:=p) ends a)≤∑ e∈incident ends i,a e := by
  unfold edgeProduct
  refine (degreeOf_prod_le i Finset.univ _).trans ?_
  rw [incident,Finset.sum_filter]
  apply Finset.sum_le_sum
  intro e _
  refine (degreeOf_pow_le i _ _).trans ?_
  have H:=degreeOf_sub_le i (X (ends e).1: MvPolynomial V (ZMod p)) (X (ends e).2)
  rw [degreeOf_X,degreeOf_X] at H
  split_ifs with h
  · have H':degreeOf i ((X (ends e).1:MvPolynomial V (ZMod p))-X (ends e).2)≤1 :=
      H.trans (max_le (by split_ifs <;> omega) (by split_ifs <;> omega))
    simpa using Nat.mul_le_mul_left (a e) H'
  · have h1:i≠(ends e).1:=by aesop
    have h2:i≠(ends e).2:=by aesop
    have H':degreeOf i ((X (ends e).1:MvPolynomial V (ZMod p))-X (ends e).2)=0:=by
      simp [h1,h2] at H
      omega
    simp [H']
theorem edge_digit_support_bound (ends:E→V×V) (a:E→ℕ) (q:ℕ)
    (hdeg:∀ i,(incident ends i).card≤q) (hdigit:∀ e,a e<p)
    {d:V→₀ℕ} (hd:d∈(edgeProduct (p:=p) ends a).support) (i:V) :
    d i≤q*(p-1) := by
  refine (monomial_le_degreeOf i hd).trans ((edge_degree_bound ends a i).trans ?_)
  calc
    ∑ e∈incident ends i,a e ≤ ∑ e∈incident ends i,(p-1) := Finset.sum_le_sum (fun e _=>by have H:=hdigit e; omega)
    _=(incident ends i).card*(p-1):=by simp
    _≤q*(p-1):=Nat.mul_le_mul_right _ (hdeg i)
theorem graph_coefficient_carry_bounded [Finite V] (ends:E→V×V) (q:ℕ) (A:List (E→ℕ)) (zs:List (V→ℕ))
    (hlen:A.length=zs.length) (hz:∀ z∈zs,∀ i,z i<p)
    (hdeg:∀ i,(incident ends i).card≤q) (hdigit:∀ a∈A,∀ e,a e<p) :
    coeff (Finsupp.equivFunOnFinite.symm (vectorValue p zs)) (edgeProduct (p:=p) ends (vectorValue p A)) =
      ((expansions (A.map fun a=>choices (edgeProduct (p:=p) ends a))).map fun b=>
        if boundedPath p q b.1 zs then b.2 else 0).sum := by
  apply graph_coefficient_carry ends q A zs hlen hz
  intro a ha d hd i
  exact edge_digit_support_bound ends a q hdeg (hdigit a ha) hd i
end GraphicCarry

#print axioms GraphicCarry.incident
#print axioms GraphicCarry.edge_degree_bound
#print axioms GraphicCarry.edge_digit_support_bound
#print axioms GraphicCarry.graph_coefficient_carry_bounded
