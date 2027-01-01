import Distribution
namespace ChanPakGap
open scoped BigOperators
variable {α:Type*} [Fintype α] [DecidableEq α] [Nonempty α]

theorem composition_central_reweight (k:ℕ) (D:Multiset α→Prop) [DecidablePred D]
    (hD:∀u v:Multiset α,u≤v→D v→D u) (g:ℕ→ℚ) (hg:Monotone g):
    (∑v:Sym (Option α) k,g (central v.val))*
      (∑v:Sym (Option α) k,if D (off v.val) then (1:ℚ) else 0) ≤
      (Fintype.card (Sym (Option α) k):ℚ)*
      (∑v:Sym (Option α) k,if D (off v.val) then g (central v.val) else 0) := by
  let f:ℕ→ℚ:=fun m=> -g (k-m)
  have hf:Monotone f:=fun m n h=>neg_le_neg (hg (Nat.sub_le_sub_left h _))
  have H:=composition_antitone_reweight k D hD f hf
  have hc(v:Sym (Option α) k):k-(off v.val).card=central v.val:=by
    have H:=off_card v.val
    rw [v.property] at H
    omega
  simp_rw [f,hc] at H
  have hn(v:Sym (Option α) k):
      (if D (off v.val) then -g (central v.val) else 0)=
      -(if D (off v.val) then g (central v.val) else 0):=by split_ifs <;> simp
  simp_rw [hn,Finset.sum_neg_distrib,mul_neg,neg_mul] at H
  linarith

theorem central_tail_domination (k j:ℕ) (D:Multiset α→Prop) [DecidablePred D]
    (hD:∀u v:Multiset α,u≤v→D v→D u):
    (∑v:Sym (Option α) k,if j≤central v.val then (1:ℚ) else 0)*
      (∑v:Sym (Option α) k,if D (off v.val) then (1:ℚ) else 0) ≤
      (Fintype.card (Sym (Option α) k):ℚ)*
      (∑v:Sym (Option α) k,if D (off v.val) ∧ j≤central v.val then (1:ℚ) else 0) := by
  have Hg:Monotone (fun m:ℕ=>if j≤m then (1:ℚ) else 0):=by
    intro a b h
    change (if j≤a then (1:ℚ) else 0)≤(if j≤b then 1 else 0)
    split_ifs <;> (norm_num at * <;> omega)
  have H:=composition_central_reweight k D hD _ Hg
  have hh(v:Sym (Option α) k):
      (if D (off v.val) then if j≤central v.val then (1:ℚ) else 0 else 0)=
      (if D (off v.val) ∧ j≤central v.val then 1 else 0):=by split_ifs <;> (simp_all <;> omega)
  simpa only [hh] using H

omit [Nonempty α] in
theorem central_count_symmetry (k:ℕ) (j:Option α):
    (∑v:Sym (Option α) k,mult v j)=∑v:Sym (Option α) k,mult v none := by
  classical
  let e:Sym (Option α) k≃Sym (Option α) k:=Sym.equivCongr (Equiv.swap j (none:Option α))
  rw [←Equiv.sum_comp e]
  apply Finset.sum_congr rfl
  intro v _
  change mult (Sym.map (Equiv.swap j (none:Option α)) v) j=mult v none
  unfold mult
  rw [Sym.coe_map]
  simpa using Multiset.count_map_eq_count' (Equiv.swap j (none:Option α)) (v:Multiset (Option α)) (Equiv.swap j none).injective none

omit [Nonempty α] in
theorem central_mean_exact (k:ℕ):
    (Fintype.card α+1)*(∑v:Sym (Option α) k,central v.val)=
      k*Fintype.card (Sym (Option α) k) := by
  have H: (∑j:Option α,∑v:Sym (Option α) k,mult v j)=
      (Fintype.card α+1)*(∑v:Sym (Option α) k,mult v none) := by
    simp_rw [central_count_symmetry k]
    simp [Finset.sum_const]
  rw [Finset.sum_comm] at H
  simp_rw [mult_sum] at H
  simpa [central,mult,Finset.sum_const,nsmul_eq_mul,mul_comm] using H.symm

omit [Nonempty α] in
def tailEquiv (k j:ℕ) (hj:j≤k):
    {v:Sym (Option α) k // j≤central v.val}≃Sym (Option α) (k-j) where
  toFun v:=⟨v.val.val-Multiset.replicate j none,by
    have H:Multiset.replicate j none≤v.val.val:=Multiset.le_count_iff_replicate_le.mp v.property
    rw [Multiset.card_sub H,v.val.property,Multiset.card_replicate]⟩
  invFun u:=⟨⟨u.val+Multiset.replicate j none,by simp; omega⟩,by
    change j≤(u.val+Multiset.replicate j none).count none
    rw [Multiset.count_add,Multiset.count_replicate_self]; omega⟩
  left_inv v:=by
    apply Subtype.ext
    apply Sym.coe_injective
    change v.val.val-Multiset.replicate j none+Multiset.replicate j none=v.val.val
    exact tsub_add_cancel_of_le (Multiset.le_count_iff_replicate_le.mp v.property)
  right_inv u:=by
    apply Sym.coe_injective
    change u.val+Multiset.replicate j none-Multiset.replicate j none=u.val
    exact add_tsub_cancel_right _ _

omit [Nonempty α] in
theorem central_tail_card (k j:ℕ) (hj:j≤k):
    (∑v:Sym (Option α) k,if j≤central v.val then 1 else 0)=
      (Fintype.card α+(k-j)).choose (k-j) := by
  classical
  rw [Finset.sum_ite]
  simp only [Finset.sum_const,nsmul_eq_mul,mul_one,mul_zero,add_zero]
  have H:Fintype.card {v:Sym (Option α) k // j≤central v.val}=
      (Finset.univ.filter (fun v:Sym (Option α) k=>j≤central v.val)).card:=by
    rw [Fintype.card_subtype]
  rw [←H,Fintype.card_congr (tailEquiv k j hj),Sym.card_sym_eq_choose,Fintype.card_option]
  rw [show Fintype.card α+1+(k-j)-1=Fintype.card α+(k-j) by omega]
  rfl

end ChanPakGap
#print axioms ChanPakGap.composition_central_reweight
#print axioms ChanPakGap.central_tail_domination
#print axioms ChanPakGap.central_count_symmetry
#print axioms ChanPakGap.central_mean_exact
#print axioms ChanPakGap.central_tail_card
