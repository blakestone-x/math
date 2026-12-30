import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Sinc
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic

set_option maxHeartbeats 3000000
namespace ChebyshevEllipse
noncomputable section

def cubic (t : ℝ) : ℝ := t^3-8*t^2+23*t-33

theorem cubic_strictMono : StrictMono cubic := by
  intro a b hab
  unfold cubic
  have h : 0 < a^2+a*b+b^2-8*(a+b)+23 := by
    nlinarith [sq_nonneg (a-b), sq_nonneg (a+b-16/3 : ℝ)]
  have hs := mul_pos (sub_pos.mpr hab) h
  nlinarith

theorem positive_root_exists : ∃ r : ℝ, 9/2 < r ∧ r < 5 ∧ cubic r = 0 := by
  have hc : Continuous cubic := by unfold cubic; fun_prop
  have ha : cubic (9/2) < 0 := by norm_num [cubic]
  have hb : 0 < cubic 5 := by norm_num [cubic]
  obtain ⟨r,hr,hz⟩ := intermediate_value_Icc (show (9/2:ℝ) ≤ 5 by norm_num) hc.continuousOn
    (show (0:ℝ) ∈ Set.Icc (cubic (9/2)) (cubic 5) from ⟨ha.le,hb.le⟩)
  exact ⟨r, lt_of_le_of_ne hr.1 (by rintro rfl; linarith),
    lt_of_le_of_ne hr.2 (by rintro rfl; linarith), hz⟩

theorem root_factor_identity (r : ℝ) (hr : cubic r = 0) (hn : 0 < r) :
    33/r = r^2-8*r+23 := by
  apply (div_eq_iff (ne_of_gt hn)).2
  unfold cubic at hr
  nlinarith

theorem nonzero_remainder (r : ℝ) (h : 9/2 < r) :
    0 < 251*r^2-1208*r+462 := by
  have h1 : 0 < r-9/2 := by linarith
  nlinarith [sq_nonneg (r-9/2)]

theorem no_squared_relation (r : ℝ) (hr : cubic r = 0) (h : 9/2 < r) :
    r*(4*r+(r-1)*(8-r))^2 ≠ 132*(1+r)^2 := by
  intro he
  have hid :
      r*(4*r+(r-1)*(8-r))^2-132*(1+r)^2 =
      (r^2-18*r+18)*cubic r + (251*r^2-1208*r+462) := by
    unfold cubic
    ring
  rw [hr] at hid
  linarith [nonzero_remainder r h]

def conic (a b c d e f x y : ℝ) : ℝ := a*x^2 + b*x*y + c*y^2 + d*x + e*y + f

theorem arbitrary_conic_obstruction (r u s x y t : ℝ)
    (hr : cubic r = 0) (hrl : 9/2 < r)
    (ht : 0 < t) (htsq : t^2 = r)
    (hx : 0 < x) (hy : 0 < y) (hs : s^2 = 33/r)
    (hu : u = (8-r)/2) (hxx : x^2 = (s+u)/2) (hyy : y^2 = (s-u)/2)
    (a b c d e f : ℝ)
    (h1 : conic a b c d e f t 0 = 0)
    (h2 : conic a b c d e f (-t) 0 = 0)
    (h3 : conic a b c d e f 0 1 = 0)
    (h4 : conic a b c d e f 0 (-1) = 0)
    (h5 : conic a b c d e f x y = 0)
    (h6 : conic a b c d e f (-x) y = 0) :
    a=0 ∧ b=0 ∧ c=0 ∧ d=0 ∧ e=0 ∧ f=0 := by
  simp only [conic] at h1 h2 h3 h4 h5 h6
  have hdprod : d*t=0 := by nlinarith only [h1,h2]
  have hd : d=0 := (mul_eq_zero.mp hdprod).resolve_right (ne_of_gt ht)
  have he : e=0 := by nlinarith only [h3,h4]
  have ha : a*r + f=0 := by rw [hd] at h1; simp at h1; rwa [htsq] at h1
  have hc : c+f=0 := by nlinarith only [h3,h4]
  rw [hd,he] at h5 h6
  have hbprod : b*x*y=0 := by nlinarith only [h5,h6]
  have hb : b=0 := ((mul_eq_zero.mp hbprod).resolve_right (ne_of_gt hy) |> mul_eq_zero.mp).resolve_right (ne_of_gt hx)
  rw [hb] at h5
  have hac : c=a*r := by linarith only [hc,ha]
  have haf : f= -a*r := by linarith only [ha]
  have hg : a*(x^2+r*y^2-r)=0 := by rw [hac,haf] at h5; nlinarith only [h5]
  have ha0 : a=0 := by
    by_contra hn
    have hxy := (mul_eq_zero.mp hg).resolve_left hn
    rw [hxx,hyy] at hxy
    have hrel : s*(1+r) = 2*r+(r-1)*u := by nlinarith only [hxy]
    rw [hu] at hrel
    have hrel2 : 2*s*(1+r)=4*r+(r-1)*(8-r) := by nlinarith only [hrel]
    have hs' : r*s^2=33 := by
      have hh := (eq_div_iff (show r≠0 by linarith)).mp hs
      nlinarith only [hh]
    apply no_squared_relation r hr hrl
    calc
      _ = r*(2*s*(1+r))^2 := by rw [← hrel2]
      _ = 4*(r*s^2)*(1+r)^2 := by ring
      _ = _ := by rw [hs']; ring
  exact ⟨ha0,hb,by simp [hac,ha0],hd,he,by simp [haf,ha0]⟩

def pathPoly : ℕ → ℂ → ℂ
  | 0, _ => 1
  | 1, z => -z
  | n+2, z => -z*pathPoly (n+1) z-pathPoly n z

def fib : ℕ → ℕ
  | 0 => 0
  | 1 => 1
  | n+2 => fib (n+1) + fib n

theorem path8_factor (z : ℂ) :
    pathPoly 8 z - (fib 9 : ℂ) = (z^2+1)*(z^6-8*z^4+23*z^2-33) := by
  norm_num [pathPoly,fib]
  ring

theorem n8_actual_no_conic :
    ∀ a b c d e f : ℝ,
      (∀ z : ℂ, pathPoly 8 z = (fib 9 : ℂ) → conic a b c d e f z.re z.im=0) →
      a=0 ∧ b=0 ∧ c=0 ∧ d=0 ∧ e=0 ∧ f=0 := by
  intro a b c d e f h
  obtain ⟨r,hrl,hru,hr⟩ := positive_root_exists
  have hrp : 0 < r := by linarith
  let u := (8-r)/2
  let s := Real.sqrt (33/r)
  have hs : s^2 = 33/r := Real.sq_sqrt (by positivity)
  have hsa : 0 < s := Real.sqrt_pos.2 (by positivity)
  have hu : 0 < u := by dsimp [u]; linarith
  have hsu : u < s := by
    by_contra! hle
    have hsr : r*s^2=33 := by field_simp at hs; nlinarith only [hs]
    have hu2 : u ≤ 7/4 := by dsimp [u]; linarith
    have hss : s^2 ≤ (7/4:ℝ)^2 := by
      exact pow_le_pow_left₀ hsa.le (hle.trans hu2) 2
    have hprod := mul_le_mul_of_nonneg_left hss hrp.le
    nlinarith only [hprod,hsr,hru]
  let t := Real.sqrt r
  let x := Real.sqrt ((s+u)/2)
  let y := Real.sqrt ((s-u)/2)
  have ht : 0 < t := Real.sqrt_pos.2 hrp
  have htsq : t^2=r := Real.sq_sqrt hrp.le
  have hx : 0 < x := Real.sqrt_pos.2 (by linarith)
  have hy : 0 < y := Real.sqrt_pos.2 (by linarith)
  have hxx : x^2=(s+u)/2 := Real.sq_sqrt (by linarith)
  have hyy : y^2=(s-u)/2 := Real.sq_sqrt (by linarith)
  have hrealroot (z : ℂ) (hz : z^2=(r:ℂ)) : pathPoly 8 z = (fib 9:ℂ) := by
    have hc : (r:ℂ)^3-8*(r:ℂ)^2+23*(r:ℂ)-33=0 := by
      exact_mod_cast hr
    have hpow : z^6-8*z^4+23*z^2-33=0 := by
      calc
        _ = (z^2)^3-8*(z^2)^2+23*z^2-33 := by ring
        _ = 0 := by rw [hz]; exact hc
    have hf := path8_factor z
    rw [hpow,mul_zero] at hf
    exact sub_eq_zero.mp hf
  have himroot (z : ℂ) (hz : z^2+1=0) : pathPoly 8 z = (fib 9:ℂ) := by
    have hf := path8_factor z
    rw [hz,zero_mul] at hf
    exact sub_eq_zero.mp hf
  have hquadroot (xx : ℝ) (hqx : xx^2=x^2) : pathPoly 8 ⟨xx,y⟩ = (fib 9:ℂ) := by
    let z : ℂ := ⟨xx,y⟩
    let w := z^2
    have hwr : w.re=u := by
      dsimp [w,z]; simp [pow_two,Complex.mul_re]
      linarith [hqx,hxx,hyy]
    have hwi : w.im=2*xx*y := by dsimp [w,z]; simp [pow_two,Complex.mul_im]; ring
    have hnorm : w.re^2+w.im^2 = s^2 := by
      rw [hwr,hwi]
      calc
        _ = u^2+4*xx^2*y^2 := by ring
        _ = s^2 := by rw [hqx,hxx,hyy]; ring
    have hq : w^2 - (2*(u:ℂ))*w + (s^2:ℝ) = 0 := by
      apply Complex.ext
      · simp [pow_two,Complex.mul_re,Complex.mul_im,hwr]
        rw [hwr] at hnorm
        nlinarith only [hnorm]
      · simp [pow_two,Complex.mul_re,Complex.mul_im,hwr]
        ring
    have hfactor : w^3-8*w^2+23*w-33 =
        (w-(r:ℂ))*(w^2-2*(u:ℂ)*w+(s^2:ℝ)) := by
      have hs' : s^2=r^2-8*r+23 := hs.trans (root_factor_identity r hr hrp)
      have hmul : r*s^2=33 := by field_simp at hs; nlinarith
      have hu' : 2*(u:ℂ) = 8-(r:ℂ) := by
        have : 2*u=8-r := by dsimp [u]; ring
        exact_mod_cast this
      have hs'' : (s^2:ℝ) = ((r:ℂ)^2-8*(r:ℂ)+23) := by exact_mod_cast hs'
      have hc : (r:ℂ)^3-8*(r:ℂ)^2+23*(r:ℂ)-33=0 := by exact_mod_cast hr
      rw [hu',hs'']
      linear_combination hc
    have hf := path8_factor z
    have hz : z^6-8*z^4+23*z^2-33=0 := by
      calc
        _ = w^3-8*w^2+23*w-33 := by dsimp [w]; ring
        _ = 0 := by rw [hfactor,hq,mul_zero]
    rw [hz,mul_zero] at hf
    exact sub_eq_zero.mp hf
  apply arbitrary_conic_obstruction r u s x y t hr hrl ht htsq hx hy hs rfl hxx hyy a b c d e f
  · have htr : ((t:ℂ)^2)=(r:ℂ) := by exact_mod_cast htsq
    simpa using h (t:ℂ) (hrealroot _ htr)
  · have htr : ((-(t:ℂ))^2)=(r:ℂ) := by rw [neg_sq]; exact_mod_cast htsq
    simpa using h (-(t:ℂ)) (hrealroot _ htr)
  · simpa using h Complex.I (himroot _ (by rw [Complex.I_sq]; norm_num))
  · simpa using h (-Complex.I) (himroot _ (by rw [neg_sq,Complex.I_sq]; norm_num))
  · exact h ⟨x,y⟩ (hquadroot x rfl)
  · exact h ⟨-x,y⟩ (hquadroot (-x) (by ring))

open Filter
open scoped Topology BigOperators

theorem sin_nat_bound (m : ℕ) (t : ℝ) : |Real.sin ((m:ℝ)*t)| ≤ m*|Real.sin t| := by
  induction m with
  | zero => simp
  | succ m ih =>
    push_cast
    rw [add_mul,one_mul,Real.sin_add]
    calc
      _ ≤ |Real.sin ((m:ℝ)*t)*Real.cos t| + |Real.cos ((m:ℝ)*t)*Real.sin t| := abs_add_le _ _
      _ ≤ (m:ℝ)*|Real.sin t|+|Real.sin t| := by
        rw [abs_mul,abs_mul]
        have h1 := mul_le_mul_of_nonneg_left (Real.abs_cos_le_one t) (abs_nonneg (Real.sin ((m:ℝ)*t)))
        have h2 := mul_le_mul_of_nonneg_right (Real.abs_cos_le_one ((m:ℝ)*t)) (abs_nonneg (Real.sin t))
        linarith
      _ = _ := by ring

theorem phase_sine_iff (m : ℕ) (hm : 0 < m) (A B : ℝ) (hB : 0 < B) :
    (∀ t : ℝ, B*Real.sin ((m:ℝ)*t)^2 ≤ A*Real.sin t^2) ↔ B*(m:ℝ)^2 ≤ A := by
  constructor
  · intro h
    have hm' : (0:ℝ) < m := by exact_mod_cast hm
    let g : ℝ → ℝ := fun t => B*((m:ℝ)*Real.sinc ((m:ℝ)*t))^2-A*(Real.sinc t)^2
    have hg : Continuous g := by dsimp [g]; fun_prop
    have hlim : Tendsto g (𝓝[≠] (0:ℝ)) (𝓝 (g 0)) :=
      hg.continuousAt.continuousWithinAt.tendsto
    have hle : ∀ᶠ t in 𝓝[≠] (0:ℝ), g t ≤ 0 := by
      filter_upwards [self_mem_nhdsWithin (a := (0:ℝ)) (s := ({0}ᶜ : Set ℝ))] with t ht
      have ht' : t ≠ 0 := by simpa using ht
      have hmt : (m:ℝ)*t≠0 := mul_ne_zero (ne_of_gt hm') ht'
      dsimp [g]
      rw [Real.sinc_of_ne_zero hmt, Real.sinc_of_ne_zero ht']
      have he : (m:ℝ)*(Real.sin ((m:ℝ)*t)/((m:ℝ)*t)) = Real.sin ((m:ℝ)*t)/t := by field_simp
      rw [he,div_pow,div_pow,← mul_div_assoc,← mul_div_assoc,← sub_div]
      exact div_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr (h t)) (sq_nonneg t)
    have hh := le_of_tendsto hlim hle
    simpa [g] using (sub_nonpos.mp (show B*((m:ℝ)*Real.sinc ((m:ℝ)*0))^2-A*(Real.sinc 0)^2 ≤ 0 from hh))
  · intro hmB t
    have hb := sin_nat_bound m t
    have hsq := pow_le_pow_left₀ (abs_nonneg _) hb 2
    rw [sq_abs,mul_pow,sq_abs] at hsq
    calc
      _ ≤ B*((m:ℝ)^2*Real.sin t^2) := mul_le_mul_of_nonneg_left hsq hB.le
      _ = (B*(m:ℝ)^2)*Real.sin t^2 := by ring
      _ ≤ _ := mul_le_mul_of_nonneg_right hmB (sq_nonneg _)

theorem shifted_ratio_iff (m : ℕ) (hm : 0 < m) (A B : ℝ) (hB : 1 < B) :
    (∀ t : ℝ, A/B ≤ (A-Real.sin ((m:ℝ)*t)^2)/(B-Real.sin t^2)) ↔
    B*(m:ℝ)^2 ≤ A := by
  rw [← phase_sine_iff m hm A B (by linarith)]
  have hb : 0 < B := by linarith
  have hden (t : ℝ) : 0 < B-Real.sin t^2 := by nlinarith [Real.sin_sq_add_cos_sq t, sq_nonneg (Real.cos t)]
  constructor <;> intro h t
  · have hh := h t
    rw [div_le_div_iff₀ hb (hden t)] at hh
    nlinarith
  · rw [div_le_div_iff₀ hb (hden t)]
    nlinarith [h t]

def radialFactor (q u a : ℝ) : ℝ := q^2-1+u^2-2*a*q*u+a^2

theorem radialFactor_strict (q r u a : ℝ) (hq : 1 ≤ q) (hr : q < r)
    (hu : |u| ≤ 1) (ha : |a| < 1) :
    radialFactor q u a < radialFactor r u a := by
  have hh : a*u < 1 := by
    have hab : |a*u| < 1 := by
      rw [abs_mul]
      calc
        _ ≤ |a| * 1 := mul_le_mul_of_nonneg_left hu (abs_nonneg a)
        _ < 1 := by simpa using ha
    exact (le_abs_self _).trans_lt hab
  have hmul := mul_pos (sub_pos.mpr hr) (show 0 < r+q-2*a*u by linarith)
  unfold radialFactor
  nlinarith

theorem radialFactor_nonneg (q u a : ℝ) (hq : 1 ≤ q)
    (hu : |u| ≤ 1) : 0 ≤ radialFactor q u a := by
  have hu' := abs_le.mp hu
  have h : 0 ≤ 1-u^2 := by nlinarith [mul_nonneg (show 0 ≤ 1-u by linarith) (show 0 ≤ 1+u by linarith)]
  have hq' : 0 ≤ q^2-1 := by nlinarith
  unfold radialFactor
  nlinarith [sq_nonneg (q*u-a), mul_nonneg hq' h]

theorem radial_product_strict {I : Type*} (T : Finset I) (hT : T.Nonempty)
    (a : I → ℝ) (q r u : ℝ) (hq : 1 ≤ q) (hr : q < r)
    (hu : |u| ≤ 1) (ha : ∀ i ∈ T, |a i| < 1) :
    ∏ i ∈ T, radialFactor q u (a i) < ∏ i ∈ T, radialFactor r u (a i) := by
  classical
  by_cases h : ∃ i ∈ T, radialFactor q u (a i) = 0
  · obtain ⟨i,hi,hzi⟩ := h
    have hz : ∏ i ∈ T, radialFactor q u (a i) = 0 := Finset.prod_eq_zero hi hzi
    rw [hz]
    apply Finset.prod_pos
    intro i hi
    exact (radialFactor_nonneg q u _ hq hu).trans_lt (radialFactor_strict q r u _ hq hr hu (ha i hi))
  · apply Finset.prod_lt_prod
    · intro i hi
      exact lt_of_le_of_ne (radialFactor_nonneg q u _ hq hu) (Ne.symm (fun he => h ⟨i,hi,he⟩))
    · intro i hi
      exact (radialFactor_strict q r u _ hq hr hu (ha i hi)).le
    · obtain ⟨i,hi⟩ := hT
      exact ⟨i,hi,radialFactor_strict q r u _ hq hr hu (ha i hi)⟩

def chebU : ℕ → ℂ → ℂ
  | 0, _ => 1
  | 1, z => 2*z
  | n+2, z => 2*z*chebU (n+1) z-chebU n z

theorem path_cheb (n : ℕ) (z : ℂ) : pathPoly n z = (-1:ℂ)^n * chebU n (z/2) := by
  induction n using Nat.twoStepInduction with
  | zero => simp [pathPoly,chebU]
  | one => simp [pathPoly,chebU]; ring
  | more n ih0 ih1 =>
    rw [pathPoly,chebU,ih0,ih1,pow_succ (-1:ℂ) (n+1),pow_succ (-1:ℂ) n]
    ring

theorem cheb_imaginary_fibonacci (n : ℕ) :
    chebU n (Complex.I/2) = Complex.I^n*(fib (n+1):ℂ) := by
  induction n using Nat.twoStepInduction with
  | zero => simp [chebU,fib]
  | one => norm_num [chebU,fib]; ring
  | more n ih0 ih1 =>
    rw [chebU,ih0,ih1]
    have hf : fib (n+2+1)=fib (n+1+1)+fib (n+1) := rfl
    rw [hf]
    push_cast
    rw [pow_succ Complex.I (n+1),pow_succ Complex.I n]
    have hi := Complex.I_sq
    linear_combination -(Complex.I^n * (fib (n+1):ℂ)) * hi

theorem half_sinh_cosh_five (τ : ℝ) (ht : Real.sinh τ = 1/2) :
    Real.cosh (2*τ)=3/2 ∧ Real.sinh (2*τ)=Real.cosh τ ∧
    Real.cosh (5*τ)=5*Real.cosh τ ∧ 0 ≤ Real.sinh (5*τ) := by
  let c := Real.cosh τ
  have hc : 0 < c := Real.cosh_pos τ
  have hc2 : c^2=5/4 := by
    have hh := Real.cosh_sq_sub_sinh_sq τ
    rw [ht] at hh
    nlinarith
  have hc2t : Real.cosh (2*τ)=3/2 := by rw [Real.cosh_two_mul,ht]; nlinarith
  have hs2t : Real.sinh (2*τ)=c := by rw [Real.sinh_two_mul,ht]; dsimp [c]; ring
  have hc3 : Real.cosh (3*τ)=2*c := by
    rw [show 3*τ=2*τ+τ by ring,Real.cosh_add,hc2t,hs2t,ht]
    dsimp [c]; ring
  have hs3 : Real.sinh (3*τ)=2 := by
    rw [show 3*τ=2*τ+τ by ring,Real.sinh_add,hc2t,hs2t,ht]
    change c*c+(3/2)*(1/2)=2
    nlinarith only [hc2]
  rw [show 5*τ=3*τ+2*τ by ring,Real.cosh_add,Real.sinh_add,hc3,hs3,hc2t,hs2t]
  refine ⟨rfl,rfl,by ring,?_⟩
  positivity

theorem half_sinh_all_odd (τ : ℝ) (ht : Real.sinh τ=1/2) (k : ℕ) :
    ((5+2*k:ℕ):ℝ)*Real.cosh τ ≤ Real.cosh (((5+2*k:ℕ):ℝ)*τ) ∧
    0 ≤ Real.sinh (((5+2*k:ℕ):ℝ)*τ) := by
  obtain ⟨hc2,hs2,hc5,hs5⟩ := half_sinh_cosh_five τ ht
  induction k with
  | zero => simpa [hc5] using hs5
  | succ k ih =>
    rcases ih with ⟨ihc,ihs⟩
    have he : (((5+2*(k+1):ℕ):ℝ)*τ) = (((5+2*k:ℕ):ℝ)*τ)+2*τ := by push_cast; ring
    rw [he,Real.cosh_add,Real.sinh_add,hc2,hs2]
    have hc := Real.cosh_pos τ
    have hcn := Real.cosh_pos (((5+2*k:ℕ):ℝ)*τ)
    constructor
    · have hk : (0:ℝ) ≤ k := by positivity
      have hcast : (((5+2*(k+1):ℕ):ℝ)) = 5+2*(k:ℝ)+2 := by push_cast; ring
      have hcast' : (((5+2*k:ℕ):ℝ)) = 5+2*(k:ℝ) := by push_cast; ring
      calc
        _ ≤ ((((5+2*k:ℕ):ℝ)*Real.cosh τ)*(3/2)) := by
          rw [hcast,hcast']
          nlinarith only [mul_nonneg hk hc.le,hc]
        _ ≤ Real.cosh (((5+2*k:ℕ):ℝ)*τ)*(3/2) :=
          mul_le_mul_of_nonneg_right ihc (by norm_num)
        _ ≤ _ := by linarith only [mul_nonneg ihs hc.le]
    · positivity

theorem cheb_joukowski (n : ℕ) (w : ℂ) (hw : w ≠ 0) :
    chebU n ((w+w⁻¹)/2)*(w-w⁻¹) = w^(n+1)-(w⁻¹)^(n+1) := by
  induction n using Nat.twoStepInduction with
  | zero => simp [chebU]
  | one => simp [chebU]; ring
  | more n ih0 ih1 =>
    rw [chebU]
    calc
      _ = (w+w⁻¹)*(chebU (n+1) ((w+w⁻¹)/2)*(w-w⁻¹))-
          chebU n ((w+w⁻¹)/2)*(w-w⁻¹) := by ring
      _ = (w+w⁻¹)*(w^(n+1+1)-(w⁻¹)^(n+1+1))-
          (w^(n+1)-(w⁻¹)^(n+1)) := by rw [ih0,ih1]
      _ = w^(n+2+1)-(w⁻¹)^(n+2+1) := by
        rw [show n+2+1=n+1+1+1 by omega]
        simp only [pow_succ]
        have he : w*w⁻¹=1 := mul_inv_cancel₀ hw
        linear_combination (w * w^n - w⁻¹ * (w⁻¹)^n)*he

theorem actual_radial_distance (r t a : ℝ) :
    Complex.normSq (⟨Real.cosh r*Real.cos t,Real.sinh r*Real.sin t⟩-(a:ℂ)) =
      radialFactor (Real.cosh r) (Real.cos t) a := by
  simp [Complex.normSq_apply, Complex.sub_re, Complex.sub_im,radialFactor]
  have h1 := Real.cosh_sq_sub_sinh_sq r
  have h2 := Real.sin_sq_add_cos_sq t
  calc
    _ = (Real.cosh r*Real.cos t-a)^2 +
        Real.sinh r^2*Real.sin t^2 := by ring
    _ = (Real.cosh r*Real.cos t-a)^2 +
        (Real.cosh r^2-1)*(1-Real.cos t^2) := by rw [show Real.sinh r^2=Real.cosh r^2-1 by linarith,show Real.sin t^2=1-Real.cos t^2 by linarith]
    _ = _ := by ring

end
end ChebyshevEllipse

#print axioms ChebyshevEllipse.cubic_strictMono
#print axioms ChebyshevEllipse.positive_root_exists
#print axioms ChebyshevEllipse.root_factor_identity
#print axioms ChebyshevEllipse.nonzero_remainder
#print axioms ChebyshevEllipse.no_squared_relation
#print axioms ChebyshevEllipse.arbitrary_conic_obstruction
#print axioms ChebyshevEllipse.path8_factor
#print axioms ChebyshevEllipse.n8_actual_no_conic
#print axioms ChebyshevEllipse.sin_nat_bound
#print axioms ChebyshevEllipse.phase_sine_iff
#print axioms ChebyshevEllipse.shifted_ratio_iff
#print axioms ChebyshevEllipse.radialFactor_strict
#print axioms ChebyshevEllipse.radialFactor_nonneg
#print axioms ChebyshevEllipse.radial_product_strict
#print axioms ChebyshevEllipse.path_cheb
#print axioms ChebyshevEllipse.cheb_imaginary_fibonacci
#print axioms ChebyshevEllipse.half_sinh_cosh_five
#print axioms ChebyshevEllipse.half_sinh_all_odd
#print axioms ChebyshevEllipse.cheb_joukowski
#print axioms ChebyshevEllipse.actual_radial_distance
