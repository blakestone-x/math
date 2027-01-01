import Converse
open Matrix BigOperators Complex
open scoped ComplexOrder
namespace OwnChoi
noncomputable section
theorem spectral_negative_decomposition (K : Matrix QPair QPair ℂ) (hK : K.IsHermitian) :
    ∃ U V : Matrix QPair QPair ℂ,U.PosSemidef ∧ V.PosSemidef ∧ K=U-V ∧ V.trace.re=negativeMass K hK := by
  let E : Matrix QPair QPair ℂ := hK.eigenvectorUnitary
  let A := Matrix.diagonal (fun i => ((max 0 (hK.eigenvalues i):ℝ):ℂ))
  let B := Matrix.diagonal (fun i => ((max 0 (-(hK.eigenvalues i)):ℝ):ℂ))
  have hA : A.PosSemidef := by
    apply Matrix.PosSemidef.diagonal
    intro i
    exact RCLike.nonneg_iff.mpr ⟨by change 0≤max 0 (hK.eigenvalues i); exact le_max_left _ _,rfl⟩
  have hB : B.PosSemidef := by
    apply Matrix.PosSemidef.diagonal
    intro i
    exact RCLike.nonneg_iff.mpr ⟨by change 0≤max 0 (-(hK.eigenvalues i)); exact le_max_left _ _,rfl⟩
  have he : A-B=Matrix.diagonal (fun i => (hK.eigenvalues i:ℂ)) := by
    dsimp [A,B]
    rw [Matrix.diagonal_sub]
    congr 1
    funext i
    change (↑(max 0 (hK.eigenvalues i)):ℂ) - ↑(max 0 (-(hK.eigenvalues i))) = _
    rw [←Complex.ofReal_sub]
    congr 1
    by_cases h : 0≤hK.eigenvalues i
    · rw [max_eq_right h,max_eq_left (by linarith),sub_zero]
    · rw [max_eq_left (by linarith),max_eq_right (by linarith)]; ring
  have hU : Eᴴ*E=1 := by
    change star (hK.eigenvectorUnitary : Matrix QPair QPair ℂ)*(hK.eigenvectorUnitary : Matrix QPair QPair ℂ)=1
    exact Unitary.star_mul_self_of_mem hK.eigenvectorUnitary.property
  refine ⟨E*A*Eᴴ,E*B*Eᴴ,hA.mul_mul_conjTranspose_same E,hB.mul_mul_conjTranspose_same E,?_,?_⟩
  · rw [←Matrix.sub_mul,←Matrix.mul_sub,he]
    simpa [E,Unitary.conjStarAlgAut_apply] using hK.spectral_theorem
  · rw [Matrix.trace_mul_cycle,hU,Matrix.one_mul]
    simp [B,negativeMass,Matrix.trace_diagonal,Complex.re_sum]
theorem qubit_NPT_negativity_nonincrease_implies_unital
    (J : Matrix QPair QPair ℂ) (hJ : J.PosSemidef)
    (hA : partialTrace J=(1/2:ℂ) • (1 : Matrix Qubit Qubit ℂ))
    (hK : (partialTranspose J).IsHermitian) (i : QPair) (hi : hK.eigenvalues i<0)
    (hfilter : ∀ H : Matrix Qubit Qubit ℂ,H.IsHermitian → H.trace=0 → ∀ s : ℝ,
      ∃ hF : (linearFilter (liftLeft H) s*partialTranspose J*linearFilter (liftLeft H) s).IsHermitian,
      negativeMass (linearFilter (liftLeft H) s*partialTranspose J*linearFilter (liftLeft H) s) hF ≤
      negativeMass (partialTranspose J) hK*(1+s^2*(H*H).trace.re/2)) :
    partialTraceLeft J=(1/2:ℂ) • (1 : Matrix Qubit Qubit ℂ) := by
  apply qubit_NPT_filtered_negative_mass_implies_unital J hJ hA hK i hi
  intro H hH ht s
  obtain ⟨hF,hm⟩ := hfilter H hH ht s
  obtain ⟨U,V,hU,hV,he,hneg⟩:=spectral_negative_decomposition _ hF
  exact ⟨U,V,hU,hV,he,hneg.trans_le hm⟩
theorem qubit_negativity_nonincrease_dichotomy
    (J : Matrix QPair QPair ℂ) (hJ : J.PosSemidef)
    (hA : partialTrace J=(1/2:ℂ) • (1 : Matrix Qubit Qubit ℂ))
    (hK : (partialTranspose J).IsHermitian)
    (hfilter : ∀ H : Matrix Qubit Qubit ℂ,H.IsHermitian → H.trace=0 → ∀ s : ℝ,
      ∃ hF : (linearFilter (liftLeft H) s*partialTranspose J*linearFilter (liftLeft H) s).IsHermitian,
      negativeMass (linearFilter (liftLeft H) s*partialTranspose J*linearFilter (liftLeft H) s) hF ≤
      negativeMass (partialTranspose J) hK*(1+s^2*(H*H).trace.re/2)) :
    (partialTranspose J).PosSemidef ∨ partialTraceLeft J=(1/2:ℂ) • (1 : Matrix Qubit Qubit ℂ) := by
  by_cases hp : (partialTranspose J).PosSemidef
  · exact Or.inl hp
  · have hx : ∃ i, hK.eigenvalues i<0 := by
      by_contra! hn
      exact hp (hK.posSemidef_iff_eigenvalues_nonneg.mpr hn)
    obtain ⟨i,hi⟩:=hx
    exact Or.inr (qubit_NPT_negativity_nonincrease_implies_unital J hJ hA hK i hi hfilter)
end
end OwnChoi

#print axioms OwnChoi.spectral_negative_decomposition
#print axioms OwnChoi.qubit_NPT_negativity_nonincrease_implies_unital
#print axioms OwnChoi.qubit_negativity_nonincrease_dichotomy
