import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Data.Nat.GCD.Basic
import Mathlib.Tactic
import RiisDyadicNumericFormal
open Finset
noncomputable section
namespace RiisDyadicSeriesAnalytic
set_option maxHeartbeats 2000000

def atanhSum (t : Real) (r : Nat) : Real :=
  ∑ k∈range r,2*(1/(2*(k:Real)+1))*t^(2*k+1)

theorem atanh_log_bounds (t : Real) (ht0 : 0≤t) (ht1:t<1) (r : Nat) :
    atanhSum t r≤Real.log (1+t)-Real.log (1-t) ∧
      Real.log (1+t)-Real.log (1-t)≤atanhSum t r+(2*t^(2*r+1))/((2*(r:Real)+1)*(1-t^2)) := by
  let f:=fun k:Nat=>2*(1/(2*(k:Real)+1))*t^(2*k+1)
  have HS : HasSum f (Real.log (1+t)-Real.log (1-t)):=Real.hasSum_log_sub_log_of_abs_lt_one (by rw [abs_of_nonneg ht0];exact ht1)
  have Htail : Summable (fun j:Nat=>f (r+j)):=by simpa [Nat.add_comm] using (summable_nat_add_iff r).2 HS.summable
  have HF : Real.log (1+t)-Real.log (1-t)=atanhSum t r+∑' j,f (r+j) := by
    unfold atanhSum
    rw [←HS.tsum_eq,←HS.summable.sum_add_tsum_nat_add r]
    simp only [Nat.add_comm _ r]
    rfl
  rw [HF]
  constructor
  · have E : 0≤∑' j:Nat,f (r+j):=tsum_nonneg (fun j=>by unfold f;positivity)
    linarith
  · let K:=2*(1/(2*(r:Real)+1))*t^(2*r+1)
    have hK:0≤K:=by unfold K;positivity
    have ht2 : t^2<1:=by nlinarith
    have ht20 : 0≤t^2:=sq_nonneg _
    have Hgeom := (summable_geometric_of_lt_one ht20 ht2).mul_left K
    have Hpoint (j : Nat) : f (r+j)≤K*(t^2)^j := by
      have E : (1:Real)/(2*((r+j:Nat):Real)+1)≤1/(2*(r:Real)+1) := one_div_le_one_div_of_le (by positivity) (by push_cast;linarith)
      unfold f K
      rw [show 2*(r+j)+1=(2*r+1)+2*j by omega,pow_add,pow_mul]
      have E' := mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left E (by norm_num: (0:Real)≤2))
        (mul_nonneg (pow_nonneg ht0 (2*r+1)) (pow_nonneg ht20 j))
      nlinarith only [E']
    have HB:=Htail.tsum_le_tsum Hpoint Hgeom
    rw [tsum_mul_left,tsum_geometric_of_lt_one ht20 ht2] at HB
    have HK : K*(1-t^2)⁻¹=2*t^(2*r+1)/((2*(r:Real)+1)*(1-t^2)) := by
      unfold K
      have hN : (2*(r:Real)+1)≠0:=by positivity
      have hM : 1-t^2≠0:=by linarith
      field_simp
    rw [HK] at HB
    linarith

theorem log_one_add_bounds (x : Real) (hx:0≤x) (r : Nat) :
    let t:=x/(x+2)
    atanhSum t r≤Real.log (1+x) ∧
      Real.log (1+x)≤atanhSum t r+2*t^(2*r+1)/((2*(r:Real)+1)*(1-t^2)) := by
  dsimp only
  let t:=x/(x+2)
  have ht0:0≤t:=by unfold t;positivity
  have ht1:t<1:=by unfold t;apply (div_lt_one (by positivity)).2;linarith
  have H:=atanh_log_bounds t ht0 ht1 r
  have E : Real.log (1+t)-Real.log (1-t)=Real.log (1+x) := by
    rw [←Real.log_div (by positivity : (1+t:Real)≠0) (by linarith : (1-t:Real)≠0)]
    congr 1
    unfold t
    field_simp
    ring
  rw [E] at H
  exact H

def negLogSum (rho : Real) (r : Nat) : Real :=
  ∑ k∈range r,rho^(k+1)/(k+1:Nat)

theorem negLog_bounds (rho : Real) (h0:0≤rho) (h1:rho<1) (r:Nat) :
    negLogSum rho r≤-Real.log (1-rho) ∧
      -Real.log (1-rho)≤negLogSum rho r+rho^(r+1)/(1-rho) := by
  have Habs:|rho|<1:=by rw [abs_of_nonneg h0];exact h1
  have HS:=Real.hasSum_pow_div_log_of_abs_lt_one Habs
  have HE:=Real.abs_log_sub_add_sum_range_le Habs r
  rw [abs_of_nonneg h0] at HE
  constructor
  · rw [negLogSum,←HS.tsum_eq]
    push_cast
    apply HS.summable.sum_le_tsum
    intro j hj
    positivity
  · unfold negLogSum
    have Habs':=(abs_le.mp HE).1
    push_cast
    linarith

theorem gamma_tail (rho : Real) (h0:0≤rho) (h1:rho≤1/16) (r:Nat) :
    negLogSum rho r≤-Real.log (1-rho) ∧
      -Real.log (1-rho)≤negLogSum rho r+rho^r/15 := by
  have E:=negLog_bounds rho h0 (by linarith) r
  refine ⟨E.1,E.2.trans ?_⟩
  have H : rho/(1-rho)≤1/15:=by apply (div_le_iff₀ (by linarith)).2;linarith
  have H' := mul_le_mul_of_nonneg_left H (pow_nonneg h0 r)
  rw [pow_succ,mul_div_assoc]
  linarith

end RiisDyadicSeriesAnalytic
#print axioms RiisDyadicSeriesAnalytic.atanh_log_bounds
#print axioms RiisDyadicSeriesAnalytic.gamma_tail


open Finset
noncomputable section
namespace RiisDyadicSeries
open RiisDyadicSeriesAnalytic RiisDyadicNumeric
set_option maxHeartbeats 2500000

def val (D v:Nat):Real:=(v:Real)/(D:Real)

structure Bounds (D:Nat) (lo hi:Nat) (x:Real) : Prop where
  lower:val D lo≤x
  upper:x≤val D hi

theorem floor_le (n d:Nat) (hd:0<d) : ((n/d:Nat):Real)≤(n:Real)/d := by
  apply (le_div_iff₀ (by exact_mod_cast hd)).2
  exact_mod_cast Nat.div_mul_le_self n d

theorem ceil_ge (n d:Nat) (hd:0<d) : (n:Real)/d≤(ceilDiv n d:Real) := by
  apply (div_le_iff₀ (by exact_mod_cast hd)).2
  unfold ceilDiv
  have E:(n+d-1)/d*d+(n+d-1)%d=n+d-1:=by simpa [Nat.mul_comm] using Nat.div_add_mod (n+d-1) d
  have T:=Nat.mod_lt (n+d-1) hd
  have H:n≤(n+d-1)/d*d:=by omega
  exact_mod_cast H

theorem val_nonneg (D v:Nat):0≤val D v:=by unfold val;positivity

theorem ratio_bounds (D a b:Nat) (hD:0<D) (hb:0<b) :
    Bounds D ((D*a)/b) (ceilDiv (D*a) b) ((a:Real)/b) := by
  have hd:(0:Real)<D:=by exact_mod_cast hD
  have H1:=floor_le (D*a) b hb
  have H2:=ceil_ge (D*a) b hb
  push_cast at H1 H2
  constructor
  · unfold val
    apply (div_le_iff₀ hd).2
    convert H1 using 1 <;> ring
  · unfold val
    apply (le_div_iff₀ hd).2
    convert H2 using 1 <;> ring

theorem mul_bounds (D a b c d:Nat) (hD:0<D) (x y:Real) (hx:0≤x) (hy:0≤y)
    (A:Bounds D a b x) (B:Bounds D c d y) :
    Bounds D ((a*c)/D) (ceilDiv (b*d) D) (x*y) := by
  have hDR:(0:Real)<D:=by exact_mod_cast hD
  have HA:=mul_le_mul A.lower B.lower (val_nonneg _ _) hx
  have HB:=mul_le_mul A.upper B.upper hy (val_nonneg _ _)
  have L:=floor_le (a*c) D hD
  have U:=ceil_ge (b*d) D hD
  constructor
  · have T:val D ((a*c)/D)≤val D a*val D c:=by
      unfold val
      apply (div_le_iff₀ hDR).2
      push_cast at L
      convert L using 1 <;> field_simp <;> ring
    exact T.trans HA
  · have T:val D b*val D d≤val D (ceilDiv (b*d) D):=by
      unfold val
      apply (le_div_iff₀ hDR).2
      push_cast at U
      convert U using 1 <;> field_simp <;> ring
    exact HB.trans T

theorem div_nat_bounds (D a b k:Nat) (hD:0<D) (hk:0<k) (x:Real)
    (A:Bounds D a b x) : Bounds D (a/k) (ceilDiv b k) (x/(k:Real)) := by
  have hDR:(0:Real)<D:=by exact_mod_cast hD
  have hkR:(0:Real)<k:=by exact_mod_cast hk
  have L:=floor_le a k hk
  have U:=ceil_ge b k hk
  constructor
  · have T:val D (a/k)≤val D a/k:=by
      unfold val
      apply (div_le_iff₀ hDR).2
      convert L using 1 <;> field_simp <;> ring
    exact T.trans (div_le_div_of_nonneg_right A.lower hkR.le)
  · have T:val D b/k≤val D (ceilDiv b k):=by
      unfold val
      apply (le_div_iff₀ hDR).2
      convert U using 1 <;> field_simp <;> ring
    exact (div_le_div_of_nonneg_right A.upper hkR.le).trans T

theorem add_bounds (D a b c d:Nat) (x y:Real) (A:Bounds D a b x) (B:Bounds D c d y) :
    Bounds D (a+c) (b+d) (x+y) := by
  constructor
  · unfold val at *
    push_cast
    rw [add_div]
    exact add_le_add A.lower B.lower
  · unfold val at *
    push_cast
    rw [add_div]
    exact add_le_add A.upper B.upper

def RSeries (x q:Real) (a b n:Nat):Real:=∑ i∈range n,x*q^i/((a*i+b:Nat):Real)

theorem seriesAcc_sound (D plo phi rlo rhi a b:Nat) (hD:0<D) (hb:0<b)
    (x q:Real) (hx:0≤x) (hq:0≤q)
    (HP:Bounds D plo phi x) (HR:Bounds D rlo rhi q) (n:Nat) :
    let A:=seriesAcc D plo phi rlo rhi a b n
    Bounds D A.pLo A.pHi (x*q^n) ∧ Bounds D A.sLo A.sHi (RSeries x q a b n) := by
  induction n with
  | zero=>
    simp only [seriesAcc,pow_zero,mul_one,RSeries,range_zero,sum_empty]
    exact ⟨HP,⟨by simp [val],by simp [val]⟩⟩
  | succ n ih=>
    let A:=seriesAcc D plo phi rlo rhi a b n
    change Bounds D A.pLo A.pHi (x*q^n) ∧ Bounds D A.sLo A.sHi (RSeries x q a b n) at ih
    have HP' := mul_bounds D A.pLo A.pHi rlo rhi hD (x*q^n) q (mul_nonneg hx (pow_nonneg hq _)) hq ih.1 HR
    have T:=div_nat_bounds D A.pLo A.pHi (a*n+b) hD (by omega) (x*q^n) ih.1
    have HS:=add_bounds D A.sLo A.sHi (A.pLo/(a*n+b)) (ceilDiv A.pHi (a*n+b)) _ _ ih.2 T
    change Bounds D ((A.pLo*rlo)/D) (ceilDiv (A.pHi*rhi) D) (x*q^(n+1)) ∧
      Bounds D (A.sLo+A.pLo/(a*n+b)) (A.sHi+ceilDiv A.pHi (a*n+b)) (RSeries x q a b (n+1))
    constructor
    · rw [pow_succ,←mul_assoc]
      exact HP'
    · unfold RSeries at *
      rw [sum_range_succ]
      exact HS

/-- Exact dyadic enclosure of -log(1-rho), with a rigorous geometric tail.
    The accumulator after r terms also encloses the next power rho^(r+1). -/
theorem negLogInterval_sound (D lo hi r:Nat) (hD:0<D) (rho:Real) (h0:0≤rho) (h1:rho≤1/16)
    (H:Bounds D lo hi rho) :
    Bounds D (negLogInterval D lo hi r).1 (negLogInterval D lo hi r).2 (-Real.log (1-rho)) := by
  let A:=seriesAcc D lo hi lo hi 1 1 r
  have E:=seriesAcc_sound D lo hi lo hi 1 1 hD (by norm_num) rho rho h0 h0 H H r
  have Hsum:RSeries rho rho 1 1 r=negLogSum rho r:=by
    unfold RSeries negLogSum
    apply sum_congr rfl
    intro i hi
    simp only [one_mul,Nat.mul_one,pow_succ,mul_comm]
  have Hp:rho*rho^r=rho^(r+1):=by rw [pow_succ,mul_comm]
  change Bounds D A.pLo A.pHi (rho*rho^r) ∧ Bounds D A.sLo A.sHi (RSeries rho rho 1 1 r) at E
  rw [Hp,Hsum] at E
  have T:=negLog_bounds rho h0 (by linarith) r
  have Hden:0<1-rho:=by linarith
  have Hratio:(1:Real)/(1-rho)≤16/15:=by apply (div_le_iff₀ Hden).2;linarith
  have Q:=mul_le_mul E.1.upper Hratio (one_div_nonneg.mpr Hden.le) (val_nonneg _ _)
  have Q' : rho^(r+1)/(1-rho)≤val D A.pHi*(16/15:Real):=by
    simpa only [div_eq_mul_inv,one_mul] using Q
  have Hceil:=ceil_ge (16*A.pHi) 15 (by norm_num)
  have DR:(0:Real)<D:=by exact_mod_cast hD
  have Htail:val D A.pHi*(16/15:Real)≤val D (ceilDiv (16*A.pHi) 15):=by
    unfold val
    apply (le_div_iff₀ DR).2
    push_cast at Hceil
    convert Hceil using 1 <;> field_simp <;> ring
  change Bounds D A.sLo (A.sHi+ceilDiv (16*A.pHi) 15) (-Real.log (1-rho))
  constructor
  · exact E.2.lower.trans T.1
  · have HS:=add_le_add E.2.upper (Q'.trans Htail)
    have Hval:val D A.sHi+val D (ceilDiv (16*A.pHi) 15)=val D (A.sHi+ceilDiv (16*A.pHi) 15):=by unfold val;push_cast;ring
    rw [Hval] at HS
    exact T.2.trans HS

#print axioms RiisDyadicSeries.seriesAcc_sound
#print axioms RiisDyadicSeries.negLogInterval_sound

theorem atanhInterval_sound (D n d r:Nat) (hD:0<D) (hd:0<d) (ht:(n:Real)/d≤1/3) :
    Bounds D (atanhInterval D n d r).1 (atanhInterval D n d r).2
      (Real.log (1+(n:Real)/d)-Real.log (1-(n:Real)/d)) := by
  let t:Real:=(n:Real)/d
  have h0:0≤t:=by unfold t;positivity
  have h1:t<1:=by change t≤1/3 at ht;linarith
  have HP:=ratio_bounds D n d hD hd
  have HR:=ratio_bounds D (n*n) (d*d) hD (Nat.mul_pos hd hd)
  have HR':Bounds D (D*n*n/(d*d)) (ceilDiv (D*n*n) (d*d)) (t^2):=by
    have Eq:t^2=((n*n:Nat):Real)/((d*d:Nat):Real):=by unfold t;push_cast;rw [div_pow];ring
    rw [Eq]
    simpa [Nat.mul_assoc] using HR
  let A:=seriesAcc D (D*n/d) (ceilDiv (D*n) d) (D*n*n/(d*d)) (ceilDiv (D*n*n) (d*d)) 2 1 r
  have E:=seriesAcc_sound D _ _ _ _ 2 1 hD (by norm_num) t (t^2) h0 (sq_nonneg _) HP HR' r
  have Hp:t*(t^2)^r=t^(2*r+1):=by rw [←pow_mul,pow_succ,mul_comm]
  have HS:2*RSeries t (t^2) 2 1 r=atanhSum t r:=by
    unfold RSeries atanhSum
    rw [Finset.mul_sum]
    apply sum_congr rfl
    intro i hi
    rw [←pow_mul,pow_succ]
    push_cast
    ring
  change Bounds D A.pLo A.pHi (t*(t^2)^r) ∧ Bounds D A.sLo A.sHi (RSeries t (t^2) 2 1 r) at E
  have T:=atanh_log_bounds t h0 h1 r
  have ht':t≤1/3:=ht
  have hsq:t^2≤1/9:=by nlinarith
  have hdenp:0<1-t^2:=by linarith
  have hden:0<(2*(r:Real)+1)*(1-t^2):=mul_pos (by positivity) hdenp
  have hden':(1/2:Real)≤(2*(r:Real)+1)*(1-t^2):=by
    have J:=mul_nonneg (show 0≤2*(r:Real) by positivity) (show 0≤1-t^2 by linarith)
    nlinarith only [J,hsq]
  have Htail:2*t^(2*r+1)/((2*(r:Real)+1)*(1-t^2))≤4*val D A.pHi:=by
    have W:t^(2*r+1)≤val D A.pHi:=by rw [←Hp];exact E.1.upper
    apply (div_le_iff₀ hden).2
    have K:=mul_le_mul_of_nonneg_left hden' (show 0≤4*val D A.pHi by unfold val;positivity)
    linarith
  have L:=mul_le_mul_of_nonneg_left E.2.lower (by norm_num:(0:Real)≤2)
  have U:=mul_le_mul_of_nonneg_left E.2.upper (by norm_num:(0:Real)≤2)
  rw [HS] at L U
  change Bounds D (2*A.sLo) (2*A.sHi+4*A.pHi) (Real.log (1+t)-Real.log (1-t))
  constructor
  · have Eq:val D (2*A.sLo)=2*val D A.sLo:=by unfold val;push_cast;ring
    rw [Eq]
    exact L.trans T.1
  · have Eq:val D (2*A.sHi+4*A.pHi)=2*val D A.sHi+4*val D A.pHi:=by unfold val;push_cast;ring
    rw [Eq]
    exact T.2.trans (add_le_add U Htail)

theorem quotient_bounds (D a b c d:Nat) (hD:0<D) (hc:0<c) (x y:Real) (hx:0≤x) (hy:0<y)
    (A:Bounds D a b x) (B:Bounds D c d y) :
    Bounds D (D*a/d) (ceilDiv (D*b) c) (x/y) := by
  have hDR:(0:Real)<D:=by exact_mod_cast hD
  have hdc:0<val D c:=by unfold val;positivity
  have hdd:0<val D d:=hy.trans_le B.upper
  have hdNat:0<d:=by
    by_contra! E
    have Q:d=0:=by omega
    simp [Q,val] at hdd
  have Q1:=ratio_bounds D a d hD hdNat
  have Q2:=ratio_bounds D b c hD hc
  constructor
  · apply Q1.lower.trans
    apply (div_le_div_iff₀ (by exact_mod_cast hdNat) hy).2
    have H1:=mul_le_mul_of_nonneg_right A.lower hy.le
    have H2:=mul_le_mul_of_nonneg_left B.upper hx
    unfold val at H1 H2
    have J1:=mul_le_mul_of_nonneg_right H1 hDR.le
    have J2:=mul_le_mul_of_nonneg_right H2 hDR.le
    field_simp at J1 J2
    nlinarith only [J1,J2]
  · exact (show x/y≤(b:Real)/c by
      apply (div_le_div_iff₀ hy (by exact_mod_cast hc)).2
      have H1:=mul_le_mul_of_nonneg_right B.lower hx
      have H2:=mul_le_mul_of_nonneg_right A.upper hy.le
      unfold val at H1 H2
      have J1:=mul_le_mul_of_nonneg_right H1 hDR.le
      have J2:=mul_le_mul_of_nonneg_right H2 hDR.le
      field_simp at J1 J2
      nlinarith only [J1,J2]).trans Q2.upper
end RiisDyadicSeries
#print axioms RiisDyadicSeries.atanhInterval_sound
#print axioms RiisDyadicSeries.quotient_bounds

open Finset
noncomputable section
namespace RiisDyadicLogBounds
open RiisDyadicNumeric RiisDyadicSeries
set_option maxHeartbeats 2000000

theorem D_pos:0<D:=by unfold D prec;positivity

theorem logBeta_bounds : Bounds D logBeta.1 logBeta.2 (Real.log (16/15:Real)) := by
  have H:=atanhInterval_sound D 1 31 90 D_pos (by norm_num) (by norm_num)
  change Bounds D logBetaCalc.1 logBetaCalc.2 _ at H
  rw [logBeta_exact] at H
  have Eq:Real.log (1+(1:Real)/31)-Real.log (1-(1:Real)/31)=Real.log (16/15:Real):=by
    rw [←Real.log_div (by norm_num) (by norm_num)]
    norm_num
  simpa only [Nat.cast_one,Nat.cast_ofNat,Eq] using H

theorem logTwo_bounds : Bounds D logTwo.1 logTwo.2 (Real.log 2) := by
  have H:=atanhInterval_sound D 1 3 272 D_pos (by norm_num) (by norm_num)
  change Bounds D logTwoCalc.1 logTwoCalc.2 _ at H
  rw [logTwo_exact] at H
  have Eq:Real.log (1+(1:Real)/3)-Real.log (1-(1:Real)/3)=Real.log 2:=by
    rw [←Real.log_div (by norm_num) (by norm_num)]
    norm_num
  simpa only [Nat.cast_one,Nat.cast_ofNat,Eq] using H

theorem period_rho_upper (z o:Nat) (ho:0<o) : (15:Real)^z/16^(z+o)≤1/16 := by
  have HZ:(15:Real)^z≤16^z:=pow_le_pow_left₀ (by norm_num) (by norm_num) _
  have HO:(16:Real)≤16^o:=by
    have E:=pow_le_pow_right₀ (show (1:Real)≤16 by norm_num) (show 1≤o by omega)
    simpa using E
  have H:=mul_le_mul HZ HO (by norm_num:(0:Real)≤16) (by positivity:(0:Real)≤16^z)
  rw [←pow_add] at H
  apply (div_le_iff₀ (by positivity:(0:Real)<16^(z+o))).2
  linarith

/-- The exact numeric interval is now connected to the actual normalized
    logarithm of the mixed period coefficient; no numerical analysis oracle. -/
theorem periodInterval_sound (z o:Nat) (ho:0<o):
    Bounds D (periodInterval z o).1 (periodInterval z o).2
      (-Real.log (1-(15:Real)^z/16^(z+o))/Real.log (16/15:Real)) := by
  let rho:Real:=(15:Real)^z/16^(z+o)
  let r:Nat:=prec/(4*o+z/11)+2
  let I:=negLogInterval D (D*15^z/16^(z+o)) (ceilDiv (D*15^z) (16^(z+o))) r
  have Hpos:0<rho:=by unfold rho;positivity
  have Hup:rho≤1/16:=period_rho_upper z o ho
  have Hr:Bounds D (D*15^z/16^(z+o)) (ceilDiv (D*15^z) (16^(z+o))) rho:=by
    have E:=ratio_bounds D (15^z) (16^(z+o)) D_pos (by positivity)
    simpa [rho] using E
  have HI:Bounds D I.1 I.2 (-Real.log (1-rho)):=negLogInterval_sound D _ _ r D_pos rho Hpos.le Hup Hr
  have Hn:0≤-Real.log (1-rho):=by
    have E:=Real.log_nonpos (by linarith:0≤1-rho) (by linarith)
    linarith
  have Hb:0<Real.log (16/15:Real):=Real.log_pos (by norm_num)
  have H:=quotient_bounds D I.1 I.2 logBeta.1 logBeta.2 D_pos logBeta_pos_exact _ _ Hn Hb HI logBeta_bounds
  change Bounds D (I.1*D/logBeta.2) (ceilDiv (I.2*D) logBeta.1) _
  simpa [Nat.mul_comm] using H
end RiisDyadicLogBounds
#print axioms RiisDyadicLogBounds.logBeta_bounds
#print axioms RiisDyadicLogBounds.logTwo_bounds
#print axioms RiisDyadicLogBounds.periodInterval_sound

open Finset
noncomputable section
namespace RiisLogLatticeSeparation
set_option maxHeartbeats 2000000

/-- Distance from an integer to every multiple of a positive modulus is
    at least the circular residue distance. -/
theorem circular_lower (a q k : Int) (hq:0<q) :
    min (a%q) (q-a%q)≤|a-k*q| := by
  let t:=a-k*q
  let r:=a%q
  have Hr0:0≤r:=Int.emod_nonneg a hq.ne'
  have Hr1:r<q:=Int.emod_lt_of_pos a hq
  have Hmod:t%q=r:=by
    unfold t r
    rw [Int.sub_emod,Int.mul_emod_left,sub_zero,Int.emod_emod]
  have E:=Int.emod_add_ediv t q
  rw [Hmod] at E
  by_cases H:0≤t/q
  · have K:0≤q*(t/q):=mul_nonneg hq.le H
    have Ht:r≤t:=by omega
    exact (min_le_left _ _).trans (Ht.trans (le_abs_self _))
  · have K:q*(t/q)≤ -q:=by
      have T:=mul_le_mul_of_nonneg_left (show t/q≤ -1 by omega) hq.le
      simpa using T
    have Ht:q-r≤ -t:=by omega
    exact (min_le_right _ _).trans (Ht.trans (neg_le_abs _))

/-- Certified outward rounding for the direct inhomogeneous logarithmic
    lattice test. Each coefficient and alpha is within one scaled integer
    unit. No unverified transcendence estimates occur in this lemma. -/
theorem rounded_inhomogeneous_gap (D : Nat) (A g h m k : Int) (alpha x y : Real)
    (hD:0<D)
    (hA:|(D:Real)*alpha-(A:Real)|≤1)
    (hg:|(D:Real)*x-(g:Real)|≤1)
    (hh:|(D:Real)*y-(h:Real)|≤1) :
    (((min ((m*A+g-h)%(D:Int)) ((D:Int)-(m*A+g-h)%(D:Int)):Int):Real)-|((m:Int):Real)|-2)/(D:Real)≤
      |(m:Real)*alpha+x-y-(k:Real)| := by
  have Hd:(0:Real)<D:=by exact_mod_cast hD
  have HDi:(0:Int)<D:=by exact_mod_cast hD
  let C:=min ((m*A+g-h)%(D:Int)) ((D:Int)-(m*A+g-h)%(D:Int))
  have E:=circular_lower (m*A+g-h) D k HDi
  change C≤|m*A+g-h-k*(D:Int)| at E
  have ER:(C:Real)≤|(m:Real)*(A:Real)+(g:Real)-(h:Real)-(k:Real)*(D:Real)|:=by exact_mod_cast E
  let v:Real:=(D:Real)*((m:Real)*alpha+x-y-(k:Real))
  let w:Real:=(m:Real)*(A:Real)+(g:Real)-(h:Real)-(k:Real)*(D:Real)
  have Eq:v-w=(m:Real)*((D:Real)*alpha-(A:Real))+((D:Real)*x-(g:Real))-((D:Real)*y-(h:Real)):=by unfold v w;ring
  have E1 : |(m:Real)*((D:Real)*alpha-(A:Real))|≤|(m:Real)|:=by rw [abs_mul];nlinarith [mul_le_mul_of_nonneg_left hA (abs_nonneg (m:Real))]
  have E2:|v-w|≤|(m:Real)|+2:=by
    rw [Eq]
    have J:=abs_sub ((m:Real)*((D:Real)*alpha-(A:Real))+((D:Real)*x-(g:Real))) ((D:Real)*y-(h:Real))
    have K:=abs_add_le ((m:Real)*((D:Real)*alpha-(A:Real))) ((D:Real)*x-(g:Real))
    linarith
  have E3:|w|≤|v|+|v-w|:=by
    calc
      |w|=|v+(w-v)|:=by congr 1;ring
      _≤|v|+|w-v|:=abs_add_le _ _
      _=|v|+|v-w|:=by rw [abs_sub_comm w v]
  change (C:Real)≤|w| at ER
  have T:(C:Real)-|(m:Real)|-2≤|v|:=by linarith
  unfold v at T
  rw [abs_mul,abs_of_pos Hd] at T
  apply (div_le_iff₀ Hd).2
  change (C:Real)-|(m:Real)|-2≤_
  nlinarith only [T]

/-- Exact rational lattice spacing from a coprime approximation, as used
    by the continued-fraction contraction certificates. -/
theorem rational_homogeneous_gap (P Q : Nat) (m k : Int) (alpha eps : Real)
    (hQ:0<Q) (hPQ:Nat.Coprime P Q) (hm:m≠0) (hmQ:m.natAbs<Q)
    (he:0≤eps) (Happrox:|alpha-(P:Real)/Q|≤eps) :
    (1:Real)/Q-|(m:Real)| * eps≤|(m:Real)*alpha-(k:Real)| := by
  have HD:(0:Real)<Q:=by exact_mod_cast hQ
  have Hneq:m*(P:Int)-k*(Q:Int)≠0:=by
    intro E
    have HE:m*(P:Int)=k*(Q:Int):=sub_eq_zero.mp E
    have Habs:m.natAbs*P=k.natAbs*Q:=by simpa [Int.natAbs_mul] using congrArg Int.natAbs HE
    have Hdiv:Q∣m.natAbs*P:=by rw [Habs];exact dvd_mul_left _ _
    have T:Q∣m.natAbs:=hPQ.symm.dvd_of_dvd_mul_right Hdiv
    have hmpos:0 < m.natAbs:=Int.natAbs_pos.mpr hm
    exact (not_le_of_gt hmQ) (Nat.le_of_dvd hmpos T)
  have Hunit:(1:Int)≤|m*(P:Int)-k*(Q:Int)|:=by
    have E:0 < |m*(P:Int)-k*(Q:Int)|:=abs_pos.mpr Hneq
    omega
  have HunitR:(1:Real)≤|(m:Real)*(P:Real)-(k:Real)*(Q:Real)|:=by exact_mod_cast Hunit
  have E0:(1:Real)/Q≤|(m:Real)*((P:Real)/Q)-(k:Real)|:=by
    apply (div_le_iff₀ HD).2
    calc
      _≤|(m:Real)*(P:Real)-(k:Real)*(Q:Real)|:=HunitR
      _=|(m:Real)*((P:Real)/Q)-(k:Real)| * (Q:Real):=by
        rw [←abs_of_pos HD,←abs_mul]
        congr 1
        field_simp <;> ring
  have E1: |(m:Real)*(alpha-(P:Real)/Q)|≤|(m:Real)| * eps:=by rw [abs_mul];exact mul_le_mul_of_nonneg_left Happrox (abs_nonneg _)
  have T:=abs_sub ((m:Real)*alpha-(k:Real)) ((m:Real)*(alpha-(P:Real)/Q))
  rw [show (m:Real)*alpha-(k:Real)-(m:Real)*(alpha-(P:Real)/Q)=(m:Real)*((P:Real)/Q)-(k:Real) by ring] at T
  linarith

end RiisLogLatticeSeparation
#print axioms RiisLogLatticeSeparation.circular_lower
#print axioms RiisLogLatticeSeparation.rounded_inhomogeneous_gap
#print axioms RiisLogLatticeSeparation.rational_homogeneous_gap
