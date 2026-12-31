import Pak.Construct
import Mathlib.Data.Finsupp.Multiset
namespace Pak
open MvPolynomial
namespace Construct
variable {e M : ℕ} (u v : Fin e → ℕ) (uv : ∀ j, 0 < u j ∧ u j < v j ∧ v j ≤ M)

noncomputable def rowEquiv : Idx (gaps u v uv) e ≃ Fin (width e M) :=
  ((Equiv.sumCongr (Equiv.refl _) finProdFinEquiv).trans finSumFinEquiv).trans (finCongr (dimensions u v uv))

theorem rowEquiv_dummy (i : Fin (gaps u v uv)) :
    (rowEquiv u v uv (.inl i)).val = i.val := rfl

theorem rowEquiv_active (j : Fin e) (k : Fin 2) :
    (rowEquiv u v uv (.inr (j,k))).val = gaps u v uv + (k.val+2*j.val) := rfl

theorem offset_positive (i : Idx (gaps u v uv) e) :
    0 < (layout u v uv).offset i := by
  cases i with
  | inl i =>
    change 0 < dummy (width e M) M (gaps u v uv) i
    unfold dummy C
    positivity
  | inr a =>
    rcases a with ⟨j,k⟩
    change 0 < active (width e M) M j (if k=0 then u j else v j)
    apply active_positive
    · have := uv j; split <;> omega
    · have h := q_bound u v uv j
      unfold q at h
      omega

theorem offset_strict (i j : Idx (gaps u v uv) e)
    (h : (rowEquiv u v uv i).val < (rowEquiv u v uv j).val) :
    (layout u v uv).offset j < (layout u v uv).offset i := by
  cases i <;> cases j
  · rename_i i j
    rw [rowEquiv_dummy,rowEquiv_dummy] at h
    change dummy (width e M) M (gaps u v uv) j < dummy (width e M) M (gaps u v uv) i
    have hg := dummy_gap (n:=width e M) (M:=M) h (Nat.le_of_lt j.isLt)
    have hn : 0 < width e M := by unfold width p; omega
    omega
  · rename_i i a
    rcases a with ⟨j,k⟩
    change active (width e M) M j (if k=0 then u j else v j) < dummy (width e M) M (gaps u v uv) i
    have hh := active_below_dummy (n:=width e M) (M:=M) (d:=gaps u v uv) (i:=i.val)
      (j:=j.val) (t:=if k=0 then u j else v j) (a:=1) (by unfold width p; omega)
    omega
  · rename_i a j
    rcases a with ⟨i,k⟩
    rw [rowEquiv_active,rowEquiv_dummy] at h
    have := j.isLt
    omega
  · rename_i a b
    rcases a with ⟨i,k⟩
    rcases b with ⟨j,l⟩
    rw [rowEquiv_active,rowEquiv_active] at h
    change active (width e M) M j (if l=0 then u j else v j) <
      active (width e M) M i (if k=0 then u i else v i)
    have hi := uv i
    have hj := uv j
    have hik := k.isLt
    have hjl := l.isLt
    by_cases he : i=j
    · subst j
      have hk : k=0 := by apply Fin.ext; omega
      have hl : l=1 := by apply Fin.ext; omega
      subst k; subst l
      simpa using active_decreasing (n:=width e M) (M:=M) (j:=i.val) hi.2.1
    · have hij : i.val<j.val := by
        have hn : i.val ≠ j.val := fun h => he (Fin.ext h)
        omega
      apply across_decreasing hij
      split <;> omega

noncomputable def lambda (i : Fin (width e M)) : ℤ :=
  (layout u v uv).offset ((rowEquiv u v uv).symm i) + (i.val+1:ℤ)

theorem lambda_positive (i : Fin (width e M)) : 0 < lambda u v uv i := by
  unfold lambda
  have := offset_positive u v uv ((rowEquiv u v uv).symm i)
  omega

theorem lambda_antitone : Antitone (lambda u v uv) := by
  intro i j h
  -- Adjacent offsets drop by at least one.  Iterate this along the finite interval.
  let f := fun k : ℕ => if hk : k<width e M then lambda u v uv ⟨k,hk⟩ else 0
  have hf : ∀ k, f (k+1) ≤ f k := by
    intro k
    by_cases h' : k+1<width e M
    · have hk : k<width e M := by omega
      have hs := offset_strict u v uv ((rowEquiv u v uv).symm ⟨k,hk⟩)
        ((rowEquiv u v uv).symm ⟨k+1,h'⟩) (by simp)
      simp only [f, dif_pos h', dif_pos hk, lambda]
      omega
    · by_cases hk : k<width e M
      · simp only [f, dif_neg h', dif_pos hk]
        exact (lambda_positive u v uv ⟨k,hk⟩).le
      · simp [f,h',hk]
  have ha : Antitone f := antitone_nat_of_succ_le hf
  have he := ha (show i.val≤j.val from h)
  simpa [f,i.isLt,j.isLt] using he

noncomputable def JT (lam : Fin (width e M) → ℤ) : Matrix (Fin (width e M)) (Fin (width e M)) H :=
  fun i j => X (lam i - (i.val+1:ℤ) + (j.val+1:ℤ))

theorem JT_entries_positive (i j : Fin (width e M)) :
    0 < lambda u v uv i - (i.val+1:ℤ) + (j.val+1:ℤ) := by
  unfold lambda
  have := offset_positive u v uv ((rowEquiv u v uv).symm i)
  omega

theorem JT_submatrix :
    (JT (M:=M) (e:=e) (lambda u v uv)).submatrix (rowEquiv u v uv) (columnEquiv u v uv) =
      (fun i j => X ((layout u v uv).index i j) : Matrix (Idx (gaps u v uv) e) (Idx (gaps u v uv) e) H) := by
  apply Matrix.ext; intro i j
  simp only [Matrix.submatrix_apply, JT, lambda, Equiv.symm_apply_apply, Layout.index, column_eq]
  congr 1
  push_cast
  ring

theorem JT_det_sign (a : Fin M →₀ ℕ) :
    ∃ ε : ℤ, (ε=1 ∨ ε=-1) ∧
      coeff ((layout u v uv).target a) ((JT (M:=M) (e:=e) (lambda u v uv)).det) =
      ε * coeff a ((layout u v uv).graphPoly) := by
  classical
  let R := rowEquiv u v uv
  let S := columnEquiv u v uv
  let τ : Equiv.Perm (Fin (width e M)) := R.symm.trans S
  let A := JT (M:=M) (e:=e) (lambda u v uv)
  have he : A.submatrix R S = (A.submatrix id τ).submatrix R R := by
    apply Matrix.ext; intro i j
    change A (R i) (S j) = A (R i) (τ (R j))
    simp [τ]
  have hd : (A.submatrix R S).det = ↑↑(Equiv.Perm.sign τ) * A.det := by
    rw [he, Matrix.det_submatrix_equiv_self, Matrix.det_permute']
  have hc := (layout u v uv).actual_graph_coefficient a
  rw [← JT_submatrix u v uv] at hc
  change coeff ((layout u v uv).target a) (A.submatrix R S).det = _ at hc
  rw [hd, ← map_intCast (MvPolynomial.C : ℤ →+* H), coeff_C_mul] at hc
  rcases Int.units_eq_one_or (Equiv.Perm.sign τ) with h|h
  · rw [h] at hc
    exact ⟨1,Or.inl rfl,by simpa [A] using hc⟩
  · rw [h] at hc
    refine ⟨-1,Or.inr rfl,?_⟩
    change coeff ((layout u v uv).target a) A.det = _
    norm_num at hc ⊢
    linarith
end Construct
end Pak

#print axioms Pak.Construct.rowEquiv
#print axioms Pak.Construct.rowEquiv_dummy
#print axioms Pak.Construct.rowEquiv_active
#print axioms Pak.Construct.offset_positive
#print axioms Pak.Construct.offset_strict
#print axioms Pak.Construct.lambda
#print axioms Pak.Construct.lambda_positive
#print axioms Pak.Construct.lambda_antitone
#print axioms Pak.Construct.JT
#print axioms Pak.Construct.JT_entries_positive
#print axioms Pak.Construct.JT_submatrix
#print axioms Pak.Construct.JT_det_sign
