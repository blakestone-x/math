import Wild.Chord
open Real Complex
namespace Wild
noncomputable section

def K (u v : ℝ) : ℂ := Complex.exp ((↑(v*u):ℂ)*I)*(↑(Real.cos u)-(↑(v*Real.sin u):ℂ)*I)

def X (u v : ℝ) := Real.cos u*Real.cos (v*u)+v*Real.sin u*Real.sin (v*u)
def Y (u v : ℝ) := Real.cos u*Real.sin (v*u)-v*Real.sin u*Real.cos (v*u)

theorem K_re (u v : ℝ) : (K u v).re=X u v := by
  unfold K X
  simp only [Complex.mul_re,Complex.mul_im,Complex.exp_ofReal_mul_I_re,Complex.exp_ofReal_mul_I_im,
    Complex.sub_re,Complex.sub_im,Complex.ofReal_re,Complex.ofReal_im,Complex.I_re,Complex.I_im]
  ring

theorem K_im (u v : ℝ) : (K u v).im=Y u v := by
  unfold K Y
  simp only [Complex.mul_re,Complex.mul_im,Complex.exp_ofReal_mul_I_re,Complex.exp_ofReal_mul_I_im,
    Complex.sub_re,Complex.sub_im,Complex.ofReal_re,Complex.ofReal_im,Complex.I_re,Complex.I_im]
  ring

theorem XY_square (u v : ℝ) : X u v^2+Y u v^2=Real.cos u^2+v^2*Real.sin u^2 := by
  unfold X Y
  linear_combination (Real.cos u^2+v^2*Real.sin u^2)*Real.sin_sq_add_cos_sq (v*u)

theorem X_neg_left (u v : ℝ) : X (-u) v=X u v := by
  unfold X
  rw [mul_neg,Real.cos_neg,Real.cos_neg,Real.sin_neg,Real.sin_neg]; ring

theorem X_neg_right (u v : ℝ) : X u (-v)=X u v := by
  unfold X
  rw [neg_mul,Real.cos_neg,Real.sin_neg]; ring

theorem X_strict_positive {u v : ℝ} (hu : 0<u) (hp : u<π) (hv : 0<v) (h1 : v<1) :
    Real.cos u+v^2*(1-Real.cos u)<X u v := by
  have h := aux_chord_strict hu hp (mul_pos hv hu) (by nlinarith [mul_pos hu (sub_pos.mpr h1)])
  unfold aux at h
  rw [show v*u/u=v by field_simp [hu.ne']] at h
  unfold X
  have he : Real.sin u/u*(v*u)=v*Real.sin u := by field_simp [hu.ne']
  rwa [he] at h

theorem X_positive_weak {u v : ℝ} (hu : 0<u) (hp : u<π) (hv : 0≤v) (h1 : v≤1) :
    Real.cos u+v^2*(1-Real.cos u)≤X u v := by
  rcases eq_or_lt_of_le hv with hzero|hv'
  · simp [←hzero,X]
  rcases eq_or_lt_of_le h1 with hone|h1'
  · rw [hone]; simp [X]; nlinarith [Real.sin_sq_add_cos_sq u]
  · exact (X_strict_positive hu hp hv' h1').le

theorem X_abs (u v : ℝ) : X |u| |v|=X u v := by
  rcases le_or_gt 0 u with hu|hu <;> rcases le_or_gt 0 v with hv|hv
  · rw [abs_of_nonneg hu,abs_of_nonneg hv]
  · rw [abs_of_nonneg hu,abs_of_neg hv,X_neg_right]
  · rw [abs_of_neg hu,abs_of_nonneg hv,X_neg_left]
  · rw [abs_of_neg hu,abs_of_neg hv,X_neg_left,X_neg_right]

theorem X_strict {u v : ℝ} (hu : 0 < |u|) (hp : |u| < π) (hv : 0 < |v|) (h1 : |v| < 1) :
    Real.cos u+v^2*(1-Real.cos u)<X u v := by
  have h := X_strict_positive hu hp hv h1
  rwa [Real.cos_abs,sq_abs,X_abs] at h

theorem X_weak {u v : ℝ} (hu : 0 < |u|) (hp : |u| < π) (h1 : |v| ≤ 1) :
    Real.cos u+v^2*(1-Real.cos u)≤X u v := by
  have h := X_positive_weak hu hp (abs_nonneg v) h1
  rwa [Real.cos_abs,sq_abs,X_abs] at h

theorem disk_identity (u v : ℝ) :
    Complex.normSq (K u v-↑((1+Real.cos u)/2))-((1-Real.cos u)/2)^2=
      (1+Real.cos u)*(Real.cos u+v^2*(1-Real.cos u)-X u v) := by
  rw [Complex.normSq_apply]
  simp only [Complex.sub_re,Complex.sub_im,Complex.ofReal_re,Complex.ofReal_im,sub_zero,K_re,K_im]
  linear_combination XY_square u v + v^2*Real.sin_sq_add_cos_sq u

theorem disk_squared_weak {u v : ℝ} (hu : |u| ≤ π) (hv : |v| ≤ 1) :
    Complex.normSq (K u v-↑((1+Real.cos u)/2)) ≤ ((1-Real.cos u)/2)^2 := by
  rw [←sub_nonpos, disk_identity]
  rcases eq_or_lt_of_le hu with he|he
  · have hc : Real.cos u = -1 := by rw [←Real.cos_abs,he,Real.cos_pi]
    rw [hc]; ring_nf; norm_num
  rcases eq_or_lt_of_le (abs_nonneg u) with hz|hz
  · have hzero : u=0 := abs_eq_zero.mp hz.symm
    rw [hzero]; simp [X]
  exact mul_nonpos_of_nonneg_of_nonpos (by linarith [Real.neg_one_le_cos u]) (sub_nonpos.mpr (X_weak hz he hv))

theorem disk_squared_strict {u v : ℝ} (hu : 0 < |u|) (hp : |u| < π) (hv : 0 < |v|) (h1 : |v| < 1) :
    Complex.normSq (K u v-↑((1+Real.cos u)/2)) < ((1-Real.cos u)/2)^2 := by
  rw [←sub_neg,disk_identity]
  have hc : -1<Real.cos u := by
    rw [←Real.cos_abs,←Real.cos_pi]
    exact Real.cos_lt_cos_of_nonneg_of_le_pi (abs_nonneg u) le_rfl hp
  exact mul_neg_of_pos_of_neg (by linarith) (sub_neg.mpr (X_strict hu hp hv h1))

theorem disk_weak {u v : ℝ} (hu : |u| ≤ π) (hv : |v| ≤ 1) :
    ‖K u v-↑((1+Real.cos u)/2)‖ ≤ (1-Real.cos u)/2 := by
  have h := disk_squared_weak hu hv
  rw [Complex.normSq_eq_norm_sq] at h
  exact (sq_le_sq₀ (norm_nonneg _) (by linarith [Real.cos_le_one u])).mp h

theorem disk_strict {u v : ℝ} (hu : 0 < |u|) (hp : |u| < π) (hv : 0 < |v|) (h1 : |v| < 1) :
    ‖K u v-↑((1+Real.cos u)/2)‖ < (1-Real.cos u)/2 := by
  have h := disk_squared_strict hu hp hv h1
  rw [Complex.normSq_eq_norm_sq] at h
  exact (sq_lt_sq₀ (norm_nonneg _) (by linarith [Real.cos_le_one u])).mp h
end
end Wild

#print axioms Wild.K
#print axioms Wild.X
#print axioms Wild.Y
#print axioms Wild.K_re
#print axioms Wild.K_im
#print axioms Wild.XY_square
#print axioms Wild.X_neg_left
#print axioms Wild.X_neg_right
#print axioms Wild.X_strict_positive
#print axioms Wild.X_positive_weak
#print axioms Wild.X_abs
#print axioms Wild.X_strict
#print axioms Wild.X_weak
#print axioms Wild.disk_identity
#print axioms Wild.disk_squared_weak
#print axioms Wild.disk_squared_strict
#print axioms Wild.disk_weak
#print axioms Wild.disk_strict
