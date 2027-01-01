import DigitProduct


namespace GraphicCarry
open MvPolynomial Classical
variable {V : Type*} [Finite V] {p:ℕ} [Fact p.Prime]
noncomputable def choices (P:MvPolynomial V (ZMod p)) : List ((V→ℕ)×ZMod p) :=
  P.support.toList.map fun e:V →₀ ℕ=>(e,coeff e P)
theorem mono_sum_choices (P:MvPolynomial V (ZMod p)) :
    ((choices P).map fun a=>mono a.1 a.2).sum=P := by
  unfold choices
  simp only [List.map_map,Function.comp_def,mono,Finsupp.equivFunOnFinite_symm_coe]
  rw [←List.sum_toFinset _ P.support.nodup_toList,Finset.toList_toFinset]
  exact (as_sum P).symm
theorem mono_stretch_pow (l:ℕ) (e:V→ℕ) (a:ZMod p) :
    mono (stretch p l e) a=(mono e a)^(p^l) := by
  unfold mono
  rw [monomial_pow,ZMod.pow_card_pow]
  have h : Finsupp.equivFunOnFinite.symm (stretch p l e)=p^l • Finsupp.equivFunOnFinite.symm e:=by
    ext i
    simp [stretch]
  rw [h]
theorem localAt_choices (l:ℕ) (P:MvPolynomial V (ZMod p)) :
    localAt p l (choices P)=P^(p^l) := by
  conv_rhs => rw [←mono_sum_choices P,list_sum_pow_char_pow]
  simp only [localAt,List.map_map,Function.comp_def,mono_stretch_pow]
omit [Finite V] in theorem edgeProduct_add {E:Type*} [Fintype E] (ends:E→V×V) (a b:E→ℕ) :
    edgeProduct (p:=p) ends (a+b)=edgeProduct ends a*edgeProduct ends b := by
  unfold edgeProduct
  simp only [Pi.add_apply,pow_add,Finset.prod_mul_distrib]
omit [Finite V] in theorem edgeProduct_stretch {E:Type*} [Fintype E] (ends:E→V×V) (l:ℕ) (a:E→ℕ) :
    edgeProduct (p:=p) ends (stretch p l a)=(edgeProduct ends a)^(p^l) := by
  unfold edgeProduct stretch
  rw [←Finset.prod_pow]
  congr 1
  funext e
  rw [Nat.mul_comm,pow_mul]
theorem edgeProduct_digits_choices {E:Type*} [Fintype E] (ends:E→V×V) (l:ℕ) (A:List (E→ℕ)) :
    productAt p l (A.map fun a=>choices (edgeProduct (p:=p) ends a)) =
      edgeProduct ends (stretch p l (vectorValue p A)) := by
  induction A generalizing l with
  | nil=>
    simp only [List.map_nil,productAt]
    unfold edgeProduct
    simp [stretch,vectorValue,atCoord,value]
  | cons a A ih=>
    simp only [List.map_cons,productAt,ih,stretch_value_cons,edgeProduct_add,localAt_choices,edgeProduct_stretch]
theorem graph_coefficient_carry {E:Type*} [Fintype E] (ends:E→V×V) (q:ℕ) (A:List (E→ℕ)) (zs:List (V→ℕ))
    (hlen:A.length=zs.length) (hz:∀ z∈zs,∀ i,z i<p)
    (hA:∀ a∈A,∀ e∈(edgeProduct (p:=p) ends a).support,∀ i,e i≤q*(p-1)) :
    coeff (Finsupp.equivFunOnFinite.symm (vectorValue p zs)) (edgeProduct (p:=p) ends (vectorValue p A)) =
      ((expansions (A.map fun a=>choices (edgeProduct (p:=p) ends a))).map fun b=>
        if boundedPath p q b.1 zs then b.2 else 0).sum := by
  have h0 (e: E→ℕ):stretch p 0 e=e:=by funext i; simp [stretch]
  rw [←h0 (vectorValue p A),←edgeProduct_digits_choices ends 0 A]
  apply actual_product_coefficient_carry (Fact.out : Nat.Prime p).two_le _ _ _ (by simpa using hlen) hz
  intro B hB b hb i
  obtain ⟨a,ha,rfl⟩:=List.mem_map.mp hB
  obtain ⟨e,he,rfl⟩:=List.mem_map.mp hb
  exact hA a ha e (by simpa using he) i
end GraphicCarry

#print axioms GraphicCarry.choices
#print axioms GraphicCarry.mono_sum_choices
#print axioms GraphicCarry.mono_stretch_pow
#print axioms GraphicCarry.localAt_choices
#print axioms GraphicCarry.edgeProduct_add
#print axioms GraphicCarry.edgeProduct_stretch
#print axioms GraphicCarry.edgeProduct_digits_choices
#print axioms GraphicCarry.graph_coefficient_carry
