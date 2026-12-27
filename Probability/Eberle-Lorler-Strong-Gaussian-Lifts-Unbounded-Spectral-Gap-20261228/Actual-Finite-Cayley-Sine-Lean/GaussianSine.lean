import GaussianCayley

namespace GaussianCayley
noncomputable section
open Matrix
open scoped Matrix.Norms.L2Operator
section Sine
variable (n : ℕ)

def theta : ℝ := Real.pi/n
def wave : Fin n→ℝ := fun i=>Real.sin (theta n*i.val)
def projectionVector : Fin n→ℝ := (1+shift n)*ᵥ wave n

theorem theta_pos (hn : 2≤n) : 0<theta n := by
  unfold theta
  positivity

theorem theta_lt_pi (hn : 2≤n) : theta n<Real.pi := by
  unfold theta
  have hn' : (1:ℝ)<n := by exact_mod_cast (by omega : 1<n)
  exact (div_lt_iff₀ (by positivity : (0:ℝ)<n)).mpr (by nlinarith [Real.pi_pos])

theorem theta_mul_n (hn : 2≤n) : theta n*n=Real.pi := by
  unfold theta
  field_simp

theorem shift_mulVec_apply (y : Fin n→ℝ) (i : Fin n) :
    (shift n*ᵥ y) i=if h:i.val+1<n then y ⟨i.val+1,h⟩ else 0 := by
  unfold Matrix.mulVec dotProduct
  by_cases h : i.val+1<n
  · rw [dif_pos h,Finset.sum_eq_single ⟨i.val+1,h⟩]
    · simp [shift]
    · intro j _ hj
      have he : j.val≠i.val+1 := fun x=>hj (Fin.ext x)
      simp [shift,he]
    · simp
  · rw [dif_neg h]
    apply Finset.sum_eq_zero
    intro j _
    have he : j.val≠i.val+1 := by have := j.isLt; omega
    simp [shift,he]

theorem shift_wave (hn : 2≤n) (i : Fin n) :
    (shift n*ᵥ wave n) i=Real.sin (theta n*(i.val+1:ℕ)) := by
  rw [shift_mulVec_apply]
  split_ifs with h
  · rfl
  · have he : i.val+1=n := by have := i.isLt; omega
    rw [he,theta_mul_n n hn,Real.sin_pi]

theorem wave_difference (hn : 2≤n) (i : Fin n) :
    ((1-shift n)*ᵥ wave n) i =
      -2*Real.sin (theta n/2)*Real.cos (theta n*(i.val+1/2:ℝ)) := by
  rw [Matrix.sub_mulVec,Matrix.one_mulVec]
  change wave n i-(shift n*ᵥ wave n) i=_
  rw [shift_wave n hn]
  let x := theta n*(i.val+1/2:ℝ)
  let y := theta n/2
  have h1 : theta n*(i.val:ℝ)=x-y := by dsimp [x,y]; ring
  have h2 : theta n*((i.val+1:ℕ):ℝ)=x+y := by dsimp [x,y]; push_cast; ring
  change Real.sin (theta n*i.val)-Real.sin (theta n*(i.val+1:ℕ))=_
  rw [h1,h2,Real.sin_sub,Real.sin_add]
  change _ = -2*Real.sin y*Real.cos x
  ring

theorem wave_sum (hn : 2≤n) (i : Fin n) :
    (projectionVector n) i =
      2*Real.cos (theta n/2)*Real.sin (theta n*(i.val+1/2:ℝ)) := by
  rw [projectionVector,Matrix.add_mulVec,Matrix.one_mulVec]
  change wave n i+(shift n*ᵥ wave n) i=_
  rw [shift_wave n hn]
  let x := theta n*(i.val+1/2:ℝ)
  let y := theta n/2
  have h1 : theta n*(i.val:ℝ)=x-y := by dsimp [x,y]; ring
  have h2 : theta n*((i.val+1:ℕ):ℝ)=x+y := by dsimp [x,y]; push_cast; ring
  change Real.sin (theta n*i.val)+Real.sin (theta n*(i.val+1:ℕ))=_
  rw [h1,h2,Real.sin_sub,Real.sin_add]
  change _ = 2*Real.cos y*Real.sin x
  ring

theorem cosine_sum_zero (hn : 2≤n) :
    ∑ i ∈ Finset.range n,Real.cos (2*(theta n*(i+1/2:ℝ)))=0 := by
  let f : ℕ→ℝ := fun j=>Real.sin (2*theta n*j)
  have hpoint (j:ℕ) : f (j+1)-f j=
      (2*Real.sin (theta n))*Real.cos (2*(theta n*(j+1/2:ℝ))) := by
    dsimp [f]
    let x := 2*(theta n*(j+1/2:ℝ))
    let y := theta n
    have h1 : 2*theta n*((j+1:ℕ):ℝ)=x+y := by dsimp [x,y]; push_cast; ring
    have h2 : 2*theta n*(j:ℝ)=x-y := by dsimp [x,y]; ring
    rw [h1,h2,Real.sin_add,Real.sin_sub]
    change _ = (2*Real.sin y)*Real.cos x
    ring
  have h := Finset.sum_range_sub f n
  simp_rw [hpoint,←Finset.mul_sum] at h
  have hz : f n-f 0=0 := by
    dsimp [f]
    rw [show 2*theta n*n=2*Real.pi by rw [mul_assoc,theta_mul_n n hn],Real.sin_two_mul,Real.sin_pi]
    simp
  rw [hz] at h
  have hp := Real.sin_pos_of_pos_of_lt_pi (theta_pos n hn) (theta_lt_pi n hn)
  rcases mul_eq_zero.mp h with h0|h0
  · nlinarith
  · exact h0

theorem midpoint_sums (hn : 2≤n) :
    (∑ i : Fin n,Real.cos (theta n*(i.val+1/2:ℝ))^2)=(n:ℝ)/2 ∧
    (∑ i : Fin n,Real.sin (theta n*(i.val+1/2:ℝ))^2)=(n:ℝ)/2 := by
  have hc := cosine_sum_zero n hn
  have h1 : ∑ i : Fin n, Real.cos (2*(theta n*(i.val+1/2:ℝ)))=0 := by
    exact (Fin.sum_univ_eq_sum_range (fun i:ℕ=>Real.cos (2*(theta n*(i+1/2:ℝ)))) n).trans hc
  simp_rw [Real.cos_two_mul,Finset.sum_sub_distrib,←Finset.mul_sum,Finset.sum_const,
    Finset.card_univ,Fintype.card_fin,nsmul_eq_mul,mul_one] at h1
  have h2 : ∑ i : Fin n, (Real.cos (theta n*(i.val+1/2:ℝ))^2+
    Real.sin (theta n*(i.val+1/2:ℝ))^2)=(n:ℝ) := by
    simp_rw [Real.cos_sq_add_sin_sq,Finset.sum_const,Finset.card_univ,Fintype.card_fin,nsmul_eq_mul,mul_one]
  rw [Finset.sum_add_distrib] at h2
  constructor <;> linarith

theorem projection_drift (_hn : 2≤n) :
    cayleyDrift n *ᵥ projectionVector n=(1-shift n)*ᵥ wave n := by
  rw [projectionVector,Matrix.mulVec_mulVec,cayley_times_plus]

theorem projection_kernel (_hn : 2≤n) :
    (cayleyDrift n+(cayleyDrift n)ᵀ)*ᵥ projectionVector n=0 := by
  have he := cayley_noise_congruence n
  have hh := congrArg (fun A=>A *ᵥ wave n) he
  change ((1+shift n)ᵀ*(cayleyDrift n+(cayleyDrift n)ᵀ)*(1+shift n)) *ᵥ wave n = ((2:ℝ) • (1-(shift n)ᵀ*shift n)) *ᵥ wave n at hh
  rw [←Matrix.mulVec_mulVec,←Matrix.mulVec_mulVec] at hh
  change (1+shift n)ᵀ *ᵥ ((cayleyDrift n+(cayleyDrift n)ᵀ)*ᵥ projectionVector n)=_ at hh
  have hz : ((2:ℝ) • (1-(shift n)ᵀ*shift n))*ᵥ wave n=0 := by
    rw [shift_defect_rank_one,Matrix.smul_mulVec,Matrix.vecMulVec_mulVec]
    have hd : firstVector n ⬝ᵥ wave n=0 := by
      unfold dotProduct
      apply Finset.sum_eq_zero
      intro i _
      by_cases hi : i.val=0
      · simp [firstVector,wave,hi]
      · simp [firstVector,hi]
    rw [hd]
    ext i
    change (2:ℝ)*(firstVector n i*0)=0
    ring
  rw [hz] at hh
  have ht : (plusInverse n)ᵀ*(1+shift n)ᵀ=1 := by
    rw [←Matrix.transpose_mul,plusInverse_right,Matrix.transpose_one]
  have h := congrArg (fun z=>(plusInverse n)ᵀ *ᵥ z) hh
  change (plusInverse n)ᵀ *ᵥ ((1+shift n)ᵀ *ᵥ ((cayleyDrift n+(cayleyDrift n)ᵀ)*ᵥ projectionVector n))=(plusInverse n)ᵀ *ᵥ 0 at h
  rw [Matrix.mulVec_mulVec,ht,Matrix.one_mulVec,Matrix.mulVec_zero] at h
  exact h

def euclid (v : Fin n→ℝ) : EuclideanSpace ℝ (Fin n) := (EuclideanSpace.equiv (Fin n) ℝ).symm v

theorem projection_norm_sq (hn : 2≤n) :
    ‖euclid n (projectionVector n)‖^2 =
      4*(Real.cos (theta n/2))^2*((n:ℝ)/2) := by
  rw [EuclideanSpace.norm_sq_eq]
  have h (i : Fin n) : ‖(euclid n (projectionVector n)).ofLp i‖^2 =
      4*(Real.cos (theta n/2))^2*Real.sin (theta n*(i.val+1/2:ℝ))^2 := by
    change ‖projectionVector n i‖^2=_
    rw [Real.norm_eq_abs,sq_abs,wave_sum n hn]
    ring
  simp_rw [h,←Finset.mul_sum,(midpoint_sums n hn).2]

theorem projection_drift_norm_sq (hn : 2≤n) :
    ‖euclid n (cayleyDrift n *ᵥ projectionVector n)‖^2 =
      4*(Real.sin (theta n/2))^2*((n:ℝ)/2) := by
  rw [projection_drift n hn,EuclideanSpace.norm_sq_eq]
  have h (i : Fin n) : ‖(euclid n ((1-shift n)*ᵥ wave n)).ofLp i‖^2 =
      4*(Real.sin (theta n/2))^2*Real.cos (theta n*(i.val+1/2:ℝ))^2 := by
    change ‖((1-shift n)*ᵥ wave n) i‖^2=_
    rw [Real.norm_eq_abs,sq_abs,wave_difference n hn]
    ring
  simp_rw [h,←Finset.mul_sum,(midpoint_sums n hn).1]

theorem projection_exact_ratio (hn : 2≤n) :
    ‖euclid n (cayleyDrift n *ᵥ projectionVector n)‖ =
      Real.tan (theta n/2)*‖euclid n (projectionVector n)‖ := by
  have hs : 0<Real.sin (theta n/2) :=
    Real.sin_pos_of_pos_of_lt_pi (by linarith [theta_pos n hn]) (by linarith [theta_lt_pi n hn,Real.pi_pos])
  have hc : 0<Real.cos (theta n/2) :=
    Real.cos_pos_of_mem_Ioo ⟨by linarith [theta_pos n hn,Real.pi_pos],by linarith [theta_lt_pi n hn]⟩
  have h1 := projection_norm_sq n hn
  have h2 := projection_drift_norm_sq n hn
  have he : (‖euclid n (cayleyDrift n *ᵥ projectionVector n)‖*Real.cos (theta n/2))^2 =
      (Real.sin (theta n/2)*‖euclid n (projectionVector n)‖)^2 := by
    rw [mul_pow,mul_pow,h1,h2]
    ring
  have he' : ‖euclid n (cayleyDrift n *ᵥ projectionVector n)‖*Real.cos (theta n/2)=
      Real.sin (theta n/2)*‖euclid n (projectionVector n)‖ := by
    nlinarith [mul_nonneg (norm_nonneg (euclid n (cayleyDrift n *ᵥ projectionVector n))) hc.le,
      mul_nonneg hs.le (norm_nonneg (euclid n (projectionVector n)))]
  rw [Real.tan_eq_sin_div_cos,div_mul_eq_mul_div]
  exact (eq_div_iff hc.ne').mpr he'

theorem projection_nonzero (hn : 2≤n) : projectionVector n≠0 := by
  intro h
  have hp := projection_norm_sq n hn
  rw [h] at hp
  have hz : euclid n (0 : Fin n→ℝ)=0 := rfl
  rw [hz,norm_zero,zero_pow (by decide)] at hp
  have hc : 0<Real.cos (theta n/2) :=
    Real.cos_pos_of_mem_Ioo ⟨by linarith [theta_pos n hn,Real.pi_pos],by linarith [theta_lt_pi n hn]⟩
  have hn' : 0<(n:ℝ) := by positivity
  have hpos : 0<4*(Real.cos (theta n/2))^2*((n:ℝ)/2) := by positivity
  linarith

theorem euclid_smul (a : ℝ) (v : Fin n→ℝ) : euclid n (a • v)=a • euclid n v := rfl

def normalizedProjection : Fin n→ℝ := (‖euclid n (projectionVector n)‖)⁻¹ • projectionVector n

theorem normalized_projection_norm (hn : 2≤n) : ‖euclid n (normalizedProjection n)‖=1 := by
  have hne : euclid n (projectionVector n)≠0 := by
    intro h
    have hh := congrArg (EuclideanSpace.equiv (Fin n) ℝ) h
    exact projection_nonzero n hn hh
  have hp : 0<‖euclid n (projectionVector n)‖ := norm_pos_iff.mpr hne
  rw [normalizedProjection,euclid_smul,norm_smul,Real.norm_eq_abs,abs_of_pos (inv_pos.mpr hp)]
  exact inv_mul_cancel₀ hp.ne'

theorem normalized_projection_kernel (hn : 2≤n) :
    (cayleyDrift n+(cayleyDrift n)ᵀ)*ᵥ normalizedProjection n=0 := by
  rw [normalizedProjection,Matrix.mulVec_smul,projection_kernel n hn,smul_zero]

theorem normalized_projection_drift (hn : 2≤n) :
    ‖euclid n (cayleyDrift n*ᵥ normalizedProjection n)‖=Real.tan (theta n/2) := by
  have hne : euclid n (projectionVector n)≠0 := by
    intro h
    have hh := congrArg (EuclideanSpace.equiv (Fin n) ℝ) h
    exact projection_nonzero n hn hh
  have hp : 0<‖euclid n (projectionVector n)‖ := norm_pos_iff.mpr hne
  rw [normalizedProjection,Matrix.mulVec_smul,euclid_smul,norm_smul,Real.norm_eq_abs,
    abs_of_pos (inv_pos.mpr hp),projection_exact_ratio n hn]
  field_simp

theorem cot_tan (hn : 2≤n) : Real.cot (theta n/2)*Real.tan (theta n/2)=1 := by
  have hs : 0<Real.sin (theta n/2) :=
    Real.sin_pos_of_pos_of_lt_pi (by linarith [theta_pos n hn]) (by linarith [theta_lt_pi n hn,Real.pi_pos])
  have hc : 0<Real.cos (theta n/2) :=
    Real.cos_pos_of_mem_Ioo ⟨by linarith [theta_pos n hn,Real.pi_pos],by linarith [theta_lt_pi n hn]⟩
  rw [Real.cot_eq_cos_div_sin,Real.tan_eq_sin_div_cos]
  field_simp

def scaledDrift : Matrix (Fin n) (Fin n) ℝ := Real.cot (theta n/2) • cayleyDrift n

theorem scaled_projection_drift (hn : 2≤n) :
    ‖euclid n (scaledDrift n*ᵥ normalizedProjection n)‖=1 := by
  have hcot : 0<Real.cot (theta n/2) := by
    rw [Real.cot_eq_cos_div_sin]
    exact div_pos
      (Real.cos_pos_of_mem_Ioo ⟨by linarith [theta_pos n hn,Real.pi_pos],by linarith [theta_lt_pi n hn]⟩)
      (Real.sin_pos_of_pos_of_lt_pi (by linarith [theta_pos n hn]) (by linarith [theta_lt_pi n hn,Real.pi_pos]))
  rw [scaledDrift,Matrix.smul_mulVec,euclid_smul,norm_smul,Real.norm_eq_abs,abs_of_pos hcot,
    normalized_projection_drift n hn,cot_tan n hn]

theorem scaled_projection_kernel (hn : 2≤n) :
    (scaledDrift n+(scaledDrift n)ᵀ)*ᵥ normalizedProjection n=0 := by
  unfold scaledDrift
  rw [Matrix.transpose_smul,←smul_add,Matrix.smul_mulVec,normalized_projection_kernel n hn,smul_zero]

theorem scaled_charpoly :
    (scaledDrift n).charpoly=(Polynomial.X-Polynomial.C (Real.cot (theta n/2)))^n := by
  rw [Matrix.charpoly_of_upperTriangular]
  · simp [scaledDrift,cayley_diag]
  · intro i j h
    simp [scaledDrift,cayley_upper n i j h]

end Sine
end
end GaussianCayley

#print axioms GaussianCayley.theta_pos
#print axioms GaussianCayley.theta_lt_pi
#print axioms GaussianCayley.theta_mul_n
#print axioms GaussianCayley.shift_mulVec_apply
#print axioms GaussianCayley.shift_wave
#print axioms GaussianCayley.wave_difference
#print axioms GaussianCayley.wave_sum
#print axioms GaussianCayley.cosine_sum_zero
#print axioms GaussianCayley.midpoint_sums
#print axioms GaussianCayley.projection_drift
#print axioms GaussianCayley.projection_kernel
#print axioms GaussianCayley.projection_norm_sq
#print axioms GaussianCayley.projection_drift_norm_sq
#print axioms GaussianCayley.projection_exact_ratio
#print axioms GaussianCayley.projection_nonzero
#print axioms GaussianCayley.euclid_smul
#print axioms GaussianCayley.normalized_projection_norm
#print axioms GaussianCayley.normalized_projection_kernel
#print axioms GaussianCayley.normalized_projection_drift
#print axioms GaussianCayley.cot_tan
#print axioms GaussianCayley.scaled_projection_drift
#print axioms GaussianCayley.scaled_projection_kernel
#print axioms GaussianCayley.scaled_charpoly
