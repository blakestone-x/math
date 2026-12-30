import Mathlib.Tactic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
namespace Comb
set_option maxHeartbeats 0
noncomputable def cdist (r s θ : ℝ) : ℝ := Real.sqrt (r^2+s^2-2*r*s*Real.cos θ)
theorem cdist_sq_arg_nonneg {r s : ℝ} (hr : 0 ≤ r) (hs : 0 ≤ s) (θ : ℝ) :
    0 ≤ r^2+s^2-2*r*s*Real.cos θ := by
  have h := mul_nonneg (mul_nonneg hr hs) (sub_nonneg.mpr (Real.cos_le_one θ))
  nlinarith [sq_nonneg (r-s)]
theorem cdist_nonneg (r s θ : ℝ) : 0 ≤ cdist r s θ := Real.sqrt_nonneg _
theorem cdist_sq {r s : ℝ} (hr : 0 ≤ r) (hs : 0 ≤ s) (θ : ℝ) :
    cdist r s θ ^ 2=r^2+s^2-2*r*s*Real.cos θ := Real.sq_sqrt (cdist_sq_arg_nonneg hr hs θ)
theorem cdist_angle_mono {r s α β : ℝ} (hr : 0 ≤ r) (hs : 0 ≤ s)
    (ha : 0 ≤ α) (hb : β ≤ Real.pi) (hab : α ≤ β) :
    cdist r s α ≤ cdist r s β := by
  apply Real.sqrt_le_sqrt
  have h := mul_nonneg (mul_nonneg hr hs) (sub_nonneg.mpr (Real.cos_le_cos_of_nonneg_of_le_pi ha hb hab))
  nlinarith
theorem cdist_angle_strict {r s α β : ℝ} (hr : 0 < r) (hs : 0 < s)
    (ha : 0 ≤ α) (hb : β ≤ Real.pi) (hab : α < β) :
    cdist r s α < cdist r s β := by
  apply Real.sqrt_lt_sqrt (cdist_sq_arg_nonneg hr.le hs.le α)
  have h := mul_pos (mul_pos hr hs) (sub_pos.mpr (Real.cos_lt_cos_of_nonneg_of_le_pi ha hb hab))
  nlinarith
theorem cdist_zero_angle (r s : ℝ) : cdist r s 0=|r-s| := by
  unfold cdist
  rw [Real.cos_zero,show r^2+s^2-2*r*s*1=(r-s)^2 by ring,Real.sqrt_sq_eq_abs]
theorem cdist_pi {r s : ℝ} (hr : 0 ≤ r) (hs : 0 ≤ s) : cdist r s Real.pi=r+s := by
  unfold cdist
  rw [Real.cos_pi,show r^2+s^2-2*r*s*(-1)=(r+s)^2 by ring,Real.sqrt_sq (add_nonneg hr hs)]
theorem cdist_radius_zero (s θ : ℝ) (hs : 0 ≤ s) : cdist 0 s θ=s := by
  unfold cdist
  simp [Real.sqrt_sq hs]
theorem cdist_symm (r s θ : ℝ) : cdist r s θ=cdist s r θ := by unfold cdist; congr 1; ring
theorem cdist_radius_bound {r s θ : ℝ} (hr : 0 ≤ r) (hs : 0 ≤ s)
    (ht : 0 ≤ θ) (ht' : θ ≤ Real.pi) : |r-s| ≤ cdist r s θ := by
  rw [←cdist_zero_angle]
  exact cdist_angle_mono hr hs le_rfl ht' ht
noncomputable def norm2 (x y : ℝ) : ℝ := Real.sqrt (x^2+y^2)
theorem norm2_sq (x y : ℝ) : norm2 x y^2=x^2+y^2 := Real.sq_sqrt (by positivity)
theorem norm2_nonneg (x y : ℝ) : 0 ≤ norm2 x y := Real.sqrt_nonneg _
theorem cauchy2 (x y u v : ℝ) : x*u+y*v ≤ norm2 x y*norm2 u v := by
  let a := norm2 x y
  let b := norm2 u v
  have ha : 0 ≤ a := norm2_nonneg _ _
  have hb : 0 ≤ b := norm2_nonneg _ _
  have ha2 : a^2=x^2+y^2 := norm2_sq _ _
  have hb2 : b^2=u^2+v^2 := norm2_sq _ _
  have hab : (a*b)^2=(x^2+y^2)*(u^2+v^2) := by rw [mul_pow,ha2,hb2]
  have hs : (x*u+y*v)^2 ≤ (x^2+y^2)*(u^2+v^2) := by nlinarith [sq_nonneg (x*v-y*u)]
  change x*u+y*v ≤ a*b
  by_contra h
  push Not at h
  have hp := mul_pos (sub_pos.mpr h) (show 0 < x*u+y*v+a*b by nlinarith [mul_nonneg ha hb])
  nlinarith
theorem norm2_triangle (x y u v : ℝ) : norm2 (x+u) (y+v) ≤ norm2 x y+norm2 u v := by
  have hc := cauchy2 x y u v
  have h1 := norm2_sq x y
  have h2 := norm2_sq u v
  have h3 := norm2_sq (x+u) (y+v)
  have h4 := norm2_nonneg x y
  have h5 := norm2_nonneg u v
  have h6 := norm2_nonneg (x+u) (y+v)
  by_contra h
  push Not at h
  have hp := mul_pos (sub_pos.mpr h)
    (show 0 < norm2 (x+u) (y+v)+(norm2 x y+norm2 u v) by linarith)
  nlinarith
noncomputable def polar (r θ : ℝ) : ℝ×ℝ := (r*Real.cos θ,r*Real.sin θ)
noncomputable def edist2 (p q : ℝ×ℝ) : ℝ := norm2 (p.1-q.1) (p.2-q.2)
theorem edist2_triangle (p q t : ℝ×ℝ) : edist2 p t ≤ edist2 p q+edist2 q t := by
  unfold edist2
  have h1 : p.1-t.1=(p.1-q.1)+(q.1-t.1) := by ring
  have h2 : p.2-t.2=(p.2-q.2)+(q.2-t.2) := by ring
  rw [h1,h2]
  exact norm2_triangle _ _ _ _
theorem polar_dist (r s a b : ℝ) : edist2 (polar r a) (polar s b)=cdist r s (a-b) := by
  unfold edist2 norm2 cdist polar
  congr 1
  rw [Real.cos_sub]
  have h1 := Real.sin_sq_add_cos_sq a
  have h2 := Real.sin_sq_add_cos_sq b
  linear_combination r^2*h1+s^2*h2
theorem cdist_triangle_sum (r s t α β : ℝ) :
    cdist r t (α+β) ≤ cdist r s α+cdist s t β := by
  have h := edist2_triangle (polar r α) (polar s 0) (polar t (-β))
  rw [polar_dist,polar_dist,polar_dist,sub_neg_eq_add,sub_zero,zero_sub,neg_neg] at h
  exact h
theorem cdist_triangle_clip {r s t α β γ : ℝ} (hr : 0 ≤ r) (hs : 0 ≤ s) (ht : 0 ≤ t)
    (ha' : α ≤ Real.pi) (hb' : β ≤ Real.pi)
    (hg : 0 ≤ γ) (hg' : γ ≤ Real.pi) (htri : γ ≤ α+β) :
    cdist r t γ ≤ cdist r s α+cdist s t β := by
  by_cases h:α+β ≤ Real.pi
  · exact (cdist_angle_mono hr ht hg h htri).trans (cdist_triangle_sum r s t α β)
  · have hβ : Real.pi-α ≤ β := by linarith
    calc
      cdist r t γ ≤ cdist r t Real.pi := cdist_angle_mono hr ht hg le_rfl hg'
      _ = cdist r t (α+(Real.pi-α)) := by congr 1; ring
      _ ≤ cdist r s α+cdist s t (Real.pi-α) := cdist_triangle_sum _ _ _ _ _
      _ ≤ cdist r s α+cdist s t β := by have hh:=cdist_angle_mono hs ht (by linarith : 0≤Real.pi-α) hb' hβ; linarith
theorem cdist_sum_ge_pi {r s t α β : ℝ} (hr : 0 ≤ r) (hs : 0 ≤ s) (ht : 0 ≤ t)
    (ha : α ≤ Real.pi) (hb : β ≤ Real.pi) (h : Real.pi ≤ α+β) :
    r+t ≤ cdist r s α+cdist s t β := by
  have hh := cdist_triangle_clip hr hs ht ha hb Real.pi_pos.le le_rfl h
  rwa [cdist_pi hr ht] at hh
theorem cdist_horizontal_gt {r s α : ℝ} (hr : 0 ≤ r) (hs : 0 < s)
    (ha : 0 < α) (ha' : α < Real.pi) :
    |r-s*Real.cos α| < cdist r s α := by
  have hsq := cdist_sq hr hs.le α
  have hsincos := Real.sin_sq_add_cos_sq α
  have he : cdist r s α^2=(r-s*Real.cos α)^2+(s*Real.sin α)^2 := by
    linear_combination hsq-s^2*hsincos
  have hsine := mul_pos hs (Real.sin_pos_of_pos_of_lt_pi ha ha')
  have hp : 0 < (s*Real.sin α)^2 := sq_pos_of_pos hsine
  have hh : |r-s*Real.cos α|^2=(r-s*Real.cos α)^2 := sq_abs _
  have hnon := abs_nonneg (r-s*Real.cos α)
  by_contra h
  push Not at h
  have hsqle := mul_self_le_mul_self (cdist_nonneg r s α) h
  nlinarith
theorem cdist_sum_gt_pi {r s t α β : ℝ} (hr : 0 < r) (hs : 0 < s) (ht : 0 < t)
    (ha : 0 < α) (ha' : α ≤ Real.pi) (hb : 0 < β) (hb' : β ≤ Real.pi)
    (h : Real.pi ≤ α+β) : r+t < cdist r s α+cdist s t β := by
  by_cases hp:α=Real.pi
  · rw [hp,cdist_pi hr.le hs.le]
    have hstrict := cdist_angle_strict hs ht le_rfl hb' hb
    rw [cdist_zero_angle] at hstrict
    linarith [le_abs_self (t-s),abs_sub_comm t s]
  · have hal : α < Real.pi := lt_of_le_of_ne ha' hp
    have hβ : Real.pi-α ≤ β := by linarith
    have h1 := cdist_horizontal_gt hr.le hs ha hal
    have h2 := cdist_horizontal_gt ht.le hs (show 0 < Real.pi-α by linarith) (show Real.pi-α < Real.pi by linarith)
    rw [Real.cos_pi_sub,cdist_symm t s] at h2
    have hm := cdist_angle_mono hs.le ht.le (show 0≤Real.pi-α by linarith) hb' hβ
    have habs1 := le_abs_self (r-s*Real.cos α)
    have habs2 := le_abs_self (t-s*(-Real.cos α))
    linarith
theorem cdist_eq_angle {r s t α β γ : ℝ} (hr : 0 < r) (hs : 0 < s) (ht : 0 < t)
    (ha : 0 ≤ α) (ha' : α ≤ Real.pi) (hb : 0 ≤ β) (hb' : β ≤ Real.pi)
    (hg : 0 ≤ γ) (hg' : γ ≤ Real.pi) (htri : γ ≤ α+β)
    (heq : cdist r s α+cdist s t β=cdist r t γ) :
    (γ < Real.pi ∧ γ=α+β) ∨ (γ=Real.pi ∧ (α=0∨β=0)) := by
  rcases lt_or_eq_of_le hg' with hgl|hge
  · left
    refine ⟨hgl,?_⟩
    have hsum : α+β < Real.pi := by
      by_contra h
      push Not at h
      have h1 := cdist_sum_ge_pi hr.le hs.le ht.le ha' hb' h
      have h2 := cdist_angle_strict hr ht hg le_rfl hgl
      rw [cdist_pi hr.le ht.le] at h2
      linarith
    by_contra h
    have hlt : γ < α+β := lt_of_le_of_ne htri h
    have hh := cdist_angle_strict hr ht hg hsum.le hlt
    have h2 := cdist_triangle_sum r s t α β
    linarith
  · right
    refine ⟨hge,?_⟩
    by_contra h
    push Not at h
    have hα : 0 < α := lt_of_le_of_ne ha (Ne.symm h.1)
    have hβ : 0 < β := lt_of_le_of_ne hb (Ne.symm h.2)
    have hh := cdist_sum_gt_pi hr hs ht hα ha' hβ hb' (by rwa [hge] at htri)
    rw [hge,cdist_pi hr.le ht.le] at heq
    linarith
end Comb
#print axioms Comb.cdist_sq_arg_nonneg
#print axioms Comb.cdist_nonneg
#print axioms Comb.cdist_sq
#print axioms Comb.cdist_angle_mono
#print axioms Comb.cdist_angle_strict
#print axioms Comb.cdist_zero_angle
#print axioms Comb.cdist_pi
#print axioms Comb.cdist_radius_zero
#print axioms Comb.cdist_symm
#print axioms Comb.cdist_radius_bound
#print axioms Comb.norm2_sq
#print axioms Comb.norm2_nonneg
#print axioms Comb.cauchy2
#print axioms Comb.norm2_triangle
#print axioms Comb.edist2_triangle
#print axioms Comb.polar_dist
#print axioms Comb.cdist_triangle_sum
#print axioms Comb.cdist_triangle_clip
#print axioms Comb.cdist_sum_ge_pi
#print axioms Comb.cdist_horizontal_gt
#print axioms Comb.cdist_sum_gt_pi
#print axioms Comb.cdist_eq_angle
