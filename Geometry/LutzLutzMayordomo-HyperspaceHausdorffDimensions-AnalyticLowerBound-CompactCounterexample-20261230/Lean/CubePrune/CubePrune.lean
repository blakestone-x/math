import Mathlib.Data.Nat.Choose.Sum
import Mathlib.Analysis.SpecialFunctions.Log.NegMulLog
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

namespace CubePrune
open Finset
noncomputable section

theorem choose_lower (b m : ℕ) (hm : m≤b) :
    ((b:ℝ)/m)^m≤(b.choose m:ℝ) := by
  induction m generalizing b with
  | zero => simp
  | succ m ih =>
    cases b with
    | zero => omega
    | succ b =>
      have hb : m≤b := by omega
      have he : ((b:ℝ)+1)*(b.choose m:ℝ)=((b+1).choose (m+1):ℝ)*((m:ℝ)+1) := by
        exact_mod_cast Nat.add_one_mul_choose_eq b m
      have hpos : 0<(m:ℝ)+1 := by positivity
      have hdiv : ((b+1).choose (m+1):ℝ)=((b:ℝ)+1)/((m:ℝ)+1)*(b.choose m:ℝ) := by
        field_simp [hpos.ne']
        nlinarith [he]
      push_cast
      rw [hdiv,pow_succ,mul_comm (((b:ℝ)+1)/((m:ℝ)+1)) _]
      apply mul_le_mul_of_nonneg_right _ (by positivity)
      by_cases hz : m=0
      · subst m; simp
      · have hmp : 0<(m:ℝ) := by exact_mod_cast Nat.pos_of_ne_zero hz
        have hle : ((b:ℝ)+1)/((m:ℝ)+1)≤(b:ℝ)/m := by
          apply (div_le_div_iff₀ hpos hmp).2
          have hb' : (m:ℝ)≤b := by exact_mod_cast hb
          nlinarith
        exact (pow_le_pow_left₀ (by positivity) hle _).trans (ih b hb)

theorem prune_log_lower (b m q : ℕ) (hm : 0<m) (hmb : m≤b) (hq : 0<q) :
    (m:ℝ)*Real.log ((q:ℝ)*b/m) ≤ Real.log ((b.choose m:ℝ)*q^m) := by
  have hb : 0<b := by omega
  have hh : ((q:ℝ)*b/m)^m≤(b.choose m:ℝ)*q^m := by
    rw [mul_div_assoc,mul_pow,mul_comm]
    exact mul_le_mul_of_nonneg_right (choose_lower b m hmb) (by positivity)
  have hh' := Real.log_le_log (by positivity : 0<((q:ℝ)*b/m)^m) hh
  rwa [Real.log_pow] at hh'


def entropy (x : ℝ) := Real.negMulLog x + Real.negMulLog (1-x)

theorem choose_log_upper (b m : ℕ) (hm : m≤b) :
    Real.log (b.choose m:ℝ)≤(b:ℝ)*entropy ((m:ℝ)/b) := by
  by_cases h0 : m=0
  · subst m
    simp [entropy]
  by_cases h1 : m=b
  · subst m
    have hb : (b:ℝ)≠0 := by exact_mod_cast h0
    simp [hb,entropy]
  have hb : 0<b := by omega
  have hm' : 0<m := by omega
  let x : ℝ := (m:ℝ)/b
  have hx : 0<x := by dsimp [x]; positivity
  have hx1 : x<1 := by
    dsimp [x]
    apply (div_lt_one (by positivity)).2
    exact_mod_cast (show m<b by omega)
  have hy : 0<1-x := by linarith
  have hc : 0<(b.choose m:ℝ) := by exact_mod_cast Nat.choose_pos hm
  have hs : x^m*(1-x)^(b-m)*(b.choose m:ℝ)≤1 := by
    calc
      _≤∑ i∈range (b+1), x^i*(1-x)^(b-i)*(b.choose i:ℝ) :=
        single_le_sum (fun i _=>by positivity) (mem_range.mpr (by omega))
      _=(x+(1-x))^b := (add_pow x (1-x) b).symm
      _=1 := by ring_nf
  have hh := Real.log_le_log (by positivity : 0<x^m*(1-x)^(b-m)*(b.choose m:ℝ)) hs
  rw [Real.log_mul (by positivity) hc.ne',Real.log_mul (by positivity) (by positivity),
    Real.log_pow,Real.log_pow,Real.log_one] at hh
  have he : (b:ℝ)*x=m := by dsimp [x]; field_simp
  have he' : (b:ℝ)*(1-x)=(b-m:ℕ) := by rw [Nat.cast_sub hm]; linarith
  change Real.log (b.choose m:ℝ)≤(b:ℝ)*entropy x
  unfold entropy Real.negMulLog
  calc
    _≤ -((m:ℝ)*Real.log x+((b-m:ℕ):ℝ)*Real.log (1-x)) := by linarith
    _=_ := by rw [←he,←he']; ring


theorem prune_entropy_quantitative (b m q j : ℕ) (v L η : ℝ)
    (hq : 2≤q) (hm : 0<m) (hmb : m≤b)
    (hv : 0<v) (hv1 : v<1) (hL : 0<L)
    (hsmall : L≤1/Real.sqrt v) (hlog : 4*Real.log 2≤Real.log (1/v))
    (hlog1 : 1≤Real.log (1/v))
    (heta : η=L*v/Real.log (1/v))
    (hb : (q:ℝ)^j≤2*(q:ℝ)*b)
    (hmlo : (q:ℝ)^j*η/2≤m) (hmhi : (m:ℝ)≤(q:ℝ)^j*η) :
    L*((q:ℝ)^j*v)/8≤Real.log ((b.choose m:ℝ)*q^m) := by
  let s := Real.log (1/v)
  have hs : 0<s := by dsimp [s]; linarith
  have hepos : 0<η := by rw [heta]; exact div_pos (mul_pos hL hv) hs
  have hsq : 0<Real.sqrt v := Real.sqrt_pos.2 hv
  have hsquare : (Real.sqrt v)^2=v := Real.sq_sqrt hv.le
  have hEta : η≤Real.sqrt v := by
    rw [heta]
    apply (div_le_iff₀ hs).2
    have hh := mul_le_mul_of_nonneg_right hsmall hv.le
    have he : 1/Real.sqrt v*v=Real.sqrt v := by
      apply (div_mul_eq_mul_div 1 (Real.sqrt v) v).trans
      rw [one_mul,div_eq_iff hsq.ne']
      nlinarith
    rw [he] at hh
    exact hh.trans (by nlinarith [show 1≤s from hlog1])
  have hm' : 0<(m:ℝ) := by exact_mod_cast hm
  have hq' : 0<(q:ℝ) := by exact_mod_cast (show 0<q by omega)
  have hratio : 1/(2*η)≤(q:ℝ)*b/m := by
    apply (div_le_div_iff₀ (by positivity) hm').2
    have h1 := mul_le_mul_of_nonneg_right hb hepos.le
    nlinarith
  have hlogratio := Real.log_le_log (by positivity : 0<1/(2*η)) hratio
  have hratio2 : 1/(2*Real.sqrt v)≤1/(2*η) := by
    exact div_le_div_of_nonneg_left (by norm_num) (by positivity) (by linarith)
  have hlogratio2 := Real.log_le_log (by positivity : 0<1/(2*Real.sqrt v)) hratio2
  have hslog : Real.log (Real.sqrt v)=-(s/2) := by
    rw [Real.log_sqrt hv.le]
    dsimp [s]
    rw [Real.log_div one_ne_zero hv.ne',Real.log_one,zero_sub]
    ring
  rw [Real.log_div one_ne_zero (by positivity : 2*Real.sqrt v≠0),Real.log_one,
    Real.log_mul (by norm_num : (2:ℝ)≠0) hsq.ne',hslog] at hlogratio2
  have hquarter : s/4≤Real.log ((q:ℝ)*b/m) := by dsimp [s] at *; linarith
  have hh := prune_log_lower b m q hm hmb (by omega)
  have h1 := mul_le_mul_of_nonneg_left hquarter hm'.le
  have h2 := mul_le_mul_of_nonneg_right hmlo (show 0≤s/4 by positivity)
  have he : (q:ℝ)^j*η/2*(s/4)=L*((q:ℝ)^j*v)/8 := by
    rw [heta]; change (q:ℝ)^j*(L*v/s)/2*(s/4)=_
    field_simp [hs.ne']
    ring
  rw [he] at h2
  exact h2.trans (h1.trans hh)

end
end CubePrune
#print axioms CubePrune.choose_lower
#print axioms CubePrune.prune_log_lower
#print axioms CubePrune.choose_log_upper
#print axioms CubePrune.prune_entropy_quantitative
