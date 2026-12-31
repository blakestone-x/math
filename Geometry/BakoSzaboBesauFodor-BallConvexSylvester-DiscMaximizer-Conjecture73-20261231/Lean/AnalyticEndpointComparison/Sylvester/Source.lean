import Sylvester.Endpoints
open Set Real
namespace Sylvester
noncomputable section
def sourceV (t : ℝ) := 2*(arcsin t-t*√(1-t^2))
def sourceH (t : ℝ) := 72*t*√(1-t^2)*arcsin t-84*t^2+20*t^4+12*(arcsin t)^2
def sourcePsi (A t : ℝ) := 6*A*sourceV t+sourceH t
def sourceB (t : ℝ) := (8/3:ℝ)*t*√(1-t^2)-2*(1-t^2)/t^2*sourceV t

theorem sourceV_eq {t : ℝ} (ht : 0≤t) (h1 : t≤1) : sourceV t=V (arcsin t) := by
  unfold sourceV V
  rw [sin_arcsin (by linarith) h1,cos_arcsin]

theorem sourceH_eq {t : ℝ} (ht : 0≤t) (h1 : t≤1) : sourceH t=H (arcsin t) := by
  unfold sourceH H
  rw [sin_arcsin (by linarith) h1,cos_arcsin]

theorem sourcePsi_eq (A : ℝ) {t : ℝ} (ht : 0≤t) (h1 : t≤1) : sourcePsi A t=Psi A (arcsin t) := by
  unfold sourcePsi Psi
  rw [sourceV_eq ht h1,sourceH_eq ht h1]

theorem sourceB_eq {t : ℝ} (ht : 0≤t) (h1 : t≤1) : sourceB t=B (arcsin t) := by
  unfold sourceB B
  rw [sourceV_eq ht h1,sin_arcsin (by linarith) h1,cos_arcsin,sq_sqrt (by nlinarith)]

theorem source_V_upper {t : ℝ} (ht : 0<t) (h1 : t<1) :
    sourceV t<4*t^3/(3*√(1-t^2)) := by
  have h := V_upper (arcsin_pos.mpr ht) (arcsin_lt_pi_div_two.mpr h1)
  rw [←sourceV_eq ht.le h1.le,sin_arcsin (by linarith) h1.le,cos_arcsin] at h
  exact h

theorem source_B_bounds {t : ℝ} (ht : 0<t) (h1 : t≤1) :
    sourceB t<(2/5:ℝ)*sourceV t ∧ sourceB t≤(2/3:ℝ)*(π-sourceV t) := by
  rw [sourceB_eq ht.le h1,sourceV_eq ht.le h1]
  exact ⟨B_small (arcsin_pos.mpr ht) (arcsin_le_pi_div_two t),
    B_large (arcsin_pos.mpr ht) (arcsin_le_pi_div_two t)⟩

theorem source_disk_support {A ell : ℝ} (hA : 0<A) (hpi : A<π)
    (hell : 0≤ell) (hell1 : ell≤1) (hV : sourceV ell=A) : √(A/π)<ell := by
  let s := √(A/π)
  have hs : 0<s := sqrt_pos.mpr (div_pos hA pi_pos)
  have hs1 : s<1 := by dsimp [s]; rw [sqrt_lt' (by norm_num)]; exact (div_lt_iff₀ pi_pos).mpr (by simpa using hpi)
  have hsq : s^2=A/π := sq_sqrt (by positivity)
  have he : V (arcsin ell)=π*sin (arcsin s)^2 := by
    rw [←sourceV_eq hell hell1,hV,sin_arcsin (by linarith) hs1.le,hsq]
    field_simp [pi_pos.ne']
  have h := endpoint_order (arcsin_pos.mpr hs) (arcsin_lt_pi_div_two.mpr hs1) (arcsin_nonneg.mpr hell) (arcsin_le_pi_div_two ell) he
  have ht := sin_lt_sin_of_lt_of_le_pi_div_two (neg_pi_div_two_le_arcsin s) (arcsin_le_pi_div_two ell) h
  rwa [sin_arcsin (by linarith) hs1.le,sin_arcsin (by linarith) hell1] at ht

theorem source_endpoint_comparison {A ell : ℝ} (hA : 0<A) (hpi : A<π)
    (hell : 0≤ell) (hell1 : ell≤1) (hV : sourceV ell=A)
    (hrange : A≤π/2 ∨ 19*π/20≤A) :
    sourcePsi A (√(A/π))<sourcePsi A ell := by
  let s := √(A/π)
  have hs : 0<s := sqrt_pos.mpr (div_pos hA pi_pos)
  have hs1 : s<1 := by dsimp [s]; rw [sqrt_lt' (by norm_num)]; exact (div_lt_iff₀ pi_pos).mpr (by simpa using hpi)
  have hsq : s^2=A/π := sq_sqrt (by positivity)
  have he : V (arcsin ell)=π*sin (arcsin s)^2 := by
    rw [←sourceV_eq hell hell1,hV,sin_arcsin (by linarith) hs1.le,hsq]
    field_simp [pi_pos.ne']
  rw [sourcePsi_eq A hs.le hs1.le,sourcePsi_eq A hell hell1]
  have hAV : V (arcsin ell)=A := by rwa [←sourceV_eq hell hell1]
  rw [←hAV]
  rcases hrange with hsmall|hlarge
  · apply small_endpoint (arcsin_pos.mpr hs) (arcsin_lt_pi_div_two.mpr hs1) (arcsin_nonneg.mpr hell) (arcsin_le_pi_div_two ell) he
    rw [sin_arcsin (by linarith) hs1.le,hsq,div_le_iff₀ pi_pos]
    linarith
  · apply large_endpoint (arcsin_pos.mpr hs) (arcsin_lt_pi_div_two.mpr hs1) (arcsin_nonneg.mpr hell) (arcsin_le_pi_div_two ell) he
    rw [sin_arcsin (by linarith) hs1.le,hsq,le_div_iff₀ pi_pos]
    linarith
end
end Sylvester

#print axioms Sylvester.sourceV
#print axioms Sylvester.sourceH
#print axioms Sylvester.sourcePsi
#print axioms Sylvester.sourceB
#print axioms Sylvester.sourceV_eq
#print axioms Sylvester.sourceH_eq
#print axioms Sylvester.sourcePsi_eq
#print axioms Sylvester.sourceB_eq
#print axioms Sylvester.source_V_upper
#print axioms Sylvester.source_B_bounds
#print axioms Sylvester.source_disk_support
#print axioms Sylvester.source_endpoint_comparison
