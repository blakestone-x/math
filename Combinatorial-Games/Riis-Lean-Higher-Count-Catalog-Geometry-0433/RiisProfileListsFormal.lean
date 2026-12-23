import Mathlib
import RiisCatalogActualFormal
import RiisDescriptorCoverageFormal
open Finset Classical
noncomputable section
namespace RiisProfileLists
open RiisUnequal RiisProfile RiisBorderGeometry RiisBorderCounts RiisDescriptorCoverage RiisRationalSeparation RiisP16MeanInjectivity
open RiisCatalogActual RiisP16FiniteGates
set_option maxHeartbeats 2000000

def entriesUpTo (w : Bits) (n : Nat) : Nat→List Comp
  | 0=>[]
  | k+1=>match datum w n (k+1) with
    | none=>entriesUpTo w n k
    | some z=>(z,k+1-z)::entriesUpTo w n k

def entries (w : Bits) (n : Nat) : List Comp := entriesUpTo w n n

theorem len_cap (w : Bits) (n k : Nat) : ∀ C∈entriesUpTo w n k,len C≤k := by
  induction k with
  | zero=>simp [entriesUpTo]
  | succ k ih=>
    unfold entriesUpTo
    split
    next h=>exact fun C HC=>(ih C HC).trans (by omega)
    next z h=>
      have hz:=(datum_some_bound w n (k+1) z h).1
      intro C HC
      rcases List.mem_cons.mp HC with rfl|HC
      · unfold len;omega
      · exact (ih C HC).trans (by omega)

theorem filter_len (w : Bits) (n k j : Nat) :
    (entriesUpTo w n k).filter (fun c=>len c==j) =
      if 0<j ∧ j≤k then (match datum w n j with | none=>[] | some z=>[(z,j-z)]) else [] := by
  induction k with
  | zero=>
    rw [if_neg (show ¬(0<j∧j≤0) by omega)]
    rfl
  | succ k ih=>
    by_cases hj:j=k+1
    · subst j
      have Hnil : (entriesUpTo w n k).filter (fun c=>len c==k+1)=[] := List.filter_eq_nil_iff.mpr (by
        intro C HC
        have:=len_cap w n k C HC
        simp [show len C≠k+1 by omega])
      unfold entriesUpTo
      cases E:datum w n (k+1) with
      | none=>simp [Hnil,E]
      | some z=>
        have hz:=(datum_some_bound w n (k+1) z E).1
        have hlen : len (z,k+1-z)=k+1 := by unfold len;omega
        simp [Hnil,E,hlen]
    · have hIf : (0<j∧j≤k+1)↔(0<j∧j≤k) := by omega
      unfold entriesUpTo
      cases E:datum w n (k+1) with
      | none=>simpa [E,hIf] using ih
      | some z=>
        have hz:=(datum_some_bound w n (k+1) z E).1
        have hlen : len (z,k+1-z)=k+1 := by unfold len;omega
        simp [E,hlen,show k+1≠j by omega,hIf,ih]

theorem entries_rep (w : Bits) (n : Nat) : represents w n (entries w n) := by
  intro j
  rw [entries,filter_len]
  split
  · rfl
  · rename_i H
    cases E:datum w n j with
    | none=>rfl
    | some z=>
      have E' := datum_some_bound w n j z E
      exact False.elim (H ⟨E'.2.1,E'.2.2.1⟩)

theorem entries_mem (w : Bits) (n : Nat) (C : Comp) (H : C∈entries w n) :
    datum w n (len C)=some C.1 ∧ 0 < len C ∧ border w n (len C) := by
  have E : C∈(entries w n).filter (fun c=>len c==len C) := List.mem_filter.mpr ⟨H,by simp⟩
  rw [entries_rep w n (len C)] at E
  cases Hdata:datum w n (len C) with
  | none=>simp [Hdata] at E
  | some z=>
    have K:=datum_some_bound w n (len C) z Hdata
    have Eq:C=(z,len C-z) := by simpa [Hdata] using E
    have hz:C.1=z:=congrArg Prod.fst Eq
    exact ⟨congrArg some hz.symm,K.2.1,K.2.2⟩

theorem entries_desc (w : Bits) (n k : Nat) :
    (entriesUpTo w n k).Pairwise (fun A B=>len B < len A) := by
  induction k with
  | zero=>simp [entriesUpTo]
  | succ k ih=>
    unfold entriesUpTo
    split
    next=>exact ih
    next z h=>
      have hz:=(datum_some_bound w n (k+1) z h).1
      have Hlen:len (z,k+1-z)=k+1:=by unfold len;omega
      exact List.pairwise_cons.mpr ⟨fun B HB=>by rw [Hlen];have :=len_cap w n k B HB;omega,ih⟩

theorem datum_cut (w : Bits) (n k j : Nat) (hk : border w n k) (hj : j≤k) :
    datum w n j=datum w k j := by
  have E : border w n j↔border w k j := ⟨fun H=>borderNested w n j k hj H hk,fun H=>borderTrans w n j k hk H⟩
  simp [datum,E]

theorem entries_cut (w : Bits) (n k l : Nat) (hk : border w n k) (hl : l≤k) :
    entriesUpTo w n l=entriesUpTo w k l := by
  induction l with
  | zero=>simp [entriesUpTo]
  | succ l ih=>
    unfold entriesUpTo
    rw [datum_cut w n k (l+1) hk hl,ih (by omega)]

theorem filter_cap (w : Bits) (n k l : Nat) (hl : l≤k) :
    (entriesUpTo w n k).filter (fun c=>decide (len c≤l))=entriesUpTo w n l := by
  induction k with
  | zero=>
    have E:l=0:=by omega
    subst l
    simp [entriesUpTo]
  | succ k ih=>
    by_cases hEq:l=k+1
    · subst l
      apply List.filter_eq_self.mpr
      intro C HC
      exact decide_eq_true (len_cap w n (k+1) C HC)
    · have hlk:l≤k:=by omega
      rw [entriesUpTo]
      split
      next=>exact ih hlk
      next z h=>
        have hz:=(datum_some_bound w n (k+1) z h).1
        have Hlen:len (z,k+1-z)=k+1:=by unfold len;omega
        simp [Hlen,show ¬k+1≤l by omega,ih hlk]

theorem cut_list (w : Bits) (n k : Nat) (hk : border w n k) :
    (entries w n).filter (fun c=>decide (len c≤k))=entries w k := by
  unfold entries
  rw [filter_cap w n n k hk.1,entries_cut w n k k hk le_rfl]

theorem full_head (w : Bits) (n : Nat) (hn : 0<n) :
    entries w n=(n-ones w n,ones w n)::entriesUpTo w n (n-1) := by
  cases n with
  | zero=>omega
  | succ n=>
    unfold entries
    rw [entriesUpTo,datum_full w (n+1) hn]
    have E:(n+1)-(n+1-ones w (n+1))=ones w (n+1):=by have:=ones_le w (n+1);omega
    simp [E]

theorem suffix_cut (w : Bits) (n : Nat) (P : List Comp) (C : Comp) (T : List Comp)
    (H : entries w n=P++C::T) : C::T=entries w (len C) := by
  have HC : C∈entries w n := by rw [H];simp
  have hC := (entries_mem w n C HC).2.2
  have HD := entries_desc w n n
  change (entries w n).Pairwise _ at HD
  rw [H,List.pairwise_append] at HD
  have Hpre : P.filter (fun c=>decide (len c≤len C))=[] := by
    apply List.filter_eq_nil_iff.mpr
    intro A HA
    have E:=HD.2.2 A HA C (by simp)
    simp [show ¬len A≤len C by omega]
  have Htail : (C::T).filter (fun c=>decide (len c≤len C))=C::T := by
    apply List.filter_eq_self.mpr
    intro A HA
    apply decide_eq_true
    rcases List.mem_cons.mp HA with rfl|HA
    · exact le_rfl
    · exact ((List.pairwise_cons.mp HD.2.1).1 A HA).le
  have E:=cut_list w n (len C) hC
  rw [H,List.filter_append,Hpre,Htail,List.nil_append] at E
  exact E

end RiisProfileLists
#print axioms RiisProfileLists.entries_rep
#print axioms RiisProfileLists.suffix_cut

