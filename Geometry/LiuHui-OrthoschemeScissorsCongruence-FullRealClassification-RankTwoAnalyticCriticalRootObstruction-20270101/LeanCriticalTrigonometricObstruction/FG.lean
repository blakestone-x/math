import Rate
noncomputable section
namespace Orthoscheme
open Real Set
def F (j : Bool) (v l : ℝ) := phi j (l*v) / phi j v
def G (j : Bool) (v l : ℝ) := (l * psi j (l*v) * phi j v - phi j (l*v)*psi j v) / (phi j v)^2
def Fd (j : Bool) (v l : ℝ) := v * psi j (l*v) / phi j v
def Gd (j : Bool) (v l : ℝ) := ((psi j (l*v) + l*v*phi j (l*v))*phi j v - v*psi j (l*v)*psi j v) / (phi j v)^2
theorem F_v_deriv (j : Bool) {v : ℝ} (hv : 0 < v) (l : ℝ) :
    HasDerivAt (fun w => F j w l) (G j v l) v := by
  have h := ((phi_deriv j (l*v)).comp v ((hasDerivAt_id v).const_mul l)).div
    (phi_deriv j v) (phi_pos j hv).ne'
  convert h using 1
  simp [G,mul_comm]

theorem F_deriv (j : Bool) {v : ℝ} (_hv : 0 < v) (l : ℝ) :
    HasDerivAt (F j v) (Fd j v l) l := by
  have h := ((phi_deriv j (l*v)).comp l ((hasDerivAt_id l).mul_const v)).div_const (phi j v)
  convert h using 1
  simp [Fd,mul_comm]
theorem G_deriv (j : Bool) (v l : ℝ) :
    HasDerivAt (G j v) (Gd j v l) l := by
  have h₁ := (phi_deriv j (l*v)).comp l ((hasDerivAt_id l).mul_const v)
  have h₂ := (psi_deriv j (l*v)).comp l ((hasDerivAt_id l).mul_const v)
  have h := ((((hasDerivAt_id l).mul h₂).mul_const (phi j v)).sub (h₁.mul_const (psi j v))).div_const ((phi j v)^2)
  convert h using 1
  simp [Gd]
  ring
theorem Fd_pos (j : Bool) {v l : ℝ} (hv : 0 < v) (hl : 0 < l) : 0 < Fd j v l :=
  div_pos (mul_pos hv (psi_pos j (mul_pos hl hv))) (phi_pos j hv)
theorem F_inc (j : Bool) {v : ℝ} (hv : 0 < v) : StrictMonoOn (F j v) (Ici 0) := by
  apply strictMonoOn_of_deriv_pos (convex_Ici _)
  · exact fun x _ => (F_deriv j hv x).continuousAt.continuousWithinAt
  · intro x hx
    rw [(F_deriv j hv x).deriv]
    exact Fd_pos j hv (by simpa using hx)
theorem F_one (j : Bool) {v : ℝ} (hv : 0 < v) : F j v 1 = 1 := by
  simp [F,(phi_pos j hv).ne']
theorem G_one (j : Bool) (v : ℝ) : G j v 1 = 0 := by simp [G,mul_comm]
theorem ratio_identity (j : Bool) {v l : ℝ} (hv : 0 < v) (hl : 0 < l) :
    Gd j v l / Fd j v l = (1 + rate (!j) (l*v)) / v - psi j v / phi j v := by
  have h1 := (phi_pos j hv).ne'
  have h2 := (psi_pos j (mul_pos hl hv)).ne'
  have hs : psi (!j) (l*v) = phi j (l*v) := by cases j <;> rfl
  unfold Gd Fd rate
  rw [hs]
  change _ = (1 + l*v*phi j (l*v)/psi j (l*v))/v - _
  field_simp
theorem ratio_inc (j : Bool) {v : ℝ} (hv : 0 < v) : StrictMonoOn (fun l => Gd j v l / Fd j v l) (Ioi 0) := by
  intro a ha b hb hab
  change Gd j v a / Fd j v a < Gd j v b / Fd j v b
  rw [ratio_identity j hv ha, ratio_identity j hv hb]
  have h := rate_strict (!j) (show a*v ∈ Ioi 0 from mul_pos ha hv)
    (show b*v ∈ Ioi 0 from mul_pos hb hv) (mul_lt_mul_of_pos_right hab hv)
  simpa [add_comm] using sub_lt_sub_right (div_lt_div_of_pos_right (add_lt_add_left h 1) hv) (psi j v / phi j v) 
theorem secant (j : Bool) {v t s : ℝ} (hv : 0 < v) (ht : 0 ≤ t) (ht1 : t < 1) (hs : 1 < s) :
    G j v t / (F j v t - 1) < G j v s / (F j v s - 1) := by
  obtain ⟨a,ha,hea⟩ := exists_ratio_hasDerivAt_eq_ratio_slope (G j v) (Gd j v) ht1
    (fun x _ => (G_deriv j v x).continuousAt.continuousWithinAt)
    (fun x _ => G_deriv j v x) (F j v) (Fd j v)
    (fun x _ => (F_deriv j hv x).continuousAt.continuousWithinAt)
    (fun x _ => F_deriv j hv x)
  obtain ⟨b,hb,heb⟩ := exists_ratio_hasDerivAt_eq_ratio_slope (G j v) (Gd j v) hs
    (fun x _ => (G_deriv j v x).continuousAt.continuousWithinAt)
    (fun x _ => G_deriv j v x) (F j v) (Fd j v)
    (fun x _ => (F_deriv j hv x).continuousAt.continuousWithinAt)
    (fun x _ => F_deriv j hv x)
  rw [G_one,F_one j hv] at hea heb
  have htF : F j v t < 1 := by
    rw [← F_one j hv]; exact F_inc j hv ht (by norm_num) ht1
  have hsF : 1 < F j v s := by
    rw [← F_one j hv]; exact F_inc j hv (by norm_num) (show 0 ≤ s by linarith) hs
  have ha0 : 0 < a := lt_of_le_of_lt ht ha.1
  have hb0 : 0 < b := lt_trans (by norm_num) hb.1
  have he₁ : G j v t / (F j v t - 1) = Gd j v a / Fd j v a := by
    apply (div_eq_div_iff (by linarith : F j v t-1 ≠ 0) (Fd_pos j hv ha0).ne').mpr
    nlinarith
  have he₂ : G j v s / (F j v s - 1) = Gd j v b / Fd j v b := by
    apply (div_eq_div_iff (by linarith : F j v s-1 ≠ 0) (Fd_pos j hv hb0).ne').mpr
    nlinarith
  rw [he₁,he₂]
  exact ratio_inc j hv ha0 hb0 (ha.2.trans hb.1)


end Orthoscheme

#print axioms Orthoscheme.F
#print axioms Orthoscheme.G
#print axioms Orthoscheme.Fd
#print axioms Orthoscheme.Gd
#print axioms Orthoscheme.F_v_deriv
#print axioms Orthoscheme.F_deriv
#print axioms Orthoscheme.G_deriv
#print axioms Orthoscheme.Fd_pos
#print axioms Orthoscheme.F_inc
#print axioms Orthoscheme.F_one
#print axioms Orthoscheme.G_one
#print axioms Orthoscheme.ratio_identity
#print axioms Orthoscheme.ratio_inc
#print axioms Orthoscheme.secant
