import MRDRec.Envelope

namespace MRDRec
open scoped BigOperators
set_option linter.unusedSectionVars false
variable {F V : Type*} [Field F]

def actVector (sigma : F ≃+* F) (x : V → F) : V → F := fun v => sigma (x v)

def actSubspace (sigma : F ≃+* F) (C : Submodule F (V → F)) : Submodule F (V → F) where
  carrier := Set.range (fun x : C => actVector sigma x.val)
  zero_mem' := ⟨0,by funext v; simp [actVector]⟩
  add_mem' := by
    rintro _ _ ⟨x,rfl⟩ ⟨y,rfl⟩
    exact ⟨x+y,by funext v; simp [actVector]⟩
  smul_mem' := by
    rintro a _ ⟨x,rfl⟩
    exact ⟨sigma.symm a • x,by funext v; simp [actVector]⟩

theorem act_span (sigma : F ≃+* F) (S : Set (V → F)) :
    actSubspace sigma (Submodule.span F S) =
      Submodule.span F (actVector sigma '' S) := by
  apply le_antisymm
  · rintro _ ⟨⟨x,hx⟩,rfl⟩
    change actVector sigma x ∈ _
    induction hx using Submodule.span_induction with
    | mem a ha => exact Submodule.subset_span ⟨a,ha,rfl⟩
    | zero =>
      have hz : actVector sigma (0 : V → F) = 0 := by funext v; simp [actVector]
      rw [hz]; exact Submodule.zero_mem _
    | add a b ha hb iha ihb =>
      have he : actVector sigma (a+b) = actVector sigma a + actVector sigma b := by
        funext v; simp [actVector]
      rw [he]; exact Submodule.add_mem _ iha ihb
    | smul a b hb ih =>
      have he : actVector sigma (a • b) = sigma a • actVector sigma b := by
        funext v; simp [actVector]
      rw [he]; exact Submodule.smul_mem _ _ ih
  · apply Submodule.span_le.mpr
    rintro _ ⟨x,hx,rfl⟩
    exact ⟨⟨x,Submodule.subset_span hx⟩,rfl⟩

def moore (sigma : ℤ → F ≃+* F) (g : V → F) (i : ℤ) : V → F :=
  actVector (sigma i) g

theorem act_moore (sigma : ℤ → F ≃+* F)
    (hadd : ∀ a b x, sigma (a+b) x = sigma a (sigma b x))
    (g : V → F) (a b : ℤ) :
    actVector (sigma a) (moore sigma g b) = moore sigma g (a+b) := by
  funext v; simp [actVector,moore,hadd]

def baseRows (G : ℕ → V → F) (k h t : ℕ) (eta : F) : Set (V → F) :=
  {x | (∃ i : ℕ, i < k ∧ i ≠ h ∧ x = G i) ∨ x = G h + eta • G (k-1+t)}

def baseCode (G : ℕ → V → F) (k h t : ℕ) (eta : F) : Submodule F (V → F) :=
  Submodule.span F (baseRows G k h t eta)

theorem shifted_base_rows (sigma : ℤ → F ≃+* F)
    (hadd : ∀ a b x, sigma (a+b) x = sigma a (sigma b x))
    (g : V → F) (k h t j : ℕ) (eta : F) :
    actVector (sigma j) '' baseRows (fun i => moore sigma g i) k h t eta =
      {x | (∃ i : ℕ, i < k ∧ i ≠ h ∧ x = moore sigma g (i+j : ℕ)) ∨
        x = moore sigma g (h+j : ℕ) + sigma j eta • moore sigma g (k-1+t+j : ℕ)} := by
  have hG (i : ℕ) : actVector (sigma j) (moore sigma g i) = moore sigma g (i+j : ℕ) := by
    rw [act_moore sigma hadd]
    congr 1
    push_cast; omega
  have hmix : actVector (sigma j) (moore sigma g (h : ℤ) + eta • moore sigma g (k-1+t : ℕ)) =
      moore sigma g (h+j : ℕ) + sigma j eta • moore sigma g (k-1+t+j : ℕ) := by
    have he : actVector (sigma j) (moore sigma g (h : ℤ) + eta • moore sigma g (k-1+t : ℕ)) =
        actVector (sigma j) (moore sigma g h) + sigma j eta • actVector (sigma j) (moore sigma g (k-1+t : ℕ)) := by
      funext v; simp [actVector]
    rw [he,hG,hG]
  ext x
  constructor
  · rintro ⟨y,hy,rfl⟩
    rcases hy with ⟨i,hi,hh,rfl⟩ | rfl
    · exact Or.inl ⟨i,hi,hh,hG i⟩
    · exact Or.inr hmix
  · rintro (⟨i,hi,hh,rfl⟩ | rfl)
    · exact ⟨moore sigma g i,Or.inl ⟨i,hi,hh,rfl⟩,hG i⟩
    · exact ⟨_,Or.inr rfl,hmix⟩

theorem actual_sum_eq (sigma : ℤ → F ≃+* F)
    (hadd : ∀ a b x, sigma (a+b) x = sigma a (sigma b x))
    (g : V → F) (k h t : ℕ) (eta : F) :
    (⨆ j : Fin (t+1), actSubspace (sigma j.val) (baseCode (fun i => moore sigma g i) k h t eta)) =
      singleSum (fun i => moore sigma g i) k h t (fun j => sigma j eta) := by
  apply le_antisymm
  · apply iSup_le
    intro j
    rw [baseCode,act_span,shifted_base_rows sigma hadd]
    apply Submodule.span_le.mpr
    rintro x (⟨i,hi,hh,rfl⟩ | rfl)
    · exact pure_mem _ _ _ _ _ hi hh (by omega)
    · exact mixed_mem _ _ _ _ _ (by omega)
  · apply Submodule.span_le.mpr
    rintro x (⟨i,j,hi,hh,hj,rfl⟩ | ⟨j,hj,rfl⟩)
    · let u : Fin (t+1) := ⟨j,by omega⟩
      apply le_iSup (fun j : Fin (t+1) => actSubspace (sigma j.val)
        (baseCode (fun i => moore sigma g i) k h t eta)) u
      rw [baseCode,act_span,shifted_base_rows sigma hadd]
      exact Submodule.subset_span (Or.inl ⟨i,hi,hh,rfl⟩)
    · let u : Fin (t+1) := ⟨j,by omega⟩
      apply le_iSup (fun j : Fin (t+1) => actSubspace (sigma j.val)
        (baseCode (fun i => moore sigma g i) k h t eta)) u
      rw [baseCode,act_span,shifted_base_rows sigma hadd]
      exact Submodule.subset_span (Or.inr rfl)

theorem source_actual_single_envelope (sigma : ℤ → F ≃+* F)
    (hadd : ∀ a b x, sigma (a+b) x = sigma a (sigma b x))
    (g : V → F) (k h t : ℕ) (eta : F)
    (hk : 2 ≤ k) (ht : 1 ≤ t) (hh : h < k) (he : eta ≠ 0) :
    (⨆ j : Fin (t+1), actSubspace (sigma j.val) (baseCode (fun i => moore sigma g i) k h t eta)) =
      envelope (fun i => moore sigma g i) (k+2*t) := by
  rw [actual_sum_eq sigma hadd]
  exact source_single_envelope _ _ _ _ _ hk ht hh
    (fun j _ => by simpa using (sigma j).injective.ne he)

end MRDRec
#print axioms MRDRec.act_span
#print axioms MRDRec.act_moore
#print axioms MRDRec.shifted_base_rows
#print axioms MRDRec.actual_sum_eq
#print axioms MRDRec.source_actual_single_envelope
