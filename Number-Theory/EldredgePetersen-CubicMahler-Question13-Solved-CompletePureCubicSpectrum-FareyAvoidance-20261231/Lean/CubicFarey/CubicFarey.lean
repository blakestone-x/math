import Mathlib.Tactic
import Mathlib.Analysis.Complex.Basic
namespace CubicFarey
noncomputable def R (U V x y z : ℝ) := (x+y*U+z*V)/3
noncomputable def W (U V x y z : ℝ) : ℂ :=
 ⟨(x-(y*U+z*V)/2)/3, Real.sqrt 3 * (y*U-z*V)/6⟩
noncomputable def H (U V x y z : ℝ) : ℝ :=
 max 1 |R U V x y z| * max 1 (Complex.normSq (W U V x y z))
theorem wsq (U V x y z : ℝ) :
 Complex.normSq (W U V x y z) =
 ((x-(y*U+z*V)/2)/3)^2 + (y*U-z*V)^2/12 := by
  simp [W, Complex.normSq_apply]
  nlinarith [Real.sq_sqrt (show (0:ℝ) ≤ 3 by norm_num)]
theorem hneg (U V x y z : ℝ) : H U V (-x) (-y) (-z) = H U V x y z := by
  unfold H
  rw [wsq, wsq]
  have h : R U V (-x) (-y) (-z) = -R U V x y z := by unfold R; ring
  rw [h, abs_neg]
  congr 1
  ring_nf
theorem hbounds (U V x y z : ℝ) :
 (y*U-z*V)^2/12 ≤ H U V x y z ∧ |R U V x y z| ≤ H U V x y z ∧
 ((x-(y*U+z*V)/2)/3)^2 ≤ H U V x y z := by
  unfold H
  rw [wsq]
  have h1 : 0 ≤ max 1 |R U V x y z| := le_trans (by norm_num) (le_max_left ..)
  have h2 : 0 ≤ max 1 (((x-(y*U+z*V)/2)/3)^2+(y*U-z*V)^2/12) := le_trans (by norm_num) (le_max_left ..)
  have h3 := mul_le_mul_of_nonneg_right (le_max_left (1:ℝ) |R U V x y z|) h2
  have h4 := mul_le_mul_of_nonneg_left (le_max_left (1:ℝ) (((x-(y*U+z*V)/2)/3)^2+(y*U-z*V)^2/12)) h1
  constructor
  · linarith [le_max_right (1:ℝ) (((x-(y*U+z*V)/2)/3)^2+(y*U-z*V)^2/12), sq_nonneg ((x-(y*U+z*V)/2)/3)]
  constructor
  · linarith [le_max_right (1:ℝ) |R U V x y z|]
  · linarith [le_max_right (1:ℝ) (((x-(y*U+z*V)/2)/3)^2+(y*U-z*V)^2/12), sq_nonneg (y*U-z*V)]
theorem positive_orientation (B U V : ℝ) (y z : ℤ)
    (hB : 0 < B) (hU : B ≤ U) (hV : B ≤ V)
    (hn : y ≠ 0 ∨ z ≠ 0) (h : |(y:ℝ)*U-(z:ℝ)*V| < B) :
    (0 < y ∧ 0 < z) ∨ (y < 0 ∧ z < 0) := by
  by_contra! hf
  have hpU : 0 ≤ U := by linarith
  have hpV : 0 ≤ V := by linarith
  have hh : (1 ≤ y ∧ z ≤ 0) ∨ (y ≤ 0 ∧ 1 ≤ z) ∨
      (y ≤ -1 ∧ 0 ≤ z) ∨ (0 ≤ y ∧ z ≤ -1) := by omega
  obtain ⟨hl,hr⟩ := abs_lt.mp h
  rcases hh with ⟨hy,hz⟩|⟨hy,hz⟩|⟨hy,hz⟩|⟨hy,hz⟩
  · have hy' : (1:ℝ) ≤ y := by exact_mod_cast hy
    have hz' : (z:ℝ) ≤ 0 := by exact_mod_cast hz
    nlinarith [mul_nonneg (sub_nonneg.mpr hy') hpU, mul_nonpos_of_nonpos_of_nonneg hz' hpV]
  · have hy' : (y:ℝ) ≤ 0 := by exact_mod_cast hy
    have hz' : (1:ℝ) ≤ z := by exact_mod_cast hz
    nlinarith [mul_nonneg (sub_nonneg.mpr hz') hpV, mul_nonpos_of_nonpos_of_nonneg hy' hpU]
  · have hy' : (y:ℝ) ≤ -1 := by exact_mod_cast hy
    have hz' : (0:ℝ) ≤ z := by exact_mod_cast hz
    nlinarith [mul_nonpos_of_nonpos_of_nonneg (show (y:ℝ)+1 ≤ 0 by linarith) hpU, mul_nonneg hz' hpV]
  · have hy' : (0:ℝ) ≤ y := by exact_mod_cast hy
    have hz' : (z:ℝ) ≤ -1 := by exact_mod_cast hz
    nlinarith [mul_nonpos_of_nonpos_of_nonneg (show (z:ℝ)+1 ≤ 0 by linarith) hpV, mul_nonneg hy' hpU]
set_option maxHeartbeats 700000 in
theorem positive_bad (B J U V Q x : ℝ) (y z : ℤ)
    (hB : 1 ≤ B) (hJ : 1 ≤ J) (hJB : J^2 ≤ B)
    (hU : B ≤ U) (hV : B ≤ V) (hQ : 0 < Q-1)
    (hQb : Q-1 ≤ J/B) (hVQ : V=U*Q) (hgap : J/7 ≤ V-U)
    (hy : 0 < y) (hz : 0 < z)
    (hH : H U V x y z < B*J^2/100000) :
    B/(2*J) ≤ (z:ℝ) ∧ (z:ℝ) ≤ J^2 ∧
    1 ≤ y-z ∧ ((y-z:ℤ):ℝ) ≤ 2*z*J/B ∧
    |Q-(1+(y-z:ℤ)/(z:ℝ))| ≤ J/(B*(z:ℝ)*Real.sqrt z) := by
  have Bpos : 0 < B := by linarith
  have Jpos : 0 < J := by linarith
  have Upos : 0 < U := by linarith
  have Vpos : 0 < V := by linarith
  have y1 : (1:ℝ) ≤ y := by exact_mod_cast (show 1 ≤ y by omega)
  have z1 : (1:ℝ) ≤ z := by exact_mod_cast (show 1 ≤ z by omega)
  have zpos : 0 < (z:ℝ) := by linarith
  let s : ℝ := y*U+z*V
  let w : ℝ := (x-s/2)/3
  let d : ℝ := y*U-z*V
  let hh := H U V x y z
  have hs : 2*B ≤ s := by dsimp [s]; nlinarith [mul_nonneg (sub_nonneg.mpr y1) Upos.le, mul_nonneg (sub_nonneg.mpr z1) Vpos.le]
  have hsz : B*z ≤ s := by dsimp [s]; nlinarith [mul_nonneg (show (0:ℝ) ≤ y by linarith) Upos.le, mul_nonneg (sub_nonneg.mpr hV) zpos.le]
  have spos : 0 < s := by linarith
  have hrel : R U V x y z - w = s/2 := by dsimp [R,w,s]; ring
  obtain ⟨hd,hr,hw⟩ := hbounds U V x y z
  change d^2/12 ≤ hh at hd
  change |R U V x y z| ≤ hh at hr
  change w^2 ≤ hh at hw
  change hh < B*J^2/100000 at hH
  have hsmall : hh < B^2/100000 := by nlinarith only [mul_le_mul_of_nonneg_left hJB Bpos.le,hH]
  have hwsmall : |w| < s/4 := by
    by_contra! h
    have hh' : s^2/16 ≤ hh := by
      nlinarith only [hw, sq_abs w, mul_nonneg (sub_nonneg.mpr h) (show 0 ≤ |w|+s/4 by positivity)]
    nlinarith only [mul_nonneg (sub_nonneg.mpr hs) (show 0 ≤ s+2*B by positivity),hh',hsmall,sq_nonneg B]
  have hrbig : s/4 ≤ |R U V x y z| := by
    have h1 := le_abs_self (R U V x y z)
    have h2 := neg_abs_le w
    linarith
  have hzbound : (z:ℝ) ≤ J^2 := by
    by_contra! h
    nlinarith only [mul_lt_mul_of_pos_left h Bpos,hsz,hrbig,hr,hH,mul_pos Bpos (show 0 < J^2 by positivity)]
  have hprod : s*d^2/48 ≤ hh := by
    unfold hh H
    rw [wsq]
    have hA : s/4 ≤ max 1 |R U V x y z| := hrbig.trans (le_max_right ..)
    have hD : d^2/12 ≤ max 1 (w^2+d^2/12) := (by nlinarith only [sq_nonneg w] : d^2/12 ≤ w^2+d^2/12).trans (le_max_right ..)
    have hmul := mul_le_mul hA hD (by positivity) (by positivity)
    change s/4*(d^2/12) ≤ max 1 |R U V x y z| * max 1 (w^2+d^2/12) at hmul
    change s*d^2/48 ≤ max 1 |R U V x y z| * max 1 (w^2+d^2/12)
    linarith
  let e : ℝ := y-z*Q
  have hde : d=U*e := by dsimp [d,e]; rw [hVQ]; ring
  have hsqrt : (Real.sqrt z)^2 = (z:ℝ) := Real.sq_sqrt zpos.le
  have sqrtpos : 0 < Real.sqrt (z:ℝ) := Real.sqrt_pos.2 zpos
  have he : |e| ≤ J/(B*Real.sqrt z) := by
    have hdz : B*z*d^2/48 ≤ hh := by
      have hm := mul_le_mul_of_nonneg_right hsz (sq_nonneg d)
      linarith
    have hBd : B^2*e^2 ≤ d^2 := by
      rw [hde]
      have hm := mul_nonneg (sub_nonneg.mpr hU) (show 0 ≤ U+B by linarith)
      have hm' : 0 ≤ U^2-B^2 := by nlinarith only [hm]
      nlinarith only [mul_nonneg hm' (sq_nonneg e)]
    have hze : B*z*(B^2*e^2) ≤ B*z*d^2 := mul_le_mul_of_nonneg_left hBd (by positivity)
    have he2 : (B*Real.sqrt z*|e|)^2 ≤ J^2 := by
      have ht : B^3*(z:ℝ)*e^2 ≤ B*J^2 := by nlinarith only [hze, hdz, hH, mul_pos Bpos (show 0 < J^2 by positivity)]
      have ht' : B^2*(z:ℝ)*e^2 ≤ J^2 := by
        by_contra! hf
        have hm := mul_lt_mul_of_pos_left hf Bpos
        nlinarith only [hm,ht]
      calc
        _ = B^2*(Real.sqrt z)^2*|e|^2 := by ring
        _ = B^2*z*e^2 := by rw [hsqrt,sq_abs]
        _ ≤ _ := ht'
    have hlin : B*Real.sqrt z*|e| ≤ J := by
      by_contra! hf
      nlinarith only [he2, mul_pos (sub_pos.mpr hf) (show 0 < B*Real.sqrt z*|e|+J by positivity)]
    apply (le_div_iff₀ (mul_pos Bpos sqrtpos)).2
    linarith
  have he1 : |e| < 1/2 := by
    have hdsmall : |d| < B/2 := by
      by_contra! hf
      nlinarith only [hd,hsmall,sq_abs d,mul_nonneg (sub_nonneg.mpr hf) (show 0 ≤ |d|+B/2 by positivity), sq_nonneg B]
    rw [hde,abs_mul,abs_of_pos Upos] at hdsmall
    by_contra! hf
    nlinarith only [mul_le_mul_of_nonneg_left hf Upos.le,hdsmall,hU]
  have hneq : y ≠ z := by
    intro heq
    have hd' : |d| = (z:ℝ)*(V-U) := by
      dsimp [d]; rw [heq]; rw [← mul_sub, abs_mul, abs_of_pos zpos, abs_of_nonpos (by linarith : U-V ≤ 0)]; ring
    have hd'ge : J/7 ≤ |d| := by
      rw [hd']
      nlinarith only [mul_nonneg (sub_nonneg.mpr z1) (show 0 ≤ V-U by linarith),hgap]
    have hd2 : (J/7)^2 ≤ d^2 := by nlinarith only [sq_abs d,mul_nonneg (sub_nonneg.mpr hd'ge) (show 0 ≤ |d|+J/7 by positivity)]
    have h1 := mul_le_mul_of_nonneg_right hs (sq_nonneg d)
    have h2 := mul_le_mul_of_nonneg_left hd2 (show 0 ≤ 2*B by positivity)
    nlinarith only [h1,h2,hprod,hH,mul_pos Bpos (show 0 < J^2 by positivity)]
  have hmpos : 1 ≤ y-z := by
    by_contra! hf
    have hm : (y:ℝ)-(z:ℝ) ≤ -1 := by exact_mod_cast (show y-z ≤ -1 by omega)
    have hi := abs_lt.mp he1
    dsimp [e] at hi
    nlinarith only [mul_pos zpos hQ,hi.1,hm]
  have hm1 : (1:ℝ) ≤ (y:ℝ)-z := by exact_mod_cast hmpos
  have hs1 : 1 ≤ Real.sqrt (z:ℝ) := by
    by_contra! hf
    nlinarith only [hsqrt,z1,sqrtpos,mul_pos (sub_pos.mpr hf) (show 0 < 1+Real.sqrt z by positivity)]
  have herr : |e| ≤ J/B := by
    apply he.trans
    apply div_le_div_of_nonneg_left Jpos.le Bpos
    nlinarith only [mul_nonneg Bpos.le (sub_nonneg.mpr hs1)]
  have hlow : B/(2*J) ≤ (z:ℝ) := by
    apply (div_le_iff₀ (by positivity : 0 < 2*J)).2
    have hQmul := mul_le_mul_of_nonneg_left hQb zpos.le
    have hE := (abs_le.mp herr).2
    have hE' : 1 ≤ (z:ℝ)*(J/B)+J/B := by dsimp [e] at hE; linarith
    have hh' := mul_le_mul_of_nonneg_right hE' Bpos.le
    field_simp [ne_of_gt Bpos] at hh'
    nlinarith only [mul_nonneg Jpos.le (sub_nonneg.mpr z1),hh']
  have hhigh : (y:ℝ)-z ≤ 2*z*J/B := by
    apply (le_div_iff₀ Bpos).2
    have hQmul := mul_le_mul_of_nonneg_left hQb zpos.le
    have hE := (abs_le.mp herr).2
    have hE' : (y:ℝ)-z ≤ (z:ℝ)*(J/B)+J/B := by dsimp [e] at hE; linarith
    have hh' := mul_le_mul_of_nonneg_right hE' Bpos.le
    field_simp [ne_of_gt Bpos] at hh'
    nlinarith [mul_nonneg Jpos.le (sub_nonneg.mpr z1)]
  refine ⟨hlow,hzbound,hmpos,?_,?_⟩
  · push_cast; exact hhigh
  · push_cast
    have hident : Q-(1+((y:ℝ)-z)/(z:ℝ)) = -e/z := by
      dsimp [e]; field_simp [ne_of_gt zpos]; ring
    rw [hident,abs_div,abs_neg,abs_of_pos zpos]
    apply (div_le_iff₀ zpos).2
    convert he using 1
    field_simp [ne_of_gt Bpos,ne_of_gt zpos,ne_of_gt sqrtpos]
theorem rectangle_parameters (B J b h Q : ℝ)
    (hB : 1 ≤ B) (hJ : 1 ≤ J) (hJB : J^2 ≤ B)
    (hb : B ≤ b) (hb2 : b ≤ 2*B) (hh : J ≤ h) (hh2 : h ≤ 2*J)
    (hQ : 0 ≤ Q) (hCube : b*(Q^3-1)=h) :
    1 < Q ∧ Q ≤ 2 ∧ B ≤ b*Q ∧ B ≤ b*Q^2 ∧ b*Q ≤ 8*B ∧ b*Q^2 ≤ 8*B ∧
    Q-1 ≤ J/B ∧ J/7 ≤ b*Q^2-b*Q ∧ b*Q^2-b*Q ≤ h := by
  have Bpos : 0 < B := by linarith
  have bpos : 0 < b := by linarith
  have Jpos : 0 < J := by linarith
  have Q1 : 1 < Q := by
    by_contra! hn
    have hm := mul_nonneg (sub_nonneg.mpr hn) (show 0 ≤ Q^2+Q+1 by positivity)
    have hm' : Q^3-1 ≤ 0 := by nlinarith only [hm]
    nlinarith only [mul_nonpos_of_nonneg_of_nonpos bpos.le hm',hCube,hh,Jpos]
  have JB : J ≤ B := by nlinarith
  have Q2 : Q ≤ 2 := by
    by_contra! hn
    have hm := mul_pos (sub_pos.mpr hn) (show 0 < Q^2+2*Q+4 by positivity)
    have hm' : 7 < Q^3-1 := by nlinarith only [hm]
    nlinarith only [mul_lt_mul_of_pos_left hm' bpos,hCube,hh2,JB,hb,Bpos]
  have hD : b*(Q-1)*(Q^2+Q+1)=h := by nlinarith only [hCube]
  have hD1 : 3 ≤ Q^2+Q+1 := by nlinarith only [Q1, sq_nonneg (Q-1)]
  have hD2 : Q^2+Q+1 ≤ 7 := by nlinarith only [Q2,mul_nonneg (sub_nonneg.mpr Q2) (show 0 ≤ Q+2 by positivity)]
  have Qsq1 : 1 ≤ Q^2 := by nlinarith only [Q1,sq_nonneg (Q-1)]
  have Qsq2 : Q^2 ≤ 4 := by nlinarith only [mul_nonneg (sub_nonneg.mpr Q2) (show 0 ≤ Q+2 by positivity)]
  have hbq : B ≤ b*Q := by nlinarith only [mul_le_mul_of_nonneg_left Q1.le bpos.le,hb]
  have hbq2 : B ≤ b*Q^2 := by nlinarith only [mul_le_mul_of_nonneg_left Qsq1 bpos.le,hb]
  have hq : Q-1 ≤ J/B := by
    apply (le_div_iff₀ Bpos).2
    have hm := mul_le_mul_of_nonneg_left hD1 (show 0 ≤ b*(Q-1) by exact mul_nonneg bpos.le (by linarith))
    have hm' := mul_le_mul_of_nonneg_right hb (show 0 ≤ Q-1 by linarith)
    nlinarith only [hm,hm',hD,hh2,Jpos]
  have hlow : J/7 ≤ b*Q^2-b*Q := by
    have hm := mul_le_mul_of_nonneg_left hD2 (show 0 ≤ b*(Q-1) by exact mul_nonneg bpos.le (by linarith))
    have hm' := mul_nonneg (show 0 ≤ b*(Q-1) by exact mul_nonneg bpos.le (by linarith)) (show 0 ≤ Q-1 by linarith)
    nlinarith only [hm,hm',hD,hh]
  have hhigh : b*Q^2-b*Q ≤ h := by
    have hm := mul_nonneg (show 0 ≤ b*(Q-1) by exact mul_nonneg bpos.le (by linarith)) (show 0 ≤ Q^2+1 by positivity)
    nlinarith only [hm,hD]
  refine ⟨Q1,Q2,hbq,hbq2,?_,?_,hq,hlow,hhigh⟩
  · nlinarith only [mul_le_mul_of_nonneg_left Q2 bpos.le,hb2,Bpos]
  · nlinarith only [mul_le_mul_of_nonneg_left Qsq2 bpos.le,hb2]
theorem upper_near (B J U V : ℝ) (k : ℤ)
    (hB : 1 ≤ B) (hJ : 1 ≤ J) (hU : B ≤ U) (hV : B ≤ V)
    (hU2 : U ≤ 8*B) (hV2 : V ≤ 8*B) (hgap : 0 ≤ V-U)
    (hgap2 : V-U ≤ 2*J) (hk : |(k:ℝ)-(U+V)/2| ≤ 1/2) :
    H U V (3*k) 3 3 ≤ 100*B*J^2 := by
  have hk' := abs_le.mp hk
  have hr : |R U V (3*k) 3 3| ≤ 25*B := by
    unfold R
    apply abs_le.mpr
    constructor <;> linarith
  have hw : Complex.normSq (W U V (3*k) 3 3) ≤ 4*J^2 := by
    rw [wsq]
    have h1 : |((3*(k:ℝ)-(3*U+3*V)/2)/3)| ≤ 1/2 := by
      apply abs_le.mpr
      constructor <;> linarith
    have h2 : (((3*(k:ℝ)-(3*U+3*V)/2)/3))^2 ≤ 1/4 := by nlinarith [mul_nonneg (sub_nonneg.mpr ((abs_le.mp h1).1)) (sub_nonneg.mpr ((abs_le.mp h1).2))]
    have h3 : (V-U)^2 ≤ 4*J^2 := by nlinarith only [mul_nonneg (sub_nonneg.mpr hgap2) (show 0 ≤ 2*J+(V-U) by linarith)]
    nlinarith only [h2,h3,sq_nonneg (J-1),hJ]
  unfold H
  have h1 : max 1 |R U V (3*k) 3 3| ≤ 25*B := max_le (by linarith) hr
  have h2 : max 1 (Complex.normSq (W U V (3*k) 3 3)) ≤ 4*J^2 := max_le (by nlinarith) hw
  have hm := mul_le_mul h1 h2 (le_trans (by norm_num) (le_max_left ..)) (show 0 ≤ 25*B by linarith)
  nlinarith only [hm]
theorem low_measure_witness (B J b h Q : ℝ) (x y z : ℤ)
    (hB : 1 ≤ B) (hJ : 1 ≤ J) (hJB : J^2 ≤ B)
    (hb : B ≤ b) (hb2 : b ≤ 2*B) (hh : J ≤ h) (hh2 : h ≤ 2*J)
    (hQ : 0 ≤ Q) (hCube : b*(Q^3-1)=h) (hn : y ≠ 0 ∨ z ≠ 0)
    (hH : H (b*Q) (b*Q^2) x y z < B*J^2/100000) :
    ∃ m n : ℤ, B/(2*J) ≤ (n:ℝ) ∧ (n:ℝ) ≤ J^2 ∧ 1 ≤ m ∧
    (m:ℝ) ≤ 2*n*J/B ∧ |Q-(1+(m:ℝ)/n)| ≤ J/(B*(n:ℝ)*Real.sqrt n) := by
  obtain ⟨Q1,Q2,hU,hV,hU2,hV2,hQb,hgap,hgap2⟩ := rectangle_parameters B J b h Q hB hJ hJB hb hb2 hh hh2 hQ hCube
  let U := b*Q
  let V := b*Q^2
  have hVQ : V=U*Q := by dsimp [U,V]; ring
  have Bpos : 0 < B := by linarith
  have hsmall : H U V x y z < B^2/100000 := by
    change H U V x y z < B*J^2/100000 at hH
    nlinarith only [hH,mul_le_mul_of_nonneg_left hJB Bpos.le]
  have hdiff : |(y:ℝ)*U-z*V| < B := by
    by_contra! hf
    have hd := (hbounds U V x y z).1
    nlinarith only [hd,hsmall,sq_abs ((y:ℝ)*U-z*V),
      mul_nonneg (sub_nonneg.mpr hf) (show 0 ≤ |(y:ℝ)*U-z*V|+B by positivity),sq_nonneg B]
  rcases positive_orientation B U V y z Bpos hU hV hn hdiff with ⟨hy,hz⟩|⟨hy,hz⟩
  · obtain ⟨h1,h2,h3,h4,h5⟩ := positive_bad B J U V Q x y z hB hJ hJB hU hV (by linarith) hQb hVQ hgap hy hz hH
    exact ⟨y-z,z,h1,h2,h3,h4,h5⟩
  · have hH' : H U V (-x:ℤ) (-y:ℤ) (-z:ℤ) < B*J^2/100000 := by
      push_cast
      rw [hneg]
      exact hH
    obtain ⟨h1,h2,h3,h4,h5⟩ := positive_bad B J U V Q (-x:ℤ) (-y) (-z) hB hJ hJB hU hV (by linarith) hQb hVQ hgap (by omega) (by omega) hH'
    exact ⟨-y-(-z),-z,h1,h2,h3,h4,h5⟩
theorem exists_upper (B J b h Q : ℝ)
    (hB : 1 ≤ B) (hJ : 1 ≤ J) (hJB : J^2 ≤ B)
    (hb : B ≤ b) (hb2 : b ≤ 2*B) (hh : J ≤ h) (hh2 : h ≤ 2*J)
    (hQ : 0 ≤ Q) (hCube : b*(Q^3-1)=h) :
    ∃ k : ℤ, H (b*Q) (b*Q^2) (3*k) 3 3 ≤ 100*B*J^2 := by
  obtain ⟨Q1,Q2,hU,hV,hU2,hV2,hQb,hgap,hgap2⟩ := rectangle_parameters B J b h Q hB hJ hJB hb hb2 hh hh2 hQ hCube
  let t := (b*Q+b*Q^2)/2
  let k := ⌊t+1/2⌋
  have hk1 := Int.floor_le (t+1/2)
  have hk2 := Int.lt_floor_add_one (t+1/2)
  have hk : |(k:ℝ)-t| ≤ 1/2 := by apply abs_le.mpr; constructor <;> dsimp [k] <;> linarith
  exact ⟨k,upper_near B J (b*Q) (b*Q^2) k hB hJ hU hV hU2 hV2 (by linarith) (hgap2.trans hh2) hk⟩
theorem cube_difference (u v : ℝ) (hu : 1 ≤ u) (hv : 1 ≤ v) (hu' : u ≤ 3) (hv' : v ≤ 3) :
    |u^3-v^3| ≤ 27*|u-v| := by
  have he : u^3-v^3=(u-v)*(u^2+u*v+v^2) := by ring
  rw [he,abs_mul,abs_of_nonneg (by positivity : 0 ≤ u^2+u*v+v^2)]
  have h1 : u^2 ≤ 9 := by nlinarith only [mul_nonneg (sub_nonneg.mpr hu') (show 0 ≤ u+3 by linarith)]
  have h2 : v^2 ≤ 9 := by nlinarith only [mul_nonneg (sub_nonneg.mpr hv') (show 0 ≤ v+3 by linarith)]
  have h3 : u*v ≤ 9 := by nlinarith only [mul_le_mul hu' hv' (show 0 ≤ v by linarith) (by norm_num : (0:ℝ) ≤ 3)]
  have hm := mul_le_mul_of_nonneg_left (show u^2+u*v+v^2 ≤ 27 by linarith) (abs_nonneg (u-v))
  linarith
theorem avoided_lower (B J b h Q : ℝ)
    (hB : 1 ≤ B) (hJ : 1 ≤ J) (hJB : J^2 ≤ B)
    (hb : B ≤ b) (hb2 : b ≤ 2*B) (hh : J ≤ h) (hh2 : h ≤ 2*J)
    (hQ : 0 ≤ Q) (hCube : b*(Q^3-1)=h)
    (ha : ∀ m n : ℤ, B/(2*J) ≤ (n:ℝ) → (n:ℝ) ≤ J^2 → 1 ≤ m →
       (m:ℝ) ≤ 2*n*J/B → J/(B*(n:ℝ)*Real.sqrt n) < |Q-(1+(m:ℝ)/n)|) :
    ∀ x y z : ℤ, (y ≠ 0 ∨ z ≠ 0) → B*J^2/100000 ≤ H (b*Q) (b*Q^2) x y z := by
  intro x y z hn
  by_contra! hf
  obtain ⟨m,n,h1,h2,h3,h4,h5⟩ := low_measure_witness B J b h Q x y z hB hJ hJB hb hb2 hh hh2 hQ hCube hn hf
  exact (not_lt_of_ge h5) (ha m n h1 h2 h3 h4)
theorem endpoint_lower (B J b h Q : ℝ)
    (hB : 1 ≤ B) (hJ : 1 ≤ J) (hJB : J^2 ≤ B)
    (hb : B ≤ b) (hb2 : b ≤ 2*B) (hh : J ≤ h) (hh2 : h ≤ 2*J)
    (hQ : 0 ≤ Q) (hCube : b*(Q^3-1)=h) (hlarge : J^2 < B/(2*J)) :
    ∀ x y z : ℤ, (y ≠ 0 ∨ z ≠ 0) → B*J^2/100000 ≤ H (b*Q) (b*Q^2) x y z := by
  apply avoided_lower B J b h Q hB hJ hJB hb hb2 hh hh2 hQ hCube
  intro m n h1 h2 _ _
  exfalso
  linarith
theorem literal_height (U V x y z : ℝ) :
    H U V x y z = max 1 |R U V x y z| * (max 1 ‖W U V x y z‖)^2 := by
  rw [H,Complex.normSq_eq_norm_sq]
  by_cases h : ‖W U V x y z‖ ≤ 1
  · rw [max_eq_left h,max_eq_left (show ‖W U V x y z‖^2 ≤ 1 by nlinarith [norm_nonneg (W U V x y z),mul_nonneg (sub_nonneg.mpr h) (show 0 ≤ 1+‖W U V x y z‖ by positivity)])]
    ring
  · have h' : 1 ≤ ‖W U V x y z‖ := le_of_lt (lt_of_not_ge h)
    rw [max_eq_right h',max_eq_right (show 1 ≤ ‖W U V x y z‖^2 by nlinarith [sq_nonneg (‖W U V x y z‖-1)])]
theorem rational_bad (B J b h Q : ℝ) (x y z : ℤ)
    (hB : 1 ≤ B) (hJ : 1 ≤ J) (hJB : J^2 ≤ B)
    (hb : B ≤ b) (hb2 : b ≤ 2*B) (hh : J ≤ h) (hh2 : h ≤ 2*J)
    (hQ : 0 ≤ Q) (hCube : b*(Q^3-1)=h) (hn : y ≠ 0 ∨ z ≠ 0)
    (hH : H (b*Q) (b*Q^2) x y z < B*J^2/100000) :
    ∃ m n : ℤ, B/(2*J) ≤ (n:ℝ) ∧ (n:ℝ) ≤ J^2 ∧ 1 ≤ m ∧
    (m:ℝ) ≤ 2*n*J/B ∧ |h/b-((1+(m:ℝ)/n)^3-1)| ≤ 27*J/(B*(n:ℝ)*Real.sqrt n) := by
  obtain ⟨m,n,h1,h2,h3,h4,h5⟩ := low_measure_witness B J b h Q x y z hB hJ hJB hb hb2 hh hh2 hQ hCube hn hH
  obtain ⟨Q1,Q2,_,_,_,_,_,_,_⟩ := rectangle_parameters B J b h Q hB hJ hJB hb hb2 hh hh2 hQ hCube
  have Bpos : 0 < B := by linarith
  have Jpos : 0 < J := by linarith
  have bpos : 0 < b := by linarith
  have npos : 0 < (n:ℝ) := (div_pos Bpos (by positivity)).trans_le h1
  have mpos : 0 ≤ (m:ℝ) := by exact_mod_cast (show 0 ≤ m by omega)
  have JB : J ≤ B := by nlinarith
  have hmn : (m:ℝ)/n ≤ 2 := by
    apply (div_le_iff₀ npos).2
    have hh' := (le_div_iff₀ Bpos).1 h4
    by_contra! hf
    have hm := mul_lt_mul_of_pos_right hf Bpos
    nlinarith only [hm,hh',mul_le_mul_of_nonneg_left JB (show 0 ≤ 2*(n:ℝ) by positivity)]
  have hmn1 : 1 ≤ 1+(m:ℝ)/n := by linarith [div_nonneg mpos npos.le]
  have hc := cube_difference Q (1+(m:ℝ)/n) Q1.le hmn1 (by linarith) (by linarith)
  have he : h/b = Q^3-1 := (div_eq_iff (ne_of_gt bpos)).2 (by nlinarith only [hCube])
  refine ⟨m,n,h1,h2,h3,h4,?_⟩
  rw [he]
  have hh' : Q^3-1-((1+(m:ℝ)/n)^3-1) = Q^3-(1+(m:ℝ)/n)^3 := by ring
  rw [hh']
  calc
    _ ≤ 27*|Q-(1+(m:ℝ)/n)| := hc
    _ ≤ 27*(J/(B*(n:ℝ)*Real.sqrt n)) := mul_le_mul_of_nonneg_left h5 (by norm_num)
    _ = _ := by ring
end CubicFarey

#print axioms CubicFarey.wsq
#print axioms CubicFarey.hneg
#print axioms CubicFarey.hbounds
#print axioms CubicFarey.positive_orientation
#print axioms CubicFarey.positive_bad
#print axioms CubicFarey.rectangle_parameters
#print axioms CubicFarey.upper_near
#print axioms CubicFarey.low_measure_witness
#print axioms CubicFarey.exists_upper
#print axioms CubicFarey.cube_difference
#print axioms CubicFarey.avoided_lower
#print axioms CubicFarey.endpoint_lower
#print axioms CubicFarey.literal_height
#print axioms CubicFarey.rational_bad
