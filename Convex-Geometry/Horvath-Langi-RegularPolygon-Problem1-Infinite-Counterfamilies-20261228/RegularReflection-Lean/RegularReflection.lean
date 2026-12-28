import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Tactic

namespace RegularReflection
open Real Set
noncomputable section

-- Exact analytic inequalities used in the comparison of polygon ratios.
theorem from_zero_nonneg {f f' : ℝ → ℝ} {x : ℝ}
    (hx : 0 ≤ x) (h0 : f 0 = 0)
    (hd : ∀ t ∈ Icc 0 x, HasDerivAt f (f' t) t)
    (hp : ∀ t ∈ Icc 0 x, 0 ≤ f' t) : 0 ≤ f x := by
  have hm : MonotoneOn f (Icc 0 x) := by
    apply monotoneOn_of_deriv_nonneg (convex_Icc _ _)
    · exact fun t ht => (hd t ht).continuousAt.continuousWithinAt
    · exact fun t ht => (hd t (interior_subset ht)).differentiableAt.differentiableWithinAt
    · intro t ht
      rw [(hd t (interior_subset ht)).deriv]
      exact hp t (interior_subset ht)
  rw [←h0]
  exact hm ⟨le_rfl,hx⟩ ⟨hx,le_rfl⟩ hx

theorem sin_cubic_lower {x : ℝ} (hx : 0 ≤ x) : x-x^3/6 ≤ sin x := by
  have h := from_zero_nonneg (f := fun t => sin t-t+t^3/6)
    (f' := fun t=>cos t-1+t^2/2) hx (by norm_num)
    (fun t _=>by
      convert ((hasDerivAt_sin t).sub (hasDerivAt_id t)).add (((hasDerivAt_id t).pow 3).div_const 6) using 1
      simp only [id_eq]; ring)
    (fun t _=>by linarith [one_sub_sq_div_two_le_cos (x:=t)])
  linarith

theorem cos_quartic_upper {x : ℝ} (hx : 0 ≤ x) : cos x ≤ 1-x^2/2+x^4/24 := by
  have h := from_zero_nonneg (f := fun t=>1-t^2/2+t^4/24-cos t)
    (f' := fun t=> -t+t^3/6+sin t) hx (by norm_num)
    (fun t _=>by
      convert ((((hasDerivAt_const t (1:ℝ)).sub (((hasDerivAt_id t).pow 2).div_const 2)).add
        (((hasDerivAt_id t).pow 4).div_const 24)).sub (hasDerivAt_cos t)) using 1
      simp only [id_eq]; ring)
    (fun t ht=>by linarith [sin_cubic_lower ht.1])
  linarith

theorem sin_quintic_upper {x : ℝ} (hx : 0 ≤ x) : sin x ≤ x-x^3/6+x^5/120 := by
  have h := from_zero_nonneg (f := fun t=>t-t^3/6+t^5/120-sin t)
    (f' := fun t=>1-t^2/2+t^4/24-cos t) hx (by norm_num)
    (fun t _=>by
      convert ((((hasDerivAt_id t).sub (((hasDerivAt_id t).pow 3).div_const 6)).add
        (((hasDerivAt_id t).pow 5).div_const 120)).sub (hasDerivAt_sin t)) using 1
      simp only [id_eq]; ring)
    (fun t ht=>by linarith [cos_quartic_upper ht.1])
  linarith

-- The two perpendicular support factors for half-offset vertex directions.
theorem half_offset_support_max (d q : ℝ) :
    cos d * cos (q-d) ≤ cos (q/2)^2 := by
  have h1 : cos q = cos d*cos (q-d)-sin d*sin (q-d) := by
    conv_lhs => rw [show q=d+(q-d) by ring,cos_add]
  have h2 : cos (2*d-q) = cos d*cos (q-d)+sin d*sin (q-d) := by
    rw [show 2*d-q=d-(q-d) by ring,cos_sub]
  have h3 : cos q = 2*cos (q/2)^2-1 := by
    rw [←cos_two_mul]; congr 1; ring
  linarith [cos_le_one (2*d-q)]

theorem half_offset_support_attained (q : ℝ) : cos (q/2)*cos (q-q/2)=cos (q/2)^2 := by
  rw [show q-q/2=q/2 by ring]; ring

def oddPoint (m : ℝ) (e : ℝ) := let h:=π/m
  1+4*cos (h/2)/(m*sin h*cos h)-e*(1/cos h-1)/m

def oddTranslation (m : ℝ) := let h:=π/m
  1+4*cos (h/2)^3/(m*sin h*cos h)

theorem odd_point_gap_formula {m e : ℝ} (hm : 3 ≤ m) :
    oddPoint m e-oddTranslation m =
      (2*sin (π/m/2)-e*(1-cos (π/m)))/(m*cos (π/m)) := by
  let h:=π/m
  have hm0 : 0<m := by linarith
  have hh : 0<h := by dsimp [h]; positivity
  have hhp : h<π/2 := by dsimp [h]; apply (div_lt_iff₀ hm0).2; nlinarith [pi_pos]
  have hs : 0<sin (h/2) := sin_pos_of_pos_of_lt_pi (by positivity) (by linarith)
  have hc : 0<cos (h/2) := cos_pos_of_mem_Ioo ⟨by linarith,by linarith⟩
  have hc' : 0<cos h := cos_pos_of_mem_Ioo ⟨by linarith,hhp⟩
  have hd : sin h=2*sin (h/2)*cos (h/2) := by rw [←sin_two_mul]; congr 1; ring
  have ht := sin_sq_add_cos_sq (h/2)
  change 1+4*cos (h/2)/(m*sin h*cos h)-e*(1/cos h-1)/m-
      (1+4*cos (h/2)^3/(m*sin h*cos h))=_
  change _=(2*sin (h/2)-e*(1-cos h))/(m*cos h)
  rw [hd]
  field_simp
  linear_combination -4*ht

theorem odd_point_strict {m e : ℝ} (hm : 3≤m) (he : e=1 ∨ e= -1) :
    oddTranslation m<oddPoint m e := by
  let h:=π/m
  have hm0 : 0<m := by linarith
  have hh : 0<h := by dsimp [h]; positivity
  have hhp : h<π/2 := by dsimp [h]; apply (div_lt_iff₀ hm0).2; nlinarith [pi_pos]
  have hs : 0<sin (h/2) := sin_pos_of_pos_of_lt_pi (by positivity) (by linarith)
  have hs' : sin (h/2)<1 := by
    have := abs_sin_lt_abs (show h/2≠0 by positivity)
    rw [abs_of_pos hs,abs_of_pos (show 0<h/2 by positivity)] at this
    linarith [pi_lt_four]
  have hc : 0<cos h := cos_pos_of_mem_Ioo ⟨by linarith,hhp⟩
  have hcos : 1-cos h=2*sin (h/2)^2 := by
    have hh' := sin_sq_eq_half_sub (h/2)
    rw [show 2*(h/2)=h by ring] at hh'
    linarith
  have hg := odd_point_gap_formula (e:=e) hm
  apply sub_pos.mp
  rw [hg]
  change 0<(2*sin (h/2)-e*(1-cos h))/(m*cos h)
  rw [hcos]
  apply div_pos _ (mul_pos hm0 hc)
  rcases he with rfl|rfl
  · nlinarith [mul_pos hs (sub_pos.mpr hs')]
  · nlinarith [sq_nonneg (sin (h/2))]

-- Normalize the increment above 1 in c1 by 4/π.
def fullSupport (m : ℝ) : ℝ := (2*(π/m))/sin (2*(π/m))
def halfSupport (m : ℝ) : ℝ := let q:=π/m
  (q/sin q)*(1+1/cos q)/2

theorem full_support_lower {x : ℝ} (hx : 0<x) (hx1 : x≤1) :
    1+x^2/6 ≤ x/sin x := by
  have hs : 0<sin x := sin_pos_of_pos_of_lt_pi hx (by linarith [pi_gt_three])
  apply (le_div_iff₀ hs).2
  have h := sin_quintic_upper hx.le
  have hm := mul_le_mul_of_nonneg_left h (show 0≤1+x^2/6 by positivity)
  have hx2 : x^2≤1 := by nlinarith
  have hh := mul_le_mul_of_nonneg_left hx2 (show 0≤x^5 by positivity)
  nlinarith [pow_nonneg hx.le 5]

theorem half_support_upper {q : ℝ} (hq : 0<q) (hq2 : q^2≤(1:ℝ)/10) :
    (q/sin q)*(1+1/cos q)/2 ≤ 1+(25:ℝ)/56*q^2 := by
  have hq1 : q≤1 := by nlinarith
  have hs : 0<sin q := sin_pos_of_pos_of_lt_pi hq (by linarith [pi_gt_three])
  have hc : 0<cos q := cos_pos_of_mem_Ioo ⟨by linarith [pi_pos],by linarith [pi_gt_three]⟩
  have h1 : 0<1-q^2/6 := by linarith
  have h2 : 0<1-q^2/2 := by linarith
  have hL : q*(1-q^2/6)≤sin q := by nlinarith [sin_cubic_lower hq.le]
  have hr1 : q/sin q≤1/(1-q^2/6) := by
    apply (div_le_div_iff₀ hs h1).2
    simpa using hL
  have hr2 : 1/cos q≤1/(1-q^2/2) :=
    div_le_div_of_nonneg_left (by norm_num) h2 one_sub_sq_div_two_le_cos
  calc
    _ ≤ (1/(1-q^2/6))*(1+1/(1-q^2/2))/2 := by
      exact div_le_div_of_nonneg_right (mul_le_mul hr1 (add_le_add_right hr2 1)
        (by positivity) (by positivity)) (by norm_num)
    _ = (1-q^2/4)/((1-q^2/6)*(1-q^2/2)) := by
      have hn1 : 6-q^2≠0 := by linarith
      have hn2 : 2-q^2≠0 := by linarith
      have hn3 : 12-q^2*8+q^4≠0 := by nlinarith [sq_nonneg (q^2)]
      field_simp [h1.ne',h2.ne',hn1,hn2,hn3]
      ring
    _ ≤ 1+(25:ℝ)/56*q^2 := by
      apply (div_le_iff₀ (mul_pos h1 h2)).2
      have hden : (14:ℝ)/15 ≤ (1-q^2/6)*(1-q^2/2) := by
        nlinarith [sq_nonneg (q^2)]
      have hm := mul_le_mul_of_nonneg_left hden (show 0≤(25:ℝ)/56*q^2 by positivity)
      nlinarith [sq_nonneg (q^2)]

theorem line_support_strict {m : ℝ} (hm : 12≤m) :
    halfSupport (m-2)<fullSupport m := by
  let h:=π/m
  let q:=π/(m-2)
  have hm0 : 0<m := by linarith
  have hmp : 0<m-2 := by linarith
  have hh : 0<h := by dsimp [h]; positivity
  have hq : 0<q := by dsimp [q]; positivity
  have hh' : h≤1/2 := by dsimp [h]; apply (div_le_iff₀ hm0).2; linarith [pi_lt_four]
  have hq' : q≤(63:ℝ)/200 := by dsimp [q]; apply (div_le_iff₀ hmp).2; linarith [pi_lt_d2]
  have hq2 : q^2≤(1:ℝ)/10 := by nlinarith
  have hrat : q≤(6:ℝ)/5*h := by
    dsimp [q,h]
    apply (div_le_iff₀ hmp).2
    rw [show (6:ℝ)/5*(π/m)*(m-2)=((6:ℝ)/5*π*(m-2))/m by ring]
    apply (le_div_iff₀ hm0).2
    nlinarith [mul_nonneg (show 0≤m-12 by linarith) pi_pos.le]
  have hq3 : q^2≤((6:ℝ)/5*h)^2 := by gcongr
  have hlow := full_support_lower (show 0<2*h by positivity) (show 2*h≤1 by linarith)
  have hupp := half_support_upper hq hq2
  change (q/sin q)*(1+1/cos q)/2 < (2*h)/sin (2*h)
  nlinarith [sq_pos_of_pos hh]

-- The exceptional odd nonagon comparison to the regular hexagon.
theorem nonagon_polynomial_positive {x : ℝ} (hx : 0≤x) (hx1 : x≤(7:ℝ)/40) :
    0<1-6*x+11*x^3 := by
  have h := mul_nonneg (show 0≤(7:ℝ)/40-x by linarith)
    (show 0≤6-11*(x^2+x*(7:ℝ)/40+((7:ℝ)/40)^2) by
      have h' := mul_le_mul_of_nonneg_left hx1 hx
      nlinarith)
  nlinarith

theorem nonagon_point_strict : (7:ℝ)/3<oddPoint 9 1 := by
  let a:=π/18
  let x:=sin a
  have ha : 0<a := by dsimp [a]; positivity
  have ha' : a<7/40 := by dsimp [a]; linarith [pi_lt_d2]
  have hx : 0<x := sin_pos_of_pos_of_lt_pi ha (by dsimp [a]; linarith [pi_pos])
  have hx' : x≤7/40 := by
    have h := abs_sin_lt_abs ha.ne'
    rw [abs_of_pos hx,abs_of_pos ha] at h
    linarith
  have hc : 0<cos a := cos_pos_of_mem_Ioo ⟨by linarith [pi_gt_three],by dsimp [a]; linarith [pi_pos]⟩
  have hc' : 0<cos (2*a) := cos_pos_of_mem_Ioo ⟨by linarith [pi_gt_three],by dsimp [a]; linarith [pi_pos]⟩
  have hh : cos (2*a)=1-2*x^2 := by rw [cos_two_mul']; dsimp [x]; nlinarith [sin_sq_add_cos_sq a]
  have hform : oddPoint 9 1 = 1+(2/x-2*x^2)/(9*(1-2*x^2)) := by
    unfold oddPoint
    dsimp only
    rw [show π/9=2*a by dsimp [a]; ring,show 2*a/2=a by ring,one_mul]
    rw [sin_two_mul,hh]
    change 1+4*cos a/(9*(2*x*cos a)*(1-2*x^2))-(1/(1-2*x^2)-1)/9=_
    have hh' : 1-2*x^2≠0 := by rw [←hh]; exact hc'.ne'
    field_simp
    ring
  rw [hform]
  have hh' : 0<1-2*x^2 := by rw [←hh]; exact hc'
  have hp := nonagon_polynomial_positive hx.le hx'
  have hq : (4:ℝ)/3<(2/x-2*x^2)/(9*(1-2*x^2)) := by
    apply (lt_div_iff₀ (show 0<9*(1-2*x^2) by positivity)).2
    apply (lt_sub_iff_add_lt).2
    apply (lt_div_iff₀ hx).2
    nlinarith
  linarith

def det (p q : ℝ×ℝ) : ℝ := p.1*q.2-p.2*q.1
def unitPoint (t : ℝ) : ℝ×ℝ := (cos t,sin t)

theorem unit_chord_determinant (t h : ℝ) : det (unitPoint t) (unitPoint (t+h))=sin h := by
  simp only [det,unitPoint,sin_add,cos_add]
  linear_combination sin h * sin_sq_add_cos_sq t

theorem polygon_chord_sum (j : ℕ) (h : ℝ) :
    ∑ i ∈ Finset.range j, det (unitPoint ((i:ℝ)*h)) (unitPoint (((i+1:ℕ):ℝ)*h)) =
      (j:ℝ)*sin h := by
  have he (i : ℕ) : det (unitPoint ((i:ℝ)*h)) (unitPoint (((i+1:ℕ):ℝ)*h))=sin h := by
    rw [show ((i+1:ℕ):ℝ)*h=(i:ℝ)*h+h by push_cast; ring,unit_chord_determinant]
  simp_rw [he]
  simp

def pentagonEarRatio : ℝ := 2+4*(1-cos (2*(π/5)))/5

theorem pentagon_ear_exact : pentagonEarRatio=3-1/√5 := by
  have hsq : (√(5:ℝ))^2=5 := Real.sq_sqrt (by norm_num)
  have hp : 0<√(5:ℝ) := by positivity
  unfold pentagonEarRatio
  rw [cos_two_mul,cos_pi_div_five]
  field_simp [hp.ne']
  nlinarith [congrArg (fun t:ℝ=>t*√(5:ℝ)) hsq]

theorem pentagon_ear_exceeds_printed : 2+4*sin (π/5)/5<pentagonEarRatio := by
  have hp : π/6<π/5 := by linarith [pi_pos]
  have hs : (1:ℝ)/2<sin (π/5) := by
    rw [←sin_pi_div_six]
    exact sin_lt_sin_of_lt_of_le_pi_div_two (by linarith [pi_pos]) (by linarith [pi_pos]) hp
  have hh : cos (2*(π/5))=1-2*sin (π/5)^2 := by
    rw [cos_two_mul']; nlinarith [sin_sq_add_cos_sq (π/5)]
  unfold pentagonEarRatio
  rw [hh]
  nlinarith [mul_pos (show 0<sin (π/5) by linarith) (show 0<2*sin (π/5)-1 by linarith)]

def lineFull (m : ℝ) := 1+8/(m*sin (2*π/m))
def lineHalf (m : ℝ) := 1+8*cos (π/(2*m))^2/(m*sin (2*π/m))

theorem full_line_ratio {m : ℝ} (hm : 0<m) (hm2 : 2<m) :
    lineFull m=1+(4/π)*fullSupport m := by
  have hs : 0<sin (2*(π/m)) := by
    apply sin_pos_of_pos_of_lt_pi (by positivity)
    rw [show 2*(π/m)=2*π/m by ring]
    apply (div_lt_iff₀ hm).2
    nlinarith [pi_pos]
  unfold lineFull fullSupport
  rw [show 2*π/m=2*(π/m) by ring]
  field_simp [hm.ne',hs.ne',pi_pos.ne']
  ring

theorem half_line_ratio {m : ℝ} (hm : 2<m) :
    lineHalf m=1+(4/π)*halfSupport m := by
  let q:=π/m
  have hm0 : 0<m := by linarith
  have hq : 0<q := by dsimp [q]; positivity
  have hqp : q<π/2 := by dsimp [q]; apply (div_lt_iff₀ hm0).2; nlinarith [pi_pos]
  have hs : 0<sin q := sin_pos_of_pos_of_lt_pi hq (by linarith [pi_pos])
  have hc : 0<cos q := cos_pos_of_mem_Ioo ⟨by linarith,hqp⟩
  have hh : cos q=2*cos (q/2)^2-1 := by rw [←cos_two_mul]; congr 1; ring
  unfold lineHalf halfSupport
  rw [show 2*π/m=2*q by dsimp [q]; ring,show π/(2*m)=q/2 by dsimp [q]; ring,sin_two_mul]
  change 1+8*cos (q/2)^2/(m*(2*sin q*cos q))=1+(4/π)*((q/sin q)*(1+1/cos q)/2)
  have hqm : q*m=π := by dsimp [q]; field_simp
  field_simp [hm0.ne',hs.ne',hc.ne',pi_pos.ne']
  nlinarith [congrArg (fun t:ℝ=>t*q*m) hh,congrArg (fun t:ℝ=>t*cos (q/2)^2) hqm]

theorem actual_line_ratio_comparison {m : ℝ} (hm : 12≤m) :
    lineHalf (m-2)<lineFull m := by
  rw [half_line_ratio (show 2<m-2 by linarith),full_line_ratio (show 0<m by linarith) (show 2<m by linarith)]
  exact add_lt_add_right (mul_lt_mul_of_pos_left (line_support_strict hm) (show 0<4/π by positivity)) 1

#print axioms from_zero_nonneg
#print axioms sin_cubic_lower
#print axioms cos_quartic_upper
#print axioms sin_quintic_upper
#print axioms half_offset_support_max
#print axioms half_offset_support_attained
#print axioms odd_point_gap_formula
#print axioms odd_point_strict
#print axioms full_support_lower
#print axioms half_support_upper
#print axioms line_support_strict
#print axioms nonagon_polynomial_positive
#print axioms nonagon_point_strict
#print axioms unit_chord_determinant
#print axioms polygon_chord_sum
#print axioms pentagon_ear_exact
#print axioms pentagon_ear_exceeds_printed
#print axioms full_line_ratio
#print axioms half_line_ratio
#print axioms actual_line_ratio_comparison

end
end RegularReflection

