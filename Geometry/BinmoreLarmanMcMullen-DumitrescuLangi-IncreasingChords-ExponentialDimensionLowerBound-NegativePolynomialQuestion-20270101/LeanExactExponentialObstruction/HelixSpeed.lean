import HelixCurve

open scoped BigOperators
namespace HelixChord
noncomputable def vRaw (m : ℕ) (t : ℝ) : Coord m → ℝ
  | Sum.inl _ => 1
  | Sum.inr (j,false) => -b j.val*omega j.val*Real.sin (omega j.val*t)
  | Sum.inr (j,true) => b j.val*omega j.val*Real.cos (omega j.val*t)
noncomputable def velocity (m : ℕ) (t : ℝ) : EuclideanSpace ℝ (Coord m) :=
  WithLp.toLp 2 (vRaw m t)
theorem velocity_apply (m : ℕ) (t : ℝ) (i : Coord m) : velocity m t i = vRaw m t i := rfl
theorem gamma_deriv (m : ℕ) (t : ℝ) : HasDerivAt (gamma m) (velocity m t) t := by
  have hg : HasDerivAt (gRaw m) (vRaw m t) t := by
    apply hasDerivAt_pi.mpr
    intro i
    rcases i with u|⟨j,k⟩
    · exact hasDerivAt_id t
    · have hω : HasDerivAt (fun x : ℝ => omega j.val*x) (omega j.val) t := by
        simpa using (hasDerivAt_id t).const_mul (omega j.val)
      cases k
      · have hc := (Real.hasDerivAt_cos (omega j.val*t)).comp t hω
        change HasDerivAt (fun x => b j.val*(Real.cos (omega j.val*x)-1))
          (-b j.val*omega j.val*Real.sin (omega j.val*t)) t
        convert (hc.sub_const 1).const_mul (b j.val) using 1; ring
      · have hs := (Real.hasDerivAt_sin (omega j.val*t)).comp t hω
        change HasDerivAt (fun x => b j.val*Real.sin (omega j.val*x))
          (b j.val*omega j.val*Real.cos (omega j.val*t)) t
        convert hs.const_mul (b j.val) using 1; ring
  exact ((PiLp.continuousLinearEquiv 2 ℝ (fun _ : Coord m => ℝ)).symm.toContinuousLinearMap.hasFDerivAt.comp_hasDerivAt t hg)
theorem velocity_norm_sq (m : ℕ) (t : ℝ) : ‖velocity m t‖^2 = (4:ℝ)^m := by
  rw [EuclideanSpace.real_norm_sq_eq,Fintype.sum_sum_type,Fintype.sum_prod_type]
  simp only [Fintype.sum_unique,Fintype.sum_bool,velocity_apply,vRaw,one_pow]
  rw [← weight_sum m,← Fin.sum_univ_eq_sum_range]
  congr 1
  apply Finset.sum_congr rfl
  intro j _
  have h := Real.sin_sq_add_cos_sq (omega j.val*t)
  have h1 : b j.val ^2*omega j.val^2 = w j.val := by
    rw [b_sq]
    exact div_mul_cancel₀ _ (pow_ne_zero _ (omega_pos j.val).ne')
  calc
    _ = (b j.val^2*omega j.val^2)*(Real.sin (omega j.val*t)^2+Real.cos (omega j.val*t)^2) := by ring
    _ = _ := by rw [h,h1,mul_one]
theorem velocity_norm (m : ℕ) (t : ℝ) : ‖velocity m t‖ = (2:ℝ)^m := by
  have h := velocity_norm_sq m t
  have h2 : ((2:ℝ)^m)^2 = 4^m := by rw [← pow_mul, Nat.mul_comm, pow_mul]; norm_num
  nlinarith [norm_nonneg (velocity m t),pow_nonneg (by norm_num : (0:ℝ) ≤ 2) m]
theorem gamma_speed (m : ℕ) (t : ℝ) : ‖deriv (gamma m) t‖ = (2:ℝ)^m := by
  rw [(gamma_deriv m t).deriv,velocity_norm]
theorem gamma_continuous (m : ℕ) : Continuous (gamma m) :=
  continuous_iff_continuousAt.mpr fun t => (gamma_deriv m t).continuousAt
theorem gamma_embedding (m : ℕ) : Topology.IsEmbedding (gamma m) := by
  have h : Function.LeftInverse (fun v : EuclideanSpace ℝ (Coord m) => v (Sum.inl ())) (gamma m) := fun _ => rfl
  exact h.isEmbedding (PiLp.continuous_apply 2 (fun _ : Coord m => ℝ) (Sum.inl ())) (gamma_continuous m)
theorem gamma_analytic (m : ℕ) (t : ℝ) : AnalyticAt ℝ (gamma m) t := by
  have h : AnalyticAt ℝ (gRaw m) t := by
    apply AnalyticAt.pi
    intro i
    rcases i with u|⟨j,k⟩
    · change AnalyticAt ℝ (fun x : ℝ => x) t; fun_prop
    · cases k
      · change AnalyticAt ℝ (fun x : ℝ => b j.val*(Real.cos (omega j.val*x)-1)) t
        fun_prop
      · change AnalyticAt ℝ (fun x : ℝ => b j.val*Real.sin (omega j.val*x)) t
        fun_prop
  let L := (PiLp.continuousLinearEquiv 2 ℝ (fun _ : Coord m => ℝ)).symm.toContinuousLinearMap
  exact (L.analyticAt (gRaw m t)).comp h
end HelixChord

#print axioms HelixChord.vRaw
#print axioms HelixChord.velocity
#print axioms HelixChord.velocity_apply
#print axioms HelixChord.gamma_deriv
#print axioms HelixChord.velocity_norm_sq
#print axioms HelixChord.velocity_norm
#print axioms HelixChord.gamma_speed
#print axioms HelixChord.gamma_continuous
#print axioms HelixChord.gamma_embedding
#print axioms HelixChord.gamma_analytic
