import Thin
open scoped BigOperators Matrix
namespace TE
open Matrix
variable {R C T : Type} [Fintype T] [DecidableEq T]

def firstCol (g : T → C) : Unit ⊕ T → Unit ⊕ C := Sum.map id g

omit [Fintype T] [DecidableEq T] in
theorem firstCol_injective {g : T → C} (hg : g.Injective) : (firstCol g).Injective := by
  intro x y he; cases x <;> cases y <;> simp_all [firstCol,hg.eq_iff]

theorem ones_column_det (D : Matrix R C ℤ) (f : Unit ⊕ T → R) (g : T → C) :
    ((normalized D).submatrix (Sum.inr ∘ f) (firstCol g)).det =
      (-2:ℤ)^(Fintype.card T) * ((augmented D).submatrix f (firstCol g)).det := by
  classical
  let E : Matrix (Unit ⊕ T) (Unit ⊕ T) ℤ := fromBlocks 1 (-ones Unit T) 0 1
  let s : Unit ⊕ T → ℤ := Sum.elim (fun _ => 1) (fun _ => -2)
  have he : E.det=1 := by simp [E]
  have hp : ((normalized D).submatrix (Sum.inr ∘ f) (firstCol g)) * E =
      ((augmented D).submatrix f (firstCol g)) * Matrix.diagonal s := by
    ext i j
    rw [Matrix.mul_apply, Matrix.mul_diagonal]
    cases j with
    | inl u =>
      cases u
      simp only [Fintype.sum_sum_type]
      simp [E,normalized,firstCol,ones,augmented,s]
    | inr j =>
      rw [Fintype.sum_sum_type]
      have hx : ∑ t : T, ((normalized D).submatrix (Sum.inr ∘ f) (firstCol g)) i (Sum.inr t) * E (Sum.inr t) (Sum.inr j) =
          ((normalized D).submatrix (Sum.inr ∘ f) (firstCol g)) i (Sum.inr j) := by
        simp [E,Matrix.one_apply]
      rw [hx]
      change (∑ k : Unit, (1:ℤ)*(-1)) + (1-2*D (f i) (g j)) = D (f i) (g j) * (-2)
      simp; ring
  have hh := congrArg Matrix.det hp
  rw [det_mul,det_mul,he,mul_one,det_diagonal,Fintype.prod_sum_type] at hh
  simp [s] at hh
  rw [hh,mul_comm]

theorem ones_minor_small {D : Matrix R C ℤ} (h : Thin (normalized D)) (f : Unit ⊕ T → R) (g : T → C)
    (hf : f.Injective) (hg : g.Injective) : |((augmented D).submatrix f (firstCol g)).det| ≤ 1 := by
  have hh := thin_finite h (Unit ⊕ T) (Sum.inr ∘ f) (firstCol g) (Sum.inr_injective.comp hf) (firstCol_injective hg)
  rw [ones_column_det] at hh
  rcases hh with hz|hz
  · have hh' := (mul_eq_zero.mp hz).resolve_left (by exact pow_ne_zero _ (by decide))
    simp [hh']
  · rw [abs_mul,abs_pow] at hz
    norm_num [Fintype.card_sum] at hz
    have hh' : (2:ℤ)^(Fintype.card T) ≠ 0 := pow_ne_zero _ (by decide)
    have hval : |((augmented D).submatrix f (firstCol g)).det| = 1 := by
      apply mul_left_cancel₀ hh'
      simpa [Nat.add_comm] using hz
    omega

-- Exact equivalence splitting a selected first column from all remaining selected columns.
def splitAt (p : T) : Unit ⊕ {i : T // i ≠ p} ≃ T :=
  (Equiv.sumCongr ⟨fun _ => ⟨p,rfl⟩,fun _ => (),by intro x; cases x; rfl,by intro x; exact Subtype.ext x.property.symm⟩ (Equiv.refl _)).trans (Equiv.sumCompl (· = p))

omit [Fintype T] in
theorem splitAt_first (p : T) : splitAt p (Sum.inl ()) = p := rfl

omit [Fintype T] in
theorem splitAt_rest (p : T) (i : {i : T // i ≠ p}) : splitAt p (Sum.inr i) = i.val := rfl

theorem aug_minor_small {D : Matrix R C ℤ} (h : Thin (normalized D)) (f : T → R) (g : T → Unit ⊕ C)
    (hf : f.Injective) (hg : g.Injective) : |((augmented D).submatrix f g).det| ≤ 1 := by
  classical
  by_cases hfirst : ∃ p, g p = Sum.inl ()
  · obtain ⟨p,hp⟩ := hfirst
    let e := splitAt p
    have hrest : ∀ i : {i : T // i ≠ p}, ∃ c, g i.val = Sum.inr c := by
      intro i
      cases hgi : g i.val with
      | inl u => cases u; exact (i.property (hg (hgi.trans hp.symm))).elim
      | inr c => exact ⟨c,rfl⟩
    let g' : {i : T // i ≠ p} → C := fun i => (hrest i).choose
    have hg' : g'.Injective := by
      intro i j hij
      apply Subtype.ext
      apply hg
      exact (hrest i).choose_spec.trans (by change Sum.inr (g' i) = _; rw [hij]; exact (hrest j).choose_spec.symm)
    have he : g ∘ e = firstCol g' := by
      funext i
      cases i with
      | inl u => cases u; exact hp
      | inr i => exact (hrest i).choose_spec
    have hh := ones_minor_small h (f ∘ e) g' (hf.comp e.injective) hg'
    rw [← he,← submatrix_submatrix,det_submatrix_equiv_self] at hh
    exact hh
  · have hrest : ∀ i : T, ∃ c, g i = Sum.inr c := by
      intro i
      cases hgi : g i with
      | inl u => cases u; exact (hfirst ⟨i,hgi⟩).elim
      | inr c => exact ⟨c,rfl⟩
    let g' : T → C := fun i => (hrest i).choose
    have hg' : g'.Injective := by
      intro i j hij
      apply hg
      exact (hrest i).choose_spec.trans (by change Sum.inr (g' i) = _; rw [hij]; exact (hrest j).choose_spec.symm)
    have hm : (augmented D).submatrix f g = D.submatrix f g' := by
      ext i j
      change Sum.elim (fun _ => 1) (D (f i)) (g j) = D (f i) (g' j)
      rw [(hrest j).choose_spec]
      rfl
    rw [hm]
    exact det_small h f g' hf hg'

theorem thin_augmented_TU (D : Matrix R C ℤ) (h : Thin (normalized D)) : (augmented D).IsTotallyUnimodular := by
  intro k f g hf hg
  have hh := aug_minor_small h f g hf hg
  have hh' : ((augmented D).submatrix f g).det = -1 ∨ ((augmented D).submatrix f g).det = 0 ∨ ((augmented D).submatrix f g).det = 1 := by
    rw [abs_le] at hh; omega
  rcases hh' with h|h|h
  · exact ⟨SignType.neg,by simpa using h.symm⟩
  · exact ⟨0,by simpa using h.symm⟩
  · exact ⟨SignType.pos,by simpa using h.symm⟩
end TE

#print axioms TE.firstCol
#print axioms TE.firstCol_injective
#print axioms TE.ones_column_det
#print axioms TE.ones_minor_small
#print axioms TE.splitAt
#print axioms TE.splitAt_first
#print axioms TE.splitAt_rest
#print axioms TE.aug_minor_small
#print axioms TE.thin_augmented_TU
