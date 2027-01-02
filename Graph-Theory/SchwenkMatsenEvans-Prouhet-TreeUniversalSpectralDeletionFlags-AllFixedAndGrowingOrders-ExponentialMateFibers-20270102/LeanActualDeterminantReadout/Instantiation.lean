import Regular
import FirstLevel
import Cancellation
import Mathlib.Data.Nat.Choose.Sum

namespace TreeNormalized
open TreeAllocation TreeFirstLevel Finset
open scoped BigOperators
noncomputable section
attribute [local instance] Classical.propDecidable

theorem paritySize_sum (M:ℕ) (ε:Bool) :
    paritySize M ε=∑s∈paritySet M ε,M.choose s := by
  unfold paritySize
  change Fintype.card (Σ s:paritySet M ε, Fin (M.choose s.1)) = _
  rw [Fintype.card_sigma]
  simp only [Fintype.card_fin]
  exact (Finset.sum_subtype (paritySet M ε) (fun _=>Iff.rfl) (fun s=>M.choose s)).symm

theorem paritySize_equal (M:ℕ) (hM:0<M) : paritySize M true=paritySize M false := by
  rw [paritySize_sum,paritySize_sum]
  have h:=TreeCancellation.alternating_polynomial (1:Polynomial ℤ) M (by simpa using hM)
  simp only [Polynomial.eval_one,zsmul_eq_mul,mul_one,Int.cast_id] at h
  change (∑s∈range (M+1),((-1:ℤ)^(M-s)* (M.choose s:ℤ)))=0 at h
  have hsplit:=Finset.sum_filter_add_sum_filter_not (range (M+1)) (fun s=>Even (M-s))
      (fun s=>((-1:ℤ)^(M-s)*M.choose s))
  rw [←hsplit] at h
  have hp : (∑s∈(range (M+1)).filter (fun s=>Even (M-s)), ((-1:ℤ)^(M-s)*M.choose s)) =
      (∑s∈(range (M+1)).filter (fun s=>Even (M-s)), (M.choose s:ℤ)) := by
    apply Finset.sum_congr rfl
    intro s hs
    rw [(mem_filter.mp hs).2.neg_one_pow,one_mul]
  have hm : (∑s∈(range (M+1)).filter (fun s=>¬Even (M-s)), ((-1:ℤ)^(M-s)*M.choose s)) =
      -(∑s∈(range (M+1)).filter (fun s=>¬Even (M-s)), (M.choose s:ℤ)) := by
    rw [←Finset.sum_neg_distrib]
    apply Finset.sum_congr rfl
    intro s hs
    rw [neg_one_pow_eq_ite,if_neg (mem_filter.mp hs).2,neg_one_mul]
  rw [hp,hm] at h
  have hh : (∑s∈(range (M+1)).filter (fun s=>Even (M-s)), (M.choose s:ℤ)) =
    (∑s∈(range (M+1)).filter (fun s=>¬Even (M-s)), (M.choose s:ℤ)) := by omega
  have hhN : (∑s∈(range (M+1)).filter (fun s=>Even (M-s)), M.choose s) =
    (∑s∈(range (M+1)).filter (fun s=>¬Even (M-s)), M.choose s) := by exact_mod_cast hh
  simpa [paritySet] using hhN

#print axioms paritySize_sum
#print axioms paritySize_equal
theorem paritySize_half (M:ℕ) (hM:0<M) (ε:Bool) : paritySize M ε=2^(M-1) := by
  have hsum:=Finset.sum_filter_add_sum_filter_not (range (M+1)) (fun s=>Even (M-s)) (fun s=>M.choose s)
  rw [Nat.sum_range_choose] at hsum
  have hs : paritySize M true+paritySize M false=2^M := by
    rw [paritySize_sum,paritySize_sum]
    simpa [paritySet] using hsum
  have he:=paritySize_equal M hM
  have hp:2^M=2^(M-1)*2 := by
    conv_lhs => rw [show M=M-1+1 by omega,pow_succ]
  rw [hp] at hs
  cases ε <;> omega

theorem union_fixed_card (V:Type*) [Fintype V] (n:ℕ) :
    Fintype.card (vertexUnion (fun _=>V) n)=n*Fintype.card V := by
  induction n with
  | zero=>change Fintype.card PEmpty=0*_; simp
  | succ n ih=>
    change Fintype.card (vertexUnion (fun _=>V) n⊕V)=(n+1)*_
    rw [Fintype.card_sum,ih,Nat.add_mul,one_mul]

theorem fullVertex_card (V:Type*) [Fintype V] (M:ℕ) (ε:Bool) :
    Fintype.card (fullVertexType V M ε)=
      1+paritySize M ε*(1+M*Fintype.card V) := by
  change Fintype.card (PUnit.{1} ⊕ vertexUnion (fun _=>PUnit.{1}⊕vertexUnion (fun _=>V) M) (paritySize M ε))=_
  rw [Fintype.card_sum,Fintype.card_punit,union_fixed_card,Fintype.card_sum,Fintype.card_punit,union_fixed_card]

theorem fullVertex_card_power (V:Type*) [Fintype V] (M:ℕ) (hM:0<M) (ε:Bool) :
    Fintype.card (fullVertexType V M ε)=1+2^(M-1)*(1+M*Fintype.card V) := by
  rw [fullVertex_card,paritySize_half _ hM]

#print axioms paritySize_half
#print axioms union_fixed_card
#print axioms fullVertex_card
#print axioms fullVertex_card_power

end
end TreeNormalized
namespace TreeNormalized
open TreeAllocation TreeFirstLevel TreeProfile
noncomputable section
attribute [local instance] Classical.propDecidable

def baseVertexEquiv : Vertex L0 ≃ Vertex L1 :=
  Fintype.equivOfCardEq (by rw [vertex_card,vertex_card,base_order.1,base_order.2])

def transportPartial {L V W:Type*} (e:V≃W) (f:Partial L V) : Partial L W :=
  ⟨fun i=>(f.1 i).map e,by
    intro i j v hi hj
    change (f.1 i).map e=some v at hi
    change (f.1 j).map e=some v at hj
    cases hI:f.1 i with
    | none=>simp [hI] at hi
    | some a=>
      cases hJ:f.1 j with
      | none=>simp [hJ] at hj
      | some b=>
        simp [hI] at hi
        simp [hJ] at hj
        have hab:=e.injective (hi.trans hj.symm)
        subst b
        exact f.2 i j a hI hJ⟩

theorem transport_empty {L V W:Type*} (e:V≃W) :
    transportPartial e (emptyPartial L V)=emptyPartial L W := by
  apply Subtype.ext
  rfl

def baseGroup (L:Type*) : Group DegreeField :=
  raw (deletedValid (emptyPartial L (Vertex L0)))

def baseProfile0 {L:Type*} (f:Partial L (Vertex L0)) : Group DegreeField :=
  normalized (baseGroup L) (deletedValid f)

def baseProfile1 {L:Type*} (f:Partial L (Vertex L0)) : Group DegreeField :=
  normalized (baseGroup L) (deletedValid (transportPartial baseVertexEquiv f))

theorem baseProfile0_empty (L:Type*) : baseProfile0 (emptyPartial L (Vertex L0))=1 :=
  normalized_base _ _ rfl

theorem baseProfile1_empty (L:Type*) : baseProfile1 (emptyPartial L (Vertex L0))=1 := by
  unfold baseProfile1
  rw [transport_empty]
  apply normalized_base
  exact (base_raw_unmarked_equal L).symm

def degreeFirstAlive (L:Type*) (M:ℕ) :=
  firstReadAlive degreeFieldVar edgeFieldVar (baseGroup L) M

def degreeFirstDeleted (L:Type*) (M:ℕ) :=
  firstReadDeleted degreeFieldVar edgeFieldVar (baseGroup L) M

def degreeSecondAlive (L:Type*) (M:ℕ) :=
  rootReadAlive degreeFieldVar edgeFieldVar (firstBase degreeFieldVar edgeFieldVar (baseGroup L) M)
    (paritySize M true)

def degreeSecondDeleted (L:Type*) (M:ℕ) :=
  rootReadDeleted (firstBase degreeFieldVar edgeFieldVar (baseGroup L) M) (paritySize M true)

theorem degreeSecondAlive_correct_n (L:Type*) (M:ℕ) (hM:0<M) :
    degreeSecondAlive L M =
      rootReadAlive degreeFieldVar edgeFieldVar (firstBase degreeFieldVar edgeFieldVar (baseGroup L) M)
        (paritySize M false) := by unfold degreeSecondAlive; rw [paritySize_equal M hM]

theorem degreeSecondDeleted_correct_n (L:Type*) (M:ℕ) (hM:0<M) :
    degreeSecondDeleted L M =
      rootReadDeleted (firstBase degreeFieldVar edgeFieldVar (baseGroup L) M) (paritySize M false) := by
  unfold degreeSecondDeleted
  rw [paritySize_equal M hM]

theorem actual_base_two_level_count {L:Type*} [Fintype L] (M:ℕ) (J:Finset L) (hJ:J.card<M)
    (z:RawOutput DegreeField) :
    twoLevelCount baseProfile0 baseProfile1 (degreeFirstAlive L M) (degreeFirstDeleted L M)
        (degreeSecondAlive L M) (degreeSecondDeleted L M) M true J z =
    twoLevelCount baseProfile0 baseProfile1 (degreeFirstAlive L M) (degreeFirstDeleted L M)
        (degreeSecondAlive L M) (degreeSecondDeleted L M) M false J z := by
  apply twoLevelRoot_same_integer_counts _ _ (baseProfile0_empty L) (baseProfile1_empty L) _ _
       (firstReadAlive_one degreeFieldVar edgeFieldVar (baseGroup L) M) _ _ M J hJ z

#print axioms transport_empty
#print axioms baseProfile0_empty
#print axioms baseProfile1_empty
#print axioms degreeSecondAlive_correct_n
#print axioms degreeSecondDeleted_correct_n
#print axioms actual_base_two_level_count

theorem actual_two_level_order (M:ℕ) (hM:0<M) (ε:Bool) :
    Fintype.card (fullVertexType (Vertex L0) M ε)=1+2^(M-1)*(1+M*33) := by
  rw [fullVertex_card_power _ M hM ε,vertex_card,base_order.1]

#print axioms actual_two_level_order

theorem profileProduct_regular {L:Type*} {V:ℕ→Type*}
    (p:∀i,Partial L (V i)→Group DegreeField) (h:∀i f,Regular (p i f)) (n:ℕ)
    (f:Partial L (vertexUnion V n)) : Regular (profileProduct p n f) := by
  induction n with
  | zero=>exact regular_one
  | succ n ih=>exact regular_mul (ih (left f)) (h n (right f))

theorem baseGroup_regular (L:Type*) : Regular (baseGroup L) := deletedRaw_regular _

theorem baseProfile0_regular {L:Type*} (f:Partial L (Vertex L0)) : Regular (baseProfile0 f) :=
  regular_div (deletedRaw_regular f) (baseGroup_regular L)

theorem baseProfile1_regular {L:Type*} (f:Partial L (Vertex L0)) : Regular (baseProfile1 f) :=
  regular_div (deletedRaw_regular (transportPartial baseVertexEquiv f)) (baseGroup_regular L)

theorem degree_first_level_regular {L:Type*} [Fintype L] (M s:ℕ)
    (f:Partial L (PUnit.{1}⊕vertexUnion (fun _=>Vertex L0) M)) :
    Regular (firstLevelProfile baseProfile0 baseProfile1 (degreeFirstAlive L M) (degreeFirstDeleted L M) M s f) := by
  have hprod : Regular (profileProduct (mixedProfile (L:=L) baseProfile0 baseProfile1 M s) M (right f)) := by
    apply profileProduct_regular
    intro i a
    unfold mixedProfile
    split
    · exact baseProfile0_regular a
    · exact baseProfile1_regular a
  unfold firstLevelProfile rootedProfile degreeFirstAlive degreeFirstDeleted
  split
  · exact (firstReadAlive_regular (baseGroup_regular L) hprod M).1
  · exact (firstReadDeleted_regular (baseGroup_regular L) hprod M).1

theorem degree_parity_regular {L:Type*} [Fintype L] (M:ℕ) (ε:Bool)
    (f:Partial L (vertexUnion (parityVertexTypes (fun _=>PUnit.{1}⊕vertexUnion (fun _=>Vertex L0) M) M ε) (paritySize M ε))) :
    Regular (parityProfile (firstLevelProfile baseProfile0 baseProfile1 (degreeFirstAlive L M) (degreeFirstDeleted L M) M) M ε f) := by
  unfold parityProfile
  apply profileProduct_regular
  intro i a
  exact degree_first_level_regular M _ a

theorem actual_two_level_specializes {L:Type*} [Fintype L] (M:ℕ) (ε:Bool)
    (f:Partial L (fullVertexType (Vertex L0) M ε)) :
    specializes (twoLevelRootProfile baseProfile0 baseProfile1 (degreeFirstAlive L M) (degreeFirstDeleted L M)
      (degreeSecondAlive L M) (degreeSecondDeleted L M) M ε f).2.1 1 ∧
    specializes (twoLevelRootProfile baseProfile0 baseProfile1 (degreeFirstAlive L M) (degreeFirstDeleted L M)
      (degreeSecondAlive L M) (degreeSecondDeleted L M) M ε f).2.2.1 1 := by
  have hg := degree_parity_regular M ε (right f)
  have hb := firstBase_regular (baseGroup_regular L) M
  unfold twoLevelRootProfile rootedProfile degreeSecondAlive degreeSecondDeleted
  split
  · exact ⟨(rootAlive_regular (regular_mul hg (regular_pow hb (paritySize M true)))).1,
      (rootAlive_regular (regular_mul hg (regular_pow hb (paritySize M true)))).2.1⟩
  · exact ⟨(rootDeleted_regular (regular_mul hg (regular_pow hb (paritySize M true)))).1,
      (rootDeleted_regular (regular_mul hg (regular_pow hb (paritySize M true)))).2.1⟩

#print axioms profileProduct_regular
#print axioms baseGroup_regular
#print axioms baseProfile0_regular
#print axioms baseProfile1_regular
#print axioms degree_first_level_regular
#print axioms degree_parity_regular
#print axioms actual_two_level_specializes

end
end TreeNormalized
