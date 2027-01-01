import UpperEquality
namespace ChanPakShuffle
open scoped BigOperators
open ChanPakInsertion
variable {B C:Type*} [Fintype B] [Fintype C]

theorem global_stochastic_tail_all (D:B→Prop) (r:Sum B C→Sum B C→Prop)
    (hord:∀x y,D x → ¬D y → r (.inl x) (.inl y))
    (hcL:∀x y,r (.inl x) (.inr y) → D x)
    (hcU:∀x y,r (.inr y) (.inl x) → ¬D x)
    (j:ℕ) (hj:j≤Fintype.card C):
    (((Fintype.card B+Fintype.card C-j).choose (Fintype.card C-j)):ℚ)*
      (Fintype.card (Orders r (Fintype.card B+Fintype.card C)):ℚ) ≤
      (((Fintype.card B+Fintype.card C).choose (Fintype.card C)):ℚ)*
        ∑q:Orders r (Fintype.card B+Fintype.card C),if j≤globalJ D r q then (1:ℚ) else 0 := by
  classical
  by_cases hM:0<Fintype.card B
  · exact global_stochastic_tail D r hM hord hcL hcU j hj
  · have h0:Fintype.card B=0:=by omega
    letI : IsEmpty B := Fintype.card_eq_zero_iff.mp h0
    have H(q:Orders r (Fintype.card B+Fintype.card C)):globalJ D r q=Fintype.card C :=
      (globalJ_eq_iff D r hord q).2 (fun x=>isEmptyElim x)
    simp_rw [H]
    simp [hj]

theorem global_mean_lower_all (D:B→Prop) (r:Sum B C→Sum B C→Prop)
    (hord:∀x y,D x → ¬D y → r (.inl x) (.inl y))
    (hcL:∀x y,r (.inl x) (.inr y) → D x)
    (hcU:∀x y,r (.inr y) (.inl x) → ¬D x):
    Fintype.card C*Fintype.card (Orders r (Fintype.card B+Fintype.card C))≤
      (Fintype.card B+1)*∑q:Orders r (Fintype.card B+Fintype.card C),globalJ D r q := by
  by_cases hM:0<Fintype.card B
  · exact global_mean_lower D r hM hord hcL hcU
  · have h0:Fintype.card B=0:=by omega
    letI : IsEmpty B := Fintype.card_eq_zero_iff.mp h0
    exact (global_mean_equal_no_cross D r hord (fun x=>isEmptyElim x)).le

theorem global_lower_equality_all (D:B→Prop) (r:Sum B C→Sum B C→Prop)
    (hord:∀x y,D x → ¬D y → r (.inl x) (.inl y))
    (hcL:∀x y,r (.inl x) (.inr y) → D x)
    (hcU:∀x y,r (.inr y) (.inl x) → ¬D x)
    (hir:∀x,¬r x x) (htr:∀x y z,r x y → r y z → r x z):
    Fintype.card C*Fintype.card (Orders r (Fintype.card B+Fintype.card C))=
      (Fintype.card B+1)*∑q:Orders r (Fintype.card B+Fintype.card C),globalJ D r q ↔
      ∀x y,¬r (.inl x) (.inr y) ∧ ¬r (.inr y) (.inl x) := by
  by_cases hM:0<Fintype.card B
  · exact global_lower_equality_iff D r hM hord hcL hcU
      (orders_nonempty (rB r) (fun x=>hir _) (fun x y z=>htr _ _ _))
      (orders_nonempty (rC r) (fun x=>hir _) (fun x y z=>htr _ _ _))
  · have h0:Fintype.card B=0:=by omega
    letI : IsEmpty B := Fintype.card_eq_zero_iff.mp h0
    exact ⟨fun _ x=>isEmptyElim x,global_mean_equal_no_cross D r hord⟩

theorem global_insertion_bounds_all (D:B→Prop) (r:Sum B C→Sum B C→Prop)
    (hord:∀x y,D x → ¬D y → r (.inl x) (.inl y))
    (hcL:∀x y,r (.inl x) (.inr y) → D x)
    (hcU:∀x y,r (.inr y) (.inl x) → ¬D x):
    (Fintype.card B+Fintype.card C+1)*Fintype.card (Orders r (Fintype.card B+Fintype.card C))≤
      (Fintype.card B+1)*Fintype.card (Orders (markedRel r (lowerMark D) (upperMark D)) (Fintype.card B+Fintype.card C+1)) ∧
    Fintype.card (Orders (markedRel r (lowerMark D) (upperMark D)) (Fintype.card B+Fintype.card C+1)) ≤
      (Fintype.card C+1)*Fintype.card (Orders r (Fintype.card B+Fintype.card C)) := by
  classical
  rw [insertion_count]
  change _≤(Fintype.card B+1)*(∑q:Orders r (Fintype.card B+Fintype.card C),gapNumber (lowerMark D) (upperMark D) q.val) ∧
    (∑q:Orders r (Fintype.card B+Fintype.card C),gapNumber (lowerMark D) (upperMark D) q.val)≤_
  simp_rw [global_gap_positive D r _ hord,Finset.sum_add_distrib]
  have H:=global_mean_lower_all D r hord hcL hcU
  have Hupper:(∑q:Orders r (Fintype.card B+Fintype.card C),globalJ D r q)≤Fintype.card C*Fintype.card (Orders r (Fintype.card B+Fintype.card C)):=by
    calc
      _ ≤ ∑q:Orders r (Fintype.card B+Fintype.card C),Fintype.card C :=Finset.sum_le_sum fun q _=>globalJ_le D r hord q
      _ = _:=by simp [Finset.sum_const,mul_comm]
  simp only [Finset.sum_const,Finset.card_univ,nsmul_eq_mul,mul_one]
  constructor <;> nlinarith

end ChanPakShuffle
#print axioms ChanPakShuffle.global_stochastic_tail_all
#print axioms ChanPakShuffle.global_mean_lower_all
#print axioms ChanPakShuffle.global_lower_equality_all
#print axioms ChanPakShuffle.global_insertion_bounds_all
