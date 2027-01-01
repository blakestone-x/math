import LowerEquality
import OrderExists
namespace ChanPakShuffle
open scoped BigOperators
open ChanPakInsertion
variable {B C:Type*} [Fintype B] [Fintype C]

theorem markedCount_eq_iff {M k:ℕ} (s:Fin (M+1)) (g:Gaps M k):
    markedCount s g=k ↔ ∀i,g.val i=s := by
  unfold markedCount
  simpa using (Finset.card_filter_eq_iff (s:=(Finset.univ:Finset (Fin k))) (p:=fun i=>g.val i=s))

theorem shuffle_central_iff {M k:ℕ} (s:Fin (M+1)) (q:chainShuffle M k):
    markedCount s (recoverGaps q)=k ↔
      ∀j:Fin M,∀i:Fin k,
        (j.val<s.val → q.val (.inl j)<q.val (.inr i)) ∧
        (s.val≤j.val → q.val (.inr i)<q.val (.inl j)) := by
  rw [markedCount_eq_iff]
  constructor
  · intro H j i
    constructor
    · intro h
      exact (recover_cross q j i).2 (by rw [H i]; exact h)
    · intro h
      have hn:¬q.val (.inl j)<q.val (.inr i):=fun hlt=>by
        have HH:=(recover_cross q j i).1 hlt
        rw [H i] at HH
        omega
      exact lt_of_le_of_ne (le_of_not_gt hn) (fun he=>Sum.inr_ne_inl (q.val.injective he))
  · intro H i
    apply Fin.ext
    by_contra hn
    rcases lt_or_gt_of_ne hn with h|h
    · let j:Fin M:=⟨((recoverGaps q).val i).val,by have HS:=s.isLt; omega⟩
      have HH:=(recover_cross q j i).1 ((H j i).1 h)
      exact (lt_irrefl _) HH
    · let j:Fin M:=⟨s.val,by have HG:=((recoverGaps q).val i).isLt; omega⟩
      have HH:= (H j i).2 le_rfl
      exact HH.not_gt ((recover_cross q j i).2 h)

theorem globalJ_eq_iff (D:B → Prop) (r:Sum B C → Sum B C → Prop)
    (hord:∀x y,D x  →  ¬D y  →  r (.inl x) (.inl y))
    (q:Orders r (Fintype.card B+Fintype.card C)):
    globalJ D r q=Fintype.card C ↔
      ∀x:B,∀y:C,(D x → q.val (.inl x)<q.val (.inr y))∧
        (¬D x → q.val (.inr y)<q.val (.inl x)) := by
  let e:=internalOrdersEquiv r
  obtain ⟨⟨b,c,p⟩,rfl⟩:=e.symm.surjective q
  change globalJ D r (denormalize r b c p)=Fintype.card C ↔ _
  rw [globalJ_denormalize D r b c hord p]
  have HH:fiberGaps (lowerCap (normalizedRel r b.val c.val)) (upperCap (normalizedRel r b.val c.val))
      (actual_fiber_equiv _ (normalized_internalB r b c) (normalized_internalC r b c) p)=recoverGaps p.val := by
    unfold fiberGaps
    congr 1
    apply Subtype.ext
    exact actual_fiber_equiv_rank _ (normalized_internalB r b c) (normalized_internalC r b c) p
  unfold J
  rw [HH,shuffle_central_iff]
  constructor
  · intro H x y
    have Hx:=boundaryRank_iff D r b hord x
    exact ⟨fun hx=>(H (b.val x) (c.val y)).1 (Hx.mp hx),
      fun hx=>(H (b.val x) (c.val y)).2 (not_lt.mp (fun ht=>hx (Hx.mpr ht)))⟩
  · intro H j i
    have Hx:=boundaryRank_iff D r b hord (b.val.symm j)
    constructor
    · intro hj
      have Hd:D (b.val.symm j):=Hx.mpr (by simpa using hj)
      have HH:=(H (b.val.symm j) (c.val.symm i)).1 Hd
      change p.val.val (.inl (b.val (b.val.symm j)))<p.val.val (.inr (c.val (c.val.symm i))) at HH
      simpa using HH
    · intro hj
      have Hd:¬D (b.val.symm j):=fun h=>by
        have HH:=Hx.mp h
        simp at HH
        exact (not_lt_of_ge hj) HH
      have HH:=(H (b.val.symm j) (c.val.symm i)).2 Hd
      change p.val.val (.inr (c.val (c.val.symm i)))<p.val.val (.inl (b.val (b.val.symm j))) at HH
      simpa using HH

theorem global_upper_mean_iff (D:B → Prop) (r:Sum B C → Sum B C → Prop)
    (hord:∀x y,D x  →  ¬D y  →  r (.inl x) (.inl y)):
    (∑q:Orders r (Fintype.card B+Fintype.card C),globalJ D r q)=
      Fintype.card C*Fintype.card (Orders r (Fintype.card B+Fintype.card C)) ↔
      ∀q:Orders r (Fintype.card B+Fintype.card C),globalJ D r q=Fintype.card C := by
  classical
  have Hc:(∑q:Orders r (Fintype.card B+Fintype.card C),Fintype.card C)=
      Fintype.card C*Fintype.card (Orders r (Fintype.card B+Fintype.card C)):=by simp [mul_comm]
  rw [←Hc]
  constructor
  · intro h q
    by_contra hn
    have H:=Finset.sum_lt_sum (fun a _=>globalJ_le D r hord a)
      ⟨q,Finset.mem_univ _,lt_of_le_of_ne (globalJ_le D r hord q) hn⟩
    exact H.ne h
  · intro h
    simp_rw [h]

theorem global_upper_equality_iff (D:B → Prop) (r:Sum B C → Sum B C → Prop)
    (hord:∀x y,D x  →  ¬D y  →  r (.inl x) (.inl y))
    (hir:∀x,¬r x x) (htr:∀x y z,r x y  →  r y z  →  r x z):
    (∑q:Orders r (Fintype.card B+Fintype.card C),globalJ D r q)=
      Fintype.card C*Fintype.card (Orders r (Fintype.card B+Fintype.card C)) ↔
      ∀x:B,∀y:C,(D x → r (.inl x) (.inr y))∧(¬D x → r (.inr y) (.inl x)) := by
  rw [global_upper_mean_iff D r hord]
  constructor
  · intro H x y
    constructor
    · intro hx
      by_contra hn
      obtain ⟨q,hq⟩:=orders_with_pair r hir htr (.inr y) (.inl x) Sum.inr_ne_inl hn
      let q':Orders r (Fintype.card B+Fintype.card C):=⟨q.val.trans (finCongr Fintype.card_sum),fun _ _ h=>q.property _ _ h⟩
      have hq':q'.val (.inr y)<q'.val (.inl x):=by
        exact hq
      have HH:=(globalJ_eq_iff D r hord q').1 (H q')
      exact hq'.not_gt ((HH x y).1 hx)
    · intro hx
      by_contra hn
      obtain ⟨q,hq⟩:=orders_with_pair r hir htr (.inl x) (.inr y) Sum.inl_ne_inr hn
      let q':Orders r (Fintype.card B+Fintype.card C):=⟨q.val.trans (finCongr Fintype.card_sum),fun _ _ h=>q.property _ _ h⟩
      have hq':q'.val (.inl x)<q'.val (.inr y):=by unfold q'; simp; exact hq
      have HH:=(globalJ_eq_iff D r hord q').1 (H q')
      exact hq'.not_gt ((HH x y).2 hx)
  · intro H q
    apply (globalJ_eq_iff D r hord q).2
    intro x y
    exact ⟨fun hx=>q.property _ _ ((H x y).1 hx),fun hx=>q.property _ _ ((H x y).2 hx)⟩

end ChanPakShuffle
#print axioms ChanPakShuffle.markedCount_eq_iff
#print axioms ChanPakShuffle.shuffle_central_iff
#print axioms ChanPakShuffle.globalJ_eq_iff
#print axioms ChanPakShuffle.global_upper_mean_iff
#print axioms ChanPakShuffle.global_upper_equality_iff
