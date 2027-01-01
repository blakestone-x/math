import EncodeTargetDigits
namespace GraphicCarry
open Classical MvPolynomial
variable {V E I:Type*} [Finite V] [Fintype E] [Fintype I]
omit [Fintype E] in theorem vectorValue_pad (p H:ℕ) (A:List (E→ℕ)) :
    vectorValue p (A++List.replicate H 0)=vectorValue p A := by
  have hzero:vectorValue p (List.replicate H (0:E→ℕ))=0:=by
    induction H with
    | zero=>rfl
    | succ H ih=>
      funext i
      have hi:=congrFun ih i
      simp only [vectorValue,List.replicate_succ,atCoord,List.map_cons,value,Pi.zero_apply] at *
      rw [hi]
      simp
  induction A with
  | nil=>simpa [vectorValue,atCoord,value] using hzero
  | cons a A ih=>
    funext i
    have hi:=congrFun ih i
    simp only [vectorValue,List.cons_append,atCoord,List.map_cons,value] at *
    rw [hi]
omit [Finite V] in theorem edgeProduct_support_global_bound {p:ℕ} [Fact p.Prime] (ends:E→V×V)
    (q J:ℕ) (A:List (E→ℕ)) (hJ:A.length=J)
    (hdeg:∀ i,(incident ends i).card≤q) (hdigit:∀ a∈A,∀ e,a e<p)
    {d:V→₀ℕ} (hd:d∈(edgeProduct (p:=p) ends (vectorValue p A)).support) (i:V) :
    d i≤q*(p^J-1) := by
  refine (monomial_le_degreeOf i hd).trans ((edge_degree_bound ends _ i).trans ?_)
  calc
    ∑ e∈incident ends i,vectorValue p A e ≤ ∑ e∈incident ends i,(p^J-1) := by
      apply Finset.sum_le_sum
      intro e _
      have hA:∀ a∈A,∀ e,a e≤p-1:=fun a ha e=>by have H:=hdigit a ha e; omega
      have h:=valueOfDigits_length_bound (q:=1) (Fact.out : Nat.Prime p).two_le (by simpa using hA) e
      simpa [hJ] using h
    _=(incident ends i).card*(p^J-1):=by simp
    _≤q*(p^J-1):=Nat.mul_le_mul_right _ (hdeg i)
omit [Finite V] in theorem coefficient_zero_outside {p:ℕ} [Fact p.Prime] (ends:E→V×V)
    (q J H:ℕ) (hH:q<p^H) (A:List (E→ℕ)) (hJ:A.length=J)
    (hdeg:∀ i,(incident ends i).card≤q) (hdigit:∀ a∈A,∀ e,a e<p)
    (d:V→₀ℕ) (i:V) (hi:p^(J+H)≤d i) :
    coeff d (edgeProduct (p:=p) ends (vectorValue p A))=0 := by
  by_contra H
  have hd:=mem_support_iff.mpr H
  have h:=edgeProduct_support_global_bound ends q J A hJ hdeg hdigit hd i
  exact (not_lt_of_ge (hi.trans h)) (padding_covers (Fact.out : Nat.Prime p).two_le hH)
omit [Fintype E] in theorem pad_digits {p:ℕ} (hp:0<p) (A:List (E→ℕ)) (H:ℕ) (hd:∀ a∈A,∀ e,a e<p) :
    ∀ a∈A++List.replicate H 0,∀ e,a e<p := by
  intro a ha e
  rcases List.mem_append.mp ha with ha|ha
  · exact hd a ha e
  · have heq:=List.eq_of_mem_replicate ha
    simpa [heq] using hp
noncomputable def signedGraphSum {p:ℕ} [Fact p.Prime] (ends:E→V×V) (sign:I→ZMod p) (A:I→List (E→ℕ)) :
    MvPolynomial V (ZMod p) :=
  ∑ j,C (sign j)*edgeProduct ends (vectorValue p (A j))
theorem signed_graph_coeff_linear {p:ℕ} [Fact p.Prime] (ends:E→V×V)
    (sign:I→ZMod p) (A:I→List (E→ℕ)) (q J H:ℕ)
    (hJ:∀ j,(A j).length=J) (hdeg:∀ i,(incident ends i).card≤q)
    (hdigit:∀ j,∀ a∈A j,∀ e,a e<p)
    (zs:List (V→ℕ)) (hlen:zs.length=J+H) (hz:∀ z∈zs,∀ i,z i<p) :
    coeff (Finsupp.equivFunOnFinite.symm (vectorValue p zs)) (signedGraphSum ends sign A)=
      ∑ j,sign j*digitLinearRun (Fact.out : Nat.Prime p).two_le
       ((A j++List.replicate H 0).map fun a=>choices (edgeProduct (p:=p) ends a))
       (graphDigitChoicesBound ends q _ hdeg (pad_digits (Fact.out : Nat.Prime p).pos _ H (hdigit j))) zs (zeroState V q) := by
  unfold signedGraphSum
  rw [coeff_sum]
  apply Finset.sum_congr rfl
  intro j _
  rw [coeff_C_mul]
  congr 1
  have h:=graph_coefficient_finite_linear ends q (A j++List.replicate H 0) zs
    (by simp [hJ j,hlen]) hz hdeg (pad_digits (Fact.out : Nat.Prime p).pos _ H (hdigit j))
  rwa [vectorValue_pad] at h
theorem signed_graph_identity_from_digits {p:ℕ} [Fact p.Prime] (ends:E→V×V)
    (sign:I→ZMod p) (A:I→List (E→ℕ)) (q J H:ℕ)
    (hJ:∀ j,(A j).length=J) (hdeg:∀ i,(incident ends i).card≤q)
    (hdigit:∀ j,∀ a∈A j,∀ e,a e<p) (hH:q<p^H) :
    signedGraphSum ends sign A=0 ↔
      ∀ zs:List (V→ℕ),zs.length=J+H→(∀ z∈zs,∀ i,z i<p)→
        ∑ j,sign j*digitLinearRun (Fact.out : Nat.Prime p).two_le
         ((A j++List.replicate H 0).map fun a=>choices (edgeProduct (p:=p) ends a))
         (graphDigitChoicesBound ends q _ hdeg (pad_digits (Fact.out : Nat.Prime p).pos _ H (hdigit j))) zs (zeroState V q)=0 := by
  constructor
  · intro h zs hlen hz
    rw [←signed_graph_coeff_linear ends sign A q J H hJ hdeg hdigit zs hlen hz,h,coeff_zero]
  · intro h
    ext d
    rw [coeff_zero]
    by_cases hd:∀ i,d i<p^(J+H)
    · let zs:=encodeVec p (J+H) (fun i:V=>d i)
      have hlen:zs.length=J+H:=encodeVec_length p _ _
      have hz:=encodeVec_digits (Fact.out : Nat.Prime p).pos (J+H) (fun i:V=>d i)
      have Hzero:=h zs hlen hz
      rw [←signed_graph_coeff_linear ends sign A q J H hJ hdeg hdigit zs hlen hz] at Hzero
      have hv:vectorValue p zs=(fun i:V=>d i):=encodeVec_value (Fact.out : Nat.Prime p).pos _ _ hd
      simpa [hv,Finsupp.equivFunOnFinite_symm_coe] using Hzero
    · push Not at hd
      obtain ⟨i,hi⟩:=hd
      unfold signedGraphSum
      rw [coeff_sum]
      apply Finset.sum_eq_zero
      intro j _
      rw [coeff_C_mul,coefficient_zero_outside ends q J H hH (A j) (hJ j) hdeg (hdigit j) d i hi,mul_zero]
end GraphicCarry

#print axioms GraphicCarry.vectorValue_pad
#print axioms GraphicCarry.edgeProduct_support_global_bound
#print axioms GraphicCarry.coefficient_zero_outside
#print axioms GraphicCarry.pad_digits
#print axioms GraphicCarry.signedGraphSum
#print axioms GraphicCarry.signed_graph_coeff_linear
#print axioms GraphicCarry.signed_graph_identity_from_digits
