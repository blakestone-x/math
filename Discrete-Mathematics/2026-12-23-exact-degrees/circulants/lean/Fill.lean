import Graph
import Pad

/-! Degree padding on an even cycle. Insert the half-turn, pad to
the desired odd size and remove the half-turn for an even degree. -/
namespace Transfer
open Finset

variable {n : ℕ} [NeZero n]
def half (n : ℕ) : ZMod n := ↑(n/2)

theorem fixed {x : ZMod n} (hx : -x = x) : x = 0 ∨ x = half n := by
  by_cases h : x = 0
  · exact .inl h
  have : NeZero x := ⟨h⟩
  have t := ZMod.val_neg_of_ne_zero x
  rw [hx] at t
  have lt := x.val_lt
  right
  unfold half
  rw [← show x.val = n/2 by omega, ZMod.natCast_zmod_val]

theorem halves (hn : n%2=0) : half n ≠ 0 ∧ -half n = half n := by
  have hp := NeZero.pos n
  have hv : (half n).val = n/2 := ZMod.val_natCast_of_lt (by omega)
  have hz : half n ≠ 0 := by
    intro h
    rw [h,ZMod.val_zero] at hv
    omega
  have : NeZero (half n) := ⟨hz⟩
  refine ⟨hz, ZMod.val_injective n ?_⟩
  rw [ZMod.val_neg_of_ne_zero,hv]
  omega

theorem finish (d : ℕ) (hd : d+1 < n) (hn : n%2 = 0)
    (S : Finset (ZMod n)) (hs : ∀ x ∈ S, -x ∈ S) (hf : ∀ x ∈ S, -x ≠ x)
    (hc : S.card+1 < d) (ha : ∀ z : ZMod n, ∃ x ∈ S, ∃ y ∈ S, x+y=z) :
    Lewis.ExactTwo n d := by
  obtain ⟨h0,hi⟩ := halves hn
  have hnone : (0:ZMod n) ∉ S := fun h => hf _ h neg_zero
  have ht : ∀ x ∈ insert (half n) S, -x ∈ insert (half n) S := by
    intro x hx
    rcases mem_insert.mp hx with rfl|h
    · exact mem_insert.mpr (.inl hi)
    · exact mem_insert.mpr (.inr (hs _ h))
  let D := d+1-d%2
  obtain ⟨T,sub,no,sym,sz⟩ := Cubic.pad n D (by unfold D; omega)
    (by unfold D; omega) (insert (half n) S) (by simp [hnone,Ne.symm h0]) ht
    (by have := card_insert_le (half n) S; unfold D; omega)
  have extend : ∃ U : Finset (ZMod n), S ⊆ U ∧ 0 ∉ U ∧ (∀ x ∈ U, -x ∈ U) ∧ U.card = d := by
    by_cases h : d%2=1
    · exact ⟨T,(subset_insert _ S).trans sub,no,sym,by unfold D at sz;omega⟩
    refine ⟨T.erase (half n),?_,fun a => no (mem_erase.mp a).2,?_,?_⟩
    · intro x hx
      refine mem_erase.mpr ⟨?_,sub (mem_insert_of_mem hx)⟩
      intro e
      subst x
      exact hf _ hx hi
    · intro x hx
      obtain ⟨hne,hx⟩ := mem_erase.mp hx
      refine mem_erase.mpr ⟨?_,sym _ hx⟩
      intro e
      exact hne (by rw [← neg_neg x,e,hi])
    · rw [card_erase_of_mem (sub (mem_insert_self _ _))]
      unfold D at sz
      omega
  obtain ⟨U,hsub,hu,hsy,he⟩ := extend
  refine ⟨U,hu,hsy,he,?_,?_⟩
  · intro z
    obtain ⟨a,h,b,k,h'⟩ := ha z
    exact ⟨a,mem_insert_of_mem (hsub h),b,mem_insert_of_mem (hsub k),h'⟩
  · by_contra! h
    have h' := card_le_card (show univ ⊆ insert (0:ZMod n) U from fun x _ => h x)
    rw [card_univ,ZMod.card,card_insert_of_notMem hu,he] at h'
    omega
#print axioms finish
end Transfer
