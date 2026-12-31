import MRD.Rank

namespace MRD
open scoped BigOperators
set_option linter.unusedSectionVars false
variable {F V R P E : Type*} [Field F] [AddCommGroup V] [Fintype V] [DecidableEq V]

structure SparseData (V P E F : Type*) [Field F] where
  purePos : P → V
  hook : E → V
  tail : E → V
  eta : E → Fˣ

def shiftVector (shift : R → V) (sigma : R → F ≃+* F) (r : R) (a : V → F) : V → F :=
  fun v => sigma r (a (v - shift r))

def originalRows (D : SparseData V P E F) : P ⊕ E → V → F
  | .inl p => delta (D.purePos p)
  | .inr e => delta (D.hook e) + (D.eta e : F) • delta (D.tail e)

def shiftedRows (D : SparseData V P E F) (shift : R → V) (sigma : R → F ≃+* F) :
    (R × (P ⊕ E)) → V → F :=
  fun x => shiftVector shift sigma x.1 (originalRows D x.2)

def shiftGraph (D : SparseData V P E F) (shift : R → V) (sigma : R → F ≃+* F) :
    GainGraph V (R × E) F where
  tail e := D.hook e.2 + shift e.1
  head e := D.tail e.2 + shift e.1
  gain e := -(Units.map (sigma e.1 : F →* F) (D.eta e.2))⁻¹
  pinned v := ∃ r p, D.purePos p + shift r = v

theorem shift_delta (shift : R → V) (sigma : R → F ≃+* F) (r : R) (v : V) :
    shiftVector shift sigma r (delta v) = delta (v+shift r) := by
  funext w
  simp only [shiftVector,delta,apply_ite,map_one,map_zero,sub_eq_iff_eq_add]
  split <;> simp_all

theorem shift_pure (D : SparseData V P E F) (shift : R → V) (sigma : R → F ≃+* F)
    (r : R) (p : P) :
    shiftedRows D shift sigma (r,.inl p) = delta (D.purePos p+shift r) :=
  shift_delta shift sigma r (D.purePos p)

theorem shift_mixed (D : SparseData V P E F) (shift : R → V) (sigma : R → F ≃+* F)
    (r : R) (e : E) :
    shiftedRows D shift sigma (r,.inr e) =
      delta (D.hook e+shift r) + sigma r (D.eta e : F) • delta (D.tail e+shift r) := by
  funext v
  change sigma r (delta (D.hook e) (v-shift r) + (D.eta e : F)*delta (D.tail e) (v-shift r)) = _
  rw [map_add,map_mul]
  have hh := congrFun (shift_delta shift sigma r (D.hook e)) v
  have ht := congrFun (shift_delta shift sigma r (D.tail e)) v
  change sigma r (delta (D.hook e) (v-shift r)) = _ at hh
  change sigma r (delta (D.tail e) (v-shift r)) = _ at ht
  rw [hh,ht]
  rfl

theorem gain_row_mixed (D : SparseData V P E F) (shift : R → V) (sigma : R → F ≃+* F)
    (r : R) (e : E) :
    rows (shiftGraph D shift sigma) (.inr (r,e)) =
      delta (D.hook e+shift r) + sigma r (D.eta e : F) • delta (D.tail e+shift r) := by
  simp [rows,shiftGraph,sub_eq_add_neg,neg_smul]

theorem shift_row_set (D : SparseData V P E F) (shift : R → V) (sigma : R → F ≃+* F) :
    Set.range (shiftedRows D shift sigma) = Set.range (rows (shiftGraph D shift sigma)) := by
  ext x
  constructor
  · rintro ⟨⟨r,p | e⟩,rfl⟩
    · exact ⟨.inl ⟨D.purePos p+shift r,⟨r,p,rfl⟩⟩,by rw [shift_pure]; rfl⟩
    · exact ⟨.inr (r,e),by rw [shift_mixed,gain_row_mixed]⟩
  · rintro ⟨v | ⟨r,e⟩,rfl⟩
    · obtain ⟨r,p,h⟩ := v.property
      refine ⟨(r,.inl p),?_⟩
      rw [shift_pure,h]; rfl
    · exact ⟨(r,.inr e),by rw [shift_mixed,gain_row_mixed]⟩

theorem source_shift_rank (D : SparseData V P E F) (shift : R → V) (sigma : R → F ≃+* F) :
    Module.finrank F (Submodule.span F (Set.range (shiftedRows D shift sigma))) =
      Fintype.card V - Fintype.card (Good (shiftGraph D shift sigma)) := by
  rw [shift_row_set]
  exact source_gain_rank _


def sparseCode (D : SparseData V P E F) : Submodule F (V → F) :=
  Submodule.span F (Set.range (originalRows D))

def shiftedCode (D : SparseData V P E F) (shift : R → V) (sigma : R → F ≃+* F)
    (r : R) : Submodule F (V → F) where
  carrier := Set.range (fun x : sparseCode D => shiftVector shift sigma r x.val)
  zero_mem' := ⟨0,by funext v; simp [shiftVector]⟩
  add_mem' := by
    rintro _ _ ⟨x,rfl⟩ ⟨y,rfl⟩
    exact ⟨x+y,by funext v; simp [shiftVector]⟩
  smul_mem' := by
    rintro a _ ⟨x,rfl⟩
    exact ⟨(sigma r).symm a • x,by funext v; simp [shiftVector]⟩

theorem shift_code_span (D : SparseData V P E F) (shift : R → V) (sigma : R → F ≃+* F)
    (r : R) :
    shiftedCode D shift sigma r =
      Submodule.span F (Set.range (fun p => shiftedRows D shift sigma (r,p))) := by
  apply le_antisymm
  · rintro _ ⟨⟨x,hx⟩,rfl⟩
    change shiftVector shift sigma r x ∈ _
    induction hx using Submodule.span_induction with
    | mem a ha =>
      obtain ⟨p,rfl⟩ := ha
      exact Submodule.subset_span ⟨p,rfl⟩
    | zero =>
      have hz : shiftVector shift sigma r (0 : V → F) = 0 := by funext v; simp [shiftVector]
      rw [hz]; exact Submodule.zero_mem _
    | add a b ha hb iha ihb =>
      have he : shiftVector shift sigma r (a+b) = shiftVector shift sigma r a + shiftVector shift sigma r b := by
        funext v; simp [shiftVector]
      rw [he]; exact Submodule.add_mem _ iha ihb
    | smul a b hb ih =>
      have he : shiftVector shift sigma r (a • b) = sigma r a • shiftVector shift sigma r b := by
        funext v; simp [shiftVector]
      rw [he]; exact Submodule.smul_mem _ _ ih
  · apply Submodule.span_le.mpr
    rintro _ ⟨p,rfl⟩
    exact ⟨⟨originalRows D p,Submodule.subset_span ⟨p,rfl⟩⟩,rfl⟩

theorem source_shifted_sum (D : SparseData V P E F) (shift : R → V) (sigma : R → F ≃+* F) :
    Module.finrank F ((⨆ r, shiftedCode D shift sigma r) : Submodule F (V → F)) =
      Fintype.card V - Fintype.card (Good (shiftGraph D shift sigma)) := by
  have he : (⨆ r, shiftedCode D shift sigma r) =
      Submodule.span F (Set.range (shiftedRows D shift sigma)) := by
    apply le_antisymm
    · apply iSup_le
      intro r
      rw [shift_code_span]
      apply Submodule.span_le.mpr
      rintro _ ⟨p,rfl⟩
      exact Submodule.subset_span ⟨(r,p),rfl⟩
    · apply Submodule.span_le.mpr
      rintro _ ⟨⟨r,p⟩,rfl⟩
      apply (le_iSup (fun r => shiftedCode D shift sigma r) r)
      rw [shift_code_span]
      exact Submodule.subset_span ⟨p,rfl⟩
  rw [he]
  exact source_shift_rank D shift sigma

end MRD
#print axioms MRD.shift_delta
#print axioms MRD.shift_pure
#print axioms MRD.shift_mixed
#print axioms MRD.gain_row_mixed
#print axioms MRD.shift_row_set
#print axioms MRD.source_shift_rank
#print axioms MRD.shift_code_span
#print axioms MRD.source_shifted_sum
