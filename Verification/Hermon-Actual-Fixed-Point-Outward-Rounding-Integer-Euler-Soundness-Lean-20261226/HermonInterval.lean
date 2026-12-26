import HermonEuler
open Set
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false
namespace Hermon
structure FixedInterval where
  lo : ℤ
  hi : ℤ
deriving Repr, DecidableEq
def fixedS : ℤ := 1000000000000000000
def Contains (I : FixedInterval) (x : ℝ) : Prop := (I.lo:ℝ) ≤ (fixedS:ℝ)*x ∧ (fixedS:ℝ)*x≤(I.hi:ℝ)
def fexact (x : ℤ) : FixedInterval := ⟨x,x⟩
def fadd (I J : FixedInterval) : FixedInterval := ⟨I.lo+J.lo,I.hi+J.hi⟩
def fneg (I : FixedInterval) : FixedInterval := ⟨-I.hi,-I.lo⟩
def fsub (I J : FixedInterval) : FixedInterval := fadd I (fneg J)
def fmul (I J : FixedInterval) : FixedInterval :=
  let l := min (min (I.lo*J.lo) (I.lo*J.hi)) (min (I.hi*J.lo) (I.hi*J.hi))
  let u := max (max (I.lo*J.lo) (I.lo*J.hi)) (max (I.hi*J.lo) (I.hi*J.hi))
  ⟨l/fixedS,-((-u)/fixedS)⟩
theorem fexact_contains (x : ℤ) : Contains (fexact x) ((x:ℝ)/(fixedS:ℝ)) := by
  unfold Contains fexact
  have hS : (fixedS:ℝ)≠0 := by norm_num [fixedS]
  have he : (fixedS:ℝ)*((x:ℝ)/(fixedS:ℝ))=(x:ℝ) := by field_simp
  rw [he]
  simp
theorem fadd_contains {I J : FixedInterval} {x y : ℝ} (hx : Contains I x) (hy : Contains J y) :
    Contains (fadd I J) (x+y) := by
  unfold Contains fadd at *
  push_cast
  constructor <;> linarith [hx.1,hx.2,hy.1,hy.2]
theorem fneg_contains {I : FixedInterval} {x : ℝ} (hx : Contains I x) : Contains (fneg I) (-x) := by
  unfold Contains fneg at *
  push_cast
  constructor <;> linarith [hx.1,hx.2]
theorem fsub_contains {I J : FixedInterval} {x y : ℝ} (hx : Contains I x) (hy : Contains J y) :
    Contains (fsub I J) (x-y) := by
  simpa [fsub,sub_eq_add_neg] using fadd_contains hx (fneg_contains hy)
theorem mul_between {a l u x : ℝ} (hl : l≤a) (hu : a≤u) :
  min (l*x) (u*x) ≤ a*x ∧ a*x ≤ max (l*x) (u*x) := by
  rcases le_total 0 x with hx|hx
  · exact ⟨(min_le_left _ _).trans (mul_le_mul_of_nonneg_right hl hx),
      (mul_le_mul_of_nonneg_right hu hx).trans (le_max_right _ _)⟩
  · exact ⟨(min_le_right _ _).trans (mul_le_mul_of_nonpos_right hu hx),
      (mul_le_mul_of_nonpos_right hl hx).trans (le_max_left _ _)⟩

theorem mul_rectangle {a b l u c d : ℝ} (ha : l≤a ∧ a≤u) (hb : c≤b ∧ b≤d) :
  min (min (l*c) (l*d)) (min (u*c) (u*d)) ≤ a*b ∧
  a*b ≤ max (max (l*c) (l*d)) (max (u*c) (u*d)) := by
  have h1 := mul_between ha.1 ha.2 (x:=b)
  have h2 := mul_between hb.1 hb.2 (x:=l)
  have h3 := mul_between hb.1 hb.2 (x:=u)
  constructor
  · apply le_trans _ h1.1
    apply le_min
    · simpa [mul_comm] using (min_le_left (min (l*c) (l*d)) (min (u*c) (u*d))).trans (by simpa [mul_comm] using h2.1)
    · simpa [mul_comm] using (min_le_right (min (l*c) (l*d)) (min (u*c) (u*d))).trans (by simpa [mul_comm] using h3.1)
  · apply h1.2.trans
    apply max_le
    · exact (by simpa [mul_comm] using h2.2 : l*b≤ max (l*c) (l*d)).trans (le_max_left _ _)
    · exact (by simpa [mul_comm] using h3.2 : u*b≤ max (u*c) (u*d)).trans (le_max_right _ _)
theorem fmul_contains {I J : FixedInterval} {x y : ℝ} (hx : Contains I x) (hy : Contains J y) :
    Contains (fmul I J) (x*y) := by
  let l := min (min (I.lo*J.lo) (I.lo*J.hi)) (min (I.hi*J.lo) (I.hi*J.hi))
  let u := max (max (I.lo*J.lo) (I.lo*J.hi)) (max (I.hi*J.lo) (I.hi*J.hi))
  have hS : (0:ℝ)<(fixedS:ℝ) := by norm_num [fixedS]
  have hSi : fixedS ≠ 0 := by norm_num [fixedS]
  have hlo := Int.ediv_mul_le l hSi
  have hhi := Int.ediv_mul_le (-u) hSi
  have hlo' : ((l/fixedS:ℤ):ℝ)*(fixedS:ℝ)≤(l:ℝ) := by exact_mod_cast hlo
  have hhi' : (u:ℝ)≤((-((-u)/fixedS):ℤ):ℝ)*(fixedS:ℝ) := by
    have hh : (((-u)/fixedS:ℤ):ℝ)*(fixedS:ℝ)≤-(u:ℝ) := by exact_mod_cast hhi
    push_cast
    linarith
  have hrect := mul_rectangle hx hy
  have hl' : (l:ℝ)≤((fixedS:ℝ)*x)*((fixedS:ℝ)*y) := by
    unfold l
    push_cast
    exact hrect.1
  have hu' : ((fixedS:ℝ)*x)*((fixedS:ℝ)*y)≤(u:ℝ) := by
    unfold u
    push_cast
    exact hrect.2
  change ((l/fixedS:ℤ):ℝ)≤(fixedS:ℝ)*(x*y) ∧ (fixedS:ℝ)*(x*y)≤((-((-u)/fixedS):ℤ):ℝ)
  constructor
  · apply le_of_mul_le_mul_right _ hS
    calc
      _ ≤ (l:ℝ) := hlo'
      _ ≤ _ := hl'.trans (by ring_nf; rfl)
  · apply le_of_mul_le_mul_right _ hS
    calc
      _ = ((fixedS:ℝ)*x)*((fixedS:ℝ)*y) := by ring
      _ ≤ (u:ℝ) := hu'
      _ ≤ _ := hhi'

theorem expNeg_taylor2 (x : ℝ) (hx : 0≤x) :
    Real.exp (-x) ≤ 1-x+x^2/2 := by
  let g : ℝ→ℝ := fun t => 1-t+t^2/2-Real.exp (-t)
  have hc : Continuous g := by unfold g; fun_prop
  have hm : MonotoneOn g (Icc (0:ℝ) x) := by
    apply monotoneOn_of_deriv_nonneg (convex_Icc _ _) hc.continuousOn
    · intro t ht
      unfold g
      fun_prop
    intro t ht
    have hd : HasDerivAt g (-1+t+Real.exp (-t)) t := by
      unfold g
      convert (((hasDerivAt_const t (1:ℝ)).sub (hasDerivAt_id t)).add (((hasDerivAt_id t).pow 2).div_const 2)).sub ((Real.hasDerivAt_exp (-t)).comp t (hasDerivAt_id t).neg) using 1 <;> simp <;> ring
    rw [hd.deriv]
    linarith [Real.add_one_le_exp (-t)]
  have h := hm ⟨le_rfl,hx⟩ ⟨hx,le_rfl⟩ hx
  simpa [g,Real.exp_zero] using h

theorem expNeg_taylor3 (x : ℝ) (hx : 0≤x) :
    1-x+x^2/2-x^3/6 ≤ Real.exp (-x) := by
  let g : ℝ→ℝ := fun t => Real.exp (-t)-(1-t+t^2/2-t^3/6)
  have hc : Continuous g := by unfold g; fun_prop
  have hm : MonotoneOn g (Icc (0:ℝ) x) := by
    apply monotoneOn_of_deriv_nonneg (convex_Icc _ _) hc.continuousOn
    · intro t ht
      unfold g
      fun_prop
    intro t ht
    rw [interior_Icc] at ht
    have hd : HasDerivAt g (1-t+t^2/2-Real.exp (-t)) t := by
      unfold g
      convert ((Real.hasDerivAt_exp (-t)).comp t (hasDerivAt_id t).neg).sub ((((hasDerivAt_const t (1:ℝ)).sub (hasDerivAt_id t)).add (((hasDerivAt_id t).pow 2).div_const 2)).sub (((hasDerivAt_id t).pow 3).div_const 6)) using 1 <;> simp <;> ring
    rw [hd.deriv]
    linarith [expNeg_taylor2 t ht.1.le]
  have h := hm ⟨le_rfl,hx⟩ ⟨hx,le_rfl⟩ hx
  simpa [g,Real.exp_zero] using h

def fixedH : ℤ := 100000
def fixedh : ℤ := fixedS/fixedH
def stepHi : ℤ := fixedS-fixedh+fixedh*fixedh/(2*fixedS)
def stepLo : ℤ := stepHi-(-(-(fixedh^3)/(6*fixedS^2)))
def expStep : FixedInterval := ⟨stepLo,stepHi⟩
def fOne : FixedInterval := fexact fixedS
def fStep : FixedInterval := fexact fixedh
def fQuad (n : ℕ) : FixedInterval := let x := (n:ℤ)*fixedh; fexact (x+x*x/(2*fixedS))
structure FixedState where
  e : FixedInterval
  v : FixedInterval
  w : FixedInterval
deriving Repr, DecidableEq
def fixedInit : FixedState := ⟨fOne,fOne,fOne⟩
def fixedNext (n : ℕ) (s : FixedState) : FixedState :=
  let q := fmul s.e (fQuad n)
  let b := fsub fOne q
  ⟨fmul s.e expStep,
   fsub s.v (fmul fStep (fmul s.e s.w)),
   fadd s.w (fmul fStep (fmul b s.v))⟩
def fixedRun (start : ℕ) (s : FixedState) : ℕ → FixedState
| 0 => s
| k+1 => fixedRun (start+1) (fixedNext start s) k
def fixedAt : ℕ→FixedState
| 0 => fixedInit
| n+1 => fixedNext n (fixedAt n)
theorem fOne_sound : Contains fOne 1 := by norm_num [Contains,fOne,fexact,fixedS]
theorem fStep_sound : Contains fStep (1/100000) := by norm_num [Contains,fStep,fexact,fixedS,fixedh,fixedH]
theorem expStep_sound : Contains expStep (Real.exp (-(1/100000))) := by
  have hl := expNeg_taylor3 (1/100000) (by norm_num)
  have hu := expNeg_taylor2 (1/100000) (by norm_num)
  norm_num [Contains,expStep,stepLo,stepHi,fixedh,fixedS,fixedH]
  constructor <;> linarith
theorem fQuad_sound (n : ℕ) :
    Contains (fQuad n) ((n:ℝ)/100000+((n:ℝ)/100000)^2/2) := by
  unfold fQuad
  dsimp only
  have hq : ((n:ℤ)*fixedh)*((n:ℤ)*fixedh)/(2*fixedS) = (n:ℤ)^2*50000000 := by
    have hcalc : ((n:ℤ)*fixedh)*((n:ℤ)*fixedh) = ((n:ℤ)^2*50000000)*(2*fixedS) := by
      norm_num [fixedh,fixedS,fixedH]
      ring
    rw [hcalc, Int.mul_ediv_cancel _ (by norm_num [fixedS])]
  rw [hq]
  unfold Contains fexact
  push_cast
  norm_num [fixedh,fixedS,fixedH]
  constructor <;> ring_nf <;> linarith
theorem fixedAt_sound (n : ℕ) :
  Contains (fixedAt n).e (Real.exp (-((n:ℝ)/100000))) ∧
  Contains (fixedAt n).v (euler3 (1/100000) n).1 ∧
  Contains (fixedAt n).w (euler3 (1/100000) n).2 := by
  induction n with
  | zero => simpa [fixedAt,fixedInit,euler3] using And.intro fOne_sound (And.intro fOne_sound fOne_sound)
  | succ n ih =>
    have hq := fmul_contains ih.1 (fQuad_sound n)
    have hb := fsub_contains fOne_sound hq
    have hv := fsub_contains ih.2.1 (fmul_contains fStep_sound (fmul_contains ih.1 ih.2.2))
    have hw := fadd_contains ih.2.2 (fmul_contains fStep_sound (fmul_contains hb ih.2.1))
    have he := fmul_contains ih.1 expStep_sound
    change Contains (fixedNext n (fixedAt n)).e _ ∧ Contains (fixedNext n (fixedAt n)).v _ ∧ Contains (fixedNext n (fixedAt n)).w _
    unfold fixedNext
    constructor
    · have hh : Real.exp (-((↑(n+1):ℝ)/100000)) = Real.exp (-((n:ℝ)/100000))*Real.exp (-(1/100000)) := by
        rw [←Real.exp_add,Nat.cast_succ]
        congr 1
        ring
      rw [hh]
      exact he
    · rw [euler3]
      change Contains _ ((euler3 (1/100000) n).1 + (1/100000:ℝ)*(-Real.exp (-(n*(1/100000)))*(euler3 (1/100000) n).2)) ∧
        Contains _ ((euler3 (1/100000) n).2 + (1/100000:ℝ)*((1-Real.exp (-(n*(1/100000)))*(n*(1/100000)+(n*(1/100000))^2/2))*(euler3 (1/100000) n).1))
      have hn : (n:ℝ)*(1/100000)=n/100000 := by ring
      rw [hn]
      constructor
      · have heq : (euler3 (1/100000) n).1 + (1/100000:ℝ)*(-Real.exp (-(↑n/100000))*(euler3 (1/100000) n).2) = (euler3 (1/100000) n).1-1/100000*(Real.exp (-(↑n/100000))*(euler3 (1/100000) n).2) := by ring
        rw [heq]
        exact hv
      · exact hw

theorem fixedRun_from_at (start k : ℕ) :
    fixedRun start (fixedAt start) k = fixedAt (start+k) := by
  induction k generalizing start with
  | zero => simp [fixedRun]
  | succ k ih =>
    rw [fixedRun,←fixedAt,ih]
    congr 1
    omega

theorem fixedRun_sound (n : ℕ) :
  Contains (fixedRun 0 fixedInit n).v (euler3 (1/100000) n).1 := by
  rw [←show fixedAt 0=fixedInit from rfl,fixedRun_from_at,zero_add]
  exact (fixedAt_sound n).2.1

theorem c3_bracket_from_integer_endpoints (u v : ℝ→ℝ) (hODE : ODE 0 u v)
    (hlo : 587206610528687 ≤ (fixedRun 0 fixedInit 152800).v.lo)
    (hhi : (fixedRun 0 fixedInit 153200).v.hi ≤ -649629427934579)
    (r : ℝ) (hr : FirstZero v r) : 1.528 < r ∧ r < 1.532 := by
  have h1 := (fixedRun_sound 152800).1
  have h2 := (fixedRun_sound 153200).2
  have hlo' : (587206610528687:ℝ) ≤ (((fixedRun 0 fixedInit 152800).v.lo:ℤ):ℝ) := by exact_mod_cast hlo
  have hhi' : (((fixedRun 0 fixedInit 153200).v.hi:ℤ):ℝ) ≤ -649629427934579 := by exact_mod_cast hhi
  apply c3_bracket_of_euler_endpoint_intervals u v hODE _ _ r hr
  · change ↑(fixedRun 0 fixedInit 152800).v.lo ≤ (1000000000000000000:ℝ)*(euler3 (1/100000) 152800).1 at h1
    linarith only [h1,hlo']
  · change (1000000000000000000:ℝ)*(euler3 (1/100000) 153200).1 ≤ ↑(fixedRun 0 fixedInit 153200).v.hi at h2
    linarith only [h2,hhi']
#print axioms fmul_contains
#print axioms expNeg_taylor2
#print axioms expNeg_taylor3
#print axioms expStep_sound
#print axioms fQuad_sound
#print axioms fixedAt_sound
#print axioms fixedRun_sound
#print axioms c3_bracket_from_integer_endpoints
end Hermon

