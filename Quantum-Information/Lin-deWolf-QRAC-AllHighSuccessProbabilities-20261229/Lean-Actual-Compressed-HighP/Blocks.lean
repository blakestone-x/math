import Model
namespace QRAC
open Matrix
open scoped MatrixOrder ComplexOrder BigOperators
variable {n m Y : Type*} [Fintype n] [Fintype m] [DecidableEq n] [DecidableEq m]

def blockDiag (A : Matrix n n ℂ) (B : Matrix m m ℂ) : Matrix (n⊕m) (n⊕m) ℂ :=
  fromBlocks A 0 0 B

theorem blockDiag_psd (A : Matrix n n ℂ) (B : Matrix m m ℂ) (hA : A.PosSemidef) (hB : B.PosSemidef) :
    (blockDiag A B).PosSemidef := by
  obtain ⟨U,hU⟩:=psd_factor A hA
  obtain ⟨V,hV⟩:=psd_factor B hB
  have he : blockDiag A B=(blockDiag U V)ᴴ*blockDiag U V := by
    rw [hU,hV,blockDiag,blockDiag,fromBlocks_conjTranspose,conjTranspose_zero,conjTranspose_zero,fromBlocks_multiply]
    simp
  rw [he]
  exact posSemidef_conjTranspose_mul_self _

omit [DecidableEq n] [DecidableEq m] in theorem trace_blockDiag (A : Matrix n n ℂ) (B : Matrix m m ℂ) :
    (blockDiag A B).trace=A.trace+B.trace := by
  simp [trace,blockDiag,Fintype.sum_sum_type]

def compressLeft (Q : Matrix (n⊕m) (n⊕m) ℂ) : Matrix n n ℂ :=
  Q.submatrix Sum.inl Sum.inl

def compressRight (Q : Matrix (n⊕m) (n⊕m) ℂ) : Matrix m m ℂ :=
  Q.submatrix Sum.inr Sum.inr

omit [DecidableEq n] [DecidableEq m] in theorem trace_mul_blockDiag (Q : Matrix (n⊕m) (n⊕m) ℂ) (A : Matrix n n ℂ) (B : Matrix m m ℂ) :
    (Q*blockDiag A B).trace=(compressLeft Q*A).trace+(compressRight Q*B).trace := by
  have he := fromBlocks_toBlocks Q
  calc
    _ = (fromBlocks Q.toBlocks₁₁ Q.toBlocks₁₂ Q.toBlocks₂₁ Q.toBlocks₂₂ * blockDiag A B).trace := by rw [he]
    _ = _ := by
      rw [blockDiag,fromBlocks_multiply]
      simp [trace,Fintype.sum_sum_type,compressLeft,compressRight,toBlocks₁₁,toBlocks₂₂,Matrix.submatrix]

noncomputable def mixDensity (ρ : Density n) (σ : Density m) (w : ℝ) (hw : 0≤w) (hw1 : w≤1) : Density (n⊕m) where
  mat := blockDiag (w • ρ.mat) ((1-w) • σ.mat)
  psd := by
    apply blockDiag_psd
    · have h : (0:ℂ)≤(w:ℂ) := Complex.nonneg_iff.mpr (by simp [hw])
      change ((w:ℂ) • ρ.mat).PosSemidef
      exact ρ.psd.smul (α:=ℂ) h
    · have h : (0:ℂ)≤((1-w:ℝ):ℂ) := Complex.nonneg_iff.mpr (by simp; linarith)
      change (((1-w:ℝ):ℂ) • σ.mat).PosSemidef
      exact σ.psd.smul (α:=ℂ) h
  trace_one := by
    rw [trace_blockDiag]
    have h1 : (w • ρ.mat).trace=w • ρ.mat.trace := Matrix.trace_smul w ρ.mat
    have h2 : ((1-w) • σ.mat).trace=(1-w) • σ.mat.trace := Matrix.trace_smul (1-w:ℝ) σ.mat
    rw [h1,h2,ρ.trace_one,σ.trace_one]
    simp [Complex.real_smul]

theorem mix_prob (ρ : Density n) (σ : Density m) (w : ℝ) (hw : 0≤w) (hw1 : w≤1)
    (Q : Matrix (n⊕m) (n⊕m) ℂ) :
    prob Q (mixDensity ρ σ w hw hw1).mat=
      w*prob (compressLeft Q) ρ.mat+(1-w)*prob (compressRight Q) σ.mat := by
  unfold prob
  change (Q*blockDiag (w • ρ.mat) ((1-w) • σ.mat)).trace.re=_
  rw [trace_mul_blockDiag,Complex.add_re]
  change prob (compressLeft Q) (w • ρ.mat)+prob (compressRight Q) ((1-w) • σ.mat)=_
  rw [prob_smul_right,prob_smul_right]
  rfl

variable [Fintype Y]

def leftPOVM (Q : POVM (n⊕m) Y) : POVM n Y where
  effect y := compressLeft (Q.effect y)
  psd y := (Q.psd y).submatrix Sum.inl
  total := by
    ext i j
    have h:=congrArg (fun A:Matrix (n⊕m) (n⊕m) ℂ=>A (Sum.inl i) (Sum.inl j)) Q.total
    simpa [compressLeft,Matrix.sum_apply,Matrix.one_apply] using h

def rightPOVM (Q : POVM (n⊕m) Y) : POVM m Y where
  effect y := compressRight (Q.effect y)
  psd y := (Q.psd y).submatrix Sum.inr
  total := by
    ext i j
    have h:=congrArg (fun A:Matrix (n⊕m) (n⊕m) ℂ=>A (Sum.inr i) (Sum.inr j)) Q.total
    simpa [compressRight,Matrix.sum_apply,Matrix.one_apply] using h

def blockPOVM (P : POVM n Y) (R : POVM m Y) : POVM (n⊕m) Y where
  effect y := blockDiag (P.effect y) (R.effect y)
  psd y := blockDiag_psd _ _ (P.psd y) (R.psd y)
  total := by
    ext i j
    cases i with
    | inl i =>
      cases j with
      | inl j =>
        have h:=congrArg (fun A:Matrix n n ℂ=>A i j) P.total
        simpa [blockDiag,Matrix.sum_apply,Matrix.one_apply] using h
      | inr j => simp [blockDiag,Matrix.sum_apply]
    | inr i =>
      cases j with
      | inl j => simp [blockDiag,Matrix.sum_apply]
      | inr j =>
        have h:=congrArg (fun A:Matrix m m ℂ=>A i j) R.total
        simpa [blockDiag,Matrix.sum_apply,Matrix.one_apply] using h

theorem mix_event_error (ρ : Density n) (σ : Density m) (w : ℝ) (hw : 0≤w) (hw1 : w≤1)
    (Q : POVM (n⊕m) Y) (bad : Y→Prop) [DecidablePred bad] :
    eventError Q (mixDensity ρ σ w hw hw1) bad =
      w*eventError (leftPOVM Q) ρ bad+(1-w)*eventError (rightPOVM Q) σ bad := by
  unfold eventError
  simp_rw [mix_prob,Finset.sum_add_distrib,←Finset.mul_sum]
  rfl

theorem block_event_error (ρ : Density n) (σ : Density m) (w : ℝ) (hw : 0≤w) (hw1 : w≤1)
    (P : POVM n Y) (R : POVM m Y) (bad : Y→Prop) [DecidablePred bad] :
    eventError (blockPOVM P R) (mixDensity ρ σ w hw hw1) bad =
      w*eventError P ρ bad+(1-w)*eventError R σ bad := by
  rw [mix_event_error]
  rfl

end QRAC

#print axioms QRAC.blockDiag
#print axioms QRAC.blockDiag_psd
#print axioms QRAC.trace_blockDiag
#print axioms QRAC.compressLeft
#print axioms QRAC.compressRight
#print axioms QRAC.trace_mul_blockDiag
#print axioms QRAC.mixDensity
#print axioms QRAC.mix_prob
#print axioms QRAC.leftPOVM
#print axioms QRAC.rightPOVM
#print axioms QRAC.blockPOVM
#print axioms QRAC.mix_event_error
#print axioms QRAC.block_event_error
