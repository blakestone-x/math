import Rows
import Mathlib.Data.Finset.Prod

/-! Bounds on the sizes of symmetric images, also for a symmetric
subset of the square. -/
namespace Column
open Finset

variable {m : ℕ} [NeZero m]

theorem unordered {β : Type} [DecidableEq β] (T : Finset (ZMod m))
    (P : Finset (ZMod m × ZMod m)) (g : ZMod m × ZMod m → β)
    (sym : ∀ i j, g (i,j)=g (j,i))
    (inc : P ⊆ T ×ˢ T) (sw : ∀ r ∈ P, Prod.swap r ∈ P) :
    2*(P.image g).card ≤ P.card+T.card := by
  let L := P.filter fun r => r.1.val ≤ r.2.val
  let R := L.image Prod.swap
  have h : P.image g ⊆ L.image g := by
    intro v hv
    obtain ⟨⟨i,j⟩,hj,rfl⟩ := mem_image.mp hv
    rcases le_total i.val j.val with l|l
    · exact mem_image.mpr ⟨(i,j),mem_filter.mpr ⟨hj,l⟩,rfl⟩
    exact mem_image.mpr ⟨(j,i),mem_filter.mpr ⟨sw _ hj,l⟩,sym _ _⟩
  have u : L ∪ R ⊆ P := by
    apply union_subset (filter_subset _ _)
    intro z hz
    obtain ⟨x,hx,rfl⟩ := mem_image.mp hz
    exact sw _ (mem_filter.mp hx).1
  have d : L ∩ R ⊆ T.image (fun i => (i,i)) := by
    rintro ⟨i,j⟩ hm
    obtain ⟨a,b⟩ := mem_inter.mp hm
    obtain ⟨⟨x,y⟩,hs,e⟩ := mem_image.mp b
    change (y,x)=(i,j) at e
    obtain ⟨rfl,rfl⟩ := Prod.mk.inj e
    have he : x=y :=
      ZMod.val_injective _ (le_antisymm (mem_filter.mp hs).2 (mem_filter.mp a).2)
    exact mem_image.mpr ⟨y,(mem_product.mp (inc (mem_filter.mp a).1)).1,
      Prod.ext rfl he.symm⟩
  have q := card_union_add_card_inter L R
  have cr : R.card=L.card := card_image_of_injective _ Prod.swap_injective
  have d' := (card_le_card d).trans card_image_le
  have v := card_le_card u
  have h' := (card_le_card h).trans card_image_le
  omega

def plus (A B : Finset (ZMod m)) := (A ×ˢ B).image (fun z => z.1+z.2)

theorem self (A : Finset (ZMod m)) :
    2*(plus A A).card ≤ A.card*A.card+A.card := by
  rw [← card_product]
  exact unordered A _ _ (fun x y => add_comm _ _) (Subset.refl _)
    fun _ h => mem_product.mpr (mem_product.mp h).symm

omit [NeZero m] in
theorem cross (A B : Finset (ZMod m)) :
    (plus A B).card ≤ A.card*B.card := card_image_le.trans (card_product _ _).le

omit [NeZero m] in
theorem add_mem {A B : Finset (ZMod m)} {x y : ZMod m} (hx : x ∈ A) (hy : y ∈ B) :
    x+y ∈ plus A B := mem_image.mpr ⟨(x,y),mem_product.mpr ⟨hx,hy⟩,rfl⟩

end Column
