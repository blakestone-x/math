import BPS.Groups
import Mathlib.Topology.Order.IntermediateValue
open Set
namespace BPS
def Hq (t u : ℝ) := 1+3*t*(u-1)
noncomputable def R (t u : ℝ) := Hq t u/u^3

theorem Hq_pos {t u : ℝ} (ht : 0≤t) (hu : 1≤u) : 0<Hq t u := by unfold Hq; nlinarith [mul_nonneg ht (sub_nonneg.mpr hu)]
theorem R_pos {t u : ℝ} (ht : 0≤t) (hu : 1≤u) : 0<R t u := div_pos (Hq_pos ht hu) (by positivity)

theorem R_antitone {t x y : ℝ} (ht : 0≤t) (ht1 : t≤1) (hx : 1≤x) (hxy : x≤y) :
    R t y≤R t x := by
  have hy : 1≤y := hx.trans hxy
  have hxp : 0<x := by linarith
  have hyp : 0<y := by linarith
  unfold R
  apply (div_le_div_iff₀ (by positivity : 0<y^3) (by positivity : 0<x^3)).2
  have hH : t*x≤Hq t x := by
    unfold Hq
    nlinarith [mul_nonneg ht (sub_nonneg.mpr hx)]
  have hpow : 3*x^2*(y-x)≤y^3-x^3 := by
    nlinarith [mul_nonneg (sq_nonneg (y-x)) (show 0≤y+2*x by linarith)]
  have h1 := mul_le_mul_of_nonneg_left hpow (Hq_pos ht hx).le
  have h2 := mul_le_mul_of_nonneg_right hH (show 0≤3*x^2*(y-x) by exact mul_nonneg (by positivity) (sub_nonneg.mpr hxy))
  unfold Hq at *
  nlinarith [h1,h2]

theorem R_one (t : ℝ) : R t 1=1 := by norm_num [R,Hq]
theorem R_le_one {t u : ℝ} (ht : 0≤t) (ht1 : t≤1) (hu : 1≤u) : R t u≤1 := by
  rw [←R_one t]; exact R_antitone ht ht1 (le_refl _) hu

noncomputable def scalarResidual (t : ℝ) (m : ℕ) (u : ℝ) := u^2-2*t*(R t u)^m

theorem residual_strict {t : ℝ} (ht : 0<t) (ht1 : t≤1) (m : ℕ) :
    StrictMonoOn (scalarResidual t m) (Ici 1) := by
  intro x hx y hy hxy
  change 1≤x at hx
  change 1≤y at hy
  have h1 : x^2<y^2 := by nlinarith [mul_pos (sub_pos.mpr hxy) (show 0<y+x by linarith [hx,hy])]
  have h2 := R_antitone ht.le ht1 hx hxy.le
  have h3 : (R t y)^m≤(R t x)^m := pow_le_pow_left₀ (R_pos ht.le hy).le h2 _
  have h4 := mul_le_mul_of_nonneg_left h3 (show 0≤2*t by linarith)
  unfold scalarResidual
  linarith

theorem scalar_exists_unique {t : ℝ} (ht : 1/2<t) (ht1 : t<1) (m : ℕ) :
    ∃! u : ℝ,1<u ∧ u^2=2*t*(R t u)^m := by
  have ht0 : 0<t := by linarith
  have hc : ContinuousOn (scalarResidual t m) (Icc 1 2) := by
    unfold scalarResidual R Hq
    fun_prop (disch := intro x hx; have H := hx.1; positivity)
  have h1 : scalarResidual t m 1<0 := by simp [scalarResidual,R_one]; linarith
  have h2 : 0<scalarResidual t m 2 := by
    have H : (R t 2)^m≤1 := by simpa using pow_le_pow_left₀ (R_pos ht0.le (by norm_num : (1:ℝ)≤2)).le (R_le_one ht0.le ht1.le (by norm_num : (1:ℝ)≤2)) m
    have H2 := mul_le_mul_of_nonneg_left H (show 0≤2*t by linarith)
    norm_num [scalarResidual]
    linarith
  obtain ⟨u,hu,he⟩ := intermediate_value_Icc (by norm_num : (1:ℝ)≤2) hc ⟨h1.le,h2.le⟩
  have hu1 : 1<u := by
    by_contra! h
    have h' := le_antisymm h hu.1
    subst u; linarith
  refine ⟨u,⟨hu1,?_⟩,?_⟩
  · unfold scalarResidual at he; linarith
  · intro v hv
    have hV : scalarResidual t m v=0 := by unfold scalarResidual; linarith [hv.2]
    exact (residual_strict ht0 ht1.le m).injOn (show v∈Ici 1 from hv.1.le) (show u∈Ici 1 from hu1.le) (hV.trans he.symm)

theorem scalar_root_lt_two {t : ℝ} (ht : 1/2<t) (ht1 : t<1) (m : ℕ) (u : ℝ)
    (hu : 1<u) (he : u^2=2*t*(R t u)^m) : u<2 := by
  have ht0 : 0<t := by linarith
  have H : (R t u)^m≤1 := by simpa using pow_le_pow_left₀ (R_pos ht0.le hu.le).le (R_le_one ht0.le ht1.le hu.le) m
  have H2 := mul_le_mul_of_nonneg_left H (show 0≤2*t by linarith)
  nlinarith
end BPS

#print axioms BPS.Hq_pos
#print axioms BPS.R_pos
#print axioms BPS.R_antitone
#print axioms BPS.R_one
#print axioms BPS.R_le_one
#print axioms BPS.residual_strict
#print axioms BPS.scalar_exists_unique
#print axioms BPS.scalar_root_lt_two
