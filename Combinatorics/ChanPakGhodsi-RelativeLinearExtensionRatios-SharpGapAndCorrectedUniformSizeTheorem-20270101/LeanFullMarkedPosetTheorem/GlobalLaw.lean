import Global
namespace ChanPakShuffle
open scoped BigOperators
open ChanPakInsertion
variable {B C:Type*} [Fintype B] [Fintype C]

noncomputable def globalJ (D:B→Prop) (r:Sum B C→Sum B C→Prop)
    (q:Orders r (Fintype.card B+Fintype.card C)):ℕ :=
  gapNumber (lowerMark D) (upperMark D) q.val-1

theorem globalJ_denormalize (D:B→Prop) (r:Sum B C→Sum B C→Prop)
    (b:Orders (rB r) (Fintype.card B)) (c:Orders (rC r) (Fintype.card C))
    (hord:∀x y,D x → ¬D y → r (.inl x) (.inl y))
    (p:actualFiber (normalizedRel r b.val c.val)):
    globalJ D r (denormalize r b c p)=
      J (boundaryRank D b.val) _ _ (actual_fiber_equiv _ (normalized_internalB r b c) (normalized_internalC r b c) p) := by
  unfold globalJ
  rw [normalized_gapNumber_eq D r b c hord p]
  omega

theorem global_gap_positive (D:B→Prop) (r:Sum B C→Sum B C→Prop)
    (q:Orders r (Fintype.card B+Fintype.card C))
    (hord:∀x y,D x → ¬D y → r (.inl x) (.inl y)):
    gapNumber (lowerMark D) (upperMark D) q.val=1+globalJ D r q := by
  let e:=internalOrdersEquiv r
  obtain ⟨⟨b,c,p⟩,rfl⟩:=e.symm.surjective q
  change gapNumber (lowerMark D) (upperMark D) (denormalize r b c p).val=1+globalJ D r (denormalize r b c p)
  rw [normalized_gapNumber_eq D r b c hord p,globalJ_denormalize D r b c hord p]

theorem global_moment_sum (D:B→Prop) (r:Sum B C→Sum B C→Prop)
    (hord:∀x y,D x → ¬D y → r (.inl x) (.inl y)) (f:ℕ→ℚ):
    (∑q:Orders r (Fintype.card B+Fintype.card C), f (globalJ D r q))=
      ∑b:Orders (rB r) (Fintype.card B),∑c:Orders (rC r) (Fintype.card C),
        ∑p:Orders (fiberRel (lowerCap (normalizedRel r b.val c.val)) (upperCap (normalizedRel r b.val c.val))) (Fintype.card B+Fintype.card C),
        f (J (boundaryRank D b.val) _ _ p) := by
  classical
  let e:=internalOrdersEquiv r
  rw [←Equiv.sum_comp e.symm (fun q=>f (globalJ D r q)),Fintype.sum_sigma]
  apply Finset.sum_congr rfl
  intro b _
  rw [Fintype.sum_sigma]
  apply Finset.sum_congr rfl
  intro c _
  have H (p:actualFiber (normalizedRel r b.val c.val)):
      globalJ D r (e.symm ⟨b,c,p⟩)=
        J (boundaryRank D b.val) _ _ (actual_fiber_equiv _ (normalized_internalB r b c) (normalized_internalC r b c) p) :=
    globalJ_denormalize D r b c hord p
  simp_rw [H]
  exact Equiv.sum_comp (actual_fiber_equiv _ (normalized_internalB r b c) (normalized_internalC r b c)) (fun p=>f (J (boundaryRank D b.val) _ _ p))

theorem global_count_sum (D:B→Prop) (r:Sum B C→Sum B C→Prop)
    (hord:∀x y,D x → ¬D y → r (.inl x) (.inl y)):
    (Fintype.card (Orders r (Fintype.card B+Fintype.card C)):ℚ)=
      ∑b:Orders (rB r) (Fintype.card B),∑c:Orders (rC r) (Fintype.card C),
        (Fintype.card (Orders (fiberRel (lowerCap (normalizedRel r b.val c.val)) (upperCap (normalizedRel r b.val c.val))) (Fintype.card B+Fintype.card C)):ℚ) := by
  simpa using global_moment_sum D r hord (fun _=>1)

set_option maxHeartbeats 1000000 in
theorem global_stochastic_tail (D:B→Prop) (r:Sum B C→Sum B C→Prop)
    (hM:0<Fintype.card B)
    (hord:∀x y,D x → ¬D y → r (.inl x) (.inl y))
    (hcL:∀x y,r (.inl x) (.inr y)→D x)
    (hcU:∀x y,r (.inr y) (.inl x)→¬D x)
    (j:ℕ) (hj:j≤Fintype.card C):
    (((Fintype.card B+Fintype.card C-j).choose (Fintype.card C-j)):ℚ)*
      (Fintype.card (Orders r (Fintype.card B+Fintype.card C)):ℚ) ≤
      (((Fintype.card B+Fintype.card C).choose (Fintype.card C)):ℚ)*
        ∑q:Orders r (Fintype.card B+Fintype.card C),if j≤globalJ D r q then (1:ℚ) else 0 := by
  classical
  rw [global_count_sum D r hord,global_moment_sum D r hord (fun t=>if j≤t then (1:ℚ) else 0)]
  simp_rw [Finset.mul_sum]
  apply Finset.sum_le_sum
  intro b _
  apply Finset.sum_le_sum
  intro c _
  rw [←Finset.mul_sum]
  exact fiber_stochastic_tail hM _ _ _ (normalized_caps D r b c hord hcL hcU) j hj

theorem global_mean_lower (D:B→Prop) (r:Sum B C→Sum B C→Prop)
    (hM:0<Fintype.card B)
    (hord:∀x y,D x → ¬D y → r (.inl x) (.inl y))
    (hcL:∀x y,r (.inl x) (.inr y)→D x)
    (hcU:∀x y,r (.inr y) (.inl x)→¬D x):
    Fintype.card C*Fintype.card (Orders r (Fintype.card B+Fintype.card C))≤
      (Fintype.card B+1)*∑q:Orders r (Fintype.card B+Fintype.card C),globalJ D r q := by
  classical
  have H: (Fintype.card C:ℚ)*(Fintype.card (Orders r (Fintype.card B+Fintype.card C)):ℚ)≤
      (Fintype.card B+1:ℚ)*∑q:Orders r (Fintype.card B+Fintype.card C),(globalJ D r q:ℚ):=by
    rw [global_count_sum D r hord,global_moment_sum D r hord (fun t=>(t:ℚ))]
    simp_rw [Finset.mul_sum]
    apply Finset.sum_le_sum
    intro b _
    apply Finset.sum_le_sum
    intro c _
    rw [←Finset.mul_sum]
    exact_mod_cast fiber_mean_lower hM _ _ _ (normalized_caps D r b c hord hcL hcU)
  exact_mod_cast H

theorem globalJ_le (D:B→Prop) (r:Sum B C→Sum B C→Prop)
    (hord:∀x y,D x → ¬D y → r (.inl x) (.inl y))
    (q:Orders r (Fintype.card B+Fintype.card C)):globalJ D r q≤Fintype.card C := by
  let e:=internalOrdersEquiv r
  obtain ⟨⟨b,c,p⟩,rfl⟩:=e.symm.surjective q
  change globalJ D r (denormalize r b c p)≤_
  rw [globalJ_denormalize D r b c hord p]
  exact J_le _ _ _ _

theorem global_insertion_bounds (D:B→Prop) (r:Sum B C→Sum B C→Prop)
    (hM:0<Fintype.card B)
    (hord:∀x y,D x → ¬D y → r (.inl x) (.inl y))
    (hcL:∀x y,r (.inl x) (.inr y)→D x)
    (hcU:∀x y,r (.inr y) (.inl x)→¬D x):
    (Fintype.card B+Fintype.card C+1)*Fintype.card (Orders r (Fintype.card B+Fintype.card C))≤
      (Fintype.card B+1)*Fintype.card (Orders (markedRel r (lowerMark D) (upperMark D)) (Fintype.card B+Fintype.card C+1)) ∧
    Fintype.card (Orders (markedRel r (lowerMark D) (upperMark D)) (Fintype.card B+Fintype.card C+1)) ≤
      (Fintype.card C+1)*Fintype.card (Orders r (Fintype.card B+Fintype.card C)) := by
  classical
  rw [insertion_count]
  change _≤(Fintype.card B+1)*(∑q:Orders r (Fintype.card B+Fintype.card C),gapNumber (lowerMark D) (upperMark D) q.val) ∧
    (∑q:Orders r (Fintype.card B+Fintype.card C),gapNumber (lowerMark D) (upperMark D) q.val)≤_
  simp_rw [global_gap_positive D r _ hord,Finset.sum_add_distrib]
  have H:=global_mean_lower D r hM hord hcL hcU
  have Hupper:(∑q:Orders r (Fintype.card B+Fintype.card C),globalJ D r q)≤Fintype.card C*Fintype.card (Orders r (Fintype.card B+Fintype.card C)):=by
    calc
      _ ≤ ∑q:Orders r (Fintype.card B+Fintype.card C),Fintype.card C :=Finset.sum_le_sum fun q _=>globalJ_le D r hord q
      _ = _:=by simp [Finset.sum_const,mul_comm]
  simp only [Finset.sum_const,Finset.card_univ,nsmul_eq_mul,mul_one]
  constructor <;> nlinarith
end ChanPakShuffle
#print axioms ChanPakShuffle.globalJ_denormalize
#print axioms ChanPakShuffle.global_gap_positive
#print axioms ChanPakShuffle.global_moment_sum
#print axioms ChanPakShuffle.global_count_sum
#print axioms ChanPakShuffle.global_stochastic_tail
#print axioms ChanPakShuffle.global_mean_lower
#print axioms ChanPakShuffle.globalJ_le
#print axioms ChanPakShuffle.global_insertion_bounds
