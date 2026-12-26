import Mathlib.Data.Set.Basic

set_option autoImplicit false
namespace ZhaoZhao

variable {V : Type*}
def Hom (A : V → V → Prop) (f : V → V) : Prop :=
  ∀ ⦃x y : V⦄, A x y → A (f x) (f y)

def Adj (A : V → V → Prop) (x y : V) : Prop := A x y ∨ A y x

def RigidCore (A : V → V → Prop) (H : V → Prop) : Prop :=
  ∀ g : Subtype H → Subtype H,
    (∀ ⦃x y : Subtype H⦄, A x.val y.val → A (g x).val (g y).val) →
    ∀ x, g x = x

def Allowed (A : V → V → Prop) (parent : V → V) (x y : V) : Prop :=
 (A x (parent x) → A y (parent x)) ∧
 (A (parent x) x → A (parent x) y)

theorem hom_adj {A : V → V → Prop} {f : V → V} (hf : Hom A f)
    {x y : V} (h : Adj A x y) : Adj A (f x) (f y) := by
  rcases h with h | h
  · exact Or.inl (hf h)
  · exact Or.inr (hf h)

theorem fixes_core (A : V → V → Prop) (H : V → Prop) (parent r f : V → V)
    (rig : RigidCore A H)
    (hrange : ∀ x, H (r x)) (hrfix : ∀ x, H x → r x = x)
    (hr : Hom A r) (hf : Hom A f)
    (huniq : ∀ x, ¬ H x → ∀ y, Adj A x y → y = parent x)
    (hdeg : ∀ x, H x → ∃ y z, H y ∧ H z ∧ y ≠ z ∧ Adj A x y ∧ Adj A x z) :
    ∀ x, H x → f x = x := by
  let g : Subtype H → Subtype H := fun x => ⟨r (f x.val), hrange _⟩
  have hg : ∀ ⦃x y : Subtype H⦄, A x.val y.val → A (g x).val (g y).val := by
    intro x y h
    exact hr (hf h)
  have hrf : ∀ x, H x → r (f x) = x := by
    intro x hx
    exact congrArg Subtype.val (rig g hg ⟨x, hx⟩)
  intro x hx
  have hfx : H (f x) := by
    by_contra hy
    obtain ⟨y, z, hyH, hzH, hyz, hxy, hxz⟩ := hdeg x hx
    have e1 := huniq (f x) hy (f y) (hom_adj hf hxy)
    have e2 := huniq (f x) hy (f z) (hom_adj hf hxz)
    exact hyz ((hrf y hyH).symm.trans ((congrArg r (e1.trans e2.symm)).trans (hrf z hzH)))
  exact (hrfix (f x) hfx).symm.trans (hrf x hx)

theorem hom_from_leaf_choices (A : V → V → Prop) (H : V → Prop)
    (parent f : V → V)
    (hparent : ∀ x, ¬ H x → H (parent x))
    (huniq : ∀ x, ¬ H x → ∀ y, Adj A x y → y = parent x)
    (hfix : ∀ x, H x → f x = x)
    (hallowed : ∀ x, ¬ H x → Allowed A parent x (f x)) :
    Hom A f := by
  intro x y he
  by_cases hx : H x
  · by_cases hy : H y
    · rw [hfix x hx, hfix y hy]
      exact he
    · have ep := huniq y hy x (Or.inr he)
      rw [hfix x hx, ep]
      exact (hallowed y hy).2 (ep ▸ he)
  · have ep := huniq x hx y (Or.inl he)
    have hy : H y := ep ▸ hparent x hx
    rw [hfix y hy, ep]
    exact (hallowed x hx).1 (ep ▸ he)

theorem endomorphism_iff_leaf_choices (A : V → V → Prop) (H : V → Prop)
    (parent r f : V → V)
    (rig : RigidCore A H)
    (hrange : ∀ x, H (r x)) (hrfix : ∀ x, H x → r x = x) (hr : Hom A r)
    (hparent : ∀ x, ¬ H x → H (parent x))
    (huniq : ∀ x, ¬ H x → ∀ y, Adj A x y → y = parent x)
    (hdeg : ∀ x, H x → ∃ y z, H y ∧ H z ∧ y ≠ z ∧ Adj A x y ∧ Adj A x z) :
    Hom A f ↔ (∀ x, H x → f x = x) ∧
      (∀ x, ¬ H x → Allowed A parent x (f x)) := by
  constructor
  · intro hf
    have hc := fixes_core A H parent r f rig hrange hrfix hr hf huniq hdeg
    refine ⟨hc, ?_⟩
    intro x hx
    constructor
    · intro he
      have hh := hf he
      rwa [hc (parent x) (hparent x hx)] at hh
    · intro he
      have hh := hf he
      rwa [hc (parent x) (hparent x hx)] at hh
  · rintro ⟨hc, ha⟩
    exact hom_from_leaf_choices A H parent f hparent huniq hc ha

theorem leaf_choice_self_or_core (A : V → V → Prop) (H : V → Prop)
    (parent : V → V)
    (huniq : ∀ x, ¬ H x → ∀ y, Adj A x y → y = parent x)
    (hhas : ∀ x, ¬ H x → Adj A x (parent x))
    (hinj : ∀ x y, ¬ H x → ¬ H y → parent x = parent y → x = y)
    (x y : V) (hx : ¬ H x) (ha : Allowed A parent x y) :
    y = x ∨ H y := by
  by_cases hy : H y
  · exact Or.inr hy
  · left
    have h : Adj A y (parent x) := by
      rcases hhas x hx with hh | hh
      · exact Or.inl (ha.1 hh)
      · exact Or.inr (ha.2 hh)
    exact hinj y x hy hx (huniq y hy (parent x) h).symm

theorem all_maps_idempotent (A : V → V → Prop) (H : V → Prop)
    (parent f : V → V)
    (huniq : ∀ x, ¬ H x → ∀ y, Adj A x y → y = parent x)
    (hhas : ∀ x, ¬ H x → Adj A x (parent x))
    (hinj : ∀ x y, ¬ H x → ¬ H y → parent x = parent y → x = y)
    (hfix : ∀ x, H x → f x = x)
    (hallowed : ∀ x, ¬ H x → Allowed A parent x (f x)) :
    ∀ x, f (f x) = f x := by
  intro x
  by_cases hx : H x
  · exact hfix (f x) ((hfix x hx).symm ▸ hx)
  · rcases leaf_choice_self_or_core A H parent huniq hhas hinj x (f x) hx (hallowed x hx) with he | he
    · exact congrArg f he
    · exact hfix (f x) he

theorem exists_core_retraction (A : V → V → Prop) (H : V → Prop)
    (parent : V → V)
    (hparent : ∀ x, ¬ H x → H (parent x))
    (huniq : ∀ x, ¬ H x → ∀ y, Adj A x y → y = parent x)
    (htarget : ∀ x, ¬ H x → ∃ y, H y ∧ Allowed A parent x y) :
    ∃ r : V → V, (∀ x, H (r x)) ∧ (∀ x, H x → r x = x) ∧ Hom A r := by
  classical
  let r : V → V := fun x => if hx : H x then x else Classical.choose (htarget x hx)
  have hrange : ∀ x, H (r x) := by
    intro x
    by_cases hx : H x
    · simpa [r, hx] using hx
    · rw [show r x = Classical.choose (htarget x hx) by simp [r, hx]]
      exact (Classical.choose_spec (htarget x hx)).1
  have hrfix : ∀ x, H x → r x = x := by
    intro x hx
    simp [r, hx]
  have ha : ∀ x, ¬ H x → Allowed A parent x (r x) := by
    intro x hx
    rw [show r x = Classical.choose (htarget x hx) by simp [r, hx]]
    exact (Classical.choose_spec (htarget x hx)).2
  exact ⟨r, hrange, hrfix, hom_from_leaf_choices A H parent r hparent huniq hrfix ha⟩

theorem sparse_endomorphism_iff (A : V → V → Prop) (H : V → Prop)
    (parent f : V → V)
    (rig : RigidCore A H)
    (hparent : ∀ x, ¬ H x → H (parent x))
    (huniq : ∀ x, ¬ H x → ∀ y, Adj A x y → y = parent x)
    (htarget : ∀ x, ¬ H x → ∃ y, H y ∧ Allowed A parent x y)
    (hdeg : ∀ x, H x → ∃ y z, H y ∧ H z ∧ y ≠ z ∧ Adj A x y ∧ Adj A x z) :
    Hom A f ↔ (∀ x, H x → f x = x) ∧
      (∀ x, ¬ H x → Allowed A parent x (f x)) := by
  obtain ⟨r, hrange, hrfix, hr⟩ := exists_core_retraction A H parent hparent huniq htarget
  exact endomorphism_iff_leaf_choices A H parent r f rig hrange hrfix hr hparent huniq hdeg

theorem sparse_image_iff_core_or_fixed_leaf (A : V → V → Prop) (H : V → Prop)
    (parent f : V → V)
    (huniq : ∀ x, ¬ H x → ∀ y, Adj A x y → y = parent x)
    (hhas : ∀ x, ¬ H x → Adj A x (parent x))
    (hinj : ∀ x y, ¬ H x → ¬ H y → parent x = parent y → x = y)
    (hfix : ∀ x, H x → f x = x)
    (hallowed : ∀ x, ¬ H x → Allowed A parent x (f x))
    (x : V) :
    (∃ y, f y = x) ↔ H x ∨ (¬ H x ∧ f x = x) := by
  have hidem := all_maps_idempotent A H parent f huniq hhas hinj hfix hallowed
  constructor
  · rintro ⟨y, rfl⟩
    by_cases h : H (f y)
    · exact Or.inl h
    · exact Or.inr ⟨h, hidem y⟩
  · rintro (h | ⟨_, h⟩)
    · exact ⟨x, hfix x h⟩
    · exact ⟨x, h⟩

#print axioms exists_core_retraction
#print axioms sparse_endomorphism_iff
#print axioms sparse_image_iff_core_or_fixed_leaf
#print axioms fixes_core
#print axioms endomorphism_iff_leaf_choices
#print axioms leaf_choice_self_or_core
#print axioms all_maps_idempotent
end ZhaoZhao
