import Lines
import Mathlib.Data.ZMod.ValMinAbs

namespace Sharp
open Finset Transfer
variable {n : ℕ} [NeZero n]
set_option maxHeartbeats 700000
def slopeSq (x : ZMod n) := x.valMinAbs.natAbs^2

theorem small_slope (x : ZMod n) : slopeSq x < n^2+16 := by
  have h := ZMod.natAbs_valMinAbs_le x
  exact (Nat.pow_le_pow_left (show x.valMinAbs.natAbs ≤ n by omega) 2).trans_lt (by omega)

theorem signed_label (x : ZMod n) (hx : -x ≠ x) :
    (-x).valMinAbs = -x.valMinAbs := by
  apply ZMod.valMinAbs_neg_of_ne_half
  intro e
  apply hx
  have a : x+x = 0 := by
    have h := (ZMod.natCast_eq_zero_iff (x.val+x.val) n).mpr (dvd_of_eq (by omega))
    rwa [Nat.cast_add,ZMod.natCast_zmod_val] at h
  exact neg_eq_of_add_eq_zero_right a

def fixedSet (n : ℕ) : Finset (ZMod n) := {0,half n}

theorem is_fixed {x : ZMod n} (h : -x=x) : x ∈ fixedSet n := by
  simpa [fixedSet] using fixed h

theorem fixed_card (n : ℕ) : (fixedSet n).card ≤ 2 := by
  exact (card_insert_le _ _).trans (by simp)

private theorem doubles (z : ZMod n) :
    ∃ D : Finset (ZMod n), D.card ≤ 2 ∧ ∀ x, x+x=z → x ∈ D := by
  by_cases h : ∃ y, y+y=z
  · obtain ⟨y,hy⟩ := h
    refine ⟨(fixedSet n).image (·+y),card_image_le.trans (fixed_card _),?_⟩
    intro x hx
    have e : -(x-y) = x-y := by
      apply neg_eq_of_add_eq_zero_right
      rw [show x-y+(x-y)=x+x-(y+y) by abel,hx,hy,sub_self]
    exact mem_image.mpr ⟨x-y,is_fixed e,sub_add_cancel _ _⟩
  exact ⟨∅,by simp,fun x hx => False.elim (h ⟨x,hx⟩)⟩

theorem many {k : ℕ} (z : ZMod n) (hz : z+z ≠ 0) (B M : Finset (ZMod n))
    (b : B.card ≤ 144) (size : 2*k+296 ≤ n)
    (reach : ∀ x y, x+y=z → -x ≠ x → -y ≠ y → slopeSq x ≠ slopeSq y →
      x ∉ B → y ∉ B → x ∈ M) : 2*k ≤ M.card := by
  let C := fixedSet n ∪ B
  let E := C.image (fun x => z-x)
  obtain ⟨D,d,s⟩ := doubles z
  have u : univ ⊆ M ∪ (D ∪ (C ∪ E)) := by
    intro x _
    by_contra no
    simp only [mem_union,not_or] at no
    obtain ⟨m,d',r,t⟩ := no
    have v : z-x ∉ C := fun f => t (mem_image.mpr ⟨z-x,f,sub_sub_cancel z x⟩)
    simp only [C,mem_union,not_or] at r v
    apply m
    refine reach x (z-x) (add_sub_cancel _ _) (fun e => r.1 (is_fixed e))
      (fun e => v.1 (is_fixed e)) ?_ r.2 v.2
    intro e
    have a : x.valMinAbs.natAbs = (z-x).valMinAbs.natAbs :=
      Nat.pow_left_injective (by decide : (2:ℕ) ≠ 0) e
    have g : x.valMinAbs = (z-x).valMinAbs ∨ x.valMinAbs = -(z-x).valMinAbs := by omega
    rcases g with g|g
    · have h : x = z-x := by simpa using congrArg (fun j : ℤ => (j:ZMod n)) g
      exact d' (s x (by nth_rw 2 [h];exact add_sub_cancel _ _))
    · have h : x = -(z-x) := by simpa using congrArg (fun j : ℤ => (j:ZMod n)) g
      have eq : z = 0 := by
        calc
          z = x+(z-x) := (add_sub_cancel _ _).symm
          _ = 0 := by nth_rw 1 [h];rw [neg_add_cancel]
      exact hz (by rw [eq,zero_add])
  have a := card_le_card u
  rw [card_univ,ZMod.card] at a
  have cm : C.card ≤ (fixedSet n).card+B.card := card_union_le _ _
  have em : E.card ≤ C.card := card_image_le
  have := fixed_card n
  have := card_union_le M (D ∪ (C ∪ E))
  have := card_union_le D (C ∪ E)
  have := card_union_le C E
  omega
end Sharp
