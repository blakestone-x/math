import Mitchell.Quantitative
import Mathlib.Data.Nat.Log
namespace Mitchell
noncomputable section

def A (P : Params) : ℝ := (factorT P P.r:ℝ)*Real.log P.S.card / P.r.factorial
def C (P : Params) : ℝ :=
  A P*(P.r:ℝ)^2+Real.log 6+Real.log P.k+2*Real.log P.r+
  2*(factorT P P.r:ℝ)*Real.log P.S.card

theorem A_pos (P : Params) : 0<A P := by
  unfold A
  have hT : (0:ℝ)<factorT P P.r := by exact_mod_cast factorT_pos P P.r
  have hS : (1:ℝ)<P.S.card := by exact_mod_cast (show 1<P.S.card by have := P.hs; omega)
  exact div_pos (mul_pos hT (Real.log_pos hS)) (by exact_mod_cast Nat.factorial_pos P.r)

theorem C_pos (P : Params) : 0<C P := by
  unfold C
  have hr : (1:ℝ)<P.r := by exact_mod_cast (show 1<P.r by have := P.hr; omega)
  have hk : (1:ℝ)<P.k := by exact_mod_cast (show 1<P.k by have := P.hk; omega)
  have hs : (1:ℝ)<P.S.card := by exact_mod_cast (show 1<P.S.card by have := P.hs; omega)
  have h1 := A_pos P
  have h2 := Real.log_pos hr
  have h3 := Real.log_pos hk
  have h4 := Real.log_pos hs
  have h5 : 0<Real.log 6 := Real.log_pos (by norm_num)
  positivity

theorem pow_gap (a b M D : ℝ) (r : ℕ)
    (ha : 0≤a) (hb : 0≤b) (hab : b≤a) (hM : a≤M) (hD : a-b≤D) :
    a^r-b^r ≤ D*r*M^(r-1) := by
  have hd : 0≤a-b := sub_nonneg.mpr hab
  have h := abs_pow_sub_pow_le (a:=a) (b:=b) (n:=r)
  rw [abs_of_nonneg ha,abs_of_nonneg hb,max_eq_left hab,abs_of_nonneg hd,
    abs_of_nonneg (sub_nonneg.mpr (pow_le_pow_left₀ hb hab _))] at h
  apply h.trans
  gcongr
  exact mul_nonneg (hd.trans hD) (by positivity)

theorem p_pos (P : Params) (n : ℕ) (hn : 1≤n) : 0<p P n := by
  have h1 : 0<p P (P.k^0) := (pow_pos (by have := P.hs; omega) _).trans_le (p_lower P 0)
  apply h1.trans_le
  apply p_mono
  simpa using hn

theorem p_log_mono (P : Params) {n N : ℕ} (hn : 1≤n) (h : n≤N) :
    Real.log (p P n)≤Real.log (p P N) := by
  apply Real.log_le_log
  · exact_mod_cast p_pos P n hn
  · exact_mod_cast p_mono P h

set_option maxHeartbeats 800000 in
/-- Explicit logarithmic error bound for the actual bi-infinite word complexity.
This has the exact leading coefficient in normalized log_k n scale. -/
theorem exact_leading_error (P : Params) (n : ℕ) (hn : P.k^P.r≤n) :
    |Real.log (p P n)-A P*(Real.log n/Real.log P.k)^P.r|
      ≤ C P*(Real.log n/Real.log P.k+2)^(P.r-1) := by
  let m := Nat.log P.k n
  let x := Real.log n/Real.log P.k
  let Y := (x+2)^(P.r-1)
  let T : ℝ := factorT P P.r
  let s : ℝ := Real.log P.S.card
  let k : ℝ := Real.log P.k
  let r : ℝ := Real.log P.r
  have hk1 : 1<P.k := by have := P.hk; omega
  have hmR : P.r≤m := Nat.le_log_of_pow_le hk1 hn
  have hn1 : 1≤n := (pow_pos (by omega : 0<P.k) _).trans_le hn
  have hleft : P.k^m≤n := Nat.pow_log_le_self P.k (by omega)
  have hright : n≤P.k^(m+1) := (Nat.lt_pow_succ_log_self hk1 n).le
  have hKpos : 0<k := Real.log_pos (by exact_mod_cast hk1)
  have hspos : 0<s := Real.log_pos (by exact_mod_cast (show 1<P.S.card by have := P.hs; omega))
  have hrpos : 0<r := Real.log_pos (by exact_mod_cast (show 1<P.r by have := P.hr; omega))
  have hTpos : 0<T := by dsimp [T]; exact_mod_cast factorT_pos P P.r
  have hMp : 0≤(m:ℝ) := by positivity
  have hxm : (m:ℝ)≤x := by
    have hL : (P.k:ℝ)^m≤(n:ℝ) := by exact_mod_cast hleft
    have hh := Real.log_le_log (pow_pos (by exact_mod_cast (show 0<P.k by omega)) _) hL
    rw [Real.log_pow] at hh
    exact (le_div_iff₀ hKpos).mpr hh
  have hxM : x≤(m:ℝ)+1 := by
    have hR : (n:ℝ)≤(P.k:ℝ)^(m+1) := by exact_mod_cast hright
    have hh := Real.log_le_log (by exact_mod_cast (show 0<n by omega)) hR
    rw [Real.log_pow,Nat.cast_add,Nat.cast_one] at hh
    exact (div_le_iff₀ hKpos).mpr hh
  have hx0 : 0≤x := hMp.trans hxm
  have hY1 : 1≤Y := one_le_pow₀ (by linarith) 
  have hYx : x+2≤Y := by
    unfold Y
    have hp : 1≤P.r-1 := by have := P.hr; omega
    calc
      x+2=(x+2)^1 := by simp
      _≤(x+2)^(P.r-1) := pow_le_pow_right₀ (by linarith) hp
  have hA : 0<A P := A_pos P
  have hlogL := (p_scale_log_sandwich P m).1
  have hlogU := (p_scale_log_sandwich P (m+1)).2
  have hmonL := p_log_mono P (show 1≤P.k^m from pow_pos (by omega : 0<P.k) _) hleft
  have hmonU := p_log_mono P hn1 hright
  have hcL : (((m+1-P.r:ℕ):ℝ)^P.r)/(P.r.factorial:ℝ)≤m.choose P.r := by
    exact Nat.pow_le_choose P.r m
  have hcU : ((m+1).choose P.r:ℝ) ≤ ((m+1:ℕ):ℝ)^P.r/(P.r.factorial:ℝ) :=
    Nat.choose_le_pow_div P.r (m+1)
  let y : ℝ := ((m+1-P.r:ℕ):ℝ)
  have hyEq : y=(m:ℝ)+1-(P.r:ℝ) := by
    dsimp [y]; rw [Nat.cast_sub (by omega : P.r≤m+1)]; push_cast; ring
  have hy0 : 0≤y := by positivity
  have hyx : y≤x := by linarith [show (2:ℝ)≤P.r by exact_mod_cast P.hr]
  have hgapL := pow_gap x y (x+2) (P.r:ℝ) P.r hx0 hy0 hyx (by linarith) (by linarith)
  have hgapU := pow_gap ((m:ℝ)+1) x (x+2) 1 P.r (by positivity) hx0 hxM (by linarith) (by linarith)
  have hL : A P*y^P.r ≤ Real.log (p P n) := by
    have hh : T*s*(y^P.r/(P.r.factorial:ℝ))≤T*s*(m.choose P.r:ℝ) :=
      mul_le_mul_of_nonneg_left hcL (by positivity)
    have he : A P*y^P.r=T*s*(y^P.r/(P.r.factorial:ℝ)) := by unfold A T s; ring
    rw [he]
    apply hh.trans
    change T*(m.choose P.r:ℝ)*s ≤ Real.log (p P (P.k^m)) at hlogL
    nlinarith only [hlogL,hmonL]
  have hUcore : T*s*((m+1).choose P.r:ℝ)≤A P*((m:ℝ)+1)^P.r := by
    have hh := mul_le_mul_of_nonneg_left hcU (show 0≤T*s by positivity)
    have he : A P*((m:ℝ)+1)^P.r=T*s*(((m+1:ℕ):ℝ)^P.r/(P.r.factorial:ℝ)) := by
      unfold A T s; push_cast; ring
    rw [he]; exact hh
  have hePow : ((m:ℝ)+2)^(P.r-1)≤Y := by
    unfold Y
    exact pow_le_pow_left₀ (by positivity) (by linarith) _
  have heE : ((errExponent P (m+1)):ℝ)=T*((m:ℝ)+2)^(P.r-1) := by
    unfold errExponent T; push_cast; ring
  have hErr : 2*((errExponent P (m+1)):ℝ)*s ≤ 2*T*s*Y := by
    rw [heE]; nlinarith only [mul_le_mul_of_nonneg_left hePow (show 0≤2*T*s by positivity)]
  have hmY : ((m+1:ℕ):ℝ)≤Y := by push_cast; linarith
  have hmk : ((m+1:ℕ):ℝ)*k≤Y*k := mul_le_mul_of_nonneg_right hmY hKpos.le
  have hconst : Real.log 6+2*r≤(Real.log 6+2*r)*Y :=
    le_mul_of_one_le_right (by positivity) hY1
  have hgapL' : A P*x^P.r-A P*y^P.r≤A P*(P.r:ℝ)^2*Y := by
    have hh := mul_le_mul_of_nonneg_left hgapL hA.le
    unfold Y; nlinarith only [hh]
  have hgapU' : A P*((m:ℝ)+1)^P.r-A P*x^P.r≤A P*(P.r:ℝ)^2*Y := by
    have hh := mul_le_mul_of_nonneg_left hgapU hA.le
    have hr2 : (1:ℝ)≤P.r := by exact_mod_cast (show 1≤P.r by have := P.hr; omega)
    have hh2 : A P*(P.r:ℝ)*Y≤A P*(P.r:ℝ)^2*Y := by
      gcongr
      nlinarith only [hr2,mul_nonneg (show 0≤(P.r:ℝ) by positivity) (show 0≤(P.r:ℝ)-1 by linarith)]
    unfold Y at hh2 ⊢; nlinarith only [hh,hh2]
  have hU : Real.log (p P n) ≤ A P*((m:ℝ)+1)^P.r+(Real.log 6+k+2*r+2*T*s)*Y := by
    change Real.log (p P (P.k^(m+1))) ≤
      T*((m+1).choose P.r:ℝ)*s+Real.log 6+((m+1:ℕ):ℝ)*k+2*r+
        2*((errExponent P (m+1)):ℝ)*s at hlogU
    nlinarith only [hlogU,hmonU,hUcore,hErr,hmk,hconst]
  change |Real.log (p P n)-A P*x^P.r| ≤ C P*Y
  rw [abs_le]
  unfold C
  change -( (A P*(P.r:ℝ)^2+Real.log 6+k+2*r+2*T*s)*Y) ≤ _ ∧ _
  constructor
  · have hnon : 0≤(Real.log 6+k+2*r+2*T*s)*Y := by positivity
    nlinarith only [hL,hgapL',hnon]
  · nlinarith only [hU,hgapU']

def sourceCoefficient (P : Params) : ℝ :=
  (factorT P P.r:ℝ)*Real.log P.S.card/
    ((P.r.factorial:ℝ)*(Real.log P.k)^P.r)

theorem coefficient_eq (P : Params) (n : ℕ) :
    A P*(Real.log n/Real.log P.k)^P.r =
      sourceCoefficient P*(Real.log n)^P.r := by
  unfold A sourceCoefficient
  rw [div_pow]
  ring

/-- The exact source asymptotic as a finite all-large-n inequality:
log p(n) equals the displayed coefficient times (log n)^r,
with error bounded by a fixed constant times (log n)^(r-1). -/
theorem exact_source_asymptotic_error (P : Params) :
    ∃ D : ℝ, 0<D ∧ ∀ n : ℕ, P.k^P.r≤n →
      |Real.log (p P n)-sourceCoefficient P*(Real.log n)^P.r| ≤
        D*(Real.log n)^(P.r-1) := by
  have hk : (1:ℝ)<P.k := by exact_mod_cast (show 1<P.k by have := P.hk; omega)
  have hkpos := Real.log_pos hk
  refine ⟨C P*(2/Real.log P.k)^(P.r-1),mul_pos (C_pos P) (pow_pos (by positivity) _),?_⟩
  intro n hn
  have h0 : (0:ℝ)<P.k := lt_trans zero_lt_one hk
  have hNR : (P.k:ℝ)^P.r≤(n:ℝ) := by exact_mod_cast hn
  have hLog := Real.log_le_log (pow_pos h0 _) hNR
  rw [Real.log_pow] at hLog
  have hr : (2:ℝ)≤P.r := by exact_mod_cast P.hr
  have hTwo : 2*Real.log P.k≤Real.log n := by
    linarith [mul_nonneg (show 0≤(P.r:ℝ)-2 by linarith) hkpos.le]
  have hLn : 0≤Real.log n := by linarith
  have hratio : (2:ℝ)≤Real.log n/Real.log P.k :=
    (le_div_iff₀ hkpos).mpr hTwo
  have hbound : Real.log n/Real.log P.k+2≤(2/Real.log P.k)*Real.log n := by
    have he : (2/Real.log P.k)*Real.log n=2*(Real.log n/Real.log P.k) := by ring
    rw [he]; linarith
  have hp := exact_leading_error P n hn
  rw [coefficient_eq] at hp
  apply hp.trans
  rw [mul_assoc,← mul_pow]
  apply mul_le_mul_of_nonneg_left _ (C_pos P).le
  exact pow_le_pow_left₀ (by linarith) hbound _

end
end Mitchell

#print axioms Mitchell.A_pos
#print axioms Mitchell.C_pos
#print axioms Mitchell.pow_gap
#print axioms Mitchell.p_pos
#print axioms Mitchell.p_log_mono
#print axioms Mitchell.exact_leading_error
#print axioms Mitchell.coefficient_eq
#print axioms Mitchell.exact_source_asymptotic_error
