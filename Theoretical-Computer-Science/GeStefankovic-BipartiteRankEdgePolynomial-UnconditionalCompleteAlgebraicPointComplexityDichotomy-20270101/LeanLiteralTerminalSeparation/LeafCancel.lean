import TerminalDifference
namespace GeRank
open scoped BigOperators Matrix
open Matrix InterlaceGF2
variable {ι E:Type*} [Fintype ι] [DecidableEq ι] [Fintype E] [DecidableEq E]
attribute [local instance] Classical.propDecidable

def signBit (b:Bool):ℚ:=if b=true then -1 else 1
def signSel {J:Type*} [Fintype J] (a:J→Bool):ℚ:=∏i,signBit (a i)

theorem signSel_sq {J:Type*} [Fintype J] (a:J→Bool):signSel a*signSel a=1:=by
  unfold signSel
  rw [←Finset.prod_mul_distrib]
  have H(i:J):signBit (a i)*signBit (a i)=1:=by cases h:a i <;> norm_num [signBit,h]
  simp [H]

theorem leaf_sign_sum (x:ι→F):
    (∑leaf:ι→Bool,if ∀i,leaf i=true→x i=0 then signSel leaf else 0)=
      if x=(fun _=>1) then 1 else 0:=by
  classical
  have H: (∑leaf:ι→Bool,if ∀i,leaf i=true→x i=0 then signSel leaf else 0)=
      ∏i:ι,∑b:Bool,if b=true→x i=0 then signBit b else 0:=by
    rw [Fintype.prod_sum]
    apply Finset.sum_congr rfl
    intro leaf _
    by_cases h:∀i,leaf i=true→x i=0
    · rw [if_pos h]
      unfold signSel
      exact Finset.prod_congr rfl (fun i _=>(if_pos (h i)).symm)
    · rw [if_neg h]
      push Not at h
      obtain ⟨i,hi,hn⟩:=h
      symm
      apply Finset.prod_eq_zero (Finset.mem_univ i)
      exact if_neg (fun H=>hn (H hi))
  rw [H]
  have HH(i:ι):(∑b:Bool,if b=true→x i=0 then signBit b else 0)=if x i=1 then 1 else 0:=by
    rw [Fintype.sum_bool]
    rcases bit_cases (x i) with h|h <;> norm_num [h,signBit]
  simp_rw [HH]
  by_cases h:x=(fun _=>1)
  · simp [h]
  · rw [if_neg h]
    have H:∃i,x i≠1:=by by_contra hn; push Not at hn; exact h (funext hn)
    obtain ⟨i,hi⟩:=H
    exact Finset.prod_eq_zero (Finset.mem_univ i) (if_neg hi)

omit [Fintype E] [DecidableEq E] in
theorem kernel_split (u v:E→ι) (l r:E→Bool) (leaf:ι→Bool) (x:ι→F):
    (stretchMatrix u v l r leaf)ᵀ*ᵥx=0↔
    (stretchMatrix u v l r (fun _=>false))ᵀ*ᵥx=0 ∧ (∀i,leaf i=true→x i=0):=by
  constructor
  · intro h
    constructor
    · funext i
      cases i with
      | inl e=>
        have H:=congrFun h (Sum.inl e)
        rw [transpose_left] at H ⊢
        exact H
      | inr j=>rw [transpose_leaf]; simp
    · intro i hi
      have H:=congrFun h (Sum.inr i)
      rw [transpose_leaf,hi] at H
      simpa using H
  · rintro ⟨hb,hl⟩
    funext i
    cases i with
    | inl e=>
      have H:=congrFun hb (Sum.inl e)
      rw [transpose_left] at H ⊢
      exact H
    | inr j=>
      rw [transpose_leaf]
      by_cases hj:leaf j=true
      · rw [if_pos hj]
        exact hl j hj
      · rw [if_neg hj]
        rfl

omit [Fintype E] [DecidableEq E] in
theorem all_one_base (u v:E→ι) (l r:E→Bool):
    (stretchMatrix u v l r (fun _=>false))ᵀ*ᵥ(fun _=>1)=0↔l=r:=by
  constructor
  · intro h
    funext e
    have H:=congrFun h (Sum.inl e)
    rw [transpose_left] at H
    cases hl:l e <;> cases hr:r e <;> simp_all
  · intro h
    subst r
    funext i
    cases i with
    | inl e=>rw [transpose_left]; cases he:l e <;> simp [bit_add_self]
    | inr j=>rw [transpose_leaf]; simp

omit [DecidableEq E] in
theorem leaf_both_count_sum (u v:E→ι) (l r:E→Bool) (s t:ι):
    (∑leaf:ι→Bool,signSel leaf*bothCount (stretchMatrix u v l r leaf) s t) =
      if l=r then 1 else 0:=by
  classical
  unfold bothCount
  simp_rw [Finset.mul_sum]
  rw [Finset.sum_comm]
  have H(x:ι→F):
      (∑leaf:ι→Bool,signSel leaf*(if (stretchMatrix u v l r leaf)ᵀ*ᵥx=0 ∧ x s=1 ∧ x t=1 then 1 else 0))=
        if (stretchMatrix u v l r (fun _=>false))ᵀ*ᵥx=0 ∧ x s=1 ∧ x t=1 then
          (if x=(fun _=>1) then 1 else 0) else 0:=by
    by_cases h:(stretchMatrix u v l r (fun _=>false))ᵀ*ᵥx=0 ∧ x s=1 ∧ x t=1
    · rw [if_pos h,←leaf_sign_sum x]
      apply Finset.sum_congr rfl
      intro leaf _
      by_cases hh:∀i,leaf i=true→x i=0
      · rw [if_pos ⟨(kernel_split u v l r leaf x).2 ⟨h.1,hh⟩,h.2⟩,if_pos hh,mul_one]
      · have hh':¬((stretchMatrix u v l r leaf)ᵀ*ᵥx=0 ∧ x s=1 ∧ x t=1):=fun H=>hh ((kernel_split u v l r leaf x).1 H.1).2
        rw [if_neg hh',if_neg hh,mul_zero]
    · rw [if_neg h]
      apply Finset.sum_eq_zero
      intro leaf _
      have hn:¬((stretchMatrix u v l r leaf)ᵀ*ᵥx=0 ∧ x s=1 ∧ x t=1):=fun H=>h ⟨(kernel_split u v l r leaf x).1 H.1 |>.1,H.2⟩
      rw [if_neg hn,mul_zero]
  simp_rw [H]
  rw [Finset.sum_eq_single (fun _=>1)]
  · simp [all_one_base]
  · intro x _ hx
    simp [hx]
  · simp

theorem leaf_terminal_sum (u v:E→ι) (huv:∀e,u e≠v e) (l r:E→Bool) (s t:ι):
    (∑leaf:ι→Bool,signSel leaf*
      (half^((block 0 (stretchMatrix u v l r leaf)).rank/2)-
        half^((block (terminal s t) (stretchMatrix u v l r leaf)).rank/2))) =
    if (fullGraph u v huv l r).connectedComponentMk s≠(fullGraph u v huv l r).connectedComponentMk t ∧ l=r then
      2*half^Fintype.card ι else 0:=by
  classical

  have HH(leaf:ι→Bool):
      half^((block 0 (stretchMatrix u v l r leaf)).rank/2)-
        half^((block (terminal s t) (stretchMatrix u v l r leaf)).rank/2)=
      if (fullGraph u v huv l r).connectedComponentMk s≠(fullGraph u v huv l r).connectedComponentMk t then
        2*half^Fintype.card ι*bothCount (stretchMatrix u v l r leaf) s t else 0 :=
    pure_difference u v huv l r leaf s t
  simp_rw [HH]

  by_cases h:(fullGraph u v huv l r).connectedComponentMk s≠(fullGraph u v huv l r).connectedComponentMk t
  · have HR:(if (fullGraph u v huv l r).connectedComponentMk s≠(fullGraph u v huv l r).connectedComponentMk t ∧ l=r then 2*half^Fintype.card ι else 0)=
        if l=r then 2*half^Fintype.card ι else 0:=by
      by_cases he:l=r
      · rw [if_pos ⟨h,he⟩,if_pos he]
      · rw [if_neg (fun hh=>he hh.2),if_neg he]
    rw [HR]
    calc
      _ = ∑leaf:ι→Bool,(2*half^Fintype.card ι)*(signSel leaf*bothCount (stretchMatrix u v l r leaf) s t):=by
        apply Finset.sum_congr rfl
        intro leaf _
        rw [if_pos h]
        ring
      _ = _:=by
        rw [←Finset.mul_sum,leaf_both_count_sum]
        split_ifs <;> (first | rfl | simp)
  · rw [if_neg (fun hh=>h hh.1)]
    apply Finset.sum_eq_zero
    intro leaf _
    rw [if_neg h,mul_zero]

end GeRank
#print axioms GeRank.signSel_sq
#print axioms GeRank.leaf_sign_sum
#print axioms GeRank.kernel_split
#print axioms GeRank.all_one_base
#print axioms GeRank.leaf_both_count_sum
#print axioms GeRank.leaf_terminal_sum
