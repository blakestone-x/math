import Height
namespace SP71
open Matrix
variable {I : Type*} [Fintype I] [DecidableEq I]
def antiA (C:Matrix I I ℚ) : Matrix (Unit⊕I) (Unit⊕I) ℚ := Matrix.fromBlocks 0 0 0 C
def antiB (C:Matrix I I ℚ) (v:Matrix Unit I ℚ) : Matrix (Unit⊕I) (Unit⊕I) ℚ := Matrix.fromBlocks 0 v 0 C
noncomputable def antiWitness (C:Matrix I I ℚ) (v:Matrix Unit I ℚ) : Matrix (Unit⊕I) (Unit⊕I) ℚ :=
    Matrix.fromBlocks 1 (-(v*C⁻¹)) 0 1
theorem antiWitness_det (C:Matrix I I ℚ) (v:Matrix Unit I ℚ) :
    (antiWitness C v).det=1 := by
  simp [antiWitness]
theorem antiWitness_intertwines (C:Matrix I I ℚ) (v:Matrix Unit I ℚ) (hc:C.det≠0) :
    antiA C*antiWitness C v=antiWitness C v*antiB C v := by
  simp only [antiA,antiB,antiWitness,Matrix.fromBlocks_multiply,Matrix.zero_mul,Matrix.mul_zero,
    Matrix.one_mul,Matrix.mul_one,zero_add,add_zero,Matrix.neg_mul]
  rw [Matrix.mul_assoc,Matrix.nonsing_inv_mul _ (isUnit_iff_ne_zero.mpr hc),Matrix.mul_one,add_neg_cancel]
theorem anti_blocks (C:Matrix I I ℚ) (v:Matrix Unit I ℚ) (S:Matrix (Unit⊕I) (Unit⊕I) ℚ)
    (hc:C.det≠0) (hs:antiA C*S=S*antiB C v) (hd:S.det≠0) :
    S.toBlocks₂₁=0 ∧ S.toBlocks₁₁.det≠0 ∧ S.toBlocks₁₂=-(S.toBlocks₁₁*v*C⁻¹) := by
  have h:=hs
  rw [←Matrix.fromBlocks_toBlocks S] at h
  simp only [antiA,antiB,Matrix.fromBlocks_multiply,Matrix.zero_mul,Matrix.mul_zero,
    zero_add,add_zero] at h
  have hw : C*S.toBlocks₂₁=0 := by
    have he:=congrArg Matrix.toBlocks₂₁ h
    simpa using he
  have hz : S.toBlocks₂₁=0 := by
    have he:=congrArg (fun x=>C⁻¹*x) hw
    change C⁻¹*(C*S.toBlocks₂₁)=C⁻¹*0 at he
    rw [←Matrix.mul_assoc,Matrix.nonsing_inv_mul _ (isUnit_iff_ne_zero.mpr hc),Matrix.one_mul,Matrix.mul_zero] at he
    exact he
  have hu : S.toBlocks₁₁*v+S.toBlocks₁₂*C=0 := by
    have he:=congrArg Matrix.toBlocks₁₂ h
    simpa using he.symm
  have hs1 : S.toBlocks₁₁.det≠0 := by
    intro h0
    apply hd
    conv_lhs => rw [←Matrix.fromBlocks_toBlocks S,hz,Matrix.det_fromBlocks_zero₂₁,h0,zero_mul]
  refine ⟨hz,hs1,?_⟩
  have huc : S.toBlocks₁₂*C=-(S.toBlocks₁₁*v) := by
    exact eq_neg_of_add_eq_zero_right (by simpa [add_comm] using hu)
  have he:=congrArg (fun x=>x*C⁻¹) huc
  change S.toBlocks₁₂*C*C⁻¹=(-(S.toBlocks₁₁*v))*C⁻¹ at he
  rw [Matrix.mul_assoc,Matrix.mul_nonsing_inv _ (isUnit_iff_ne_zero.mpr hc),Matrix.mul_one,Matrix.neg_mul] at he
  exact he
end SP71

#print axioms SP71.antiA
#print axioms SP71.antiB
#print axioms SP71.antiWitness
#print axioms SP71.antiWitness_det
#print axioms SP71.antiWitness_intertwines
#print axioms SP71.anti_blocks
