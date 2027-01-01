import Mathlib.Analysis.Complex.Trigonometric
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.Convex.Function
open Set Filter
open scoped Topology
namespace Nobili
noncomputable section
theorem harmonic_power_witness (m : ℕ) (hm : 3 ≤ m) :
    ∃ u v : ℂ, 0<(u^m).re ∧ 0<(v^m).re ∧ (((u+v)/2)^m).re<0 := by
  let θ : ℝ := Real.pi/m
  let z : ℂ := Complex.exp (θ*Complex.I)
  have hm0 : (m:ℂ)≠0 := by exact_mod_cast (show m≠0 by omega)
  have hmR : 0<(m:ℝ) := by exact_mod_cast (show 0<m by omega)
  have hθ : 0<θ := div_pos Real.pi_pos hmR
  have hθ2 : θ<Real.pi/2 := by
    dsimp [θ]
    apply div_lt_div_of_pos_left Real.pi_pos (by norm_num)
    exact_mod_cast (show 2<m by omega)
  have hcos : 0<Real.cos θ := Real.cos_pos_of_mem_Ioo ⟨by linarith [Real.pi_pos],hθ2⟩
  have hz : z^m = -1 := by
    unfold z
    rw [←Complex.exp_nat_mul]
    have he : (m:ℂ)*(↑θ*Complex.I)=(Real.pi:ℂ)*Complex.I := by
      push_cast [θ]
      field_simp
    rw [he,Complex.exp_pi_mul_I]
  have hv : (z^2)^m=1 := by rw [←pow_mul,mul_comm,pow_mul,hz]; norm_num
  have hmid : (1+z^2)/2=(Real.cos θ:ℂ)*z := by
    have he : z^2=Complex.exp ((2*θ:ℝ)*Complex.I) := by
      dsimp [z]
      rw [←Complex.exp_nat_mul]; push_cast; ring_nf
    rw [he]
    dsimp [z]
    apply Complex.ext
    · simp [Complex.mul_re,Complex.exp_re,Complex.exp_im,Real.cos_two_mul,Complex.cos_ofReal_re]
      ring
    · simp [Complex.mul_im,Complex.exp_re,Complex.exp_im,Real.sin_two_mul,Complex.cos_ofReal_re]
      ring
  refine ⟨1,z^2,by simp,by simp [hv],?_⟩
  rw [hmid,mul_pow,hz]
  simp only [mul_neg_one,Complex.neg_re,←Complex.ofReal_pow,Complex.ofReal_re]
  exact neg_neg_of_pos (pow_pos hcos _)
theorem strict_superlevel_incompatible_with_harmonic_leading_power (w : ℂ → ℝ) (x : ℂ) (m : ℕ)
    (hm : 2≤m) (A : ℝ) (hA : 0<A)
    (hconv : Convex ℝ {y | w x < w y})
    (hT : ∀ u : ℂ, Tendsto (fun t : ℝ => (w (x+t • u)-w x)/t^m) (𝓝[>] 0)
      (𝓝 (A*(u^m).re))) : False := by
  have hpos : ∀ u : ℂ, 0<(u^m).re → ∀ᶠ t : ℝ in 𝓝[>] (0:ℝ), w x<w (x+t • u) := by
    intro u hu
    have h := (hT u).eventually (Ioi_mem_nhds (mul_pos hA hu))
    filter_upwards [h,self_mem_nhdsWithin] with t ht ht0
    exact sub_pos.mp ((div_pos_iff_of_pos_right (pow_pos ht0 _)).mp ht)
  by_cases he : m=2
  · subst m
    have hp := hpos 1 (by simp)
    have hn := hpos (-1) (by norm_num)
    have hev : ∀ᶠ t : ℝ in 𝓝[>] (0:ℝ), False := by
      filter_upwards [hp,hn] with t ht1 ht2
      have h := hconv (show x+t • (1:ℂ)∈{y|w x<w y} from ht1) (show x+t • (-1:ℂ)∈{y|w x<w y} from ht2)
        (show 0≤(1/2:ℝ) by norm_num) (show 0≤(1/2:ℝ) by norm_num) (by norm_num : (1/2:ℝ)+1/2=1)
      have hh : (1/2:ℝ) • (x+t • (1:ℂ))+(1/2:ℝ) • (x+t • (-1:ℂ))=x := by module
      rw [hh] at h
      exact lt_irrefl _ (show w x<w x from h)
    exact (Filter.Eventually.exists hev).elim (fun _ h => h)
  · obtain ⟨u,v,hu,hv,hmid⟩ := harmonic_power_witness m (by omega)
    have hp := hpos u hu
    have hq := hpos v hv
    have hn := (hT ((u+v)/2)).eventually (Iio_mem_nhds (mul_neg_of_pos_of_neg hA hmid))
    have hev : ∀ᶠ t : ℝ in 𝓝[>] (0:ℝ), False := by
      filter_upwards [hp,hq,hn,self_mem_nhdsWithin] with t htu htv htm ht
      have hh := hconv (show x+t • u∈{y|w x<w y} from htu) (show x+t • v∈{y|w x<w y} from htv)
        (show 0≤(1/2:ℝ) by norm_num) (show 0≤(1/2:ℝ) by norm_num) (by norm_num : (1/2:ℝ)+1/2=1)
      have heq : (1/2:ℝ) • (x+t • u)+(1/2:ℝ) • (x+t • v)=x+t • ((u+v)/2) := by
        rw [show (u+v)/2=(1/2:ℝ) • (u+v) by change (u+v)/2=((↑(1/2:ℝ)):ℂ)*(u+v); push_cast; ring]
        module
      rw [heq] at hh
      exact (not_lt_of_ge (div_nonneg (sub_nonneg.mpr hh.le) (pow_nonneg ht.le m))) htm
    exact (Filter.Eventually.exists hev).elim (fun _ h => h)
theorem local_strict_superlevel_incompatible_with_harmonic_leading_power (D : Set ℂ)
    (hD : IsOpen D) (w : ℂ → ℝ) (x : ℂ) (hx : x∈D)
    (m : ℕ) (hm : 2≤m) (A : ℝ) (hA : 0<A)
    (hconv : Convex ℝ {y | y∈D ∧ w x < w y})
    (hT : ∀ u : ℂ, Tendsto (fun t : ℝ => (w (x+t • u)-w x)/t^m) (𝓝[>] 0)
      (𝓝 (A*(u^m).re))) : False := by
  classical
  let f := fun y : ℂ => if y∈D then w y else w x
  have hfx : f x=w x := if_pos hx
  have he : {y | f x < f y} = {y | y∈D ∧ w x < w y} := by
    ext y
    change f x < f y ↔ y∈D ∧ w x<w y
    rw [hfx]
    change w x < (if y∈D then w y else w x) ↔ _
    by_cases hy : y∈D <;> simp [hy]
  apply strict_superlevel_incompatible_with_harmonic_leading_power f x m hm A hA (he.symm ▸ hconv)
  intro u
  have hcont : Continuous (fun t : ℝ => x+t • u) := by
    simpa only [Complex.real_smul] using continuous_const.add (Complex.continuous_ofReal.mul (continuous_const : Continuous (fun _ : ℝ => u)))
  have hmem : ∀ᶠ t : ℝ in 𝓝[>] (0:ℝ),x+t • u∈D := by
    have h := hcont.continuousAt (x:=0)
    have h' : D∈𝓝 (x+(0:ℝ) • u) := hD.mem_nhds (by simpa using hx)
    exact (h.eventually h').filter_mono nhdsWithin_le_nhds
  refine (hT u).congr' ?_
  filter_upwards [hmem] with t ht
  rw [hfx]
  change (w (x+t • u)-w x)/t^m = ((if x+t • u∈D then w (x+t • u) else w x)-w x)/t^m
  rw [if_pos ht]
end
end Nobili

#print axioms Nobili.harmonic_power_witness
#print axioms Nobili.strict_superlevel_incompatible_with_harmonic_leading_power
#print axioms Nobili.local_strict_superlevel_incompatible_with_harmonic_leading_power
