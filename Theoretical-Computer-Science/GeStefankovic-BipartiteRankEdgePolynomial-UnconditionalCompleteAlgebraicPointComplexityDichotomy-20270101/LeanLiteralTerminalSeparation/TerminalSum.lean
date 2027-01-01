import LeafCancel
namespace GeRank
open scoped BigOperators Matrix
open Matrix InterlaceGF2
variable {ι E:Type*} [Fintype ι] [DecidableEq ι] [Fintype E] [DecidableEq E]
attribute [local instance] Classical.propDecidable

def rowSwitch (s t:ι) (b:Bool):Matrix ι ι F:=if b=true then terminal s t else 0

noncomputable def exceptionalSum (u v:E→ι) (s t:ι):ℚ:=
  ∑l:E→Bool,∑r:E→Bool,∑leaf:ι→Bool,∑b:Bool,
    signSel l*signSel r*signSel leaf*signBit b*
      half^((block (rowSwitch s t b) (stretchMatrix u v l r leaf)).rank/2)

noncomputable def separationCount (u v:E→ι) (huv:∀e,u e≠v e) (s t:ι):ℕ:=
  (Finset.univ.filter (fun a:E→Bool=>
    (fullGraph u v huv a a).connectedComponentMk s≠(fullGraph u v huv a a).connectedComponentMk t)).card

omit [DecidableEq E] in
theorem direct_switch_sum (B:Matrix ι (E⊕ι) F) (s t:ι):
    (∑b:Bool,signBit b*half^((block (rowSwitch s t b) B).rank/2))=
    half^((block 0 B).rank/2)-half^((block (terminal s t) B).rank/2):=by
  rw [Fintype.sum_bool]
  simp [rowSwitch,signBit,sub_eq_add_neg,add_comm]

theorem exceptional_terminal_separation (u v:E→ι) (huv:∀e,u e≠v e) (s t:ι):
    exceptionalSum u v s t=2*half^Fintype.card ι*(separationCount u v huv s t:ℚ):=by
  classical
  unfold exceptionalSum
  have H1(l r:E→Bool)(leaf:ι→Bool):
      (∑b:Bool,signSel l*signSel r*signSel leaf*signBit b*
      half^((block (rowSwitch s t b) (stretchMatrix u v l r leaf)).rank/2))=
      signSel l*signSel r*(signSel leaf*
        (half^((block 0 (stretchMatrix u v l r leaf)).rank/2)-
        half^((block (terminal s t) (stretchMatrix u v l r leaf)).rank/2))):=by
    rw [←direct_switch_sum (stretchMatrix u v l r leaf) s t,Finset.mul_sum,Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro b _
    ring
  simp_rw [H1,←Finset.mul_sum,leaf_terminal_sum u v huv]
  have H2(l:E→Bool):
      (∑r:E→Bool,signSel l*signSel r*
        (if (fullGraph u v huv l r).connectedComponentMk s≠(fullGraph u v huv l r).connectedComponentMk t ∧ l=r then 2*half^Fintype.card ι else 0))=
      if (fullGraph u v huv l l).connectedComponentMk s≠(fullGraph u v huv l l).connectedComponentMk t then 2*half^Fintype.card ι else 0:=by
    rw [Finset.sum_eq_single l]
    · simp [signSel_sq]
    · intro r _ hr
      simp [Ne.symm hr]
    · simp
  simp_rw [H2]
  unfold separationCount
  rw [Finset.sum_ite]
  simp only [Finset.sum_const_zero,add_zero,Finset.sum_const,nsmul_eq_mul]
  ring

end GeRank
#print axioms GeRank.direct_switch_sum
#print axioms GeRank.exceptional_terminal_separation
