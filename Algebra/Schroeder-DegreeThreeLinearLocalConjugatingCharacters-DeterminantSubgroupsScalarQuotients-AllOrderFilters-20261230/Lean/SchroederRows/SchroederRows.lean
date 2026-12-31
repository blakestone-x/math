import Mathlib.Tactic
namespace SchroederRows
/- All row formulas are literal degree-three character sums, after orbit summation.
   The torus sums are modeled as nonnegative reals with the bounds established in prose. -/
noncomputable def linI (X P T T0 U R R0 u v : ℝ) :=
  (v-1)*X+u*P+T/6+T0/3+U/2+R/3+2*R0/3
noncomputable def linII (q X P T T0 R R0 u : ℝ) :=
  (q^2+u*(q-1))*X+(q+u)*P+T/3+2*T0/3-R/3-2*R0/3
noncomputable def linIII (q X P T T0 U R R0 : ℝ) :=
  (q^3-q-1)*X+q*P+T/6+T0/3-U/2+R/3+2*R0/3
noncomputable def linIV (q X P1 P2 T T0 U u v : ℝ) :=
  (q^2+q+1+u*(q+1)+v-q-2-2*u)*X+u*P1+(q+u)*P2+T/2+T0+U/2
noncomputable def linV (q X P1 P2 T T0 U u : ℝ) :=
  (q*(q^2+q+1)+u*q-2*q-1-u)*X+q*P1+(q+u)*P2+T/2+T0-U/2
noncomputable def linVI (q X Psum T T0 u v : ℝ) :=
  ((q+1)*(q^2+q+1)+u*(2*q+1)+v-3*(q+1+u))*X+(q+u)*Psum+T+2*T0
noncomputable def linVII (q X P U u v : ℝ) :=
  (q^3-q-v)*X+(q-u)*P-U
noncomputable def linVIII (q X R R0 u v : ℝ) :=
  ((q-1)*(q^2-1)-u*(q-1)+v-3)*X+R+2*R0
theorem det_row (X P T T0 U R R0 u v : ℝ)
    (hX : 0≤X) (hP : 0≤P) (hT : 0≤T) (hT0 : 0≤T0)
    (hU : 0≤U) (hR : 0≤R) (hR0 : 0≤R0)
    (hu : 0≤u) (hv : v=0 ∨ 1≤v) (hfixed : X≤T0/3+2*R0/3) :
    0≤linI X P T T0 U R R0 u v := by
  unfold linI
  rcases hv with h|h
  · rw [h]
    nlinarith [mul_nonneg hu hP]
  · have := mul_nonneg (sub_nonneg.mpr h) hX
    nlinarith [mul_nonneg hu hP]
theorem det_fixed (X T0 R0 : ℝ) (hR : 0≤R0)
    (h : (T0=X ∧ R0=X) ∨ T0=3*X) :
    X≤T0/3+2*R0/3 := by
  rcases h with ⟨h1,h2⟩|h <;> linarith
theorem linII_large (q X P T T0 R R0 u : ℝ)
    (hq : 3≤q) (hX : 0≤X) (hP : 0≤P) (hT : 0≤T) (hT0 : 0≤T0)
    (hu : 0≤u) (hR : R+2*R0≤(q^2+q+7)*X) :
    0≤linII q X P T T0 R R0 u := by
  unfold linII
  have h : 0≤3*q^2-(q^2+q+7) := by nlinarith [sq_nonneg (q-3)]
  nlinarith [mul_nonneg h hX, mul_nonneg (mul_nonneg hu (by linarith : 0≤q-1)) hX,
    mul_nonneg (by linarith : 0≤q+u) hP]
theorem linII_small (X P T T0 R R0 u : ℝ)
    (hX : 0≤X) (hP : 0≤P) (hT : 0≤T) (hu : 0≤u)
    (hfixed : T0=R0) (hR : R≤7*X) :
    0≤linII 2 X P T T0 R R0 u := by
  unfold linII
  nlinarith [mul_nonneg hu hX,mul_nonneg hu hP]
theorem linIII_nonneg (q X P T T0 U R R0 : ℝ)
    (hq : 2≤q) (hX : 0≤X) (hP : 0≤P) (hT : 0≤T) (hT0 : 0≤T0)
    (hR : 0≤R) (hR0 : 0≤R0) (hU : U≤(q+1)*P) :
    0≤linIII q X P T T0 U R R0 := by
  unfold linIII
  have h : 0≤q^3-q-1 := by nlinarith [mul_nonneg (by linarith : 0≤q-2) (sq_nonneg q)]
  nlinarith [mul_nonneg h hX,mul_nonneg (by linarith : 0≤q-1) hP]
theorem linIV_nonneg (q X P1 P2 T T0 U u v : ℝ)
    (hq : 2≤q) (hX : 0≤X) (hP1 : 0≤P1) (hP2 : 0≤P2) (hT : 0≤T)
    (hT0 : 0≤T0) (hU : 0≤U) (hu : 0≤u) (hv : 0≤v) :
    0≤linIV q X P1 P2 T T0 U u v := by
  unfold linIV
  have h : 0≤q^2+q+1+u*(q+1)+v-q-2-2*u := by
    nlinarith [mul_nonneg hu (by linarith : 0≤q-1)]
  positivity
theorem linV_nonneg (q X P1 P2 T T0 U u : ℝ)
    (hq : 2≤q) (hX : 0≤X) (hP1 : 0≤P1) (hP2 : 0≤P2) (hT : 0≤T)
    (hT0 : 0≤T0) (hu : 0≤u) (hU : U≤(q+1)*P1) :
    0≤linV q X P1 P2 T T0 U u := by
  unfold linV
  have h : 0≤q*(q^2+q+1)+u*q-2*q-1-u := by
    nlinarith [mul_nonneg hu (by linarith : 0≤q-1),mul_nonneg (by linarith : 0≤q-2) (sq_nonneg q)]
  nlinarith [mul_nonneg h hX,mul_nonneg (by linarith : 0≤q-1) hP1,
    mul_nonneg (by linarith : 0≤q+u) hP2]
theorem linVI_nonneg (q X Psum T T0 u v : ℝ)
    (hq : 2≤q) (hX : 0≤X) (hP : 0≤Psum) (hT : 0≤T)
    (hT0 : 0≤T0) (hu : 0≤u) (hv : 0≤v) :
    0≤linVI q X Psum T T0 u v := by
  unfold linVI
  have h : 0≤(q+1)*(q^2+q+1)+u*(2*q+1)+v-3*(q+1+u) := by
    nlinarith [mul_nonneg (by linarith : 0≤q+1) (by nlinarith : 0≤q^2+q-2),
      mul_nonneg hu (by linarith : 0≤2*q-2)]
  positivity
theorem linVII_large (q X P U u v : ℝ)
    (hq : 3≤q) (hX : 0≤X) (hP : 0≤P)
    (hu : u≤1) (hv : v≤3) (hU : U≤(q+1)/2*P) :
    0≤linVII q X P U u v := by
  unfold linVII
  have h : 0≤q^3-q-v := by
    nlinarith [mul_nonneg (by linarith : 0≤q-3) (sq_nonneg q)]
  nlinarith [mul_nonneg h hX,mul_nonneg (by linarith : 0≤q-u-(q+1)/2) hP]
theorem linVII_small (X P U u v : ℝ)
    (hX : 0≤X) (hP : 0≤P) (hu : u≤1) (hv : v≤3) (hU : U≤P) :
    0≤linVII 2 X P U u v := by
  unfold linVII
  nlinarith [mul_nonneg (by linarith : 0≤6-v) hX,mul_nonneg (by linarith : 0≤1-u) hP]
theorem linVIII_large (q X R R0 u v : ℝ)
    (hq : 3≤q) (hX : 0≤X) (hR : 0≤R) (hR0 : 0≤R0)
    (hu : u≤1) (hv : 0≤v) :
    0≤linVIII q X R R0 u v := by
  unfold linVIII
  have h : 0≤(q-1)*(q^2-1)-u*(q-1)+v-3 := by
    nlinarith [mul_nonneg (by linarith : 0≤q-1) (by nlinarith : 0≤q^2-2),
      mul_nonneg (by linarith : 0≤1-u) (by linarith : 0≤q-1),
      mul_nonneg (by linarith : 0≤q-3) (sq_nonneg q)]
  positivity
theorem linVIII_small (X R R0 u v : ℝ)
    (hX : 0≤X) (hR : 0≤R) (hu : u≤1) (hv : 0≤v) (hR0 : R0=X) :
    0≤linVIII 2 X R R0 u v := by
  unfold linVIII
  nlinarith [mul_nonneg (by linarith : 0≤2-u+v) hX]
noncomputable def uniII (q X P T T0 R R0 u : ℝ) :=
  (q^2-u*(q+1))*X-(q-u)*P+T/3+2*T0/3-R/3-2*R0/3
noncomputable def uniIII (q X P T T0 U R R0 : ℝ) :=
  (q^3-q+1)*X+q*P-T/6-T0/3+U/2-R/3-2*R0/3
noncomputable def uniIV (q X P1 P2 T T0 U u v : ℝ) :=
  (q^2-1-u*(q+1)+v)*X+u*P1-(q-u)*P2+T/2+T0+U/2
noncomputable def uniV (q X P1 P2 T T0 U u : ℝ) :=
  (q*(q^2-q+1)-2*q+1+u*(q+1))*X+q*P1+(q-u)*P2-T/2-T0+U/2
noncomputable def uniVI (q X Psum T T0 u v : ℝ) :=
  ((q-1)*(q^2-q+1)+u*(2*q-1)-v-3*(q-1-u))*X+(q-u)*Psum-T-2*T0
noncomputable def uniVII (q X P U u v : ℝ) :=
  (q^3-q+v)*X+(q+u)*P+U
noncomputable def uniVIII (q X R R0 u v : ℝ) :=
  ((q+1)*(q^2-1)-u*(q+1)-v+3)*X-R-2*R0
theorem unit_II_factor (q r u : ℝ) :
    q^2-u*(q+1)-(q-u)*r+r^2/3-(q^2-q+1)/3 =
    (q+1-r)*(q-u-(q+1+r)/3) := by ring
theorem unit_II_bound (q r u : ℝ) (hq : 2≤q) (hr : r≤q+1)
    (hu : u=0 ∨ u=1)
    (hcase : q≥5 ∨ q=4 ∧ (r=1 ∨ r=5) ∨ q=3 ∧ (r=1 ∨ r=2 ∨ r=4) ∨ q=2 ∧ r=3) :
    0≤q^2-u*(q+1)-(q-u)*r+r^2/3-(q^2-q+1)/3 := by
  rw [unit_II_factor]
  rcases hu with rfl|rfl
  · exact mul_nonneg (by linarith) (by linarith)
  · rcases hcase with h|⟨rfl,h⟩|⟨rfl,h⟩|⟨rfl,rfl⟩
    · exact mul_nonneg (by linarith) (by linarith)
    · rcases h with rfl|rfl <;> norm_num
    · rcases h with rfl|rfl|rfl <;> norm_num
    · norm_num
theorem unit_II_noP (q X T T0 R R0 u : ℝ)
    (hq : 2≤q) (hX : 0≤X) (hT : 0≤T) (hu1 : u≤1)
    (hR : R≤(q^2-q+1)*X) (hfix : R0≤T0) :
    0≤uniII q X 0 T T0 R R0 u := by
  unfold uniII
  have h : 0≤q^2-u*(q+1)-(q^2-q+1)/3 := by
    nlinarith [mul_nonneg (by linarith : 0≤1-u) (by linarith : 0≤q+1)]
  nlinarith [mul_nonneg h hX]
theorem unit_II_ratio (q X P T T0 R R0 u r : ℝ)
    (hX : 0≤X) (hP : P=r*X) (hT : r^2*X≤T)
    (hR : R≤(q^2-q+1)*X) (hfix : R0≤T0)
    (hb : 0≤q^2-u*(q+1)-(q-u)*r+r^2/3-(q^2-q+1)/3) :
    0≤uniII q X P T T0 R R0 u := by
  unfold uniII
  rw [hP]
  nlinarith [mul_nonneg hb hX]
theorem unit_II_small (X P T T0 R R0 u : ℝ) (hX : 0≤X)
    (hu1 : u≤1) (hP : P=X) (hR : R≤X)
    (hT : X≤T) (hfix : R0≤T0) :
    0≤uniII 2 X P T T0 R R0 u := by
  unfold uniII
  rw [hP]
  nlinarith [mul_nonneg (by linarith : 0≤1-u) hX]
theorem unit_III_nonneg (q X P T T0 U R R0 : ℝ)
    (hq : 2≤q) (hX : 0≤X) (hP : 0≤P) (hU : 0≤U)
    (hT : T≤(q+1)^2*X) (hT0 : T0≤3*X)
    (hR : R≤(q^2-q+1)*X) (hR0 : R0≤3*X) :
    0≤uniIII q X P T T0 U R R0 := by
  unfold uniIII
  have h : 0≤q^3-q-2-(q+1)^2/6-(q^2-q+1)/3 := by
    nlinarith [mul_nonneg (by linarith : 0≤q-2) (sq_nonneg q)]
  nlinarith [mul_nonneg h hX,mul_nonneg (by linarith : 0≤q) hP]
theorem unit_IV_noP2 (q X P1 T T0 U u v : ℝ)
    (hq : 2≤q) (hX : 0≤X) (hP : 0≤P1) (hT : 0≤T) (hT0 : 0≤T0)
    (hU : 0≤U) (hu0 : 0≤u) (hu1 : u≤1) (hv : 0≤v) :
    0≤uniIV q X P1 0 T T0 U u v := by
  unfold uniIV
  have h : 0≤q^2-1-u*(q+1)+v := by
    nlinarith [mul_nonneg (by linarith : 0≤1-u) (by linarith : 0≤q+1)]
  nlinarith [mul_nonneg h hX,mul_nonneg hu0 hP]
theorem unit_IV_full (q X P1 P2 T T0 U u v : ℝ)
    (hq : 2≤q) (hX : 0≤X) (hP : 0≤P1) (hT0 : 0≤T0) (hU : 0≤U)
    (hu : 0≤u) (hv : 0≤v) (hP2 : P2=(q+1)*X) (hT : T=(q+1)^2*X) :
    0≤uniIV q X P1 P2 T T0 U u v := by
  unfold uniIV
  rw [hP2,hT]
  have h : 0≤q^2-1-u*(q+1)+v-(q-u)*(q+1)+(q+1)^2/2 := by nlinarith
  nlinarith [mul_nonneg h hX,mul_nonneg hu hP]
theorem unit_IV_proper (q X P1 P2 T T0 U u v : ℝ)
    (hq : 3≤q) (hX : 0≤X) (hP : 0≤P1) (hT : 0≤T) (hT0 : 0≤T0) (hU : 0≤U)
    (hu0 : 0≤u) (hu1 : u≤1) (hv : 0≤v) (hP2 : P2≤(q+1)/2*X) :
    0≤uniIV q X P1 P2 T T0 U u v := by
  unfold uniIV
  have h : 0≤q^2-1-u*(q+1)+v-(q-u)*(q+1)/2 := by
    nlinarith [mul_nonneg (by linarith : 0≤1-u) (by linarith : 0≤q+1)]
  have hP2' := mul_le_mul_of_nonneg_left hP2 (show 0≤q-u by linarith)
  nlinarith [mul_nonneg h hX,mul_nonneg hu0 hP]
theorem unit_IV_small (X P1 P2 T T0 U u v : ℝ)
    (hX : 0≤X) (hT : 0≤T) (hT0 : 0≤T0) (hU : 0≤U)
    (hu1 : u≤1) (hv : 0≤v) (hP1 : P1=X) (hP2 : P2=X) :
    0≤uniIV 2 X P1 P2 T T0 U u v := by
  unfold uniIV
  rw [hP1,hP2]
  nlinarith [mul_nonneg (by linarith : 0≤1-u+v) hX]
theorem unit_V_nonneg (q X P1 P2 T T0 U u : ℝ)
    (hq : 2≤q) (hX : 0≤X) (hP1 : 0≤P1) (hP2 : 0≤P2) (hU : 0≤U)
    (hu0 : 0≤u) (hu1 : u≤1) (hT : T≤(q+1)*P1) (hT0 : T0≤3*X) :
    0≤uniV q X P1 P2 T T0 U u := by
  unfold uniV
  have h : 0≤q*(q^2-q+1)-2*q+1+u*(q+1)-3 := by
    nlinarith [mul_nonneg hu0 (by linarith : 0≤q+1),
      mul_nonneg (by linarith : 0≤q-2) (by nlinarith : 0≤q^2-q-1)]
  nlinarith [mul_nonneg h hX,mul_nonneg (by linarith : 0≤q-u) hP2,
    mul_nonneg (by linarith : 0≤q-1) hP1]
theorem unit_VI_large (q X Psum T T0 u v : ℝ)
    (hq : 3≤q) (hX : 0≤X) (hP : (q-u)*Psum≥T) (hT0 : T0≤3*X)
    (hu : 0≤u) (hv : v≤3) (hcase : q≥4 ∨ q=3 ∧ v≤1) :
    0≤uniVI q X Psum T T0 u v := by
  unfold uniVI
  have h : 0≤(q-1)*(q^2-q+1)+u*(2*q-1)-v-3*(q-1-u)-6 := by
    have hU := mul_nonneg hu (show 0≤2*q+2 by linarith)
    rcases hcase with h|⟨rfl,h⟩
    · nlinarith [mul_nonneg (by linarith : 0≤q-4) (by nlinarith : 0≤q^2-q-2)]
    · linarith
  nlinarith [mul_nonneg h hX]
theorem unit_VI_Tcancel (q P Psum T u : ℝ) (hq : 2≤q) (hP : 0≤P)
    (hu : u≤1) (hPsum : Psum≥3*P) (hT : T≤(q+1)*P) :
    T≤(q-u)*Psum := by
  have := mul_le_mul_of_nonneg_left hPsum (show 0≤q-u by linarith)
  have := mul_nonneg (show 0≤3*(q-u)-(q+1) by linarith) hP
  nlinarith
theorem unit_VI_small_no3 (X u v : ℝ) (hX : 0≤X) (hv : v≤3*u) :
    0≤uniVI 2 X (3*X) X X u v := by
  unfold uniVI
  nlinarith [mul_nonneg (by linarith : 0≤3+3*u-v) hX]
theorem unit_VI_small_3 (X Psum T0 u v : ℝ) (hX : 0≤X)
    (hu1 : u≤1) (hv : v≤3*u)
    (hP : 3*X≤Psum) (hT0 : T0≤X) :
    0≤uniVI 2 X Psum 0 T0 u v := by
  unfold uniVI
  nlinarith [mul_nonneg (by linarith : 0≤4+3*u-v) hX,
    mul_nonneg (by linarith : 0≤2-u) (sub_nonneg.mpr hP)]
theorem unit_VII_nonneg (q X P U u v : ℝ) (hq : 2≤q)
    (hX : 0≤X) (hP : 0≤P) (hU : 0≤U) (hu : 0≤u) (hv : 0≤v) :
    0≤uniVII q X P U u v := by
  unfold uniVII
  have h : 0≤q^3-q+v := by nlinarith [mul_nonneg (by linarith : 0≤q-2) (sq_nonneg q)]
  positivity
theorem unit_VIII_large (q X R R0 u v : ℝ)
    (hq : 3≤q) (hX : 0≤X) (hu : u≤1) (hv : v≤3)
    (hR : R≤(q^2-q+1)*X) (hR0 : R0≤3*X) :
    0≤uniVIII q X R R0 u v := by
  unfold uniVIII
  have h : 0≤(q+1)*(q^2-1)-u*(q+1)-v+3-(q^2-q+1)-6 := by
    nlinarith [mul_nonneg (by linarith : 0≤1-u) (by linarith : 0≤q+1),
      mul_nonneg (by linarith : 0≤q-3) (sq_nonneg q)]
  nlinarith [mul_nonneg h hX]
theorem unit_VIII_small (X R R0 u v : ℝ)
    (hX : 0≤X) (hu : u≤1) (hv : v≤3) (hR : R≤3*X) (hR0 : R0≤X) :
    0≤uniVIII 2 X R R0 u v := by
  unfold uniVIII
  nlinarith [mul_nonneg (by linarith : 0≤7-3*u-v) hX]
theorem proper_divisor_half (r m : ℕ) (hm : 0<m) (hd : r∣m) (hlt : r<m) :
    2*r≤m := by
  obtain ⟨a,ha⟩ := hd
  have ha2 : 2≤a := by
    by_contra! hn
    interval_cases a <;> omega
  rw [ha]
  nlinarith
theorem divisor_3 (r : ℕ) (h : r∣3) : r=1 ∨ r=3 := by
  have hb := Nat.le_of_dvd (by decide : 0<3) h
  interval_cases r <;> simp_all
theorem divisor_4 (r : ℕ) (h : r∣4) : r=1 ∨ r=2 ∨ r=4 := by
  have hb := Nat.le_of_dvd (by decide : 0<4) h
  interval_cases r <;> simp_all
theorem divisor_5 (r : ℕ) (h : r∣5) : r=1 ∨ r=5 := by
  have hb := Nat.le_of_dvd (by decide : 0<5) h
  interval_cases r <;> simp_all
theorem unit_II_all (q r : ℕ) (X P T T0 R R0 u : ℝ)
    (hq : 2≤q) (hd : r∣q+1) (hX : 0≤X) (hT : 0≤T)
    (hu : u=0 ∨ u=1) (hR : R≤((q:ℝ)^2-q+1)*X) (hfix : R0≤T0)
    (hP : P=0 ∨ P=r*X ∧ (r:ℝ)^2*X≤T)
    (hsmall : q=2 → r=1 → R≤X) :
    0≤uniII q X P T T0 R R0 u := by
  have hq' : (2:ℝ)≤q := by exact_mod_cast hq
  have hr : r≤q+1 := Nat.le_of_dvd (by omega) hd
  have hr' : (r:ℝ)≤(q:ℝ)+1 := by exact_mod_cast hr
  have hu1 : u≤1 := hu.elim (fun h => by linarith) (fun h => by linarith)
  rcases hP with rfl|⟨hp,ht⟩
  · exact unit_II_noP q X T T0 R R0 u hq' hX hT hu1 hR hfix
  by_cases hq2 : q=2
  · subst q
    norm_num at hd hp ht hR ⊢
    rcases divisor_3 r hd with rfl|rfl
    · norm_num at hp ht
      exact unit_II_small X P T T0 R R0 u hX hu1 hp (hsmall rfl rfl) ht hfix
    · apply unit_II_ratio 2 X P T T0 R R0 u 3 hX hp ht (by norm_num; exact hR) hfix
      rcases hu with rfl|rfl <;> norm_num
  · apply unit_II_ratio q X P T T0 R R0 u r hX hp ht hR hfix
    apply unit_II_bound q r u hq' hr' hu
    by_cases hq5 : 5≤q
    · left; exact_mod_cast hq5
    · have hq34 : q=3 ∨ q=4 := by omega
      rcases hq34 with rfl|rfl
      · rcases divisor_4 r hd with rfl|rfl|rfl <;> norm_num
      · rcases divisor_5 r hd with rfl|rfl <;> norm_num
theorem unit_IV_all (q r : ℕ) (X P1 P2 T T0 U u v : ℝ)
    (hq : 2≤q) (hd : r∣q+1)
    (hX : 0≤X) (hP1 : 0≤P1) (hT : 0≤T) (hT0 : 0≤T0) (hU : 0≤U)
    (hu0 : 0≤u) (hu1 : u≤1) (hv : 0≤v)
    (hP2 : P2=0 ∨ P2=r*X)
    (hfull : r=q+1 → P2≠0 → T=((q:ℝ)+1)^2*X)
    (hsmall : q=2 → r=1 → P2≠0 → P1=X) :
    0≤uniIV q X P1 P2 T T0 U u v := by
  have hq' : (2:ℝ)≤q := by exact_mod_cast hq
  by_cases hzero : P2=0
  · rw [hzero]
    exact unit_IV_noP2 q X P1 T T0 U u v hq' hX hP1 hT hT0 hU hu0 hu1 hv
  have hp := hP2.resolve_left hzero
  by_cases hf : r=q+1
  · have hp' : P2=((q:ℝ)+1)*X := by rw [hp,hf];push_cast;rfl
    exact unit_IV_full q X P1 P2 T T0 U u v hq' hX hP1 hT0 hU hu0 hv hp' (hfull hf hzero)
  by_cases hs : q=2
  · subst q
    rcases divisor_3 r hd with rfl|rfl
    · norm_num at hp
      norm_num
      exact unit_IV_small X P1 P2 T T0 U u v hX hT hT0 hU hu1 hv (hsmall rfl rfl hzero) hp
    · exact False.elim (hf rfl)
  · have hq3 : (3:ℝ)≤q := by exact_mod_cast (show 3≤q by omega)
    have hr : r<q+1 := lt_of_le_of_ne (Nat.le_of_dvd (by omega) hd) hf
    have hr2 := proper_divisor_half r (q+1) (by omega) hd hr
    have hr2' : 2*(r:ℝ)≤(q:ℝ)+1 := by exact_mod_cast hr2
    have hp' : P2≤((q:ℝ)+1)/2*X := by
      rw [hp]
      exact mul_le_mul_of_nonneg_right (by linarith) hX
    exact unit_IV_proper q X P1 P2 T T0 U u v hq3 hX hP1 hT hT0 hU hu0 hu1 hv hp'
theorem linI_orbit_expansion (X P T T0 U R R0 u v : ℝ) :
    (1+u+v)*X+(1+u)*(P-X)+(T-3*P+2*T0)/6+(U-P)/2+(R+2*R0-3*X)/3 = linI X P T T0 U R R0 u v := by unfold linI; ring
theorem linII_orbit_expansion (q X P T T0 R R0 u : ℝ) :
    (q^2+q+u*q)*X+(q+1+u)*(P-X)+(T-3*P+2*T0)/3-(R+2*R0-3*X)/3 = linII q X P T T0 R R0 u := by unfold linII; ring
theorem linIII_orbit_expansion (q X P T T0 U R R0 : ℝ) :
    q^3*X+q*(P-X)+(T-3*P+2*T0)/6-(U-P)/2+(R+2*R0-3*X)/3 = linIII q X P T T0 U R R0 := by unfold linIII; ring
theorem linIV_orbit_expansion (q X P1 P2 T T0 U u v : ℝ) :
    (q^2+q+1+u*(q+1)+v)*X+(1+u)*(P1-X)+(q+1+u)*(P2-X)+(T-P1-2*P2+2*T0)/2+(U-P1)/2 = linIV q X P1 P2 T T0 U u v := by unfold linIV; ring
theorem linV_orbit_expansion (q X P1 P2 T T0 U u : ℝ) :
    (q*(q^2+q+1)+u*q)*X+q*(P1-X)+(q+1+u)*(P2-X)+(T-P1-2*P2+2*T0)/2-(U-P1)/2 = linV q X P1 P2 T T0 U u := by unfold linV; ring
theorem linVI_orbit_expansion (q X Psum T T0 u v : ℝ) :
    ((q+1)*(q^2+q+1)+u*(2*q+1)+v)*X+(q+1+u)*(Psum-3*X)+T-Psum+2*T0 = linVI q X Psum T T0 u v := by unfold linVI; ring
theorem linVII_orbit_expansion (q X P U u v : ℝ) :
    (q^3-1-u-v)*X+(q-1-u)*(P-X)-(U-P) = linVII q X P U u v := by unfold linVII; ring
theorem linVIII_orbit_expansion (q X R R0 u v : ℝ) :
    ((q-1)*(q^2-1)-u*(q-1)+v)*X+(R+2*R0-3*X) = linVIII q X R R0 u v := by unfold linVIII; ring
theorem uniII_orbit_expansion (q X P T T0 R R0 u : ℝ) :
    (q^2-q-u*q)*X+(1-q+u)*(P-X)+(T-3*P+2*T0)/3-(R+2*R0-3*X)/3 = uniII q X P T T0 R R0 u := by unfold uniII; ring
theorem uniIII_orbit_expansion (q X P T T0 U R R0 : ℝ) :
    q^3*X+q*(P-X)-(T-3*P+2*T0)/6+(U-P)/2-(R+2*R0-3*X)/3 = uniIII q X P T T0 U R R0 := by unfold uniIII; ring
theorem uniIV_orbit_expansion (q X P1 P2 T T0 U u v : ℝ) :
    (q^2-q+1+u*(1-q)+v)*X+(1+u)*(P1-X)+(1-q+u)*(P2-X)+(T-P1-2*P2+2*T0)/2+(U-P1)/2 = uniIV q X P1 P2 T T0 U u v := by unfold uniIV; ring
theorem uniV_orbit_expansion (q X P1 P2 T T0 U u : ℝ) :
    (q*(q^2-q+1)+u*q)*X+q*(P1-X)+(q-1-u)*(P2-X)-(T-P1-2*P2+2*T0)/2+(U-P1)/2 = uniV q X P1 P2 T T0 U u := by unfold uniV; ring
theorem uniVI_orbit_expansion (q X Psum T T0 u v : ℝ) :
    ((q-1)*(q^2-q+1)+u*(2*q-1)-v)*X+(q-1-u)*(Psum-3*X)-(T-Psum+2*T0) = uniVI q X Psum T T0 u v := by unfold uniVI; ring
theorem uniVII_orbit_expansion (q X P U u v : ℝ) :
    (q^3+1+u+v)*X+(q+1+u)*(P-X)+(U-P) = uniVII q X P U u v := by unfold uniVII; ring
theorem uniVIII_orbit_expansion (q X R R0 u v : ℝ) :
    ((q+1)*(q^2-1)-u*(q+1)-v)*X-(R+2*R0-3*X) = uniVIII q X R R0 u v := by unfold uniVIII; ring
theorem linear_q2_regular_quadratic_ratio (r : ℕ) (hd : r∣3) (hp : r<3) : r=1 := by
  rcases divisor_3 r hd with h|h
  · exact h
  · omega
theorem unit_q2_cubic_regular_no_descent (e : ℤ) (hreg : ¬(9:ℤ)∣(-2*e-e)) :
    ¬(3:ℤ)∣e := by
  rintro ⟨k,hk⟩
  apply hreg
  refine ⟨-k,?_⟩
  rw [hk]
  ring
end SchroederRows

#print axioms SchroederRows.det_row
#print axioms SchroederRows.det_fixed
#print axioms SchroederRows.linII_large
#print axioms SchroederRows.linII_small
#print axioms SchroederRows.linIII_nonneg
#print axioms SchroederRows.linIV_nonneg
#print axioms SchroederRows.linV_nonneg
#print axioms SchroederRows.linVI_nonneg
#print axioms SchroederRows.linVII_large
#print axioms SchroederRows.linVII_small
#print axioms SchroederRows.linVIII_large
#print axioms SchroederRows.linVIII_small
#print axioms SchroederRows.unit_II_factor
#print axioms SchroederRows.unit_II_bound
#print axioms SchroederRows.unit_II_noP
#print axioms SchroederRows.unit_II_ratio
#print axioms SchroederRows.unit_II_small
#print axioms SchroederRows.unit_III_nonneg
#print axioms SchroederRows.unit_IV_noP2
#print axioms SchroederRows.unit_IV_full
#print axioms SchroederRows.unit_IV_proper
#print axioms SchroederRows.unit_IV_small
#print axioms SchroederRows.unit_V_nonneg
#print axioms SchroederRows.unit_VI_large
#print axioms SchroederRows.unit_VI_Tcancel
#print axioms SchroederRows.unit_VI_small_no3
#print axioms SchroederRows.unit_VI_small_3
#print axioms SchroederRows.unit_VII_nonneg
#print axioms SchroederRows.unit_VIII_large
#print axioms SchroederRows.unit_VIII_small
#print axioms SchroederRows.proper_divisor_half
#print axioms SchroederRows.divisor_3
#print axioms SchroederRows.divisor_4
#print axioms SchroederRows.divisor_5
#print axioms SchroederRows.unit_II_all
#print axioms SchroederRows.unit_IV_all
#print axioms SchroederRows.linI_orbit_expansion
#print axioms SchroederRows.linII_orbit_expansion
#print axioms SchroederRows.linIII_orbit_expansion
#print axioms SchroederRows.linIV_orbit_expansion
#print axioms SchroederRows.linV_orbit_expansion
#print axioms SchroederRows.linVI_orbit_expansion
#print axioms SchroederRows.linVII_orbit_expansion
#print axioms SchroederRows.linVIII_orbit_expansion
#print axioms SchroederRows.uniII_orbit_expansion
#print axioms SchroederRows.uniIII_orbit_expansion
#print axioms SchroederRows.uniIV_orbit_expansion
#print axioms SchroederRows.uniV_orbit_expansion
#print axioms SchroederRows.uniVI_orbit_expansion
#print axioms SchroederRows.uniVII_orbit_expansion
#print axioms SchroederRows.uniVIII_orbit_expansion
#print axioms SchroederRows.linear_q2_regular_quadratic_ratio
#print axioms SchroederRows.unit_q2_cubic_regular_no_descent
