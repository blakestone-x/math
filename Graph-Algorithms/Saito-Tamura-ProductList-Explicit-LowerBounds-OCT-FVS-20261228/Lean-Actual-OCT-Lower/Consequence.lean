import Structure

namespace OCTLower
open Finset

theorem covered_factor_count {r t : ℕ} (C : Product r t) (D : Finset (Vertex r t))
    (h : C.covers D) : C.q≤D.card := by
  classical
  choose f hfD hfC using h
  have hi := select_injective C f hfC
  have hs : univ.image f ⊆ D := by
    intro x hx
    obtain ⟨i,_,rfl⟩ := mem_image.mp hx
    exact hfD i
  have hc := card_le_card hs
  rwa [card_image_of_injective _ hi,card_univ,Fintype.card_fin] at hc

theorem compact_list_lower (r t N : ℕ) (hr : 2≤r)
    (L : Fin N→Product r t)
    (hcover : ∀ D : Finset (Vertex r t), inclusionMinimalOCT D → D.card≤2*t → ∃ i, (L i).covers D) :
    r^t≤N := by
  classical
  have htarget (a : Fin t→Fin r) : ∃ i, (L i).covers (target a) :=
    hcover _ (target_minimal a) (by rw [target_card])
  choose select hselect using htarget
  have hi : Function.Injective select := by
    intro a b h
    have hh := hselect b
    rw [←h] at hh
    have hq := covered_factor_count (L (select a)) (target a) (hselect a)
    rw [target_card] at hq
    exact product_one_target hr (L (select a)) hq a b (hselect a) hh
  have hh := Fintype.card_le_of_injective select hi
  simpa [Fintype.card_fun] using hh

theorem exact_ratio (r t : ℕ) (ht : 1≤t) :
    r^t=(Fintype.card (Vertex r t)/(2*(2*t))-1)^((2*t)/2) := by
  rw [vertex_card]
  have he : (4*r+4)*t=(r+1)*(2*(2*t)) := by ring
  rw [he,Nat.mul_div_cancel _ (by omega)]
  simp

theorem beats_any_fixed_exponent (f : ℕ→ℕ) (C : ℕ) :
    ∃ r t : ℕ, 2≤r ∧ 1≤t ∧ f (2*t)*((4*r+4)*t)^C < r^t := by
  let t := C+1
  let r := f (2*t)*(8*t)^C+2
  have hr : 2≤r := by dsimp [r]; omega
  have ht : 1≤t := by dsimp [t]; omega
  refine ⟨r,t,hr,ht,?_⟩
  have hN : (4*r+4)*t ≤ (8*t)*r := by
    calc
      _ ≤ (8*r)*t := Nat.mul_le_mul_right t (by omega)
      _ = _ := by ring
  calc
    f (2*t)*((4*r+4)*t)^C ≤ f (2*t)*((8*t)*r)^C :=
      Nat.mul_le_mul_left _ (Nat.pow_le_pow_left hN _)
    _ = (f (2*t)*(8*t)^C)*r^C := by rw [mul_pow,mul_assoc]
    _ < r*r^C := Nat.mul_lt_mul_of_pos_right (by dsimp [r]; omega) (pow_pos (by omega) _)
    _ = r^t := by dsimp [t]; rw [pow_succ,Nat.mul_comm]

theorem no_uniform_explicit_list_bound (f : ℕ→ℕ) (C : ℕ) :
    ∃ r t : ℕ, 2≤r ∧ 1≤t ∧ ∀ N : ℕ, ∀ L : Fin N→Product r t,
      (∀ D : Finset (Vertex r t), inclusionMinimalOCT D → D.card≤2*t → ∃ i, (L i).covers D) →
      f (2*t)*(Fintype.card (Vertex r t))^C<N := by
  obtain ⟨r,t,hr,ht,hf⟩ := beats_any_fixed_exponent f C
  refine ⟨r,t,hr,ht,?_⟩
  intro N L hcover
  rw [vertex_card]
  exact hf.trans_le (compact_list_lower r t N hr L hcover)

#print axioms covered_factor_count
#print axioms compact_list_lower
#print axioms exact_ratio
#print axioms beats_any_fixed_exponent
#print axioms no_uniform_explicit_list_bound

end OCTLower
