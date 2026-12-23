import Graph
import Mathlib.Data.Finset.Prod

/-! Full lifts of connection sets under reduction modulo n.
The projection works for all multiplicities, including those sharing
a divisor with n. -/
namespace Robust
open Finset
set_option maxHeartbeats 700000

variable {n m : ℕ} [NeZero n] [NeZero m]

def red (m n : ℕ) : ZMod (m*n) →+* ZMod n :=
  ZMod.castHom (dvd_mul_left n m) (ZMod n)

def pre (m : ℕ) [NeZero m] (S : Finset (ZMod n)) : Finset (ZMod (m*n)) :=
  univ.filter (fun a => red m n a ∈ S)

@[simp] theorem mem_pre {S : Finset (ZMod n)} {a : ZMod (m*n)} :
    a ∈ pre m S ↔ red m n a ∈ S := by simp [pre]

def fiber (m : ℕ) [NeZero m] (x : ZMod n) : Finset (ZMod (m*n)) := pre m {x}

@[simp] theorem mem_fiber {x : ZMod n} {a : ZMod (m*n)} :
    a ∈ fiber m x ↔ red m n a = x := by simp [fiber]

private theorem entries (m : ℕ) [NeZero m] (S : Finset (ZMod n)) :
    pre m S = (S ×ˢ range m).image
      (fun t : ZMod n × ℕ => (↑(t.1.val+n*t.2) : ZMod (m*n))) := by
  ext a
  rw [mem_pre]
  constructor
  · intro ha
    have eq : (↑a.val : ZMod n) = red m n a := by
      rw [← map_natCast (red m n),ZMod.natCast_zmod_val]
    obtain ⟨i,hi⟩ := (ZMod.natCast_eq_iff _ _ _).mp eq
    have lt : i<m := by
      apply Nat.lt_of_mul_lt_mul_left (a:=n)
      exact (show n*i ≤ a.val by omega).trans_lt (a.val_lt.trans_eq (Nat.mul_comm _ _))
    exact mem_image.mpr ⟨(red m n a,i),mem_product.mpr ⟨ha, mem_range.mpr lt⟩,
      by simp only [← hi,ZMod.natCast_zmod_val]⟩
  · intro ha
    obtain ⟨⟨x,i⟩,hx,rfl⟩ := mem_image.mp ha
    change red m n ↑(x.val+n*i) ∈ S
    rw [map_natCast,(ZMod.natCast_eq_iff _ _ x).mpr ⟨i,rfl⟩]
    exact (mem_product.mp hx).1

theorem pre_card (m : ℕ) [NeZero m] (S : Finset (ZMod n)) :
    (pre m S).card = m*S.card := by
  have h (x : ZMod n) (i : ℕ) (hi : i<m) : x.val+n*i < m*n := by
    calc
      _ < n+n*i := Nat.add_lt_add_right x.val_lt _
      _ = (i+1)*n := by ring
      _ ≤ _ := Nat.mul_le_mul_right _ hi
  rw [entries,card_image_of_injOn,card_product,card_range,mul_comm]
  rintro ⟨a,i⟩ ha ⟨b,j⟩ hb eq
  have hi : i<m := mem_range.mp (mem_product.mp ha).2
  have hj : j<m := mem_range.mp (mem_product.mp hb).2
  have e := congrArg (red m n) eq
  dsimp only at e
  rw [map_natCast,map_natCast,(ZMod.natCast_eq_iff _ _ a).mpr ⟨i,rfl⟩,
    (ZMod.natCast_eq_iff _ _ b).mpr ⟨j,rfl⟩] at e
  subst b
  have ev := congrArg ZMod.val eq
  dsimp only at ev
  rw [ZMod.val_natCast_of_lt (h a i hi),ZMod.val_natCast_of_lt (h a j hj)] at ev
  exact Prod.ext rfl (Nat.eq_of_mul_eq_mul_left (NeZero.pos n) (Nat.add_left_cancel ev))

theorem fiber_card (m : ℕ) [NeZero m] (x : ZMod n) :
    (fiber m x).card = m := by rw [fiber,pre_card,card_singleton,mul_one]

def Via {N : ℕ} (S : Finset (ZMod N)) (z a : ZMod N) : Prop := a ∈ S ∧ z-a ∈ S

theorem two_fibers (S : Finset (ZMod n)) (z : ZMod (m*n))
    (cov : ∀ t : ZMod n, ∃ x ∈ S, ∃ y ∈ S, x ≠ y ∧ x+y=t) :
    ∃ J : Finset (ZMod (m*n)), J.card = 2*m ∧ ∀ a ∈ J, Via (pre m S) z a := by
  obtain ⟨x,hx,y,hy,hne,he⟩ := cov (red m n z)
  have dis : Disjoint (fiber m x) (fiber m y) :=
    disjoint_left.mpr (fun a h k => hne ((mem_fiber.mp h).symm.trans (mem_fiber.mp k)))
  refine ⟨fiber m x ∪ fiber m y,?_,?_⟩
  · rw [card_union_of_disjoint dis,fiber_card,fiber_card,two_mul]
  intro a ha
  simp only [Via,mem_pre,map_sub,← he]
  rcases mem_union.mp ha with f|f
  · rw [mem_fiber.mp f,add_sub_cancel_left];exact ⟨hx,hy⟩
  · rw [mem_fiber.mp f,add_sub_cancel_right];exact ⟨hy,hx⟩

#print axioms two_fibers
end Robust
