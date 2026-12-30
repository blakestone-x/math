import TreeSeven
import Mathlib.Analysis.Complex.Trigonometric
import Mathlib.Tactic
open scoped BigOperators
noncomputable section
namespace TreeSeven

/-- Certified rational bound on exponential by its convergent series. -/
theorem exp2_interval (x l u:ℝ) (hx:0≤x/2) (hx':x/2≤1)
    (hl:l<∑ m∈Finset.range 12,(x/2)^m/m.factorial)
    (hu:(∑ m∈Finset.range 12,(x/2)^m/m.factorial)+(x/2)^12*13/(Nat.factorial 12*12)<u)
    (hl0:0≤l) : l^2<Real.exp x ∧ Real.exp x<u^2 := by
  have ha:=Real.sum_le_exp_of_nonneg hx 12
  have hb:=Real.exp_bound' hx hx' (n:=12) (by norm_num)
  have hL:l<Real.exp (x/2):=hl.trans_le ha
  have hU:Real.exp (x/2)<u:=hb.trans_lt (by simpa only [Nat.cast_ofNat,show (12:ℝ)+1=13 by norm_num] using hu)
  have he:Real.exp x=Real.exp (x/2)^2:=by
    rw [pow_two,←Real.exp_add]
    congr 1
    ring
  rw [he]
  constructor
  · nlinarith only [mul_pos (sub_pos.mpr hL) (show 0<Real.exp (x/2)+l from add_pos_of_pos_of_nonneg (Real.exp_pos _) hl0)]
  · have hp:0<u+Real.exp (x/2):=by linarith [Real.exp_pos (x/2)]
    nlinarith only [mul_pos (sub_pos.mpr hU) hp]

theorem exp_a_bounds : (372847/100000:ℝ)<Real.exp (1316/1000) ∧ Real.exp (1316/1000)<372849/100000 := by
  have hh:=exp2_interval (1316/1000) (1930926/1000000) (1930927/1000000)
    (by norm_num) (by norm_num) (by norm_num [Finset.sum_range_succ,Nat.factorial])
    (by norm_num [Finset.sum_range_succ,Nat.factorial]) (by norm_num)
  constructor <;> linarith only [hh.1,hh.2]

theorem exp_b_bounds : (292121/100000:ℝ)<Real.exp (1072/1000) ∧ Real.exp (1072/1000)<292123/100000 := by
  have hh:=exp2_interval (1072/1000) (1709156/1000000) (1709157/1000000)
    (by norm_num) (by norm_num) (by norm_num [Finset.sum_range_succ,Nat.factorial])
    (by norm_num [Finset.sum_range_succ,Nat.factorial]) (by norm_num)
  constructor <;> linarith only [hh.1,hh.2]

theorem exp_c_bounds : (292706/100000:ℝ)<Real.exp (1074/1000) ∧ Real.exp (1074/1000)<292708/100000 := by
  have hh:=exp2_interval (1074/1000) (1710866/1000000) (1710867/1000000)
    (by norm_num) (by norm_num) (by norm_num [Finset.sum_range_succ,Nat.factorial])
    (by norm_num [Finset.sum_range_succ,Nat.factorial]) (by norm_num)
  constructor <;> linarith only [hh.1,hh.2]

theorem exp_d_bounds : (210643/100000:ℝ)<Real.exp (745/1000) ∧ Real.exp (745/1000)<210646/100000 := by
  have hh:=exp2_interval (745/1000) (1451358/1000000) (1451359/1000000)
    (by norm_num) (by norm_num) (by norm_num [Finset.sum_range_succ,Nat.factorial])
    (by norm_num [Finset.sum_range_succ,Nat.factorial]) (by norm_num)
  constructor <;> linarith only [hh.1,hh.2]

theorem exp_e_bounds : (210854/100000:ℝ)<Real.exp (746/1000) ∧ Real.exp (746/1000)<210856/100000 := by
  have hh:=exp2_interval (746/1000) (1452084/1000000) (1452085/1000000)
    (by norm_num) (by norm_num) (by norm_num [Finset.sum_range_succ,Nat.factorial])
    (by norm_num [Finset.sum_range_succ,Nat.factorial]) (by norm_num)
  constructor <;> linarith only [hh.1,hh.2]

theorem cosh_interval (x l u:ℝ) (hl0:0<l) (hl:l<Real.exp x) (hu:Real.exp x<u) :
    (l+1/u)/2<Real.cosh x ∧ Real.cosh x<(u+1/l)/2 := by
  have h1:=one_div_lt_one_div_of_lt (Real.exp_pos x) hu
  have h2:=one_div_lt_one_div_of_lt hl0 hl
  rw [Real.cosh_eq,Real.exp_neg,←one_div]
  constructor <;> linarith

theorem sinh_interval (x l u:ℝ) (hl0:0<l) (hl:l<Real.exp x) (hu:Real.exp x<u) :
    (l-1/l)/2<Real.sinh x ∧ Real.sinh x<(u-1/u)/2 := by
  have h1:=one_div_lt_one_div_of_lt (Real.exp_pos x) hu
  have h2:=one_div_lt_one_div_of_lt hl0 hl
  rw [Real.sinh_eq,Real.exp_neg,←one_div]
  constructor <;> linarith

theorem cosh_mono_nonneg {x y:ℝ} (hx:0≤x) (hxy:x≤y) : Real.cosh x≤Real.cosh y := by
  let a:=Real.exp x
  let b:=Real.exp y
  have ha:1≤a:=by simpa [a] using Real.exp_le_exp_of_le hx
  have hab:a≤b:=Real.exp_le_exp_of_le hxy
  have ha0:0<a:=by linarith
  have hb0:0<b:=by linarith
  have hp:0≤(b-a)*(a*b-1):=mul_nonneg (sub_nonneg.mpr hab) (by nlinarith only [ha,hab,mul_nonneg (show 0≤a-1 by linarith) (show 0≤b-1 by linarith)])
  rw [Real.cosh_eq,Real.cosh_eq,Real.exp_neg,Real.exp_neg]
  change (a+a⁻¹)/2≤(b+b⁻¹)/2
  apply (le_div_iff₀ (by norm_num:0<(2:ℝ))).2
  rw [div_mul_cancel₀ _ (by norm_num: (2:ℝ)≠0)]
  change a+a⁻¹≤b+b⁻¹
  field_simp [ha0.ne',hb0.ne']
  nlinarith only [hp]

theorem sinh_mono_direct {x y:ℝ} (hxy:x≤y) : Real.sinh x≤Real.sinh y := by
  have h1:=Real.exp_le_exp_of_le hxy
  have h2:=Real.exp_le_exp_of_le (neg_le_neg hxy)
  rw [Real.sinh_eq,Real.sinh_eq]
  linarith

theorem hyperbolic_length_enclosures (s h R:ℝ) (hs:0≤s) (hh:0≤h) (hR:0≤R)
    (hcs:Real.cosh s=2) (hch:Real.cosh h^2=8/3) (hsR:Real.sinh R^2=2/3) :
    1316/1000<s ∧ 1072/1000<h ∧ h<1074/1000 ∧ 745/1000<R ∧ R<746/1000 := by
  have hsa:Real.cosh (1316/1000)<2:=by
    have hb:=(cosh_interval _ _ _ (by norm_num) exp_a_bounds.1 exp_a_bounds.2).2
    norm_num at hb
    linarith only [hb]
  have hhb:Real.cosh (1072/1000)<1632/1000:=by
    have hb:=(cosh_interval _ _ _ (by norm_num) exp_b_bounds.1 exp_b_bounds.2).2
    norm_num at hb
    linarith only [hb]
  have hhc:1634/1000<Real.cosh (1074/1000):=by
    have hb:=(cosh_interval _ _ _ (by norm_num) exp_c_bounds.1 exp_c_bounds.2).1
    norm_num at hb
    linarith only [hb]
  have hRd:Real.sinh (745/1000)<816/1000:=by
    have hb:=(sinh_interval _ _ _ (by norm_num) exp_d_bounds.1 exp_d_bounds.2).2
    norm_num at hb
    linarith only [hb]
  have hRe:817/1000<Real.sinh (746/1000):=by
    have hb:=(sinh_interval _ _ _ (by norm_num) exp_e_bounds.1 exp_e_bounds.2).1
    norm_num at hb
    linarith only [hb]
  refine ⟨?_,?_,?_,?_,?_⟩
  · by_contra hn
    have hle:=cosh_mono_nonneg hs (le_of_not_gt hn)
    linarith only [hle,hcs,hsa]
  · by_contra hn
    have hle:=cosh_mono_nonneg hh (le_of_not_gt hn)
    have hpos:=Real.cosh_pos h
    have ht:Real.cosh h<1632/1000:=hle.trans_lt hhb
    nlinarith only [hch,mul_pos (sub_pos.mpr ht) (show 0<1632/1000+Real.cosh h by linarith)]
  · by_contra hn
    have hle:=cosh_mono_nonneg (show 0≤(1074/1000:ℝ) by norm_num) (le_of_not_gt hn)
    have ht:1634/1000<Real.cosh h:=hhc.trans_le hle
    nlinarith only [hch,mul_pos (sub_pos.mpr ht) (show 0<Real.cosh h+1634/1000 by linarith)]
  · by_contra hn
    have hle:=sinh_mono_direct (le_of_not_gt hn)
    have ht:Real.sinh R<816/1000:=hle.trans_lt hRd
    have hp:0≤Real.sinh R:=by simpa using sinh_mono_direct hR
    nlinarith only [hsR,mul_pos (sub_pos.mpr ht) (show 0<816/1000+Real.sinh R by linarith)]
  · by_contra hn
    have hle:=sinh_mono_direct (le_of_not_gt hn)
    have ht:817/1000<Real.sinh R:=hRe.trans_le hle
    nlinarith only [hsR,mul_pos (sub_pos.mpr ht) (show 0<Real.sinh R+817/1000 by linarith)]

/-- Exact source-side case of the hyperbolic obstruction. The hypotheses
    are precisely the cosine-law equations and nonnegative lengths. -/
theorem hyperbolic_no_finite_tree_product {X I:Type*} [Fintype I]
    (w:I→ℝ) (d:I→X→X→ℝ) (hw:∀i,0≤w i) (hd:∀i,TreePseudo (d i))
    (a b c ma mb mc o:X) (s h R:ℝ) (hs:0≤s) (hh:0≤h) (hR:0≤R)
    (hcs:Real.cosh s=2) (hch:Real.cosh h^2=8/3) (hsR:Real.sinh R^2=2/3) :
    ¬ SevenMoments w d a b c ma mb mc o s h (R/h) := by
  obtain ⟨h1,h2,h3,h4,h5⟩:=hyperbolic_length_enclosures s h R hs hh hR hcs hch hsR
  exact seven_point_no_tree_product w d hw hd a b c ma mb mc o s h R h1 h2 h3 h4 h5

end TreeSeven

#print axioms TreeSeven.exp2_interval
#print axioms TreeSeven.exp_a_bounds
#print axioms TreeSeven.exp_b_bounds
#print axioms TreeSeven.exp_c_bounds
#print axioms TreeSeven.exp_d_bounds
#print axioms TreeSeven.exp_e_bounds
#print axioms TreeSeven.cosh_interval
#print axioms TreeSeven.sinh_interval
#print axioms TreeSeven.cosh_mono_nonneg
#print axioms TreeSeven.sinh_mono_direct
#print axioms TreeSeven.hyperbolic_length_enclosures
#print axioms TreeSeven.hyperbolic_no_finite_tree_product
