import Mathlib.Data.Set.Basic

set_option autoImplicit false
namespace ZhaoZhaoDense

variable {V : Type*}
def Hom (A : V → V → Prop) (f : V → V) : Prop :=
  ∀ ⦃x y : V⦄, A x y → A (f x) (f y)

def Retr (A : V → V → Prop) (f : V → V) : Prop :=
  Hom A f ∧ ∀ x, f (f x) = f x

def Digon (A : V → V → Prop) (x y : V) : Prop :=
  x ≠ y ∧ ¬ A x y ∧ ¬ A y x

def PureTarget (A : V → V → Prop) (x y : V) : Prop :=
  ∀ z, z ≠ x → z ≠ y → A y z ∧ A z y

def UniqueMates (A : V → V → Prop) : Prop :=
  ∀ x y z, Digon A x y → Digon A x z → y = z

def CrossPresent (A : V → V → Prop) : Prop :=
  ∀ x y u v, Digon A x y → Digon A u v →
    x ≠ u → x ≠ v → y ≠ u → y ≠ v → A x u ∧ A u x

def NoCommonMissing (A : V → V → Prop) : Prop :=
  ∀ x y z, Digon A x y → z ≠ x → z ≠ y →
    (A x z ∧ A z x) ∨ (A y z ∧ A z y)

theorem digon_symm {A : V → V → Prop} {x y : V} (h : Digon A x y) :
    Digon A y x := ⟨h.1.symm, h.2.2, h.2.1⟩

theorem moved_digon {A : V → V → Prop} {f : V → V}
    (loopless : ∀ x, ¬ A x x) (hr : Retr A f) (x : V) (hx : f x ≠ x) :
    Digon A x (f x) := by
  refine ⟨hx.symm, ?_, ?_⟩
  · intro h
    have hh := hr.1 h
    rw [hr.2 x] at hh
    exact loopless (f x) hh
  · intro h
    have hh := hr.1 h
    rw [hr.2 x] at hh
    exact loopless (f x) hh

theorem necessary_pure_target {A : V → V → Prop} {f : V → V}
    (loopless : ∀ x, ¬ A x x) (hu : UniqueMates A)
    (hc : CrossPresent A) (hn : NoCommonMissing A)
    (hr : Retr A f) (x : V) (hx : f x ≠ x) :
    PureTarget A x (f x) := by
  intro z hzx hzy
  have hd := moved_digon loopless hr x hx
  by_cases hz : f z = z
  · rcases hn x (f x) z hd hzx hzy with h | h
    · constructor
      · simpa [hz] using hr.1 h.1
      · simpa [hz] using hr.1 h.2
    · exact h
  · have hd2 := moved_digon loopless hr z hz
    have hfxfz : f x ≠ f z := by
      intro he
      have hzz := digon_symm hd2
      rw [← he] at hzz
      exact hzx (hu (f x) z x hzz (digon_symm hd))
    have hxfz : x ≠ f z := by
      intro he
      have hzz := digon_symm hd2
      rw [← he] at hzz
      exact hzy (hu x z (f x) hzz hd)
    exact hc (f x) x z (f z) (digon_symm hd) hd2 hzy.symm hfxfz hzx.symm hxfz

theorem retraction_iff_pure_moves (A : V → V → Prop) (f : V → V)
    (loopless : ∀ x, ¬ A x x) (hu : UniqueMates A)
    (hc : CrossPresent A) (hn : NoCommonMissing A) :
    Retr A f ↔ ∀ x, f x ≠ x → Digon A x (f x) ∧ PureTarget A x (f x) ∧ f (f x) = f x := by
  constructor
  · intro hr x hx
    exact ⟨moved_digon loopless hr x hx, necessary_pure_target loopless hu hc hn hr x hx, hr.2 x⟩
  · intro hp
    have hid : ∀ x, f (f x) = f x := by
      intro x
      by_cases hx : f x = x
      · exact congrArg f hx
      · exact (hp x hx).2.2
    refine ⟨?_, hid⟩
    intro x y he
    have hxy : x ≠ y := by
      intro h
      exact loopless x (h.symm ▸ he)
    by_cases hx : f x = x
    · by_cases hy : f y = y
      · simpa [hx, hy] using he
      · have hyx : x ≠ f y := by
          intro h
          exact (hp y hy).1.2.2 (h ▸ he)
        rw [hx]
        exact ((hp y hy).2.1 x hxy hyx).2
    · by_cases hy : f y = y
      · have hyx : y ≠ f x := by
          intro h
          exact (hp x hx).1.2.1 (h ▸ he)
        rw [hy]
        exact ((hp x hx).2.1 y hxy.symm hyx).1
      · have hfyx : f y ≠ x := by
          intro h
          apply hx
          exact (congrArg f h).symm.trans ((hid y).trans h)
        have hfyfx : f y ≠ f x := by
          intro h
          have hd := digon_symm (hp y hy).1
          rw [h] at hd
          exact hxy.symm (hu (f x) y x hd (digon_symm (hp x hx).1))
        exact ((hp x hx).2.1 (f y) hfyx hfyfx).1

theorem unique_move_target (A : V → V → Prop) (f : V → V)
    (loopless : ∀ x, ¬ A x x) (hu : UniqueMates A)
    (hr : Retr A f) (x y : V) (h : Digon A x y) :
    f x = x ∨ f x = y := by
  by_cases hx : f x = x
  · exact Or.inl hx
  · exact Or.inr (hu x (f x) y (moved_digon loopless hr x hx) h)

theorem no_double_collapse (A : V → V → Prop) (f : V → V)
    (loopless : ∀ x, ¬ A x x) (hu : UniqueMates A)
    (hr : Retr A f) (x y : V) (h : Digon A x y) :
    f x = x ∨ f y = y := by
  rcases unique_move_target A f loopless hu hr x y h with hx | hx
  · exact Or.inl hx
  · right
    have hh := hr.2 x
    rwa [hx] at hh

#print axioms moved_digon
#print axioms necessary_pure_target
#print axioms retraction_iff_pure_moves
#print axioms unique_move_target
#print axioms no_double_collapse
end ZhaoZhaoDense
