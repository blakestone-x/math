import Factors
open Subgroup QuaternionGroup
namespace CD
noncomputable section
variable {G : Type} [Group G] [Finite G] {x y : G}

/-- Squares of order-four elements in a group of order eight have a common value. -/
theorem order_four_squares (size : Nat.card G = 8)
    (hx : orderOf x = 4) (hy : orderOf y = 4) : x^2 = y^2 := by
  have pg := IsPGroup.of_card (show Nat.card G = 2^3 from size)
  let X := zpowers x
  let Y := zpowers y
  haveI : IsCyclic X := X.isCyclic_iff_exists_zpowers_eq_top.mpr ⟨x,rfl⟩
  haveI : IsCyclic Y := Y.isCyclic_iff_exists_zpowers_eq_top.mpr ⟨y,rfl⟩
  have it := (subgroup_ineq X Y).trans (Nat.mul_le_mul_left _ (X ⊔ Y).card_le_card_group)
  have xc : Nat.card X = 4 := (Nat.card_zpowers x).trans hx
  have yc : Nat.card Y = 4 := (Nat.card_zpowers y).trans hy
  rw [xc,yc,size] at it
  have oi : orderOf (x^2) = 2 := by rw [orderOf_pow,hx]; decide
  have oj : orderOf (y^2) = 2 := by rw [orderOf_pow,hy]; decide
  have x2 : zpowers (x^2) ≤ X := zpowers_le.mpr (X.pow_mem (mem_zpowers x) _)
  have y2 : zpowers (y^2) ≤ Y := zpowers_le.mpr (Y.pow_mem (mem_zpowers y) _)
  have ix : zpowers (x^2) ≤ X ⊓ Y := by
    rcases nested Nat.prime_two pg x2 (show X ⊓ Y ≤ X from inf_le_left) with h|h
    · exact h
    exact (eq_of_le_of_card_ge h (by rw [Nat.card_zpowers,oi]; omega)).ge
  have hx2 := ix.trans (show X ⊓ Y ≤ Y from inf_le_right)
  have le : zpowers (y^2) ≤ zpowers (x^2) := by
    rcases nested Nat.prime_two pg y2 hx2 with h|h
    · exact h
    exact (eq_of_le_of_card_ge h (by rw [Nat.card_zpowers,Nat.card_zpowers,oi,oj])).ge
  obtain ⟨n,hn⟩ : y^2 ∈ Submonoid.powers (x^2) := mem_powers_iff_mem_zpowers.mpr (zpowers_le.mp le)
  have h := (pow_mod_orderOf (x^2) n).trans hn
  rw [oi] at h
  rcases Nat.mod_two_eq_zero_or_one n with he|he
  · rw [he,pow_zero] at h
    rw [← h,orderOf_one] at oj
    contradiction
  rwa [he,pow_one] at h

/-- Construct a genuine multiplicative equivalence from the two generators. -/
theorem recognize_Q (h : Covers (zpowers x) (zpowers y))
    (size : Nat.card G = 8) (hx : orderOf x = 4) (hy : orderOf y = 4)
    (hxy : orderOf (x*y) = 4) : Quaternion G := by
  have eq := order_four_squares size hx hy
  have hprod := order_four_squares size hxy hy
  have swap : SemiconjBy y x x⁻¹ := by
    rw [sq,sq,mul_assoc] at hprod
    have key : x * (y*x) = y := by
      apply mul_right_cancel (b := y)
      simpa only [mul_assoc] using hprod
    change y*x = x⁻¹*y
    exact (inv_mul_cancel_left x (y*x)).symm.trans (congrArg (fun a => x⁻¹*a) key)
  let a4 : ZMod (2*2) → G := fun i => x^i.val
  have zero : a4 0 = 1 := by simp [a4]
  have add (i j : ZMod (2*2)) : a4 (i+j) = a4 i * a4 j := by
    unfold a4
    rw [ZMod.val_add,← pow_add]
    exact (by simpa only [hx] using pow_mod_orderOf x (i.val+j.val))
  have neg (i : ZMod (2*2)) : a4 (-i) = (a4 i)⁻¹ := by
    apply Eq.symm
    apply inv_eq_of_mul_eq_one_right
    rw [← add,add_neg_cancel,zero]
  have slide (i : ZMod (2*2)) : a4 i * y = y * a4 (-i) := by
    have h1 := (swap.pow_right (-i).val).eq
    rw [inv_pow] at h1
    change a4 i * y = y * x^(-i).val
    rw [h1]
    change _ = (a4 (-i))⁻¹ * y
    rw [neg,inv_inv]
  have two : a4 (↑(2 : ℕ)) = y*y := by
    change x ^ (↑(2 : ℕ) : ZMod (2*2)).val = y*y
    rw [ZMod.val_natCast,show 2 % (2*2) = 2 from rfl,eq,sq]
  let f : Q → G := fun t => match t with
    | a i => a4 i
    | xa i => y * a4 i
  have mul (u v : Q) : f (u*v) = f u * f v := by
    cases u with
    | a i =>
      cases v with
      | a j => exact add _ _
      | xa j =>
        change y * a4 (j-i) = a4 i * (y * a4 j)
        rw [sub_eq_add_neg, add_comm j,add,← mul_assoc (a4 i),slide,mul_assoc]
    | xa i =>
      cases v with
      | a j =>
        change y * a4 (i+j) = y * a4 i * a4 j
        rw [add,mul_assoc]
      | xa j =>
        change a4 ((↑(2 : ℕ)) + j - i) = y * a4 i * (y * a4 j)
        rw [sub_eq_add_neg,add_assoc,add_comm j,add,two,add,mul_assoc y (a4 i),← mul_assoc (a4 i),slide]
        simp only [mul_assoc]
  let F : Q →* G := { toFun := f, map_one' := zero, map_mul' := mul }
  have hx' : zpowers x ≤ F.range := by
    apply zpowers_le.mpr
    exact ⟨a 1,show x ^ (1 : ZMod (2*2)).val = x by rw [show (1 : ZMod (2*2)).val = 1 from rfl,pow_one]⟩
  have hy' : zpowers y ≤ F.range := by
    apply zpowers_le.mpr
    exact ⟨xa 0,show y*a4 0 = y by rw [zero,mul_one]⟩
  have sur := MonoidHom.range_eq_top.mp (show F.range = ⊤ from top_unique (h.top ▸ sup_le hx' hy'))
  have bi := (Nat.bijective_iff_surjective_and_card F).mpr ⟨sur,Eight.card_Q.trans size.symm⟩
  exact ⟨(MulEquiv.ofBijective F bi).symm⟩
end
end CD
