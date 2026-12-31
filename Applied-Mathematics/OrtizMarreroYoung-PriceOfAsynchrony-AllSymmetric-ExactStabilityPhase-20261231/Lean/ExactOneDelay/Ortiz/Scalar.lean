import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic

namespace Ortiz
noncomputable def center (a b l : ℝ) := a + (b-a)/l
noncomputable def qp (a b l : ℝ) :=
  (center a b l + Real.sqrt ((center a b l)^2 + 4*(b-center a b l)))/2
noncomputable def qm (a b l : ℝ) :=
  (-center a b l + Real.sqrt ((center a b l)^2 + 4*(b-center a b l)))/2
noncomputable def Q (a b l : ℝ) := max (qp a b l) (qm a b l)

theorem center_bounds {a b l : ℝ} (hab : a < b) (hl : 2 ≤ l) :
    a < center a b l ∧ center a b l < b := by
  unfold center
  have hp : 0 < l := by linarith
  constructor
  · linarith [div_pos (sub_pos.mpr hab) hp]
  · have h := (div_lt_iff₀ hp).mpr (show b-a < (b-a)*l by nlinarith)
    linarith

theorem root_facts {a b l : ℝ} (hab : a < b) (hl : 2 ≤ l) :
    0 < qp a b l ∧ 0 < qm a b l ∧
    qp a b l - qm a b l = center a b l ∧
    qp a b l * qm a b l = b - center a b l := by
  have h := (center_bounds hab hl).2
  let d := center a b l
  let s := Real.sqrt (d^2+4*(b-d))
  have hs : s^2 = d^2+4*(b-d) := Real.sq_sqrt (by dsimp [d]; nlinarith [sq_nonneg (center a b l)])
  have hs0 : 0 ≤ s := Real.sqrt_nonneg _
  have hds : -s < d ∧ d < s := by
    constructor <;> by_contra! hn
    · nlinarith [sq_nonneg (d+s)]
    · nlinarith [sq_nonneg (d-s)]
  change 0 < (d+s)/2 ∧ 0 < (-d+s)/2 ∧
     (d+s)/2-(-d+s)/2=d ∧ (d+s)/2*((-d+s)/2)=b-d
  exact ⟨by linarith [hds.1], by linarith [hds.2], by ring, by nlinarith⟩

theorem real_root_upper {a b l m d x : ℝ}
    (ha : -1 < a) (hab : a < b) (hb : b < 1) (hl : 2 ≤ l)
    (hma : a ≤ m) (hmb : m ≤ b) (hdb : d ≤ b)
    (hgram : m-a ≤ l*(d-a)) (hx : x*x = m+d*(x-1)) :
    |x| ≤ Q a b l := by
  have hp : 0 < l := by linarith
  have hd : a+(m-a)/l ≤ d := by
    have h := (div_le_iff₀ hp).mpr (show m-a ≤ (d-a)*l by simpa [mul_comm] using hgram)
    linarith
  have ⟨hqp,hqm,hdiff,hprod⟩ := root_facts hab hl
  rcases le_or_gt 0 x with hx0|hx0
  · rw [abs_of_nonneg hx0]
    apply le_trans _ (le_max_left _ _)
    have hx1 : x < 1 := by
      by_contra! h
      have h' := mul_le_mul_of_nonneg_right hdb (show 0 ≤ x-1 by linarith)
      nlinarith [mul_pos (sub_pos.mpr hb) (show 0 < x by linarith),
        mul_nonneg (show 0 ≤ x-1 by linarith) hx0]
    have hmcoef : 0 ≤ 1-(1-x)/l := by
      rw [sub_nonneg, div_le_iff₀ hp]; linarith
    have ha' := mul_le_mul_of_nonneg_right hd (show 0 ≤ 1-x by linarith)
    have hm' := mul_le_mul_of_nonneg_right hmb hmcoef
    have hinge : x*x ≤ b - center a b l*(1-x) := by
      unfold center
      field_simp [ne_of_gt hp] at hm' ⊢
      nlinarith [mul_le_mul_of_nonneg_right (show x*x ≤ m-(a+(m-a)/l)*(1-x) by nlinarith) hp.le]
    by_contra! h
    have hpos := mul_pos (sub_pos.mpr h) (show 0 < x+qm a b l by linarith)
    nlinarith
  · rw [abs_of_neg hx0]
    apply le_trans _ (le_max_right _ _)
    let r := -x
    have hr : 0 < r := by dsimp [r]; linarith
    have he : r*r = m-d*(1+r) := by dsimp [r]; nlinarith
    have hh := mul_le_mul_of_nonneg_right hd (show 0 ≤ 1+r by linarith)
    have hrbound : r ≤ l-1 := by
      by_contra! h
      have hc : 1-(1+r)/l ≤ 0 := by rw [sub_nonpos, le_div_iff₀ hp]; linarith
      have hm := mul_le_mul_of_nonpos_right hma hc
      have hh' : r*r ≤ -a*r := by
        have eq : m-(a+(m-a)/l)*(1+r) = m*(1-(1+r)/l)-a*(1+r)+a*(1+r)/l := by ring
        nlinarith
      have hz := mul_pos hr (show 0 < r+a by linarith)
      nlinarith
    have hc : 0 ≤ 1-(1+r)/l := by rw [sub_nonneg, div_le_iff₀ hp]; linarith
    have hm := mul_le_mul_of_nonneg_right hmb hc
    have hhinge : r*r ≤ b - center a b l*(1+r) := by
      have eq (y : ℝ) : y-(a+(y-a)/l)*(1+r) = y*(1-(1+r)/l)-a*(1+r)+a*(1+r)/l := by ring
      rw [center,eq]
      linarith [show r*r ≤ m-(a+(m-a)/l)*(1+r) by nlinarith, eq m]
    change r ≤ qm a b l
    by_contra! h
    have hpos := mul_pos (sub_pos.mpr h) (show 0 < r+qp a b l by linarith)
    nlinarith

end Ortiz

#print axioms Ortiz.center_bounds
#print axioms Ortiz.root_facts
#print axioms Ortiz.real_root_upper
