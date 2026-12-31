import MRD.Shift

namespace MRD
open scoped BigOperators
set_option linter.unusedSectionVars false
variable {F V R P E : Type*} [Field F] [AddCommGroup V] [Fintype V] [DecidableEq V]

def dotOrth (C : Submodule F (V → F)) : Submodule F (V → F) :=
  (C.map dotLin).dualCoannihilator

theorem mem_dotOrth (C : Submodule F (V → F)) (x : V → F) :
    x ∈ dotOrth C ↔ ∀ a ∈ C, dot a x = 0 := by
  rw [dotOrth,Submodule.mem_dualCoannihilator]
  constructor
  · intro h a ha
    exact h (dotLin a) (Submodule.mem_map.mpr ⟨a,ha,rfl⟩)
  · intro h phi hphi
    obtain ⟨a,ha,rfl⟩ := Submodule.mem_map.mp hphi
    exact h a ha

theorem dotOrth_finrank (C : Submodule F (V → F)) :
    Module.finrank F C + Module.finrank F (dotOrth C) = Fintype.card V := by
  have hh := Subspace.finrank_add_finrank_dualCoannihilator_eq (C.map dotLin)
  rw [← (Submodule.equivMapOfInjective dotLin dotLin_injective C).finrank_eq,
    Module.finrank_fintype_fun_eq_card] at hh
  exact hh

theorem dotOrth_iSup (C : R → Submodule F (V → F)) :
    dotOrth (⨆ r, C r) = ⨅ r, dotOrth (C r) := by
  ext x
  rw [mem_dotOrth,Submodule.mem_iInf]
  constructor
  · intro h r
    exact (mem_dotOrth _ _).mpr (fun a ha => h a (le_iSup C r ha))
  · intro h
    have hsub : (⨆ r, C r) ≤ LinearMap.ker ((Module.Dual.eval F (V → F) x).comp dotLin) := by
      apply iSup_le
      intro r a ha
      exact (mem_dotOrth _ _).mp (h r) a ha
    exact fun a ha => hsub ha

def shiftSubspace (C : Submodule F (V → F)) (shift : R → V) (sigma : R → F ≃+* F)
    (r : R) : Submodule F (V → F) where
  carrier := Set.range (fun x : C => shiftVector shift sigma r x.val)
  zero_mem' := ⟨0,by funext v; simp [shiftVector]⟩
  add_mem' := by
    rintro _ _ ⟨x,rfl⟩ ⟨y,rfl⟩
    exact ⟨x+y,by funext v; simp [shiftVector]⟩
  smul_mem' := by
    rintro a _ ⟨x,rfl⟩
    exact ⟨(sigma r).symm a • x,by funext v; simp [shiftVector]⟩

theorem shift_dot (shift : R → V) (sigma : R → F ≃+* F) (r : R) (a b : V → F) :
    dot (shiftVector shift sigma r a) (shiftVector shift sigma r b) = sigma r (dot a b) := by
  simp only [dot,shiftVector,map_sum,← map_mul]
  apply Fintype.sum_equiv (Equiv.subRight (shift r))
  intro v
  rfl

theorem shift_preimage (shift : R → V) (sigma : R → F ≃+* F) (r : R) (x : V → F) :
    ∃ y, shiftVector shift sigma r y = x := by
  refine ⟨fun v => (sigma r).symm (x (v+shift r)),?_⟩
  funext v
  simp [shiftVector]

theorem shift_dotOrth (C : Submodule F (V → F)) (shift : R → V) (sigma : R → F ≃+* F) (r : R) :
    dotOrth (shiftSubspace C shift sigma r) = shiftSubspace (dotOrth C) shift sigma r := by
  ext x
  constructor
  · intro hx
    obtain ⟨y,hy⟩ := shift_preimage shift sigma r x
    have hmem : y ∈ dotOrth C := by
      apply (mem_dotOrth _ _).mpr
      intro a ha
      have hh := (mem_dotOrth _ _).mp hx (shiftVector shift sigma r a) ⟨⟨a,ha⟩,rfl⟩
      rw [← hy,shift_dot] at hh
      exact (sigma r).injective (hh.trans (map_zero _).symm)
    exact ⟨⟨y,hmem⟩,hy⟩
  · rintro ⟨⟨y,hy⟩,rfl⟩
    apply (mem_dotOrth _ _).mpr
    rintro _ ⟨⟨a,ha⟩,rfl⟩
    change dot (shiftVector shift sigma r a) (shiftVector shift sigma r y) = 0
    rw [shift_dot,(mem_dotOrth _ _).mp hy a ha,map_zero]

theorem source_shifted_intersection (D : SparseData V P E F) (shift : R → V) (sigma : R → F ≃+* F) :
    Module.finrank F ((⨅ r, shiftSubspace (dotOrth (sparseCode D)) shift sigma r) :
      Submodule F (V → F)) =
      Fintype.card (Good (shiftGraph D shift sigma)) := by
  have he : (⨅ r, shiftSubspace (dotOrth (sparseCode D)) shift sigma r) =
      dotOrth (⨆ r, shiftedCode D shift sigma r) := by
    rw [dotOrth_iSup]
    congr 1
    funext r
    rw [← shift_dotOrth]
    rfl
  rw [he]
  have hh := dotOrth_finrank (F := F) (⨆ r, shiftedCode D shift sigma r)
  rw [source_shifted_sum D shift sigma] at hh
  have hle : Fintype.card (Good (shiftGraph D shift sigma)) ≤ Fintype.card V := by
    have h : Function.Injective (fun C : Good (shiftGraph D shift sigma) => root _ C.val) := by
      intro a b hab
      apply Subtype.ext
      simpa only [root_class] using congrArg (classOf (shiftGraph D shift sigma)) hab
    exact Fintype.card_le_of_injective _ h
  omega

end MRD
#print axioms MRD.mem_dotOrth
#print axioms MRD.dotOrth_finrank
#print axioms MRD.dotOrth_iSup
#print axioms MRD.shift_dot
#print axioms MRD.shift_preimage
#print axioms MRD.shift_dotOrth
#print axioms MRD.source_shifted_intersection
