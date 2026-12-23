import Comparison
import Mathlib.GroupTheory.SpecificGroups.Cyclic
import Mathlib.Data.Finset.Prod
import Mathlib.Tactic.Linarith

/-! Translate the symmetric two-term cover to a circulant with diameter exactly two.
Zero in a sum allows the walk to use fewer than two edges. -/

namespace Lewis
open Finset

def ExactTwo (n d : ℕ) : Prop :=
  ∃ T : Finset (ZMod n), 0 ∉ T ∧ (∀ x ∈ T, -x ∈ T) ∧ T.card = d ∧
    (∀ x : ZMod n, ∃ a ∈ insert 0 T, ∃ b ∈ insert 0 T, a+b=x) ∧
    ∃ x : ZMod n, x ∉ insert 0 T

theorem graph {G : Type} [AddCommGroup G] [Fintype G] [IsAddCyclic G]
    (x : ℕ) (hx : 10 ≤ x) (S : Finset G) (hs : ∀ a ∈ S, -a ∈ S)
    (hc : ∀ z : G, ∃ a ∈ S, ∃ b ∈ S, a+b=z)
    (h : 2*S.card^2 < 5*Fintype.card G ∧ x^2+3 ≤ Fintype.card G) :
    ∃ n d : ℕ, x ≤ d ∧ 2*d^2 < 5*n ∧ ExactTwo n d := by
  let n := Nat.card G
  rw [← Nat.card_eq_fintype_card] at h
  change 2*S.card^2 < 5*n ∧ x^2+3 ≤ n at h
  let : NeZero n := ⟨by omega⟩
  let e : G ≃+ ZMod n := (zmodAddCyclicAddEquiv (G := G) inferInstance).symm
  let U := S.image e
  let T := U.erase 0
  let W := insert 0 T
  have hzero : (0 : ZMod n) ∉ T := notMem_erase _ _
  have hsize : W.card = T.card+1 := card_insert_of_notMem hzero
  have hmem (a : G) (ha : a ∈ S) : e a ∈ W := by
    by_cases haz : e a = 0
    · exact mem_insert.mpr (.inl haz)
    · exact mem_insert.mpr (.inr (mem_erase.mpr ⟨haz,mem_image_of_mem e ha⟩))
  have hall (z : ZMod n) : ∃ a ∈ W, ∃ b ∈ W, a+b=z := by
    obtain ⟨a,ha,b,hb,he⟩ := hc (e.symm z)
    refine ⟨_,hmem a ha,_,hmem b hb,?_⟩
    rw [← map_add, he, e.apply_symm_apply]
  have hlow : n ≤ (T.card+1)^2 := by
    have sub : univ ⊆ (W ×ˢ W).image (fun p => p.1 + p.2) := by
      intro z _
      obtain ⟨a,ha,b,hb,he⟩ := hall z
      exact mem_image.mpr ⟨(a,b),mem_product.mpr ⟨ha,hb⟩,he⟩
    have h' := (card_le_card sub).trans card_image_le
    rwa [card_univ, ZMod.card, card_product, hsize, ← sq] at h'
  have hd : x ≤ T.card := by
    by_contra! hl
    have hv := Nat.pow_le_pow_left (show T.card+1 ≤ x by omega) 2
    omega
  have hstrict : 2*T.card^2 < 5*n := by
    have hT : T.card ≤ S.card := card_erase_le.trans card_image_le
    exact (Nat.mul_le_mul_left 2 (Nat.pow_le_pow_left hT 2)).trans_lt h.1
  refine ⟨n,T.card,hd,hstrict,T,hzero,?_,rfl,hall,?_⟩
  · intro a ha
    obtain ⟨ha₀,haU⟩ := mem_erase.mp ha
    obtain ⟨b,hb,rfl⟩ := mem_image.mp haU
    exact mem_erase.mpr ⟨neg_ne_zero.mpr ha₀,mem_image.mpr ⟨-b,hs b hb,map_neg e b⟩⟩
  · have hsmall : T.card+1 < n := by nlinarith
    by_contra! hf
    have sub : univ ⊆ W := fun z _ => hf z
    have ht := card_le_card sub
    rw [card_univ,ZMod.card,hsize] at ht
    omega

#print axioms graph
end Lewis
