import Original
namespace ChanPakOriginal
open scoped BigOperators
open ChanPakInsertion ChanPakShuffle
variable {P:Type*} [PartialOrder P] [Fintype P]

noncomputable def originalJ (x:P) (q:Orders (fun a b:Others x=>a.val<b.val) (Fintype.card (Others x))):ℕ :=
  globalJ (originalD x) (originalRel x) ((deletedOrdersEquiv x).symm q)

theorem deleted_gap_iff (x:P) (q:Orders (originalRel x) (Fintype.card (Near x)+Fintype.card (Far x)))
    (t:Fin (Fintype.card (Near x)+Fintype.card (Far x)+1)):
    validGap (lowerMark (originalD x)) (upperMark (originalD x)) q.val t  ↔ 
      validGap (fun a:Others x=>a.val<x) (fun a:Others x=>x<a.val)
        (deletedOrdersEquiv x q).val ((finCongr (congrArg (·+1) (split_card x))) t) := by
  have hl(a:Sum (Near x) (Far x)):lowerMark (originalD x) a ↔ (splitNear x a).val<x:=by
    cases a with
    | inl a=>rfl
    | inr a=>exact ⟨False.elim,fun h=>a.property (Or.inl h)⟩
  have hu(a:Sum (Near x) (Far x)):upperMark (originalD x) a ↔ x<(splitNear x a).val:=by
    cases a with
    | inl a=>exact ⟨a.property.resolve_left,fun h ha=>h.not_gt ha⟩
    | inr a=>exact ⟨False.elim,fun h=>a.property (Or.inr h)⟩
  constructor
  · rintro ⟨hL,hU⟩
    constructor
    · intro y hy
      obtain ⟨a,rfl⟩:=(splitNear x).surjective y
      have H:=hL a ((hl a).2 hy)
      change ((deletedOrdersEquiv x q).val (splitNear x a)).val<t.val
      rwa [deleted_rank_val]
    · intro y hy
      obtain ⟨a,rfl⟩:=(splitNear x).surjective y
      change t.val ≤ ((deletedOrdersEquiv x q).val (splitNear x a)).val
      rw [deleted_rank_val]
      exact hU a ((hu a).2 hy)
  · rintro ⟨hL,hU⟩
    constructor
    · intro a ha
      have H:=hL (splitNear x a) ((hl a).1 ha)
      change ((deletedOrdersEquiv x q).val (splitNear x a)).val<t.val at H
      rwa [deleted_rank_val] at H
    · intro a ha
      have H:=hU (splitNear x a) ((hu a).1 ha)
      change t.val ≤ ((deletedOrdersEquiv x q).val (splitNear x a)).val at H
      rwa [deleted_rank_val] at H

theorem originalJ_actual_gap_count (x:P)
    (q:Orders (fun a b:Others x=>a.val<b.val) (Fintype.card (Others x))):
    gapNumber (fun a:Others x=>a.val<x) (fun a:Others x=>x<a.val) q.val=1+originalJ x q := by
  obtain ⟨p,rfl⟩:=(deletedOrdersEquiv x).surjective q
  have H:=global_gap_positive (originalD x) (originalRel x) p (original_ord x)
  unfold originalJ
  rw [Equiv.symm_apply_apply]
  rw [←H]
  unfold gapNumber
  exact (@Fintype.card_congr _ _ (gapFintype p.val) (gapFintype (deletedOrdersEquiv x p).val)
    ((finCongr (congrArg (·+1) (split_card x))).subtypeEquiv (deleted_gap_iff x p))).symm

theorem originalJ_transport (x:P) (f:ℕ→ℚ):
    (∑q:Orders (fun a b:Others x=>a.val<b.val) (Fintype.card (Others x)),f (originalJ x q))=
      ∑q:Orders (originalRel x) (Fintype.card (Near x)+Fintype.card (Far x)),f (globalJ (originalD x) (originalRel x) q) :=
  Equiv.sum_comp (deletedOrdersEquiv x).symm (fun q=>f (globalJ (originalD x) (originalRel x) q))

theorem original_stochastic_tail (x:P) (j:ℕ) (hj:j ≤ Fintype.card (Far x)):
    ((Fintype.card (Others x)-j).choose (Fintype.card (Far x)-j):ℚ)*(deletedCount x:ℚ)  ≤ 
      ((Fintype.card (Others x)).choose (Fintype.card (Far x)):ℚ)*
        ∑q:Orders (fun a b:Others x=>a.val<b.val) (Fintype.card (Others x)),if j ≤ originalJ x q then (1:ℚ) else 0 := by
  classical
  rw [originalJ_transport x (fun i=>if j ≤ i then (1:ℚ) else 0),deleted_count_eq x,←split_card x]
  exact global_stochastic_tail_all (originalD x) (originalRel x) (original_ord x) (original_crossL x) (original_crossU x) j hj

theorem original_count_decomposition (x:P):
    fullCount x=deletedCount x+
      ∑q:Orders (originalRel x) (Fintype.card (Near x)+Fintype.card (Far x)),
        globalJ (originalD x) (originalRel x) q := by
  classical
  rw [full_count_eq x,deleted_count_eq x,insertion_count]
  change (∑q:Orders (originalRel x) (Fintype.card (Near x)+Fintype.card (Far x)),
      gapNumber (lowerMark (originalD x)) (upperMark (originalD x)) q.val)=_
  simp_rw [global_gap_positive (originalD x) (originalRel x) _ (original_ord x),Finset.sum_add_distrib]
  simp

theorem original_lower_ratio_equality (x:P):
    Fintype.card P*deletedCount x=(Fintype.card P-Fintype.card (Far x))*fullCount x  ↔ 
      ∀a:Near x,∀b:Far x,¬(a.val.val<b.val.val) ∧ ¬(b.val.val<a.val.val) := by
  have HM:Fintype.card P-Fintype.card (Far x)=Fintype.card (Near x)+1:=by have H:=full_card x; omega
  rw [HM,←full_card x,original_count_decomposition x,deleted_count_eq x]
  have H:=global_lower_equality_all (originalD x) (originalRel x) (original_ord x)
    (original_crossL x) (original_crossU x) (original_irrefl x) (original_trans x)
  constructor
  · intro h
    apply H.1
    nlinarith
  · intro h
    have HH:=H.2 h
    nlinarith

theorem original_upper_ratio_equality (x:P):
    fullCount x=(Fintype.card (Far x)+1)*deletedCount x  ↔ 
      ∀a:Near x,∀b:Far x,(a.val.val<x → a.val.val<b.val.val) ∧
        (x<a.val.val → b.val.val<a.val.val) := by
  rw [original_count_decomposition x,deleted_count_eq x]
  have H:=global_upper_equality_iff (originalD x) (originalRel x) (original_ord x)
      (original_irrefl x) (original_trans x)
  constructor
  · intro h
    have HH:=H.1 (by nlinarith)
    intro a b
    exact ⟨(HH a b).1,fun ha=>(HH a b).2 (fun hlt=>hlt.not_gt ha)⟩
  · intro h
    have HH:=H.2 (fun a b=>⟨(h a b).1,fun ha=>(h a b).2 (a.property.resolve_left ha)⟩)
    nlinarith

end ChanPakOriginal
#print axioms ChanPakOriginal.originalJ_transport
#print axioms ChanPakOriginal.original_stochastic_tail
#print axioms ChanPakOriginal.original_count_decomposition
#print axioms ChanPakOriginal.original_lower_ratio_equality
#print axioms ChanPakOriginal.original_upper_ratio_equality

#print axioms ChanPakOriginal.deleted_gap_iff
#print axioms ChanPakOriginal.originalJ_actual_gap_count
