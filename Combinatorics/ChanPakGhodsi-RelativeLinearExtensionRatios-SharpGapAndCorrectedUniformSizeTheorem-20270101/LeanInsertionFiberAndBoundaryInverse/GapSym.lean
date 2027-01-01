import RecoverShuffle
import Mathlib.Data.Sym.Card
import Mathlib.Data.Multiset.Sort
import Mathlib.Data.List.OfFn
namespace ChanPakShuffle
open scoped BigOperators
open ChanPakInsertion

def gapSym {M k:ℕ} (g:Gaps M k):Sym (Fin (M+1)) k :=
  ⟨(List.ofFn g.val:Multiset (Fin (M+1))),by simp⟩

def symGap {M k:ℕ} (u:Sym (Fin (M+1)) k):Gaps M k := by
  let l:=u.val.sort
  have hl:l.length=k:=by simp [l]
  refine ⟨fun i=>l.get (Fin.cast hl.symm i),?_⟩
  intro i j hij
  apply (List.sortedLE_iff_monotone_get.mp (Multiset.pairwise_sort _ _).sortedLE)
  exact hij

theorem symGap_inverse {M k:ℕ} (u:Sym (Fin (M+1)) k):gapSym (symGap u)=u := by
  apply Sym.coe_injective
  change (List.ofFn (fun i=>u.val.sort.get (Fin.cast _ i)):Multiset (Fin (M+1)))=u.val
  have H:(List.ofFn (fun i:Fin k=>u.val.sort.get (Fin.cast (by simp) i)))=u.val.sort:=by
    apply List.ext_get
    · simp
    · intro n h₁ h₂
      rw [List.get_ofFn]
      rfl
  rw [H,Multiset.sort_eq]

theorem gapSym_inverse {M k:ℕ} (g:Gaps M k):symGap (gapSym g)=g := by
  apply Subtype.ext
  funext i
  have H:((List.ofFn g.val:Multiset (Fin (M+1))).sort)=List.ofFn g.val:=by
    rw [Multiset.coe_sort,List.mergeSort_eq_self]
    exact (List.sortedLE_ofFn_iff.mpr g.property).pairwise
  change ((List.ofFn g.val:Multiset (Fin (M+1))).sort).get (Fin.cast _ i)=g.val i
  simp only [List.get_eq_getElem]
  simp [H]

def gapsSymEquiv (M k:ℕ):Gaps M k≃Sym (Fin (M+1)) k where
  toFun:=gapSym
  invFun:=symGap
  left_inv:=gapSym_inverse
  right_inv:=symGap_inverse

theorem card_filter_ofFn {β:Type*} {k:ℕ} (f:Fin k→β) (p:β→Prop) [DecidablePred p]:
    ((List.ofFn f:Multiset β).filter p).card=(Finset.univ.filter (fun i:Fin k=>p (f i))).card := by
  induction k with
  | zero=>simp
  | succ k ih=>
    rw [List.ofFn_succ]
    change ((f 0 ::ₘ (List.ofFn (fun i:Fin k=>f i.succ):Multiset β)).filter p).card = _
    rw [Multiset.filter_cons,Finset.card_filter]
    rw [Fin.sum_univ_succ]
    split_ifs <;> (rw [Multiset.card_add,ih,Finset.card_filter]; simp)

theorem prefix_cap_iff {M k:ℕ} (g:Gaps M k) (i:Fin k) (a:Fin (M+1)):
    a ≤ g.val i  ↔  ((gapSym g).val.filter (fun x=>x < a)).card ≤ i.val := by
  change a ≤ g.val i  ↔  ((List.ofFn g.val:Multiset (Fin (M+1))).filter (fun x=>x < a)).card ≤ i.val
  rw [card_filter_ofFn]
  constructor
  · intro h
    have H:(Finset.univ.filter (fun j:Fin k=>g.val j < a))⊆Finset.Iio i := by
      intro j hj
      apply Finset.mem_Iio.mpr
      by_contra hn
      exact (not_lt_of_ge (h.trans (g.property (le_of_not_gt hn)))) (Finset.mem_filter.mp hj).2
    simpa using Finset.card_le_card H
  · intro h
    by_contra hn
    have H:Finset.Iic i⊆(Finset.univ.filter (fun j:Fin k=>g.val j < a)) := by
      intro j hj
      exact Finset.mem_filter.mpr ⟨Finset.mem_univ _,(g.property (Finset.mem_Iic.mp hj)).trans_lt (lt_of_not_ge hn)⟩
    have HH:=Finset.card_le_card H
    simp at HH
    omega

theorem suffix_cap_iff {M k:ℕ} (g:Gaps M k) (i:Fin k) (a:Fin (M+1)):
    g.val i ≤ a  ↔  ((gapSym g).val.filter (fun x=>a < x)).card ≤ k-1-i.val := by
  change g.val i ≤ a  ↔  ((List.ofFn g.val:Multiset (Fin (M+1))).filter (fun x=>a < x)).card ≤ k-1-i.val
  rw [card_filter_ofFn]
  constructor
  · intro h
    have H:(Finset.univ.filter (fun j:Fin k=>a < g.val j))⊆Finset.Ioi i := by
      intro j hj
      apply Finset.mem_Ioi.mpr
      by_contra hn
      exact (not_lt_of_ge ((g.property (le_of_not_gt hn)).trans h)) (Finset.mem_filter.mp hj).2
    have HH:=Finset.card_le_card H
    simp at HH
    omega
  · intro h
    by_contra hn
    have H:Finset.Ici i⊆(Finset.univ.filter (fun j:Fin k=>a < g.val j)) := by
      intro j hj
      exact Finset.mem_filter.mpr ⟨Finset.mem_univ _,(lt_of_not_ge hn).trans_le (g.property (Finset.mem_Ici.mp hj))⟩
    have HH:=Finset.card_le_card H
    simp at HH
    have HI:=i.isLt
    omega

end ChanPakShuffle
#print axioms ChanPakShuffle.symGap_inverse
#print axioms ChanPakShuffle.gapSym_inverse
#print axioms ChanPakShuffle.card_filter_ofFn
#print axioms ChanPakShuffle.prefix_cap_iff
#print axioms ChanPakShuffle.suffix_cap_iff
