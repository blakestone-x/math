import OriginalLaw
namespace ChanPakShuffle
open scoped BigOperators
open ChanPakGap ChanPakInsertion
variable {B C:Type*} [Fintype B] [Fintype C]

theorem fiber_tail_eq_no_caps {M k:ℕ} (s:Fin (M+1)) (ell right:Fin k→Fin (M+1))
    (h:∀i,ell i=0 ∧ right i=Fin.last M) (j:ℕ) (hj:j ≤ k):
    ((M+k-j).choose (k-j):ℚ)*(Fintype.card (Orders (fiberRel ell right) (M+k)):ℚ) =
      ((M+k).choose k:ℚ)*∑q:Orders (fiberRel ell right) (M+k),if j ≤ J s ell right q then (1:ℚ) else 0 := by
  have hs:∀i,ell i ≤ s ∧ s ≤ right i:=fun i=>by rw [(h i).1,(h i).2]; exact ⟨Fin.zero_le _,Fin.le_last _⟩
  have Hcard:=fiber_count s ell right hs
  simp only [no_caps s ell right h,if_true,Finset.sum_const,Finset.card_univ,nsmul_eq_mul,mul_one] at Hcard
  have Hsum:=fiber_sum s ell right hs (fun i=>if j ≤ i then (1:ℚ) else 0)
  simp only [no_caps s ell right h,if_true] at Hsum
  have Hfull:Fintype.card (Sym (Option (Fin M)) k)=(M+k).choose k:=by rw [Sym.card_sym_eq_choose,Fintype.card_option,Fintype.card_fin]; congr 1; omega
  have Htail:(∑u:Sym (Option (Fin M)) k,if j ≤ central u.val then (1:ℕ) else 0)=(M+k-j).choose (k-j):=by
    have H:=central_tail_card (α:=Fin M) k j hj
    norm_cast at H
    rw [H,Fintype.card_fin]
    congr 1
    omega
  have HtailQ:(∑u:Sym (Option (Fin M)) k,if j ≤ central u.val then (1:ℚ) else 0)=(M+k-j).choose (k-j):=by exact_mod_cast Htail
  rw [Hcard,Hfull,Hsum,HtailQ]
  ring

theorem global_tail_eq_no_cross (D:B→Prop) (r:Sum B C→Sum B C→Prop)
    (hord:∀x y,D x → ¬D y → r (.inl x) (.inl y))
    (hn:∀x y,¬r (.inl x) (.inr y) ∧ ¬r (.inr y) (.inl x))
    (j:ℕ) (hj:j ≤ Fintype.card C):
    (((Fintype.card B+Fintype.card C-j).choose (Fintype.card C-j)):ℚ)*
      (Fintype.card (Orders r (Fintype.card B+Fintype.card C)):ℚ) =
      (((Fintype.card B+Fintype.card C).choose (Fintype.card C)):ℚ)*
        ∑q:Orders r (Fintype.card B+Fintype.card C),if j ≤ globalJ D r q then (1:ℚ) else 0 := by
  classical
  rw [global_count_sum D r hord,global_moment_sum D r hord (fun x=>if j ≤ x then (1:ℚ) else 0)]
  simp_rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro b _
  apply Finset.sum_congr rfl
  intro c _
  rw [←Finset.mul_sum]
  exact fiber_tail_eq_no_caps _ _ _ (normalized_no_caps r b c hn) j hj

end ChanPakShuffle
namespace ChanPakOriginal
open scoped BigOperators
open ChanPakShuffle
variable {P:Type*} [PartialOrder P] [Fintype P]

theorem original_tail_eq_no_cross (x:P)
    (hn:∀a:Near x,∀b:Far x,¬(a.val.val<b.val.val) ∧ ¬(b.val.val<a.val.val))
    (j:ℕ) (hj:j ≤ Fintype.card (Far x)):
    ((Fintype.card (Others x)-j).choose (Fintype.card (Far x)-j):ℚ)*(deletedCount x:ℚ) =
      ((Fintype.card (Others x)).choose (Fintype.card (Far x)):ℚ)*
        ∑q:ChanPakInsertion.Orders (fun a b:Others x=>a.val<b.val) (Fintype.card (Others x)),if j ≤ originalJ x q then (1:ℚ) else 0 := by
  rw [originalJ_transport x (fun i=>if j ≤ i then (1:ℚ) else 0),deleted_count_eq x,←split_card x]
  exact global_tail_eq_no_cross (originalD x) (originalRel x) (original_ord x) hn j hj
end ChanPakOriginal
#print axioms ChanPakShuffle.fiber_tail_eq_no_caps
#print axioms ChanPakShuffle.global_tail_eq_no_cross
#print axioms ChanPakOriginal.original_tail_eq_no_cross
