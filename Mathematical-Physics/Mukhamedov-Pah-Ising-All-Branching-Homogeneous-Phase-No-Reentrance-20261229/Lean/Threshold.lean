import Coefficients
import Mathlib.Analysis.Convex.Deriv
import Mathlib.Analysis.Convex.Slope
namespace Ising
open Real Set
noncomputable def logRatio (K r:ℝ):ℝ:=log (K+r)-log (K-r)
noncomputable def tau (K r:ℝ):ℝ:=logRatio K r/(2*r)

theorem logRatio_deriv (K r:ℝ) (hK:0<K) (hr:0≤r) (hR:r<K):
    HasDerivAt (logRatio K) (2*K/(K^2-r^2)) r := by
  have h1:K+r≠0:=by linarith
  have h2:K-r≠0:=by linarith
  have hA:HasDerivAt (fun x:ℝ=>K+x) 1 r := by simpa using (hasDerivAt_const r K).add (hasDerivAt_id r)
  have hB:HasDerivAt (fun x:ℝ=>K-x) (-1) r := by simpa using (hasDerivAt_const r K).sub (hasDerivAt_id r)
  have hh:HasDerivAt (logRatio K) ((K+r)⁻¹*1-(K-r)⁻¹*(-1)) r :=
    ((Real.hasDerivAt_log h1).comp r hA).sub ((Real.hasDerivAt_log h2).comp r hB)
  convert hh using 1
  have hne:K^2-r^2≠0:=by nlinarith [mul_pos (show 0<K+r by linarith) (show 0<K-r by linarith)]
  field_simp
  ring

theorem logRatio_convex (K:ℝ) (hK:0<K):StrictConvexOn ℝ (Ico 0 K) (logRatio K) := by
  apply StrictMonoOn.strictConvexOn_of_deriv (convex_Ico _ _)
  · intro r hr
    exact (logRatio_deriv K r hK hr.1 hr.2).continuousAt.continuousWithinAt
  · rw [interior_Ico]
    intro a ha b hb hab
    rw [(logRatio_deriv K a hK ha.1.le ha.2).deriv,(logRatio_deriv K b hK hb.1.le hb.2).deriv]
    have hA:0<K^2-a^2:=by nlinarith [mul_pos (show 0<K+a by linarith [ha.1]) (show 0<K-a by linarith [ha.2])]
    have hB:0<K^2-b^2:=by nlinarith [mul_pos (show 0<K+b by linarith [hb.1]) (show 0<K-b by linarith [hb.2])]
    apply (div_lt_div_iff₀ hA hB).2
    have hh:b^2>a^2:=by nlinarith [mul_pos (sub_pos.mpr hab) (show 0<b+a by linarith [ha.1,hb.1])]
    exact mul_lt_mul_of_pos_left (by linarith) (by positivity)

theorem tau_strict (K:ℝ) (hK:0<K):StrictMonoOn (tau K) (Ioo 0 K) := by
  intro r hr s hs hrs
  have h: (logRatio K r-logRatio K 0)/(r-0)<(logRatio K s-logRatio K 0)/(s-0) :=
    (logRatio_convex K hK).secant_strict_mono ⟨le_rfl,hK⟩ ⟨hr.1.le,hr.2⟩ ⟨hs.1.le,hs.2⟩ hr.1.ne' hs.1.ne' hrs
  have hz:logRatio K 0=0:=by simp [logRatio]
  rw [hz,sub_zero,sub_zero,sub_zero,sub_zero] at h
  unfold tau
  calc
    logRatio K r/(2*r)=(logRatio K r/r)/2:=by ring
    _<(logRatio K s/s)/2:=by linarith
    _=logRatio K s/(2*s):=by ring

theorem ratio_sign_threshold (K r c:ℝ) (hK:0<K) (hr:0<r) (hR:r<K) (hc:0<c):
    ((K+r)/(K-r))*c^(-2*r)<1 ↔ tau K r < log c := by
  have hA:0<K+r:=by linarith
  have hB:0<K-r:=by linarith
  have hp:0<((K+r)/(K-r))*c^(-2*r):=by positivity
  rw [←Real.log_lt_log_iff hp zero_lt_one,Real.log_one,Real.log_mul (div_ne_zero hA.ne' hB.ne') (Real.rpow_pos_of_pos hc _).ne',
      Real.log_div hA.ne' hB.ne',Real.log_rpow hc]
  change logRatio K r+(-2*r)*log c<0 ↔ _
  unfold tau
  rw [div_lt_iff₀ (by positivity : 0<2*r)]
  constructor <;> intro h <;> nlinarith

theorem coefficient_positive_iff (k t:ℕ) (a b:ℝ) (ha:0<a) (hb:0<b)
    (ht:0<t) (hk:t≤k) (hr:0<M k t-1):
    0<weight k a b t-weight k a b (k+1-t) ↔ tau (k+1) (M k t-1)<log (a*b) := by
  have hp:=weight_pos k t a b ha hb hk
  rw [sub_pos,←div_lt_one₀ hp,paired_weight_ratio k t a b ha hb ht hk]
  have hR:M k t-1<(k:ℝ)+1:=by
    have hk':(t:ℝ)≤k:=by exact_mod_cast hk
    unfold M
    linarith
  have he:(t:ℝ)/((k:ℝ)-t+1)=((k:ℝ)+1+(M k t-1))/((k:ℝ)+1-(M k t-1)):=by
    have hn : (k:ℝ)-t+1≠0:=by exact_mod_cast (show 0<k-t+1 by omega).ne'
    apply (div_eq_div_iff hn (sub_ne_zero.mpr (ne_of_gt hR))).2
    unfold M
    ring
  rw [he]
  exact ratio_sign_threshold _ _ _ (by positivity) hr hR (mul_pos ha hb)

theorem coefficient_single_crossing (k t u:ℕ) (a b:ℝ) (ha:0<a) (hb:0<b)
    (ht:0<t) (htu:t<u) (hk:u≤k) (hr:0<M k t-1)
    (hu:0<weight k a b u-weight k a b (k+1-u)):
    0<weight k a b t-weight k a b (k+1-t) := by
  have hru:M k t-1<M k u-1:=by
    have htu':(t:ℝ)<u:=by exact_mod_cast htu
    unfold M
    linarith
  have hRu:M k u-1<(k:ℝ)+1:=by
    have hk':(u:ℝ)≤k:=by exact_mod_cast hk
    unfold M
    linarith
  have htau:tau (k+1) (M k t-1)<tau (k+1) (M k u-1):=
    tau_strict _ (by positivity) ⟨hr,hru.trans hRu⟩ ⟨hr.trans hru,hRu⟩ hru
  exact (coefficient_positive_iff k t a b ha hb ht (htu.le.trans hk) hr).2
    (htau.trans ((coefficient_positive_iff k u a b ha hb (ht.trans htu) hk (hr.trans hru)).1 hu))

end Ising

#print axioms Ising.logRatio_deriv
#print axioms Ising.logRatio_convex
#print axioms Ising.tau_strict
#print axioms Ising.ratio_sign_threshold
#print axioms Ising.coefficient_positive_iff
#print axioms Ising.coefficient_single_crossing
