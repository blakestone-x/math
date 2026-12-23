import Mathlib
import RiisActualIncrementFormal
import RiisTightFiniteGateFormal
open Finset
noncomputable section
namespace RiisAbelFiniteGate
open RiisUnequal RiisProfile RiisP16Normalization RiisRenewalMean RiisActualRank
open RiisKernelIdentity RiisKernelReindex RiisActualIncrement RiisFiniteProfile RiisFiniteIntegerRank RiisTightFiniteGate
set_option maxHeartbeats 3000000

def prefixL1 {n : Nat} (A B : Law n) : Real :=
  ∑ d∈range n,|prefixMass (delta A B) (d+1)|

theorem affine_abel_error {n : Nat} (A B : Law n) (u : Real) (hn : 0<n)
    (hA : 0<A.prob) (hB : 0<B.prob) (hmu : 0 < mean A)
    (hG : 0 < G A B 0) (hnu:0≤u)
    (Hi : ∀ j,j<n→|mean A*(g A B (j+1)-g A B j)-1|≤24*(n:Real)*u) :
    |F A B-((mean B-mean A)+(moment B-moment A)/mean A)|≤(24*(n:Real)*u/mean A)*prefixL1 A B := by
  let e:=fun d:Nat=>g A B (n-d)-(1+((n-d:Nat):Real)/mean A)
  have HE : (mean B-mean A)+(moment B-moment A)/mean A=
      ∑ d∈range n,delta A B d*(1+((n-d:Nat):Real)/mean A) := by
    rw [←sum_delta,←sum_moment_delta,sum_div,←sum_add_distrib]
    apply sum_congr rfl
    intro d hd
    ring
  have Hdiff : F A B-((mean B-mean A)+(moment B-moment A)/mean A)=∑ d∈range n,delta A B d*e d := by
    rw [F_formula A B hn hA hB,HE,←sum_sub_distrib]
    apply sum_congr rfl
    intro d hd
    unfold e
    ring
  have hen:e n=0:=by unfold e g;rw [Nat.sub_self,div_self hG.ne'];simp
  rw [Hdiff,abel_prefix,hen,mul_zero,zero_add]
  have Hstep (d : Nat) (hd:d<n) : |e d-e (d+1)|≤24*(n:Real)*u/mean A := by
    let j:=n-d-1
    have hj:j<n:=by unfold j;omega
    have Hj1:j+1=n-d:=by unfold j;omega
    have Hj2:j=n-(d+1):=by unfold j;omega
    have E:=Hi j hj
    have R : mean A*(e d-e (d+1))=mean A*(g A B (j+1)-g A B j)-1 := by
      unfold e
      rw [←Hj1,←Hj2]
      push_cast
      field_simp [hmu.ne']
      ring
    rw [←R,abs_mul,abs_of_pos hmu] at E
    apply (le_div_iff₀ hmu).2
    rw [mul_comm]
    exact E
  refine (abs_sum_le_sum_abs _ _).trans ?_
  unfold prefixL1
  rw [mul_sum]
  apply sum_le_sum
  intro d hd
  rw [abs_mul,mul_comm (|prefixMass (delta A B) (d+1)|)]
  exact mul_le_mul_of_nonneg_right (Hstep d (mem_range.mp hd)) (abs_nonneg _)

theorem actual_abel_positive (a b : Bits) (n : Nat) (ho : 2≤ones a n) (he : ones a n=ones b n)
    (H : (24*(n:Real)*(lawOf hp hq a n).prob/mean (lawOf hp hq a n))*prefixL1 (lawOf hp hq a n) (lawOf hp hq b n) <
      (mean (lawOf hp hq b n)-mean (lawOf hp hq a n))+(moment (lawOf hp hq b n)-moment (lawOf hp hq a n))/mean (lawOf hp hq a n)) :
    1/2 < W p n n a b := by
  let A:=lawOf hp hq a n
  let B:=lawOf hp hq b n
  have hcoin : coin p a n=coin p b n:=by rw [coin_formula,coin_formula,he]
  have hn : 0<n:=by have:=ones_le a n;omega
  have hprob:=P16.probability_bounds a n ho
  have Hinc:=actual_uniform_increment hp hq a b n hn hcoin hprob.1 hprob.2 (p16_normalized_mean_bound a n ho) (p16_normalized_mean_bound b n (he ▸ ho))
  have ha : 0<A.prob:=RiisRenewalMean.coin_pos hp hq a n
  have hb : 0<B.prob:=RiisRenewalMean.coin_pos hp hq b n
  have hm : 0 < mean A:=(one_div_pos.mpr ha).trans_le (actual_mean_ge_inv hp hq a n hn)
  have Herror:=affine_abel_error A B A.prob hn ha hb hm Hinc.1 ha.le Hinc.2
  have HF : 0 < F A B:=by linarith [(abs_le.mp Herror).1]
  unfold F at HF
  have HG := (div_pos_iff_of_pos_right Hinc.1).mp HF
  have E:=score_half_unequal hp hq n n a b
  change score A B n n=2*W p n n a b-1 at E
  linarith

def prefixL1Int (n o : Nat) (A B : Shape) : Int :=
  ((List.range n).map (fun k=>|prefixInt n o A B (k+1)|)).sum

theorem prefixL1_scaled (a b : Bits) (n o : Nat) (A B : Shape)
    (HA : wordMatches a n o A) (HB : wordMatches b n o B) :
    (D n o:Real)*prefixL1 (lawOf hp hq a n) (lawOf hp hq b n)=(prefixL1Int n o A B:Real) := by
  have hD : 0<(D n o:Real):=by unfold D;positivity
  have help (k : Nat) (hk:k≤n) :
      (D n o:Real)*∑ d∈range k,|prefixMass (delta (lawOf hp hq a n) (lawOf hp hq b n)) (d+1)| =
        (((List.range k).map (fun d=>|prefixInt n o A B (d+1)|)).sum:Int) := by
    induction k with
    | zero=>simp
    | succ k ih=>
      rw [sum_range_succ,mul_add,ih (by omega)]
      have E:=prefix_scaled a b n o (k+1) A B HA HB (by omega)
      have K : (D n o:Real)*|prefixMass (delta (lawOf hp hq a n) (lawOf hp hq b n)) (k+1)|=|(prefixInt n o A B (k+1):Real)| := by
        rw [←E,abs_mul,abs_of_nonneg hD.le]
      rw [K,List.range_succ,List.map_append,List.sum_append]
      simp
  exact help n le_rfl

def prefixAccum (n o : Nat) (A B : Shape) : Nat→Int×Int
  | 0=>(0,0)
  | k+1=>
    let X:=prefixAccum n o A B k
    let cum:=X.1+retDiff n o A B k
    (cum,X.2+|cum|)

theorem prefixAccum_correct (n o : Nat) (A B : Shape) (k : Nat) :
    (prefixAccum n o A B k).1=prefixInt n o A B k ∧
    (prefixAccum n o A B k).2=((List.range k).map (fun d=>|prefixInt n o A B (d+1)|)).sum := by
  induction k with
  | zero=>simp [prefixAccum,prefixInt]
  | succ k ih=>
    have E:prefixInt n o A B (k+1)=prefixInt n o A B k+retDiff n o A B k:=by
      unfold prefixInt
      rw [List.range_succ,List.map_append,List.sum_append]
      simp
    simp only [prefixAccum,ih.1,ih.2]
    rw [←E,List.range_succ,List.map_append,List.sum_append]
    simp

def prefixFast (n o : Nat) (A B : Shape) : Int := (prefixAccum n o A B n).2

theorem prefixFast_correct (n o : Nat) (A B : Shape) : prefixFast n o A B=prefixL1Int n o A B :=
  (prefixAccum_correct n o A B n).2

def abelCheck (n o : Nat) (A B : Shape) : Bool :=
  decide (24*(n:Int)*(D n o)^2*prefixFast n o A B <
    L n*((Pnum n o B-Pnum n o A)*Anum n o A+(Jnum n o B-Jnum n o A)*D n o))

theorem abelCheck_actual (a b : Bits) (n o : Nat) (A B : Shape)
    (HA : wordMatches a n o A) (HB : wordMatches b n o B) (H : abelCheck n o A B=true) :
    1/2 < W p n n a b := by
  have hD : 0<(D n o:Real):=by unfold D;positivity
  have hL : 0<(L n:Real):=by unfold L;positivity
  have hA:=Anum_pos a n o A HA
  have HP:=prefixL1_scaled a b n o A B HA HB
  have Hμa:=scaled_mean a n o A HA
  have Hμb:=scaled_mean b n o B HB
  have HJa:=scaled_moment a n o A HA
  have HJb:=scaled_moment b n o B HB
  have HPa : (Anum n o A:Real)=(L n:Real)+(Pnum n o A:Real):=by unfold Anum;push_cast;rfl
  have HPb : (Anum n o B:Real)=(L n:Real)+(Pnum n o B:Real):=by unfold Anum;push_cast;rfl
  have HV : (D n o:Real)*(mean (lawOf hp hq b n)-mean (lawOf hp hq a n))=(Pnum n o B:Real)-(Pnum n o A:Real):=by linarith
  have HJ : (D n o:Real)*(moment (lawOf hp hq b n)-moment (lawOf hp hq a n))=(Jnum n o B:Real)-(Jnum n o A:Real):=by linarith
  have Hmu : mean (lawOf hp hq a n)=(Anum n o A:Real)/(D n o:Real):=(eq_div_iff hD.ne').mpr (by rw [mul_comm];exact Hμa)
  have Hv : mean (lawOf hp hq b n)-mean (lawOf hp hq a n)=((Pnum n o B:Real)-(Pnum n o A:Real))/(D n o:Real):=(eq_div_iff hD.ne').mpr (by rw [mul_comm];exact HV)
  have Hj : moment (lawOf hp hq b n)-moment (lawOf hp hq a n)=((Jnum n o B:Real)-(Jnum n o A:Real))/(D n o:Real):=(eq_div_iff hD.ne').mpr (by rw [mul_comm];exact HJ)
  have Hpl : prefixL1 (lawOf hp hq a n) (lawOf hp hq b n)=(prefixL1Int n o A B:Real)/(D n o:Real):=(eq_div_iff hD.ne').mpr (by rw [mul_comm];exact HP)
  have Hreal : 24*(n:Real)*(D n o:Real)^2*(prefixL1Int n o A B:Real) <
      (L n:Real)*(((Pnum n o B:Real)-(Pnum n o A:Real))*(Anum n o A:Real)+((Jnum n o B:Real)-(Jnum n o A:Real))*(D n o:Real)) := by
    have E:=of_decide_eq_true H
    change 24*(n:Int)*(D n o)^2*prefixFast n o A B < L n*((Pnum n o B-Pnum n o A)*Anum n o A+(Jnum n o B-Jnum n o A)*D n o) at E
    rw [prefixFast_correct] at E
    exact_mod_cast E
  apply actual_abel_positive a b n (by have:=HA.1;have:=HA.2.1;omega) (HA.1.trans HB.1.symm)
  rw [prob_scaled a n o HA.1,Hv,Hj,Hpl,Hmu]
  let d:Real:=D n o
  let l:Real:=L n
  let m:Real:=Anum n o A
  let P:Real:=(Pnum n o B:Real)-(Pnum n o A:Real)
  let J:Real:=(Jnum n o B:Real)-(Jnum n o A:Real)
  let C:Real:=prefixL1Int n o A B
  change (24*(n:Real)*(d/l)/(m/d))*(C/d)<P/d+(J/d)/(m/d)
  have hd:d≠0:=hD.ne'
  have hl:l≠0:=hL.ne'
  have hm:m≠0:=hA.ne'
  have hp:0<d*l*m:=by positivity
  apply lt_of_mul_lt_mul_right _ hp.le
  have E1:(24*(n:Real)*(d/l)/(m/d))*(C/d)*(d*l*m)=24*(n:Real)*d^2*C:=by field_simp [hd,hl,hm];ring
  have E2:(P/d+(J/d)/(m/d))*(d*l*m)=l*(P*m+J*d):=by field_simp [hd,hl,hm];ring
  rw [E1,E2]
  exact Hreal

end RiisAbelFiniteGate
#print axioms RiisAbelFiniteGate.affine_abel_error
#print axioms RiisAbelFiniteGate.abelCheck_actual

