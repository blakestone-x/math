import Leaf
namespace FarrLeaf
open scoped BigOperators
variable {V E:Type*} [Fintype V] [DecidableEq V] [Fintype E] [DecidableEq E]

theorem incomplete_weight (N u t:ℕ) (hu:u<N) :
    3^(t*u)*2^(t*(N-u)) ≤ 3^(t*(N-1))*2^t := by
  let k:=N-u-1
  have hk:N-u=k+1:=by omega
  have hku:u+k=N-1:=by omega
  calc
    _ = (3^(t*u)*2^(t*k))*2^t := by rw [hk,Nat.mul_add,pow_add,Nat.mul_one,mul_assoc]
    _ ≤ (3^(t*u)*3^(t*k))*2^t := by
      apply Nat.mul_le_mul_right
      apply Nat.mul_le_mul_left
      exact Nat.pow_le_pow_left (by decide) _
    _ = _ := by rw [←pow_add,←Nat.mul_add,hku]

theorem leaf_ratio (N M:ℕ) (t:ℕ) (ht:t=3*(N+M+2)) :
    2^(N+M)*2^t<3^t := by
  let K:=N+M+2
  have hK:0<K:=by omega
  change t=3*K at ht
  have H:2^(N+M)≤2^K:=Nat.pow_le_pow_right (by decide) (by omega)
  calc
    _ ≤ 2^K*2^t := Nat.mul_le_mul_right _ H
    _ = 16^K := by rw [ht,pow_mul,←mul_pow]; norm_num
    _ < 27^K := Nat.pow_lt_pow_left (by decide) hK.ne'
    _ = _ := by rw [ht,pow_mul]; norm_num

def maskWeight (N t u:ℕ):ℕ := 3^(t*u)*2^(t*(N-u))

omit [DecidableEq E] in
theorem complete_mask_count (P:Finset V→Finset E→Prop)
    [DecidablePred (fun X:Finset V×Finset E=>P X.1 X.2)] [DecidablePred (P Finset.univ)] :
    (Finset.univ.filter (fun X:{X:Finset V×Finset E // P X.1 X.2}=>X.val.1=Finset.univ)).card =
      Fintype.card {A:Finset E // P Finset.univ A} := by
  classical
  rw [←Fintype.card_subtype]
  let e:{X:{X:Finset V×Finset E // P X.1 X.2} // X.val.1=Finset.univ} ≃ {A:Finset E // P Finset.univ A} :=
    { toFun:=fun X=>⟨X.val.val.2,by have h:=X.val.property; rw [X.property] at h; exact h⟩
      invFun:=fun A=>⟨⟨(Finset.univ,A.val),A.property⟩,rfl⟩
      left_inv:=fun X=>Subtype.ext (Subtype.ext (Prod.ext X.property.symm rfl))
      right_inv:=fun A=>rfl }
  exact Fintype.card_congr e

def remainder (P:Finset V→Finset E→Prop) (t:ℕ)
    [DecidablePred (fun X:Finset V×Finset E=>P X.1 X.2)] :ℕ :=
  ∑X:{X:Finset V×Finset E // P X.1 X.2},
    if X.val.1=Finset.univ then 0 else maskWeight (Fintype.card V) t X.val.1.card

omit [DecidableEq E] in
theorem leaf_count_split (P:Finset V→Finset E→Prop) (t:ℕ)
    [DecidablePred (fun X:Finset V×Finset E=>P X.1 X.2)] [DecidablePred (P Finset.univ)] :
    Fintype.card (leafStates P t)=3^(t*Fintype.card V)*Fintype.card {A:Finset E // P Finset.univ A}
      +remainder P t := by
  classical
  rw [exact_leaf_count]
  conv_rhs =>
    rw [←complete_mask_count P,mul_comm]
  unfold remainder
  rw [show (Finset.univ.filter (fun X:{X:Finset V×Finset E // P X.1 X.2}=>X.val.1=Finset.univ)).card * 3^(t*Fintype.card V) =
      ∑X∈(Finset.univ.filter (fun X:{X:Finset V×Finset E // P X.1 X.2}=>X.val.1=Finset.univ)),3^(t*Fintype.card V) by simp,
      Finset.sum_filter,←Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro X _
  by_cases h:X.val.1=Finset.univ
  · simp [h,Finset.card_univ]
  · simp [h,maskWeight]

omit [DecidableEq E] in
theorem remainder_small (P:Finset V→Finset E→Prop) (t:ℕ)
    [DecidablePred (fun X:Finset V×Finset E=>P X.1 X.2)]
    (ht:t=3*(Fintype.card V+Fintype.card E+2)) :
    remainder P t<3^(t*Fintype.card V) := by
  classical
  let N:=Fintype.card V
  let M:=Fintype.card E
  by_cases hN:N=0
  · have H (U:Finset V):U=Finset.univ := by
      have H1:U.card≤N:=Finset.card_le_univ _
      have H2:U.card=0:=by omega
      exact Finset.eq_of_subset_of_card_le (Finset.subset_univ _) (by rw [Finset.card_univ]; omega)
    unfold remainder
    simp [H]
  · have hNp:0<N:=Nat.pos_of_ne_zero hN
    have hbound:remainder P t≤2^(N+M)*(3^(t*(N-1))*2^t) := by
      unfold remainder
      calc
        _ ≤ ∑X:{X:Finset V×Finset E // P X.1 X.2},3^(t*(N-1))*2^t := by
          apply Finset.sum_le_sum
          intro X _
          split_ifs with h
          · positivity
          · have H1:X.val.1.card<N:=by
              have H2:X.val.1.card≤N:=Finset.card_le_univ _
              by_contra H3
              have H4:N≤X.val.1.card:=le_of_not_gt H3
              exact h (Finset.eq_of_subset_of_card_le (Finset.subset_univ _) H4)
            exact incomplete_weight N X.val.1.card t H1
        _ = Fintype.card {X:Finset V×Finset E // P X.1 X.2}*(3^(t*(N-1))*2^t) := by simp
        _ ≤ _ := by
          apply Nat.mul_le_mul_right
          calc
            Fintype.card {X:Finset V×Finset E // P X.1 X.2} ≤ Fintype.card (Finset V×Finset E) :=
              Fintype.card_subtype_le _
            _ = 2^(N+M) := by rw [Fintype.card_prod,Fintype.card_finset,Fintype.card_finset,pow_add]
    have hlt:2^(N+M)*2^t<3^t:=leaf_ratio N M t ht
    calc
      _ ≤ 2^(N+M)*(3^(t*(N-1))*2^t) := hbound
      _ = 3^(t*(N-1))*(2^(N+M)*2^t) := by ring
      _ < 3^(t*(N-1))*3^t := Nat.mul_lt_mul_of_pos_left hlt (by positivity)
      _ = _ := by
        rw [←pow_add]
        congr 1
        change t*(N-1)+t=t*N
        calc
          _ = t*((N-1)+1) := by ring
          _ = _ := by rw [show N-1+1=N by omega]

omit [DecidableEq E] in
theorem leaf_quotient_decoding (P:Finset V→Finset E→Prop) (t:ℕ)
    [DecidablePred (fun X:Finset V×Finset E=>P X.1 X.2)] [DecidablePred (P Finset.univ)]
    (ht:t=3*(Fintype.card V+Fintype.card E+2)) :
    Fintype.card (leafStates P t)/3^(t*Fintype.card V)=
      Fintype.card {A:Finset E // P Finset.univ A} := by
  rw [leaf_count_split,add_comm,Nat.add_mul_div_left _ _ (by positivity),
      Nat.div_eq_of_lt (remainder_small P t ht),zero_add]

end FarrLeaf

#print axioms FarrLeaf.incomplete_weight
#print axioms FarrLeaf.leaf_ratio
#print axioms FarrLeaf.complete_mask_count
#print axioms FarrLeaf.leaf_count_split
#print axioms FarrLeaf.remainder_small
#print axioms FarrLeaf.leaf_quotient_decoding
