import H52Orbit
namespace H52
variable {F : Type*} [Field F] [Fintype F] [DecidableEq F]
open scoped Pointwise
open MulAction

omit [Fintype F] [DecidableEq F] in
theorem neg_one_ne_one_of_char (hc : ringChar F ≠ 2) : (-1:F) ≠ 1 := Ring.neg_one_ne_one_of_char_ne_two hc

theorem block_origin_closed {B : Set (V F)} (hB : IsBlock (G F) B) (h0 : (0:V F)∈B) :
    ∀ x ∈ B, ∀ y ∈ B, x+y∈B := by
  intro x hx y hy
  have h : tr x • B=B := hB.smul_eq_of_mem h0 (by simpa using hx)
  rw [← h]
  exact ⟨y,hy,by simp⟩

theorem block_origin_sub {B : Set (V F)} (hB : IsBlock (G F) B) (h0 : (0:V F)∈B) :
    ∀ x ∈ B, ∀ y ∈ B, x-y∈B := by
  intro x hx y hy
  have h : tr y • B=B := hB.smul_eq_of_mem h0 (by simpa using hy)
  have hn : tr (-y) • B=B := by
    have he : tr (-y) * tr y = (1:G F) := by
      apply Subtype.ext
      apply Equiv.ext
      intro z
      change (tr (-y)*tr y) • z=z
      simp [mul_smul]
    calc
      tr (-y) • B = tr (-y) • (tr y • B) := by rw [h]
      _ = B := by rw [← mul_smul,he,one_smul]
  rw [← hn]
  exact ⟨x,hx,by simp [sub_eq_add_neg,add_comm]⟩

theorem block_orbit_closed {B : Set (V F)} (hB : IsBlock (G F) B) (h0 : (0:V F)∈B)
    {x y : V F} (hx : x∈B) (hxy : FixOrbit 0 x y) : y∈B := by
  obtain ⟨g,hg,hxy⟩ := hxy
  have h := hB.smul_eq_of_mem h0 (by rwa [hg])
  rw [← h]
  exact ⟨x,hx,hxy⟩

theorem origin_block_full (hc : ringChar F ≠ 2) {B : Set (V F)}
    (hB : IsBlock (G F) B) (h0 : (0:V F)∈B) (x : V F) (hx : x∈B) (hn : x≠0) : B=Set.univ := by
  have hwt : wt x ≠ 0 := fun h => hn ((wt_zero x).mp h)
  have hw : wt x=1 ∨ wt x=2 := by have := wt_le_two x; omega
  have haxis : ∃ z∈B, wt z=1 := by
    rcases hw with h|h
    · exact ⟨x,hx,h⟩
    · have ha : (1,1)∈B := block_orbit_closed hB h0 hx ((orbit_iff_wt hc x (1,1)).mpr (by rw [h]; simp [wt]))
      have hb : (-1,1)∈B := block_orbit_closed hB h0 hx ((orbit_iff_wt hc x (-1,1)).mpr (by rw [h]; simp [wt]))
      refine ⟨(1,1)-(-1,1),block_origin_sub hB h0 _ ha _ hb,?_⟩
      apply (wt_one _).mpr
      exact Or.inl ⟨sub_ne_zero.mpr (Ne.symm (neg_one_ne_one_of_char hc)),by simp⟩
  obtain ⟨z,hz,hzw⟩ := haxis
  apply Set.eq_univ_of_forall
  intro y
  have axisA : (y.1,0)∈B := by
    by_cases h:y.1=0
    · simpa [h] using h0
    · apply block_orbit_closed hB h0 hz
      exact (orbit_iff_wt hc _ _).2 (by rw [hzw]; simp [wt,h])
  have axisB : (0,y.2)∈B := by
    by_cases h:y.2=0
    · simpa [h] using h0
    · apply block_orbit_closed hB h0 hz
      exact (orbit_iff_wt hc _ _).2 (by rw [hzw]; simp [wt,h])
  have hh := block_origin_closed hB h0 _ axisA _ axisB
  simpa using hh

theorem primitive (hc : ringChar F ≠ 2) : IsPreprimitive (G F) (V F) where
  toIsPretransitive := transitive
  isTrivialBlock_of_isBlock := by
    intro B hB
    by_cases hs:B.Subsingleton
    · exact Or.inl hs
    · right
      push Not at hs
      obtain ⟨x,hx,y,hy,hne⟩ := hs
      let D := tr (-x) • B
      have hD : IsBlock (G F) D := hB.translate _
      have hD0 : (0:V F)∈D := ⟨x,hx,by simp⟩
      have hDy : -x+y∈D := ⟨y,hy,by simp⟩
      have hneq : -x+y≠0 := by
        intro he
        apply hne
        exact neg_add_eq_zero.mp he
      have hfull := origin_block_full hc hD hD0 _ hDy hneq
      apply Set.eq_univ_of_forall
      intro w
      have hw : tr (-x) • w ∈ D := by rw [hfull]; trivial
      obtain ⟨v,hv,he⟩ := hw
      exact (smul_left_cancel (tr (-x)) he) ▸ hv

end H52

#print axioms H52.neg_one_ne_one_of_char
#print axioms H52.block_origin_closed
#print axioms H52.block_origin_sub
#print axioms H52.block_orbit_closed
#print axioms H52.origin_block_full
#print axioms H52.primitive
