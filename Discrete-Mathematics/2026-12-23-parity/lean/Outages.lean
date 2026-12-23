import Preimages
/-! Removing all edges of several inverse generator pairs. -/
namespace Robust
open Finset
set_option maxHeartbeats 800000

def Safe {N : ℕ} (F : Finset (ZMod N)) (a : ZMod N) : Prop := a ∉ F ∧ -a ∉ F

variable {n m : ℕ} [NeZero n] [NeZero m]

private theorem outside {G : Type} [DecidableEq G] (A B : Finset G)
    (h : B.card < A.card) : ∃ a ∈ A, a ∉ B := by
  by_contra! no
  exact (not_le.mpr h) (card_le_card (show A ⊆ B from fun x hx => no x hx))

-- For a target nonzero modulo n, each forbidden pair can kill
-- at most one choice of a lift of the first jump.
private theorem nonzero_case (z : ZMod (m*n)) (F : Finset (ZMod (m*n)))
    (hf : F.card < m) (x y : ZMod n) (s : x+y = red m n z) (nz : red m n z ≠ 0)
    (ne : x ≠ y) (nx : -x ≠ x) (ny : -y ≠ y) :
    ∃ a : ZMod (m*n), red m n a = x ∧ red m n (z-a) = y ∧ Safe F a ∧ Safe F (z-a) := by
  let ρ := red m n
  let kill (b : ZMod (m*n)) :=
    if ρ b = x then b else if ρ b = -x then -b else if ρ b = y then z-b else z+b
  have few : (F.image kill).card < (fiber m x).card := by
    rw [fiber_card]; exact card_image_le.trans_lt hf
  obtain ⟨a,ha,good⟩ := outside _ _ few
  have ea : ρ a = x := mem_fiber.mp ha
  have eb : ρ (z-a) = y := by
    rw [map_sub,ea,show ρ z = x+y from s.symm,add_sub_cancel_left]
  have avoid (b) (h : kill b = a) : b ∉ F := fun g => good (mem_image.mpr ⟨b,g,h⟩)
  have yx : y ≠ -x := fun h => nz (by rw [← s,h,add_neg_cancel])
  have yx' : -y ≠ x := fun h => yx (by rw [← h,neg_neg])
  refine ⟨a,ea,eb,⟨avoid _ ?_,avoid _ ?_⟩,avoid _ ?_,avoid _ ?_⟩
  · simp only [kill,ea,ite_true]
  · simp only [kill,map_neg,ea,ite_eq_right nx,ite_true,neg_neg]
  · simp only [kill,eb,ite_eq_right ne.symm,ite_eq_right yx,ite_true,sub_sub_cancel]
  · simp only [kill,map_neg,eb,ite_eq_right yx',ite_eq_right (show -y ≠ -x from fun e => ne (neg_injective e.symm)),
      ite_eq_right ny]
    abel

theorem outages (S : Finset (ZMod n)) (big : 16 < n)
    (cov : ∀ t : ZMod n, ∃ x ∈ S, ∃ y ∈ S, x ≠ y ∧ x+y=t)
    (sym : ∀ x ∈ S, -x ∈ S) (free : ∀ x ∈ S, -x ≠ x)
    (z : ZMod (m*n)) (F : Finset (ZMod (m*n))) (hf : F.card < m) :
    ∃ a, Via (pre m S) z a ∧ Safe F a ∧ Safe F (z-a) := by
  by_cases hz : red m n z = 0
  · have many : 4 < S.card := by
      have sub : (univ : Finset (ZMod n)) ⊆ (S ×ˢ S).image (fun xy => xy.1+xy.2) := by
        intro t _
        obtain ⟨x,hx,y,hy,_,e⟩ := cov t
        exact mem_image.mpr ⟨(x,y), mem_product.mpr ⟨hx,hy⟩,e⟩
      have bound := (card_le_card sub).trans card_image_le
      rw [card_univ,ZMod.card,card_product] at bound
      by_contra! h
      change 4*4 < n at big
      exact (not_le.mpr big) (bound.trans (Nat.mul_le_mul h h))
    let B := F ∪ F.image Neg.neg
    let J := B ∪ B.image (fun a => z-a)
    have few : J.card < (pre m S).card := by
      rw [pre_card]
      have a : B.card ≤ 2*F.card :=
        (card_union_le _ _).trans (by rw [two_mul];exact Nat.add_le_add_left card_image_le _)
      have b : J.card ≤ 2*B.card :=
        (card_union_le _ _).trans (by rw [two_mul];exact Nat.add_le_add_left card_image_le _)
      have := Nat.mul_le_mul_left m many.le
      omega
    obtain ⟨a,ha,g⟩ := outside _ _ few
    have safe (x) (h : x ∉ B) : Safe F x :=
      ⟨fun e => h (mem_union.mpr (.inl e)),
       fun e => h (mem_union.mpr (.inr (mem_image.mpr ⟨-x,e,neg_neg _⟩)))⟩
    have ht : z-a ∈ pre m S := by
      rw [mem_pre,map_sub,hz,zero_sub]
      exact sym _ (mem_pre.mp ha)
    exact ⟨a,⟨ha,ht⟩,safe a (fun h => g (mem_union.mpr (.inl h))),
      safe (z-a) (fun h => g (mem_union.mpr (.inr
        (mem_image.mpr ⟨z-a,h,sub_sub_cancel _ _⟩))))⟩
  obtain ⟨x,hx,y,hy,ne,s⟩ := cov (red m n z)
  obtain ⟨a,ha,hb,c⟩ := nonzero_case z F hf x y s hz ne (free x hx) (free y hy)
  exact ⟨a,⟨mem_pre.mpr (by rw [ha];exact hx),mem_pre.mpr (by rw [hb];exact hy)⟩,c⟩

#print axioms outages
end Robust
