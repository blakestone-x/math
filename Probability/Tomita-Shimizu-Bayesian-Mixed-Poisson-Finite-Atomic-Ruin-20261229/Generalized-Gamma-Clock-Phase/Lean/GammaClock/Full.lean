import Mathlib.Tactic

namespace GammaClock

noncomputable def saddleF (t β r l : ℝ) : ℝ := t*l+β*r*l^r

theorem saddle_strict (t β r : ℝ) (ht : 0 ≤ t) (hβ : 0 < β) (hr : 0 < r) :
    StrictMonoOn (saddleF t β r) (Set.Ici 0) := by
  intro l hl u hu hlu
  have hl' : 0 ≤ l := hl
  have hp := Real.rpow_lt_rpow hl' hlu hr
  unfold saddleF
  nlinarith [mul_lt_mul_of_pos_left hp (mul_pos hβ hr),mul_le_mul_of_nonneg_left hlu.le ht]

theorem positive_power_root (a r : ℝ) (ha : 0 < a) (hr : 0 < r) :
    0 < a^(1/r) ∧ (a^(1/r))^r=a := by
  refine ⟨Real.rpow_pos_of_pos ha _,?_⟩
  rw [← Real.rpow_mul ha.le,div_mul_cancel₀ _ hr.ne',Real.rpow_one]

theorem saddle_unique (t β r n : ℝ) (ht : 0 ≤ t) (hβ : 0 < β) (hr : 0 < r) (hn : 0 < n) :
    ∃! l : ℝ, 0 < l ∧ saddleF t β r l=n := by
  let u := (n/(β*r))^(1/r)
  have hdiv : 0 < n/(β*r) := div_pos hn (mul_pos hβ hr)
  have hu := positive_power_root _ r hdiv hr
  change 0 < u ∧ u^r=n/(β*r) at hu
  have h0 : saddleF t β r 0=0 := by simp [saddleF,Real.zero_rpow hr.ne']
  have hU : n ≤ saddleF t β r u := by
    unfold saddleF
    rw [hu.2,mul_div_cancel₀ _ (mul_pos hβ hr).ne']
    linarith [mul_nonneg ht hu.1.le]
  have hcont : Continuous (saddleF t β r) :=
    (continuous_const.mul continuous_id).add (continuous_const.mul (Real.continuous_rpow_const hr.le))
  obtain ⟨l,hl,he⟩ := intermediate_value_Icc hu.1.le hcont.continuousOn
    (show n ∈ Set.Icc (saddleF t β r 0) (saddleF t β r u) from ⟨by rw [h0]; exact hn.le,hU⟩)
  have hlpos : 0 < l := by
    by_contra hh
    have hzero : l=0 := le_antisymm (le_of_not_gt hh) hl.1
    rw [hzero,h0] at he
    linarith
  refine ⟨l,⟨hlpos,he⟩,?_⟩
  intro v hv
  have hs := saddle_strict t β r ht hβ hr
  exact hs.injOn hv.1.le hlpos.le (hv.2.trans he.symm)

noncomputable def potential (a r x : ℝ) : ℝ :=
  a*(x-1)+(1-a)*(x^r-1)/r-Real.log x

theorem saddle_potential_strict (a r x : ℝ) (ha : 0 ≤ a) (ha' : a ≤ 1)
    (hr : 0 < r) (hx : 0 < x) :
    0 ≤ potential a r x ∧ (potential a r x=0 ↔ x=1) := by
  by_cases h : x=1
  · subst x
    simp [potential,Real.one_rpow]
  · have h1 := Real.log_lt_sub_one_of_pos hx h
    have hp : x^r≠1 := by
      intro he
      have he' : x^r=1^r := by simpa using he
      rcases lt_or_gt_of_ne h with hh|hh
      · exact ne_of_lt (Real.rpow_lt_rpow hx.le hh hr) he'
      · exact ne_of_gt (Real.rpow_lt_rpow (by norm_num) hh hr) he'
    have h2 := Real.log_lt_sub_one_of_pos (Real.rpow_pos_of_pos hx r) hp
    rw [Real.log_rpow hx] at h2
    have h2' : Real.log x<(x^r-1)/r := (lt_div_iff₀ hr).mpr (by linarith)
    have hpos : 0 < potential a r x := by
      unfold potential
      have he : a*(x-1)+(1-a)*(x^r-1)/r-Real.log x =
        a*((x-1)-Real.log x)+(1-a)*((x^r-1)/r-Real.log x) := by ring
      rw [he]
      by_cases ha0 : a=0
      · simp [ha0,sub_pos.mpr h2']
      · have hp' : 0 < a := lt_of_le_of_ne ha (Ne.symm ha0)
        exact add_pos_of_pos_of_nonneg (mul_pos hp' (sub_pos.mpr h1))
          (mul_nonneg (sub_nonneg.mpr ha') (sub_nonneg.mpr h2'.le))
    exact ⟨hpos.le,⟨fun hz => False.elim (hpos.ne' hz),fun hz => False.elim (h hz)⟩⟩

theorem phase_threshold (m r : ℝ) (hm : 1 < m) (hr : 1 < r) :
    (m/(m-1) < r ↔ r/(r-1) < m) ∧
      (r = m/(m-1) ↔ r/(r-1)=m) ∧
      (r < m/(m-1) ↔ m < r/(r-1)) := by
  have hm' : 0 < m-1 := by linarith
  have hr' : 0 < r-1 := by linarith
  constructor
  · rw [div_lt_iff₀ hm',div_lt_iff₀ hr']
    constructor <;> intro h <;> nlinarith
  constructor
  · rw [eq_div_iff hm'.ne',div_eq_iff hr'.ne']
    constructor <;> intro h <;> nlinarith
  · rw [lt_div_iff₀ hm',lt_div_iff₀ hr']
    constructor <;> intro h <;> nlinarith

theorem scaled_saddle (β r t l z : ℝ) (_hβ : 0 < β) (hr : 1 < r) (ht : 0 < t) (hl : 0 < l)
    (hz : z=l+β*r*l^r) :
    saddleF t β r (t^(1/(r-1))*l)=t^(r/(r-1))*z := by
  have he : 1+1/(r-1)=r/(r-1) := by
    field_simp [show r-1≠0 by linarith]
    ring
  have h1 : t*t^(1/(r-1))=t^(r/(r-1)) := by
    calc
      _ = t^(1:ℝ)*t^(1/(r-1)) := by rw [Real.rpow_one]
      _ = _ := by rw [← Real.rpow_add ht,he]
  have h2 : (t^(1/(r-1)))^r=t^(r/(r-1)) := by rw [← Real.rpow_mul ht.le]; congr 1; ring
  unfold saddleF
  rw [Real.mul_rpow (Real.rpow_pos_of_pos ht _).le hl.le,h2,← mul_assoc t,h1,hz]
  ring

theorem normalized_H (β r l z : ℝ) (hβ : 0 < β) (hr : 1 < r) (hl : 0 < l)
    (hz : z=l+β*r*l^r) :
    l/z=1/(1+β*r*l^(r-1)) := by
  have hr' : 0 < r := by linarith
  have hp : 0 < l^(r-1) := Real.rpow_pos_of_pos hl _
  have hpow : l^r=l*l^(r-1) := by
    calc
      _ = l^(1+(r-1)) := by congr 1; ring
      _ = _ := by rw [Real.rpow_add hl,Real.rpow_one]
  have hden : 0 < 1+β*r*l^(r-1) := by positivity
  rw [hz,hpow]
  rw [show l+β*r*(l*l^(r-1))=l*(1+β*r*l^(r-1)) by ring]
  field_simp

theorem H_strictly_decreasing (β r l u z w : ℝ)
    (hβ : 0 < β) (hr : 1 < r) (hl : 0 < l) (hlu : l < u)
    (hz : z=l+β*r*l^r) (hw : w=u+β*r*u^r) :
    u/w < l/z := by
  have hu := lt_trans hl hlu
  rw [normalized_H β r u w hβ hr hu hw,normalized_H β r l z hβ hr hl hz]
  apply one_div_lt_one_div_of_lt
  · positivity
  · have hh := Real.rpow_lt_rpow hl.le hlu (by linarith : 0 < r-1)
    have ht : 0 < β*r := by positivity
    linarith [mul_lt_mul_of_pos_left hh ht]

theorem supercritical_root (m p β r : ℝ)
    (hp : 0 < p) (hmp : p < m) (hβ : 0 < β) (hr : 1 < r) :
    let l := ((m/p-1)/(β*r))^(1/(r-1))
    let z := (m/p)*l
    0 < l ∧ z=l+β*r*l^r ∧ m*(l/z)=p := by
  let l := ((m/p-1)/(β*r))^(1/(r-1))
  let z := (m/p)*l
  have ha : 0 < (m/p-1)/(β*r) := by
    apply div_pos
    · have hh : 1 < m/p := (lt_div_iff₀ hp).mpr (by simpa using hmp)
      linarith
    · positivity
  have hl := positive_power_root _ (r-1) ha (by linarith)
  change 0 < l ∧ l^(r-1)=(m/p-1)/(β*r) at hl
  have hpow : l^r=l*l^(r-1) := by
    calc
      _ = l^(1+(r-1)) := by congr 1; ring
      _ = _ := by rw [Real.rpow_add hl.1,Real.rpow_one]
  have hβr : β*r≠0 := by positivity
  refine ⟨hl.1,?_,?_⟩
  · dsimp [z]
    change m/p*l=l+β*r*l^r
    rw [hpow,hl.2]
    field_simp
    ring
  · have hm : 0 < m := lt_trans hp hmp
    change m*(l/(m/p*l))=p
    field_simp [hl.1.ne']

/-- Critical inverse-clock coefficient, after replacing log T by log u / m. -/
theorem critical_inverse_coefficient (m a B d : ℝ)
    (hm : 0 < m) (ha : 0 < a) (hB : 0 < B) (hd : 0 < d) :
    let C := (m/a)^(1/m)*(B/m)^(1/(m*d))
    C^m/(m*(B/m)^(1/d))=1/a := by
  dsimp
  rw [Real.mul_rpow (Real.rpow_pos_of_pos (div_pos hm ha) _).le (Real.rpow_pos_of_pos (div_pos hB hm) _).le,
    ← Real.rpow_mul (div_nonneg hm.le ha.le),← Real.rpow_mul (div_nonneg hB.le hm.le)]
  rw [div_mul_cancel₀ _ hm.ne',Real.rpow_one]
  have he : 1/(m*d)*m=1/d := by field_simp
  rw [he]
  have hp : 0 < (B/m)^(1/d) := Real.rpow_pos_of_pos (div_pos hB hm) _
  field_simp [hp.ne']

/-- Supercritical inverse-clock coefficient. -/
theorem supercritical_inverse_coefficient (p a l : ℝ) (hp : 0 < p) (ha : 0 < a) (hl : 0 < l) :
    let C := (p/(a*l))^(1/p)
    (l/p)*C^p=1/a := by
  dsimp
  have hr := positive_power_root (p/(a*l)) p (by positivity) hp
  rw [hr.2]
  field_simp
#print axioms GammaClock.saddle_strict
#print axioms GammaClock.positive_power_root
#print axioms GammaClock.saddle_unique
#print axioms GammaClock.saddle_potential_strict
#print axioms GammaClock.phase_threshold
#print axioms GammaClock.scaled_saddle
#print axioms GammaClock.normalized_H
#print axioms GammaClock.H_strictly_decreasing
#print axioms GammaClock.supercritical_root
#print axioms GammaClock.critical_inverse_coefficient
#print axioms GammaClock.supercritical_inverse_coefficient

end GammaClock
