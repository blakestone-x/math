import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Fintype.Card

/-! Exact degree by adding unused inverse pairs and, if needed, an involution. -/
namespace Cubic
open Finset

private theorem free_even {n : ℕ} (R : Finset (ZMod n))
    (hsymm : ∀ x ∈ R, -x ∈ R) (hfree : ∀ x ∈ R, -x ≠ x) : R.card % 2 = 0 := by
  induction R using Finset.strongInductionOn with
  | _ R ih =>
    rcases R.eq_empty_or_nonempty with h | ⟨x,hx⟩
    · simp [h]
    have hy := hsymm x hx
    have hne := hfree x hx
    have hy' : -x ∈ R.erase x := mem_erase.mpr ⟨hne, hy⟩
    let U := (R.erase x).erase (-x)
    have hU : U ⊂ R := by
      exact ⟨fun _ h => (mem_erase.mp (mem_erase.mp h).2).2,
        fun h => (mem_erase.mp (h hy)).1 rfl⟩
    have hm (z : ZMod n) : z ∈ U ↔ z ≠ -x ∧ z ≠ x ∧ z ∈ R := by
      simp only [U, mem_erase]
    have hp : U.card % 2 = 0 := by
      apply ih U hU
      · intro z hz
        obtain ⟨a,b,c⟩ := (hm z).mp hz
        exact (hm (-z)).mpr ⟨fun h => b (neg_injective h),
          fun h => a (by rw [← h, neg_neg]), hsymm z c⟩
      · exact fun z hz => hfree z ((hm z).mp hz).2.2
    have hc : U.card = R.card - 1 - 1 := by
      unfold U; rw [card_erase_of_mem hy', card_erase_of_mem hx]
    have ht : 0 < (R.erase x).card := card_pos.mpr ⟨_,hy'⟩
    rw [card_erase_of_mem hx] at ht
    omega

private theorem grow {n D : ℕ} (hn : D < n) (hp : (n % 2 = 0 ↔ D % 2 = 1))
    (S : Finset (ZMod n)) (hs : 0 ∉ S) (hsymm : ∀ x ∈ S, -x ∈ S) (hc : S.card < D) :
    ∃ U : Finset (ZMod n), S ⊆ U ∧ 0 ∉ U ∧ (∀ x ∈ U, -x ∈ U) ∧ S.card < U.card ∧ U.card ≤ D := by
  have : NeZero n := ⟨by omega⟩
  let R := (insert (0 : ZMod n) S : Finset (ZMod n))ᶜ
  have hR : R.card = n - (S.card + 1) := by
    unfold R; rw [card_compl, ZMod.card, card_insert_of_notMem hs]
  have hm (x : ZMod n) : x ∈ R ↔ x ≠ 0 ∧ x ∉ S := by simp [R]
  have hsym : ∀ x ∈ R, -x ∈ R := by
    intro x hx
    obtain ⟨h0,h1⟩ := (hm x).mp hx
    exact (hm (-x)).mpr ⟨neg_ne_zero.mpr h0, fun h => h1 (by simpa using hsymm (-x) h)⟩
  by_cases h : ∃ x ∈ R, -x = x
  · obtain ⟨x,hx,hfix⟩ := h
    obtain ⟨h0,h1⟩ := (hm x).mp hx
    refine ⟨insert x S, subset_insert x S, ?_, ?_, ?_⟩
    · simp [hs, Ne.symm h0]
    · intro y hy
      rcases mem_insert.mp hy with rfl | hy
      · exact mem_insert.mpr (.inl hfix)
      · exact mem_insert.mpr (.inr (hsymm y hy))
    · rw [card_insert_of_notMem h1]; omega
  · have hfree : ∀ x ∈ R, -x ≠ x := fun x hx he => h ⟨x,hx,he⟩
    have hev := free_even R hsym hfree
    obtain ⟨x,hx⟩ := card_pos.mp (show 0 < R.card by omega)
    obtain ⟨h0,h1⟩ := (hm x).mp hx
    obtain ⟨k0,k1⟩ := (hm (-x)).mp (hsym x hx)
    have h2 : -x ∉ insert x S := by simp [hfree x hx, k1]
    refine ⟨insert (-x) (insert x S), fun _ hy => mem_insert.mpr (.inr (mem_insert.mpr (.inr hy))),
      ?_, ?_, ?_⟩
    · simp only [mem_insert, hs, Ne.symm h0, Ne.symm k0, or_self, not_false_eq_true]
    · intro y hy
      rcases mem_insert.mp hy with rfl | hy
      · simp
      rcases mem_insert.mp hy with rfl | hy
      · exact mem_insert_self _ _
      · exact mem_insert.mpr (.inr (mem_insert.mpr (.inr (hsymm y hy))))
    · rw [card_insert_of_notMem h2, card_insert_of_notMem h1]
      omega

theorem pad (n D : ℕ) (hn : D < n) (hp : (n % 2 = 0 ↔ D % 2 = 1))
    (S : Finset (ZMod n)) (hs : 0 ∉ S) (hsymm : ∀ x ∈ S, -x ∈ S) (hc : S.card < D) :
    ∃ T : Finset (ZMod n), S ⊆ T ∧ 0 ∉ T ∧ (∀ x ∈ T, -x ∈ T) ∧ T.card = D := by
  obtain ⟨U,hsub,h0,hsym,hl,hu⟩ := grow hn hp S hs hsymm hc
  rcases hu.eq_or_lt with h|h
  · exact ⟨U,hsub,h0,hsym,h⟩
  obtain ⟨T,hUT,h0',hsym',hc'⟩ := pad n D hn hp U h0 hsym h
  exact ⟨T,fun _ hx => hUT (hsub hx),h0',hsym',hc'⟩
termination_by D - S.card
decreasing_by omega

#print axioms pad
end Cubic
