import Guo.Rayleigh
namespace Guo
set_option maxHeartbeats 1000000

theorem source_explicit_parameter_bounds (L : ℝ) (hL : 16≤L) :
    16*L^4≤Z (amp L) ∧ Z (amp L)≤64*L^4 ∧
    0≤t L ∧ t L≤16 ∧ L≤q0 L-t L ∧
    quadratic (trB (X (amp L))) onesAC≤-L^2 := by
  have hL0 : 0<L := by linarith
  let R := r L
  let p := amp L
  have hr : 0<R := r_pos _ hL0
  have hr1 : 1<R := r_gt _ hL0
  have hrhi : R≤17/16 := by
    unfold R r
    have hi : 1/L≤(1:ℝ)/16 := (div_le_div_iff_of_pos_left (show 0<(1:ℝ) by norm_num) hL0 (show 0<(16:ℝ) by norm_num)).mpr hL
    linarith
  let s := R⁻¹
  have hs0 : 0<s := inv_pos.mpr hr
  have hs1 : s≤1 := (inv_le_one₀ hr).mpr hr1.le
  have hslo : (3:ℝ)/4≤s := by
    dsimp [s]
    rw [le_inv_comm₀ (by norm_num) hr]
    linarith
  have hRs : R*s=1 := mul_inv_cancel₀ hr.ne'
  have hsL : 1-s≤1/L := by
    have h : (1-s)*L=s := by
      have he : R*L=L+1 := by unfold R r; field_simp
      calc
        (1-s)*L = L-s*L := by ring
        _ = s := by nlinarith [congrArg (fun x : ℝ=>x*L) hRs,congrArg (fun x : ℝ=>x*s) he]
    rw [le_div_iff₀ hL0,h]
    linarith
  have hdiff : R-s=(1/L)*(1+s) := by
    have he : R-1=1/L := by unfold R r; ring
    calc
      _ = (R-1)*(1+s) := by nlinarith
      _ = _ := by rw [he]
  have hR4 : R^4≤2 := by
    have hh := pow_le_pow_left₀ hr.le hrhi 4
    norm_num at hh
    linarith
  have hq0 : 2*L≤q0 L := by
    change 2*L≤4*L/R^4
    apply (le_div_iff₀ (by positivity)).mpr
    have hh := mul_le_mul_of_nonneg_left hR4 (show 0≤2*L by positivity)
    linarith
  have ht0 : 0≤t L := (source_q_positive L hL0).2.2
  have ht16 : t L≤16 := by
    have hs2 : s^2≤1 := by simpa using pow_le_pow_left₀ hs0.le hs1 2
    have hs3 : s^3≤1 := by simpa using pow_le_pow_left₀ hs0.le hs1 3
    have hsum : 1+s+s^2+s^3≤4 := by linarith
    have hfirst : 0≤1-s := by linarith
    have hh := mul_le_mul_of_nonneg_left hsum hfirst
    have he : 1-s^4=(1-s)*(1+s+s^2+s^3) := by ring
    have h1 : 1-s^4≤4*(1-s) := by rw [he]; linarith
    have h2 : 4*(1-s)≤4/L := by calc
      _ ≤ 4*(1/L) := by linarith
      _ = _ := by ring
    change 4*L*(1-s^4)≤16
    have h3 := mul_le_mul_of_nonneg_left (h1.trans h2) (show 0≤4*L by positivity)
    have h4 : 4*L*(4/L)=16 := by field_simp; norm_num
    rwa [h4] at h3
  have hqgap : L≤q0 L-t L := by linarith
  have ha : p.a=4*L := rfl
  have hd : p.d=1 := rfl
  have hc : p.c=2*L/R := rfl
  have he : p.e=4*L*L := rfl
  have hf : p.f=2 := by change R*(2*L/R)/L=2; field_simp
  have hg : p.g=p.b/(R*L) := rfl
  have hh : p.h=L := rfl
  have hc0 : 0≤p.c := by rw [hc]; positivity
  have hcHi : p.c≤2*L := by rw [hc,div_le_iff₀ hr]; nlinarith
  have hcLo : 3*L/2≤p.c := by rw [hc,le_div_iff₀ hr]; nlinarith [mul_le_mul_of_nonneg_left hrhi (show 0≤3*L/2 by positivity)]
  have hcSqHi : p.c^2≤4*L^2 := by nlinarith [sq_nonneg (p.c-2*L),mul_le_mul_of_nonneg_right hcHi hc0,mul_le_mul_of_nonneg_left hcHi (show 0≤2*L by positivity)]
  have hcSqLo : (9/4)*L^2≤p.c^2 := by nlinarith [mul_le_mul_of_nonneg_right hcLo hc0,mul_le_mul_of_nonneg_left hcLo (show 0≤3*L/2 by positivity)]
  have hbSq : p.b^2=p.c^2+(R-s)*4*L^3 := amplitude_square L hL0
  have hbSq' : p.b^2=p.c^2+4*L^2*(1+s) := by rw [hbSq,hdiff]; field_simp
  have hbHi : p.b^2≤12*L^2 := by rw [hbSq']; nlinarith [mul_le_mul_of_nonneg_left hs1 (sq_nonneg L)]
  have hbLo : 9*L^2≤p.b^2 := by rw [hbSq']; nlinarith [mul_le_mul_of_nonneg_left hslo (sq_nonneg L)]
  have hb0 : p.b≤0 := by change -Real.sqrt _≤0; exact neg_nonpos.mpr (Real.sqrt_nonneg _)
  have hbneg : p.b≤-3*L := by
    by_contra! h
    have h1 : 0<3*L+p.b := by linarith
    have h2 : 0<3*L-p.b := by linarith
    have hprod := mul_pos h1 h2
    nlinarith
  have hg0 : p.g≤0 := by rw [hg]; exact div_nonpos_of_nonpos_of_nonneg hb0 (by positivity)
  have hgneg : p.g≤-(14/5) := by
    rw [hg,div_le_iff₀ (show 0<R*L by positivity)]
    nlinarith [mul_le_mul_of_nonneg_right hrhi hL0.le]
  have hgSq : p.g^2≤12 := by
    rw [hg,div_pow,div_le_iff₀ (show 0<(R*L)^2 by positivity)]
    have hRL : L≤R*L := by nlinarith
    have hRL2 := pow_le_pow_left₀ hL0.le hRL 2
    linarith
  have hZlo : 16*L^4≤Z p := by unfold Z; rw [he]; nlinarith [sq_nonneg p.a,sq_nonneg p.b,sq_nonneg p.c,sq_nonneg p.d,sq_nonneg p.f,sq_nonneg p.g,sq_nonneg p.h]
  have hZhi : Z p≤64*L^4 := by
    unfold Z; rw [ha,hd,he,hf,hh]
    have hL2 : 1≤L^2 := by nlinarith
    have hL4 : L^2≤L^4 := by nlinarith [mul_le_mul_of_nonneg_left hL2 (sq_nonneg L)]
    nlinarith
  refine ⟨hZlo,hZhi,ht0,ht16,hqgap,?_⟩
  rw [source_ac_rayleigh_formula]
  change p.a^2+p.f^2+p.c^2+p.h^2+2*(p.b*p.d+p.e*p.g)≤_
  rw [ha,hd,he,hf,hh]
  nlinarith [mul_le_mul_of_nonneg_left hgneg (show 0≤4*L*L by positivity),sq_nonneg (L-16)]

end Guo

#print axioms Guo.source_explicit_parameter_bounds
