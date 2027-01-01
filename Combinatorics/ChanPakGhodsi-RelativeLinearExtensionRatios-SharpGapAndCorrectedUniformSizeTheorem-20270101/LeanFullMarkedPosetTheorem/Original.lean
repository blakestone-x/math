import Degenerate
import Mathlib.Logic.Equiv.Option
namespace ChanPakOriginal
open scoped BigOperators
open ChanPakInsertion ChanPakShuffle

variable {P:Type*} [PartialOrder P] [Fintype P]

abbrev Others (x:P):= {y:P // y≠x}
abbrev Near (x:P):= {a:Others x // a.val<x∨x<a.val}
abbrev Far (x:P):= {a:Others x // ¬(a.val<x∨x<a.val)}

noncomputable instance othersFintype (x:P):Fintype (Others x):=Fintype.ofFinite _
noncomputable instance nearFintype (x:P):Fintype (Near x):=Fintype.ofFinite _
noncomputable instance farFintype (x:P):Fintype (Far x):=Fintype.ofFinite _

noncomputable def splitNear (x:P):Sum (Near x) (Far x)≃Others x := by
  classical
  exact Equiv.sumCompl (fun a:Others x=>a.val<x∨x<a.val)

def originalD (x:P) (a:Near x):Prop := a.val.val<x

noncomputable def originalRel (x:P) (a b:Sum (Near x) (Far x)):Prop :=
  (splitNear x a).val<(splitNear x b).val

omit [Fintype P] in
theorem original_ord (x:P):
    ∀a b,originalD x a → ¬originalD x b → originalRel x (.inl a) (.inl b) := by
  intro a b ha hb
  exact ha.trans (b.property.resolve_left hb)

omit [Fintype P] in
theorem original_crossL (x:P):
    ∀a b,originalRel x (.inl a) (.inr b) → originalD x a := by
  intro a b h
  by_contra hn
  have H:x<a.val.val:=a.property.resolve_left hn
  exact b.property (Or.inr (H.trans h))

omit [Fintype P] in
theorem original_crossU (x:P):
    ∀a b,originalRel x (.inr b) (.inl a) → ¬originalD x a := by
  intro a b h ha
  exact b.property (Or.inl (h.trans ha))

omit [Fintype P] in
theorem original_irrefl (x:P):∀a,¬originalRel x a a := fun a=>lt_irrefl ((splitNear x a).val)
omit [Fintype P] in
theorem original_trans (x:P):∀a b c,originalRel x a b → originalRel x b c → originalRel x a c :=
  fun _ _ _ h₁ h₂=>h₁.trans h₂

noncomputable def fullRelabel (x:P):Option (Sum (Near x) (Far x))≃P := by
  classical
  exact (Equiv.optionCongr (splitNear x)).trans (Equiv.optionSubtypeNe x)

omit [Fintype P] in
theorem fullRelabel_relation (x:P) (a b:Option (Sum (Near x) (Far x))):
    markedRel (originalRel x) (lowerMark (originalD x)) (upperMark (originalD x)) a b ↔
      fullRelabel x a<fullRelabel x b := by
  cases a <;> cases b
  · change False ↔ x<x
    exact (iff_false_intro (lt_irrefl _)).symm
  · rename_i b
    rcases b with y|z
    · change ¬(y.val.val<x)↔x<y.val.val
      exact ⟨fun hy=>y.property.resolve_left hy,fun hy hn=>hy.not_gt hn⟩
    · change False↔x<z.val.val
      exact ⟨False.elim,fun h=>z.property (Or.inr h)⟩
  · rename_i a
    rcases a with y|z
    · rfl
    · change False↔z.val.val<x
      exact ⟨False.elim,fun h=>z.property (Or.inl h)⟩
  · rfl

noncomputable def ordersRelabel {α β:Type*} (e:α≃β) (r:α→α→Prop) (s:β→β→Prop)
    (h:∀x y,r x y↔s (e x) (e y)) (n:ℕ):
    Orders r n ≃ Orders s n where
  toFun q:=⟨e.symm.trans q.val,by
    intro x y hx
    apply q.property
    apply (h _ _).2
    simpa using hx⟩
  invFun q:=⟨e.trans q.val,fun x y hx=>q.property _ _ ((h _ _).1 hx)⟩
  left_inv q:=by apply Subtype.ext; apply Equiv.ext; intro x; simp
  right_inv q:=by apply Subtype.ext; apply Equiv.ext; intro x; simp

theorem split_card (x:P):
    Fintype.card (Near x)+Fintype.card (Far x)=Fintype.card (Others x) := by
  rw [←Fintype.card_sum,Fintype.card_congr (splitNear x)]

theorem full_card (x:P):
    Fintype.card (Near x)+Fintype.card (Far x)+1=Fintype.card P := by
  rw [←Fintype.card_sum,←Fintype.card_option,Fintype.card_congr (fullRelabel x)]

def rankSizeEquiv {α:Type*} (r:α→α→Prop) {m n:ℕ} (h:m=n): Orders r m≃Orders r n where
  toFun q:=⟨q.val.trans (finCongr h),fun x y hxy=>q.property _ _ hxy⟩
  invFun q:=⟨q.val.trans (finCongr h).symm,fun x y hxy=>q.property _ _ hxy⟩
  left_inv q:=by apply Subtype.ext; apply Equiv.ext; intro x; simp
  right_inv q:=by apply Subtype.ext; apply Equiv.ext; intro x; simp

noncomputable def fullOrdersEquiv (x:P):
    Orders (markedRel (originalRel x) (lowerMark (originalD x)) (upperMark (originalD x)))
      (Fintype.card (Near x)+Fintype.card (Far x)+1) ≃
    Orders (fun a b:P=>a<b) (Fintype.card P) :=
  (ordersRelabel (fullRelabel x) _ _ (fullRelabel_relation x) _).trans (rankSizeEquiv _ (full_card x))

noncomputable def deletedOrdersEquiv (x:P):
    Orders (originalRel x) (Fintype.card (Near x)+Fintype.card (Far x)) ≃
    Orders (fun a b:Others x=>a.val<b.val) (Fintype.card (Others x)) :=
  (ordersRelabel (splitNear x) (originalRel x) (fun a b:Others x=>a.val<b.val) (fun _ _=>Iff.rfl) _).trans
    (rankSizeEquiv _ (split_card x))

theorem deleted_rank_val (x:P) (q:Orders (originalRel x) (Fintype.card (Near x)+Fintype.card (Far x)))
    (a:Sum (Near x) (Far x)):
    ((deletedOrdersEquiv x q).val (splitNear x a)).val=(q.val a).val := by
  change (q.val ((splitNear x).symm (splitNear x a))).val=(q.val a).val
  rw [Equiv.symm_apply_apply]

noncomputable def fullCount (_x:P):ℕ :=
  Fintype.card (Orders (fun a b:P=>a<b) (Fintype.card P))
noncomputable def deletedCount (x:P):ℕ :=
  Fintype.card (Orders (fun a b:Others x=>a.val<b.val) (Fintype.card (Others x)))

theorem full_count_eq (x:P):fullCount x=Fintype.card (Orders
    (markedRel (originalRel x) (lowerMark (originalD x)) (upperMark (originalD x)))
      (Fintype.card (Near x)+Fintype.card (Far x)+1)) :=
  (Fintype.card_congr (fullOrdersEquiv x)).symm

theorem deleted_count_eq (x:P):deletedCount x=Fintype.card (Orders
    (originalRel x) (Fintype.card (Near x)+Fintype.card (Far x))) :=
  (Fintype.card_congr (deletedOrdersEquiv x)).symm

theorem exact_marked_ratio_bounds (x:P):
    Fintype.card P*deletedCount x ≤ (Fintype.card P-Fintype.card (Far x))*fullCount x ∧
    fullCount x ≤ (Fintype.card (Far x)+1)*deletedCount x := by
  have H:=global_insertion_bounds_all (originalD x) (originalRel x) (original_ord x) (original_crossL x) (original_crossU x)
  rw [←full_count_eq x,←deleted_count_eq x,full_card x] at H
  have HC:=full_card x
  have HM:Fintype.card (Near x)+1=Fintype.card P-Fintype.card (Far x):=by omega
  rwa [HM] at H

end ChanPakOriginal
#print axioms ChanPakOriginal.original_ord
#print axioms ChanPakOriginal.original_crossL
#print axioms ChanPakOriginal.original_crossU
#print axioms ChanPakOriginal.original_irrefl
#print axioms ChanPakOriginal.original_trans
#print axioms ChanPakOriginal.fullRelabel_relation
#print axioms ChanPakOriginal.split_card
#print axioms ChanPakOriginal.full_card
#print axioms ChanPakOriginal.full_count_eq
#print axioms ChanPakOriginal.deleted_count_eq
#print axioms ChanPakOriginal.exact_marked_ratio_bounds

#print axioms ChanPakOriginal.deleted_rank_val
