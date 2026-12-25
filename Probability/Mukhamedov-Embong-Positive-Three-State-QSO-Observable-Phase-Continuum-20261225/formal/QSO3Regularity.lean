import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace QSO3
noncomputable section
open Complex Filter Topology

def R : ℝ := Real.sqrt 3 / 2
def ε : ℝ := (1-R)/3
def lam : ℂ := ⟨R,1/2⟩
def b : ℂ := (1/2:ℝ)
def c : ℂ := ⟨(R-1/2)/2,(R+1/2)/2⟩

theorem R_sq : R^2=3/4 := by unfold R; nlinarith [Real.sq_sqrt (show (0:ℝ)≤3 by norm_num)]
theorem R_pos : 0<R := by unfold R; positivity
theorem R_lt : R<1 := by nlinarith [R_sq,R_pos]
theorem eps_pos : 0<ε := by unfold ε; linarith [R_lt]

theorem lam_sq : Complex.normSq lam=1 := by
  simp [lam,Complex.normSq_apply]
  nlinarith [R_sq]

theorem lam_norm : ‖lam‖=1 := by
  have h := lam_sq
  rw [Complex.normSq_eq_norm_sq] at h
  nlinarith [norm_nonneg lam]

theorem lam_cube : lam^3=Complex.I := by
  apply Complex.ext
  · simp [pow_succ,lam,Complex.mul_re,Complex.mul_im]
    nlinarith [R_sq,congrArg (fun x:ℝ=>R*x) R_sq]
  · simp [pow_succ,lam,Complex.mul_re,Complex.mul_im]
    nlinarith [R_sq]

theorem c_normsq : Complex.normSq c=1/2 := by
  simp [c,Complex.normSq_apply]
  nlinarith [R_sq]

theorem c_norm_upper : ‖c‖≤5/7 := by
  have h := c_normsq
  rw [Complex.normSq_eq_norm_sq] at h
  nlinarith [norm_nonneg c]

theorem c_cancel : c*(lam^3-1)=-lam := by
  rw [lam_cube]
  apply Complex.ext <;> simp [c,lam,Complex.mul_re,Complex.mul_im,Complex.sub_re,Complex.sub_im] <;> ring

theorem c_quartic : (c*lam^2).re= -1/2 := by
  simp [c,lam,pow_two,Complex.mul_re,Complex.mul_im]
  nlinarith [R_sq,congrArg (fun x:ℝ=>R*x) R_sq]

theorem b_norm : ‖b‖=1/2 := by simp [b,Complex.norm_real]

def Q (z : ℂ) : ℂ := lam*z+b*(starRingEnd ℂ z)^2

def lyap (z : ℂ) : ℝ := Complex.normSq z+(c*z^3).re

theorem q_normSq (z : ℂ) :
    Complex.normSq (Q z)-Complex.normSq z =
      (Complex.normSq z)^2/4+(lam*z^3).re := by
  unfold Q
  rw [Complex.normSq_add,Complex.normSq_mul,Complex.normSq_mul,map_pow,Complex.normSq_conj,
    lam_sq]
  have hB : Complex.normSq b=1/4 := by
    unfold b; rw [Complex.normSq_ofReal]; norm_num
  rw [hB]
  have hstar : starRingEnd ℂ (b*(starRingEnd ℂ z)^2)=b*z^2 := by
    rw [map_mul,map_pow]
    simp only [b,Complex.conj_ofReal,Complex.conj_conj]
  rw [hstar]
  have hC : lam*z*(b*z^2)=b*(lam*z^3) := by ring
  rw [hC]
  simp [b,Complex.mul_re]
  ring

theorem q_cube (z : ℂ) :
    (Q z)^3-z^3 =
      (lam^3-1)*z^3+3*lam^2*b*(Complex.normSq z:ℂ)^2+
      3*lam*b^2*(Complex.normSq z:ℂ)*(starRingEnd ℂ z)^3+
      b^3*(starRingEnd ℂ z)^6 := by
  rw [← Complex.mul_conj]
  unfold Q
  ring

theorem quartic_term (z : ℂ) :
    (c*(3*lam^2*b*(Complex.normSq z:ℂ)^2)).re =
      -(3/4)*(Complex.normSq z)^2 := by
  have h : c*(3*lam^2*b*(Complex.normSq z:ℂ)^2) =
      (c*lam^2)*(3*b*(Complex.normSq z:ℂ)^2) := by ring
  rw [h]
  have h' : (3:ℂ)*b*(Complex.normSq z:ℂ)^2 =
      ((3/2)*(Complex.normSq z)^2:ℝ) := by
    unfold b
    push_cast
    ring
  rw [h',Complex.mul_re,c_quartic,Complex.ofReal_re,Complex.ofReal_im]
  ring

theorem lyap_exact_delta (z : ℂ) :
    lyap (Q z)-lyap z =
      -(1/2)*(Complex.normSq z)^2+
      (c*(3*lam*b^2*(Complex.normSq z:ℂ)*(starRingEnd ℂ z)^3)).re+
      (c*(b^3*(starRingEnd ℂ z)^6)).re := by
  unfold lyap
  have h := q_normSq z
  have he : (c*(Q z)^3).re-(c*z^3).re=(c*((Q z)^3-z^3)).re := by
    rw [mul_sub,Complex.sub_re]
  rw [q_cube,mul_add,mul_add,mul_add,Complex.add_re,Complex.add_re,Complex.add_re,quartic_term] at he
  have hc : c*((lam^3-1)*z^3)=-(lam*z^3) := by
    rw [← mul_assoc,c_cancel,neg_mul]
  rw [hc,Complex.neg_re] at he
  linarith

theorem fifth_bound (z : ℂ) :
    (c*(3*lam*b^2*(Complex.normSq z:ℂ)*(starRingEnd ℂ z)^3)).re ≤
      (5/7)*(3/4)*‖z‖^5 := by
  calc
    _ ≤ ‖c*(3*lam*b^2*(Complex.normSq z:ℂ)*(starRingEnd ℂ z)^3)‖ :=
      (le_abs_self _).trans (Complex.abs_re_le_norm _)
    _ = ‖c‖*(3/4)*‖z‖^5 := by
      rw [norm_mul,norm_mul,norm_mul,norm_mul,norm_mul,Complex.norm_ofNat,lam_norm,norm_pow,b_norm,
        Complex.norm_real,Real.norm_eq_abs,abs_of_nonneg (Complex.normSq_nonneg z),norm_pow,Complex.norm_conj,
        Complex.normSq_eq_norm_sq]
      ring
    _ ≤ _ := by
      have h := mul_le_mul_of_nonneg_right c_norm_upper (show 0≤(3/4:ℝ)*‖z‖^5 by positivity)
      nlinarith

theorem sixth_bound (z : ℂ) :
    (c*(b^3*(starRingEnd ℂ z)^6)).re ≤ (5/7)*(1/8)*‖z‖^6 := by
  calc
    _ ≤ ‖c*(b^3*(starRingEnd ℂ z)^6)‖ := (le_abs_self _).trans (Complex.abs_re_le_norm _)
    _ = ‖c‖*(1/8)*‖z‖^6 := by rw [norm_mul,norm_mul,norm_pow,b_norm,norm_pow,Complex.norm_conj]; ring
    _ ≤ _ := by
      have h := mul_le_mul_of_nonneg_right c_norm_upper (show 0≤(1/8:ℝ)*‖z‖^6 by positivity)
      nlinarith

theorem lyap_decrease {z : ℂ} (hz : ‖z‖≤4/5) :
    lyap (Q z)-lyap z≤-(1/70)*‖z‖^4 := by
  have h0 := norm_nonneg z
  have h5 := fifth_bound z
  have h6 := sixth_bound z
  have h := lyap_exact_delta z
  rw [Complex.normSq_eq_norm_sq,← pow_mul] at h
  rw [show (2*2:ℕ)=4 by norm_num] at h
  rw [Complex.normSq_eq_norm_sq] at h5
  have h1 : ‖z‖^5≤(4/5)*‖z‖^4 := by
    rw [pow_succ,mul_comm]
    exact mul_le_mul_of_nonneg_right hz (by positivity)
  have h2 : ‖z‖^6≤(16/25)*‖z‖^4 := by
    rw [show (6:ℕ)=4+2 by norm_num,pow_add,mul_comm]
    exact mul_le_mul_of_nonneg_right (by nlinarith : ‖z‖^2≤16/25) (by positivity)
  nlinarith

theorem lyap_nonneg {z : ℂ} (hz : ‖z‖≤4/5) : 0≤lyap z := by
  have h : -(c*z^3).re≤‖c*z^3‖ := (neg_le_abs _).trans (Complex.abs_re_le_norm _)
  rw [norm_mul,norm_pow] at h
  have h0 := norm_nonneg z
  have hc := mul_le_mul_of_nonneg_right c_norm_upper (show 0≤‖z‖^3 by positivity)
  have hz3 : ‖z‖^3≤(4/5)*‖z‖^2 := by
    rw [pow_succ,mul_comm]
    exact mul_le_mul_of_nonneg_right hz (by positivity)
  unfold lyap
  rw [Complex.normSq_eq_norm_sq]
  nlinarith [sq_nonneg ‖z‖]


theorem lam_conj_product : lam*(starRingEnd ℂ lam)=1 := by
  rw [Complex.mul_conj,lam_sq]
  norm_num

theorem Bden_mul : ((starRingEnd ℂ lam)^2-lam)*lam^2=1-Complex.I := by
  calc
    _ = (lam*(starRingEnd ℂ lam))^2-lam^3 := by ring
    _ = _ := by rw [lam_conj_product,lam_cube,one_pow]

theorem Bden_ne : (starRingEnd ℂ lam)^2-lam≠0 := by
  intro h
  have h' := Bden_mul
  rw [h,zero_mul] at h'
  have hR := congrArg Complex.re h'
  norm_num at hR

def B : ℂ := b/((starRingEnd ℂ lam)^2-lam)
def κ : ℂ := 2*b^2/(lam^3-1)

theorem B_cancel : lam*B+b=B*(starRingEnd ℂ lam)^2 := by
  have he : B*((starRingEnd ℂ lam)^2-lam)=b := by
    unfold B
    exact div_mul_cancel₀ _ Bden_ne
  linear_combination -he

theorem B_explicit : B=lam^2*(1+Complex.I)/4 := by
  unfold B
  apply (div_eq_iff Bden_ne).2
  symm
  calc
    _ = ((starRingEnd ℂ lam)^2-lam)*lam^2*(1+Complex.I)/4 := by ring
    _ = (1-Complex.I)*(1+Complex.I)/4 := by rw [Bden_mul]
    _ = b := by
      unfold b
      rw [show (1-Complex.I)*(1+Complex.I)=1-Complex.I*Complex.I by ring,Complex.I_mul_I]
      norm_num

theorem kappa_explicit : κ=-(1+Complex.I)/4 := by
  unfold κ
  rw [lam_cube]
  have hne : Complex.I-1≠0 := by
    intro h
    have hR := congrArg Complex.re h
    norm_num at hR
  apply (div_eq_iff hne).2
  unfold b
  have hh : -(1+Complex.I)/4*(Complex.I-1) = (1-Complex.I*Complex.I)/4 := by ring
  rw [hh,Complex.I_mul_I]
  norm_num

theorem cubic_coeff : 2*b*(starRingEnd ℂ B)=lam*κ := by
  rw [B_explicit,kappa_explicit,map_div₀,map_mul,map_pow,map_add,map_one,Complex.conj_I,Complex.conj_ofNat]
  unfold b
  have he : (starRingEnd ℂ lam)^2*(lam^3)=lam := by
    calc
      _ = (lam*(starRingEnd ℂ lam))^2*lam := by ring
      _ = _ := by rw [lam_conj_product,one_pow,one_mul]
  rw [lam_cube] at he
  calc
    _ = -((starRingEnd ℂ lam)^2*Complex.I)*(1+Complex.I)/4 := by
      have hh : -Complex.I*(1+Complex.I)=1-Complex.I := by rw [show -Complex.I*(1+Complex.I)=-Complex.I-Complex.I*Complex.I by ring,Complex.I_mul_I]; ring
      rw [show (2:ℂ)*(↑(1/2:ℝ))=1 by norm_num,one_mul]
      calc
        _ = (starRingEnd ℂ lam)^2*(-Complex.I*(1+Complex.I))/4 := by rw [hh]; ring
        _ = _ := by ring
    _ = _ := by rw [he]; ring

def psi (w : ℂ) : ℂ := w+B*(starRingEnd ℂ w)^2

def J3 (w : ℂ) : ℂ := lam*w+lam*κ*w^2*(starRingEnd ℂ w)

theorem Q_psi_expand (w : ℂ) :
    Q (psi w)=lam*w+(lam*B+b)*(starRingEnd ℂ w)^2+
    2*b*(starRingEnd ℂ B)*w^2*(starRingEnd ℂ w)+
    b*(starRingEnd ℂ B)^2*w^4 := by
  unfold Q psi
  rw [map_add,map_mul,map_pow,Complex.conj_conj]
  ring

/-- Exact remainder after matching the cubic truncation in the local
quadratic normal-form coordinate change. No inverse-function theorem
or asymptotic error assertion is assumed in this polynomial identity. -/
theorem cubic_normal_form_residual (w : ℂ) :
    Q (psi w)-psi (J3 w)=
      b*(starRingEnd ℂ B)^2*w^4-
      2*B*(starRingEnd ℂ lam)*(starRingEnd ℂ (lam*κ))*(starRingEnd ℂ w)^3*w-
      B*(starRingEnd ℂ (lam*κ))^2*(starRingEnd ℂ w)^4*w^2 := by
  rw [Q_psi_expand,B_cancel,cubic_coeff]
  unfold psi J3
  simp only [map_add,map_mul,map_pow,Complex.conj_conj]
  ring

theorem cubic_residual_bound {w : ℂ} (hw : ‖w‖≤1) :
    ‖Q (psi w)-psi (J3 w)‖ ≤
      (‖b‖*‖B‖^2+2*‖B‖*‖lam‖*‖lam*κ‖+‖B‖*‖lam*κ‖^2)*‖w‖^4 := by
  rw [cubic_normal_form_residual]
  have h0 := norm_nonneg w
  have h1 : ‖w‖^2≤1 := pow_le_one₀ h0 hw
  calc
    _ ≤ ‖b*(starRingEnd ℂ B)^2*w^4-
      2*B*(starRingEnd ℂ lam)*(starRingEnd ℂ (lam*κ))*(starRingEnd ℂ w)^3*w‖+
      ‖B*(starRingEnd ℂ (lam*κ))^2*(starRingEnd ℂ w)^4*w^2‖ := norm_sub_le _ _
    _ ≤ (‖b*(starRingEnd ℂ B)^2*w^4‖+
      ‖2*B*(starRingEnd ℂ lam)*(starRingEnd ℂ (lam*κ))*(starRingEnd ℂ w)^3*w‖)+
      ‖B*(starRingEnd ℂ (lam*κ))^2*(starRingEnd ℂ w)^4*w^2‖ := by
      exact add_le_add_right (norm_sub_le _ _) _
    _ = (‖b‖*‖B‖^2+2*‖B‖*‖lam‖*‖lam*κ‖)*‖w‖^4+
      ‖B‖*‖lam*κ‖^2*‖w‖^4*‖w‖^2 := by
      simp only [norm_mul,norm_pow,Complex.norm_conj,Complex.norm_ofNat]
      ring
    _ ≤ _ := by
      have ht := mul_le_mul_of_nonneg_left h1 (show 0≤‖B‖*‖lam*κ‖^2*‖w‖^4 by positivity)
      nlinarith


structure Point where
  x0 : ℝ
  x1 : ℝ
  x2 : ℝ

def simplex (x : Point) : Prop := 0≤x.x0 ∧ 0≤x.x1 ∧ 0≤x.x2 ∧ x.x0+x.x1+x.x2=1

def update (x : Point) : Point :=
  ⟨ε+R*(x.x0^2+2*x.x0*x.x2),
   ε+R*(x.x1^2+2*x.x1*x.x0),
   ε+R*(x.x2^2+2*x.x2*x.x1)⟩

theorem update_simplex {x : Point} (hx : simplex x) : simplex (update x) := by
  obtain ⟨h0,h1,h2,hs⟩ := hx
  have hR := R_pos.le
  have he := eps_pos.le
  unfold simplex update
  refine ⟨?_,?_,?_,?_⟩
  · exact add_nonneg he (mul_nonneg hR (by positivity))
  · exact add_nonneg he (mul_nonneg hR (by positivity))
  · exact add_nonneg he (mul_nonneg hR (by positivity))
  · calc
      _ = 3*ε+R*(x.x0+x.x1+x.x2)^2 := by ring
      _ = _ := by rw [hs]; unfold ε; ring

theorem update_lower {x : Point} (hx : simplex x) :
    ε≤(update x).x0 ∧ ε≤(update x).x1 ∧ ε≤(update x).x2 := by
  obtain ⟨h0,h1,h2,hs⟩ := hx
  have hR := R_pos.le
  simp only [update]
  constructor
  · linarith [mul_nonneg hR (show 0≤x.x0^2+2*x.x0*x.x2 by positivity)]
  constructor
  · linarith [mul_nonneg hR (show 0≤x.x1^2+2*x.x1*x.x0 by positivity)]
  · linarith [mul_nonneg hR (show 0≤x.x2^2+2*x.x2*x.x1 by positivity)]

theorem eps_R_identity : ε+R*(1-2*ε)=5/6 := by
  unfold ε
  nlinarith [R_sq]

theorem coord_upper_one {a b d : ℝ} (h0 : 0≤a) (h1 : ε≤b) (h2 : ε≤d)
    (hs : a+b+d=1) : ε+R*(a^2+2*a*b)≤5/6 := by
  have he := eps_pos.le
  have hb0 : 0≤b := he.trans h1
  have hsum : a+b≤1-ε := by linarith
  have hsum0 : 0≤a+b := by positivity
  have hsum1 : 0≤1-ε := by linarith
  have hsq : (a+b)^2≤(1-ε)^2 := by
    nlinarith [mul_nonneg (sub_nonneg.mpr hsum) (add_nonneg hsum0 hsum1)]
  have hb : ε^2≤b^2 := by nlinarith [mul_nonneg (sub_nonneg.mpr h1) (add_nonneg hb0 he)]
  have hquad : a^2+2*a*b≤1-2*ε := by nlinarith
  rw [← eps_R_identity]
  exact add_le_add_left (mul_le_mul_of_nonneg_left hquad R_pos.le) _

theorem update_upper {x : Point} (hx : simplex x)
    (hl : ε≤x.x0 ∧ ε≤x.x1 ∧ ε≤x.x2) :
    (update x).x0≤5/6 ∧ (update x).x1≤5/6 ∧ (update x).x2≤5/6 := by
  obtain ⟨h0,h1,h2,hs⟩ := hx
  obtain ⟨l0,l1,l2⟩ := hl
  refine ⟨coord_upper_one h0 l2 l1 (by linarith),coord_upper_one h1 l0 l2 (by linarith),
    coord_upper_one h2 l1 l0 (by linarith)⟩

def coord (x : Point) : ℂ := ⟨x.x0-(x.x1+x.x2)/2,R*(x.x1-x.x2)⟩
def rotcoord (x : Point) : ℂ := lam*coord x

theorem coord_normsq {x : Point} (hx : simplex x) :
    Complex.normSq (coord x)=(3*(x.x0^2+x.x1^2+x.x2^2)-1)/2 := by
  obtain ⟨h0,h1,h2,hs⟩ := hx
  simp [coord,Complex.normSq_apply]
  have hR := congrArg (fun t:ℝ => t*(x.x1-x.x2)^2) R_sq
  have hsum := congrArg (fun t:ℝ => t^2) hs
  nlinarith

theorem rot_normsq {x : Point} (hx : simplex x) :
    ‖rotcoord x‖^2=(3*(x.x0^2+x.x1^2+x.x2^2)-1)/2 := by
  unfold rotcoord
  rw [← Complex.normSq_eq_norm_sq,Complex.normSq_mul,lam_sq,one_mul,coord_normsq hx]

theorem rot_norm_le_one {x : Point} (hx : simplex x) : ‖rotcoord x‖≤1 := by
  obtain ⟨h0,h1,h2,hs⟩ := hx
  have hsq : x.x0^2+x.x1^2+x.x2^2≤1 := by
    have hsum := congrArg (fun t:ℝ=>t^2) hs
    nlinarith [mul_nonneg h0 h1,mul_nonneg h0 h2,mul_nonneg h1 h2]
  have h := rot_normsq (show simplex x from ⟨h0,h1,h2,hs⟩)
  nlinarith [norm_nonneg (rotcoord x)]

theorem three_sq_cap {a b d : ℝ} (h0 : 0≤a) (h1 : 0≤b) (h2 : 0≤d)
    (hs : a+b+d=1) (ha : a≤5/6) (hb : b≤a) (hd : d≤a) :
    a^2+b^2+d^2≤13/18 := by
  have ha3 : 1/3≤a := by linarith
  have hbds : b+d=1-a := by linarith
  have hsq : b^2+d^2≤(1-a)^2 := by
    rw [← hbds]
    nlinarith [mul_nonneg h1 h2]
  have h := mul_nonneg (show 0≤a-1/6 by linarith) (show 0≤5/6-a by linarith)
  nlinarith

theorem capped_rot_norm {x : Point} (hx : simplex x)
    (hu : x.x0≤5/6 ∧ x.x1≤5/6 ∧ x.x2≤5/6) :
    ‖rotcoord x‖≤4/5 := by
  obtain ⟨h0,h1,h2,hs⟩ := hx
  obtain ⟨u0,u1,u2⟩ := hu
  have hsq : x.x0^2+x.x1^2+x.x2^2≤13/18 := by
    by_cases h01 : x.x1≤x.x0 <;> by_cases h02 : x.x2≤x.x0
    · exact three_sq_cap h0 h1 h2 hs u0 h01 h02
    · by_cases h12 : x.x1≤x.x2
      · linarith [three_sq_cap h2 h0 h1 (by linarith) u2 (le_of_not_ge h02) h12]
      · linarith [three_sq_cap h1 h0 h2 (by linarith) u1 (by linarith) (le_of_not_ge h12)]
    · by_cases h12 : x.x2≤x.x1
      · linarith [three_sq_cap h1 h0 h2 (by linarith) u1 (le_of_not_ge h01) h12]
      · linarith [three_sq_cap h2 h0 h1 (by linarith) u2 (by linarith) (le_of_not_ge h12)]
    · by_cases h12 : x.x2≤x.x1
      · linarith [three_sq_cap h1 h0 h2 (by linarith) u1 (le_of_not_ge h01) h12]
      · linarith [three_sq_cap h2 h0 h1 (by linarith) u2 (le_of_not_ge h02) (le_of_not_ge h12)]
  have h := rot_normsq (show simplex x from ⟨h0,h1,h2,hs⟩)
  nlinarith [norm_nonneg (rotcoord x)]

theorem coord_update {x : Point} (hx : simplex x) :
    coord (update x)=lam*coord x-(Complex.I/2)*(starRingEnd ℂ (coord x))^2 := by
  obtain ⟨x0,x1,x2⟩ := x
  have hs := hx.2.2.2
  change x0+x1+x2=1 at hs
  have hx2 : x2=1-x0-x1 := by linarith
  subst x2
  apply Complex.ext
  · simp [coord,update,lam,ε,pow_two,Complex.mul_re,Complex.mul_im,Complex.div_re,Complex.div_im,
      Complex.normSq_ofNat,Complex.conj_re,Complex.conj_im,Complex.sub_re,Complex.sub_im]
    ring_nf <;> try rw [R_sq] <;> ring
  · simp [coord,update,lam,ε,pow_two,Complex.mul_re,Complex.mul_im,Complex.div_re,Complex.div_im,
      Complex.normSq_ofNat,Complex.conj_re,Complex.conj_im,Complex.sub_re,Complex.sub_im]
    ring_nf
    try rw [R_sq]
    ring


theorem lam_conj_sq : (starRingEnd ℂ lam)^2= -Complex.I*lam := by
  have he : (starRingEnd ℂ lam)^2*Complex.I=lam := by
    calc
      _ = (starRingEnd ℂ lam)^2*lam^3 := by rw [lam_cube]
      _ = (lam*(starRingEnd ℂ lam))^2*lam := by ring
      _ = _ := by rw [lam_conj_product,one_pow,one_mul]
  calc
    _ = (-Complex.I)*((starRingEnd ℂ lam)^2*Complex.I) := by
      rw [show -Complex.I*((starRingEnd ℂ lam)^2*Complex.I)=
        -(Complex.I*Complex.I)*(starRingEnd ℂ lam)^2 by ring,Complex.I_mul_I]
      ring
    _ = _ := by rw [he]

theorem rot_update {x : Point} (hx : simplex x) : rotcoord (update x)=Q (rotcoord x) := by
  unfold rotcoord Q
  rw [coord_update hx,map_mul,mul_pow,lam_conj_sq]
  unfold b
  push_cast
  ring

theorem Q_nonzero {z : ℂ} (hz : ‖z‖≤1) (hn : z≠0) : Q z≠0 := by
  intro h
  unfold Q at h
  have he : lam*z=-(b*(starRingEnd ℂ z)^2) := by linear_combination h
  have hn' := congrArg norm he
  rw [norm_mul,lam_norm,one_mul,norm_neg,norm_mul,b_norm,norm_pow,Complex.norm_conj] at hn'
  have hp : 0<‖z‖ := norm_pos_iff.mpr hn
  have hh := mul_nonneg hp.le (sub_nonneg.mpr hz)
  nlinarith

def orbit (x : Point) : ℕ→Point
  | 0 => x
  | n+1 => update (orbit x n)

theorem orbit_simplex {x : Point} (hx : simplex x) (n : ℕ) : simplex (orbit x n) := by
  induction n with
  | zero => exact hx
  | succ n ih => exact update_simplex ih

theorem orbit_small {x : Point} (hx : simplex x) (n : ℕ) :
    ‖rotcoord (orbit x (n+2))‖≤4/5 := by
  have h := orbit_simplex hx n
  have hl := update_lower h
  have hu := update_upper (update_simplex h) hl
  exact capped_rot_norm (update_simplex (update_simplex h)) hu

theorem orbit_rot_step {x : Point} (hx : simplex x) (n : ℕ) :
    rotcoord (orbit x (n+1))=Q (rotcoord (orbit x n)) :=
  rot_update (orbit_simplex hx n)

theorem orbit_ne_center {x : Point} (hx : simplex x) (hn : rotcoord x≠0) (n : ℕ) :
    rotcoord (orbit x n)≠0 := by
  induction n with
  | zero => exact hn
  | succ n ih =>
    rw [orbit_rot_step hx]
    exact Q_nonzero (rot_norm_le_one (orbit_simplex hx n)) ih

theorem lyap_orbit_bound {x : Point} (hx : simplex x) (N : ℕ) :
    (1/70:ℝ)*(∑ n ∈ Finset.range N, ‖rotcoord (orbit x (n+2))‖^4) ≤
      lyap (rotcoord (orbit x 2))-lyap (rotcoord (orbit x (N+2))) := by
  induction N with
  | zero => simp
  | succ N ih =>
    have h := lyap_decrease (orbit_small hx N)
    rw [← orbit_rot_step hx] at h
    rw [Finset.sum_range_succ,mul_add]
    have he : N+1+2=N+2+1 := by omega
    rw [he]
    linarith

theorem orbit_rot_fourth_summable {x : Point} (hx : simplex x) :
    Summable (fun n : ℕ => ‖rotcoord (orbit x (n+2))‖^4) := by
  apply summable_of_sum_range_le (c:=70*lyap (rotcoord (orbit x 2))) (fun _ => by positivity)
  intro N
  have h := lyap_orbit_bound hx N
  have hp := lyap_nonneg (orbit_small hx N)
  linarith

/-- Actual global attraction in rotated complex coordinates. -/
theorem orbit_rot_tends_zero {x : Point} (hx : simplex x) :
    Tendsto (fun n => rotcoord (orbit x n)) atTop (𝓝 0) := by
  have h := (orbit_rot_fourth_summable hx).tendsto_atTop_zero
  have h2 := h.sqrt
  have h1 : Tendsto (fun n => ‖rotcoord (orbit x (n+2))‖^2) atTop (𝓝 0) := by
    rw [Real.sqrt_zero] at h2
    refine h2.congr' (Eventually.of_forall (fun n => ?_))
    rw [show (4:ℕ)=2*2 by norm_num,pow_mul,Real.sqrt_sq_eq_abs,abs_of_nonneg (by positivity)]
  have hh := h1.sqrt
  have hNorm : Tendsto (fun n => ‖rotcoord (orbit x (n+2))‖) atTop (𝓝 0) := by
    rw [Real.sqrt_zero] at hh
    refine hh.congr' (Eventually.of_forall (fun n => ?_))
    rw [Real.sqrt_sq_eq_abs,abs_of_nonneg (norm_nonneg _)]
  have hT : Tendsto (fun n => rotcoord (orbit x (n+2))) atTop (𝓝 0) :=
    tendsto_iff_norm_sub_tendsto_zero.mpr (by simpa only [sub_zero] using hNorm)
  exact (tendsto_add_atTop_iff_nat 2).mp hT

theorem coord_distance_bounds {x : Point} (hx : simplex x) :
    |x.x0-1/3|≤‖rotcoord x‖ ∧ |x.x1-1/3|≤‖rotcoord x‖ ∧ |x.x2-1/3|≤‖rotcoord x‖ := by
  have h := rot_normsq hx
  have hs := hx.2.2.2
  have he : (x.x0-1/3)^2+(x.x1-1/3)^2+(x.x2-1/3)^2=2/3*‖rotcoord x‖^2 := by nlinarith
  have h0 := norm_nonneg (rotcoord x)
  have ho0 : (x.x0-1/3)^2≤‖rotcoord x‖^2 := by nlinarith [sq_nonneg (x.x1-1/3),sq_nonneg (x.x2-1/3),sq_nonneg ‖rotcoord x‖]
  have ho1 : (x.x1-1/3)^2≤‖rotcoord x‖^2 := by nlinarith [sq_nonneg (x.x0-1/3),sq_nonneg (x.x2-1/3),sq_nonneg ‖rotcoord x‖]
  have ho2 : (x.x2-1/3)^2≤‖rotcoord x‖^2 := by nlinarith [sq_nonneg (x.x0-1/3),sq_nonneg (x.x1-1/3),sq_nonneg ‖rotcoord x‖]
  constructor
  · have hh := Real.sqrt_le_sqrt ho0
    rwa [Real.sqrt_sq_eq_abs,Real.sqrt_sq_eq_abs,abs_of_nonneg h0] at hh
  constructor
  · have hh := Real.sqrt_le_sqrt ho1
    rwa [Real.sqrt_sq_eq_abs,Real.sqrt_sq_eq_abs,abs_of_nonneg h0] at hh
  · have hh := Real.sqrt_le_sqrt ho2
    rwa [Real.sqrt_sq_eq_abs,Real.sqrt_sq_eq_abs,abs_of_nonneg h0] at hh

/-- Global regularity of the exact positive three-state QSO on the whole
closed simplex, with each coordinate converging to the interior center. -/
theorem global_regularity {x : Point} (hx : simplex x) :
    Tendsto (fun n => (orbit x n).x0) atTop (𝓝 (1/3:ℝ)) ∧
    Tendsto (fun n => (orbit x n).x1) atTop (𝓝 (1/3:ℝ)) ∧
    Tendsto (fun n => (orbit x n).x2) atTop (𝓝 (1/3:ℝ)) := by
  have hn := (tendsto_iff_norm_sub_tendsto_zero.mp (orbit_rot_tends_zero hx))
  simp only [sub_zero] at hn
  constructor
  · apply tendsto_iff_norm_sub_tendsto_zero.mpr
    simp only [Real.norm_eq_abs]
    exact squeeze_zero (fun n => abs_nonneg _) (fun n => (coord_distance_bounds (orbit_simplex hx n)).1) hn
  constructor
  · apply tendsto_iff_norm_sub_tendsto_zero.mpr
    simp only [Real.norm_eq_abs]
    exact squeeze_zero (fun n => abs_nonneg _) (fun n => (coord_distance_bounds (orbit_simplex hx n)).2.1) hn
  · apply tendsto_iff_norm_sub_tendsto_zero.mpr
    simp only [Real.norm_eq_abs]
    exact squeeze_zero (fun n => abs_nonneg _) (fun n => (coord_distance_bounds (orbit_simplex hx n)).2.2) hn

/-- Exact hereditary probabilities for cyclic winners 1 over 0,
2 over 1, 0 over 2, including equal parents. -/
def winner (i j : Fin 3) : Fin 3 :=
  if i=j then i else
  if i=0 ∨ j=0 then (if i=1 ∨ j=1 then 1 else 0) else 2

def heredity (i j k : Fin 3) : ℝ := ε+(if k=winner i j then R else 0)

def value (x : Point) (i : Fin 3) : ℝ :=
  if i=0 then x.x0 else if i=1 then x.x1 else x.x2

theorem heredity_positive (i j k : Fin 3) : 0<heredity i j k := by
  unfold heredity
  split
  · linarith [eps_pos,R_pos]
  · linarith [eps_pos]

theorem heredity_symmetric (i j k : Fin 3) : heredity i j k=heredity j i k := by
  have h : winner i j=winner j i := by fin_cases i <;> fin_cases j <;> decide
  rw [heredity,heredity,h]

theorem heredity_rows (i j : Fin 3) : (∑ k : Fin 3, heredity i j k)=1 := by
  unfold heredity
  rw [Finset.sum_add_distrib,Finset.sum_const,Finset.card_fin,nsmul_eq_mul]
  rw [Finset.sum_ite_eq']
  simp [ε]
  ring

theorem update_is_qso {x : Point} (hx : simplex x) (k : Fin 3) :
    value (update x) k = ∑ i : Fin 3, ∑ j : Fin 3, heredity i j k*value x i*value x j := by
  obtain ⟨a,b,d⟩ := x
  have hs := hx.2.2.2
  change a+b+d=1 at hs
  have hd : d=1-a-b := by linarith
  subst d
  fin_cases k <;> simp [Fin.sum_univ_three,value,update,heredity,winner,ε] <;> ring

/-- Uniform interior start is a genuine fixed point. -/
theorem center_fixed : update ⟨1/3,1/3,1/3⟩=⟨1/3,1/3,1/3⟩ := by
  unfold update ε
  congr 1 <;> ring

#print axioms heredity_positive
#print axioms heredity_symmetric
#print axioms heredity_rows
#print axioms update_is_qso
#print axioms center_fixed
#print axioms global_regularity
#print axioms orbit_rot_fourth_summable
#print axioms orbit_ne_center
#print axioms rot_update
#print axioms coord_update
#print axioms capped_rot_norm
#print axioms update_simplex
#print axioms cubic_normal_form_residual
#print axioms cubic_residual_bound
#print axioms kappa_explicit
#print axioms lyap_decrease
#print axioms lyap_nonneg
end
end QSO3
