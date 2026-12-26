import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.Calculus.Deriv.Slope
import Mathlib.Order.Filter.Finite
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Tactic

namespace CappedEntropy
open scoped BigOperators
noncomputable section

def cap (a k r c : ℝ) : ℝ := a*k*Real.sqrt r*Real.sqrt c

def charge (a k k' r r' c c' : ℝ) : ℝ :=
  a*|k-k'|+(1+a/2)*(|r-r'|+|c-c'|)

theorem positive_sqrt_increment (r r' : ℝ) (hr : 0≤r) (hr' : 0≤r') :
    let x := max (Real.sqrt r-Real.sqrt r') 0
    0 ≤ x ∧ Real.sqrt r ≤ Real.sqrt r'+x ∧
      Real.sqrt r'*x ≤ |r-r'| ∧ x^2 ≤ |r-r'| := by
  dsimp
  have hs := Real.sqrt_nonneg r
  have hs' := Real.sqrt_nonneg r'
  have hs2 := Real.sq_sqrt hr
  have hs2' := Real.sq_sqrt hr'
  by_cases h : Real.sqrt r'≤Real.sqrt r
  · have hx : 0≤Real.sqrt r-Real.sqrt r' := sub_nonneg.mpr h
    have hrr : r'≤r := by nlinarith
    rw [max_eq_left hx,abs_of_nonneg (sub_nonneg.mpr hrr)]
    refine ⟨hx, by linarith, ?_, ?_⟩
    · nlinarith [mul_nonneg hs hx]
    · nlinarith [mul_nonneg hs' hx]
  · have hx : Real.sqrt r-Real.sqrt r'≤0 := by linarith
    rw [max_eq_right hx]
    refine ⟨le_refl _, by linarith, ?_, ?_⟩ <;> simp

theorem cap_le_kernel (a k r c : ℝ) (ha : 0≤a) (hk : 0≤k)
    (hr : r≤1) (hc : c≤1) : cap a k r c ≤ a*k := by
  have hs := Real.sqrt_nonneg r
  have ht := Real.sqrt_nonneg c
  have hs1 : Real.sqrt r ≤ 1 := by simpa using Real.sqrt_le_sqrt hr
  have ht1 : Real.sqrt c ≤ 1 := by simpa using Real.sqrt_le_sqrt hc
  unfold cap
  calc
    a*k*Real.sqrt r*Real.sqrt c ≤ a*k*1*1 :=
      mul_le_mul (mul_le_mul_of_nonneg_left hs1 (mul_nonneg ha hk)) ht1 ht (by positivity)
    _ = a*k := by ring

theorem charge_nonneg (a k k' r r' c c' : ℝ) (ha : 0≤a) :
    0 ≤ charge a k k' r r' c c' := by unfold charge; positivity

theorem charge_symm (a k k' r r' c c' : ℝ) :
    charge a k k' r r' c c'=charge a k' k r' r c' c := by
  unfold charge
  rw [abs_sub_comm k k',abs_sub_comm r r',abs_sub_comm c c']

theorem cap_blocked_difference (a k k' r r' c c' P Q : ℝ)
    (ha : 0≤a) (hk : 0≤k) (hk' : 0≤k') (hk'1 : k'≤1)
    (hr : 0≤r) (hr' : 0≤r') (hc : 0≤c) (hc' : 0≤c')
    (hr1 : r≤1) (hc1 : c≤1)
    (hPr : P≤r) (hPc : P≤c)
    (hQr : Q≤r') (hQc : Q≤c')
    (hPcap : P≤cap a k r c) (hQcap : Q=cap a k' r' c') :
    P-Q ≤ charge a k k' r r' c c' := by
  have hA : 0≤a*|k-k'| := by positivity
  have hcoef : 0≤1+a/2 := by positivity
  by_cases hrz : r'=0
  · have hQ : Q=0 := by rw [hQcap,hrz]; simp [cap]
    unfold charge
    rw [hrz,hQ,sub_zero,sub_zero,abs_of_nonneg hr]
    nlinarith [abs_nonneg (c-c'),mul_nonneg ha hr,
      mul_nonneg hcoef (abs_nonneg (c-c'))]
  by_cases hcz : c'=0
  · have hQ : Q=0 := by rw [hQcap,hcz]; simp [cap]
    unfold charge
    rw [hcz,hQ,sub_zero,sub_zero,abs_of_nonneg hc]
    nlinarith [abs_nonneg (r-r'),mul_nonneg ha hc,
      mul_nonneg hcoef (abs_nonneg (r-r'))]
  have hsr := Real.sqrt_nonneg r
  have hsc := Real.sqrt_nonneg c
  have hsrp := Real.sqrt_pos.2 (lt_of_le_of_ne hr' (Ne.symm hrz))
  have hscp := Real.sqrt_pos.2 (lt_of_le_of_ne hc' (Ne.symm hcz))
  have hsr1 : Real.sqrt r ≤ 1 := by simpa using Real.sqrt_le_sqrt hr1
  have hsc1 : Real.sqrt c ≤ 1 := by simpa using Real.sqrt_le_sqrt hc1
  have hd1 : a*k'*Real.sqrt c' ≤ Real.sqrt r' := by
    apply le_of_mul_le_mul_right _ hsrp
    rw [Real.mul_self_sqrt hr']
    calc
      a*k'*Real.sqrt c'*Real.sqrt r' = Q := by rw [hQcap]; unfold cap; ring
      _ ≤ r' := hQr
  have hd2 : a*k'*Real.sqrt r' ≤ Real.sqrt c' := by
    apply le_of_mul_le_mul_right _ hscp
    rw [Real.mul_self_sqrt hc']
    calc
      a*k'*Real.sqrt r'*Real.sqrt c'=Q := hQcap.symm
      _ ≤ c' := hQc
  let x := max (Real.sqrt r-Real.sqrt r') 0
  let y := max (Real.sqrt c-Real.sqrt c') 0
  obtain ⟨hx,hx1,hx2,hx3⟩ := positive_sqrt_increment r r' hr hr'
  obtain ⟨hy,hy1,hy2,hy3⟩ := positive_sqrt_increment c c' hc hc'
  change 0≤x at hx
  change Real.sqrt r ≤ Real.sqrt r'+x at hx1
  change Real.sqrt r'*x≤|r-r'| at hx2
  change x^2≤|r-r'| at hx3
  change 0≤y at hy
  change Real.sqrt c ≤ Real.sqrt c'+y at hy1
  change Real.sqrt c'*y≤|c-c'| at hy2
  change y^2≤|c-c'| at hy3
  have hprod : Real.sqrt r*Real.sqrt c ≤ (Real.sqrt r'+x)*(Real.sqrt c'+y) :=
    mul_le_mul hx1 hy1 hsc (by positivity)
  have hlin1 : a*k'*Real.sqrt c'*x≤|r-r'| :=
    (mul_le_mul_of_nonneg_right hd1 hx).trans hx2
  have hlin2 : a*k'*Real.sqrt r'*y≤|c-c'| :=
    (mul_le_mul_of_nonneg_right hd2 hy).trans hy2
  have hcross : a*k'*x*y≤a/2*(|r-r'|+|c-c'|) := by
    have hxy : 2*x*y ≤ |r-r'|+|c-c'| := by nlinarith [sq_nonneg (x-y)]
    have h1 := mul_le_mul_of_nonneg_left hk'1 ha
    have h2 := mul_le_mul_of_nonneg_right h1 (mul_nonneg hx hy)
    have h3 := mul_le_mul_of_nonneg_left hxy ha
    nlinarith
  have hδ : a*k*Real.sqrt r*Real.sqrt c-a*k'*Real.sqrt r*Real.sqrt c ≤ a*|k-k'| := by
    have hprod0 : 0≤Real.sqrt r*Real.sqrt c := by positivity
    have hprod1 : Real.sqrt r*Real.sqrt c≤1 := by nlinarith [mul_le_mul hsr1 hsc1 hsc (by norm_num : (0:ℝ)≤1)]
    have h1 := mul_le_mul_of_nonneg_left (le_abs_self (k-k')) ha
    have h2 := mul_le_mul_of_nonneg_right h1 hprod0
    have h3 := mul_le_mul_of_nonneg_left hprod1 hA
    linarith [show a*k*Real.sqrt r*Real.sqrt c-a*k'*Real.sqrt r*Real.sqrt c = a*(k-k')*(Real.sqrt r*Real.sqrt c) by ring]
  have hprod' := mul_le_mul_of_nonneg_left hprod (mul_nonneg ha hk')
  unfold cap at hPcap hQcap
  unfold charge
  linarith [show a*k'*((Real.sqrt r'+x)*(Real.sqrt c'+y)) =
    a*k'*Real.sqrt r'*Real.sqrt c'+a*k'*Real.sqrt c'*x+a*k'*Real.sqrt r'*y+a*k'*x*y by ring]

theorem favorable_edge (a k k' P Q : ℝ)
    (ha : 0≤a) (hk : 0<k) (hk' : 0<k')
    (hP : 0<P) (hQ : 0<Q) (hPQ : Q≤P)
    (hcap : P≤a*k) (hlog : Real.log (P/Q)≤Real.log (k/k')) :
    P-Q ≤ a*|k-k'| := by
  have hrat := (Real.log_le_log_iff (div_pos hP hQ) (div_pos hk hk')).1 hlog
  have hmul : P*k'≤k*Q := by
    rcases (div_le_div_iff₀ hQ hk').1 hrat with h
    exact h
  have hkk : k'≤k := by nlinarith [mul_le_mul_of_nonneg_left hPQ hk.le]
  have ht : 0≤1-k'/k := by
    apply sub_nonneg.mpr
    exact (div_le_iff₀ hk).2 (by simpa using hkk)
  have hQ' : P*(k'/k)≤Q := by
    rw [← mul_div_assoc,div_le_iff₀ hk]
    nlinarith
  rw [abs_of_nonneg (sub_nonneg.mpr hkk)]
  calc
    P-Q≤P*(1-k'/k) := by nlinarith [show P*(1-k'/k)=P-P*(k'/k) by ring]
    _ ≤ (a*k)*(1-k'/k) := mul_le_mul_of_nonneg_right hcap ht
    _ = a*(k-k') := by field_simp


def signDir (P Q : ℝ) : ℝ := if Q<P then 1 else -1

theorem signDir_swap (P Q : ℝ) (h : P≠Q) :
    signDir Q P = -signDir P Q := by
  rcases lt_or_gt_of_ne h with hh|hh <;> simp [signDir,hh,not_lt_of_ge hh.le]

theorem oriented_favorable_edge (a k k' P Q : ℝ)
    (ha : 0≤a) (hk : 0<k) (hk' : 0<k')
    (hP : 0<P) (hQ : 0<Q) (hPQ : P≠Q)
    (hcap : P≤a*k) (hcap' : Q≤a*k')
    (hlog : signDir P Q*Real.log (P/Q)≤signDir P Q*Real.log (k/k')) :
    |P-Q| ≤ a*|k-k'| := by
  rcases lt_or_gt_of_ne hPQ with hh|hh
  · simp [signDir,not_lt_of_ge hh.le] at hlog
    rw [abs_of_nonpos (sub_nonpos.mpr hh.le),abs_sub_comm k k']
    have hlog' : Real.log (Q/P)≤Real.log (k'/k) := by
      rw [Real.log_div hQ.ne' hP.ne',Real.log_div hk'.ne' hk.ne']
      rw [Real.log_div hP.ne' hQ.ne',Real.log_div hk.ne' hk'.ne'] at hlog
      linarith
    linarith [favorable_edge a k' k Q P ha hk' hk hQ hP hh.le hcap' hlog']
  · simp [signDir,hh] at hlog
    rw [abs_of_nonneg (sub_nonneg.mpr hh.le)]
    exact favorable_edge a k k' P Q ha hk hk' hP hQ hh.le hcap hlog

theorem favorable_cycle_exists_edge {E : Type*} (S : Finset E) (hS : S.Nonempty)
    (a : ℝ) (ha : 0≤a) (K K' P Q : E→ℝ)
    (hK : ∀ e∈S, 0<K e) (hK' : ∀ e∈S, 0<K' e)
    (hP : ∀ e∈S, 0<P e) (hQ : ∀ e∈S, 0<Q e)
    (hdiff : ∀ e∈S,P e≠Q e)
    (hPcap : ∀ e∈S,P e≤a*K e) (hQcap : ∀ e∈S,Q e≤a*K' e)
    (hfirstP : ∑ e∈S, signDir (P e) (Q e)*Real.log (P e/K e) ≤ 0)
    (hfirstQ : 0 ≤ ∑ e∈S, signDir (P e) (Q e)*Real.log (Q e/K' e)) :
    ∃ e∈S, |P e-Q e|≤a*|K e-K' e| := by
  have hsum : (∑ e∈S, signDir (P e) (Q e)*Real.log (P e/Q e)) ≤
      ∑ e∈S, signDir (P e) (Q e)*Real.log (K e/K' e) := by
    have he : (∑ e∈S, signDir (P e) (Q e)*Real.log (P e/Q e))-
        (∑ e∈S, signDir (P e) (Q e)*Real.log (K e/K' e)) =
        (∑ e∈S, signDir (P e) (Q e)*Real.log (P e/K e))-
        (∑ e∈S, signDir (P e) (Q e)*Real.log (Q e/K' e)) := by
      rw [←Finset.sum_sub_distrib,←Finset.sum_sub_distrib]
      apply Finset.sum_congr rfl
      intro e he
      rw [Real.log_div (hP e he).ne' (hQ e he).ne',Real.log_div (hK e he).ne' (hK' e he).ne',
        Real.log_div (hP e he).ne' (hK e he).ne',Real.log_div (hQ e he).ne' (hK' e he).ne']
      ring
    linarith
  have hfav : ∃ e∈S, signDir (P e) (Q e)*Real.log (P e/Q e)≤
      signDir (P e) (Q e)*Real.log (K e/K' e) := by
    by_contra hn
    push Not at hn
    have hstrict := Finset.sum_lt_sum_of_nonempty hS hn
    linarith
  obtain ⟨e,he,h⟩:=hfav
  exact ⟨e,he,oriented_favorable_edge a (K e) (K' e) (P e) (Q e)
    ha (hK e he) (hK' e he) (hP e he) (hQ e he) (hdiff e he)
    (hPcap e he) (hQcap e he) h⟩

structure Edge where
  k : ℝ
  k' : ℝ
  r : ℝ
  r' : ℝ
  c : ℝ
  c' : ℝ
  P : ℝ
  Q : ℝ

structure Admissible (a : ℝ) (e : Edge) : Prop where
  k0 : 0≤e.k
  k1 : e.k≤1
  k'0 : 0≤e.k'
  k'1 : e.k'≤1
  r0 : 0≤e.r
  r1 : e.r≤1
  r'0 : 0≤e.r'
  r'1 : e.r'≤1
  c0 : 0≤e.c
  c1 : e.c≤1
  c'0 : 0≤e.c'
  c'1 : e.c'≤1
  P0 : 0≤e.P
  Q0 : 0≤e.Q
  Pr : e.P≤e.r
  Pc : e.P≤e.c
  Qr : e.Q≤e.r'
  Qc : e.Q≤e.c'
  Pcap : e.P≤cap a e.k e.r e.c
  Qcap : e.Q≤cap a e.k' e.r' e.c'

def cheap (a : ℝ) (e : Edge) : Prop :=
  |e.P-e.Q|≤charge a e.k e.k' e.r e.r' e.c e.c'

def blocked (a : ℝ) (e : Edge) : Prop :=
  (e.Q<e.P ∧ e.Q=cap a e.k' e.r' e.c') ∨
  (e.P<e.Q ∧ e.P=cap a e.k e.r e.c)

theorem zero_kernel_cheap (a : ℝ) (e : Edge)
    (ha : 0≤a) (he : Admissible a e) (hk : e.k=0 ∨ e.k'=0) : cheap a e := by
  have hP := he.Pcap.trans (cap_le_kernel a e.k e.r e.c ha he.k0 he.r1 he.c1)
  have hQ := he.Qcap.trans (cap_le_kernel a e.k' e.r' e.c' ha he.k'0 he.r'1 he.c'1)
  have hnon : 0≤(1+a/2)*(|e.r-e.r'|+|e.c-e.c'|) := by positivity
  rcases hk with hk|hk
  · have hz : e.P=0 := by rw [hk,mul_zero] at hP; linarith [he.P0]
    unfold cheap charge
    simp only [hz,hk,zero_sub,abs_neg,abs_of_nonneg he.Q0,abs_of_nonneg he.k'0]
    linarith
  · have hz : e.Q=0 := by rw [hk,mul_zero] at hQ; linarith [he.Q0]
    unfold cheap charge
    simp only [hz,hk,sub_zero,abs_of_nonneg he.P0,abs_of_nonneg he.k0]
    linarith

theorem blocked_cheap (a : ℝ) (e : Edge) (ha : 0≤a) (he : Admissible a e)
    (hb : blocked a e) : cheap a e := by
  rcases hb with ⟨h,hcap⟩|⟨h,hcap⟩
  · unfold cheap
    rw [abs_of_nonneg (sub_nonneg.mpr h.le)]
    exact cap_blocked_difference a e.k e.k' e.r e.r' e.c e.c' e.P e.Q ha
      he.k0 he.k'0 he.k'1 he.r0 he.r'0 he.c0 he.c'0 he.r1 he.c1
      he.Pr he.Pc he.Qr he.Qc he.Pcap hcap
  · unfold cheap
    rw [abs_sub_comm e.P e.Q,abs_of_nonneg (sub_nonneg.mpr h.le),charge_symm]
    exact cap_blocked_difference a e.k' e.k e.r' e.r e.c' e.c e.Q e.P ha
      he.k'0 he.k0 he.k1 he.r'0 he.r0 he.c'0 he.c0 he.r'1 he.c'1
      he.Qr he.Qc he.Pr he.Pc he.Qcap hcap

/-- Actual caps and cheap edges: along an oriented candidate cycle, either
there is a cheap blocked/zero-kernel edge, or the positive entropy
directional optimality inequalities force a cheap edge. The passage from
an optimizer to the displayed positive directional inequalities is explicit. -/
theorem capped_cycle_has_cheap_edge (a : ℝ) (ha : 0≤a)
    {E : Type*} (S : Finset E) (hS : S.Nonempty) (f : E→Edge)
    (hadm : ∀ e∈S, Admissible a (f e))
    (hdiff : ∀ e∈S,(f e).P≠(f e).Q)
    (hpos : (∀ e∈S, ¬blocked a (f e) ∧ 0<(f e).k ∧ 0<(f e).k') →
      ∀ e∈S, 0<(f e).P ∧ 0<(f e).Q)
    (hfirstP : (∀ e∈S, ¬blocked a (f e) ∧ 0<(f e).k ∧ 0<(f e).k') →
       ∑ e∈S, signDir (f e).P (f e).Q * Real.log ((f e).P/(f e).k) ≤ 0)
    (hfirstQ : (∀ e∈S, ¬blocked a (f e) ∧ 0<(f e).k ∧ 0<(f e).k') →
        0 ≤ ∑ e∈S, signDir (f e).P (f e).Q * Real.log ((f e).Q/(f e).k')) :
    ∃ e∈S, cheap a (f e) := by
  by_contra hn
  push Not at hn
  have hgood : ∀ e∈S, ¬blocked a (f e) ∧ 0<(f e).k ∧ 0<(f e).k' := by
    intro e he
    have h := hadm e he
    refine ⟨fun hb=>hn e he (blocked_cheap a (f e) ha h hb),?_,?_⟩
    · exact lt_of_le_of_ne h.k0 (fun hh=>hn e he (zero_kernel_cheap a (f e) ha h (Or.inl hh.symm)))
    · exact lt_of_le_of_ne h.k'0 (fun hh=>hn e he (zero_kernel_cheap a (f e) ha h (Or.inr hh.symm)))
  obtain ⟨e,he,h⟩ := favorable_cycle_exists_edge S hS a ha
    (fun e=>(f e).k) (fun e=>(f e).k') (fun e=>(f e).P) (fun e=>(f e).Q)
    (fun e he=>(hgood e he).2.1) (fun e he=>(hgood e he).2.2)
    (fun e he=>(hpos hgood e he).1) (fun e he=>(hpos hgood e he).2)
    hdiff
    (fun e he=>(hadm e he).Pcap.trans (cap_le_kernel a _ _ _ ha (hadm e he).k0 (hadm e he).r1 (hadm e he).c1))
    (fun e he=>(hadm e he).Qcap.trans (cap_le_kernel a _ _ _ ha (hadm e he).k'0 (hadm e he).r'1 (hadm e he).c'1))
    (hfirstP hgood) (hfirstQ hgood)
  apply hn e he
  unfold cheap charge
  have hh : 0≤(1+a/2)*(|(f e).r-(f e).r'|+|(f e).c-(f e).c'|) := by positivity
  linarith


open Filter Set Topology

def entropy (k z : ℝ) : ℝ := z*Real.log (z/k)

theorem entropy_formula (k z : ℝ) (hk : k≠0) :
    entropy k z=z*(Real.log z-Real.log k) := by
  by_cases hz : z=0
  · simp [entropy,hz]
  · simp [entropy,Real.log_div hz hk]

theorem entropy_derivative (k z : ℝ) (hk : 0<k) (hz : 0<z) :
    HasDerivAt (entropy k) (Real.log (z/k)+1) z := by
  have h := (hasDerivAt_id z).mul ((Real.hasDerivAt_log hz.ne').sub_const (Real.log k))
  convert h using 1
  · funext u
    exact entropy_formula k u hk.ne'
  · rw [Real.log_div hz.ne' hk.ne']
    simp only [id_eq]
    field_simp
    <;> ring

theorem entropy_linear_derivative (k z d : ℝ) (hk : 0<k) (hz : 0<z) :
    HasDerivAt (fun t : ℝ=>entropy k (z+t*d)) ((Real.log (z/k)+1)*d) 0 := by
  have hlin : HasDerivAt (fun t : ℝ=>z+t*d) d 0 := by
    simpa using ((hasDerivAt_id (0:ℝ)).mul_const d).const_add z
  have hh := (entropy_derivative k z hk hz)
  have hzero : z+0*d=z := by ring
  rw [←hzero] at hh
  simpa only [Function.comp_def,zero_mul,add_zero] using hh.comp 0 hlin

theorem derivative_nonneg_right (f : ℝ→ℝ) (d : ℝ)
    (hderiv : HasDerivAt f d 0)
    (hmin : ∀ᶠ t in 𝓝[>] (0:ℝ), f 0≤f t) : 0≤d := by
  apply ge_of_tendsto hderiv.tendsto_slope_zero_right
  filter_upwards [hmin,self_mem_nhdsWithin] with t ht hpos
  have h : 0<t := hpos
  simp only [zero_add,smul_eq_mul]
  exact mul_nonneg (inv_nonneg.mpr h.le) (sub_nonneg.mpr ht)

theorem entropy_cycle_directional_nonnegative {E : Type*} (S : Finset E)
    (K P d : E→ℝ) (hK : ∀ e∈S,0<K e) (hP : ∀ e∈S,0<P e)
    (hbalance : ∑ e∈S,d e=0)
    (hmin : ∀ᶠ t in 𝓝[>] (0:ℝ), (∑ e∈S,entropy (K e) (P e))≤
      ∑ e∈S,entropy (K e) (P e+t*d e)) :
    0≤∑ e∈S,d e *Real.log (P e/K e) := by
  have hd : HasDerivAt (fun t : ℝ=>∑ e∈S,entropy (K e) (P e+t*d e))
      (∑ e∈S,(Real.log (P e/K e)+1)*d e) 0 :=
    HasDerivAt.fun_sum (fun e he=>entropy_linear_derivative _ _ _ (hK e he) (hP e he))
  have h := derivative_nonneg_right _ _ hd (by simpa using hmin)
  simp only [add_mul,one_mul,Finset.sum_add_distrib,hbalance,add_zero] at h
  simpa only [mul_comm] using h


def entropySlope (k z d t : ℝ) : ℝ := t⁻¹*(entropy k (z+t*d)-entropy k z)

theorem entropySlope_tendsto (k z d : ℝ) (hk : 0<k) (hz : 0<z) :
    Tendsto (entropySlope k z d) (𝓝[>] (0:ℝ)) (𝓝 ((Real.log (z/k)+1)*d)) := by
  simpa [entropySlope,smul_eq_mul] using
    (entropy_linear_derivative k z d hk hz).tendsto_slope_zero_right

theorem zero_entropySlope_atBot (k : ℝ) (hk : 0<k) :
    Tendsto (entropySlope k 0 1) (𝓝[>] (0:ℝ)) atBot := by
  have heq : ∀ᶠ t in 𝓝[>] (0:ℝ), entropySlope k 0 1 t=Real.log t-Real.log k := by
    filter_upwards [self_mem_nhdsWithin] with t ht
    have hp : 0<t := ht
    simp only [entropySlope,entropy,mul_one,zero_add,zero_mul,sub_zero]
    rw [Real.log_div hp.ne' hk.ne',←mul_assoc,inv_mul_cancel₀ hp.ne',one_mul]
  rw [tendsto_congr' heq]
  simp only [sub_eq_add_neg]
  exact tendsto_atBot_add_const_right _ _ Real.tendsto_log_nhdsGT_zero

theorem entropySlope_eventual_upper (k z d : ℝ)
    (hk : 0<k) (hz : 0≤z) (hd : z=0→d=1) :
    ∀ᶠ t in 𝓝[>] (0:ℝ),
      entropySlope k z d t ≤ if z=0 then 0 else |(Real.log (z/k)+1)*d|+1 := by
  by_cases he : z=0
  · rw [if_pos he,he,hd he]
    exact (tendsto_atBot.1 (zero_entropySlope_atBot k hk)) 0
  · rw [if_neg he]
    have hp : 0<z := lt_of_le_of_ne hz (Ne.symm he)
    have hl := entropySlope_tendsto k z d hk hp
    have hbound : (Real.log (z/k)+1)*d < |(Real.log (z/k)+1)*d|+1 :=
      by linarith [le_abs_self ((Real.log (z/k)+1)*d)]
    exact (hl.eventually (gt_mem_nhds hbound)).mono (fun t ht=>le_of_lt ht)

/-- The finite entropy right-local minimum cannot have a zero coordinate
that increases along a feasible direction, if no other zero decreases.
This captures the h log h domination at the nonsmooth boundary. -/
theorem entropy_right_min_positive {E : Type*} (S : Finset E)
    (K P d : E→ℝ) (hK : ∀ e∈S,0<K e) (hP : ∀ e∈S,0≤P e)
    (hdir : ∀ e∈S, P e=0→d e=1)
    (hmin : ∀ᶠ t in 𝓝[>] (0:ℝ), (∑ e∈S,entropy (K e) (P e))≤
      ∑ e∈S,entropy (K e) (P e+t*d e)) :
    ∀ e∈S,0<P e := by
  classical
  intro e0 he
  by_contra hn
  have hz : P e0=0 := le_antisymm (not_lt.mp hn) (hP e0 he)
  let B : E→ℝ := fun e=>if P e=0 then 0 else |(Real.log (P e/K e)+1)*d e|+1
  have hB0 : B e0=0 := by simp [B,hz]
  have hB : ∀ᶠ t in 𝓝[>] (0:ℝ), ∀ e∈S,entropySlope (K e) (P e) (d e) t≤B e :=
    (Finset.eventually_all S).2 (fun e he=>entropySlope_eventual_upper _ _ _ (hK e he) (hP e he) (hdir e he))
  have hzero : ∀ᶠ t in 𝓝[>] (0:ℝ), entropySlope (K e0) (P e0) (d e0) t ≤
      -(∑ e∈S.erase e0,B e)-1 := by
    rw [hz,hdir e0 he hz]
    exact (tendsto_atBot.1 (zero_entropySlope_atBot _ (hK e0 he))) _
  have hfalse : ∀ᶠ t in 𝓝[>] (0:ℝ), False := by
    filter_upwards [hB,hzero,hmin,self_mem_nhdsWithin] with t hB hzero hmin ht
    have hp : 0<t := ht
    have hre : ∑ e∈S,entropySlope (K e) (P e) (d e) t =
        t⁻¹*((∑ e∈S,entropy (K e) (P e+t*d e))-(∑ e∈S,entropy (K e) (P e))) := by
      simp [entropySlope,mul_sub,Finset.mul_sum,Finset.sum_sub_distrib]
    have hnon : 0≤∑ e∈S,entropySlope (K e) (P e) (d e) t := by
      rw [hre]
      exact mul_nonneg (inv_nonneg.mpr hp.le) (sub_nonneg.mpr hmin)
    have hsum : (∑ e∈S.erase e0,entropySlope (K e) (P e) (d e) t)≤∑ e∈S.erase e0,B e :=
      Finset.sum_le_sum (fun e he=>hB e (Finset.mem_of_mem_erase he))
    rw [←Finset.sum_erase_add _ _ he] at hnon
    linarith
  exact (NeBot.ne (inferInstance : NeBot (𝓝[>] (0:ℝ)))) (eventually_false_iff_eq_bot.mp hfalse)


/-- Feasibility of the genuine inward two-plan perturbation for every
sufficiently small positive step, even when the larger entry is saturated. -/
theorem unblocked_eventually_feasible (a : ℝ) (e : Edge)
    (he : Admissible a e) (hd : e.P≠e.Q) (hb : ¬blocked a e) :
    ∀ᶠ t in 𝓝[>] (0:ℝ),
      (0≤e.P+t*(-signDir e.P e.Q) ∧ e.P+t*(-signDir e.P e.Q)≤cap a e.k e.r e.c) ∧
      (0≤e.Q+t*signDir e.P e.Q ∧ e.Q+t*signDir e.P e.Q≤cap a e.k' e.r' e.c') := by
  rcases lt_or_gt_of_ne hd with h|h
  · have hnot : e.P≠cap a e.k e.r e.c := fun heq=>hb (Or.inr ⟨h,heq⟩)
    have hslack : 0<cap a e.k e.r e.c-e.P := sub_pos.mpr (lt_of_le_of_ne he.Pcap hnot)
    have hQpos : 0<e.Q := lt_of_le_of_lt he.P0 h
    have hsm : ∀ᶠ t in 𝓝[>] (0:ℝ), t<min (cap a e.k e.r e.c-e.P) e.Q :=
      mem_nhdsWithin_of_mem_nhds (Iio_mem_nhds (lt_min hslack hQpos))
    filter_upwards [hsm,self_mem_nhdsWithin] with t ht htp
    have ht' : t<cap a e.k e.r e.c-e.P ∧ t<e.Q := lt_min_iff.mp ht
    have hp : 0<t := htp
    simp only [signDir,not_lt_of_ge h.le,if_false,neg_neg,mul_one,mul_neg,add_neg]
    exact ⟨⟨by linarith [he.P0],by linarith [ht'.1]⟩,⟨by linarith [ht'.2],by linarith [he.Qcap]⟩⟩
  · have hnot : e.Q≠cap a e.k' e.r' e.c' := fun heq=>hb (Or.inl ⟨h,heq⟩)
    have hslack : 0<cap a e.k' e.r' e.c'-e.Q := sub_pos.mpr (lt_of_le_of_ne he.Qcap hnot)
    have hPpos : 0<e.P := lt_of_le_of_lt he.Q0 h
    have hsm : ∀ᶠ t in 𝓝[>] (0:ℝ), t<min e.P (cap a e.k' e.r' e.c'-e.Q) :=
      mem_nhdsWithin_of_mem_nhds (Iio_mem_nhds (lt_min hPpos hslack))
    filter_upwards [hsm,self_mem_nhdsWithin] with t ht htp
    have ht' : t<e.P ∧ t<cap a e.k' e.r' e.c'-e.Q := lt_min_iff.mp ht
    have hp : 0<t := htp
    simp only [signDir,h,if_true,mul_one,mul_neg,add_neg]
    exact ⟨⟨by linarith [ht'.1],by linarith [he.Pcap]⟩,⟨by linarith [he.Q0],by linarith [ht'.2]⟩⟩

/-- Local finite entropy problem with exact linear conservation constraints.
For a transportation cycle take each row/column incidence as a constraint. -/
def Conserves {E V : Type*} (S : Finset E) (A : E→V→ℝ) (x y : E→ℝ) : Prop :=
  ∀ v, (∑ e∈S,A e v*x e)=(∑ e∈S,A e v*y e)

def Minimizes {E V : Type*} (S : Finset E) (A : E→V→ℝ) (K C x : E→ℝ) : Prop :=
  ∀ y : E→ℝ, (∀ e∈S,0≤y e∧y e≤C e) → Conserves S A y x →
    (∑ e∈S,entropy (K e) (x e))≤(∑ e∈S,entropy (K e) (y e))

theorem conserved_direction {E V : Type*} (S : Finset E) (A : E→V→ℝ)
    (x d : E→ℝ) (h : ∀ v,∑ e∈S,A e v*d e=0) (t : ℝ) :
    Conserves S A (fun e=>x e+t*d e) x := by
  intro v
  simp only [mul_add,Finset.sum_add_distrib]
  have hh : (∑ e∈S,A e v*(t*d e))=0 := by
    calc
      (∑ e∈S,A e v*(t*d e)) = ∑ e∈S, t*(A e v*d e) :=
        Finset.sum_congr rfl (fun _ _=>by ring)
      _ = 0 := by rw [←Finset.mul_sum,h v,mul_zero]
  rw [hh,add_zero]

/-- Full actual cheap-edge obstruction for two local entropy minimizers
on a signed cycle, with no first-order or positive-entry hypotheses.
Linear conservation and zero total signed flow express actual cycle balance. -/
theorem capped_optimizer_cycle_has_cheap_edge {E V : Type*} (a : ℝ) (ha : 0≤a)
    (S : Finset E) (hS : S.Nonempty) (f : E→Edge) (A : E→V→ℝ)
    (hadm : ∀ e∈S,Admissible a (f e))
    (hdiff : ∀ e∈S,(f e).P≠(f e).Q)
    (hsign : ∀ v,∑ e∈S,A e v*signDir (f e).P (f e).Q=0)
    (htotal : ∑ e∈S,signDir (f e).P (f e).Q=0)
    (hminP : Minimizes S A (fun e=>(f e).k) (fun e=>cap a (f e).k (f e).r (f e).c)
      (fun e=>(f e).P))
    (hminQ : Minimizes S A (fun e=>(f e).k') (fun e=>cap a (f e).k' (f e).r' (f e).c')
      (fun e=>(f e).Q)) :
    ∃ e∈S,cheap a (f e) := by
  let d : E→ℝ := fun e=>signDir (f e).P (f e).Q
  have hg : ∑ e∈S,-d e=0 := by
    rw [Finset.sum_neg_distrib]
    exact neg_eq_zero.mpr htotal
  have hgn : ∀ v,∑ e∈S,A e v*(-d e)=0 := by
    intro v
    simp only [mul_neg,Finset.sum_neg_distrib]
    exact neg_eq_zero.mpr (hsign v)
  have hdirP : ∀ e∈S,(f e).P=0→-d e=1 := by
    intro e he hz
    have hh : 0<(f e).Q := by
      have hne := hdiff e he
      rw [hz] at hne
      exact lt_of_le_of_ne (hadm e he).Q0 hne
    simp [d,signDir,hz,not_lt_of_ge hh.le]
  have hdirQ : ∀ e∈S,(f e).Q=0→d e=1 := by
    intro e he hz
    have hh : 0<(f e).P := by
      have hne := hdiff e he
      rw [hz] at hne
      exact lt_of_le_of_ne (hadm e he).P0 (Ne.symm hne)
    simp [d,signDir,hz,hh]
  have hlocal : (∀ e∈S, ¬blocked a (f e) ∧ 0<(f e).k ∧ 0<(f e).k') →
      (∀ᶠ t in 𝓝[>] (0:ℝ), (∑ e∈S,entropy (f e).k (f e).P)≤
        ∑ e∈S,entropy (f e).k ((f e).P+t*(-d e))) ∧
      (∀ᶠ t in 𝓝[>] (0:ℝ), (∑ e∈S,entropy (f e).k' (f e).Q)≤
        ∑ e∈S,entropy (f e).k' ((f e).Q+t*d e)) := by
    intro hgood
    have hf := (Finset.eventually_all S).2 (fun e he=>
      unblocked_eventually_feasible a (f e) (hadm e he) (hdiff e he) (hgood e he).1)
    constructor
    · filter_upwards [hf] with t ht
      exact hminP (fun e=>(f e).P+t*(-d e)) (fun e he=>(ht e he).1)
        (conserved_direction S A _ _ hgn t)
    · filter_upwards [hf] with t ht
      exact hminQ (fun e=>(f e).Q+t*d e) (fun e he=>(ht e he).2)
        (conserved_direction S A _ _ hsign t)
  have hpositive : (∀ e∈S, ¬blocked a (f e) ∧ 0<(f e).k ∧ 0<(f e).k') →
      ∀ e∈S,0<(f e).P∧0<(f e).Q := by
    intro hgood e he
    exact ⟨entropy_right_min_positive S _ _ (fun e=>-d e)
      (fun e he=>(hgood e he).2.1) (fun e he=>(hadm e he).P0) hdirP (hlocal hgood).1 e he,
      entropy_right_min_positive S _ _ d
      (fun e he=>(hgood e he).2.2) (fun e he=>(hadm e he).Q0) hdirQ (hlocal hgood).2 e he⟩
  apply capped_cycle_has_cheap_edge a ha S hS f hadm hdiff hpositive
  · intro hgood
    have h := entropy_cycle_directional_nonnegative S _ _ (fun e=>-d e)
      (fun e he=>(hgood e he).2.1) (fun e he=>(hpositive hgood e he).1) hg (hlocal hgood).1
    simp only [neg_mul,Finset.sum_neg_distrib] at h
    exact nonpos_of_neg_nonneg h
  · intro hgood
    exact entropy_cycle_directional_nonnegative S _ _ d (fun e he=>(hgood e he).2.2)
      (fun e he=>(hpositive hgood e he).2) htotal (hlocal hgood).2

end
end CappedEntropy

#print axioms CappedEntropy.positive_sqrt_increment
#print axioms CappedEntropy.cap_le_kernel
#print axioms CappedEntropy.cap_blocked_difference
#print axioms CappedEntropy.favorable_edge

#print axioms CappedEntropy.oriented_favorable_edge
#print axioms CappedEntropy.favorable_cycle_exists_edge
#print axioms CappedEntropy.zero_kernel_cheap
#print axioms CappedEntropy.blocked_cheap
#print axioms CappedEntropy.capped_cycle_has_cheap_edge

#print axioms CappedEntropy.entropy_derivative
#print axioms CappedEntropy.entropy_linear_derivative
#print axioms CappedEntropy.derivative_nonneg_right
#print axioms CappedEntropy.entropy_cycle_directional_nonnegative

#print axioms CappedEntropy.entropySlope_tendsto
#print axioms CappedEntropy.zero_entropySlope_atBot
#print axioms CappedEntropy.entropySlope_eventual_upper
#print axioms CappedEntropy.entropy_right_min_positive

#print axioms CappedEntropy.unblocked_eventually_feasible
#print axioms CappedEntropy.conserved_direction
#print axioms CappedEntropy.capped_optimizer_cycle_has_cheap_edge
