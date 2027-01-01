import Insert
import Mathlib.Data.Finset.Sort
import Mathlib.Order.Interval.Finset.Fin
namespace ChanPakShuffle
open scoped BigOperators
open ChanPakInsertion
def Gaps (M k:ℕ):= {g:Fin k→Fin (M+1) // Monotone g}
def bcount {M k:ℕ} (g:Gaps M k) (j:Fin M):ℕ :=
  (Finset.univ.filter (fun i:Fin k => (g.val i).val ≤ j.val)).card

theorem bcount_le {M k:ℕ} (g:Gaps M k) (j:Fin M):bcount g j ≤ k := by
  unfold bcount
  exact (Finset.card_filter_le _ _).trans_eq (by simp)
theorem bcount_mono {M k:ℕ} (g:Gaps M k):Monotone (bcount g) := by
  intro j l hjl
  apply Finset.card_le_card
  intro i hi
  exact Finset.mem_filter.mpr ⟨Finset.mem_univ _,(Finset.mem_filter.mp hi).2.trans hjl⟩

theorem bcount_before {M k:ℕ} (g:Gaps M k) (j:Fin M) (i:Fin k)
    (h:j.val < (g.val i).val):bcount g j ≤ i.val := by
  have H:(Finset.univ.filter (fun x:Fin k => (g.val x).val ≤ j.val))⊆Finset.Iio i := by
    intro x hx
    apply Finset.mem_Iio.mpr
    by_contra hxi
    have H1:(g.val i).val ≤ (g.val x).val:=g.property (le_of_not_gt hxi)
    have H2: (g.val x).val ≤ j.val:=(Finset.mem_filter.mp hx).2
    exact (not_le_of_gt h) (show (g.val i).val≤j.val from H1.trans H2)
  simpa [bcount] using Finset.card_le_card H

theorem bcount_after {M k:ℕ} (g:Gaps M k) (j:Fin M) (i:Fin k)
    (h:(g.val i).val ≤ j.val):i.val+1 ≤ bcount g j := by
  have H:Finset.Iic i⊆(Finset.univ.filter (fun x:Fin k => (g.val x).val ≤ j.val)) := by
    intro x hx
    have H1:(g.val x).val ≤ (g.val i).val:=g.property (Finset.mem_Iic.mp hx)
    exact Finset.mem_filter.mpr ⟨Finset.mem_univ _,(show (g.val x).val≤j.val from H1.trans h)⟩
  simpa [bcount] using Finset.card_le_card H

def posB {M k:ℕ} (g:Gaps M k) (j:Fin M):Fin (M+k) :=
  ⟨j.val+bcount g j,by have H:=bcount_le g j; have HJ:=j.isLt; omega⟩
def posC {M k:ℕ} (g:Gaps M k) (i:Fin k):Fin (M+k) :=
  ⟨i.val+(g.val i).val,by have H:=(g.val i).isLt; have HI:=i.isLt; omega⟩

theorem posB_strict {M k:ℕ} (g:Gaps M k):StrictMono (posB g) := by
  intro j l hjl
  change j.val+bcount g j < l.val+bcount g l
  have H:=bcount_mono g hjl.le
  omega

theorem posC_strict {M k:ℕ} (g:Gaps M k):StrictMono (posC g) := by
  intro i l hil
  change i.val+(g.val i).val < l.val+(g.val l).val
  have H:g.val i ≤ g.val l:=g.property hil.le
  change (g.val i).val ≤ (g.val l).val at H
  omega

theorem pos_cross {M k:ℕ} (g:Gaps M k) (j:Fin M) (i:Fin k):
    (posB g j < posC g i ↔ j.val < (g.val i).val) ∧
      (posC g i < posB g j ↔ (g.val i).val ≤ j.val) := by
  have Hb (h:j.val < (g.val i).val):posB g j < posC g i:=by
    have H:=bcount_before g j i h
    change j.val+bcount g j < i.val+(g.val i).val
    omega
  have Hc (h:(g.val i).val ≤ j.val):posC g i < posB g j:=by
    have H:=bcount_after g j i h
    change i.val+(g.val i).val < j.val+bcount g j
    omega
  exact ⟨⟨fun h=>lt_of_not_ge (fun H=>h.not_gt (Hc H)),Hb⟩,
    ⟨fun h=>le_of_not_gt (fun H=>h.not_gt (Hb H)),Hc⟩⟩

noncomputable def shuffleRank {M k:ℕ} (g:Gaps M k):Sum (Fin M) (Fin k)≃Fin (M+k) := by
  apply Equiv.ofBijective (Sum.elim (posB g) (posC g))
  apply (Fintype.bijective_iff_injective_and_card _).2
  refine ⟨?_,by simp⟩
  rintro (j|i) (l|h) he
  · exact congrArg Sum.inl ((posB_strict g).injective he)
  · have H:posB g j=posC g h:=he
    rcases lt_or_ge j.val (g.val h).val with hc|hc
    · exact False.elim (((pos_cross g j h).1.mpr hc).ne H)
    · exact False.elim (((pos_cross g j h).2.mpr hc).ne H.symm)
  · have H:posC g i=posB g l:=he
    rcases lt_or_ge l.val (g.val i).val with hc|hc
    · exact False.elim (((pos_cross g l i).1.mpr hc).ne H.symm)
    · exact False.elim (((pos_cross g l i).2.mpr hc).ne H)
  · exact congrArg Sum.inr ((posC_strict g).injective he)

theorem shuffle_inl {M k:ℕ} (g:Gaps M k) (j:Fin M):shuffleRank g (.inl j)=posB g j:=rfl
theorem shuffle_inr {M k:ℕ} (g:Gaps M k) (i:Fin k):shuffleRank g (.inr i)=posC g i:=rfl

def chainShuffle (M k:ℕ):={q:Sum (Fin M) (Fin k)≃Fin (M+k) // StrictMono (q∘Sum.inl) ∧ StrictMono (q∘Sum.inr)}

theorem shuffle_order {M k:ℕ} (g:Gaps M k):
    StrictMono (shuffleRank g∘Sum.inl) ∧ StrictMono (shuffleRank g∘Sum.inr) :=
  ⟨posB_strict g,posC_strict g⟩

end ChanPakShuffle
#print axioms ChanPakShuffle.bcount_le
#print axioms ChanPakShuffle.bcount_mono
#print axioms ChanPakShuffle.bcount_before
#print axioms ChanPakShuffle.bcount_after
#print axioms ChanPakShuffle.posB_strict
#print axioms ChanPakShuffle.posC_strict
#print axioms ChanPakShuffle.pos_cross
#print axioms ChanPakShuffle.shuffle_inl
#print axioms ChanPakShuffle.shuffle_inr
#print axioms ChanPakShuffle.shuffle_order
