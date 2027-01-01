import HornCore
open scoped BigOperators Matrix ComplexOrder
open Unitary
namespace HornPatterns
noncomputable section
variable {ι : Type*} [Fintype ι] [DecidableEq ι]
theorem hermitian_eigen_iff (A : Matrix ι ι C) (hA : A.IsHermitian) (l : C) :
  Eigen ι A l ↔ ∃ i, l = (hA.eigenvalues i:C) := by
  rw [eigen_iff_charpoly,hA.charpoly_eq,Polynomial.eval_prod,Finset.prod_eq_zero_iff]
  simp [Polynomial.eval_sub,Polynomial.eval_X,Polynomial.eval_C,sub_eq_zero]
theorem scalar_shift_upper_psd (A : Matrix ι ι C) (hA : A.IsHermitian) (r : ℝ)
  (hr : ∀ i, hA.eigenvalues i ≤ r) : ((r:C) • (1 : Matrix ι ι C)-A).PosSemidef := by
  let U := hA.eigenvectorUnitary
  let D := Matrix.diagonal (fun i => ((r-hA.eigenvalues i:ℝ):C))
  have hD : D.PosSemidef := by
    apply Matrix.posSemidef_diagonal_iff.mpr
    intro i
    exact_mod_cast (sub_nonneg.mpr (hr i))
  have HD : D = (r:C) • (1 : Matrix ι ι C) - Matrix.diagonal (RCLike.ofReal ∘ hA.eigenvalues) := by
    ext i j
    simp only [D,Matrix.sub_apply,Matrix.smul_apply]
    by_cases hij : i=j
    · subst j
      simp
    · simp [Matrix.diagonal_apply_ne _ hij,Matrix.one_apply_ne hij]
  have H : conjStarAlgAut C _ U D = (r:C) • (1 : Matrix ι ι C)-A := by
    rw [HD,map_sub,map_smul,map_one,← hA.spectral_theorem]
  rw [← H,conjStarAlgAut_apply,Matrix.star_eq_conjTranspose]
  exact hD.mul_mul_conjTranspose_same _
theorem psd_real_eigen_nonneg (A : Matrix ι ι C) (hA : A.PosSemidef) (r : ℝ)
  (H : Eigen ι A (r:C)) : 0 ≤ r := by
  obtain ⟨i,hi⟩ := (hermitian_eigen_iff A hA.isHermitian _).mp H
  have h : r = hA.isHermitian.eigenvalues i := Complex.ofReal_inj.mp hi
  exact h ▸ hA.eigenvalues_nonneg i
theorem sign_switch_perron [Nonempty ι] (A J : Matrix ι ι C) (hA : A.IsHermitian)
  (hJ : Jᴴ = J) (hJ2 : J*J=1) (H : (A+J*A*J).PosSemidef) : Perron ι A := by
  classical
  obtain ⟨k,hk,hr⟩ := Finset.exists_max_image (Finset.univ : Finset ι) hA.eigenvalues Finset.univ_nonempty
  let r := hA.eigenvalues k
  have hupper : ((r:C) • (1 : Matrix ι ι C)-A).PosSemidef :=
    scalar_shift_upper_psd A hA r (fun i => hr i (Finset.mem_univ i))
  have Hp := hupper.conjTranspose_mul_mul_same J
  rw [hJ] at Hp
  have Hsum := Hp.add H
  have Hmat : J*((r:C) • (1 : Matrix ι ι C)-A)*J + (A+J*A*J) =
      (r:C) • (1 : Matrix ι ι C)+A := by
    rw [Matrix.mul_sub,Matrix.sub_mul,Matrix.mul_smul,Matrix.mul_one,Matrix.smul_mul,hJ2]
    abel
  rw [Hmat] at Hsum
  have Hlow : ∀ i, -r ≤ hA.eigenvalues i := by
    intro i
    obtain ⟨v,hv,h⟩ := (hermitian_eigen_iff A hA _).mpr ⟨i,rfl⟩
    have HE : Eigen ι ((r:C) • (1 : Matrix ι ι C)+A) ((r+hA.eigenvalues i:ℝ):C) := by
      refine ⟨v,hv,?_⟩
      rw [Matrix.add_mulVec,Matrix.smul_mulVec,Matrix.one_mulVec,h,Complex.ofReal_add,add_smul]
    have Hl := psd_real_eigen_nonneg _ Hsum _ HE
    linarith
  refine ⟨r,by have hh := Hlow k; dsimp [r] at *; linarith,(hermitian_eigen_iff A hA _).mpr ⟨k,rfl⟩,?_⟩
  intro l hl
  obtain ⟨i,hi⟩ := (hermitian_eigen_iff A hA l).mp hl
  rw [hi,Complex.norm_real,Real.norm_eq_abs]
  exact abs_le.mpr ⟨Hlow i,hr i (Finset.mem_univ i)⟩
variable {V W : Type*} [Fintype V] [DecidableEq V] [Fintype W] [DecidableEq W]
def diagBlock (A : Matrix (V×W) (V×W) C) (i : V) : Matrix W W C := fun u v => A (i,u) (i,v)
def blockDiagonalPart (A : Matrix (V×W) (V×W) C) : Matrix (V×W) (V×W) C :=
  fun u v => if u.1=v.1 then A u v else 0
def signMatrix (c : V → Bool) : Matrix (V×W) (V×W) C :=
  Matrix.diagonal (fun p => if c p.1 then 1 else -1)
omit [DecidableEq W] in
theorem block_diag_psd (A : Matrix (V×W) (V×W) C) (h : ∀ i, (diagBlock A i).PosSemidef) :
  (blockDiagonalPart A).PosSemidef := by
  apply Matrix.PosSemidef.of_dotProduct_mulVec_nonneg
  · change (blockDiagonalPart A)ᴴ = blockDiagonalPart A
    ext u v
    obtain ⟨i,x⟩ := u
    obtain ⟨j,y⟩ := v
    by_cases he : i=j
    · subst j
      have H := congrArg (fun M : Matrix W W C => M x y) (h i).isHermitian.eq
      simpa [blockDiagonalPart,diagBlock,Matrix.conjTranspose_apply] using H
    · simp [blockDiagonalPart,Matrix.conjTranspose_apply,he,Ne.symm he]
  · intro x
    have H : dotProduct (star x) ((blockDiagonalPart A).mulVec x) =
      ∑ i : V, dotProduct (star (fun w : W => x (i,w))) ((diagBlock A i).mulVec (fun w => x (i,w))) := by
      simp [dotProduct,Matrix.mulVec,blockDiagonalPart,diagBlock,Fintype.sum_prod_type,Finset.mul_sum]
    rw [H]
    exact Finset.sum_nonneg (fun i hi => (h i).dotProduct_mulVec_nonneg (fun w => x (i,w)))
omit [Fintype V] [Fintype W] in
theorem signMatrix_hermitian (c : V → Bool) :
  (signMatrix (W:=W) c)ᴴ = signMatrix c := by
  ext u v
  by_cases h : u=v
  · subst v
    cases hc : c u.1 <;> simp [signMatrix,Matrix.conjTranspose_apply,hc]
  · simp [signMatrix,Matrix.conjTranspose_apply,Matrix.diagonal_apply_ne _ h,
      Matrix.diagonal_apply_ne _ (Ne.symm h)]
theorem signMatrix_square (c : V → Bool) :
  signMatrix (W:=W) c * signMatrix c = 1 := by
  unfold signMatrix
  rw [Matrix.diagonal_mul_diagonal,← Matrix.diagonal_one]
  congr
  funext p
  cases c p.1 <;> simp
theorem exact_bipartite_switch (A : Matrix (V×W) (V×W) C) (c : V → Bool)
  (h : ∀ u v : V×W, u.1≠v.1 → c u.1=c v.1 → A u v=0) :
  A + signMatrix (W:=W) c*A*signMatrix c = blockDiagonalPart A + blockDiagonalPart A := by
  ext u v
  simp only [Matrix.add_apply,signMatrix,Matrix.mul_diagonal,Matrix.diagonal_mul,blockDiagonalPart]
  by_cases hi : u.1=v.1
  · rw [if_pos hi,hi]
    cases c v.1 <;> simp
  · rw [if_neg hi]
    cases hu : c u.1 <;> cases hv : c v.1
    · simp [h u v hi (hu.trans hv.symm)]
    · simp
    · simp
    · simp [h u v hi (hu.trans hv.symm)]
theorem actual_bipartite_perron [Nonempty V] [Nonempty W] (A : Matrix (V×W) (V×W) C)
  (hA : A.IsHermitian) (c : V → Bool)
  (h : ∀ u v : V×W, u.1≠v.1 → c u.1=c v.1 → A u v=0)
  (hD : ∀ i, (diagBlock A i).PosSemidef) :
  Perron _ A := by
  apply sign_switch_perron A (signMatrix c) hA (signMatrix_hermitian c) (signMatrix_square c)
  rw [exact_bipartite_switch A c h]
  exact (block_diag_psd A hD).add (block_diag_psd A hD)
end
end HornPatterns

#print axioms HornPatterns.hermitian_eigen_iff
#print axioms HornPatterns.scalar_shift_upper_psd
#print axioms HornPatterns.psd_real_eigen_nonneg
#print axioms HornPatterns.sign_switch_perron
#print axioms HornPatterns.diagBlock
#print axioms HornPatterns.blockDiagonalPart
#print axioms HornPatterns.signMatrix
#print axioms HornPatterns.block_diag_psd
#print axioms HornPatterns.signMatrix_hermitian
#print axioms HornPatterns.signMatrix_square
#print axioms HornPatterns.exact_bipartite_switch
#print axioms HornPatterns.actual_bipartite_perron
