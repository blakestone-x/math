import Gray.Minimum
namespace Gray
open Finset
abbrev Y (i : P) := { x : P // x≠i }

def retract (i : P) (hi : i≠0) (x : P) : Y i :=
  if h : x=i then ⟨0,hi.symm⟩ else ⟨x,h⟩

theorem retract_of_ne (i : P) (hi : i≠0) (x : P) (hx : x≠i) :
    (retract i hi x : P)=x := by simp [retract,hx]

theorem retract_self (i : P) (hi : i≠0) : (retract i hi i : P)=0 := by simp [retract]

theorem retract_surj (i : P) (hi : i≠0) : Function.Surjective (retract i hi) := by
  intro x
  exact ⟨x.val,Subtype.ext (retract_of_ne i hi x.val x.property)⟩

def Restrict (i : P) (f : { f : T // H i f }) : Y i→Y i := fun x=>
    ⟨ev f.val x.val,fun h=>by
      have hm : ev f.val x.val∈image f.val := mem_image_of_mem _ (mem_univ _)
      rw [h] at hm
      exact f.property.2.2.2 hm⟩

theorem ev_retract (i : P) (hi : i≠0) (f : { f : T // H i f }) (x : P) :
    ev f.val (retract i hi x).val=ev f.val x := by
  by_cases hx : x=i
  · subst x
    rw [retract_self,f.property.2.2.1]
  · rw [retract_of_ne i hi x hx]

theorem restrict_surj (i : P) (hi : i≠0) (f : { f : T // H i f }) :
    Function.Surjective (Restrict i f) := by
  intro y
  have hy : y.val∈image f.val := by rw [H_image i f.val f.property];exact mem_erase.mpr ⟨y.property,mem_univ _⟩
  obtain ⟨x,_,hx⟩ := mem_image.mp hy
  exact ⟨retract i hi x,Subtype.ext ((ev_retract i hi f x).trans hx)⟩

noncomputable def restrictPerm (i : P) (hi : i≠0) (f : { f : T // H i f }) : Equiv.Perm (Y i) :=
    Equiv.ofBijective (Restrict i f) ⟨Finite.injective_iff_surjective.mpr (restrict_surj i hi f),restrict_surj i hi f⟩

def extend (i : P) (hi : i≠0) (p : Equiv.Perm (Y i)) : T := encode (fun x=>(p (retract i hi x)).val)

theorem extend_ev (i : P) (hi : i≠0) (p : Equiv.Perm (Y i)) (x : P) :
    ev (extend i hi p) x=(p (retract i hi x)).val := at_encode _ _

theorem extend_image (i : P) (hi : i≠0) (p : Equiv.Perm (Y i)) :
    image (extend i hi p)=univ.erase i := by
  ext x
  constructor
  · intro hx
    obtain ⟨y,_,hy⟩ := mem_image.mp hx
    rw [extend_ev] at hy
    exact mem_erase.mpr ⟨hy ▸ (p (retract i hi y)).property,mem_univ _⟩
  · intro hx
    let y : Y i := ⟨x,(mem_erase.mp hx).1⟩
    obtain ⟨z,hz⟩ := p.surjective y
    obtain ⟨w,hw⟩ := retract_surj i hi z
    exact mem_image.mpr ⟨w,mem_univ _,by rw [extend_ev,hw,hz]⟩

theorem extend_H (i : P) (hi : i≠0) (p : Equiv.Perm (Y i)) : H i (extend i hi p) := by
  refine ⟨hi,?_,?_,?_⟩
  · rw [rank,extend_image,card_erase_of_mem (mem_univ _)]
    decide
  · rw [extend_ev,extend_ev]
    have h : retract i hi 0=retract i hi i := by
      apply Subtype.ext
      rw [retract_self,retract_of_ne i hi 0 hi.symm]
    rw [h]
  · rw [extend_image]
    simp

noncomputable def groupEquiv (i : P) (hi : i≠0) : { f : T // H i f } ≃ Equiv.Perm (Y i) :=
  ⟨restrictPerm i hi,fun p=>⟨extend i hi p,extend_H i hi p⟩,
   fun f=>by
     apply Subtype.ext
     apply ext_at
     intro x
     rw [extend_ev]
     exact ev_retract i hi f x,
   fun p=>by
     apply Equiv.ext
     intro x
     apply Subtype.ext
     change ev (extend i hi p) x.val=(p x).val
     rw [extend_ev]
     have h : retract i hi x.val=x := Subtype.ext (retract_of_ne i hi x.val x.property)
     rw [h]⟩

theorem H_same_mul (i : P) {f g : T} (hf : H i f) (hg : H i g) : H i (mul f g) := by
  apply same_H_mul_of_rank hf hg
  have himg : image (mul f g)=image g := by
    apply subset_antisymm
    · rw [image_mul]
      exact image_subset_image (subset_univ _)
    · intro y hy
      obtain ⟨x,_,hx⟩ := mem_image.mp hy
      rw [image_mul,H_image i f hf]
      refine mem_image.mpr ⟨(retract i hf.1 x).val,mem_erase.mpr ⟨(retract i hf.1 x).property,mem_univ _⟩,?_⟩
      exact (ev_retract i hf.1 ⟨g,hg⟩ x).trans hx
  rw [rank,himg]
  exact hg.2.1

theorem group_product (i : P) (hi : i≠0) (f g : {f : T // H i f}) :
    groupEquiv i hi ⟨mul f.val g.val,H_same_mul i f.property g.property⟩ =
      (groupEquiv i hi f).trans (groupEquiv i hi g) := by
  apply Equiv.ext
  intro x
  apply Subtype.ext
  exact at_mul _ _ _

theorem H_kernel (i : P) {f : T} (hf : H i f) (x y : P) :
    ev f x=ev f y ↔ x=y ∨ (x=0 ∧ y=i) ∨ (x=i ∧ y=0) := by
  constructor
  · intro h
    have h' : Restrict i ⟨f,hf⟩ (retract i hf.1 x) = Restrict i ⟨f,hf⟩ (retract i hf.1 y) := by
      apply Subtype.ext
      exact (ev_retract i hf.1 ⟨f,hf⟩ x).trans (h.trans (ev_retract i hf.1 ⟨f,hf⟩ y).symm)
    have he : retract i hf.1 x=retract i hf.1 y := (restrictPerm i hf.1 ⟨f,hf⟩).injective h'
    have he' := congrArg Subtype.val he
    by_cases hx : x=i <;> by_cases hy : y=i
    · exact Or.inl (hx.trans hy.symm)
    · rw [hx,retract_self,retract_of_ne i hf.1 y hy] at he'
      exact Or.inr (Or.inr ⟨hx,he'.symm⟩)
    · rw [hy,retract_self,retract_of_ne i hf.1 x hx] at he'
      exact Or.inr (Or.inl ⟨he',hy⟩)
    · rw [retract_of_ne i hf.1 x hx,retract_of_ne i hf.1 y hy] at he'
      exact Or.inl he'
  · rintro (rfl|⟨rfl,rfl⟩|⟨rfl,rfl⟩)
    · rfl
    · exact hf.2.2.1
    · exact hf.2.2.1.symm

theorem Y_card (i : P) : Fintype.card (Y i)=3 := by
  fin_cases i <;> decide

noncomputable def groupSym3 (i : P) (hi : i≠0) : {f : T // H i f} ≃ Equiv.Perm (Fin 3) :=
  (groupEquiv i hi).trans (Equiv.permCongr (Fintype.equivFinOfCardEq (Y_card i)))

end Gray

#print axioms Gray.Y
#print axioms Gray.retract
#print axioms Gray.retract_of_ne
#print axioms Gray.retract_self
#print axioms Gray.retract_surj
#print axioms Gray.Restrict
#print axioms Gray.ev_retract
#print axioms Gray.restrict_surj
#print axioms Gray.restrictPerm
#print axioms Gray.extend
#print axioms Gray.extend_ev
#print axioms Gray.extend_image
#print axioms Gray.extend_H
#print axioms Gray.groupEquiv
#print axioms Gray.H_same_mul
#print axioms Gray.group_product
#print axioms Gray.H_kernel
#print axioms Gray.Y_card
#print axioms Gray.groupSym3
