import Lines

/-! A shared rectangle repairs many entire fibers at once.
Offset the horizontal and vertical coordinates to avoid all elements
fixed by inversion, including when the underlying hole is itself fixed. -/
namespace Transfer
open Finset

private theorem nonfixed {k a : ℕ} (h : 0 < a) (hk : a+a < k) :
    -(a : ZMod k) ≠ (a : ZMod k) := by
  intro e
  have t : ((a+a:ℕ) : ZMod k) = 0 := by
    rw [Nat.cast_add]
    exact (congrArg (fun y : ZMod k => y + (a:ZMod k)) e.symm).trans (neg_add_cancel _)
  have hv := congrArg ZMod.val t
  rw [ZMod.val_natCast_of_lt hk,ZMod.val_zero] at hv
  omega

private theorem cost (p q r k : ℕ) (h : k ≤ r^2) :
    q*r + k*(p/r+1) ≤ q*r + r*p + r^2 := by
  have hz := Nat.mul_le_mul_left r (Nat.mul_div_le p r)
  have hl := Nat.mul_le_mul_right (p/r+1) h
  nlinarith

theorem repair {n q p r : ℕ} [NeZero n] [NeZero q] [NeZero p]
    (hq : 2 < q) (hp : r+r < p) (hr : 0 < r) (B : Finset (ZMod n))
    (hb : B.card ≤ r^2) :
    ∃ U : Finset (V n q p), U.card ≤ 2*(q*r + r*p + r^2) ∧
      (∀ x ∈ U, -x ∈ U) ∧ (∀ x ∈ U, -x ≠ x) ∧
      ∀ z : V n q p, z.1 ∈ B → ∃ x ∈ U, ∃ y ∈ U, x+y=z := by
  let a : ZMod q × ℕ → V n q p := fun t => (0,t.1,↑(t.2+1))
  let b : ZMod n × ℕ → V n q p := fun t => (t.1,1,↑(r*t.2)-1)
  let A := ((univ : Finset (ZMod q)) ×ˢ range r).image a
  let C := (B ×ˢ range (p/r+1)).image b
  let T := A ∪ C
  let U := T ∪ T.image Neg.neg
  have ht : ∀ x ∈ T, -x ≠ x := by
    intro x hx e
    rcases mem_union.mp hx with hx | hx
    · obtain ⟨⟨s,t⟩,h,rfl⟩ := mem_image.mp hx
      have ht := mem_range.mp (mem_product.mp h).2
      change t < r at ht
      exact nonfixed (a:=t+1) (k:=p) (by omega) (by omega) (congrArg (fun y => y.2.2) e)
    · obtain ⟨⟨s,t⟩,h,rfl⟩ := mem_image.mp hx
      have bad := nonfixed (a:=1) (k:=q) (by decide) hq
      rw [Nat.cast_one] at bad
      exact bad (congrArg (fun y => y.2.1) e)
  refine ⟨U,?_,?_,?_,?_⟩
  · have ha : A.card ≤ q*r := by
      apply card_image_le.trans
      rw [card_product,card_univ,ZMod.card,card_range]
    have hc : C.card ≤ B.card*(p/r+1) := by
      apply card_image_le.trans
      rw [card_product,card_range]
    have h : T.card ≤ q*r + r*p + r^2 :=
      (card_union_le _ _).trans ((Nat.add_le_add ha hc).trans (cost _ _ _ _ hb))
    have h' : (T.image Neg.neg).card ≤ T.card := card_image_le
    exact (card_union_le _ _).trans (by omega)
  · intro x hx
    rcases mem_union.mp hx with h|h
    · exact mem_union.mpr (.inr (mem_image_of_mem _ h))
    · obtain ⟨y,hy,rfl⟩ := mem_image.mp h
      rw [neg_neg]
      exact mem_union.mpr (.inl hy)
  · intro x hx
    rcases mem_union.mp hx with h|h
    · exact ht x h
    · obtain ⟨y,hy,rfl⟩ := mem_image.mp h
      exact fun e => ht y hy (neg_injective e)
  · rintro ⟨z,s,t⟩ hz
    have low : a (s-1,t.val%r) ∈ A :=
      mem_image.mpr ⟨_,mem_product.mpr ⟨mem_univ _,mem_range.mpr (Nat.mod_lt _ hr)⟩,rfl⟩
    have high : b (z,t.val/r) ∈ C :=
      mem_image.mpr ⟨_,mem_product.mpr ⟨hz,mem_range.mpr
        (Nat.lt_succ_of_le (Nat.div_le_div_right t.val_lt.le))⟩,rfl⟩
    refine ⟨_,mem_union.mpr (.inl (mem_union.mpr (.inl low))),_,
      mem_union.mpr (.inl (mem_union.mpr (.inr high))),Prod.ext (zero_add _) (Prod.ext (sub_add_cancel _ _) ?_)⟩
    change (↑(t.val%r+1):ZMod p) + (↑(r*(t.val/r))-1) = t
    rw [Nat.cast_add,Nat.cast_one,add_assoc,add_sub_cancel,← Nat.cast_add,
      Nat.mod_add_div,ZMod.natCast_zmod_val]
#print axioms repair
end Transfer
