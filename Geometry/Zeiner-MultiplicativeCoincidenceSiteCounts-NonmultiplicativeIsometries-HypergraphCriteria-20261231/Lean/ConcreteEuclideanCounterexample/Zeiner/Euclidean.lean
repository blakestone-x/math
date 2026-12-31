import Zeiner.OneSided
namespace Zeiner
open scoped Matrix
abbrev Mat4 := Matrix (Fin 4) (Fin 4) ℝ
noncomputable def D : Mat4 := Matrix.diagonal (fun i=>Real.sqrt (explicitGram i))
noncomputable def E : Mat4 := Matrix.diagonal (fun i=>(Real.sqrt (explicitGram i))⁻¹)

theorem D_E : D*E=1 := by
  rw [D,E,Matrix.diagonal_mul_diagonal]
  have H : (fun i : Fin 4=>Real.sqrt (explicitGram i)*(Real.sqrt (explicitGram i))⁻¹)=fun _=>1 := by
    funext i
    exact mul_inv_cancel₀ (ne_of_gt (Real.sqrt_pos.mpr (explicitGram_positive i)))
  rw [H,Matrix.diagonal_one]

theorem E_D : E*D=1 := by
  rw [D,E,Matrix.diagonal_mul_diagonal]
  have H : (fun i : Fin 4=>(Real.sqrt (explicitGram i))⁻¹*Real.sqrt (explicitGram i))=fun _=>1 := by
    funext i
    exact inv_mul_cancel₀ (ne_of_gt (Real.sqrt_pos.mpr (explicitGram_positive i)))
  rw [H,Matrix.diagonal_one]

theorem D_Gram : Dᵀ*D=Matrix.diagonal explicitGram := by
  rw [D,Matrix.diagonal_transpose,Matrix.diagonal_mul_diagonal]
  congr 1
  funext i
  rw [← pow_two,Real.sq_sqrt (le_of_lt (explicitGram_positive i))]

theorem matHom_mul (A B : Mat4) : (matHom A).comp (matHom B)=matHom (A*B) := by
  apply AddMonoidHom.ext
  intro x
  exact Matrix.mulVec_mulVec x A B

theorem D_injective : Function.Injective (matHom D) := by
  intro x y h
  have H := congrArg (matHom E) h
  change E.mulVec (D.mulVec x)=E.mulVec (D.mulVec y) at H
  rw [Matrix.mulVec_mulVec,Matrix.mulVec_mulVec,E_D,Matrix.one_mulVec,Matrix.one_mulVec] at H
  exact H

noncomputable def Gamma : AddSubgroup R4 := LR.map (matHom D)
noncomputable def gammaCSL (R : Mat4) : AddSubgroup R4 := Gamma ⊓ Gamma.map (matHom R)
noncomputable def conjugate (R : Mat4) : Mat4 := E*R*D

theorem conjugate_comp (R : Mat4) : D*conjugate R=R*D := by
  unfold conjugate
  rw [← Matrix.mul_assoc,← Matrix.mul_assoc,D_E,Matrix.one_mul]

theorem conjugate_gram (R : Mat4) (h : Rᵀ*R=1) :
    (conjugate R)ᵀ*Matrix.diagonal explicitGram*conjugate R=Matrix.diagonal explicitGram := by
  calc
    _ = (D*conjugate R)ᵀ*(D*conjugate R) := by rw [← D_Gram,Matrix.transpose_mul]; simp only [Matrix.mul_assoc]
    _ = (R*D)ᵀ*(R*D) := by rw [conjugate_comp]
    _ = Dᵀ*(Rᵀ*R)*D := by rw [Matrix.transpose_mul]; simp only [Matrix.mul_assoc]
    _ = _ := by rw [h,Matrix.mul_one,D_Gram]

theorem gamma_intersection_map (R : Mat4) :
    gammaCSL R=(realCSL (conjugate R)).map (matHom D) := by
  unfold gammaCSL Gamma realCSL BL
  rw [AddSubgroup.map_inf _ _ _ D_injective]
  rw [AddSubgroup.map_map,AddSubgroup.map_map,matHom_mul,matHom_mul,conjugate_comp]

theorem gamma_index_transfer (R : Mat4) :
    (gammaCSL R).relIndex Gamma=(realCSL (conjugate R)).relIndex LR := by
  rw [gamma_intersection_map]
  exact AddSubgroup.relIndex_map_map_of_injective (realCSL (conjugate R)) LR D_injective

theorem sign_commutes_D (e : Sign) :
    D*Matrix.diagonal (fun i=>sgn (e i))=Matrix.diagonal (fun i=>sgn (e i))*D := by
  rw [D,Matrix.diagonal_mul_diagonal,Matrix.diagonal_mul_diagonal]
  congr 1
  funext i
  ring

theorem sign_conjugate (e : Sign) : conjugate (Matrix.diagonal (fun i=>sgn (e i)))=Matrix.diagonal (fun i=>sgn (e i)) := by
  unfold conjugate
  rw [Matrix.mul_assoc,← sign_commutes_D,← Matrix.mul_assoc,E_D,Matrix.one_mul]

theorem euclidean_sign_index (e : Sign) :
    (gammaCSL (Matrix.diagonal (fun i=>sgn (e i)))).relIndex Gamma=cIndex e := by
  rw [gamma_index_transfer,sign_conjugate,real_index_exact]

theorem euclidean_sign_intersection (e : Sign) :
    gammaCSL (Matrix.diagonal (fun i=>sgn (e i)))=((CSL e).map intReal).map (matHom D) := by
  rw [gamma_intersection_map,sign_conjugate,real_intersection_map]

theorem euclidean_coincidence_exact (R : Mat4) :
    (Rᵀ*R=1 ∧ 0<(gammaCSL R).relIndex Gamma) ↔
    ∃ e : Sign,R=Matrix.diagonal (fun i=>sgn (e i)) := by
  constructor
  · rintro ⟨hR,hI⟩
    obtain ⟨e,he⟩ := (explicit_one_sided_gram_exact (conjugate R)).mp
      ⟨conjugate_gram R hR,by rwa [gamma_index_transfer] at hI⟩
    refine ⟨e,?_⟩
    have H := conjugate_comp R
    rw [he,sign_commutes_D] at H
    calc
      R = R*1 := by simp
      _ = R*(D*E) := by rw [D_E]
      _ = (R*D)*E := by rw [Matrix.mul_assoc]
      _ = (Matrix.diagonal (fun i=>sgn (e i))*D)*E := by rw [H]
      _ = _ := by rw [Matrix.mul_assoc,D_E,Matrix.mul_one]
  · rintro ⟨e,rfl⟩
    refine ⟨?_,?_⟩
    · rw [Matrix.diagonal_transpose,sign_square]
    · rw [euclidean_sign_index,actual_index]
      cases active3 e <;> cases active5 e <;> decide

end Zeiner

#print axioms Zeiner.D_E
#print axioms Zeiner.E_D
#print axioms Zeiner.D_Gram
#print axioms Zeiner.matHom_mul
#print axioms Zeiner.D_injective
#print axioms Zeiner.conjugate_comp
#print axioms Zeiner.conjugate_gram
#print axioms Zeiner.gamma_intersection_map
#print axioms Zeiner.gamma_index_transfer
#print axioms Zeiner.sign_commutes_D
#print axioms Zeiner.sign_conjugate
#print axioms Zeiner.euclidean_sign_index
#print axioms Zeiner.euclidean_sign_intersection
#print axioms Zeiner.euclidean_coincidence_exact
