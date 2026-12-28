import Mathlib.Analysis.Matrix.Order
import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.LinearAlgebra.Trace
import Mathlib.Tactic

open Matrix
open scoped MatrixOrder
namespace VisibleSpectrum
set_option linter.unusedSectionVars false
variable {I S : Type*} [Fintype I] [Fintype S] [DecidableEq I] [DecidableEq S]

/-- Finite sampled feature covariance: rows are feature vectors at states,
weighted by the actual stationary masses. -/
def covariance (F : Matrix S I ℝ) (w : S → ℝ) : Matrix I I ℝ :=
  Fᴴ * diagonal w * F

def kernel (F : Matrix S I ℝ) (D : Matrix I I ℝ) : Matrix S S ℝ :=
  F * D * Fᴴ

theorem covariance_hermitian (F : Matrix S I ℝ) (w : S → ℝ) :
    (covariance F w).IsHermitian := by
  unfold covariance Matrix.IsHermitian
  simp [Matrix.mul_assoc]

theorem psd_sandwich_zero {A : Matrix I I ℝ} (hA : A.PosSemidef)
    (B : Matrix I S ℝ) (h : Bᴴ * A * B = 0) : A * B = 0 := by
  obtain ⟨X,hX⟩ := CStarAlgebra.nonneg_iff_eq_star_mul_self.mp hA.nonneg
  change A = Xᴴ * X at hX
  have h' : (X*B)ᴴ * (X*B) = 0 := by
    simpa only [conjTranspose_mul,Matrix.mul_assoc,hX] using h
  have hz : X*B = 0 := Matrix.conjTranspose_mul_self_eq_zero.mp h'
  rw [hX,Matrix.mul_assoc,hz,Matrix.mul_zero]

/-- Actual finite Chapman–Kolmogorov equation, at a positive time doubled,
forces the missing covariance operator to annihilate every weighted feature vector. -/
theorem finite_ck_annihilation (F : Matrix S I ℝ) (w : S → ℝ) (D : Matrix I I ℝ)
    (hD : D.IsHermitian) (hQ : (1-covariance F w).PosSemidef)
    (hCK : kernel F D * diagonal w * kernel F D = kernel F (D*D)) :
    (1-covariance F w) * D * Fᴴ = 0 := by
  let B := D*Fᴴ
  have hS : Bᴴ*(1-covariance F w)*B = 0 := by
    have hc : F*D*covariance F w*D*Fᴴ = F*D*D*Fᴴ := by
      simpa only [kernel,covariance,Matrix.mul_assoc] using hCK
    unfold B
    rw [conjTranspose_mul,conjTranspose_conjTranspose,hD.eq,Matrix.mul_sub,Matrix.mul_one,Matrix.sub_mul]
    simpa only [Matrix.mul_assoc,sub_eq_zero] using hc.symm
  exact by simpa only [B,←Matrix.mul_assoc] using psd_sandwich_zero hQ B hS

theorem finite_ck_covariance (F : Matrix S I ℝ) (w : S → ℝ) (D : Matrix I I ℝ)
    (hD : D.IsHermitian) (hQ : (1-covariance F w).PosSemidef)
    (hCK : kernel F D * diagonal w * kernel F D = kernel F (D*D)) :
    covariance F w * D * covariance F w = D * covariance F w := by
  have h := finite_ck_annihilation F w D hD hQ hCK
  rw [Matrix.sub_mul,one_mul,Matrix.sub_mul,sub_eq_zero] at h
  have h' := congrArg (fun A : Matrix I S ℝ => A * diagonal w * F) h
  simpa only [covariance,Matrix.mul_assoc] using h'.symm

/-- A finite positive-clock matrix is invertible. If its image of the
covariance range lies in the covariance fixed subspace, then the latter
is the whole covariance range. -/
theorem cov_fixed_range {Q D : Matrix I I ℝ} (hD : IsUnit D.det)
    (h : Q*D*Q = D*Q) : Q*Q = Q := by
  let R := LinearMap.range Q.mulVecLin
  let T := LinearMap.range (D*Q).mulVecLin
  have hT (v : I→ℝ) (hv : v∈T) : Q*ᵥv=v := by
    obtain ⟨u,hu⟩ := hv
    change (D*Q)*ᵥu=v at hu
    rw [←hu,Matrix.mulVec_mulVec,←Matrix.mul_assoc,h]
  have hTR : T≤R := by
    intro v hv
    exact ⟨v,hT v hv⟩
  have hdim : Module.finrank ℝ T = Module.finrank ℝ R := by
    change (D*Q).rank=Q.rank
    exact rank_mul_eq_right_of_isUnit_det D Q hD
  have hEq : T=R := Submodule.eq_of_le_of_finrank_eq hTR hdim
  have hmul (u : I→ℝ) : (Q*Q)*ᵥu=Q*ᵥu := by
    rw [←Matrix.mulVec_mulVec]
    apply hT
    rw [hEq]
    exact ⟨u,rfl⟩
  exact Matrix.mulVec_injective (funext hmul)

theorem cov_commute {Q D : Matrix I I ℝ} (hQ : Q.IsHermitian) (hD : D.IsHermitian)
    (h : Q*D*Q = D*Q) : Q*D = D*Q := by
  have h' := congrArg Matrix.conjTranspose h
  rw [conjTranspose_mul,conjTranspose_mul,conjTranspose_mul,hQ.eq,hD.eq,←Matrix.mul_assoc] at h'
  exact h'.symm.trans h

theorem finite_ck_projection (F : Matrix S I ℝ) (w : S → ℝ) (D : Matrix I I ℝ)
    (hD : D.IsHermitian) (hInv : IsUnit D.det) (hQ : (1-covariance F w).PosSemidef)
    (hCK : kernel F D * diagonal w * kernel F D = kernel F (D*D)) :
    (covariance F w)*(covariance F w) = covariance F w ∧
      covariance F w*D = D*covariance F w := by
  have h := finite_ck_covariance F w D hD hQ hCK
  exact ⟨cov_fixed_range hInv h,cov_commute (covariance_hermitian F w) hD h⟩

end VisibleSpectrum

namespace VisibleSpectrum
open Matrix
variable {I : Type*} [Fintype I] [DecidableEq I]

theorem projection_trace_rank {Q : Matrix I I ℝ} (hQ : Q*Q=Q) :
    Q.trace = (Q.rank : ℝ) := by
  have hp : IsIdempotentElem Q.toLin' := by
    change Q.toLin' ∘ₗ Q.toLin' = Q.toLin'
    rw [← Matrix.toLin'_mul,hQ]
  have ht := ((LinearMap.isProj_range_iff_isIdempotentElem Q.toLin').2 hp).trace
  rw [← Matrix.trace_toLin'_eq]
  exact ht

/-- A covariance projection commuting with a diagonal has no matrix
entry linking distinct spectral groups. -/
theorem distinct_blocks_zero {Q : Matrix I I ℝ} {ell : I→ℝ}
    (hc : Q*diagonal ell = diagonal ell*Q) {i j : I} (h : ell i≠ell j) :
    Q i j=0 := by
  have he := congrArg (fun A : Matrix I I ℝ => A i j) hc
  simp only [Matrix.mul_diagonal,Matrix.diagonal_mul] at he
  apply (mul_eq_zero.mp (show Q i j * (ell j-ell i)=0 by nlinarith)).resolve_right
  exact sub_ne_zero.mpr (Ne.symm h)

abbrev Group (ell : I→ℝ) (a : ℝ) := {i : I // ell i=a}

def restrictGroup (Q : Matrix I I ℝ) (ell : I→ℝ) (a : ℝ) :
    Matrix (Group ell a) (Group ell a) ℝ := Q.submatrix Subtype.val Subtype.val


end VisibleSpectrum

namespace VisibleSpectrum
open Matrix
variable {I : Type*} [Fintype I] [DecidableEq I]

theorem group_idempotent {Q : Matrix I I ℝ} {ell : I→ℝ}
    (hQ : Q*Q=Q) (hc : Q*diagonal ell=diagonal ell*Q) (a : ℝ) :
    restrictGroup Q ell a * restrictGroup Q ell a = restrictGroup Q ell a := by
  classical
  ext i j
  change (∑ k : Group ell a, Q i.val k.val * Q k.val j.val)=Q i.val j.val
  have he := congrArg (fun A : Matrix I I ℝ => A i.val j.val) hQ
  change (∑ k : I, Q i.val k * Q k j.val)=Q i.val j.val at he
  rw [←he,←Fintype.sum_subtype_add_sum_subtype (fun k : I => ell k=a)
    (fun k => Q i.val k * Q k j.val)]
  have hz : (∑ k : {x : I // ¬ell x=a}, Q i.val k.val * Q k.val j.val)=0 := by
    apply Finset.sum_eq_zero
    intro k _
    have hne : ell i.val ≠ ell k.val := by
      rw [i.property]
      exact Ne.symm k.property
    rw [distinct_blocks_zero hc hne,zero_mul]
  rw [hz,add_zero]

theorem group_integer_trace {Q : Matrix I I ℝ} {ell : I→ℝ}
    (hQ : Q*Q=Q) (hc : Q*diagonal ell=diagonal ell*Q) (a : ℝ) :
    ∃ d : ℕ, d ≤ Fintype.card (Group ell a) ∧ (restrictGroup Q ell a).trace = (d:ℝ) := by
  classical
  refine ⟨(restrictGroup Q ell a).rank,Matrix.rank_le_card_width _,?_⟩
  exact projection_trace_rank (group_idempotent hQ hc a)

end VisibleSpectrum

namespace VisibleSpectrum
open Matrix
variable {I S : Type*} [Fintype I] [Fintype S] [DecidableEq I] [DecidableEq S]

theorem finite_ck_visible_groups (F : Matrix S I ℝ) (w : S→ℝ) (ell : I→ℝ)
    (hpos : ∀ i, 0<ell i) (hQ : (1-covariance F w).PosSemidef)
    (hCK : kernel F (diagonal ell)*diagonal w*kernel F (diagonal ell) =
      kernel F (diagonal ell*diagonal ell)) :
    ∀ a : ℝ, ∃ d : ℕ, d≤Fintype.card (Group ell a) ∧
      (restrictGroup (covariance F w) ell a).trace=(d:ℝ) := by
  have hD : (diagonal ell).IsHermitian := by
    unfold Matrix.IsHermitian
    simp
  have hInv : IsUnit (diagonal ell).det := by
    rw [Matrix.det_diagonal]
    exact isUnit_iff_ne_zero.mpr (Finset.prod_ne_zero_iff.mpr (fun i _ => ne_of_gt (hpos i)))
  obtain ⟨hp,hc⟩ := finite_ck_projection F w (diagonal ell) hD hInv hQ hCK
  exact group_integer_trace hp hc

end VisibleSpectrum

namespace VisibleSpectrum
open Matrix
open scoped MatrixOrder
set_option linter.unusedSectionVars false
variable {I S : Type*} [Fintype I] [Fintype S] [DecidableEq I] [DecidableEq S]

theorem weighted_trace_identity (F : Matrix S I ℝ) (w : S→ℝ) (D : Matrix I I ℝ) :
    (∑ i : S, w i * kernel F D i i) = (D * covariance F w).trace := by
  calc
    _ = (diagonal w * kernel F D).trace := by simp [Matrix.trace,Matrix.diagonal_mul]
    _ = (diagonal w * F * D * Fᴴ).trace := by
      simp only [kernel,Matrix.mul_assoc]
    _ = (Fᴴ * (diagonal w * F * D)).trace := Matrix.trace_mul_comm _ _
    _ = (covariance F w * D).trace := by simp only [covariance,Matrix.mul_assoc]
    _ = _ := Matrix.trace_mul_comm _ _

theorem weighted_trace_diagonal (F : Matrix S I ℝ) (w : S→ℝ) (ell : I→ℝ) :
    (∑ i : S, w i * kernel F (diagonal ell) i i) =
      ∑ j : I, ell j * covariance F w j j := by
  rw [weighted_trace_identity]
  simp [Matrix.trace,Matrix.diagonal_mul]

theorem covariance_nonnegative (F : Matrix S I ℝ) (w : S→ℝ) (hw : ∀ i, 0≤w i) :
    (covariance F w).PosSemidef := by
  have h : (diagonal w).PosSemidef := Matrix.posSemidef_diagonal_iff.mpr hw
  exact h.conjTranspose_mul_mul_same F

end VisibleSpectrum

namespace VisibleSpectrum
open Matrix
variable {I : Type*} [Fintype I] [DecidableEq I]
set_option linter.unusedSectionVars false

theorem trace_group_sum (Q : Matrix I I ℝ) (ell g : I→ℝ) :
    (diagonal g*Q).trace =
      ∑ a ∈ (Finset.univ.image ell), ∑ i : Group ell a, g i.val * Q i.val i.val := by
  classical
  simp only [Matrix.trace,Matrix.diag_apply,Matrix.diagonal_mul]
  symm
  trans (∑ a ∈ (Finset.univ.image ell), ∑ i ∈ Finset.univ.filter (fun i => ell i=a), g i * Q i i)
  · apply Finset.sum_congr rfl
    intro a ha
    exact (Finset.sum_subtype (s:=Finset.univ.filter (fun i : I => ell i=a))
      (p:=fun i => ell i=a) (by simp) (fun i => g i * Q i i)).symm
  · exact Finset.sum_fiberwise_of_maps_to (s:=(Finset.univ : Finset I))
      (t:=Finset.univ.image ell) (g:=ell)
      (fun i _ => Finset.mem_image_of_mem _ (Finset.mem_univ i)) (fun i => g i * Q i i)

end VisibleSpectrum

namespace VisibleSpectrum
open Matrix
variable {I : Type*} [Fintype I] [DecidableEq I]
set_option linter.unusedSectionVars false

theorem spectral_trace_integer_sum {Q : Matrix I I ℝ} {ell : I→ℝ}
    (hp : Q*Q=Q) (hc : Q*diagonal ell=diagonal ell*Q) :
    ∃ d : ℝ→ℕ, (∀ a,d a≤Fintype.card (Group ell a)) ∧
      ∀ g : ℝ→ℝ, (diagonal (g ∘ ell)*Q).trace =
        ∑ a ∈ Finset.univ.image ell, g a*(d a:ℝ) := by
  classical
  choose d hd htrace using fun a => group_integer_trace hp hc a
  refine ⟨d,hd,?_⟩
  intro g
  rw [trace_group_sum]
  apply Finset.sum_congr rfl
  intro a ha
  calc
    _ = ∑ i : Group ell a, g a * Q i.val i.val := by
      apply Finset.sum_congr rfl
      intro i _
      rw [Function.comp_apply,i.property]
    _ = g a * (restrictGroup Q ell a).trace := by
      rw [Matrix.trace,Finset.mul_sum]
      rfl
    _ = _ := by rw [htrace]

end VisibleSpectrum

namespace VisibleSpectrum
open Matrix
variable {I S : Type*} [Fintype I] [Fintype S] [DecidableEq I] [DecidableEq S]
set_option linter.unusedSectionVars false

/-- Same fixed integer multiplicities for every function of the positive
spectral values, with actual finite diagonal expectation. -/
theorem finite_ck_trace_law (F : Matrix S I ℝ) (w : S→ℝ) (ell : I→ℝ)
    (hpos : ∀ i, 0<ell i) (hQ : (1-covariance F w).PosSemidef)
    (hCK : kernel F (diagonal ell)*diagonal w*kernel F (diagonal ell) =
      kernel F (diagonal ell*diagonal ell)) :
    ∃ d : ℝ→ℕ, (∀ a,d a≤Fintype.card (Group ell a)) ∧
      ∀ g : ℝ→ℝ, (∑ i : S,w i*kernel F (diagonal (g ∘ ell)) i i) =
        ∑ a ∈ Finset.univ.image ell,g a*(d a:ℝ) := by
  have hD : (diagonal ell).IsHermitian := by unfold Matrix.IsHermitian; simp
  have hInv : IsUnit (diagonal ell).det := by
    rw [Matrix.det_diagonal]
    exact isUnit_iff_ne_zero.mpr (Finset.prod_ne_zero_iff.mpr (fun i _ => ne_of_gt (hpos i)))
  obtain ⟨hp,hc⟩ := finite_ck_projection F w (diagonal ell) hD hInv hQ hCK
  obtain ⟨d,hd,ht⟩ := spectral_trace_integer_sum hp hc
  refine ⟨d,hd,fun g => ?_⟩
  rw [weighted_trace_identity,ht]

end VisibleSpectrum

#print axioms VisibleSpectrum.covariance_hermitian
#print axioms VisibleSpectrum.psd_sandwich_zero
#print axioms VisibleSpectrum.finite_ck_annihilation
#print axioms VisibleSpectrum.finite_ck_covariance
#print axioms VisibleSpectrum.cov_fixed_range
#print axioms VisibleSpectrum.cov_commute
#print axioms VisibleSpectrum.finite_ck_projection
#print axioms VisibleSpectrum.projection_trace_rank
#print axioms VisibleSpectrum.distinct_blocks_zero
#print axioms VisibleSpectrum.group_idempotent
#print axioms VisibleSpectrum.group_integer_trace
#print axioms VisibleSpectrum.finite_ck_visible_groups
#print axioms VisibleSpectrum.weighted_trace_identity
#print axioms VisibleSpectrum.weighted_trace_diagonal
#print axioms VisibleSpectrum.covariance_nonnegative
#print axioms VisibleSpectrum.trace_group_sum
#print axioms VisibleSpectrum.spectral_trace_integer_sum
#print axioms VisibleSpectrum.finite_ck_trace_law
