import GapSym
namespace ChanPakShuffle
open scoped BigOperators
open ChanPakInsertion

def fiberRel {M k:ℕ} (ell right:Fin k→Fin (M+1)):Sum (Fin M) (Fin k)→Sum (Fin M) (Fin k)→Prop
| .inl j,.inl l=>j<l
| .inr i,.inr h=>i<h
| .inl j,.inr i=>j.val<(ell i).val
| .inr i,.inl j=>(right i).val≤j.val

def boundedGaps {M k:ℕ} (ell right:Fin k→Fin (M+1)) (g:Gaps M k):Prop :=
  ∀i,ell i≤g.val i ∧ g.val i≤right i

theorem fiber_valid_iff {M k:ℕ} (ell right:Fin k→Fin (M+1)) (g:Gaps M k):
    validRank (fiberRel ell right) (shuffleRank g)↔boundedGaps ell right g := by
  constructor
  · intro H i
    constructor
    · by_contra hn
      have hlt:g.val i<ell i:=lt_of_not_ge hn
      let j:Fin M:=⟨(g.val i).val,by have H:=(ell i).isLt; omega⟩
      have Hr:fiberRel ell right (.inl j) (.inr i):=hlt
      have HH:=H _ _ Hr
      rw [shuffle_inl,shuffle_inr,(pos_cross g j i).1] at HH
      exact (lt_irrefl _) HH
    · by_contra hn
      have hlt:right i<g.val i:=lt_of_not_ge hn
      let j:Fin M:=⟨(right i).val,by have H:=(g.val i).isLt; omega⟩
      have Hr:fiberRel ell right (.inr i) (.inl j):=le_rfl
      have HH:=H _ _ Hr
      rw [shuffle_inr,shuffle_inl,(pos_cross g j i).2] at HH
      exact hlt.not_ge HH
  · intro H x y h
    rcases x with j|i <;> rcases y with l|h'
    · exact posB_strict g h
    · rw [shuffle_inl,shuffle_inr,(pos_cross g j h').1]
      exact (show j.val<(ell h').val from h).trans_le (H h').1
    · rw [shuffle_inr,shuffle_inl,(pos_cross g l i).2]
      exact (show (g.val i).val≤(right i).val from (H i).2).trans h
    · exact posC_strict g h

set_option maxHeartbeats 1000000 in
noncomputable def fiberEquiv {M k:ℕ} (ell right:Fin k→Fin (M+1)):
    {g:Gaps M k // boundedGaps ell right g} ≃ Orders (fiberRel ell right) (M+k) where
  toFun g:=⟨shuffleRank g.val,(fiber_valid_iff ell right g.val).2 g.property⟩
  invFun q:=by
    let z:chainShuffle M k:=⟨q.val,fun j l h=>q.property _ _ h,fun i h hi=>q.property _ _ hi⟩
    let g:=recoverGaps z
    exact ⟨g,(fiber_valid_iff ell right g).1 ((shuffle_recover z).symm ▸ q.property)⟩
  left_inv g:=Subtype.ext (recover_shuffle g.val)
  right_inv q:=Subtype.ext (shuffle_recover ⟨q.val,fun j l h=>q.property _ _ h,fun i h hi=>q.property _ _ hi⟩)

def DL {M k:ℕ} (s:Fin (M+1)):Sum (Fin M) (Fin k)→Prop
| .inl j=>j.val<s.val
| .inr _=>False

def DU {M k:ℕ} (s:Fin (M+1)):Sum (Fin M) (Fin k)→Prop
| .inl j=>s.val≤j.val
| .inr _=>False

def lowerCount {M k:ℕ} (s:Fin (M+1)) (g:Gaps M k):ℕ:=
  (Finset.univ.filter (fun i:Fin k=>g.val i<s)).card
def upperCount {M k:ℕ} (s:Fin (M+1)) (g:Gaps M k):ℕ:=
  (Finset.univ.filter (fun i:Fin k=>g.val i≤s)).card

theorem lower_le_upper {M k:ℕ} (s:Fin (M+1)) (g:Gaps M k):
    lowerCount s g≤upperCount s g :=
  Finset.card_le_card (fun _ hi=>Finset.mem_filter.mpr ⟨Finset.mem_univ _,(Finset.mem_filter.mp hi).2.le⟩)

theorem gap_bounds {M k:ℕ} (s:Fin (M+1)) (g:Gaps M k) (t:Fin (M+k+1)):
    validGap (DL s) (DU s) (shuffleRank g) t ↔
      s.val+lowerCount s g≤t.val ∧ t.val≤s.val+upperCount s g := by
  have Hlow (j:Fin M) (hj:j.val<s.val):bcount g j≤lowerCount s g:=
    Finset.card_le_card (fun i hi=>Finset.mem_filter.mpr ⟨Finset.mem_univ _,(Finset.mem_filter.mp hi).2.trans_lt hj⟩)
  have Hup (j:Fin M) (hj:s.val≤j.val):upperCount s g≤bcount g j:=
    Finset.card_le_card (fun i hi=>Finset.mem_filter.mpr ⟨Finset.mem_univ _,(show (g.val i).val≤s.val from (Finset.mem_filter.mp hi).2).trans hj⟩)
  constructor
  · rintro ⟨hL,hU⟩
    constructor
    · by_cases hs:s.val=0
      · have H0:lowerCount s g=0:=by unfold lowerCount; apply Finset.card_eq_zero.mpr; ext i; simp [show s=0 from Fin.ext hs]
        omega
      · let j:Fin M:=⟨s.val-1,by have H:=s.isLt; omega⟩
        have hj:j.val<s.val:=by dsimp [j]; omega
        have H:=hL (.inl j) hj
        rw [shuffle_inl] at H
        change j.val+bcount g j<t.val at H
        have He:bcount g j=lowerCount s g:=by
          unfold bcount lowerCount
          congr 1; ext i; simp only [Finset.mem_filter,Finset.mem_univ,true_and]
          change (g.val i).val≤s.val-1 ↔ (g.val i).val<s.val
          omega
        rw [He] at H
        change s.val-1+lowerCount s g<t.val at H
        omega
    · by_cases hs:s.val=M
      · have He:upperCount s g=k:=by
          unfold upperCount
          rw [show (Finset.univ.filter (fun i:Fin k=>g.val i≤s))=Finset.univ by
            ext i; simp only [Finset.mem_filter,Finset.mem_univ,true_and,iff_true]
            have H:=(g.val i).isLt
            change (g.val i).val≤s.val; omega]
          simp
        have H:=t.isLt
        rw [hs,He]; omega
      · let j:Fin M:=⟨s.val,by have H:=s.isLt; omega⟩
        have H:=hU (.inl j) (by exact le_rfl)
        rw [shuffle_inl] at H
        change t.val≤s.val+bcount g j at H
        have He:bcount g j=upperCount s g:=rfl
        rwa [He] at H
  · rintro ⟨hl,hu⟩
    constructor
    · rintro (j|i) hj
      · rw [shuffle_inl]
        change j.val+bcount g j<t.val
        have H:=Hlow j hj
        change j.val<s.val at hj
        omega
      · exact False.elim hj
    · rintro (j|i) hj
      · rw [shuffle_inl]
        change t.val≤j.val+bcount g j
        have H:=Hup j hj
        change s.val≤j.val at hj
        omega
      · exact False.elim hj

end ChanPakShuffle
#print axioms ChanPakShuffle.fiber_valid_iff
#print axioms ChanPakShuffle.lower_le_upper
#print axioms ChanPakShuffle.gap_bounds
