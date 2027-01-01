import Frames
set_option maxHeartbeats 3000000
set_option maxRecDepth 4096
namespace Fenn
noncomputable section
def r : ℝ := Real.sqrt 2
theorem r_pos : 0<r := Real.sqrt_pos.2 (by norm_num)
theorem r_sq : r^2=2 := Real.sq_sqrt (by norm_num)
theorem r_ne : r≠0 := ne_of_gt r_pos

def rotA (a b : ℝ) := (a+b)/r
def rotB (a b : ℝ) := (b-a)/r

theorem g1_rot (x y a b : ℝ) :
    g1 (Pv x y/r) (Qv x y/r) (rotA a b) (rotB a b)=g1 (Pv x y) (Qv x y) (a+b) (b-a)/2 := by
  unfold g1 rotA rotB
  field_simp [r_ne]
  rw [r_sq]
  ring

theorem g2_rot (x y a b : ℝ) :
    r*g2 (Pv x y/r) (Qv x y/r) (rotA a b) (rotB a b)=g2 (Pv x y) (Qv x y) (a+b) (b-a)/2 := by
  unfold g2 rotA rotB
  field_simp [r_ne]
  rw [r_sq]
  ring

theorem g3_rot (x y a b : ℝ) :
    g3 (Pv x y/r) (Qv x y/r) (rotA a b) (rotB a b)=g3 (Pv x y) (Qv x y) (a+b) (b-a)/4 := by
  unfold g3 rotA rotB
  field_simp [r_ne]
  have hr : r^4=4 := by rw [show (4:ℕ)=2*2 by decide,pow_mul,r_sq]; norm_num
  rw [hr]
  ring

theorem h1_rot (x y a b : ℝ) :
    r*h1 (Lv x y) (Mv x y) (rotA a b) (rotB a b)=h1 (Lv x y) (Mv x y) (a+b) (b-a) := by
  unfold h1 rotA rotB
  field_simp [r_ne]

theorem h2_rot (x y a b : ℝ) :
    h2 (Lv x y) (Mv x y) (rotA a b) (rotB a b)=h2 (Lv x y) (Mv x y) (a+b) (b-a)/2 := by
  unfold h2 rotA rotB
  field_simp [r_ne]
  rw [r_sq]

def halfDifference (P Q L M N T a b e : ℝ) :=
    -2*a+e*gDiff P Q a b 1+e^2*hDiff L M a b 1+e^4*kDiffLocal L M N T a b 1
def avgNonradial (P Q L M N T a b e : ℝ) :=
    e*gAvg P Q a b 1+e^2*hAvg L M a b 1+e^4*kAvg L M N T a b 1

def du (x y a b e : ℝ) := halfDifference x y (Lu x y) (Mu x y) (N12 x y) (M12 x y) a b e
def dv (x y a b e : ℝ) := halfDifference (Pv x y/r) (Qv x y/r) (Lv x y) (Mv x y) (-N12 x y) (-M12 x y) (rotA a b) (rotB a b) e
def balance (x y a b e : ℝ) :=
  avgNonradial x y (Lu x y) (Mu x y) (N12 x y) (M12 x y) a b e -
    avgNonradial (Pv x y/r) (Qv x y/r) (Lv x y) (Mv x y) (-N12 x y) (-M12 x y) (rotA a b) (rotB a b) e

def eU (x y a b : ℝ) := g2 x y a b/4+h1 (Lu x y) (Mu x y) a b/2
def eV (x y a b : ℝ) := g2 (Pv x y) (Qv x y) (a+b) (b-a)/8+h1 (Lv x y) (Mv x y) (a+b) (b-a)/2
def remU (x y a b e : ℝ) := (hDiffRem (Lu x y) (Mu x y) a b e+kDiffLocalRem (Lu x y) (Mu x y) (N12 x y) (M12 x y) a b e)/2
def remV (x y a b e : ℝ) := r*(hDiffRem (Lv x y) (Mv x y) (rotA a b) (rotB a b) e+
    kDiffLocalRem (Lv x y) (Mv x y) (-N12 x y) (-M12 x y) (rotA a b) (rotB a b) e)/2

theorem du_scaled (x y a b e : ℝ) :
    du x y (e*a) (e*b) e = e*(-2*a+x+2*e^2*eU x y a b+2*e^4*remU x y a b e) := by
  unfold du halfDifference
  have hg : gDiff x y (e*a) (e*b) 1=gDiff x y a b e := by simp [gDiff,mul_comm]
  have hh : hDiff (Lu x y) (Mu x y) (e*a) (e*b) 1=hDiff (Lu x y) (Mu x y) a b e := by simp [hDiff,mul_comm]
  have hk : kDiffLocal (Lu x y) (Mu x y) (N12 x y) (M12 x y) (e*a) (e*b) 1=kDiffLocal (Lu x y) (Mu x y) (N12 x y) (M12 x y) a b e := by simp [kDiffLocal,mul_comm]
  rw [hg,hh,hk,gDiff_exact,hDiff_exact,kDiffLocal_exact]
  unfold eU remU
  ring

theorem rot_scaledA (a b e : ℝ) : rotA (e*a) (e*b)=e*rotA a b := by unfold rotA; ring
theorem rot_scaledB (a b e : ℝ) : rotB (e*a) (e*b)=e*rotB a b := by unfold rotB; ring

theorem dv_scaled (x y a b e : ℝ) :
    r*dv x y (e*a) (e*b) e = e*(-2*(a+b)+Pv x y+2*e^2*eV x y a b+2*e^4*remV x y a b e) := by
  unfold dv halfDifference
  rw [rot_scaledA,rot_scaledB]
  have hg : gDiff (Pv x y/r) (Qv x y/r) (e*rotA a b) (e*rotB a b) 1=gDiff (Pv x y/r) (Qv x y/r) (rotA a b) (rotB a b) e := by simp [gDiff,mul_comm]
  have hh : hDiff (Lv x y) (Mv x y) (e*rotA a b) (e*rotB a b) 1=hDiff (Lv x y) (Mv x y) (rotA a b) (rotB a b) e := by simp [hDiff,mul_comm]
  have hk : kDiffLocal (Lv x y) (Mv x y) (-N12 x y) (-M12 x y) (e*rotA a b) (e*rotB a b) 1=kDiffLocal (Lv x y) (Mv x y) (-N12 x y) (-M12 x y) (rotA a b) (rotB a b) e := by simp [kDiffLocal,mul_comm]
  rw [hg,hh,hk,gDiff_exact,hDiff_exact,kDiffLocal_exact]
  unfold eV remV
  have h1 := g2_rot x y a b
  have h2 := h1_rot x y a b
  have h3 : r*rotA a b=a+b := by unfold rotA; field_simp [r_ne]
  have h4 : r*(Pv x y/r)=Pv x y := by field_simp [r_ne]
  linear_combination (e^3/2)*h1+e^3*h2-2*e*h3+e*h4

def linearDiff (x y a b : ℝ) := g1 x y a b-g1 (Pv x y) (Qv x y) (a+b) (b-a)/2
def fourth (x y a b : ℝ) :=
    linearDiff x y (eU x y a b) (eV x y a b-eU x y a b) +
      g3 x y a b-g3 (Pv x y) (Qv x y) (a+b) (b-a)/4 +
      h2 (Lu x y) (Mu x y) a b/2-h2 (Lv x y) (Mv x y) (a+b) (b-a)/4 + kDiff x y
def sixthRem (x y a b e : ℝ) :=
    linearDiff x y (remU x y a b e) (remV x y a b e-remU x y a b e) +
      hAvgRem (Lu x y) (Mu x y) a b e-hAvgRem (Lv x y) (Mv x y) (rotA a b) (rotB a b) e +
      kAvgRem (Lu x y) (Mu x y) (N12 x y) (M12 x y) a b e -
      kAvgRem (Lv x y) (Mv x y) (-N12 x y) (-M12 x y) (rotA a b) (rotB a b) e

theorem center_scaled (x y a b e : ℝ) (he : e≠0)
    (hu : du x y (e*a) (e*b) e=0) (hv : dv x y (e*a) (e*b) e=0) :
    a=Au x+e^2*eU x y a b+e^4*remU x y a b e ∧
    b=Bu x y+e^2*(eV x y a b-eU x y a b)+e^4*(remV x y a b e-remU x y a b e) := by
  have H := du_scaled x y a b e
  rw [hu] at H
  have H' := dv_scaled x y a b e
  rw [hv,mul_zero] at H'
  have ha := (mul_eq_zero.mp H.symm).resolve_left he
  have hb := (mul_eq_zero.mp H'.symm).resolve_left he
  unfold Au Bu Pv at *
  constructor <;> linarith

theorem linear_cancel (x y a b e : ℝ) (ha : a=Au x+e^2*eU x y a b+e^4*remU x y a b e)
    (hb : b=Bu x y+e^2*(eV x y a b-eU x y a b)+e^4*(remV x y a b e-remU x y a b e)) :
    linearDiff x y a b+(3/2)*(Lu x y-Lv x y) =
      e^2*linearDiff x y (eU x y a b) (eV x y a b-eU x y a b) +
      e^4*linearDiff x y (remU x y a b e) (remV x y a b e-remU x y a b e) := by
  have h0 : linearDiff x y (Au x) (Bu x y)+(3/2)*(Lu x y-Lv x y)=0 := by
    have H := B2_zero x y
    unfold B2 B2before at H
    unfold linearDiff
    rw [show Au x+Bu x y=Av x y by unfold Au Bu Av; ring,show Bu x y-Au x=Bv x y by unfold Au Bu Bv; ring]
    exact H
  unfold linearDiff g1 at *
  linear_combination (3*x-3*(Pv x y)/2-3*(Qv x y)/2)*ha+
    (-3*y-3*(Pv x y)/2+3*(Qv x y)/2)*hb+h0

theorem balance_scaled (x y a b e : ℝ) (he : e≠0)
    (hu : du x y (e*a) (e*b) e=0) (hv : dv x y (e*a) (e*b) e=0) :
    balance x y (e*a) (e*b) e=e^4*(fourth x y a b+e^2*sixthRem x y a b e) := by
  unfold balance avgNonradial
  rw [rot_scaledA,rot_scaledB]
  have hgu : gAvg x y (e*a) (e*b) 1=gAvg x y a b e := by simp [gAvg,mul_comm]
  have hhu : hAvg (Lu x y) (Mu x y) (e*a) (e*b) 1=hAvg (Lu x y) (Mu x y) a b e := by simp [hAvg,mul_comm]
  have hku : kAvg (Lu x y) (Mu x y) (N12 x y) (M12 x y) (e*a) (e*b) 1=kAvg (Lu x y) (Mu x y) (N12 x y) (M12 x y) a b e := by simp [kAvg,mul_comm]
  have hgv : gAvg (Pv x y/r) (Qv x y/r) (e*rotA a b) (e*rotB a b) 1=gAvg (Pv x y/r) (Qv x y/r) (rotA a b) (rotB a b) e := by simp [gAvg,mul_comm]
  have hhv : hAvg (Lv x y) (Mv x y) (e*rotA a b) (e*rotB a b) 1=hAvg (Lv x y) (Mv x y) (rotA a b) (rotB a b) e := by simp [hAvg,mul_comm]
  have hkv : kAvg (Lv x y) (Mv x y) (-N12 x y) (-M12 x y) (e*rotA a b) (e*rotB a b) 1=kAvg (Lv x y) (Mv x y) (-N12 x y) (-M12 x y) (rotA a b) (rotB a b) e := by simp [kAvg,mul_comm]
  rw [hgu,hhu,hku,hgv,hhv,hkv,gAvg_exact,gAvg_exact,hAvg_exact,hAvg_exact,kAvg_exact,kAvg_exact,g1_rot,g3_rot,h2_rot]
  obtain ⟨ha,hb⟩ := center_scaled x y a b e he hu hv
  have H := linear_cancel x y a b e ha hb
  unfold fourth sixthRem kDiff linearDiff at *
  linear_combination e^2*H

theorem fourth_at_center (x y : ℝ) (h : x^2+y^2=1) : fourth x y (Au x) (Bu x y)= -1/2 := by
  have heU : eU x y (Au x) (Bu x y)=U x y := rfl
  have hA : Au x+Bu x y=Av x y := by unfold Au Bu Av; ring
  have hB : Bu x y-Au x=Bv x y := by unfold Au Bu Bv; ring
  have heV : eV x y (Au x) (Bu x y)=V x y := by unfold eV V; rw [hA,hB]
  unfold fourth linearDiff
  rw [heU,heV,hA,hB]
  have H := B4_corrected x y h
  unfold B4 at H
  rw [show U x y+(V x y-U x y)=V x y by ring,show V x y-U x y-U x y=V x y-2*U x y by ring]
  exact H
end
end Fenn

#print axioms Fenn.r
#print axioms Fenn.r_pos
#print axioms Fenn.r_sq
#print axioms Fenn.r_ne
#print axioms Fenn.rotA
#print axioms Fenn.rotB
#print axioms Fenn.g1_rot
#print axioms Fenn.g2_rot
#print axioms Fenn.g3_rot
#print axioms Fenn.h1_rot
#print axioms Fenn.h2_rot
#print axioms Fenn.halfDifference
#print axioms Fenn.avgNonradial
#print axioms Fenn.du
#print axioms Fenn.dv
#print axioms Fenn.balance
#print axioms Fenn.eU
#print axioms Fenn.eV
#print axioms Fenn.remU
#print axioms Fenn.remV
#print axioms Fenn.du_scaled
#print axioms Fenn.rot_scaledA
#print axioms Fenn.rot_scaledB
#print axioms Fenn.dv_scaled
#print axioms Fenn.linearDiff
#print axioms Fenn.fourth
#print axioms Fenn.sixthRem
#print axioms Fenn.center_scaled
#print axioms Fenn.linear_cancel
#print axioms Fenn.balance_scaled
#print axioms Fenn.fourth_at_center
