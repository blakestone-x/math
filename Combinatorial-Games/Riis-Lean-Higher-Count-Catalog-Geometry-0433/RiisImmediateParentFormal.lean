import Mathlib
import RiisProfileListsFormal
open Finset Classical
noncomputable section
namespace RiisImmediateParent
open RiisUnequal RiisProfile RiisBorderGeometry RiisBorderCounts RiisDescriptorCoverage RiisRationalSeparation RiisP16MeanInjectivity
open RiisP16FiniteGates RiisCatalogActual RiisProfileLists RiisBorderPeriods
set_option maxHeartbeats 2000000

theorem entries_mem_of_border (w : Bits) (n j : Nat) (H : border w n j) (hj : 0<j) :
    (j-ones w j,ones w j)∈entries w n := by
  have E:=(entries_rep w n j)
  rw [datum_some w n j hj H] at E
  have HE:j-(j-ones w j)=ones w j:=by have := ones_le w j;omega
  simp only at E; rw [HE] at E
  have Hmem:(j-ones w j,ones w j)∈(entries w n).filter (fun c=>len c==j):=by rw [E];simp
  exact (List.mem_filter.mp Hmem).1

theorem comp_counts (w : Bits) (n : Nat) (C : Comp) (H : C∈entries w n) :
    C.1=len C-ones w (len C) ∧ C.2=ones w (len C) := by
  have E:=entries_mem w n C H
  have HE:=datum_some w n (len C) E.2.1 E.2.2
  have hZ:=Option.some.inj (E.1.symm.trans HE)
  exact ⟨hZ,by unfold len at hZ;have:=ones_le w (len C);unfold len at this ⊢;omega⟩

theorem head_len (w : Bits) (N : Nat) (C : Comp) (T : List Comp) (H : entries w N=C::T) :
    len C=N := by
  have HC : C∈entries w N := by rw [H];simp
  have hn : 0<N := (entries_mem w N C HC).2.1.trans_le (rep_len w N (entries w N) (entries_rep w N) C HC)
  have E:=full_head w N hn
  rw [H] at E
  have F := (List.cons.inj E).1
  rw [F]
  unfold len
  have:=ones_le w N
  omega

theorem largest_proper (w : Bits) (N : Nat) (C U : Comp) (T : List Comp)
    (H : entries w N=C::U::T) :
    0<len U ∧ len U<N ∧ border w N (len U) ∧
    ∀ j,0<j→j<N→border w N j→j≤len U := by
  have hC:=head_len w N C (U::T) H
  have HU : U∈entries w N := by rw [H];simp
  have EB:=entries_mem w N U HU
  have HD:=entries_desc w N N
  change (entries w N).Pairwise _ at HD
  rw [H] at HD
  have Hlt := (List.pairwise_cons.mp HD).1 U (by simp)
  rw [hC] at Hlt
  refine ⟨EB.2.1,Hlt,EB.2.2,?_⟩
  intro j hj hjN hb
  have Hj:=entries_mem_of_border w N j hb hj
  have Hlen:len (j-ones w j,ones w j)=j:=by unfold len;have:=ones_le w j;omega
  rw [H,List.mem_cons] at Hj
  rcases Hj with Hj|Hj
  · have E:=congrArg len Hj
    omega
  · rcases List.mem_cons.mp Hj with Hj|Hj
    · have E:=congrArg len Hj
      omega
    · have E:=(List.pairwise_cons.mp (List.pairwise_cons.mp HD).2).1 _ Hj
      omega

theorem proper_least_period (w : Bits) (N : Nat) (C U : Comp) (T : List Comp)
    (H : entries w N=C::U::T) :
    leastPeriod w N (N-len U) := by
  have E:=largest_proper w N C U T H
  refine ⟨by omega,(border_iff_period w N (len U) E.2.1.le).mp E.2.2.1,?_⟩
  intro d hd Hd
  by_cases hdn:d=N
  · omega
  · have hD:d<N:=lt_of_le_of_ne Hd.1 hdn
    have HB: border w N (N-d):=(border_iff_period w N (N-d) (by omega)).mpr (by rwa [show N-(N-d)=d by omega])
    have B:=E.2.2.2 (N-d) (by omega) (by omega) HB
    omega

theorem parent_counts (w : Bits) (N : Nat) (C U : Comp) (T : List Comp)
    (H : entries w N=C::U::T) :
    len C=N ∧
    (2*len U≤N → 2*U.1≤C.1 ∧ 2*U.2≤C.2) ∧
    (N<2*len U →
      let d:=N-len U
      ones w d=C.2-U.2 ∧ d-ones w d=C.1-U.1 ∧
      (N/d)*(C.2-U.2)+ones w (N%d)=C.2 ∧
      (N/d)*(C.1-U.1)+((N%d)-ones w (N%d))=C.1 ∧
      ones w (N%d)≤C.2-U.2 ∧ (N%d)-ones w (N%d)≤C.1-U.1) := by
  have hC:=head_len w N C (U::T) H
  have cC:=comp_counts w N C (by rw [H];simp)
  rw [hC] at cC
  have cU:=comp_counts w N U (by rw [H];simp)
  have HP:=largest_proper w N C U T H
  have hd:=proper_least_period w N C U T H
  refine ⟨hC,?_,?_⟩
  · intro Hdis
    have E:=all_proper_disjoint w N (N-len U) (len U) hd (by omega) HP.2.1 HP.2.2.1
    omega
  · intro Hover
    dsimp only
    have h1 : 1≤N/(N-len U):=(Nat.le_div_iff_mul_le hd.1).2 (by omega)
    have HC:=period_chain_count w N (N-len U) 1 hd.2.1 h1
    rw [one_mul,one_mul,one_mul,show N-(N-len U)=len U by omega] at HC
    have Ho:=ones_mono w (Nat.sub_le N (len U))
    have Hz:=zeros_mono w (Nat.sub_le N (len U))
    have Hn:=ones_le w N
    have Hu:=ones_le w (len U)
    have Hd:=ones_le w (N-len U)
    have H1:ones w (N-len U)=C.2-U.2:=by omega
    have H2:(N-len U)-ones w (N-len U)=C.1-U.1:=by omega
    have Hfull:=period_full_count w N (N-len U) hd.2.1
    have Hrem:=remainder_counts w N (N-len U) hd.2.1 hd.1
    have Hlen : (N/(N-len U))*(N-len U)+N%(N-len U)=N:=by simpa [Nat.mul_comm] using Nat.div_add_mod N (N-len U)
    have Hprod : (N/(N-len U))*ones w (N-len U)≤(N/(N-len U))*(N-len U) := Nat.mul_le_mul_left _ Hd
    have Hzeros : (N/(N-len U))*((N-len U)-ones w (N-len U))=((N/(N-len U))*(N-len U))-(N/(N-len U))*ones w (N-len U):=Nat.mul_sub_left_distrib _ _ _
    have HR:=ones_le w (N%(N-len U))
    refine ⟨H1,H2,?_,?_,?_,?_⟩
    · rw [←H1,cC.2]
      exact Hfull.symm
    · rw [←H2,cC.1,Hzeros]
      omega
    · rw [←H1];exact Hrem.1
    · rw [←H2];exact Hrem.2

end RiisImmediateParent
#print axioms RiisImmediateParent.proper_least_period
#print axioms RiisImmediateParent.parent_counts

