import Mathlib.Order.Extension.Linear
import Mathlib.Data.Finset.Sort
import Insert
namespace ChanPakInsertion
open scoped BigOperators
variable {α:Type*} [Fintype α]

def weakRel (r:α→α→Prop) (x y:α):Prop := x=y∨r x y

@[implicit_reducible] noncomputable def weakPartial (r:α→α→Prop)
    (hir:∀x,¬r x x) (htr:∀x y z,r x y → r y z → r x z):
    IsPartialOrder α (weakRel r) where
  refl x:=Or.inl rfl
  trans x y z hxy hyz:=by
    rcases hxy with rfl|h <;> rcases hyz with rfl|h' <;> first | exact Or.inl rfl | exact Or.inr h | exact Or.inr h' | exact Or.inr (htr _ _ _ h h')
  antisymm x y hxy hyx:=by
    rcases hxy with rfl|h
    · rfl
    · rcases hyx with rfl|h'
      · rfl
      · exact False.elim (hir x (htr _ _ _ h h'))

@[implicit_reducible] def weakPO (w:α→α→Prop) [IsPartialOrder α w]:PartialOrder α where
  le:=w
  le_refl:=fun x=>refl x
  le_trans:=fun _ _ _ h₁ h₂=>_root_.trans h₁ h₂
  le_antisymm:=fun _ _ h₁ h₂=>antisymm h₁ h₂

noncomputable def rankFromWeak (w:α→α→Prop) [IsPartialOrder α w]:
    α≃Fin (Fintype.card α) := by
  classical
  letI : PartialOrder α := weakPO w
  letI : Fintype (LinearExtension α) := ‹Fintype α›
  exact (Fintype.orderIsoFinOfCardEq (LinearExtension α) rfl).symm.toEquiv

theorem rankFromWeak_strict (w:α→α→Prop) [IsPartialOrder α w] (x y:α) (h:w x y) (hne:x≠y):
    rankFromWeak w x<rankFromWeak w y := by
  letI : PartialOrder α := weakPO w
  letI : Fintype (LinearExtension α) := ‹Fintype α›
  let e:=Fintype.orderIsoFinOfCardEq (LinearExtension α) rfl
  change e.symm x<e.symm y
  exact e.symm.lt_iff_lt.mpr (lt_of_le_of_ne ((toLinearExtension (α:=α)).monotone h) hne)

theorem orders_nonempty (r:α→α→Prop) (hir:∀x,¬r x x)
    (htr:∀x y z,r x y → r y z → r x z):
    Nonempty (Orders r (Fintype.card α)) := by
  letI := weakPartial r hir htr
  refine ⟨⟨rankFromWeak (weakRel r),?_⟩⟩
  intro x y h
  exact rankFromWeak_strict _ _ _ (Or.inr h) (fun he=>hir x (he.symm ▸ h))

def addWeak (w:α→α→Prop) (u v:α) (x y:α):Prop := w x y∨w x u∧w v y

omit [Fintype α] in
theorem addWeak_partial (w:α→α→Prop) [IsPartialOrder α w] (u v:α) (h:¬w v u):
    IsPartialOrder α (addWeak w u v) where
  refl x:=Or.inl (refl x)
  trans x y z hxy hyz:=by
    obtain hxy|⟨hxu,hvy⟩:=hxy <;> obtain hyz|⟨hyu,hvz⟩:=hyz
    · exact Or.inl (_root_.trans hxy hyz)
    · exact Or.inr ⟨_root_.trans hxy hyu,hvz⟩
    · exact Or.inr ⟨hxu,_root_.trans hvy hyz⟩
    · exact Or.inr ⟨hxu,hvz⟩
  antisymm x y hxy hyx:=by
    obtain hxy|⟨hxu,hvy⟩:=hxy <;> obtain hyx|⟨hyu,hvx⟩:=hyx
    · exact antisymm hxy hyx
    · exact False.elim (h (_root_.trans hvx (_root_.trans hxy hyu)))
    · exact False.elim (h (_root_.trans hvy (_root_.trans hyx hxu)))
    · exact False.elim (h (_root_.trans hvy hyu))

theorem orders_with_pair (r:α→α→Prop) (hir:∀x,¬r x x)
    (htr:∀x y z,r x y → r y z → r x z) (u v:α) (hne:u≠v) (hn:¬r v u):
    ∃q:Orders r (Fintype.card α),q.val u<q.val v := by
  let w:=weakRel r
  letI:=weakPartial r hir htr
  letI:=addWeak_partial w u v (fun h=>h.elim (fun H=>hne H.symm) hn)
  let q:=rankFromWeak (addWeak w u v)
  refine ⟨⟨q,?_⟩,?_⟩
  · intro x y h
    exact rankFromWeak_strict _ _ _ (Or.inl (Or.inr h)) (fun he=>hir x (he.symm ▸ h))
  · exact rankFromWeak_strict _ _ _ (Or.inr ⟨refl _,refl _⟩) hne

end ChanPakInsertion
#print axioms ChanPakInsertion.weakPartial
#print axioms ChanPakInsertion.rankFromWeak_strict
#print axioms ChanPakInsertion.orders_nonempty
#print axioms ChanPakInsertion.addWeak_partial
#print axioms ChanPakInsertion.orders_with_pair
