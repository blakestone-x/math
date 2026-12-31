import Sylvester.Angular
open Set Real
namespace Sylvester
noncomputable section
def Ratio (x : ℝ) := V x/sin x^2
theorem Ratio_deriv (x : ℝ) (hs : sin x ≠0) : HasDerivAt Ratio ((4*sin x^2*sin x^2-V x*(2*sin x*cos x))/(sin x^2)^2) x := by
  unfold Ratio
  convert (V_deriv x).div ((hasDerivAt_sin x).pow 2) (pow_ne_zero _ hs) using 1
  · simp only [Pi.pow_apply]; ring

theorem Ratio_strict {a b : ℝ} (ha : 0<a) (hab : a<b) (hb : b≤π/2) : Ratio a<Ratio b := by
  have hm : StrictMonoOn Ratio (Icc a b) := by
    apply strictMonoOn_of_deriv_pos (convex_Icc _ _) ?_ ?_
    · intro x hx
      have hs := sin_pos_of_pos_of_lt_pi (show 0<x by linarith [hx.1]) (show x<π by linarith [hx.2,pi_pos])
      exact (Ratio_deriv x hs.ne').continuousAt.continuousWithinAt
    · intro x hx
      rw [interior_Icc] at hx
      have hx0 : 0<x := by linarith [hx.1]
      have hxp : x<π/2 := by linarith [hx.2]
      have hs := sin_pos_of_pos_of_lt_pi hx0 (by linarith [pi_pos])
      rw [(Ratio_deriv x hs.ne').deriv]
      apply div_pos _ (sq_pos_of_pos (sq_pos_of_pos hs))
      have hw := W_pos hx0 hxp.le
      unfold W at hw
      nlinarith [mul_pos hs hw, pow_pos hs 4]
  exact hm ⟨le_rfl,hab.le⟩ ⟨hab.le,le_rfl⟩ hab

theorem V_strict : StrictMonoOn V (Icc 0 (π/2)) := by
  apply strictMonoOn_of_deriv_pos (convex_Icc _ _) V_cont.continuousOn
  intro x hx
  rw [interior_Icc] at hx
  rw [(V_deriv x).deriv]
  exact mul_pos (by norm_num) (sq_pos_of_pos (sin_pos_of_pos_of_lt_pi hx.1 (by linarith [hx.2,pi_pos])))

theorem V_lt_disk_area {a : ℝ} (ha : 0<a) (hap : a<π/2) : V a<π*sin a^2 := by
  have h := Ratio_strict ha hap le_rfl
  have hs := sin_pos_of_pos_of_lt_pi ha (by linarith [pi_pos])
  unfold Ratio at h
  rw [V_pi_half,sin_pi_div_two,one_pow,div_one] at h
  exact (div_lt_iff₀ (sq_pos_of_pos hs)).mp h

theorem endpoint_order {a b : ℝ} (ha : 0<a) (hap : a<π/2) (hb : 0≤b) (hbp : b≤π/2)
    (hA : V b=π*sin a^2) : a<b := by
  by_contra! hn
  have hm := V_strict.monotoneOn ⟨hb,hbp⟩ ⟨ha.le,hap.le⟩ hn
  rw [hA] at hm
  linarith [V_lt_disk_area ha hap]

theorem small_endpoint {a b : ℝ} (ha : 0<a) (hap : a<π/2) (hb : 0≤b) (hbp : b≤π/2)
    (hA : V b=π*sin a^2) (hsmall : sin a^2≤1/2) :
    Psi (V b) a < Psi (V b) b := by
  have hab := endpoint_order ha hap hb hbp hA
  have hs := sin_pos_of_pos_of_lt_pi ha (by linarith [pi_pos])
  have h4 : sin (π/4)^2=1/2 := by rw [sin_pi_div_four]; nlinarith [sq_sqrt (show (0:ℝ)≤2 by norm_num)]
  have ha4 : a≤π/4 := by
    by_contra! hn
    have hsin := sin_lt_sin_of_lt_of_le_pi_div_two (show -(π/2)≤π/4 by linarith [pi_pos]) hap.le hn
    have hsin0 : 0≤sin (π/4) := by rw [sin_pi_div_four]; positivity
    have ht := (sq_lt_sq₀ hsin0 hs.le).mpr hsin
    linarith
  have hrat : Ratio a≤Ratio (π/4) := by
    rcases eq_or_lt_of_le ha4 with he|he
    · rw [he]
    · exact (Ratio_strict ha he (by linarith [pi_pos])).le
  unfold Ratio at hrat
  rw [V_pi_four,h4] at hrat
  have hu := (div_le_iff₀ (sq_pos_of_pos hs)).mp hrat
  have hv : 0<V b := by rw [hA]; positivity
  have hc : V a < (3/7:ℝ)*V b := by
    rw [hA]
    nlinarith [mul_pos (sq_pos_of_pos hs) (show 0<2-(4/7:ℝ)*π by linarith [pi_bound])]
  have hdiff : 0<V b-V a := sub_pos.mpr (V_strict ⟨ha.le,hap.le⟩ ⟨hb,hbp⟩ hab)
  have hp := small_comparison (V b) a b ha hab.le hbp
  unfold Psmall at hp
  nlinarith [mul_pos hdiff (show 0< (9/5:ℝ)*V b-(21/5:ℝ)*V a by linarith)]

theorem large_endpoint {a b : ℝ} (ha : 0<a) (hap : a<π/2) (hb : 0≤b) (hbp : b≤π/2)
    (hA : V b=π*sin a^2) (hlarge : 19/20≤sin a^2) :
    Psi (V b) a < Psi (V b) b := by
  have hab := endpoint_order ha hap hb hbp hA
  have hs := sin_pos_of_pos_of_lt_pi ha (by linarith [pi_pos])
  have hc := cos_pos_of_mem_Ioo ⟨show -(π/2)<a by linarith [pi_pos],hap⟩
  have htrig := sin_sq_add_cos_sq a
  have hcomp := V_pos (show 0<π/2-a by linarith) (show π/2-a≤π/2 by linarith)
  rw [V,sin_pi_div_two_sub,cos_pi_div_two_sub] at hcomp
  have hpi2 : π^2 < (10/3:ℝ)^2 := (sq_lt_sq₀ pi_pos.le (by norm_num)).mpr pi_bound
  have hsq : (5*π*cos a)^2 < (4*sin a)^2 := by
    have hcos : cos a^2 ≤ 1/20 := by linarith
    have hmul := mul_le_mul_of_nonneg_left hcos (sq_nonneg π)
    nlinarith
  have hlin : 5*π*cos a < 4*sin a := by
    by_contra! hn
    have ht := (sq_le_sq₀ (show 0≤4*sin a by positivity) (show 0≤5*π*cos a by positivity)).mpr hn
    linarith
  have hgood : 0<5*V b-V a-4*π := by
    rw [hA,V]
    nlinarith [mul_pos hc (sub_pos.mpr hlin), congrArg (fun y : ℝ => π*y) htrig]
  have hdiff : 0<V b-V a := sub_pos.mpr (V_strict ⟨ha.le,hap.le⟩ ⟨hb,hbp⟩ hab)
  have hp := large_comparison (V b) a b ha hab.le hbp
  unfold Plarge at hp
  nlinarith [mul_pos hdiff hgood]
end
end Sylvester

#print axioms Sylvester.Ratio
#print axioms Sylvester.Ratio_deriv
#print axioms Sylvester.Ratio_strict
#print axioms Sylvester.V_strict
#print axioms Sylvester.V_lt_disk_area
#print axioms Sylvester.endpoint_order
#print axioms Sylvester.small_endpoint
#print axioms Sylvester.large_endpoint
