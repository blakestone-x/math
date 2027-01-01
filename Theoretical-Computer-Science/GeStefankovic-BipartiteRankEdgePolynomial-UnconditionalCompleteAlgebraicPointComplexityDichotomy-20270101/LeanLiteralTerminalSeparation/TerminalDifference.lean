import BothFiber
import Mathlib.Data.Rat.Defs
namespace GeRank
open scoped BigOperators Matrix
open Matrix InterlaceGF2
variable {ι κ E:Type*} [Fintype ι] [DecidableEq ι] [Fintype κ] [DecidableEq κ]
  [Fintype E] [DecidableEq E]
attribute [local instance] Classical.propDecidable

noncomputable def bothCount (B:Matrix ι κ F) (s t:ι):ℚ:=
  ∑x:ι→F,if Bᵀ*ᵥx=0 ∧ x s=1 ∧ x t=1 then 1 else 0

omit [DecidableEq κ] in
theorem bothCount_card (B:Matrix ι κ F) (s t:ι):
    bothCount B s t=(Fintype.card (Both B s t):ℚ):=by
  classical
  unfold bothCount
  rw [Finset.sum_ite,Finset.sum_const_zero,add_zero,Finset.sum_const,nsmul_eq_mul,mul_one,←Fintype.card_subtype]
  rw [←Fintype.card_congr (bothRawEquiv B s t)]

def half:ℚ:=1/2

theorem half_power_balance (n r:ℕ) (hr:r≤n):half^n*(2:ℚ)^(n-r)=half^r:=by
  have H:half^n=half^r*half^(n-r):=by rw [←pow_add,Nat.add_sub_of_le hr]
  rw [H,mul_assoc,←mul_pow]
  norm_num [half]

theorem pure_difference (u v:E→ι) (huv:∀e,u e≠v e) (l r:E→Bool) (leaf:ι→Bool) (s t:ι):
    let B:=stretchMatrix u v l r leaf
    let G:=fullGraph u v huv l r
    half^((block 0 B).rank/2)-half^((block (terminal s t) B).rank/2)=
      if G.connectedComponentMk s≠G.connectedComponentMk t then 2*half^Fintype.card ι*bothCount B s t else 0:=by
  classical
  dsimp only
  let B:=stretchMatrix u v l r leaf
  let G:=fullGraph u v huv l r
  let P:=pin u v l r leaf
  change half^((block 0 B).rank/2)-half^((block (terminal s t) B).rank/2)=
      if G.connectedComponentMk s≠G.connectedComponentMk t then 2*half^Fintype.card ι*bothCount B s t else 0
  have Hrank:=stretch_terminal_rank u v huv l r leaf s t
  change (block (terminal s t) B).rank=2*B.rank+if G.connectedComponentMk s≠G.connectedComponentMk t ∧ pure G P (G.connectedComponentMk s) ∧ pure G P (G.connectedComponentMk t) then 2 else 0 at Hrank
  rw [block_rank_zero,Hrank]
  by_cases h:G.connectedComponentMk s=G.connectedComponentMk t
  · simp [h]
  · rw [if_pos h]
    by_cases hs:pure G P (G.connectedComponentMk s)
    · by_cases ht:pure G P (G.connectedComponentMk t)
      · rw [if_pos ⟨h,hs,ht⟩]
        obtain ⟨h0,h1⟩:=stretch_pure_independent u v huv l r leaf s t h hs ht
        have HC:=both_card B s t h0 h1
        rw [kernelSize B] at HC
        have Hc:(2:ℚ)^(Fintype.card ι-B.rank)=4*bothCount B s t:=by rw [bothCount_card]; exact_mod_cast HC
        have Hbal:=half_power_balance (Fintype.card ι) B.rank B.rank_le_card_height
        rw [Hc] at Hbal
        rw [show 2*B.rank/2=B.rank by omega,show (2*B.rank+2)/2=B.rank+1 by omega,pow_succ]
        rw [half] at Hbal ⊢
        nlinarith
      · rw [if_neg (fun hh=>ht hh.2.2)]
        have Hzero:bothCount B s t=0:=by
          unfold bothCount
          apply Finset.sum_eq_zero
          intro x _
          apply if_neg
          rintro ⟨hx,_,hxt⟩
          have hz:=kernel_impure_zero u v huv l r leaf (⟨x,hx⟩:K B) t ht
          exact zero_ne_one (hz.symm.trans hxt)
        rw [Hzero]
        simp
    · rw [if_neg (fun hh=>hs hh.2.1)]
      have Hzero:bothCount B s t=0:=by
        unfold bothCount
        apply Finset.sum_eq_zero
        intro x _
        apply if_neg
        rintro ⟨hx,hxs,_⟩
        have hz:=kernel_impure_zero u v huv l r leaf (⟨x,hx⟩:K B) s hs
        exact zero_ne_one (hz.symm.trans hxs)
      rw [Hzero]
      simp

end GeRank
#print axioms GeRank.bothCount_card
#print axioms GeRank.half_power_balance
#print axioms GeRank.pure_difference
