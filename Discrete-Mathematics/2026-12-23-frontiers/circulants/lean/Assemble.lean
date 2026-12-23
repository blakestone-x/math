import Radix
import Mathlib.Tactic.Abel

/-! Erskine and Lewis's order-130 seed, with the pair ±1 reserved
for the special fiber. We count 0 and 65 once each. -/

namespace Lewis
open Finset

def label (i : I) : ℤ := [65,0,7,26,37,47,49,52,61].get i

theorem label_zero : label 0 = 65 := by rfl
theorem label_one : label 1 = 0 := by rfl

private def signed (i : I) (b : Bool) : ZMod 130 :=
  if b then label i else -(label i : ZMod 130)

private def represented (z : ZMod 130) : Prop :=
  z = 0 ∨ (∃ i : I, ∃ b : Bool, z = 1 + signed i b ∨ -z = 1 + signed i b) ∨
  ∃ i k : I, i ≠ k ∧ ∃ b c : Bool, z = signed i b + signed k c

private instance (z : ZMod 130) : Decidable (represented z) := by
  unfold represented
  infer_instance

set_option maxRecDepth 8192 in
set_option maxHeartbeats 2400000 in
private theorem seedFin : ∀ z : Fin 130, represented (z.val : ZMod 130) := by decide +kernel

private theorem seed (z : ZMod 130) : represented z := by
  have h : represented (z.val : ZMod 130) := seedFin ⟨z.val,z.val_lt⟩
  rwa [ZMod.natCast_zmod_val] at h

theorem assemble {G : Type} [AddCommGroup G] (f : G →+ ZMod 130)
    (B : Finset G) (Y : I → Finset G) (M : ℕ)
    (hB : B.card ≤ M) (hY : ∀ i, (Y i).card ≤ M)
    (sym : ∀ i, (i = 0 ∨ i = 1) → ∀ y ∈ Y i, -y ∈ Y i)
    (ss : ∀ z : G, f z = 0 → ∃ a ∈ B, ∃ b ∈ B, a-b=z)
    (mixed : ∀ (i : I) (z : G), f z = 1 + (label i : ZMod 130) →
      ∃ a ∈ B, ∃ b ∈ Y i, a+b=z)
    (ord : ∀ (i k : I), i ≠ k → ∀ z : G, f z = (label i : ZMod 130) + (label k : ZMod 130) →
      ∃ a ∈ Y i, ∃ b ∈ Y k, a+b=z)
    (translate : ∀ i : I, ∃ u : G, f u = 2 * (label i : ZMod 130) ∧ ∀ a ∈ Y i, u-a ∈ Y i) :
    ∃ S : Finset G, S.card ≤ 18*M ∧ (∀ a ∈ S, -a ∈ S) ∧
      ∀ z : G, ∃ a ∈ S, ∃ b ∈ S, a+b=z := by
  classical
  let U := (univ : Finset I).filter (fun i => ¬(i = 0 ∨ i = 1))
  let T := B ∪ (univ.biUnion Y)
  let V := B ∪ (U.biUnion Y)
  let S := T ∪ V.image Neg.neg
  have ht : T.card ≤ 10*M := by
    have hc := card_biUnion_le_card_mul univ Y M (fun i _ => hY i)
    rw [card_univ, Fintype.card_fin] at hc
    exact (card_union_le _ _).trans (by omega)
  have hv : V.card ≤ 8*M := by
    have hc := card_biUnion_le_card_mul U Y M (fun i _ => hY i)
    rw [show U.card = 7 by unfold U; decide] at hc
    exact (card_union_le _ _).trans (by omega)
  have hs : S.card ≤ 18*M := by
    have hc : (V.image Neg.neg).card ≤ V.card := card_image_le
    exact (card_union_le _ _).trans (by omega)
  have bmem (a : G) (ha : a ∈ B) : a ∈ S :=
    mem_union.mpr (.inl (mem_union.mpr (.inl ha)))
  have ymem (i : I) (a : G) (ha : a ∈ Y i) : a ∈ S :=
    mem_union.mpr (.inl (mem_union.mpr (.inr (mem_biUnion.mpr ⟨i,mem_univ _,ha⟩))))
  have vneg (a : G) (ha : a ∈ V) : -a ∈ S :=
    mem_union.mpr (.inr (mem_image_of_mem _ ha))
  have neg (a : G) (ha : a ∈ S) : -a ∈ S := by
    rcases mem_union.mp ha with ht'|hv'
    · rcases mem_union.mp ht' with hb|hy
      · exact vneg a (mem_union.mpr (.inl hb))
      obtain ⟨i,_,hi⟩ := mem_biUnion.mp hy
      by_cases h : i = 0 ∨ i = 1
      · exact ymem i _ (sym i h a hi)
      · have hu : i ∈ U := mem_filter.mpr ⟨mem_univ _,h⟩
        exact vneg a (mem_union.mpr (.inr (mem_biUnion.mpr ⟨i,hu,hi⟩)))
    · obtain ⟨b,hb,rfl⟩ := mem_image.mp hv'
      rw [neg_neg]
      rcases mem_union.mp hb with h|h
      · exact bmem _ h
      · obtain ⟨i,_,hi⟩ := mem_biUnion.mp h
        exact ymem i _ hi
  have shift (i : I) (b : Bool) : ∃ u : G, f u = (label i : ZMod 130) - signed i b ∧
      ∀ a ∈ Y i, a-u ∈ S := by
    cases b
    · obtain ⟨u,hf,hc⟩ := translate i
      refine ⟨u,by simp [hf,signed,two_mul],?_⟩
      intro a ha
      simpa using neg _ (ymem i _ (hc a ha))
    · exact ⟨0,by simp [signed], fun a ha => by simpa using ymem i _ ha⟩
  have mix (i : I) (b : Bool) (z : G) (hz : f z = 1 + signed i b) :
      ∃ a ∈ S, ∃ c ∈ S, a+c=z := by
    obtain ⟨u,hu,hmem⟩ := shift i b
    obtain ⟨a,ha,c,hc,he⟩ := mixed i (z+u) (by rw [map_add,hz,hu]; abel)
    exact ⟨a,bmem _ ha,_,hmem _ hc,by rw [← add_sub_assoc, he, add_sub_cancel_right]⟩
  refine ⟨S,hs,neg,?_⟩
  intro z
  rcases seed (f z) with h|⟨i,b,h|h⟩|⟨i,k,hik,b,c,h⟩
  · obtain ⟨a,ha,b,hb,he⟩ := ss z h
    exact ⟨a,bmem _ ha,-b,neg _ (bmem _ hb),by rwa [← sub_eq_add_neg]⟩
  · exact mix i b z h
  · obtain ⟨a,ha,c,hc,he⟩ := mix i b (-z) (by rwa [map_neg])
    exact ⟨-a,neg _ ha,-c,neg _ hc,by rw [← neg_add, he, neg_neg]⟩
  · obtain ⟨u,hu,hmem⟩ := shift i b
    obtain ⟨v,hv,hmem'⟩ := shift k c
    obtain ⟨a,ha,d,hd,he⟩ := ord i k hik (z+u+v) (by
      rw [map_add,map_add,h,hu,hv]; abel)
    refine ⟨_,hmem _ ha,_,hmem' _ hd,?_⟩
    calc
      _ = a+d-u-v := by abel
      _ = z := by rw [he]; abel

#print axioms assemble
end Lewis
