import Mathlib
import RiisTightFiniteGateFormal
open Finset
noncomputable section
namespace RiisTightFiniteRank
open RiisUnequal RiisProfile RiisP16Normalization RiisRenewalMean RiisActualRank
open RiisFiniteRelativeGate RiisFiniteProfile RiisFiniteIntegerRank RiisFiniteResidual RiisTightFiniteGate
set_option maxHeartbeats 2000000

def tightCheck (n o : Nat) (A B : Shape) : Bool :=
  decide (25*(n:Int)^2*(D n o)^2*massInt n o A B*Anum n o A*Anum n o B <
    (L n)^2*(Rnum n o B*Anum n o A-Rnum n o A*Anum n o B))

theorem tight_actual (a b : Bits) (n o : Nat) (A B : Shape)
    (HA : wordMatches a n o A) (HB : wordMatches b n o B) (H : tightCheck n o A B=true) :
    1/2 < W p n n a b := by
  let X:=lawOf hp hq a n
  let Y:=lawOf hp hq b n
  have hD : 0<(D n o:Real) := by unfold D;positivity
  have hL : 0<(L n:Real) := by unfold L;positivity
  have hA:=Anum_pos a n o A HA
  have hB:=Anum_pos b n o B HB
  have HE : 25*(n:Real)^2*(D n o:Real)^2*(massInt n o A B:Real)*(Anum n o A:Real)*(Anum n o B:Real) <
      (L n:Real)^2*((Rnum n o B:Real)*(Anum n o A:Real)-(Rnum n o A:Real)*(Anum n o B:Real)) := by
    exact_mod_cast (of_decide_eq_true H)
  have EM:=mass_scaled a b n o A B HA HB
  have ERa:=residual_formula a n o A HA
  have ERb:=residual_formula b n o B HB
  have Hu:=prob_scaled a n o HA.1
  have Hv:=prob_scaled b n o HB.1
  have Hrank : residualRank Y-residualRank X=rank Y-rank X := by
    unfold residualRank
    change rank Y-1/(lawOf hp hq b n).prob-n-(rank X-1/(lawOf hp hq a n).prob-n)=_
    rw [Hu,Hv]
    ring
  have Hgate : 25*(n:Real)^2*X.prob^2*S X Y < residualRank Y-residualRank X := by
    change 25*(n:Real)^2*(lawOf hp hq a n).prob^2*S (lawOf hp hq a n) (lawOf hp hq b n) <
      residualRank (lawOf hp hq b n)-residualRank (lawOf hp hq a n)
    rw [Hu,ERa,ERb]
    let d:Real:=D n o
    let l:Real:=L n
    let A0:Real:=Anum n o A
    let B0:Real:=Anum n o B
    let RA:Real:=Rnum n o A
    let RB:Real:=Rnum n o B
    let mass:Real:=massInt n o A B
    let s:Real:=S (lawOf hp hq a n) (lawOf hp hq b n)
    have h0 : 0<d*l^2*A0*B0 := by positivity
    have Ha : 25*(n:Real)^2*(d/l)^2*s*(d*l^2*A0*B0)=25*(n:Real)^2*d^2*mass*A0*B0 := by
      have E : d*s=mass:=EM
      rw [←E]
      have hl : l≠0:=hL.ne'
      field_simp [hl]
      <;> ring
    have Hb : (RB/(d*B0)-RA/(d*A0))*(d*l^2*A0*B0)=l^2*(RB*A0-RA*B0) := by
      have hd : d≠0:=hD.ne'
      have ha0 : A0≠0:=hA.ne'
      have hb0 : B0≠0:=hB.ne'
      field_simp [hd,ha0,hb0]
      ring
    change 25*(n:Real)^2*(d/l)^2*s<RB/(d*B0)-RA/(d*A0)
    apply lt_of_mul_lt_mul_right _ h0.le
    rw [Ha,Hb]
    exact HE
  rw [Hrank] at Hgate
  have H0 : 0≤25*(n:Real)^2*X.prob^2*S X Y:=mul_nonneg (by positivity) (S_nonneg X Y)
  have Habs := Hgate.trans_le (le_abs_self _)
  exact ((P16.p16_affine_gate_actual a b n (by have:=HA.1;have:=HA.2.1;omega) (HA.1.trans HB.1.symm) Habs).1).mpr (sub_pos.mp (H0.trans_lt Hgate))

end RiisTightFiniteRank
#print axioms RiisTightFiniteRank.tight_actual

