import Ortiz.Scalar

namespace Ortiz

theorem complex_root_upper {a b l m d : ℝ} {z : ℂ}
    (ha : -1 < a) (hab : a < b) (hb : b < 1) (hl : 2 ≤ l)
    (hma : a ≤ m) (hmb : m ≤ b) (hdb : d ≤ b)
    (hgram : m-a ≤ l*(d-a)) (hgram' : b-m ≤ l*(b-d))
    (hz : z*z = (m:ℂ)+(d:ℂ)*(z-1)) : ‖z‖ ≤ Q a b l := by
  have hre := congrArg Complex.re hz
  have him := congrArg Complex.im hz
  simp [Complex.mul_re, Complex.mul_im] at hre him
  by_cases hi : z.im=0
  · have hz' : z = (z.re:ℂ) := by apply Complex.ext <;> simp [hi]
    rw [hz',Complex.norm_real,Real.norm_eq_abs]
    exact real_root_upper ha hab hb hl hma hmb hdb hgram (by simpa [hi] using hre)
  · have hdi : 2*z.re=d := by
      apply (mul_right_cancel₀ hi)
      nlinarith
    have hn : Complex.normSq z=d-m := by
      rw [Complex.normSq_apply]
      nlinarith [congrArg (fun t : ℝ => t*z.re) hdi]
    have hp : 0 < l := by linarith
    have h1 : d-m ≤ (1-1/l)*(b-m) := by
      have h := (div_le_iff₀ hp).mpr (show b-m ≤ (b-d)*l by simpa [mul_comm] using hgram')
      have he : (1-1/l)*(b-m) = b-m-(b-m)/l := by ring
      linarith
    have hcoeff : 0 ≤ 1-1/l := by rw [sub_nonneg,div_le_iff₀ hp]; linarith
    have h2 := mul_le_mul_of_nonneg_left (show b-m ≤ b-a by linarith) hcoeff
    have h3 : (1-1/l)*(b-a) = b-center a b l := by unfold center; ring
    have ⟨hpq,hmq,hdiff,hprod⟩ := root_facts hab hl
    have hq0 : 0 ≤ Q a b l := le_trans hpq.le (le_max_left _ _)
    have hq1 : qp a b l ≤ Q a b l := le_max_left _ _
    have hq2 : qm a b l ≤ Q a b l := le_max_right _ _
    have hq := mul_le_mul hq1 hq2 hmq.le hq0
    have hnorm : ‖z‖^2 = Complex.normSq z := Complex.sq_norm z
    by_contra! h
    nlinarith [mul_pos (sub_pos.mpr h) (show 0 < ‖z‖+Q a b l by linarith)]

theorem exact_roots {a b l : ℝ} (hab : a < b) (hl : 2 ≤ l) :
    (qp a b l)^2 = b+center a b l*(qp a b l-1) ∧
    (-qm a b l)^2 = b+center a b l*(-qm a b l-1) := by
  have ⟨hp,hm,hd,hprod⟩ := root_facts hab hl
  constructor <;> nlinarith

theorem root_threshold {a b l : ℝ} (hab : a < b) (hb : b < 1) (hl : 2 ≤ l) :
    Q a b l < 1 ↔ center a b l > (b-1)/2 := by
  have ⟨hp,hm,hd,hprod⟩ := root_facts hab hl
  have hplus : qp a b l < 1 := by
    by_contra! h
    nlinarith [mul_nonneg (show 0 ≤ qp a b l-1 by linarith) (show 0 ≤ 1+qm a b l by linarith)]
  rw [Q,max_lt_iff]
  constructor
  · rintro ⟨_,h⟩
    nlinarith [mul_pos (show 0 < 1-qm a b l by linarith) (show 0 < 1+qp a b l by linarith)]
  · intro h
    refine ⟨hplus,?_⟩
    by_contra! hh
    nlinarith [mul_nonneg (show 0 ≤ qm a b l-1 by linarith) (show 0 ≤ 1+qp a b l by linarith)]

theorem norm_threshold {lam l : ℝ} (hlam : 0 < lam) (hlam' : lam < 1) (hl : 2 ≤ l) :
    Q (-lam) lam l < 1 ↔ lam < l/(3*l-4) := by
  rw [root_threshold (by linarith) hlam' hl]
  unfold center
  have hp : 0 < l := by linarith
  rw [lt_div_iff₀ (show 0 < 3*l-4 by linarith)]
  constructor <;> intro h <;> field_simp [ne_of_gt hp] at h ⊢ <;> linarith

end Ortiz

#print axioms Ortiz.complex_root_upper
#print axioms Ortiz.exact_roots
#print axioms Ortiz.root_threshold
#print axioms Ortiz.norm_threshold
