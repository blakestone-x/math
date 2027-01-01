import Fiber
import Tails
namespace ChanPakShuffle
open scoped BigOperators
open ChanPakGap ChanPakInsertion

theorem filter_off_card {β:Type*} (u:Multiset (Option β)) (p:Option β→Prop) [DecidablePred p]
    (hn:¬p none):
    (u.filter p).card=((off u).filter (fun x=>p (some x))).card := by
  induction u using Multiset.induction_on with
  | empty=>simp [off]
  | cons j u ih=>
    cases j with
    | none=>simp [off,hn] at *; exact ih
    | some j=>
      simp only [off,Multiset.filterMap_cons,id,Option.map_some,Option.getD_some,
        Multiset.singleton_add,Multiset.filter_cons] at *
      split_ifs  <;> simp [ih]

def reindex {M k:ℕ} (s:Fin (M+1)):Sym (Fin (M+1)) k≃Sym (Option (Fin M)) k :=
  Sym.equivCongr (finSuccEquiv' s)

theorem reindex_filter_card {M k:ℕ} (s:Fin (M+1)) (u:Sym (Fin (M+1)) k)
    (p:Fin (M+1)→Prop) [DecidablePred p] (hs:¬p s):
    (u.val.filter p).card=(((off (reindex s u).val).filter (fun j=>p (s.succAbove j)))).card := by
  let e:=finSuccEquiv' s
  let p':Option (Fin M)→Prop:=fun v=>p (e.symm v)
  haveI:DecidablePred p':=fun v=>inferInstanceAs (Decidable (p (e.symm v)))
  have H:=filter_off_card (reindex s u).val p' (by simpa [p',e] using hs)
  change (Multiset.filter p' (u.val.map e)).card = _ at H
  rw [Multiset.filter_map,Multiset.card_map] at H
  have HF:(Multiset.filter (p'∘e) u.val)=(Multiset.filter p u.val):=Multiset.filter_congr (fun x hx=>by simp [p'])
  rw [HF] at H
  have HF₂:(Multiset.filter (fun x=>p' (some x)) (off (reindex s u).val))=(Multiset.filter (fun j=>p (s.succAbove j)) (off (reindex s u).val)):=
    Multiset.filter_congr (fun x _=>by simp [p',e])
  rw [HF₂] at H
  exact H

def caps {M k:ℕ} (s:Fin (M+1)) (ell right:Fin k→Fin (M+1)) (u:Multiset (Fin M)):Prop :=
  ∀i,(u.filter (fun j=>s.succAbove j < ell i)).card ≤ i.val ∧
    (u.filter (fun j=>right i < s.succAbove j)).card ≤ k-1-i.val

instance capsDecidable {M k:ℕ} (s:Fin (M+1)) (ell right:Fin k→Fin (M+1)) : DecidablePred (caps s ell right) := by
  intro u
  unfold caps
  infer_instance

theorem caps_downward {M k:ℕ} (s:Fin (M+1)) (ell right:Fin k→Fin (M+1)):
    ∀u v:Multiset (Fin M),u ≤ v→caps s ell right v→caps s ell right u := by
  intro u v h hv i
  exact ⟨(Multiset.card_le_card (Multiset.filter_le_filter _ h)).trans (hv i).1,
    (Multiset.card_le_card (Multiset.filter_le_filter _ h)).trans (hv i).2⟩

theorem caps_empty {M k:ℕ} (s:Fin (M+1)) (ell right:Fin k→Fin (M+1)):
    caps s ell right 0 := by intro i; simp

theorem bounded_iff_caps {M k:ℕ} (s:Fin (M+1)) (ell right:Fin k→Fin (M+1))
    (hs:∀i,ell i ≤ s ∧ s ≤ right i) (g:Gaps M k):
    boundedGaps ell right g  ↔  caps s ell right (off (reindex s (gapSym g)).val) := by
  have hL (i:Fin k):((gapSym g).val.filter (fun x=>x < ell i)).card=
    ((off (reindex s (gapSym g)).val).filter (fun j=>s.succAbove j < ell i)).card :=
    reindex_filter_card _ _ _ (not_lt_of_ge (hs i).1)
  have hU (i:Fin k):((gapSym g).val.filter (fun x=>right i < x)).card=
    ((off (reindex s (gapSym g)).val).filter (fun j=>right i < s.succAbove j)).card :=
    reindex_filter_card _ _ _ (not_lt_of_ge (hs i).2)
  unfold boundedGaps caps
  simp_rw [←hL,←hU,←prefix_cap_iff,←suffix_cap_iff]

def markedCount {M k:ℕ} (s:Fin (M+1)) (g:Gaps M k):ℕ :=
  (Finset.univ.filter (fun i:Fin k=>g.val i=s)).card

theorem markedCount_multiset {M k:ℕ} (s:Fin (M+1)) (g:Gaps M k):
    markedCount s g=central (reindex s (gapSym g)).val := by
  unfold markedCount central
  change _=((gapSym g).val.map (finSuccEquiv' s)).count none
  rw [←finSuccEquiv'_at s,Multiset.count_map_eq_count' _ _ (finSuccEquiv' s).injective]
  rw [Multiset.count_eq_card_filter_eq]
  simpa [eq_comm] using (card_filter_ofFn g.val (fun x=>x=s)).symm

theorem upperCount_split {M k:ℕ} (s:Fin (M+1)) (g:Gaps M k):
    upperCount s g=lowerCount s g+markedCount s g := by
  unfold upperCount lowerCount markedCount
  have H:(Finset.univ.filter (fun i:Fin k=>g.val i ≤ s))=
      (Finset.univ.filter (fun i:Fin k=>g.val i < s))∪(Finset.univ.filter (fun i:Fin k=>g.val i=s)):=by
    ext i; simp [le_iff_lt_or_eq]
  rw [H,Finset.card_union_of_disjoint]
  apply Finset.disjoint_left.mpr
  intro i h1 h2
  have hlt: g.val i < s:=(Finset.mem_filter.mp h1).2
  have he:g.val i=s:=(Finset.mem_filter.mp h2).2
  exact hlt.ne he

theorem gap_count_exact {M k:ℕ} (s:Fin (M+1)) (g:Gaps M k):
    @Fintype.card {t:Fin (M+k+1) // validGap (DL s) (DU s) (shuffleRank g) t}
      (gapFintype (shuffleRank g))=1+markedCount s g := by
  classical
  let lo:Fin (M+k+1):=⟨s.val+lowerCount s g,by
    have H:=Finset.card_filter_le Finset.univ (fun i:Fin k=>g.val i < s)
    simp at H; change lowerCount s g≤k at H; have HS:=s.isLt; omega⟩
  let hi:Fin (M+k+1):=⟨s.val+upperCount s g,by
    have H:=Finset.card_filter_le Finset.univ (fun i:Fin k=>g.val i ≤ s)
    simp at H; change upperCount s g≤k at H; have HS:=s.isLt; omega⟩
  have H:(Finset.univ.filter (fun t:Fin (M+k+1)=>validGap (DL s) (DU s) (shuffleRank g) t))=Finset.Icc lo hi:=by
    ext t
    simp only [Finset.mem_filter,Finset.mem_univ,true_and,Finset.mem_Icc,gap_bounds]
    rfl
  rw [Fintype.card_subtype,H,Fin.card_Icc]
  change s.val+upperCount s g+1-(s.val+lowerCount s g)=1+markedCount s g
  rw [upperCount_split]
  omega

end ChanPakShuffle
#print axioms ChanPakShuffle.filter_off_card
#print axioms ChanPakShuffle.reindex_filter_card
#print axioms ChanPakShuffle.caps_downward
#print axioms ChanPakShuffle.caps_empty
#print axioms ChanPakShuffle.bounded_iff_caps
#print axioms ChanPakShuffle.markedCount_multiset
#print axioms ChanPakShuffle.upperCount_split
#print axioms ChanPakShuffle.gap_count_exact
