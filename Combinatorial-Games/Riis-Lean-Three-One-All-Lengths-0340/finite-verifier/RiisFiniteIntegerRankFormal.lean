import Mathlib
import RiisFiniteProfileFormal
import RiisFiniteRelativeGateFormal
noncomputable section
open Finset
namespace RiisFiniteIntegerRank
open RiisUnequal RiisProfile RiisP16Normalization RiisRenewalMean RiisActualRank
open RiisFiniteRelativeGate RiisFiniteProfile RiisLowCountMeans RiisSparseUnscaled
set_option maxHeartbeats 2000000

def D (n o : Nat) : Int := 15^(n-o)
def L (n : Nat) : Int := 16^n
def bp (z e : Nat) : Int := 16^e*15^(z-e)
def optP (z k : Nat) (s : Option Nat) : Int :=
  match s with | none => 0 | some v =>16^k*bp z v
def optJ (z k : Nat) (s : Option Nat) : Int :=
  match s with | none => 0 | some v =>(v+k:Nat)*16^k*bp z v
def Pnum (n o : Nat) (P : Shape) : Int :=
  16*(bp (n-o) P.t-D n o)+optP (n-o) 1 P.s+optP (n-o) 2 P.r
def Jnum (n o : Nat) (P : Shape) : Int :=
  240*D n o+16*((P.t:Int)-15)*bp (n-o) P.t+optJ (n-o) 1 P.s+optJ (n-o) 2 P.r
def Anum (n o : Nat) (P : Shape) : Int := L n+Pnum n o P
def Rnum (n o : Nat) (P : Shape) : Int :=
  Pnum n o P*Anum n o P-D n o*((n:Int)*Pnum n o P-Jnum n o P)

def rankLess (n o : Nat) (P Q : Shape) : Prop :=
  Rnum n o P*Anum n o Q < Rnum n o Q*Anum n o P
def farGate (n o : Nat) (P Q : Shape) : Prop :=
  Rnum n o P*Anum n o Q*(L n)^2<
  Rnum n o Q*Anum n o P*((L n)^2-52*(n:Int)^2*(D n o)^2)

def rankLessB (n o : Nat) (P Q : Shape) : Bool := decide (Rnum n o P*Anum n o Q<Rnum n o Q*Anum n o P)
def farGateB (n o : Nat) (P Q : Shape) : Bool := decide (Rnum n o P*Anum n o Q*(L n)^2 < Rnum n o Q*Anum n o P*((L n)^2-52*(n:Int)^2*(D n o)^2))
theorem rankLessB_true (n o : Nat) (P Q : Shape) : rankLessB n o P Q=true ↔ rankLess n o P Q := by simp [rankLessB,rankLess]
theorem farGateB_true (n o : Nat) (P Q : Shape) : farGateB n o P Q=true ↔ farGate n o P Q := by simp [farGateB,farGate]

theorem bp_cast (z e : Nat) (H : e ≤ z) :
    (bp z e:Real)=(15:Real)^z*beta^e := by
  unfold bp beta
  push_cast
  rw [div_pow,show (15:Real)^z=(15:Real)^(z-e)*15^e by rw [←pow_add,Nat.sub_add_cancel H]]
  field_simp
  ring

theorem optP_cast (n o k : Nat) (s : Option Nat) (H : ∀ v,s=some v→v ≤ n-o) :
    (optP (n-o) k s:Real)=(D n o:Real)*((16:Real)^k*term s) := by
  cases s with
  | none => simp [optP,term]
  | some v =>
    simp only [optP,term,Int.cast_mul,Int.cast_pow,Int.cast_ofNat]
    rw [bp_cast _ _ (H v rfl)]
    unfold D
    push_cast
    ring

theorem optJ_cast (n o k : Nat) (s : Option Nat) (H : ∀ v,s=some v→v ≤ n-o) :
    (optJ (n-o) k s:Real)=(D n o:Real)*((16:Real)^k*weightedTerm k s) := by
  cases s with
  | none => simp [optJ,weightedTerm]
  | some v =>
    simp only [optJ,weightedTerm,Int.cast_mul,Int.cast_pow,Int.cast_ofNat,Int.cast_natCast]
    rw [bp_cast _ _ (H v rfl)]
    unfold D
    push_cast
    ring

theorem full_scaled (n o : Nat) (H : o ≤ n) :
    (D n o:Real)*((16:Real)^o*beta^(n-o))=(L n:Real) := by
  unfold D L beta
  push_cast
  rw [div_pow,show (16:Real)^n=(16:Real)^o*16^(n-o) by rw [←pow_add,Nat.add_sub_of_le H]]
  field_simp

theorem scaled_mean (w : Bits) (n o : Nat) (P : Shape) (H : wordMatches w n o P) :
    (D n o:Real)*mean (lawOf hp hq w n)=(Anum n o P:Real) := by
  have HE:=matches_exponents w n o P H
  rw [actual_mean_shape w n o P H]
  unfold Anum Pnum
  push_cast
  rw [bp_cast _ _ HE.1,optP_cast _ _ _ _ HE.2.1,optP_cast _ _ _ _ HE.2.2]
  have Hfull:=full_scaled n o (by have := ones_le w n;have := H.1;omega)
  have HD : (D n o:Real)=(15:Real)^(n-o) := by unfold D;push_cast;rfl
  rw [HD] at Hfull
  rw [HD]
  linear_combination Hfull

theorem scaled_moment (w : Bits) (n o : Nat) (P : Shape) (H : wordMatches w n o P) :
    (D n o:Real)*moment (lawOf hp hq w n)=((n:Real)*(L n:Real)+(Jnum n o P:Real)) := by
  have HE:=matches_exponents w n o P H
  rw [actual_moment_shape w n o P H]
  unfold Jnum
  push_cast
  rw [bp_cast _ _ HE.1,optJ_cast _ _ _ _ HE.2.1,optJ_cast _ _ _ _ HE.2.2]
  have Hfull:=full_scaled n o (by have := ones_le w n;have := H.1;omega)
  have HD : (D n o:Real)=(15:Real)^(n-o) := by unfold D;push_cast;rfl
  rw [HD] at Hfull
  rw [HD]
  linear_combination (n:Real)*Hfull

theorem prob_scaled (w : Bits) (n o : Nat) (H : ones w n=o) :
    (lawOf hp hq w n).prob=(D n o:Real)/(L n:Real) := by
  change coin p w n=_
  rw [coin_formula,H]
  unfold p q D L
  push_cast
  rw [div_pow,div_pow,one_pow,div_mul_div_comm,one_mul,←pow_add,Nat.add_sub_of_le (show o ≤ n by have := ones_le w n;omega)]

theorem Anum_pos (w : Bits) (n o : Nat) (P : Shape) (H : wordMatches w n o P) :
    0 < (Anum n o P:Real) := by
  rw [←scaled_mean w n o P H]
  have hn : 0 < n := by have := H.1;have := H.2.1;have := ones_le w n;omega
  exact mul_pos (by unfold D;positivity) (RiisP16RankAssembly.actual_mean_positive w n hn)

theorem residual_formula (w : Bits) (n o : Nat) (P : Shape) (H : wordMatches w n o P) :
    residualRank (lawOf hp hq w n)=(Rnum n o P:Real)/((D n o:Real)*(Anum n o P:Real)) := by
  let A:=lawOf hp hq w n
  have hA:=Anum_pos w n o P H
  have hD : 0 < (D n o:Real) := by unfold D;positivity
  have hL : 0 < (L n:Real) := by unfold L;positivity
  have hμ : mean A=(Anum n o P:Real)/(D n o:Real) := (eq_div_iff hD.ne').2 (by have E:=scaled_mean w n o P H;rw [mul_comm];exact E)
  have hJ : moment A=((n:Real)*(L n:Real)+(Jnum n o P:Real))/(D n o:Real) := (eq_div_iff hD.ne').2 (by have E:=scaled_moment w n o P H;rw [mul_comm];exact E)
  have hu:=prob_scaled w n o H.1
  unfold residualRank rank K
  change mean A+moment A/mean A-1/A.prob-n=_
  rw [hμ,hJ,hu]
  unfold Rnum
  push_cast
  have hAnum : (Anum n o P:Real)=(L n:Real)+(Pnum n o P:Real) := by unfold Anum;push_cast;ring
  field_simp [hA.ne',hD.ne',hL.ne']
  rw [hAnum]
  ring

theorem actual_rankLess (a b : Bits) (n o : Nat) (P Q : Shape)
    (HA : wordMatches a n o P) (HB : wordMatches b n o Q) (H : rankLess n o P Q) :
    residualRank (lawOf hp hq a n) < residualRank (lawOf hp hq b n) := by
  rw [residual_formula a n o P HA,residual_formula b n o Q HB]
  have hA:=Anum_pos a n o P HA
  have hB:=Anum_pos b n o Q HB
  have hD : 0 < (D n o:Real) := by unfold D;positivity
  apply (div_lt_div_iff₀ (mul_pos hD hA) (mul_pos hD hB)).2
  have H' : (Rnum n o P:Real)*(Anum n o Q:Real) < (Rnum n o Q:Real)*(Anum n o P:Real) := by exact_mod_cast H
  have E:=mul_lt_mul_of_pos_left H' hD
  nlinarith only [E]

theorem actual_far (a b : Bits) (n o : Nat) (P Q : Shape)
    (HA : wordMatches a n o P) (HB : wordMatches b n o Q) (H : farGate n o P Q) :
    1/2 < W p n n a b := by
  have Ho : 2 ≤ ones a n := by have := HA.1;have := HA.2.1;omega
  have He : ones a n=ones b n := HA.1.trans HB.1.symm
  apply relative_gate a b n Ho He
  rw [residual_formula a n o P HA,residual_formula b n o Q HB,prob_scaled a n o HA.1]
  have hA:=Anum_pos a n o P HA
  have hB:=Anum_pos b n o Q HB
  have hD : 0 < (D n o:Real) := by unfold D;positivity
  have hL : 0 < (L n:Real) := by unfold L;positivity
  have H' : (Rnum n o P:Real)*(Anum n o Q:Real)*(L n:Real)^2<
    (Rnum n o Q:Real)*(Anum n o P:Real)*((L n:Real)^2-52*(n:Real)^2*(D n o:Real)^2) := by exact_mod_cast H
  apply (div_lt_iff₀ (mul_pos hD hA)).2
  -- use common positive denominator via explicit algebra.
  have E : (1-52*(n:Real)^2*((D n o:Real)/(L n:Real))^2)*((Rnum n o Q:Real)/((D n o:Real)*(Anum n o Q:Real)))*((D n o:Real)*(Anum n o P:Real))=
     ((Rnum n o Q:Real)*(Anum n o P:Real)*((L n:Real)^2-52*(n:Real)^2*(D n o:Real)^2))/((Anum n o Q:Real)*(L n:Real)^2) := by field_simp;ring
  rw [E]
  apply (lt_div_iff₀ (by positivity)).2
  simpa only [mul_assoc] using H'

end RiisFiniteIntegerRank
#print axioms RiisFiniteIntegerRank.residual_formula
#print axioms RiisFiniteIntegerRank.actual_far

