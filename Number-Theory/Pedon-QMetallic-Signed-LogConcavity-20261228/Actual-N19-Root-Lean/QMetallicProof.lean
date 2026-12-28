import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Topology.Instances.Nat
import Mathlib.Algebra.Polynomial.Derivative
import Mathlib.Tactic
import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.Calculus.Deriv.Polynomial
import Mathlib.Topology.MetricSpace.Contracting
open scoped BigOperators
open Polynomial

namespace QMetallic
variable {K : Type*} [CommRing K]

def R (n : ℕ) (q : K) : K := q*(∑ j∈Finset.range n,q^j)+(1+q^n)*(q-1)
def P (n : ℕ) (q : K) : K := R n q ^ 2 + 4*q
def A (y : K) : K := y^2+y+1
def B (y : K) : K := y^2-y+1
def F (n : ℕ) (y : K) : K := (-1)^n*y^(2*n)*A y+B y

theorem geom (n : ℕ) (q : K) :
    (1-q)*R n q=-q^2+3*q-1-q^n*(q^2-q+1) := by
  have h : (1-q)*(∑ j∈Finset.range n,q^j)=1-q^n := by
    linear_combination -(mul_geom_sum q n)
  unfold R
  calc
    _ = q*((1-q)*(∑ j∈Finset.range n,q^j))+(1+q^n)*(1-q)*(q-1) := by ring
    _ = _ := by rw [h]; ring

theorem neg_sq_pow (n : ℕ) (y : K) :
    (-y^2)^n=(-1)^n*y^(2*n) := by rw [← neg_one_mul, mul_pow,pow_mul]

theorem AB_identity (y : K) : A y*B y=1+y^2+y^4 := by unfold A B; ring

theorem sparse_plus (n : ℕ) (y : K) :
    (1+y^2)*(R n (-y^2)+2*y) = -B y*F n y := by
  calc
    _ = (1-(-y^2))*R n (-y^2)+(1+y^2)*2*y := by ring
    _ = _ := by rw [geom,neg_sq_pow n y]; unfold F A B; ring

theorem sparse_minus (n : ℕ) (y : K) :
    (1+y^2)*(R n (-y^2)-2*y) = -A y*F n (-y) := by
  have h:=sparse_plus n (-y)
  simpa only [neg_sq,neg_pow_two,A,B,sub_eq_add_neg,mul_neg,neg_neg] using h

theorem sparse_product (n : ℕ) (y : K) :
    (1+y^2)^2*P n (-y^2)=A y*B y*F n y*F n (-y) := by
  calc
    _ = ((1+y^2)*(R n (-y^2)+2*y))*((1+y^2)*(R n (-y^2)-2*y)) := by unfold P; ring
    _ = _ := by rw [sparse_plus,sparse_minus]; ring

theorem A_nonzero (y : ℂ) (hy : ‖y‖<1) : A y≠0 := by
  intro h
  have h3 : y^3=1 := by
    have he : y^3-1 = (y-1)*A y := by unfold A; ring
    rw [h,mul_zero] at he
    exact sub_eq_zero.mp he
  have hn := congrArg norm h3
  rw [norm_pow,norm_one] at hn
  exact (ne_of_lt (pow_lt_one₀ (norm_nonneg y) hy (by decide : 3≠0))) hn

theorem B_nonzero (y : ℂ) (hy : ‖y‖<1) : B y≠0 := by
  have h := A_nonzero (-y) (by simpa using hy)
  have he : A (-y)=B y := by unfold A B; ring
  rwa [he] at h

theorem one_sq_nonzero (y : ℂ) (hy : ‖y‖<1) : 1+y^2≠0 := by
  intro h
  have he : y^2=-1 := by linear_combination h
  have hh:=congrArg norm he
  rw [norm_pow,norm_neg,norm_one] at hh
  exact (ne_of_lt (pow_lt_one₀ (norm_nonneg y) hy (by decide : 2≠0))) hh

theorem root_equiv (n : ℕ) (y : ℂ) (hy : ‖y‖<1) :
    P n (-y^2)=0 ↔ F n y=0 ∨ F n (-y)=0 := by
  have h:=sparse_product n y
  have hA:=A_nonzero y hy
  have hB:=B_nonzero y hy
  have hC:=one_sq_nonzero y hy
  constructor
  · intro hp
    rw [hp,mul_zero] at h
    rcases mul_eq_zero.mp h.symm with hh|hh
    · rcases mul_eq_zero.mp hh with hh|hh
      · exact False.elim ((mul_ne_zero hA hB) hh)
      · exact Or.inl hh
    · exact Or.inr hh
  · intro hp
    have hz : A y*B y*F n y*F n (-y)=0 := by rcases hp with h|h <;> simp [h]
    rw [hz] at h
    exact (mul_eq_zero.mp h).resolve_left (pow_ne_zero _ hC)

theorem F_difference (n : ℕ) (y : K) :
    F n y-F n (-y)=2*y*((-1)^n*y^(2*n)-1) := by
  have he : (-y)^(2*n)=y^(2*n) := by simp [pow_mul]
  unfold F A B
  rw [he]
  ring

theorem no_opposite_roots {n : ℕ} (hn : 0<n) (y : ℂ) (hy : ‖y‖<1) :
    ¬(F n y=0 ∧ F n (-y)=0) := by
  rintro ⟨h,h'⟩
  have hy0 : y≠0 := by
    intro he; subst y
    simp [F,A,B,zero_pow (by omega : 2*n≠0)] at h
  have hd:=F_difference n y
  rw [h,h',sub_self] at hd
  have he : (-1 : ℂ)^n*y^(2*n)=1 := by
    exact sub_eq_zero.mp ((mul_eq_zero.mp hd.symm).resolve_left (mul_ne_zero (by norm_num) hy0))
  have hh:=congrArg norm he
  rw [norm_mul,norm_pow,norm_neg,norm_one,one_pow,one_mul,norm_pow] at hh
  exact (ne_of_lt (pow_lt_one₀ (norm_nonneg y) hy (by omega : 2*n≠0))) hh

theorem root_lift {n : ℕ} (_hn : 0<n) (q : ℂ) (hq : ‖q‖<1) (hP : P n q=0) :
    ∃ y : ℂ, ‖y‖<1 ∧ F n y=0 ∧ -y^2=q := by
  obtain ⟨y,hy⟩:=IsAlgClosed.exists_pow_nat_eq (-q) (n:=2) (by decide)
  have he : -y^2=q := by rw [hy,neg_neg]
  have hnorm : ‖y‖<1 := by
    have h := congrArg norm he
    rw [norm_neg,norm_pow] at h
    nlinarith [norm_nonneg y]
  have hroot := (root_equiv n y hnorm).mp (he.symm ▸ hP)
  rcases hroot with h|h
  · exact ⟨y,hnorm,h,he⟩
  · exact ⟨-y,by simpa using hnorm,h,by simpa using he⟩

theorem neg_sq_injective_roots {n : ℕ} (hn : 0<n) {x y : ℂ}
    (hx : ‖x‖<1) (hFx : F n x=0) (hFy : F n y=0)
    (he : -x^2=-y^2) : x=y := by
  have hs : x^2=y^2 := neg_injective he
  have hp : (x-y)*(x+y)=0 := by linear_combination hs
  rcases mul_eq_zero.mp hp with he'|he'
  · exact sub_eq_zero.mp he'
  · have hy : y=-x := by linear_combination he'
    exact False.elim (no_opposite_roots hn x hx ⟨hFx,hy ▸ hFy⟩)

theorem norm_image (y : ℂ) : ‖-y^2‖=‖y‖^2 := by rw [norm_neg,norm_pow]
theorem image_nonreal (y : ℂ) (hr : y.re≠0) (hi : y.im≠0) : (-y^2).im≠0 := by
  rw [Complex.neg_im,pow_two,Complex.mul_im]
  intro h
  have he : y.re*y.im=0 := by linarith
  exact (mul_ne_zero hr hi) he

variable {L : Type*} [CommRing L]
theorem map_R (f : K→+*L) (n : ℕ) (q : K) : f (R n q)=R n (f q) := by simp [R,map_sum]
theorem map_P (f : K→+*L) (n : ℕ) (q : K) : f (P n q)=P n (f q) := by simp [P,map_R,map_ofNat]
theorem map_A (f : K→+*L) (y : K) : f (A y)=A (f y) := by simp [A]
theorem map_B (f : K→+*L) (y : K) : f (B y)=B (f y) := by simp [B]
theorem map_F (f : K→+*L) (n : ℕ) (y : K) : f (F n y)=F n (f y) := by simp [F,map_A,map_B]

noncomputable def Ppoly (n : ℕ) : ℂ[X] := P n X
noncomputable def Fpoly (n : ℕ) : ℂ[X] := F n X

theorem eval_Ppoly (n : ℕ) (q : ℂ) : (Ppoly n).eval q=P n q := by
  change (evalRingHom q) (P n X)=_
  rw [map_P]; simp
theorem eval_Fpoly (n : ℕ) (y : ℂ) : (Fpoly n).eval y=F n y := by
  change (evalRingHom y) (F n X)=_
  rw [map_F]; simp
theorem comp_Ppoly (n : ℕ) (Q : ℂ[X]) : (Ppoly n).comp Q=P n Q := by
  change (compRingHom Q) (P n X)=_
  rw [map_P]; simp
theorem comp_Fpoly (n : ℕ) (Q : ℂ[X]) : (Fpoly n).comp Q=F n Q := by
  change (compRingHom Q) (F n X)=_
  rw [map_F]; simp

theorem poly_product (n : ℕ) :
    (1+X^2)^2*(Ppoly n).comp (-X^2)=
      A (X : ℂ[X])*B X*Fpoly n*(Fpoly n).comp (-X) := by
  rw [comp_Ppoly,comp_Fpoly]
  exact sparse_product n X

theorem simple_root_transfer {n : ℕ} (hn : 0<n) {y : ℂ} (hy : ‖y‖<1)
    (hF : F n y=0) (hF' : (Fpoly n).derivative.eval y≠0) :
    (Ppoly n).derivative.eval (-y^2)≠0 := by
  have hp : P n (-y^2)=0 := (root_equiv n y hy).mpr (Or.inl hF)
  have hOpp : F n (-y)≠0 := fun he=>no_opposite_roots hn y hy ⟨hF,he⟩
  have he := congrArg (fun Q : ℂ[X]=>Q.derivative.eval y) (poly_product n)
  simp only [derivative_mul,derivative_comp,eval_add,eval_mul,eval_comp,
    eval_Ppoly,eval_Fpoly,eval_neg,eval_pow,eval_X,eval_one,hF,hp,zero_add,add_zero,mul_zero,zero_mul] at he
  have hA : (A (X : ℂ[X])).eval y=A y := by simp [A]
  have hB : (B (X : ℂ[X])).eval y=B y := by simp [B]
  rw [hA,hB] at he
  intro h0
  rw [h0,mul_zero,mul_zero] at he
  exact (mul_ne_zero (mul_ne_zero (mul_ne_zero (A_nonzero y hy) (B_nonzero y hy)) hF') hOpp) he.symm

theorem F_conj (n : ℕ) (y : ℂ) : F n ((starRingEnd ℂ) y)=(starRingEnd ℂ) (F n y) :=
  (map_F (starRingEnd ℂ) n y).symm

theorem P_conj (n : ℕ) (q : ℂ) : P n ((starRingEnd ℂ) q)=(starRingEnd ℂ) (P n q) :=
  (map_P (starRingEnd ℂ) n q).symm

theorem dominant_pair_transfer {n : ℕ} (hn : 0<n) {y : ℂ}
    (hy : ‖y‖<1) (hr : y.re≠0) (hi : y.im≠0) (hF : F n y=0)
    (hmin : ∀ z : ℂ,F n z=0 → ‖z‖≤‖y‖ → z=y ∨ z=(starRingEnd ℂ) y) :
    let q := -y^2
    P n q=0 ∧ P n ((starRingEnd ℂ) q)=0 ∧ q≠(starRingEnd ℂ) q ∧
    ‖q‖<1 ∧ (∀ q' : ℂ,P n q'=0 → ‖q'‖≤‖q‖ → q'=q ∨ q'=(starRingEnd ℂ) q) := by
  dsimp
  have hp := (root_equiv n y hy).mpr (Or.inl hF)
  refine ⟨hp,by rw [P_conj,hp,map_zero],?_,?_,?_⟩
  · intro he
    exact image_nonreal y hr hi (Complex.conj_eq_iff_im.mp he.symm)
  · rw [norm_image]
    exact pow_lt_one₀ (norm_nonneg y) hy (by decide)
  · intro q' hp' hle
    have hq : ‖q'‖<1 := lt_of_le_of_lt hle (by rw [norm_image]; exact pow_lt_one₀ (norm_nonneg y) hy (by decide))
    obtain ⟨z,hzn,hFz,he⟩:=root_lift hn q' hq hp'
    have hnorm : ‖z‖≤‖y‖ := by
      rw [← he,norm_image,norm_image] at hle
      nlinarith [norm_nonneg z,norm_nonneg y]
    rcases hmin z hFz hnorm with h|h
    · exact Or.inl (by rw [← he,h])
    · exact Or.inr (by rw [← he,h,map_neg,map_pow])

section Oscillation
open Filter
open scoped Topology

theorem cosine_second_difference (x θ : ℝ) :
    Real.cos x^2-Real.cos (x-θ)*Real.cos (x+θ)=Real.sin θ^2 := by
  rw [Real.cos_sub,Real.cos_add]
  nlinarith [Real.sin_sq_add_cos_sq x,Real.sin_sq_add_cos_sq θ]

theorem mul_error {x y c d b ε : ℝ}
    (hb : 0≤b) (he : 0≤ε) (hc : |c|≤b) (hd : |d|≤b)
    (hx : |x-c|≤ε) (hy : |y-d|≤ε) :
    |x*y-c*d|≤ε*(2*b+ε) := by
  have hy' : |y|≤b+ε := by
    calc
      |y|=|(y-d)+d|:=by ring_nf
      _≤|y-d|+|d|:=abs_add_le ..
      _≤_:=by linarith
  calc
    |x*y-c*d|=|(x-c)*y+c*(y-d)|:=by ring_nf
    _≤|(x-c)*y|+|c*(y-d)|:=abs_add_le ..
    _≤ε*(b+ε)+b*ε:=by
      rw [abs_mul,abs_mul]
      exact add_le_add (mul_le_mul hx hy' (abs_nonneg _) he) (mul_le_mul hc hy (abs_nonneg _) hb)
    _=_:=by ring

theorem oscillatory_positive {κ a : ℕ→ℝ} {b θ ψ : ℝ} (hb : 0<b)
    (hθ : Real.sin θ≠0)
    (ha : ∀ n,0<n → 0<a n)
    (herr : Tendsto (fun n : ℕ=>a n*κ n-b*Real.cos ((n:ℝ)*θ+ψ)) atTop (𝓝 0))
    (hratio : Tendsto (fun n : ℕ=>a n^2/(a (n-1)*a (n+1))) atTop (𝓝 1)) :
    ∀ᶠ n : ℕ in atTop, κ n^2>κ (n-1)*κ (n+1) := by
  let p := b^2*Real.sin θ^2
  let C := 4*b+2+(b+1)^2
  have hp : 0<p := mul_pos (sq_pos_of_pos hb) (sq_pos_of_ne_zero hθ)
  have hC : 0<C := by dsimp [C]; positivity
  let ε := min 1 (p/(2*C))
  have hε : 0<ε := lt_min (by norm_num) (div_pos hp (by positivity))
  have hε1 : ε≤1 := min_le_left _ _
  have hεp : ε*C≤p/2 := by
    have h := mul_le_mul_of_nonneg_right (min_le_right 1 (p/(2*C))) hC.le
    have he : p/(2*C)*C=p/2 := by field_simp
    rw [he] at h
    exact h
  obtain ⟨N,hN⟩:=Metric.tendsto_atTop.mp herr ε hε
  obtain ⟨M,hM⟩:=Metric.tendsto_atTop.mp hratio ε hε
  refine eventually_atTop.mpr ⟨max (N+2) (M+2),fun n hn=>?_⟩
  have hn2 : 2≤n := by omega
  let u := fun k=>a k*κ k
  let c := fun k : ℕ=>b*Real.cos ((k:ℝ)*θ+ψ)
  have hc (k : ℕ) : |c k|≤b := by
    simp only [c,abs_mul,abs_of_pos hb]
    exact mul_le_of_le_one_right hb.le (Real.abs_cos_le_one _)
  have he (k : ℕ) (hk : N≤k) : |u k-c k|≤ε := by
    have hh:=hN k hk
    simpa [u,c,Real.dist_eq,sub_zero] using hh.le
  have h₁:=mul_error hb.le hε.le (hc n) (hc n) (he n (by omega)) (he n (by omega))
  have h₂:=mul_error hb.le hε.le (hc (n-1)) (hc (n+1)) (he (n-1) (by omega)) (he (n+1) (by omega))
  have hu (k : ℕ) (hk : N≤k) : |u k|≤b+1 := by
    calc
      |u k|=|(u k-c k)+c k|:=by ring_nf
      _≤|u k-c k|+|c k|:=abs_add_le ..
      _≤_:=by linarith [he k hk,hc k]
  let r := a n^2/(a (n-1)*a (n+1))
  have hr : |r-1|≤ε := by
    simpa [r,Real.dist_eq] using (hM n (by omega)).le
  have h₃ : |(r-1)*(u (n-1)*u (n+1))|≤ε*(b+1)^2 := by
    rw [abs_mul,abs_mul]
    have hprod : |u (n-1)| * |u (n+1)| ≤ (b+1)^2 := by
      rw [pow_two]
      exact mul_le_mul (hu (n-1) (by omega)) (hu (n+1) (by omega)) (abs_nonneg _) (by positivity)
    exact mul_le_mul hr hprod (mul_nonneg (abs_nonneg _) (abs_nonneg _)) hε.le
  have hcos : c n*c n-c (n-1)*c (n+1)=p := by
    have hm : ((n-1 : ℕ):ℝ)*θ+ψ=(n:ℝ)*θ+ψ-θ := by rw [Nat.cast_sub (by omega)]; push_cast; ring
    have hp' : ((n+1 : ℕ):ℝ)*θ+ψ=(n:ℝ)*θ+ψ+θ := by push_cast; ring
    dsimp [c,p]
    rw [hm,hp']
    linear_combination b^2*(cosine_second_difference ((n:ℝ)*θ+ψ) θ)
  have hbound : 2*(ε*(2*b+ε))+ε*(b+1)^2≤ε*C := by
    dsimp [C]
    nlinarith [mul_le_mul_of_nonneg_left hε1 hε.le]
  have hh : 0<u n*u n-r*(u (n-1)*u (n+1)) := by
    have e₁ := (abs_le.mp h₁).1
    have e₂ := (abs_le.mp h₂).2
    have e₃ := (abs_le.mp h₃).2
    nlinarith [hcos,hbound,hεp]
  have hscale : u n*u n-r*(u (n-1)*u (n+1)) =
      a n^2*(κ n^2-κ (n-1)*κ (n+1)) := by
    dsimp [u,r]
    field_simp [ne_of_gt (ha (n-1) (by omega)),ne_of_gt (ha (n+1) (by omega))]
  rw [hscale] at hh
  exact sub_pos.mp ((mul_pos_iff.mp hh).elim And.right (fun h=>False.elim ((not_lt_of_ge (sq_nonneg _)) h.1)))

noncomputable def normScale (ρ : ℝ) (n : ℕ) : ℝ := ρ^n*(n:ℝ)*Real.sqrt (n:ℝ)

theorem normScale_pos {ρ : ℝ} (hρ : 0<ρ) {n : ℕ} (hn : 0<n) :
    0<normScale ρ n := by
  unfold normScale
  exact mul_pos (mul_pos (pow_pos hρ _) (by exact_mod_cast hn)) (Real.sqrt_pos.2 (by exact_mod_cast hn))

theorem normScale_ratio {ρ : ℝ} (hρ : 0<ρ) {n : ℕ} (hn : 2≤n) :
    normScale ρ n^2/(normScale ρ (n-1)*normScale ρ (n+1)) =
      1/((1-((n:ℝ)⁻¹)^2)*Real.sqrt (1-((n:ℝ)⁻¹)^2)) := by
  have hN : 0<(n:ℝ) := by exact_mod_cast (by omega : 0<n)
  have hm : 0<(n:ℝ)-1 := by
    have hh : (1:ℝ)<(n:ℝ) := by exact_mod_cast (by omega : 1<n)
    linarith
  have hp : 0<(n:ℝ)+1 := by positivity
  let r : ℝ := 1-((n:ℝ)⁻¹)^2
  have hrel : r=((n:ℝ)-1)*((n:ℝ)+1)/(n:ℝ)^2 := by
    dsimp [r]; field_simp; ring
  have hsqrt : Real.sqrt r = Real.sqrt ((n:ℝ)-1)*Real.sqrt ((n:ℝ)+1)/(n:ℝ) := by
    rw [hrel,Real.sqrt_div (mul_nonneg hm.le hp.le),Real.sqrt_mul hm.le,Real.sqrt_sq hN.le]
  have hr : 0<r := by rw [hrel]; positivity
  have hpow : ρ^(n-1)*ρ^(n+1)=ρ^n*ρ^n := by
    rw [← pow_add,← pow_add]; congr 1; omega
  unfold normScale
  rw [Nat.cast_sub (by omega : 1≤n)]
  push_cast
  change (ρ^n*(n:ℝ)*Real.sqrt (n:ℝ))^2/
    ((ρ^(n-1)*((n:ℝ)-1)*Real.sqrt ((n:ℝ)-1))*(ρ^(n+1)*((n:ℝ)+1)*Real.sqrt ((n:ℝ)+1))) =
      1/(r*Real.sqrt r)
  rw [hsqrt,hrel]
  have hden : (ρ^(n-1)*((n:ℝ)-1)*Real.sqrt ((n:ℝ)-1))*(ρ^(n+1)*((n:ℝ)+1)*Real.sqrt ((n:ℝ)+1)) =
    (ρ^n*ρ^n)*(((n:ℝ)-1)*((n:ℝ)+1)*(Real.sqrt ((n:ℝ)-1)*Real.sqrt ((n:ℝ)+1))) := by
    rw [← hpow]; ring
  rw [hden]
  have hs : Real.sqrt (n:ℝ)^2=(n:ℝ) := Real.sq_sqrt hN.le
  field_simp [ne_of_gt hN,ne_of_gt hm,ne_of_gt hp,ne_of_gt (Real.sqrt_pos.2 hm),
    ne_of_gt (Real.sqrt_pos.2 hp),ne_of_gt hρ]
  nlinarith [hs]

theorem normScale_ratio_tendsto {ρ : ℝ} (hρ : 0<ρ) :
    Tendsto (fun n : ℕ=>normScale ρ n^2/(normScale ρ (n-1)*normScale ρ (n+1))) atTop (𝓝 1) := by
  have hinv : Tendsto (fun n : ℕ=>(n:ℝ)⁻¹) atTop (𝓝 0) :=
    tendsto_inv_atTop_zero.comp tendsto_natCast_atTop_atTop
  have hc : Tendsto (fun _ : ℕ=>(1:ℝ)) atTop (𝓝 1) := tendsto_const_nhds
  have h := hc.sub (hinv.pow 2)
  have hr : Tendsto (fun n : ℕ=>1-((n:ℝ)⁻¹)^2) atTop (𝓝 (1:ℝ)) := by simpa using h
  have hp : Tendsto (fun n : ℕ=>(1-((n:ℝ)⁻¹)^2)*Real.sqrt (1-((n:ℝ)⁻¹)^2)) atTop (𝓝 (1:ℝ)) :=
    by simpa using hr.mul hr.sqrt
  have hq : Tendsto (fun n : ℕ=>1/((1-((n:ℝ)⁻¹)^2)*Real.sqrt (1-((n:ℝ)⁻¹)^2))) atTop (𝓝 (1:ℝ)) :=
    by simpa only [Pi.div_apply,div_one] using hc.div hp (by norm_num : (1:ℝ)≠0)
  apply hq.congr'
  exact eventually_atTop.mpr ⟨2,fun n hn=>(normScale_ratio hρ hn).symm⟩

theorem source_oscillation_consequence {κ : ℕ→ℝ} {ρ b θ ψ : ℝ}
    (hρ : 0<ρ) (hb : 0<b) (hθ : Real.sin θ≠0)
    (h : Tendsto (fun n : ℕ=>normScale ρ n*κ n-b*Real.cos ((n:ℝ)*θ+ψ)) atTop (𝓝 0)) :
    ∀ᶠ n : ℕ in atTop, κ n^2>κ (n-1)*κ (n+1) :=
  oscillatory_positive hb hθ (fun _ hn=>normScale_pos hρ hn) h (normScale_ratio_tendsto hρ)

end Oscillation
end QMetallic


namespace MetallicN19

abbrev GI := ℤ × ℤ
def gadd (a b : GI) : GI := (a.1+b.1,a.2+b.2)
def gneg (a : GI) : GI := (-a.1,-a.2)
def gmul (a b : GI) : GI := (a.1*b.1-a.2*b.2,a.1*b.2+a.2*b.1)
def gscale (k : ℤ) (a : GI) : GI := (k*a.1,k*a.2)
def gpow (a : GI) : ℕ→GI
  | 0 => (1,0)
  | n+1=>gmul (gpow a n) a
def norm2 (a : GI) : ℤ := a.1^2+a.2^2
def D : ℤ := 1000000000000
def rad : ℤ := 100
def L : ℤ := 1000

def fpNum (c : GI) : GI :=
  gadd (gadd (gadd (gscale (-40) (gpow c 39)) (gscale (-39*D) (gpow c 38)))
    (gscale (-38*D^2) (gpow c 37))) (gadd (gscale (2*D^38) c) (-D^39,0))

def fNum (c : GI) : GI :=
  gadd (gadd (gadd (gneg (gpow c 40)) (gscale (-D) (gpow c 39)))
    (gscale (-D^2) (gpow c 38))) (gadd (gadd (gscale (D^38) (gpow c 2)) (gscale (-D^39) c)) (D^40,0))

def boundNum (j : ℤ) : ℤ :=
  2*L^38+38*37*j^36*L^2+39*38*j^37*L+40*39*j^38

def centers : List (ℤ×ℤ×ℤ) := [
  (423828618740,833752553063,937),
  (423828618740,-833752553063,937),
  (525286654034,773860524154,937),
  (525286654034,-773860524154,937),
  (648032568448,697857481955,954),
  (648032568448,-697857481955,954),
  (306296503176,911497956058,963),
  (306296503176,-911497956058,963),
  (759841704187,589364499330,963),
  (759841704187,-589364499330,963),
  (850531450938,459397642022,968),
  (850531450938,-459397642022,968),
  (917138429741,314434949698,971),
  (917138429741,-314434949698,971),
  (957831079328,159660812404,973),
  (957831079328,-159660812404,973),
  (971517295082,0,973),
  (159706615963,969354929749,984),
  (159706615963,-969354929749,984),
  (0,1000000000000,1001),
  (0,-1000000000000,1001),
  (-165472474037,1004351369408,1019),
  (-165472474037,-1004351369408,1019),
  (-1029317753850,0,1031),
  (-1015800851545,169323790696,1031),
  (-1015800851545,-169323790696,1031),
  (-975666479371,334500911110,1033),
  (-975666479371,-334500911110,1033),
  (-910194770450,491623597063,1036),
  (-910194770450,-491623597063,1036),
  (-821708171151,637350677407,1041),
  (-821708171151,-637350677407,1041),
  (-331258102459,985780380084,1041),
  (-331258102459,-985780380084,1041),
  (-714517512009,769454215762,1052),
  (-714517512009,-769454215762,1052),
  (-600474340123,884628200659,1071),
  (-600474340123,-884628200659,1071),
  (-484500694024,953106214972,1071),
  (-484500694024,-953106214972,1071)
]

def point (a : ℤ×ℤ×ℤ) : GI := (a.1,a.2.1)

def goodCenter (a : ℤ×ℤ×ℤ) : Prop :=
  let c:=point a
  let j:=a.2.2
  0<j ∧ L*rad<j*D ∧
  16*norm2 (fNum c)<rad^2*norm2 (fpNum c) ∧
  L^2*norm2 c<(j*D-L*rad)^2 ∧
  (2*rad*boundNum j*D^38)^2<norm2 (fpNum c)*L^76

def goodPair (a b : ℤ×ℤ×ℤ) : Prop :=
  a≠b → 4*rad^2<norm2 (gadd (point a) (gneg (point b)))

def goodOuter (a b : ℤ×ℤ×ℤ) : Prop :=
  norm2 (point b)<4*D^2 ∧ 8*rad*D<norm2 (point b)-norm2 (point a)

instance : DecidablePred goodCenter := fun a=>by unfold goodCenter; infer_instance
instance (a : ℤ×ℤ×ℤ) : DecidablePred (goodPair a) := fun b=>by unfold goodPair; infer_instance
instance (a : ℤ×ℤ×ℤ) : DecidablePred (goodOuter a) := fun b=>by unfold goodOuter; infer_instance

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem center_checks : ∀ a∈centers, goodCenter a := by
  have h : centers.all (fun a=>decide (goodCenter a))=true := by decide
  intro a ha
  exact of_decide_eq_true (List.all_eq_true.mp h a ha)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem pair_checks : ∀ a∈centers,∀ b∈centers,goodPair a b := by
  have h : centers.all (fun a=>centers.all (fun b=>decide (goodPair a b)))=true := by decide
  intro a ha b hb
  exact of_decide_eq_true (List.all_eq_true.mp (List.all_eq_true.mp h a ha) b hb)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem outer_checks : ∀ b∈centers.drop 2,goodOuter (centers[0]'(by decide)) b := by
  have h : (centers.drop 2).all (fun b=>decide (goodOuter (centers[0]'(by decide)) b))=true := by decide
  intro b hb
  exact of_decide_eq_true (List.all_eq_true.mp h b hb)

theorem centers_count : centers.length=40 := by decide
theorem centers_nodup : centers.Nodup := by decide
theorem first_conj :
    (centers[0]'(by decide)).1=(centers[1]'(by decide)).1 ∧
    (centers[0]'(by decide)).2.1= -(centers[1]'(by decide)).2.1 ∧
    rad^2<(centers[0]'(by decide)).1^2 ∧
    rad^2<(centers[0]'(by decide)).2.1^2 ∧
    norm2 (point (centers[0]'(by decide)))<(D-rad)^2 := by decide

open scoped BigOperators
open Polynomial QMetallic

noncomputable def gc (a : GI) : ℂ := (a.1 : ℂ)+(a.2 : ℂ)*Complex.I

theorem gc_add (a b : GI) : gc (gadd a b)=gc a+gc b := by
  simp [gc,gadd]; ring
theorem gc_neg (a : GI) : gc (gneg a)=-gc a := by simp [gc,gneg]; ring
theorem gc_mul (a b : GI) : gc (gmul a b)=gc a*gc b := by
  simp [gc,gmul]
  have h : Complex.I^2=-(1:ℂ) := Complex.I_sq
  linear_combination -((a.2:ℂ)*(b.2:ℂ))*h
theorem gc_scale (k : ℤ) (a : GI) : gc (gscale k a)=(k:ℂ)*gc a := by
  simp [gc,gscale]; ring
theorem gc_pow (c : GI) (n : ℕ) : gc (gpow c n)=gc c^n := by
  induction n with
  | zero=>simp [gc,gpow]
  | succ n ih=>simp [gpow,gc_mul,ih,pow_succ]
theorem gc_norm_sq (c : GI) : (norm2 c : ℝ)=‖gc c‖^2 := by
  rw [Complex.sq_norm]
  simp [norm2,gc,Complex.normSq_apply,pow_two,Complex.mul_re,Complex.mul_im]

noncomputable def centerValue (c : GI) : ℂ := gc c/(D:ℂ)
noncomputable def radius : ℝ := (rad:ℝ)/(D:ℝ)
noncomputable def localBound (j : ℤ) : ℝ := (j:ℝ)/(L:ℝ)

theorem exact_F19_poly :
    Fpoly 19 = -X^40-X^39-X^38+X^2-X+1 := by
  unfold Fpoly F A B
  norm_num
  ring

theorem exact_F19_eval (z : ℂ) : F 19 z= -z^40-z^39-z^38+z^2-z+1 := by
  unfold F A B
  norm_num
  ring

theorem exact_F19_deriv (z : ℂ) :
    (Fpoly 19).derivative.eval z = -40*z^39-39*z^38-38*z^37+2*z-1 := by
  rw [exact_F19_poly]
  simp [derivative_sub,derivative_neg,derivative_pow]

theorem exact_F19_deriv2 (z : ℂ) :
    (Fpoly 19).derivative.derivative.eval z =
      -(40*39)*z^38-(39*38)*z^37-(38*37)*z^36+2 := by
  rw [exact_F19_poly]
  simp [derivative_sub,derivative_neg,derivative_pow]
  ring

theorem fNum_eval (c : GI) :
    gc (fNum c)=(D:ℂ)^40*F 19 (centerValue c) := by
  let z := centerValue c
  have hD : (D:ℂ)≠0 := by norm_num [D]
  have hz : gc c=(D:ℂ)*z := by dsimp [z,centerValue]; field_simp
  change gc (fNum c)=(D:ℂ)^40*F 19 z
  simp only [fNum,gc_add,gc_neg,gc_scale,gc_pow]
  rw [hz,exact_F19_eval]
  simp only [gc,Int.cast_pow,Int.cast_neg,Int.cast_zero,zero_mul,add_zero]
  ring

theorem fpNum_eval (c : GI) :
    gc (fpNum c)=(D:ℂ)^39*(Fpoly 19).derivative.eval (centerValue c) := by
  let z := centerValue c
  have hD : (D:ℂ)≠0 := by norm_num [D]
  have hz : gc c=(D:ℂ)*z := by dsimp [z,centerValue]; field_simp
  change gc (fpNum c)=(D:ℂ)^39*(Fpoly 19).derivative.eval z
  simp only [fpNum,gc_add,gc_scale,gc_pow]
  rw [hz,exact_F19_deriv]
  simp only [gc,Int.cast_pow,Int.cast_neg,Int.cast_zero,zero_mul,add_zero]
  push_cast
  ring

theorem radius_pos : 0<radius := by norm_num [radius,rad,D]

theorem norm_center (c : GI) : ‖centerValue c‖=‖gc c‖/(D:ℝ) := by
  simp only [centerValue,norm_div]
  norm_num [D]

set_option maxRecDepth 10000 in
theorem center_residual_bound (a : ℤ×ℤ×ℤ) (h : goodCenter a) :
    4*‖F 19 (centerValue (point a))‖ < radius*‖(Fpoly 19).derivative.eval (centerValue (point a))‖ := by
  obtain ⟨hj,hj',hres,hR,hM⟩:=h
  have hh : 16*(norm2 (fNum (point a)):ℝ)<(rad:ℝ)^2*(norm2 (fpNum (point a)):ℝ) := by exact_mod_cast hres
  rw [gc_norm_sq,gc_norm_sq,fNum_eval,fpNum_eval,norm_mul,norm_mul,norm_pow,norm_pow] at hh
  have hD : ‖(D:ℂ)‖=(D:ℝ) := by norm_num [D]
  rw [hD] at hh
  have hDpos : 0<(D:ℝ) := by norm_num [D]
  have hradpos : 0<(rad:ℝ) := by norm_num [rad]
  have hnon : 0≤‖(Fpoly 19).derivative.eval (centerValue (point a))‖ := norm_nonneg _
  have h' : 4*((D:ℝ)^40*‖F 19 (centerValue (point a))‖) <
      (rad:ℝ)*((D:ℝ)^39*‖(Fpoly 19).derivative.eval (centerValue (point a))‖) := by
    by_contra hn
    have hl := mul_self_le_mul_self (by positivity : 0≤(rad:ℝ)*((D:ℝ)^39*‖(Fpoly 19).derivative.eval (centerValue (point a))‖)) (le_of_not_gt hn)
    nlinarith
  have hmul : (D:ℝ)^39*(4*(D:ℝ)*‖F 19 (centerValue (point a))‖) <
      (D:ℝ)^39*((rad:ℝ)*‖(Fpoly 19).derivative.eval (centerValue (point a))‖) := by
    convert h' using 1 <;> ring
  have hh' : 4*(D:ℝ)*‖F 19 (centerValue (point a))‖ <
      (rad:ℝ)*‖(Fpoly 19).derivative.eval (centerValue (point a))‖ := by
    by_contra hn
    exact (not_lt_of_ge (mul_le_mul_of_nonneg_left (le_of_not_gt hn) (pow_nonneg hDpos.le 39))) hmul
  unfold radius
  rw [div_mul_eq_mul_div]
  apply (lt_div_iff₀ hDpos).2
  convert hh' using 1; ring

set_option maxRecDepth 10000 in
theorem center_local_bound (a : ℤ×ℤ×ℤ) (h : goodCenter a) :
    ‖centerValue (point a)‖+radius<localBound a.2.2 := by
  obtain ⟨hj,hj',hres,hR,hM⟩:=h
  have hh : (L:ℝ)^2*(norm2 (point a):ℝ)<((a.2.2:ℝ)*(D:ℝ)-(L:ℝ)*(rad:ℝ))^2 := by exact_mod_cast hR
  have hp : 0<(a.2.2:ℝ)*(D:ℝ)-(L:ℝ)*(rad:ℝ) := sub_pos.mpr (by exact_mod_cast hj')
  rw [gc_norm_sq] at hh
  have he : (L:ℝ)*‖gc (point a)‖ < (a.2.2:ℝ)*(D:ℝ)-(L:ℝ)*(rad:ℝ) := by
    by_contra hn
    have hl:=mul_self_le_mul_self hp.le (le_of_not_gt hn)
    nlinarith
  rw [norm_center]
  have hDpos : 0<(D:ℝ) := by norm_num [D]
  have hLpos : 0<(L:ℝ) := by norm_num [L]
  unfold radius localBound
  rw [← add_div]
  apply (div_lt_div_iff₀ hDpos hLpos).2
  linarith

set_option maxRecDepth 10000 in
theorem center_deriv_bound (a : ℤ×ℤ×ℤ) (h : goodCenter a) :
    radius*((boundNum a.2.2 : ℝ)/(L:ℝ)^38) <
      ‖(Fpoly 19).derivative.eval (centerValue (point a))‖/2 := by
  obtain ⟨hj,hj',hres,hR,hM⟩:=h
  have hh : (2*(rad:ℝ)*(boundNum a.2.2:ℝ)*(D:ℝ)^38)^2 <
      (norm2 (fpNum (point a)):ℝ)*(L:ℝ)^76 := by exact_mod_cast hM
  rw [gc_norm_sq,fpNum_eval,norm_mul,norm_pow] at hh
  have hD : ‖(D:ℂ)‖=(D:ℝ) := by norm_num [D]
  rw [hD] at hh
  have hjreal : 0<(a.2.2:ℝ) := by exact_mod_cast hj
  have hMpos : 0≤(boundNum a.2.2:ℝ) := by
    simp only [boundNum,Int.cast_add,Int.cast_mul,Int.cast_pow,Int.cast_ofNat]
    norm_num [L]
    positivity
  have hDpos : 0<(D:ℝ) := by norm_num [D]
  have hLpos : 0<(L:ℝ) := by norm_num [L]
  have he : 2*(rad:ℝ)*(boundNum a.2.2:ℝ)*(D:ℝ)^38 <
      (D:ℝ)^39*‖(Fpoly 19).derivative.eval (centerValue (point a))‖*(L:ℝ)^38 := by
    by_contra hn
    have hh' := mul_self_le_mul_self (by positivity : 0≤(D:ℝ)^39*‖(Fpoly 19).derivative.eval (centerValue (point a))‖*(L:ℝ)^38) (le_of_not_gt hn)
    nlinarith
  have hmul : (D:ℝ)^38*(2*(rad:ℝ)*(boundNum a.2.2:ℝ)) <
      (D:ℝ)^38*((D:ℝ)*‖(Fpoly 19).derivative.eval (centerValue (point a))‖*(L:ℝ)^38) := by
    convert he using 1 <;> ring
  have hh' : 2*(rad:ℝ)*(boundNum a.2.2:ℝ) <
      (D:ℝ)*‖(Fpoly 19).derivative.eval (centerValue (point a))‖*(L:ℝ)^38 := by
    by_contra hn
    exact (not_lt_of_ge (mul_le_mul_of_nonneg_left (le_of_not_gt hn) (pow_nonneg hDpos.le 38))) hmul
  unfold radius
  rw [div_mul_div_comm]
  apply (div_lt_div_iff₀ (mul_pos hDpos (pow_pos hLpos 38)) (by norm_num : 0<(2:ℝ))).2
  convert hh' using 1 <;> ring

theorem deriv2_bound {z : ℂ} {j : ℤ} (_hj : 0<j) (hz : ‖z‖≤localBound j) :
    ‖(Fpoly 19).derivative.derivative.eval z‖≤(boundNum j:ℝ)/(L:ℝ)^38 := by
  rw [exact_F19_deriv2]
  calc
    _ ≤ ‖-(40*39:ℂ)*z^38-(39*38:ℂ)*z^37-(38*37:ℂ)*z^36‖+‖(2:ℂ)‖ := norm_add_le _ _
    _ ≤ ‖-(40*39:ℂ)*z^38-(39*38:ℂ)*z^37‖+‖(38*37:ℂ)*z^36‖+‖(2:ℂ)‖ := by
      gcongr; exact norm_sub_le _ _
    _ ≤ ‖-(40*39:ℂ)*z^38‖+‖(39*38:ℂ)*z^37‖+‖(38*37:ℂ)*z^36‖+‖(2:ℂ)‖ := by
      gcongr; exact norm_sub_le _ _
    _ = 1560*‖z‖^38+1482*‖z‖^37+1406*‖z‖^36+2 := by
      simp [norm_pow,norm_neg]; norm_num
    _ ≤ 1560*(localBound j)^38+1482*(localBound j)^37+1406*(localBound j)^36+2 := by
      gcongr
    _ = _ := by
      simp only [localBound,boundNum,Int.cast_add,Int.cast_mul,Int.cast_pow,Int.cast_ofNat]
      field_simp [show (L:ℝ)≠0 by norm_num [L]]
      ring

open Metric Set
theorem polynomial_disk_root (p : ℂ[X]) (c : ℂ) (r M : ℝ)
    (hr : 0<r) (hM0 : 0≤M)
    (hres : 4*‖p.eval c‖<r*‖p.derivative.eval c‖)
    (hder : r*M<‖p.derivative.eval c‖/2)
    (hbound : ∀ z∈closedBall c r, ‖p.derivative.derivative.eval z‖≤M) :
    ∃ z∈closedBall c r, p.eval z=0 ∧ p.derivative.eval z≠0 ∧
      ∀ w∈closedBall c r,p.eval w=0→w=z := by
  let d := p.derivative.eval c
  have hd : 0<‖d‖ := by nlinarith [norm_nonneg (p.eval c)]
  have hd0 : d≠0 := norm_pos_iff.mp hd
  have hc : c∈closedBall c r := mem_closedBall_self hr.le
  have hdiff (z : ℂ) (hz : z∈closedBall c r) :
      ‖p.derivative.eval z-d‖≤M*r := by
    have he := Convex.norm_image_sub_le_of_norm_hasDerivWithin_le
      (fun x _=> (p.derivative.hasDerivAt x).hasDerivWithinAt) hbound
      (convex_closedBall c r) hc hz
    exact he.trans (mul_le_mul_of_nonneg_left (by simpa [mem_closedBall,dist_eq_norm] using hz) hM0)
  let T := fun z : ℂ=>z-p.eval z/d
  have hTd (z : ℂ) : HasDerivAt T (1-p.derivative.eval z/d) z :=
    (hasDerivAt_id z).sub ((p.hasDerivAt z).div_const d)
  have hTbound (z : ℂ) (hz : z∈closedBall c r) : ‖1-p.derivative.eval z/d‖≤1/2 := by
    have he : 1-p.derivative.eval z/d=(d-p.derivative.eval z)/d := by field_simp
    rw [he,norm_div,norm_sub_rev]
    apply (div_le_iff₀ hd).2
    have h := hdiff z hz
    dsimp [d] at *
    linarith
  have hLip (z w : ℂ) (hz : z∈closedBall c r) (hw : w∈closedBall c r) :
      ‖T z-T w‖≤(1/2)*‖z-w‖ :=
    Convex.norm_image_sub_le_of_norm_hasDerivWithin_le
      (fun x _=>(hTd x).hasDerivWithinAt) hTbound (convex_closedBall c r) hw hz
  have hTc : ‖T c-c‖<r/4 := by
    have he : T c-c=-(p.eval c/d) := by dsimp [T]; ring
    rw [he,norm_neg,norm_div]
    apply (div_lt_iff₀ hd).2
    linarith
  have hMap : MapsTo T (closedBall c r) (closedBall c r) := by
    intro z hz
    rw [mem_closedBall,dist_eq_norm] at hz ⊢
    calc
      ‖T z-c‖=‖(T z-T c)+(T c-c)‖:=by ring_nf
      _≤‖T z-T c‖+‖T c-c‖:=norm_add_le _ _
      _≤(1/2)*r+r/4:=by linarith [hLip z c (mem_closedBall.mpr (by rwa [dist_eq_norm])) hc]
      _≤r:=by linarith
  let k : NNReal := 1/2
  have hcontract : ContractingWith k (hMap.restrict T (closedBall c r) (closedBall c r)) := by
    refine ⟨by norm_num [k],LipschitzWith.of_dist_le_mul ?_⟩
    intro z w
    change dist (T z.val) (T w.val) ≤ (k:ℝ)*dist z.val w.val
    simpa [dist_eq_norm,k] using hLip z.val w.val z.property w.property
  obtain ⟨z,hz,hfix,_,_⟩:=ContractingWith.exists_fixedPoint' isClosed_closedBall.isComplete hMap hcontract hc (edist_ne_top _ _)
  have hz0 : p.eval z=0 := by
    have hz' : T z=z:=hfix
    dsimp [T] at hz'
    have hdiv : p.eval z/d=0 := by linear_combination -hz'
    exact (div_eq_zero_iff.mp hdiv).resolve_right hd0
  have hdz : p.derivative.eval z≠0 := by
    intro he
    have h := hdiff z hz
    rw [he,zero_sub,norm_neg] at h
    dsimp [d] at *
    linarith
  refine ⟨z,hz,hz0,hdz,?_⟩
  intro w hw hw0
  have hl := hLip w z hw hz
  simp [T,hw0,hz0] at hl
  exact sub_eq_zero.mp (norm_eq_zero.mp (by linarith [norm_nonneg (w-z)] : ‖w-z‖=0))

theorem n19_disk_root (a : ℤ×ℤ×ℤ) (ha : a∈centers) :
    ∃ z∈closedBall (centerValue (point a)) radius,
      F 19 z=0 ∧ (Fpoly 19).derivative.eval z≠0 ∧
      ∀ w∈closedBall (centerValue (point a)) radius,F 19 w=0→w=z := by
  have h := center_checks a ha
  have hj : 0<a.2.2 := h.1
  let M := (boundNum a.2.2:ℝ)/(L:ℝ)^38
  have hM : 0≤M := by
    have hh : 0<(a.2.2:ℝ) := by exact_mod_cast hj
    simp only [M,boundNum,Int.cast_add,Int.cast_mul,Int.cast_pow,Int.cast_ofNat]
    norm_num [L]; positivity
  have hb (z : ℂ) (hz : z∈closedBall (centerValue (point a)) radius) :
      ‖(Fpoly 19).derivative.derivative.eval z‖≤M := by
    rw [mem_closedBall,dist_eq_norm] at hz
    apply deriv2_bound hj
    calc
      ‖z‖=‖(z-centerValue (point a))+centerValue (point a)‖:=by ring_nf
      _≤‖z-centerValue (point a)‖+‖centerValue (point a)‖:=norm_add_le _ _
      _≤radius+‖centerValue (point a)‖:=by linarith
      _≤localBound a.2.2:=by linarith [center_local_bound a h]
  obtain ⟨z,hz,hzero,hder,hu⟩:=polynomial_disk_root (Fpoly 19) _ radius M radius_pos hM
    (by rw [eval_Fpoly]; exact center_residual_bound a h) (center_deriv_bound a h) hb
  exact ⟨z,hz,by simpa [eval_Fpoly] using hzero,hder,fun w hw hF=>hu w hw (by simpa [eval_Fpoly] using hF)⟩

theorem center_separation (a b : ℤ×ℤ×ℤ) (ha : a∈centers) (hb : b∈centers) (hne : a≠b) :
    2*radius<‖centerValue (point a)-centerValue (point b)‖ := by
  have hZ := pair_checks a ha b hb hne
  have h : 4*(rad:ℝ)^2<(norm2 (gadd (point a) (gneg (point b))):ℝ) := by exact_mod_cast hZ
  rw [gc_norm_sq,gc_add,gc_neg,← sub_eq_add_neg] at h
  have hp : 0<(rad:ℝ) := by norm_num [rad]
  have hd : 0<(D:ℝ) := by norm_num [D]
  have hn : 2*(rad:ℝ)<‖gc (point a)-gc (point b)‖ := by
    by_contra hn
    nlinarith [mul_self_le_mul_self (norm_nonneg (gc (point a)-gc (point b))) (le_of_not_gt hn)]
  unfold radius centerValue
  rw [← sub_div,norm_div,show ‖(D:ℂ)‖=(D:ℝ) by norm_num [D],← mul_div_assoc]
  exact div_lt_div_of_pos_right hn hd

noncomputable def rootAt (a : centers.toFinset) : ℂ :=
  Classical.choose (n19_disk_root a.val (List.mem_toFinset.mp a.property))

theorem rootAt_spec (a : centers.toFinset) :
    rootAt a∈closedBall (centerValue (point a.val)) radius ∧
    F 19 (rootAt a)=0 ∧ (Fpoly 19).derivative.eval (rootAt a)≠0 ∧
    ∀ w∈closedBall (centerValue (point a.val)) radius,F 19 w=0→w=rootAt a :=
  Classical.choose_spec (n19_disk_root a.val (List.mem_toFinset.mp a.property))

theorem rootAt_injective : Function.Injective rootAt := by
  intro a b hr
  by_contra hn
  have hs:=center_separation a.val b.val (List.mem_toFinset.mp a.property) (List.mem_toFinset.mp b.property)
    (fun h=>hn (Subtype.ext h))
  have ha := (rootAt_spec a).1
  have hb := (rootAt_spec b).1
  rw [mem_closedBall,dist_eq_norm] at ha hb
  rw [← hr] at hb
  have hh : ‖centerValue (point a.val)-centerValue (point b.val)‖ =
      ‖(centerValue (point a.val)-rootAt a)+(rootAt a-centerValue (point b.val))‖ := by ring_nf
  rw [hh] at hs
  have ht := norm_add_le (centerValue (point a.val)-rootAt a) (rootAt a-centerValue (point b.val))
  rw [norm_sub_rev _ (rootAt a)] at ht
  linarith

theorem F19_nonzero : Fpoly 19≠0 := by
  intro h
  have hcoef:=congrArg (fun p : ℂ[X]=>p.coeff 40) h
  rw [exact_F19_poly] at hcoef
  norm_num [coeff_X_pow,coeff_one,coeff_sub,coeff_add,coeff_neg,coeff_X] at hcoef

theorem F19_degree_bound : (Fpoly 19).natDegree≤40 := by
  rw [exact_F19_poly,natDegree_le_iff_coeff_eq_zero]
  intro N hN
  simp [coeff_X,coeff_X_pow,coeff_one, show N≠40 by omega,show N≠39 by omega,show N≠38 by omega,show N≠2 by omega,show 1≠N by omega,show N≠0 by omega]

theorem root_exhaustion (z : ℂ) (hz : F 19 z=0) : ∃ a : centers.toFinset,z=rootAt a := by
  classical
  let R := Finset.univ.map ⟨rootAt,rootAt_injective⟩
  have hcard : R.card=40 := by
    simp [R,List.toFinset_card_of_nodup centers_nodup,centers_count]
  have hs : R⊆(Fpoly 19).roots.toFinset := by
    intro w hw
    obtain ⟨a,_,rfl⟩:=Finset.mem_map.mp hw
    rw [Multiset.mem_toFinset,Polynomial.mem_roots F19_nonzero]
    change (Fpoly 19).eval (rootAt a)=0
    rw [eval_Fpoly]
    exact (rootAt_spec a).2.1
  have hle : (Fpoly 19).roots.toFinset.card≤R.card := by
    rw [hcard]
    exact le_trans (Multiset.toFinset_card_le _) (le_trans (Polynomial.card_roots' _) F19_degree_bound)
  have he := Finset.eq_of_subset_of_card_le hs hle
  have hm : z∈R := by
    rw [he,Multiset.mem_toFinset,Polynomial.mem_roots F19_nonzero]
    change (Fpoly 19).eval z=0
    rw [eval_Fpoly]; exact hz
  obtain ⟨a,_,ha⟩:=Finset.mem_map.mp hm
  exact ⟨a,ha.symm⟩

theorem norm_center_sq (c : GI) : ‖centerValue c‖^2=(norm2 c:ℝ)/(D:ℝ)^2 := by
  rw [norm_center,div_pow,← gc_norm_sq]

noncomputable def firstCenter : centers.toFinset := ⟨(423828618740,833752553063,937),by decide⟩
noncomputable def secondCenter : centers.toFinset := ⟨(423828618740,-833752553063,937),by decide⟩

theorem first_center_small :
    ‖centerValue (point firstCenter.val)‖+radius<1 := by
  have h := norm_center_sq (point firstCenter.val)
  norm_num [firstCenter,point,norm2,D,radius,rad] at h ⊢
  nlinarith [norm_nonneg (centerValue (point firstCenter.val))]

theorem first_root_small : ‖rootAt firstCenter‖<1 := by
  have h := (rootAt_spec firstCenter).1
  rw [mem_closedBall,dist_eq_norm] at h
  have he : ‖rootAt firstCenter‖ = ‖(rootAt firstCenter-centerValue (point firstCenter.val))+centerValue (point firstCenter.val)‖ := by ring_nf
  rw [he]
  have hh:=norm_add_le (rootAt firstCenter-centerValue (point firstCenter.val)) (centerValue (point firstCenter.val))
  linarith [first_center_small]

theorem first_center_re : (centerValue (point firstCenter.val)).re = (423828618740:ℝ)/1000000000000 := by
  simp [firstCenter,centerValue,gc,point,D]
theorem first_center_im : (centerValue (point firstCenter.val)).im = (833752553063:ℝ)/1000000000000 := by
  simp [firstCenter,centerValue,gc,point,D]

theorem first_root_off_axes : (rootAt firstCenter).re≠0 ∧ (rootAt firstCenter).im≠0 := by
  have h := (rootAt_spec firstCenter).1
  rw [mem_closedBall,dist_eq_norm] at h
  have hre := le_trans (Complex.abs_re_le_norm (rootAt firstCenter-centerValue (point firstCenter.val))) h
  have him := le_trans (Complex.abs_im_le_norm (rootAt firstCenter-centerValue (point firstCenter.val))) h
  rw [Complex.sub_re,first_center_re] at hre
  rw [Complex.sub_im,first_center_im] at him
  norm_num [radius,rad,D] at hre him
  constructor
  · intro he; rw [he] at hre; norm_num at hre
  · intro he; rw [he] at him; norm_num at him

theorem centers_conjugate :
    centerValue (point secondCenter.val)=(starRingEnd ℂ) (centerValue (point firstCenter.val)) := by
  apply Complex.ext
  · rw [Complex.conj_re]; simp [firstCenter,secondCenter,centerValue,gc,point,D]
  · rw [Complex.conj_im]; simp [firstCenter,secondCenter,centerValue,gc,point,D,neg_div]

theorem second_root_conjugate :
    rootAt secondCenter=(starRingEnd ℂ) (rootAt firstCenter) := by
  symm
  apply (rootAt_spec secondCenter).2.2.2
  · rw [mem_closedBall,dist_eq_norm,centers_conjugate,← map_sub,Complex.norm_conj]
    simpa [dist_eq_norm] using (mem_closedBall.mp (rootAt_spec firstCenter).1)
  · rw [F_conj,(rootAt_spec firstCenter).2.1,map_zero]

theorem outer_center_modulus (b : centers.toFinset) (hb : b.val∈centers.drop 2) :
    ‖centerValue (point firstCenter.val)‖+2*radius<‖centerValue (point b.val)‖ := by
  have h:=outer_checks b.val hb
  obtain ⟨h2,hsep⟩:=h
  have hhs : 8*(rad:ℝ)*(D:ℝ)<(norm2 (point b.val):ℝ)-(norm2 (point firstCenter.val):ℝ) := by
    exact_mod_cast hsep
  have h2s : (norm2 (point b.val):ℝ)<4*(D:ℝ)^2 := by exact_mod_cast h2
  have hnormA := norm_center_sq (point firstCenter.val)
  have hnormB := norm_center_sq (point b.val)
  have hD : 0<(D:ℝ) := by norm_num [D]
  have hA : ‖centerValue (point firstCenter.val)‖<1 := by linarith [first_center_small,radius_pos]
  have he : ‖centerValue (point b.val)‖<2 := by
    -- h2s gives directly the squared modulus bound after dividing by D²
    have hh : (norm2 (point b.val):ℝ)/(D:ℝ)^2 < 4 := (div_lt_iff₀ (pow_pos hD 2)).2 h2s
    rw [← hnormB] at hh
    nlinarith [norm_nonneg (centerValue (point b.val))]
  have gap : 8*radius < ‖centerValue (point b.val)‖^2-‖centerValue (point firstCenter.val)‖^2 := by
    rw [hnormA,hnormB,← sub_div]
    apply (lt_div_iff₀ (pow_pos hD 2)).2
    unfold radius
    convert hhs using 1; field_simp
  by_contra hne
  have hle := le_of_not_gt hne
  have hsum : ‖centerValue (point b.val)‖+‖centerValue (point firstCenter.val)‖<4 := by linarith
  have hgap : 0<‖centerValue (point b.val)‖-‖centerValue (point firstCenter.val)‖ := by
    nlinarith [radius_pos,norm_nonneg (centerValue (point b.val)),norm_nonneg (centerValue (point firstCenter.val))]
  have hm := mul_le_mul (show ‖centerValue (point b.val)‖-‖centerValue (point firstCenter.val)‖≤2*radius by linarith)
    hsum.le (by positivity : 0≤‖centerValue (point b.val)‖+‖centerValue (point firstCenter.val)‖) (by linarith [radius_pos] : 0≤2*radius)
  nlinarith

theorem outer_root_modulus (b : centers.toFinset) (hb : b.val∈centers.drop 2) :
    ‖rootAt firstCenter‖<‖rootAt b‖ := by
  have ha := (rootAt_spec firstCenter).1
  have hb' := (rootAt_spec b).1
  rw [mem_closedBall,dist_eq_norm] at ha hb'
  have hh₁ : ‖rootAt firstCenter‖≤radius+‖centerValue (point firstCenter.val)‖ := by
    have he : ‖rootAt firstCenter‖=‖(rootAt firstCenter-centerValue (point firstCenter.val))+centerValue (point firstCenter.val)‖ := by ring_nf
    rw [he]
    linarith [norm_add_le (rootAt firstCenter-centerValue (point firstCenter.val)) (centerValue (point firstCenter.val))]
  have hh₂ : ‖centerValue (point b.val)‖≤radius+‖rootAt b‖ := by
    have he : ‖centerValue (point b.val)‖=‖(centerValue (point b.val)-rootAt b)+rootAt b‖ := by ring_nf
    rw [he]
    have hh := norm_add_le (centerValue (point b.val)-rootAt b) (rootAt b)
    rw [norm_sub_rev _ (rootAt b)] at hh
    linarith
  linarith [outer_center_modulus b hb]

theorem all_centers_cases (a : centers.toFinset) :
    a=firstCenter ∨ a=secondCenter ∨ a.val∈centers.drop 2 := by
  have h := List.mem_toFinset.mp a.property
  change a.val ∈ firstCenter.val :: secondCenter.val :: centers.drop 2 at h
  rw [List.mem_cons,List.mem_cons] at h
  exact h.elim (fun h=>Or.inl (Subtype.ext h)) (fun h=>h.elim (fun h=>Or.inr (Or.inl (Subtype.ext h))) (fun h=>Or.inr (Or.inr h)))

theorem n19_exact_dominant_pair :
    ∃ y : ℂ, ‖y‖<1 ∧ y.re≠0 ∧ y.im≠0 ∧ F 19 y=0 ∧
      (Fpoly 19).derivative.eval y≠0 ∧
      F 19 ((starRingEnd ℂ) y)=0 ∧ (Fpoly 19).derivative.eval ((starRingEnd ℂ) y)≠0 ∧
      ∀ z : ℂ,F 19 z=0→‖z‖≤‖y‖→z=y ∨ z=(starRingEnd ℂ) y := by
  let y := rootAt firstCenter
  refine ⟨y,first_root_small,first_root_off_axes.1,first_root_off_axes.2,
    (rootAt_spec firstCenter).2.1,(rootAt_spec firstCenter).2.2.1,?_,?_,?_⟩
  · rw [show (starRingEnd ℂ) y=rootAt secondCenter from second_root_conjugate.symm]
    exact (rootAt_spec secondCenter).2.1
  · rw [show (starRingEnd ℂ) y=rootAt secondCenter from second_root_conjugate.symm]
    exact (rootAt_spec secondCenter).2.2.1
  · intro z hz hle
    obtain ⟨a,ha⟩:=root_exhaustion z hz
    rw [ha] at hle ⊢
    rcases all_centers_cases a with h|h|h
    · exact Or.inl (h.symm ▸ rfl)
    · exact Or.inr (by rw [h,second_root_conjugate])
    · exact False.elim ((not_lt_of_ge hle) (outer_root_modulus a h))

theorem n19_discriminant_dominant_pair :
    ∃ q : ℂ, 0<‖q‖ ∧ ‖q‖<1 ∧ q.im≠0 ∧
      P 19 q=0 ∧ (Ppoly 19).derivative.eval q≠0 ∧
      P 19 ((starRingEnd ℂ) q)=0 ∧ (Ppoly 19).derivative.eval ((starRingEnd ℂ) q)≠0 ∧
      ∀ z : ℂ,P 19 z=0→‖z‖≤‖q‖→z=q ∨ z=(starRingEnd ℂ) q := by
  obtain ⟨y,hy,hre,him,hF,hF',hFc,hFc',hmin⟩:=n19_exact_dominant_pair
  obtain ⟨hP,hPc,_,hq,hPmin⟩:=dominant_pair_transfer (by decide : 0<19) hy hre him hF hmin
  have hnon := image_nonreal y hre him
  refine ⟨-y^2,norm_pos_iff.mpr (fun he=>hnon (by rw [he]; simp)),hq,hnon,hP,
    simple_root_transfer (by decide) hy hF hF',hPc,?_,hPmin⟩
  rw [map_neg,map_pow]
  exact simple_root_transfer (by decide) (by simpa using hy) hFc hFc'

end MetallicN19

#print axioms QMetallic.geom
#print axioms QMetallic.neg_sq_pow
#print axioms QMetallic.AB_identity
#print axioms QMetallic.sparse_plus
#print axioms QMetallic.sparse_minus
#print axioms QMetallic.sparse_product
#print axioms QMetallic.A_nonzero
#print axioms QMetallic.B_nonzero
#print axioms QMetallic.one_sq_nonzero
#print axioms QMetallic.root_equiv
#print axioms QMetallic.F_difference
#print axioms QMetallic.no_opposite_roots
#print axioms QMetallic.root_lift
#print axioms QMetallic.neg_sq_injective_roots
#print axioms QMetallic.norm_image
#print axioms QMetallic.image_nonreal
#print axioms QMetallic.map_R
#print axioms QMetallic.map_P
#print axioms QMetallic.map_A
#print axioms QMetallic.map_B
#print axioms QMetallic.map_F
#print axioms QMetallic.eval_Ppoly
#print axioms QMetallic.eval_Fpoly
#print axioms QMetallic.comp_Ppoly
#print axioms QMetallic.comp_Fpoly
#print axioms QMetallic.poly_product
#print axioms QMetallic.simple_root_transfer
#print axioms QMetallic.F_conj
#print axioms QMetallic.P_conj
#print axioms QMetallic.dominant_pair_transfer
#print axioms QMetallic.cosine_second_difference
#print axioms QMetallic.mul_error
#print axioms QMetallic.oscillatory_positive
#print axioms QMetallic.normScale_pos
#print axioms QMetallic.normScale_ratio
#print axioms QMetallic.normScale_ratio_tendsto
#print axioms QMetallic.source_oscillation_consequence
#print axioms MetallicN19.center_checks
#print axioms MetallicN19.pair_checks
#print axioms MetallicN19.outer_checks
#print axioms MetallicN19.centers_count
#print axioms MetallicN19.centers_nodup
#print axioms MetallicN19.first_conj
#print axioms MetallicN19.gc_add
#print axioms MetallicN19.gc_neg
#print axioms MetallicN19.gc_mul
#print axioms MetallicN19.gc_scale
#print axioms MetallicN19.gc_pow
#print axioms MetallicN19.gc_norm_sq
#print axioms MetallicN19.exact_F19_poly
#print axioms MetallicN19.exact_F19_eval
#print axioms MetallicN19.exact_F19_deriv
#print axioms MetallicN19.exact_F19_deriv2
#print axioms MetallicN19.fNum_eval
#print axioms MetallicN19.fpNum_eval
#print axioms MetallicN19.radius_pos
#print axioms MetallicN19.norm_center
#print axioms MetallicN19.center_residual_bound
#print axioms MetallicN19.center_local_bound
#print axioms MetallicN19.center_deriv_bound
#print axioms MetallicN19.deriv2_bound
#print axioms MetallicN19.polynomial_disk_root
#print axioms MetallicN19.n19_disk_root
#print axioms MetallicN19.center_separation
#print axioms MetallicN19.rootAt_spec
#print axioms MetallicN19.rootAt_injective
#print axioms MetallicN19.F19_nonzero
#print axioms MetallicN19.F19_degree_bound
#print axioms MetallicN19.root_exhaustion
#print axioms MetallicN19.norm_center_sq
#print axioms MetallicN19.first_center_small
#print axioms MetallicN19.first_root_small
#print axioms MetallicN19.first_center_re
#print axioms MetallicN19.first_center_im
#print axioms MetallicN19.first_root_off_axes
#print axioms MetallicN19.centers_conjugate
#print axioms MetallicN19.second_root_conjugate
#print axioms MetallicN19.outer_center_modulus
#print axioms MetallicN19.outer_root_modulus
#print axioms MetallicN19.all_centers_cases
#print axioms MetallicN19.n19_exact_dominant_pair
#print axioms MetallicN19.n19_discriminant_dominant_pair
