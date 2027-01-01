import Recover
namespace SoukupDiamond
open Vertex Block SoukupBlocks SoukupCancel Equiv
variable {Q:Type*} [PartialOrder Q] [Fintype Q]

noncomputable def encodedPerm {n:ℕ} (side:Bool) (σ σ₀:Fin n≃Block Q) : Perm n :=
  (assemble side σ).trans (assemble false σ₀).symm

omit [PartialOrder Q] [Fintype Q] in
theorem encoded_plus {n:ℕ} (σ σ₀:Fin n≃Block Q):
    encodedPerm false σ σ₀=blockPermutation (σ.trans σ₀.symm) := by
  apply Equiv.ext
  intro i
  obtain ⟨⟨k,s⟩,rfl⟩:=(pairEquiv n).surjective i
  apply (assemble false σ₀).injective
  rw [block_perm_pair,assemble_pair]
  change assemble false σ₀ ((assemble false σ₀).symm (assemble false σ (pairEquiv n (k,s))))=_
  rw [Equiv.apply_symm_apply,assemble_pair]
  simp

omit [PartialOrder Q] [Fintype Q] in
theorem code_switch [DecidableEq Q] (u:Block Q) (s:Bool):
    code true (u,s)=swap (b:Vertex Q) c (code false (u,s)) := by
  cases u <;> cases s <;> simp [code,encodePlus,encodeMinus,swap_apply_def]

omit [PartialOrder Q] [Fintype Q] in
theorem encoded_minus [DecidableEq Q] {n:ℕ} (σ σ₀:Fin n≃Block Q):
    encodedPerm true σ σ₀=
      ((assemble false σ₀).symm.permCongr (swap (b:Vertex Q) c))*encodedPerm false σ σ₀ := by
  apply Equiv.ext
  intro i
  obtain ⟨⟨k,s⟩,rfl⟩:=(pairEquiv n).surjective i
  change (assemble false σ₀).symm (assemble true σ (pairEquiv n (k,s)))=_
  rw [Equiv.Perm.mul_apply,Equiv.permCongr_apply]
  have H:assemble false σ₀ (encodedPerm false σ σ₀ (pairEquiv n (k,s)))=
      assemble false σ (pairEquiv n (k,s)):=by simp [encodedPerm]
  rw [Equiv.symm_symm,H,assemble_pair,assemble_pair,code_switch]

omit [PartialOrder Q] [Fintype Q] in
theorem encoded_plus_sign {n:ℕ} (σ σ₀:Fin n≃Block Q):
    signInt (encodedPerm false σ σ₀)=1 := by rw [encoded_plus,block_permutation_sign]

omit [PartialOrder Q] in
theorem encoded_minus_sign {n:ℕ} (σ σ₀:Fin n≃Block Q):
    signInt (encodedPerm true σ σ₀)= -1 := by
  classical
  rw [encoded_minus]
  unfold signInt
  rw [Equiv.Perm.sign_mul,Equiv.Perm.sign_permCongr,Equiv.Perm.sign_swap (show (b:Vertex Q)≠c by simp)]
  have H:(Equiv.Perm.sign (encodedPerm false σ σ₀):ℤ)=1:=encoded_plus_sign σ σ₀
  simp [H]

end SoukupDiamond

#print axioms SoukupDiamond.encoded_plus
#print axioms SoukupDiamond.code_switch
#print axioms SoukupDiamond.encoded_minus
#print axioms SoukupDiamond.encoded_plus_sign
#print axioms SoukupDiamond.encoded_minus_sign
