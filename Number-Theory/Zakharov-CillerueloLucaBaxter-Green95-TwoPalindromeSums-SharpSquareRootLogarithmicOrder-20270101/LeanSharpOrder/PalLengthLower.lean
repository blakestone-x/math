import PalLowerFinite
import PalLengthUpper
namespace Palindrome
open scoped BigOperators
noncomputable section

theorem two_pow_dominates_twice (d:ℕ) (hd:0<d):2*d ≤ 2^d:=by
  induction d with
  | zero=>omega
  | succ d ih=>
    by_cases hz:d=0
    · subst d; norm_num
    · rw [pow_succ]
      have H:=Nat.mul_le_mul_right 2 (ih (by omega))
      omega

theorem big_run_denominator (d:ℕ) (hd:18 ≤ d):8*d ≤ 2^(d/2-1):=by
  induction d using Nat.strong_induction_on with
  | h d ih=>
    by_cases h:d<20
    · have H:d=18∨d=19:=by omega
      rcases H with rfl|rfl <;> decide
    · have H:=ih (d-2) (by omega) (by omega)
      have HE:d/2-1=((d-2)/2-1)+1:=by omega
      rw [HE,pow_succ]
      have HH:=Nat.mul_le_mul_right 2 H
      omega

theorem critical_gap (g n:ℕ) (hg:2 ≤ g) (hn:g^12 ≤ n):
    let d:=Nat.log g n+6
    2 ≤ d  ∧  d<n  ∧  2*(n:ℝ)/(g:ℝ)^(d-2)+2*(d:ℝ)/(g:ℝ)^(d/2-1) ≤ 1/2:=by
  let D:=Nat.log g n
  let d:=D+6
  have hD:12 ≤ D:=Nat.le_log_of_pow_le (by omega) hn
  have hd:18 ≤ d:=by omega
  have hn':0<n:=by have H:0<g^12:=pow_pos (by omega) _; omega
  have Hlow:g^D ≤ n:=Nat.pow_log_le_self g (by omega)
  have Hhigh:n<g^(D+1):=Nat.lt_pow_succ_log_self (by omega) n
  have H2:2*D ≤ 2^D:=two_pow_dominates_twice D (by omega)
  have H3:2^D ≤ g^D:=Nat.pow_le_pow_left hg _
  have hdn:d<n:=by omega
  refine ⟨by omega,hdn,?_⟩
  have hgR:(2:ℝ) ≤ g:=by exact_mod_cast hg
  have gpos:0<(g:ℝ):=by linarith
  have H1:(2:ℝ)*(n:ℝ)/(g:ℝ)^(d-2) ≤ 1/4:=by
    apply (div_le_iff₀ (pow_pos gpos _)).mpr
    have HC:(n:ℝ) ≤ (g:ℝ)^(D+1):=by exact_mod_cast Hhigh.le
    have HP:(8:ℝ) ≤ (g:ℝ)^3:=by
      have H':(2:ℝ)^3 ≤ (g:ℝ)^3:=pow_le_pow_left₀ (by norm_num) hgR _
      norm_num at H'
      exact H'
    have HH:8*(n:ℝ) ≤ (g:ℝ)^(d-2):=by
      rw [show d-2=(D+1)+3 by omega,pow_add]
      calc
        _  ≤  8*(g:ℝ)^(D+1):=mul_le_mul_of_nonneg_left HC (by norm_num)
        _  ≤  (g:ℝ)^(D+1)*(g:ℝ)^3:=by simpa [mul_comm] using mul_le_mul_of_nonneg_left HP (pow_nonneg gpos.le _)
    linarith
  have H2':2*(d:ℝ)/(g:ℝ)^(d/2-1) ≤ 1/4:=by
    apply (div_le_iff₀ (pow_pos gpos _)).mpr
    have HH:8*d ≤ 2^(d/2-1):=big_run_denominator d hd
    have HH':(8:ℝ)*(d:ℝ) ≤ (2:ℝ)^(d/2-1):=by exact_mod_cast HH
    have Hpow:(2:ℝ)^(d/2-1) ≤ (g:ℝ)^(d/2-1):=pow_le_pow_left₀ (by norm_num) hgR _
    linarith [HH'.trans Hpow]
  linarith

theorem numericPairs_card_lower_real (g m d:ℕ) (hg:2 ≤ g) (hm:0<m):
    ((g:ℝ)-1)^2*(g:ℝ)^(m+d)/((g:ℝ)^2*(Real.sqrt g)^d) ≤ (numericPairs g m d).card:=by
  let r:=Real.sqrt (g:ℝ)
  have hgR:(1:ℝ)<g:=by exact_mod_cast (show 1<g by omega)
  have hr:1<r:=by
    have H0:0 ≤ r:=Real.sqrt_nonneg _
    have H2:r^2=g:=Real.sq_sqrt (by positivity)
    by_contra H
    have Hle:r ≤ 1:=le_of_not_gt H
    nlinarith [mul_le_mul_of_nonneg_right Hle H0]
  have hr0:0<r:=by linarith
  have hr2:r^2=g:=Real.sq_sqrt (by positivity)
  have HC:(numericPairs g m d).card=(numericP g (m+d)).card*(numericP g m).card:=Finset.card_product _ _
  rw [HC,numericP_card g (m+d) hg (by omega),numericP_card g m hg hm]
  push_cast [show 1 ≤ g by omega]
  change _ ≤ ((g:ℝ)-1)*(g:ℝ)^(half (m+d)-1)*(((g:ℝ)-1)*(g:ℝ)^(half m-1))
  apply (div_le_iff₀ (mul_pos (pow_pos (by linarith :0<(g:ℝ)) _) (pow_pos hr0 _))).mpr
  have Hexp:2*(m+d) ≤ 2*(half (m+d)-1)+2*(half m-1)+4+d:=by unfold half; omega
  have Hpow:r^(2*(m+d)) ≤ r^(2*(half (m+d)-1)+2*(half m-1)+4+d):=pow_le_pow_right₀ hr.le Hexp
  have HL:r^(2*(m+d))=(g:ℝ)^(m+d):=by rw [pow_mul,hr2]
  have HR:r^(2*(half (m+d)-1)+2*(half m-1)+4+d)=(g:ℝ)^(half (m+d)-1)*(g:ℝ)^(half m-1)*r^4*r^d:=by
    rw [pow_add,pow_add,pow_add,pow_mul,pow_mul,hr2]
  rw [HL,HR] at Hpow
  have Hr4:r^4=(g:ℝ)^2:=by rw [show 4=2*2 by decide,pow_mul,hr2]
  rw [Hr4] at Hpow
  have HH:=mul_le_mul_of_nonneg_left Hpow (sq_nonneg ((g:ℝ)-1))
  nlinarith only [HH]

theorem length_count_lower (g:ℕ) (hg:2 ≤ g):
    ∃ c:ℝ,0<c  ∧  ∀ n:ℕ,g^12 ≤ n →
      ∃d<n,(fixedCount g n d:ℝ)≥c*(g:ℝ)^n/Real.sqrt n:=by
  let r:=Real.sqrt (g:ℝ)
  have hgR:(1:ℝ)<g:=by exact_mod_cast (show 1<g by omega)
  have hr:1<r:=by
    have H0:0 ≤ r:=Real.sqrt_nonneg _
    have H2:r^2=g:=Real.sq_sqrt (by positivity)
    by_contra H
    have Hle:r ≤ 1:=le_of_not_gt H
    nlinarith [mul_le_mul_of_nonneg_right Hle H0]
  have hr0:0<r:=by linarith
  have hr2:r^2=g:=Real.sq_sqrt (by positivity)
  let c:=((g:ℝ)-1)^2/(2*(g:ℝ)^2*r^6)
  have hc:0<c:=div_pos (pow_pos (by linarith) _) (mul_pos (mul_pos (by norm_num) (pow_pos (by linarith) _)) (pow_pos hr0 _))
  refine ⟨c,hc,?_⟩
  intro n hn
  let D:=Nat.log g n
  let d:=D+6
  have Hgap:=critical_gap g n hg hn
  change 2 ≤ d  ∧  d<n  ∧  _ at Hgap
  obtain ⟨hd,hdn,Hbad⟩:=Hgap
  change 2*(n:ℝ)/(g:ℝ)^(d-2)+2*(d:ℝ)/(g:ℝ)^(d/2-1) ≤ 1/2 at Hbad
  refine ⟨d,hdn,?_⟩
  let m:=n-d
  have hm:0<m:=by dsimp [m]; omega
  have hmn:m+d=n:=by dsimp [m]; omega
  have Hfin:=finite_lower_bound g m d hg hm hd
  have HfinR:(numericPairs g m d).card*(1-(2*((m+d:ℕ):ℝ)/(g:ℝ)^(d-2)+2*(d:ℝ)/(g:ℝ)^(d/2-1))) ≤ (fixedCount g n d:ℝ):=by
    have HH:=(Rat.cast_le (K:=ℝ)).mpr Hfin
    push_cast at HH
    simpa only [Nat.cast_add] using HH
  rw [hmn] at HfinR
  have Hpair:=numericPairs_card_lower_real g m d hg hm
  rw [hmn] at Hpair
  have Hpow:r^D ≤ Real.sqrt n:=by
    have hn':0<n:=by have H:0<g^12:=pow_pos (by omega) _; omega
    have Hlow:(g:ℝ)^D ≤ n:=by exact_mod_cast Nat.pow_log_le_self g (Nat.ne_of_gt hn')
    have Hsq:(r^D)^2 ≤ n:=by rw [←pow_mul,Nat.mul_comm,pow_mul,hr2]; exact Hlow
    have Hsqrt:0≤Real.sqrt (n:ℝ):=Real.sqrt_nonneg _
    nlinarith [Real.sq_sqrt (by positivity :0 ≤ (n:ℝ)),pow_nonneg hr0.le D,Hsqrt]
  have Hden:r^d ≤ r^6*Real.sqrt n:=by
    dsimp [d]
    rw [pow_add,mul_comm]
    exact mul_le_mul_of_nonneg_left Hpow (pow_nonneg hr0.le _)
  have HnR:0<(n:ℝ):=by
    have H:0<g^12:=pow_pos (by omega) _
    exact_mod_cast (show 0<n by omega)
  have Hs:0<Real.sqrt n:=Real.sqrt_pos.2 HnR
  have H1:(1/2:ℝ)*(numericPairs g m d).card ≤ (fixedCount g n d:ℝ):=by
    rw [mul_comm]
    exact (mul_le_mul_of_nonneg_left (by linarith : (1/2:ℝ) ≤ 1-(2*(n:ℝ)/(g:ℝ)^(d-2)+2*(d:ℝ)/(g:ℝ)^(d/2-1))) (by positivity)).trans HfinR
  apply le_trans _ H1
  apply le_trans _ (mul_le_mul_of_nonneg_left Hpair (by norm_num))
  change c*(g:ℝ)^n/Real.sqrt n ≤ (1/2:ℝ)*(((g:ℝ)-1)^2*(g:ℝ)^n/((g:ℝ)^2*r^d))
  dsimp [c]
  have HL:((g:ℝ)-1)^2/(2*(g:ℝ)^2*r^6)*(g:ℝ)^n/Real.sqrt n=
      (((g:ℝ)-1)^2*(g:ℝ)^n)/(2*(g:ℝ)^2*r^6*Real.sqrt n):=by rw [div_mul_eq_mul_div,div_div]
  have HR:(1/2:ℝ)*(((g:ℝ)-1)^2*(g:ℝ)^n/((g:ℝ)^2*r^d))=
      (((g:ℝ)-1)^2*(g:ℝ)^n)/(2*(g:ℝ)^2*r^d):=by rw [←div_div]; ring
  rw [HL,HR]
  apply div_le_div_of_nonneg_left (by positivity) (by positivity)
  nlinarith [mul_le_mul_of_nonneg_left Hden (show 0≤2*(g:ℝ)^2 by positivity)]

end
end Palindrome
#print axioms Palindrome.big_run_denominator
#print axioms Palindrome.critical_gap
#print axioms Palindrome.numericPairs_card_lower_real
#print axioms Palindrome.length_count_lower
