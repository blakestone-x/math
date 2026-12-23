import Mathlib
import RiisOneOneResidualFiniteBaseFormal
import RiisOneOneResidualNearActualFormal
open RiisP16FiniteGates RiisStateBounds RiisLowCountMeans RiisOneOneResidualFar
open RiisOneOneResidualNearActual RiisOneOneResidualFinite
noncomputable section
namespace RiisOneOneResidualCast
set_option maxHeartbeats 2000000

def D0 : Real := (15:Real)^130

theorem D0_pos : 0<D0:=by unfold D0;positivity

theorem H_scaled (z : Nat) (Hcap:z≤130) : (H z 1:Real)=D0*headWeight z := by
  have E:=RiisStateBounds.weight_scaled 130 (z,1) Hcap
  change (H z 1:Real)=(scaleDen 130:Real)*RiisResidualStripping.weight (z,1) at E
  rw [E]
  have ED : (scaleDen 130:Real)=D0:=by norm_num [scaleDen,D0]
  rw [ED]
  simp [RiisResidualStripping.weight,headWeight]

theorem pure_scaled (r : Nat) (Hcap:r≤130) : (RiisOneOneResidualFinite.pure r:Real)=D0*pureMean r := by
  have E:=RiisStateBounds.weight_scaled 130 (r,0) Hcap
  change (H r 0:Real)=(scaleDen 130:Real)*RiisResidualStripping.weight (r,0) at E
  have ED : (scaleDen 130:Real)=D0:=by norm_num [scaleDen,D0]
  rw [ED] at E
  unfold RiisOneOneResidualFinite.pure
  rw [Int.cast_mul,Int.cast_sub,E]
  unfold pureMean RiisResidualStripping.weight
  simp only [pow_zero,one_mul]
  have HD : (↑((15:Int)^130):Real)=D0:=by norm_num [D0]
  rw [HD]
  norm_num
  ring

theorem root_gate_real (z w : Nat) (hz:z≤130) (hw:w≤130) (Hgate:rootGate z w=true) :
    2*globalNu*(headWeight z+headWeight w+pureMean (z/2)+pureMean (w/2)) <
      headWeight w-headWeight z-pureMean (z/2) := by
  have E:=of_decide_eq_true Hgate
  have E' : 2*16*(15:Real)^12*((H z 1:Real)+(H w 1:Real)+(RiisOneOneResidualFinite.pure (z/2):Real)+(RiisOneOneResidualFinite.pure (w/2):Real)) <
      ((H w 1:Real)-(H z 1:Real)-(RiisOneOneResidualFinite.pure (z/2):Real))*(16:Real)^16 := by
    exact_mod_cast E
  rw [H_scaled z hz,H_scaled w hw,pure_scaled (z/2) (by omega),pure_scaled (w/2) (by omega)] at E'
  apply lt_of_mul_lt_mul_left _ (show 0≤D0*(16:Real)^16 from mul_nonneg D0_pos.le (by positivity))
  calc
    _ = 2*16*(15:Real)^12*(D0*headWeight z+D0*headWeight w+D0*pureMean (z/2)+D0*pureMean (w/2)) := by
      unfold globalNu RiisP16Tail.u
      norm_num
      ring
    _ < _ := by convert E' using 1 <;> ring

theorem leaf_gate_real (z w r s : Nat) (hz:z≤130) (hw:w≤130) (hr:r≤130) (hs:s≤130)
    (Hgate:leafGate z r w s=true) :
    2*parentNu z r w s*(headWeight z+headWeight w+|pureMean r-pureMean s|) <
      |oneMean w s-oneMean z r| := by
  let Z:=parentZ z r w s
  let n:=Z+4
  have E:=of_decide_eq_true Hgate
  change |H w 1+RiisOneOneResidualFinite.pure s-(H z 1+RiisOneOneResidualFinite.pure r)| * (16:Int)^n >
    2*(n:Int)*15^Z*(H z 1+H w 1+|RiisOneOneResidualFinite.pure r-RiisOneOneResidualFinite.pure s|) at E
  have E' : 2*(n:Real)*15^Z*((H z 1:Real)+(H w 1:Real)+|(RiisOneOneResidualFinite.pure r:Real)-(RiisOneOneResidualFinite.pure s:Real)|) <
      |(H w 1:Real)+(RiisOneOneResidualFinite.pure s:Real)-((H z 1:Real)+(RiisOneOneResidualFinite.pure r:Real))| * (16:Real)^n := by exact_mod_cast E
  rw [H_scaled z hz,H_scaled w hw,pure_scaled r hr,pure_scaled s hs,
    ←mul_sub,abs_mul,abs_of_pos D0_pos,
    show D0*headWeight w+D0*pureMean s-(D0*headWeight z+D0*pureMean r)=D0*(oneMean w s-oneMean z r) by unfold oneMean pureMean;ring,
    abs_mul,abs_of_pos D0_pos] at E'
  apply lt_of_mul_lt_mul_left _ (show 0≤D0*(16:Real)^n from mul_nonneg D0_pos.le (by positivity))
  calc
    _ = 2*(n:Real)*15^Z*(D0*headWeight z+D0*headWeight w+D0*|pureMean r-pureMean s|) := by
      unfold parentNu
      change D0*(16:Real)^n*(2*((n:Real)*RiisP16Tail.u Z 4)*(headWeight z+headWeight w+|pureMean r-pureMean s|))=_
      rw [RiisCatalogParentBounds.u_num,show Z+4=n by rfl]
      field_simp
      ring
    _ < _ := by convert E' using 1 <;> ring

end RiisOneOneResidualCast
#print axioms RiisOneOneResidualCast.root_gate_real
#print axioms RiisOneOneResidualCast.leaf_gate_real
