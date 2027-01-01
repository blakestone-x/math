import EdgePhases
import Kronecker
noncomputable section
namespace Orthoscheme
set_option maxHeartbeats 1000000 in
theorem edge_real_conjugate {S r : ℝ} {y z : ℂ} {m n : ℕ}
    (hS : 0<S) (hS1 : S<1) (hr : 0<r) (hr1 : r<1)
    (hm : 0<m) (hn : 0<n) (hmn : r=(m:ℝ)/n)
    (hy : y≠0) (hz : z≠0)
    (hyrel : csum y=((2-4*(S-r^2)/(S*(1-r^2)):ℝ):ℂ))
    (hzrel : csum z=((4*(S-r^2)/(1-r^2)-2:ℝ):ℂ))
    (hphase : ∃ k:ℕ,0<k ∧ (y^m*z^n)^k=1) :
    r^2≤S ∧ ‖y‖=1 ∧ ‖z‖=1 := by
  have hden : 0<1-r^2 := by nlinarith
  have hdenS : 0<S*(1-r^2) := mul_pos hS hden
  have hT : (S-r^2)/(S*(1-r^2))≤1 := by
    rw [div_le_one hdenS]
    nlinarith [mul_nonneg (sub_nonneg.mpr hS1.le) (sq_nonneg r)]
  have hU : (S-r^2)/(1-r^2)≤1 := by rw [div_le_one hden]; linarith
  by_cases hSr : r^2≤S
  · have hT0 : 0≤(S-r^2)/(S*(1-r^2)) := div_nonneg (sub_nonneg.mpr hSr) hdenS.le
    have hU0 : 0≤(S-r^2)/(1-r^2) := div_nonneg (sub_nonneg.mpr hSr) hden.le
    refine ⟨hSr,phase_norm_from_real_csum (C:=2-4*((S-r^2)/(S*(1-r^2)))) hy ?_ ?_ ?_,phase_norm_from_real_csum (C:=4*((S-r^2)/(1-r^2))-2) hz ?_ ?_ ?_⟩
    · simpa [mul_div_assoc] using hyrel
    · have H : 4*((S-r^2)/(S*(1-r^2)))≤4:=by linarith
      linarith
    · linarith [mul_nonneg (by norm_num : (0:ℝ)≤4) hT0]
    · simpa [mul_div_assoc] using hzrel
    · linarith [mul_nonneg (by norm_num : (0:ℝ)≤4) hU0]
    · linarith
  · exfalso
    have hT0 : (S-r^2)/(S*(1-r^2))<0 := div_neg_of_neg_of_pos (by linarith) hdenS
    have hU0 : (S-r^2)/(1-r^2)<0 := div_neg_of_neg_of_pos (by linarith) hden
    let T:ℝ := (S-r^2)/(S*(1-r^2))
    let U:ℝ := (S-r^2)/(1-r^2)
    have hT' : csum y=((2-4*T:ℝ):ℂ) := by simpa [T,mul_div_assoc] using hyrel
    have hU' : csum z=((4*U-2:ℝ):ℂ) := by simpa [U,mul_div_assoc] using hzrel
    obtain ⟨u,hu,hlogu,hcoshu⟩ := phase_cosh_from_real_csum hy hT' (by rw [abs_of_pos (by dsimp [T]; linarith)]; dsimp [T]; linarith)
    obtain ⟨v,hv,hlogv,hcoshv⟩ := phase_cosh_from_real_csum hz hU' (by rw [abs_of_neg (by dsimp [U]; linarith)]; dsimp [U]; linarith)
    rw [abs_of_pos (by dsimp [T]; linarith),Real.cosh_two_mul] at hcoshu
    rw [abs_of_neg (by dsimp [U]; linarith),Real.cosh_two_mul] at hcoshv
    have hsu : Real.sinh u^2= -T := by nlinarith [Real.cosh_sq_sub_sinh_sq u]
    have hsv : Real.sinh v^2= -U := by nlinarith [Real.cosh_sq_sub_sinh_sq v]
    have hcosu : Real.cosh u^2=1-T := by nlinarith [Real.cosh_sq_sub_sinh_sq u]
    have hcosv : Real.cosh v^2=1-U := by nlinarith [Real.cosh_sq_sub_sinh_sq v]
    let s:=Real.sqrt S
    have hs : 0<s := Real.sqrt_pos.mpr hS
    have hs2 : s^2=S := Real.sq_sqrt hS.le
    have hs1 : s<1 := by nlinarith
    have hUT : U=S*T := by dsimp [U,T]; field_simp
    have hbalance : Real.sinh v=s*Real.sinh u := by
      apply (sq_eq_sq₀ (Real.sinh_nonneg_iff.mpr hv.le) (mul_nonneg hs.le (Real.sinh_nonneg_iff.mpr hu.le))).mp
      rw [mul_pow,hs2,hsu,hsv,hUT]; ring
    have hratio : r=s*Real.cosh u/Real.cosh v := by
      apply (sq_eq_sq₀ hr.le (by positivity)).mp
      rw [div_pow,mul_pow,hs2,hcosu,hcosv]
      have he : r^2*(1-U)=S*(1-T) := by
        dsimp [U,T]; field_simp; ring
      apply (eq_div_iff (by rw [← hcosv]; positivity)).mpr
      exact he
    have hre := phase_norm_one hphase
    rw [norm_mul,norm_pow,norm_pow] at hre
    have hny : 0<‖y‖ := norm_pos_iff.mpr hy
    have hnz : 0<‖z‖ := norm_pos_iff.mpr hz
    have hl := congrArg Real.log hre
    rw [Real.log_mul (pow_ne_zero _ hny.ne') (pow_ne_zero _ hnz.ne'),Real.log_pow,Real.log_pow,Real.log_one] at hl
    have hln : (n:ℝ)≠0 := by exact_mod_cast hn.ne'
    have hl' : (n:ℝ)*Real.log ‖z‖=-(m:ℝ)*Real.log ‖y‖ := by linarith
    have ha := congrArg abs hl'
    rw [abs_mul,abs_mul,abs_of_nonneg (by positivity : (0:ℝ)≤n),abs_neg,abs_of_nonneg (by positivity : (0:ℝ)≤m),hlogu,hlogv] at ha
    have hvru : v=r*u := by apply (mul_left_inj' hln).mp; rw [hmn]; field_simp; nlinarith
    exact hyperbolic_edge_angle_obstruction hs hs1 hu hv hbalance hratio hvru
end Orthoscheme
#print axioms Orthoscheme.edge_real_conjugate
