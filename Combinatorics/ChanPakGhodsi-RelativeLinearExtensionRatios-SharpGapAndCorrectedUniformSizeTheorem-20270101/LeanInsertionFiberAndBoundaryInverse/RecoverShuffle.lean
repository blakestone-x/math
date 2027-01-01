import Shuffle
namespace ChanPakShuffle
open scoped BigOperators
open ChanPakInsertion
def recoverGaps {M k:ℕ} (q:chainShuffle M k):Gaps M k := by
  let f:Fin k→Fin (M+1):=fun i=>⟨(Finset.univ.filter (fun j:Fin M=>q.val (.inl j)<q.val (.inr i))).card,
    by have H:=Finset.card_filter_le (s:=(Finset.univ:Finset (Fin M))) (fun j=>q.val (.inl j)<q.val (.inr i)); simp at H; omega⟩
  refine ⟨f,?_⟩
  intro i h hih
  change (Finset.univ.filter (fun j:Fin M=>q.val (.inl j)<q.val (.inr i))).card ≤
    (Finset.univ.filter (fun j:Fin M=>q.val (.inl j)<q.val (.inr h))).card
  apply Finset.card_le_card
  intro j hj
  exact Finset.mem_filter.mpr ⟨Finset.mem_univ _,(Finset.mem_filter.mp hj).2.trans_le (q.property.2.monotone hih)⟩

theorem recover_cross {M k:ℕ} (q:chainShuffle M k) (j:Fin M) (i:Fin k):
    q.val (.inl j)<q.val (.inr i)↔j.val<((recoverGaps q).val i).val := by
  change q.val (.inl j)<q.val (.inr i) ↔ j.val<(Finset.univ.filter (fun l:Fin M=>q.val (.inl l)<q.val (.inr i))).card
  constructor
  · intro h
    have H:Finset.Iic j⊆(Finset.univ.filter (fun l:Fin M=>q.val (.inl l)<q.val (.inr i))) := by
      intro l hl
      exact Finset.mem_filter.mpr ⟨Finset.mem_univ _,(q.property.1.monotone (Finset.mem_Iic.mp hl)).trans_lt h⟩
    have Hc:=Finset.card_le_card H
    simp at Hc
    omega
  · intro h
    by_contra hn
    have H:(Finset.univ.filter (fun l:Fin M=>q.val (.inl l)<q.val (.inr i)))⊆Finset.Iio j := by
      intro l hl
      apply Finset.mem_Iio.mpr
      by_contra hlj
      have HH:=q.property.1.monotone (le_of_not_gt hlj)
      exact hn (HH.trans_lt (Finset.mem_filter.mp hl).2)
    have Hc:=Finset.card_le_card H
    simp at Hc
    omega

theorem rank_count_before {β:Type*} [Fintype β] {n:ℕ} (q:β≃Fin n) (x:β):
    (Finset.univ.filter (fun y:β=>q y<q x)).card=(q x).val := by
  classical
  have H:(Finset.univ.filter (fun y:β=>q y<q x)).map q.toEmbedding=Finset.Iio (q x) := by
    ext t
    simp only [Finset.mem_map,Finset.mem_filter,Finset.mem_univ,true_and,Equiv.toEmbedding_apply,Finset.mem_Iio]
    constructor
    · rintro ⟨y,hy,rfl⟩; exact hy
    · intro ht; exact ⟨q.symm t,by simpa using ht,q.apply_symm_apply _⟩
  rw [←Fin.card_Iio,←H,Finset.card_map]

theorem rank_eq_of_order {β:Type*} [Fintype β] {n:ℕ} (q p:β≃Fin n)
    (h:∀x y,q x<q y↔p x<p y):q=p := by
  classical
  apply Equiv.ext
  intro x
  apply Fin.ext
  rw [←rank_count_before q x,←rank_count_before p x]
  congr 1
  ext y
  simp [h]

theorem shuffle_recover {M k:ℕ} (q:chainShuffle M k):
    shuffleRank (recoverGaps q)=q.val := by
  apply rank_eq_of_order
  rintro (j|i) (l|h)
  · rw [shuffle_inl,shuffle_inl]
    exact ((posB_strict _).lt_iff_lt).trans q.property.1.lt_iff_lt.symm
  · rw [shuffle_inl,shuffle_inr]
    exact (pos_cross _ _ _).1.trans (recover_cross q _ _).symm
  · rw [shuffle_inr,shuffle_inl]
    rw [(pos_cross _ _ _).2]
    have hne:q.val (Sum.inr i)≠q.val (Sum.inl l):=fun H=>Sum.inr_ne_inl (q.val.injective H)
    rw [←not_lt]
    rw [←recover_cross q l i]
    exact ⟨fun h=>lt_of_le_of_ne (le_of_not_gt h) hne,fun h=>h.not_gt⟩
  · rw [shuffle_inr,shuffle_inr]
    exact ((posC_strict _).lt_iff_lt).trans q.property.2.lt_iff_lt.symm

theorem recover_shuffle {M k:ℕ} (g:Gaps M k):
    recoverGaps ⟨shuffleRank g,shuffle_order g⟩=g := by
  apply Subtype.ext
  funext i
  apply Fin.ext
  change (Finset.univ.filter (fun j:Fin M=>shuffleRank g (.inl j)<shuffleRank g (.inr i))).card=(g.val i).val
  simp_rw [shuffle_inl,shuffle_inr,(pos_cross g _ i).1]
  have H:(Finset.univ.filter (fun j:Fin M=>j.val<(g.val i).val)).card=(g.val i).val := by
    let e:(Fin (g.val i).val) ≃ {j:Fin M // j.val<(g.val i).val} := by
      refine ⟨fun j=>⟨⟨j.val,by have H:=(g.val i).isLt; have HJ:=j.isLt; omega⟩,j.isLt⟩,
        fun j=>⟨j.val.val,j.property⟩,fun j=>Fin.ext rfl,fun j=>Subtype.ext (Fin.ext rfl)⟩
    rw [←Fintype.card_subtype,←Fintype.card_congr e,Fintype.card_fin]
  exact H

noncomputable def gapShuffleEquiv (M k:ℕ):Gaps M k≃chainShuffle M k where
  toFun g:=⟨shuffleRank g,shuffle_order g⟩
  invFun:=recoverGaps
  left_inv:=recover_shuffle
  right_inv q:=Subtype.ext (shuffle_recover q)

end ChanPakShuffle
#print axioms ChanPakShuffle.recover_cross
#print axioms ChanPakShuffle.rank_count_before
#print axioms ChanPakShuffle.rank_eq_of_order
#print axioms ChanPakShuffle.shuffle_recover
#print axioms ChanPakShuffle.recover_shuffle
