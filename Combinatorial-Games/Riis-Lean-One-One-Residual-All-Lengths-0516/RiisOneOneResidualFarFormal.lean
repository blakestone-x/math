import Mathlib
import RiisStateBoundsFormal
import RiisAllLengthParentBoundFormal
open RiisLowCountMeans
noncomputable section
namespace RiisOneOneResidualFar
set_option maxHeartbeats 1000000

def headWeight (z : Nat) : Real :=16*beta^z
def oneMean (z r : Nat) : Real :=headWeight z+16*(beta^r-1)
def globalNu : Real:=16*RiisP16Tail.u 12 4

theorem mean_bounds (z r : Nat) (hr:r≤z/2) :
    headWeight z≤oneMean z r ∧ oneMean z r≤2*headWeight z := by
  have hb : (1:Real)≤beta:=by norm_num [beta]
  have H1: (1:Real)≤beta^r:=one_le_pow₀ hb
  have H2: beta^r≤beta^z:=pow_le_pow_right₀ hb (by omega)
  unfold oneMean headWeight
  constructor <;> linarith

theorem head_pos (z : Nat) : 0<headWeight z:=by unfold headWeight beta;positivity

theorem head_mono (z w : Nat) (h:z≤w) : headWeight z≤headWeight w := by
  unfold headWeight
  exact mul_le_mul_of_nonneg_left (pow_le_pow_right₀ (by norm_num [beta]) h) (by norm_num)

theorem global_nu_small : 0≤globalNu ∧ 2*globalNu<1/1000 := by norm_num [globalNu,RiisP16Tail.u]

theorem head_scale (z w d : Nat) (h:z+d≤w) :
    headWeight z*beta^d≤headWeight w := by
  rw [←show headWeight (z+d)=headWeight z*beta^d by unfold headWeight;rw [pow_add];ring]
  exact head_mono _ _ h

theorem far_one_means (z w r s : Nat) (hw:z<w) (hr:r≤z/2) (hs:s≤w/2)
    (Hfar:110≤z ∨ z+16<w) :
    2*globalNu*(oneMean z r+oneMean w s) < |oneMean w s-oneMean z r| := by
  have Hz:=head_pos z
  have Hw:=head_pos w
  have E:=mean_bounds z r hr
  have F:=mean_bounds w s hs
  have Hmono:=head_mono z w hw.le
  have Htotal : 0<oneMean z r+oneMean w s:=by linarith
  have G:=mul_lt_mul_of_pos_right global_nu_small.2 Htotal
  have Hsum:oneMean z r+oneMean w s≤4*headWeight w:=by linarith
  have J:2*globalNu*(oneMean z r+oneMean w s)<headWeight w/250:=by linarith
  have Hdiff:headWeight w/250 < oneMean w s-oneMean z r:=by
    rcases Hfar with Hlarge|Hskip
    · have Hscale:=head_scale r z 55 (by omega)
      have H55:(32:Real)<beta^55:=by norm_num [beta]
      have Hbound:32*headWeight r≤headWeight z:=by
        have T:=mul_le_mul_of_nonneg_left H55.le (head_pos r).le
        linarith
      have Hmz:oneMean z r≤(33/32:Real)*headWeight z:=by
        unfold oneMean
        have K : 16*(beta^r-1)≤headWeight r:=by unfold headWeight;linarith
        linarith
      have E1:=head_scale z w 1 (by omega)
      rw [pow_one] at E1
      have EH:headWeight z≤(15/16:Real)*headWeight w:=by norm_num [beta] at E1;linarith
      linarith
    · have HS:=head_scale z w 17 (by omega)
      have Hb:(5/2:Real)<beta^17:=by norm_num [beta]
      have M:=mul_le_mul_of_nonneg_left Hb.le Hz.le
      linarith
  exact J.trans (Hdiff.trans_le (le_abs_self _))
end RiisOneOneResidualFar
#print axioms RiisOneOneResidualFar.far_one_means
