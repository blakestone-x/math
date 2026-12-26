import Mathlib
set_option linter.unusedSectionVars false
set_option linter.unreachableTactic false
set_option linter.unusedTactic false
set_option linter.unnecessarySeqFocus false
set_option maxHeartbeats 1000000
open Real Set MeasureTheory intervalIntegral
namespace KuboHamming
noncomputable section
def f (c x : ℝ) := 1-c+c*exp (-x/c)
def h (c τ x : ℝ) := f c (τ*x)*f c (τ*(1-x))/f c τ
def C (c : ℝ) (d : ℕ) (t : ℝ) := t * ∫ x in (0:ℝ)..1, h c (t/d) x ^ d
def R (c : ℝ) (d : ℕ) (t : ℝ) := f c (t/d)^d
def occupancy (c : ℝ) (d : ℕ) (t : ℝ) :=
  ∫ s in (0:ℝ)..t, R c d s * R c d (t-s) / R c d t
variable {c : ℝ} (hc : 0 < c) (hc1 : c < 1)
include hc hc1
lemma f_pos (x : ℝ) : 0 < f c x := by
  unfold f
  have : 0  <  c * exp (-x/c) := mul_pos hc (exp_pos _)
  linarith
lemma f_lower (x : ℝ) : 1-c  ≤  f c x := by
  unfold f
  have := mul_nonneg hc.le (exp_pos (-x/c)).le
  linarith
lemma f_le_one {x : ℝ} (hx : 0 ≤ x) : f c x  ≤  1 := by
  unfold f
  have he : exp (-x/c)  ≤  1 := exp_le_one_iff.mpr (div_nonpos_of_nonpos_of_nonneg (neg_nonpos.mpr hx) hc.le)
  nlinarith [mul_nonneg hc.le (sub_nonneg.mpr he)]
lemma h_pos (τ x : ℝ) : 0 < h c τ x := by
  unfold h
  exact div_pos (mul_pos (f_pos hc hc1 _) (f_pos hc hc1 _)) (f_pos hc hc1 _)
lemma h_symm (τ x : ℝ) : h c τ (1-x)=h c τ x := by
  unfold h
  rw [show 1-(1-x)=x by ring, mul_comm]
lemma h_gap (τ x : ℝ) :
    (1-h c τ x)*f c τ =
       (1-c)*c*(1-exp (-(τ*x)/c))*(1-exp (-(τ*(1-x))/c)) := by
  have he : exp (-(τ*x)/c)*exp (-(τ*(1-x))/c) = exp (-τ/c) := by
    rw [← exp_add]
    congr 1
    ring
  unfold h
  field_simp [ne_of_gt (f_pos hc hc1 τ)]
  unfold f
  rw [← he]
  simp only [← neg_div]
  ring
lemma exp_defect_bound {y : ℝ} (hy : 0 ≤ y) :
    0  ≤  1-exp (-y) ∧ 1-exp (-y)  ≤  y := by
  constructor
  · exact sub_nonneg.mpr (exp_le_one_iff.mpr (neg_nonpos.mpr hy))
  · linarith [Real.add_one_le_exp (-y)]
lemma exp_defect_lower {x : ℝ} (hx : 0 ≤ x) (hx1 : x ≤ 1) :
    x/2  ≤  1-exp (-x/c) := by
  have hz : 0 ≤ x/c := div_nonneg hx hc.le
  have hh : (1+x/c)*exp (-(x/c))  ≤  1 := by
    calc
      _  ≤  exp (x/c)*exp (-(x/c)) := mul_le_mul_of_nonneg_right (by linarith [Real.add_one_le_exp (x/c)]) (exp_pos _).le
      _ = 1 := by rw [← exp_add]; simp
  have he : (1+x/c)*(1-exp (-(x/c))) ≥ x/c := by nlinarith
  have hp : 0  <  c+x := by linarith
  have hprod : x  ≤  (c+x)*(1-exp (-(x/c))) := by
    have := mul_le_mul_of_nonneg_left he hc.le
    field_simp [hc.ne'] at this
    nlinarith
  have hdef : 0 ≤ 1-exp (-(x/c)) := (exp_defect_bound hc hc1 hz).1
  have h2 : (c+x)*(1-exp (-(x/c)))  ≤  2*(1-exp (-(x/c))) :=
    mul_le_mul_of_nonneg_right (by linarith) hdef
  rw [neg_div] 
  linarith
lemma h_continuous (τ : ℝ) : Continuous (h c τ) := by
  unfold h f
  fun_prop
lemma h_upper {x : ℝ} (hx : 0 ≤ x) (hx2 : x ≤ 1/2) :
    h c 1 x  ≤  exp (-((1-c)*c/8)*x) := by
  have h1 := exp_defect_lower hc hc1 hx (by linarith)
  have h2 := exp_defect_lower hc hc1 (x:=1-x) (by linarith) (by linarith)
  have hd1 : 0 ≤ 1-exp (-x/c) := by linarith
  have hd2 : 1/4 ≤ 1-exp (-(1-x)/c) := by linarith
  have hr : x/8  ≤  (1-exp (-x/c))*(1-exp (-(1-x)/c)) := by
    nlinarith [mul_le_mul h1 hd2 (by norm_num : (0:ℝ) ≤ 1/4) hd1]
  have hg := h_gap hc hc1 1 x
  simp only [one_mul] at hg
  have hp : 0 ≤ (1-c)*c := mul_nonneg (by linarith) hc.le
  have hm := mul_le_mul_of_nonneg_left hr hp
  have hprod : (1-c)*c/8*x ≤ (1-h c 1 x)*f c 1 := by nlinarith
  have hnon : 0 ≤ 1-h c 1 x := by
    by_contra hneg
    have hh : 1-h c 1 x < 0 := lt_of_not_ge hneg
    have := mul_neg_of_neg_of_pos hh (f_pos hc hc1 1)
    nlinarith [mul_nonneg hp hx]
  have hcap := mul_le_mul_of_nonneg_left (f_le_one hc hc1 (x:=1) (by norm_num)) hnon
  have hl : h c 1 x  ≤  1-((1-c)*c/8)*x := by nlinarith
  linarith [Real.add_one_le_exp (-((1-c)*c/8)*x)]
lemma C_upper (d : ℕ) (hd : 0 < d) : C c d d  ≤  16/((1-c)*c) := by
  have hd' : (0:ℝ) < d := by exact_mod_cast hd
  let a := (1-c)*c/8*(d:ℝ)
  have ha : 0 < a := by dsimp [a]; exact mul_pos (div_pos (mul_pos (sub_pos.mpr hc1) hc) (by norm_num)) hd'
  let g := fun x : ℝ => h c 1 x^d
  have hg : Continuous g := (h_continuous hc hc1 1).pow _
  have he : Continuous (fun x : ℝ => exp (-a*x)) := by fun_prop
  have hle : (∫ x in (0:ℝ)..1/2, g x)  ≤  ∫ x in (0:ℝ)..1/2, exp (-a*x) := by
    apply intervalIntegral.integral_mono_on (by norm_num) (hg.intervalIntegrable _ _) (he.intervalIntegrable _ _)
    intro x hx
    have hb := pow_le_pow_left₀ (h_pos hc hc1 1 x).le (h_upper hc hc1 hx.1 hx.2) d
    rw [← Real.exp_nat_mul] at hb
    dsimp [g]
    convert hb using 1 <;> congr 1 <;> dsimp [a] <;> ring
  have hsplit : (∫ x in (0:ℝ)..1, g x) = 2*(∫ x in (0:ℝ)..1/2, g x) := by
    have hs := intervalIntegral.integral_comp_sub_left (a:=1/2) (b:=1) g 1
    have hsym : (fun x : ℝ => g (1-x)) = g := by
      funext x
      dsimp [g]
      rw [h_symm hc hc1]
    rw [hsym] at hs
    norm_num at hs
    have hadd := intervalIntegral.integral_add_adjacent_intervals (hg.intervalIntegrable (μ:=volume) (0:ℝ) (1/2)) (hg.intervalIntegrable (μ:=volume) (1/2) 1)
    linarith
  have hint : (∫ x in (0:ℝ)..1/2, exp (-a*x)) = (1-exp (-a/2))/a := by
    have hdv : ∀ x ∈ uIcc (0:ℝ) (1/2), HasDerivAt (fun x : ℝ => exp (-a*x)/(-a)) (exp (-a*x)) x := by
      intro x _
      have hs := ((Real.hasDerivAt_exp (-a*x)).comp x ((hasDerivAt_id x).const_mul (-a))).div_const (-a)
      convert hs using 1
      field_simp [ha.ne']
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hdv (he.intervalIntegrable _ _)]
    simp only [mul_zero, exp_zero]
    rw [show -a*(1/2)=-a/2 by ring]
    ring
  have hib : (∫ x in (0:ℝ)..1/2, exp (-a*x))  ≤  1/a := by
    rw [hint]
    exact (div_le_div_iff_of_pos_right ha).mpr (by linarith [exp_pos (-a/2)])
  have hI : (∫ x in (0:ℝ)..1, g x)  ≤  2/a := by
    rw [hsplit]
    calc
      _ ≤ 2*(1/a) := mul_le_mul_of_nonneg_left (hle.trans hib) (by norm_num)
      _ = 2/a := by ring
  unfold C
  rw [div_self hd'.ne']
  change (d:ℝ)*(∫ x in (0:ℝ)..1, g x)  ≤  _
  calc
    _  ≤  (d:ℝ)*(2/a) := mul_le_mul_of_nonneg_left hI hd'.le
    _ = 16/((1-c)*c) := by dsimp [a]; field_simp [hc.ne', (sub_ne_zero.mpr hc1.ne'), hd'.ne']; ring
lemma h_lower {m x : ℝ} (hm : 0 < m) (hx : 0 ≤ x) (hx1 : x ≤ 1) :
    1-1/(4*m^2)  ≤  h c (c/(2*m)) x := by
  let τ := c/(2*m)
  have hz1 : 0 ≤ τ*x/c := by dsimp[τ]; positivity
  have hz2 : 0 ≤ τ*(1-x)/c := div_nonneg (mul_nonneg (by dsimp [τ]; positivity) (sub_nonneg.mpr hx1)) hc.le
  obtain ⟨hn1, hb1⟩ := exp_defect_bound hc hc1 hz1
  obtain ⟨hn2, hb2⟩ := exp_defect_bound hc hc1 hz2
  rw [← neg_div] at hn1 hb1 hn2 hb2
  have hp := mul_le_mul hb1 hb2 hn2 hz1
  have hv1 : τ*x/c = x/(2*m) := by dsimp[τ]; field_simp <;> try ring
  have hv2 : τ*(1-x)/c = (1-x)/(2*m) := by dsimp[τ]; field_simp <;> try ring
  rw [hv1,hv2] at hp
  have hprod : (1-exp (-(τ*x)/c))*(1-exp (-(τ*(1-x))/c)) ≤ 1/(4*m^2) := by
    calc
      _  ≤  x/(2*m)*((1-x)/(2*m)) := hp
      _  ≤  1/(4*m^2) := by
        have hxx : x*(1-x) ≤ 1 := by nlinarith
        have hm2 : 0 < 4*m^2 := by positivity
        rw [show x/(2*m)*((1-x)/(2*m)) = x*(1-x)/(4*m^2) by ring]
        exact (div_le_div_iff_of_pos_right hm2).mpr hxx
  have hg := h_gap hc hc1 τ x
  have hf := f_lower hc hc1 τ
  have hr : (1-h c τ x)*f c τ  ≤  (1-c)*c*(1/(4*m^2)) := by
    rw [hg]
    convert mul_le_mul_of_nonneg_left hprod (show 0  ≤  (1-c)*c from mul_nonneg (by linarith) hc.le) using 1 <;> ring
  have ht : (1-c)*c*(1/(4*m^2))  ≤  f c τ*(1/(4*m^2)) := by
    have hc' : (1-c)*c ≤ f c τ := by
      nlinarith [mul_nonneg (show 0  ≤  1-c from sub_nonneg.mpr hc1.le) (show 0  ≤  1-c from sub_nonneg.mpr hc1.le)]
    exact mul_le_mul_of_nonneg_right hc' (by positivity)
  change 1-1/(4*m^2) ≤ h c τ x
  by_contra! hn
  have hlt : 1/(4*m^2) < 1-h c τ x := by linarith
  have hcon := mul_lt_mul_of_pos_right hlt (f_pos hc hc1 τ)
  rw [mul_comm (1/(4*m^2))] at hcon
  exact (not_lt_of_ge (hr.trans ht)) hcon

lemma C_lower (m : ℕ) (hm : 0 < m) : 3/4*(c*(m:ℝ)/2)  ≤  C c (m^2) (c*(m:ℝ)/2) := by
  have hm' : (0:ℝ) < m := by exact_mod_cast hm
  have hd : ((m^2:ℕ):ℝ) = (m:ℝ)^2 := by norm_num
  have ht : c*(m:ℝ)/2/((m^2:ℕ):ℝ) = c/(2*(m:ℝ)) := by rw [hd]; field_simp <;> try ring
  have hi : (∫ x in (0:ℝ)..1, (3/4:ℝ))  ≤  ∫ x in (0:ℝ)..1, h c (c/(2*(m:ℝ))) x^(m^2) := by
    apply intervalIntegral.integral_mono_on (by norm_num) (continuous_const.intervalIntegrable _ _) (((h_continuous hc hc1 _).pow _).intervalIntegrable _ _)
    intro x hx
    have hl := h_lower hc hc1 hm' hx.1 hx.2
    have hb := one_add_mul_sub_le_pow (a := h c (c/(2*(m:ℝ))) x) (by linarith [h_pos hc hc1 (c/(2*(m:ℝ))) x]) (m^2)
    have hh : ((m^2:ℕ):ℝ)*(1/(4*(m:ℝ)^2))=1/4 := by rw [hd]; field_simp <;> try ring
    have hmul := mul_le_mul_of_nonneg_left hl (show 0  ≤  ((m^2:ℕ):ℝ) from by positivity)
    linarith
  rw [intervalIntegral.integral_const] at hi
  norm_num at hi
  unfold C
  rw [ht, mul_comm (3/4:ℝ)]
  exact mul_le_mul_of_nonneg_left hi (by positivity)
lemma occupancy_eq_C (d : ℕ) (t : ℝ) (ht : 0 < t) : occupancy c d t=C c d t := by
  let g := fun s : ℝ => R c d s * R c d (t-s) / R c d t
  have hs := intervalIntegral.integral_comp_mul_left (a:=0) (b:=1) g ht.ne'
  have hl : (fun x : ℝ => g (t*x)) = fun x => h c (t/d) x^d := by
    funext x
    unfold g R h
    rw [div_pow, mul_pow]
    congr 2 <;> congr 1 <;> ring
  rw [hl] at hs
  simp only [mul_zero,mul_one,smul_eq_mul] at hs
  unfold occupancy C
  change (∫ x in (0:ℝ)..t, g x) = t * _
  rw [hs, ←mul_assoc, mul_inv_cancel₀ ht.ne', one_mul]
theorem occupancy_nonmonotone :
    ∃ d : ℕ, 0 < d ∧ ∃ t₁ t₂ : ℝ, 0 < t₁ ∧ t₁ < t₂ ∧ occupancy c d t₂  <  occupancy c d t₁ := by
  obtain ⟨m,hm⟩ := exists_nat_gt (max 2 (128/(3*(1-c)*c^2)))
  have hm2 : (2 : ℝ)  <  m := lt_of_le_of_lt (le_max_left _ _) hm
  have hm3 : 128/(3*(1-c)*c^2)  <  (m : ℝ) := lt_of_le_of_lt (le_max_right _ _) hm
  have hm' : 0 < m := by exact_mod_cast (show (0:ℝ) < m from by linarith)
  have hms : (0:ℝ) < m := by linarith
  have hd : 0 < m^2 := pow_pos hm' _
  have ht : 0 < c*(m:ℝ)/2 := by positivity
  have ht' : (c*(m:ℝ)/2) < (m^2:ℕ) := by
    push_cast
    nlinarith [mul_pos hms (show 0 < 2*(m:ℝ)-c from by linarith)]
  have hu := C_upper hc hc1 (m^2) hd
  have hl := C_lower hc hc1 m hm'
  have hgap : 16/((1-c)*c)  <  3/4*(c*(m:ℝ)/2) := by
    have h1 : 0  <  3*(1-c)*c^2 := mul_pos (mul_pos (by norm_num) (sub_pos.mpr hc1)) (pow_pos hc _)
    have h2 : 0  <  (1-c)*c := mul_pos (sub_pos.mpr hc1) hc
    have hh := (div_lt_iff₀ h1).mp hm3
    apply (div_lt_iff₀ h2).mpr
    nlinarith
  refine ⟨m^2,hd,c*(m:ℝ)/2,(m^2:ℕ),ht,ht',?_⟩
  rw [occupancy_eq_C hc hc1 _ _ (by exact_mod_cast hd), occupancy_eq_C hc hc1 _ _ ht]
  exact lt_of_le_of_lt hu (lt_of_lt_of_le hgap hl)
omit hc hc1 in
theorem source_alphabet_formula (p : ℝ) (hp : 1 < p) (x : ℝ) :
    f (1-1/p) x = 1/p+(1-1/p)*exp (-(p/(p-1))*x) := by
  unfold f
  have hp0 : p ≠ 0 := by linarith
  have hp1 : p-1 ≠ 0 := by linarith
  rw [show 1-(1-1/p)=1/p by ring]
  congr 2
  congr 1
  field_simp
  <;> ring
omit hc hc1 in
theorem alphabet_occupancy_nonmonotone (p : ℕ) (hp : 1 < p) :
    ∃ d : ℕ, 0 < d ∧ ∃ t₁ t₂ : ℝ, 0 < t₁ ∧ t₁ < t₂ ∧
       occupancy (1-1/(p:ℝ)) d t₂ < occupancy (1-1/(p:ℝ)) d t₁ := by
  have hp' : (1:ℝ) < p := by exact_mod_cast hp
  have hp0 : 0 < (p:ℝ) := by linarith
  have h0 : 0 < 1-1/(p:ℝ) := by
    apply sub_pos.mpr
    exact (div_lt_iff₀ hp0).mpr (by simpa using hp')
  have h1 : 1-1/(p:ℝ) < 1 := by
    have : 0 < 1/(p:ℝ) := by positivity
    linarith
  exact occupancy_nonmonotone h0 h1
lemma normalized_lamp_violation {r : ℝ → ℝ → ℝ} (q : ℝ) (hq : 0 < q)
    (d : ℕ) (t₁ t₂ : ℝ) (h₁ : 0 < t₁) (h₂ : t₁ < t₂)
    (hgap : occupancy c d t₂ < occupancy c d t₁)
    (K ε₀ : ℝ) (hK : 0 ≤ K) (hε₀ : 0 < ε₀)
    (herr : ∀ ε, 0 < ε → ε < ε₀ →
       |r ε t₁ - q*ε*occupancy c d t₁| ≤ K*ε^2 ∧
       |r ε t₂ - q*ε*occupancy c d t₂| ≤ K*ε^2) :
    ∃ ε : ℝ, 0 < ε ∧ ε < ε₀ ∧ r ε t₂ < r ε t₁ := by
  let g := q*(occupancy c d t₁ - occupancy c d t₂)
  have hg : 0 < g := mul_pos hq (sub_pos.mpr hgap)
  let ε := min (ε₀/2) (g/(4*(K+1)))
  have hk : 0 < K+1 := by linarith
  have he : 0 < ε := lt_min (by linarith) (div_pos hg (by positivity))
  have he0 : ε < ε₀ := lt_of_le_of_lt (min_le_left _ _) (by linarith)
  have heb : ε ≤ g/(4*(K+1)) := min_le_right _ _
  have hmul := (le_div_iff₀ (show 0 < 4*(K+1) by positivity)).mp heb
  have hsmall : 2*K*ε < g := by nlinarith [mul_nonneg hK he.le]
  have hquad := mul_lt_mul_of_pos_left hsmall he
  obtain ⟨hA,hB⟩ := herr ε he he0
  have hA' := (abs_le.mp hA).1
  have hB' := (abs_le.mp hB).2
  refine ⟨ε,he,he0,?_⟩
  dsimp [g] at hquad
  nlinarith
#print axioms source_alphabet_formula
#print axioms alphabet_occupancy_nonmonotone
#print axioms normalized_lamp_violation
#print axioms C_upper
#print axioms C_lower
#print axioms occupancy_eq_C
#print axioms occupancy_nonmonotone
end
end KuboHamming
