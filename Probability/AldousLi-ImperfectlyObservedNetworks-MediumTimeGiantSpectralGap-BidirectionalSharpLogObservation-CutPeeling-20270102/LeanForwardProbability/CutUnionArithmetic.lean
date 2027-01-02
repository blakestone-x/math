import DegreeProbability
noncomputable section
namespace AldousLi
open Finset
open scoped BigOperators

theorem choose_exponential_bound (n a r : ℕ) (hr : 0<r) (hra : r≤a) (han : a≤n) (T : ℝ)
    (hT : 32*Real.log (Real.exp 1*(n:ℝ)/r)≤T) :
    (n.choose a:ℝ)*Real.exp (-T*a/16)≤Real.exp (-T*a/32) := by
  let q : ℝ := (r:ℝ)/n
  have hnr : 0<n := hr.trans_le (hra.trans han)
  have hq : 0<q := by dsimp [q]; positivity
  have hchoose : (n.choose a:ℝ)*q^a≤(q+1)^n := by
    rw [add_pow]
    have hmem : a∈Finset.range (n+1) := Finset.mem_range.mpr (by omega)
    have hh := Finset.single_le_sum (f:=fun i=>q^i*(1:ℝ)^(n-i)*(n.choose i:ℝ))
      (fun i _=>by positivity) hmem
    simpa [mul_comm] using hh
  have hpow : (q+1)^n≤Real.exp (r:ℝ) := by
    have hh := pow_le_pow_left₀ (show 0≤q+1 by positivity) (Real.add_one_le_exp q) n
    rw [← Real.exp_nat_mul] at hh
    have he : (n:ℝ)*q=r := by dsimp [q]; field_simp
    rw [he] at hh
    simpa [add_comm] using hh
  have hqpow : q^a=Real.exp ((a:ℝ)*Real.log q) := by rw [Real.exp_nat_mul,Real.exp_log hq]
  rw [hqpow] at hchoose
  have hcoeff : (n.choose a:ℝ)≤Real.exp (r:ℝ)/Real.exp ((a:ℝ)*Real.log q) :=
    (le_div_iff₀ (Real.exp_pos _)).mpr (hchoose.trans hpow)
  rw [← Real.exp_sub] at hcoeff
  have hlog : Real.log (Real.exp 1*(n:ℝ)/r)=1-Real.log q := by
    rw [mul_div_assoc,Real.log_mul (Real.exp_ne_zero _) (by positivity),Real.log_exp]
    dsimp [q]
    rw [Real.log_div (by positivity) (by positivity),Real.log_div (by positivity) (by positivity)]
    ring
  rw [hlog] at hT
  calc
    _ ≤ Real.exp ((r:ℝ)-(a:ℝ)*Real.log q)*Real.exp (-T*a/16) :=
      mul_le_mul_of_nonneg_right hcoeff (Real.exp_pos _).le
    _ = Real.exp ((r:ℝ)-(a:ℝ)*Real.log q-T*a/16) := by rw [← Real.exp_add]; congr 1; ring
    _ ≤ _ := by
      apply Real.exp_le_exp.mpr
      have haR : (r:ℝ)≤a := by exact_mod_cast hra
      have ha0 : 0≤(a:ℝ) := by positivity
      nlinarith [mul_le_mul_of_nonneg_right hT ha0]

theorem large_cut_series_bound (n r : ℕ) (hr : 0<r) (hrn : 4*r≤n) (T : ℝ)
    (hT : 32*Real.log (Real.exp 1*(n:ℝ)/r)≤T) :
    ∑ a∈Finset.Ico r (n+1),(n.choose a:ℝ)*Real.exp (-T*a/16) ≤
      2*Real.exp (-T*r/32) := by
  have hsum : (∑ a∈Finset.Ico r (n+1),(n.choose a:ℝ)*Real.exp (-T*a/16))≤
      ∑ a∈Finset.Ico r (n+1),Real.exp (-T*a/32) := by
    apply Finset.sum_le_sum
    intro a ha
    exact choose_exponential_bound n a r hr (Finset.mem_Ico.mp ha).1 (Nat.lt_succ_iff.mp (Finset.mem_Ico.mp ha).2) T hT
  let q := Real.exp (-T/32)
  have hq0 : 0≤q := (Real.exp_pos _).le
  have hq : q≤1/2 := by
    have hh : -T/32≤ -Real.log (Real.exp 1*(n:ℝ)/r) := by linarith
    have h := Real.exp_le_exp.mpr hh
    have hn : 0<n := by omega
    have harg : 0<Real.exp 1*(n:ℝ)/r := by positivity
    rw [Real.exp_neg,Real.exp_log harg] at h
    change q≤_ at h
    have hrnR : (4:ℝ)*r≤n := by exact_mod_cast hrn
    have h2 : (Real.exp 1*(n:ℝ)/r)⁻¹ ≤ 1/2 := by
      rw [← one_div,div_le_iff₀ harg]
      have hrR : 0<(r:ℝ) := by exact_mod_cast hr
      have hh : (2:ℝ)≤Real.exp 1*(n:ℝ)/r := by
        rw [le_div_iff₀ hrR]
        nlinarith [Real.exp_one_gt_two]
      linarith
    exact h.trans h2
  have hgeom := geom_sum_Ico_le_of_lt_one (m:=r) (n:=n+1) hq0 (show q<1 by linarith)
  have heq (a : ℕ) : Real.exp (-T*a/32)=q^a := by dsimp [q]; rw [← Real.exp_nat_mul]; congr 1; ring
  simp_rw [heq] at hsum ⊢
  have hh : q^r/(1-q)≤2*q^r := by
    rw [div_le_iff₀ (by linarith)]
    nlinarith [pow_nonneg hq0 r]
  exact hsum.trans (hgeom.trans hh)

end AldousLi

#print axioms AldousLi.choose_exponential_bound
#print axioms AldousLi.large_cut_series_bound
