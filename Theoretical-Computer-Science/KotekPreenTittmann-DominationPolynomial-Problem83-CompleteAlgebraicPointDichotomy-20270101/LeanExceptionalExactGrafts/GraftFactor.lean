import GraftGraph
namespace Domination
open scoped BigOperators
variable {α κ W:Type*} [Fintype α] [DecidableEq α] [Fintype κ] [DecidableEq κ]
  [Fintype W] [DecidableEq W]
variable {R:Type*} [CommRing R]

noncomputable def A (H:SimpleGraph W) (r:W→Prop) (x:R):R:=by
  classical
  exact ∑t:Selection W,if privateOK H r true t then weight x t else 0

noncomputable def B (H:SimpleGraph W) (x:R):R:=D H x

noncomputable def C (H:SimpleGraph W) (r:W→Prop) (x:R):R:=by
  classical
  exact ∑t:Selection W,if dominating H t ∧ rootFree r t then weight x t else 0

omit [Fintype W] [DecidableEq W] in
theorem privateOK_false (H:SimpleGraph W) (r:W→Prop) (t:Selection W):
    privateOK H r false t↔dominating H t:=by simp [privateOK,dominating]

noncomputable def localSum (G:SimpleGraph α) (H:SimpleGraph W) (r:W→Prop) (x:R)
    (s:Selection α) (i:α):R:=by
  classical
  exact ∑t:κ→Selection W,if localOK G H r s i t then ∏k,weight x (t k) else 0

omit [Fintype α] [DecidableEq α] in
theorem localSum_selected (G:SimpleGraph α) (H:SimpleGraph W) (r:W→Prop) (x:R)
    (s:Selection α) (i:α) (hi:s i=true):
    localSum (κ:=κ) G H r x s i=A H r x ^ Fintype.card κ := by
  classical
  have hd:domAt G s i:=Or.inl hi
  unfold localSum A
  simp only [localOK,hi,hd,true_or,and_true]
  exact sum_const_prod (privateOK H r true) (weight x)

omit [Fintype α] [DecidableEq α] in
theorem localSum_covered (G:SimpleGraph α) (H:SimpleGraph W) (r:W→Prop) (x:R)
    (s:Selection α) (i:α) (hi:s i=false) (hd:domAt G s i):
    localSum (κ:=κ) G H r x s i=B H x ^ Fintype.card κ := by
  classical
  unfold localSum B D
  simp only [localOK,hi,hd,true_or,and_true,privateOK_false]
  exact sum_const_prod (dominating H) (weight x)

omit [Fintype α] [DecidableEq α] in
theorem localSum_uncovered (G:SimpleGraph α) (H:SimpleGraph W) (r:W→Prop) (x:R)
    (s:Selection α) (i:α) (hd:¬domAt G s i):
    localSum (κ:=κ) G H r x s i=B H x ^ Fintype.card κ-C H r x ^ Fintype.card κ := by
  classical
  have hi:s i=false:=by cases h:s i <;> simp_all [domAt]
  unfold localSum
  simp only [localOK,hi,hd,false_or,privateOK_false]
  have HE(t:κ→Selection W):(∃k,¬rootFree r (t k))↔¬∀k,rootFree r (t k):=by push Not; rfl
  simp_rw [HE]
  rw [sum_diff_pred]
  have H1:=sum_const_prod (ι:=κ) (dominating H) (weight x)
  have H2:=sum_const_prod (ι:=κ) (fun t=>dominating H t ∧ rootFree r t) (weight x)
  rw [H1]
  simp only [forall_and] at H2
  rw [H2]
  rfl

noncomputable def factor (G:SimpleGraph α) (H:SimpleGraph W) (r:W→Prop) (x:R)
    (s:Selection α) (i:α) (k:ℕ):R:=by
  classical
  exact if s i=true then x*A H r x^k else if domAt G s i then B H x^k else B H x^k-C H r x^k

omit [Fintype α] [DecidableEq α] in
theorem factor_eq (G:SimpleGraph α) (H:SimpleGraph W) (r:W→Prop) (x:R)
    (s:Selection α) (i:α):
    vertexWeight x (s i)*localSum (κ:=κ) G H r x s i=factor G H r x s i (Fintype.card κ):=by
  classical
  cases hi:s i with
  | true=>rw [localSum_selected G H r x s i hi]; simp [factor,vertexWeight,hi]
  | false=>
    by_cases hd:domAt G s i
    · rw [localSum_covered G H r x s i hi hd]; simp [factor,vertexWeight,hi,hd]
    · rw [localSum_uncovered G H r x s i hd]; simp [factor,vertexWeight,hi,hd]

theorem D_graft_product (G:SimpleGraph α) (H:SimpleGraph W) (r:W→Prop) (x:R):
    D (graft (κ:=κ) G H r) x=∑s:Selection α,∏i,factor G H r x s i (Fintype.card κ):=by
  classical
  unfold D
  rw [←Equiv.sum_comp (graftSelEquiv : (Selection α×(α→κ→Selection W))≃Selection (GraftVertex α κ W)),
    Fintype.sum_prod_type]
  apply Finset.sum_congr rfl
  intro s _
  have HH(t:α→κ→Selection W):
      (if dominating (graft G H r) (graftSel s t) then weight x (graftSel s t) else 0)=
      weight x s*(if ∀i,localOK G H r s i (t i) then ∏i,∏k,weight x (t i k) else 0):=by
    rw [graft_dominating,graft_weight]
    split_ifs <;> (first | rfl | simp)
  have E(t:α→κ→Selection W):(graftSelEquiv (s,t):Selection (GraftVertex α κ W))=graftSel s t:=rfl
  simp_rw [E,HH]
  rw [←Finset.mul_sum,independent_sum (fun i t=>localOK G H r s i t) (fun i t=>∏k,weight x (t k))]
  change weight x s * (∏i,localSum (κ:=κ) G H r x s i)=_
  unfold weight
  rw [←Finset.prod_mul_distrib]
  exact Finset.prod_congr rfl (fun i _=>factor_eq G H r x s i)

end Domination
#print axioms Domination.privateOK_false
#print axioms Domination.localSum_selected
#print axioms Domination.localSum_covered
#print axioms Domination.localSum_uncovered
#print axioms Domination.factor_eq
#print axioms Domination.D_graft_product
