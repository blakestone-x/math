import FWIndependent

noncomputable section
open scoped Matrix

namespace FactorWidth
open Matrix
open scoped Matrix

theorem gram_entry {K : Type*} [Field K] [CharZero K] (a b : Fin 5) :
    ∑ j : Fin 5,(XK K a j*XK K b j+YK K a j*YK K b j) =
      if a=b then (D:K)^2 else 0 := by
  classical
  have h := congrFun (congrFun gramX a) b
  have hh : (∑ j : Fin 5,(X a j*X b j+Y a j*Y b j)) = if a=b then D^2 else 0 := by
    simpa [Matrix.mul_apply,Matrix.transpose_apply,Matrix.add_apply,Finset.sum_add_distrib,Matrix.smul_apply,Matrix.one_apply] using h
  have hg := congrArg (Int.castRingHom K) hh
  simpa [XK,YK,Matrix.map_apply,map_sum,map_add,map_mul,map_pow] using hg

theorem skew_entry {K : Type*} [Field K] [CharZero K] (a b : Fin 5) :
    ∑ j : Fin 5,YK K a j*XK K b j = ∑ j : Fin 5,XK K a j*YK K b j := by
  have h := congrFun (congrFun gramY a) b
  change (∑ j : Fin 5,Y a j*X b j)=∑ j : Fin 5,X a j*Y b j at h
  change (∑ j : Fin 5,(Y a j:K)*(X b j:K))=∑ j : Fin 5,(X a j:K)*(Y b j:K)
  exact_mod_cast h

theorem D_ne_zero {K : Type*} [Field K] [CharZero K] : (D:K)≠0 := by norm_num [D]

def realU : Matrix (Fin 5) (Fin 5 × Fin 2) ℝ := fun a j => (PK ℝ j.1 a j.2)/(D:ℝ)

theorem realU_gram : realU*realUᵀ=1 := by
  ext a b
  classical
  change (∑ j : Fin 5 × Fin 2, realU a j*realU b j)=_
  rw [Fintype.sum_prod_type]
  simp only [Fin.sum_univ_two]
  change (∑ j : Fin 5, ((XK ℝ a j/(D:ℝ))*(XK ℝ b j/(D:ℝ))+(YK ℝ a j/(D:ℝ))*(YK ℝ b j/(D:ℝ))))=_
  calc
    _ = (∑ j : Fin 5,(XK ℝ a j*XK ℝ b j+YK ℝ a j*YK ℝ b j))/(D:ℝ)^2 := by
      rw [Finset.sum_div]
      apply Finset.sum_congr rfl
      intro j _
      ring
    _ = _ := by
      rw [gram_entry]
      by_cases h:a=b <;> simp [h,Matrix.one_apply,D]


def complexU : Matrix (Fin 5) (Fin 5) ℂ := fun a j =>
  ⟨XK ℝ a j/(D:ℝ),YK ℝ a j/(D:ℝ)⟩

theorem complexU_plane (j : Fin 5) :
    (fun a=>complexU a j)=PK ℂ j *ᵥ ![(D:ℂ)⁻¹,Complex.I/(D:ℂ)] := by
  funext a
  apply Complex.ext <;> simp [complexU,PK,P,Matrix.mulVec,dotProduct,Fin.sum_univ_two,XK,YK,Complex.mul_re,Complex.mul_im,Complex.normSq_apply,div_eq_mul_inv] <;>
    field_simp [D] <;> tauto

theorem complexU_gram : complexU*complexUᴴ=1 := by
  ext a b
  classical
  change (∑ j : Fin 5, complexU a j * star (complexU b j))=_
  apply Complex.ext
  · simp only [Complex.re_sum,Complex.mul_re,Complex.star_def,Complex.conj_re,Complex.conj_im,complexU, mul_neg,sub_neg_eq_add]
    calc
      _ = (∑ j : Fin 5,(XK ℝ a j*XK ℝ b j+YK ℝ a j*YK ℝ b j))/(D:ℝ)^2 := by
        rw [Finset.sum_div]
        apply Finset.sum_congr rfl
        intro j _
        ring
      _ = _ := by
        rw [gram_entry]
        by_cases h:a=b <;> simp [h,Matrix.one_apply,D]
  · simp only [Complex.im_sum,Complex.mul_im,Complex.star_def,Complex.conj_re,Complex.conj_im,complexU,mul_neg]
    calc
      _ = ((∑ j : Fin 5,YK ℝ a j*XK ℝ b j)-(∑ j : Fin 5,XK ℝ a j*YK ℝ b j))/(D:ℝ)^2 := by
        rw [← Finset.sum_sub_distrib,Finset.sum_div]
        apply Finset.sum_congr rfl
        intro j _
        ring
      _ = _ := by
        rw [skew_entry]
        by_cases h:a=b <;> simp [h,Matrix.one_apply]

end FactorWidth

#print axioms FactorWidth.gram_entry
#print axioms FactorWidth.skew_entry
#print axioms FactorWidth.D_ne_zero
#print axioms FactorWidth.realU
#print axioms FactorWidth.realU_gram
#print axioms FactorWidth.complexU
#print axioms FactorWidth.complexU_plane
#print axioms FactorWidth.complexU_gram
