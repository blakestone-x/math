import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.MeasureTheory.Integral.IntegralEqImproper
import Mathlib.Analysis.SpecialFunctions.Pow.Deriv
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic

noncomputable section
open Set Filter MeasureTheory
open scoped Topology
namespace RoadSurface

def symEq (d μ ν a k lam : ℝ) : Prop :=
  lam=a-d*k^2 ∧ lam=μ*d*k/(ν+d*k)

def verticalNorm (μ ν φ : ℝ) (v : ℝ→ℝ) :=
  μ*φ^2+ν*∫ y in Ioi (0:ℝ), (v y)^2

def verticalQ (d μ ν a φ : ℝ) (v v' : ℝ→ℝ) :=
  ν*d*(∫ y in Ioi (0:ℝ), (v' y)^2)+ν*a*(∫ y in Ioi (0:ℝ), (v y)^2)
    +(μ*φ-ν*v 0)^2

def Profile (v v' : ℝ→ℝ) : Prop :=
  (∀ y∈Ici (0:ℝ), HasDerivAt v (v' y) y) ∧
  IntegrableOn (fun y=>(v y)^2) (Ioi 0) ∧
  IntegrableOn (fun y=>(v' y)^2) (Ioi 0) ∧
  IntegrableOn (fun y=>v y*v' y) (Ioi 0) ∧
  Tendsto v atTop (𝓝 0)

theorem profile_boundary {v v' : ℝ→ℝ} (h : Profile v v') :
    (∫ y in Ioi (0:ℝ), 2*(v y*v' y))= -(v 0)^2 := by
  obtain ⟨hd,hv,hv',hc,ht⟩ := h
  have hder (y : ℝ) (hy : y∈Ici (0:ℝ)) :
      HasDerivAt (fun x=>(v x)^2) (2*(v y*v' y)) y := by
    convert (hd y hy).pow 2 using 1
    ring
  have hint : IntegrableOn (fun y=>2*(v y*v' y)) (Ioi 0) := hc.const_mul 2
  have hlim : Tendsto (fun y => (v y)^2) atTop (𝓝 0) := by simpa using ht.pow 2
  simpa using integral_Ioi_of_hasDerivAt_of_tendsto' hder hint hlim

theorem vertical_square {v v' : ℝ→ℝ} (h : Profile v v') (k : ℝ) :
    (∫ y in Ioi (0:ℝ),(v' y+k*v y)^2) =
      (∫ y in Ioi (0:ℝ),(v' y)^2)+k^2*(∫ y in Ioi (0:ℝ),(v y)^2)-k*(v 0)^2 := by
  have hv:=h.2.1
  have hv':=h.2.2.1
  have hc:=h.2.2.2.1
  have hI : IntegrableOn (fun y=>k^2*(v y)^2) (Ioi 0) := hv.const_mul _
  have hJ : IntegrableOn (fun y=>k*(2*(v y*v' y))) (Ioi 0) := (hc.const_mul _).const_mul _
  calc
    _ = ∫ y in Ioi (0:ℝ), ((v' y)^2+k^2*(v y)^2)+k*(2*(v y*v' y)) := by
      apply integral_congr_ae
      filter_upwards [] with y
      ring
    _ = _ := by
      have hleft : IntegrableOn (fun y=>(v' y)^2+k^2*(v y)^2) (Ioi 0) := hv'.add hI
      rw [integral_add hleft hJ,integral_add hv' hI,integral_const_mul,integral_const_mul,
        profile_boundary h]
      ring

theorem symEq_bounds {d μ ν a k lam : ℝ} (hd : 0<d) (hμ : 0<μ) (hν : 0<ν) (hk : 0<k)
    (h : symEq d μ ν a k lam) : 0<lam ∧ lam<a ∧ lam<μ := by
  obtain ⟨h1,h2⟩ := h
  have hden : 0<ν+d*k := by positivity
  refine ⟨by rw [h2]; positivity,by nlinarith [mul_pos hd (sq_pos_of_pos hk)],?_⟩
  rw [h2]
  apply (div_lt_iff₀ hden).2
  nlinarith [mul_pos hμ hν]

theorem symEq_unique {d μ ν a k k' lam lam' : ℝ} (hd : 0<d) (hμ : 0<μ) (hν : 0<ν)
    (hk : 0<k) (hk' : 0<k') (h : symEq d μ ν a k lam) (h' : symEq d μ ν a k' lam') :
    k=k' ∧ lam=lam' := by
  obtain ⟨h1,h2⟩ := h
  obtain ⟨h1',h2'⟩ := h'
  have hden : 0<ν+d*k := by positivity
  have hden' : 0<ν+d*k' := by positivity
  have hmono (x y : ℝ) (hx : 0<x) (hy : 0<y) (hxy : x<y) :
      μ*d*x/(ν+d*x)<μ*d*y/(ν+d*y) := by
    apply (div_lt_div_iff₀ (by positivity) (by positivity)).2
    have hp := mul_pos (mul_pos (mul_pos hμ hd) hν) (sub_pos.mpr hxy)
    nlinarith
  have heq : k=k' := by
    rcases lt_trichotomy k k' with hh|hh|hh
    · have hinc := hmono k k' hk hk' hh
      rw [← h2,← h2'] at hinc
      have hdec := mul_pos hd (mul_pos (sub_pos.mpr hh) (add_pos hk hk'))
      nlinarith
    · exact hh
    · have hinc := hmono k' k hk' hk hh
      rw [← h2',← h2] at hinc
      have hdec := mul_pos hd (mul_pos (sub_pos.mpr hh) (add_pos hk hk'))
      nlinarith
  exact ⟨heq,by rw [h1,h1',heq]⟩

theorem symEq_exists (d μ ν a : ℝ) (hd : 0<d) (hμ : 0<μ) (hν : 0<ν) (ha : 0<a) :
    ∃ k lam, 0<k ∧ symEq d μ ν a k lam := by
  let b := Real.sqrt (a/d)
  have hb : 0<b := Real.sqrt_pos.2 (div_pos ha hd)
  have hb2 : d*b^2=a := by
    dsimp [b]
    rw [Real.sq_sqrt (by positivity),mul_div_cancel₀ _ (ne_of_gt hd)]
  let f := fun x : ℝ => (a-d*x^2)*(ν+d*x)-μ*d*x
  have hf : Continuous f := by dsimp [f]; fun_prop
  have hf0 : 0<f 0 := by dsimp [f]; simp; positivity
  have hfb : f b<0 := by dsimp [f]; rw [hb2,sub_self,zero_mul,zero_sub]; exact neg_lt_zero.mpr (by positivity)
  have hmem : (0:ℝ) ∈ Icc (f b) (f 0) := ⟨hfb.le,hf0.le⟩
  obtain ⟨k,hk,hfk⟩ := intermediate_value_Icc' hb.le hf.continuousOn hmem
  have hkpos : 0<k := by
    rcases lt_or_eq_of_le hk.1 with h|h
    · exact h
    · rw [← h] at hfk
      linarith
  refine ⟨k,a-d*k^2,hkpos,rfl,?_⟩
  apply (eq_div_iff (by positivity : ν+d*k≠0)).2
  dsimp [f] at hfk
  linarith

theorem vertical_factorization {d μ ν a k lam φ : ℝ} {v v' : ℝ→ℝ}
    (hd : 0<d) (hν : 0<ν) (hk : 0<k) (h : symEq d μ ν a k lam) (hp : Profile v v') :
    verticalQ d μ ν a φ v v' - lam*verticalNorm μ ν φ v =
      ν*d*(∫ y in Ioi (0:ℝ),(v' y+k*v y)^2)+
      ν*(ν+d*k)*(v 0-μ/(ν+d*k)*φ)^2 := by
  obtain ⟨h1,h2⟩ := h
  have hden : ν+d*k≠0 := by positivity
  rw [vertical_square hp]
  unfold verticalQ verticalNorm
  rw [show a=lam+d*k^2 by linarith,h2]
  field_simp [hden]
  ring

theorem vertical_lower {d μ ν a k lam φ : ℝ} {v v' : ℝ→ℝ}
    (hd : 0<d) (hν : 0<ν) (hk : 0<k) (h : symEq d μ ν a k lam) (hp : Profile v v') :
    lam*verticalNorm μ ν φ v ≤ verticalQ d μ ν a φ v v' := by
  have hfact := vertical_factorization hd hν hk h hp (φ:=φ)
  have hi : 0≤∫ y in Ioi (0:ℝ),(v' y+k*v y)^2 := integral_nonneg (fun _=>sq_nonneg _)
  have hp' : 0≤ν*d*(∫ y in Ioi (0:ℝ),(v' y+k*v y)^2)+ν*(ν+d*k)*(v 0-μ/(ν+d*k)*φ)^2 := by positivity
  linarith

#print axioms profile_boundary
#print axioms vertical_square
#print axioms symEq_bounds
#print axioms symEq_unique
#print axioms symEq_exists
#print axioms vertical_factorization
#print axioms vertical_lower

def profileExp (k C : ℝ) (y : ℝ) := C*Real.exp (-k*y)
def profileExpDeriv (k C : ℝ) (y : ℝ) := -k*C*Real.exp (-k*y)

theorem profile_exp_square (k C y : ℝ) :
    (profileExp k C y)^2=C^2*Real.exp (-(2*k)*y) := by
  unfold profileExp
  rw [mul_pow,pow_two (Real.exp (-k*y)),← Real.exp_add]
  congr 2
  ring

theorem exp_profile (k C : ℝ) (hk : 0<k) :
    Profile (profileExp k C) (profileExpDeriv k C) := by
  have hint : IntegrableOn (fun y : ℝ => Real.exp (-(2*k)*y)) (Ioi 0) :=
    integrableOn_exp_mul_Ioi (by linarith) 0
  have hderiv (y : ℝ) (hy : y∈Ici (0:ℝ)) :
      HasDerivAt (profileExp k C) (profileExpDeriv k C y) y := by
    unfold profileExp profileExpDeriv
    have h : HasDerivAt (fun x : ℝ => -k*x) (-k) y := by
      simpa using (hasDerivAt_id y).const_mul (-k)
    convert ((Real.hasDerivAt_exp _).comp y h).const_mul C using 1
    ring
  have hS : IntegrableOn (fun y => (profileExp k C y)^2) (Ioi 0) := by
    simp_rw [profile_exp_square]
    exact hint.const_mul _
  have hD : IntegrableOn (fun y => (profileExpDeriv k C y)^2) (Ioi 0) := by
    change IntegrableOn (fun y=>(profileExp k (-k*C) y)^2) (Ioi 0)
    simp_rw [profile_exp_square]
    exact hint.const_mul _
  have hC : IntegrableOn (fun y => profileExp k C y*profileExpDeriv k C y) (Ioi 0) := by
    have he : (fun y=>profileExp k C y*profileExpDeriv k C y)=
        fun y=> (-(k*C*C))*Real.exp (-(2*k)*y) := by
      funext y
      unfold profileExp profileExpDeriv
      rw [show -(2*k)*y=(-k*y)+(-k*y) by ring,Real.exp_add]
      ring
    rw [he]
    exact hint.const_mul _
  have ht : Tendsto (fun y : ℝ => -k*y) atTop atBot :=
    tendsto_const_nhds.neg_mul_atTop (by linarith) tendsto_id
  have hlim : Tendsto (profileExp k C) atTop (𝓝 0) := by
    change Tendsto (fun y => C*Real.exp (-k*y)) atTop (𝓝 0)
    simpa [neg_mul] using (tendsto_const_nhds (x:=C)).mul (Real.tendsto_exp_atBot.comp ht)
  exact ⟨hderiv,hS,hD,hC,hlim⟩

theorem profile_exp_norm (k C : ℝ) (hk : 0<k) :
    (∫ y in Ioi (0:ℝ), (profileExp k C y)^2)=C^2/(2*k) := by
  simp_rw [profile_exp_square]
  rw [integral_const_mul,integral_exp_mul_Ioi (by linarith)]
  simp
  ring

theorem vertical_exact {d μ ν a k lam φ : ℝ}
    (hd : 0<d) (hν : 0<ν) (hk : 0<k) (h : symEq d μ ν a k lam) :
    verticalQ d μ ν a φ (profileExp k (μ/(ν+d*k)*φ)) (profileExpDeriv k (μ/(ν+d*k)*φ)) =
      lam*verticalNorm μ ν φ (profileExp k (μ/(ν+d*k)*φ)) := by
  let C := μ/(ν+d*k)*φ
  have hP := exp_profile k C hk
  have hf := vertical_factorization hd hν hk h hP (φ:=φ)
  have hz : (fun y => (profileExpDeriv k C y+k*profileExp k C y)^2) = fun _=>0 := by
    funext y
    unfold profileExp profileExpDeriv
    ring
  rw [hz,integral_zero] at hf
  have hC : profileExp k C 0=μ/(ν+d*k)*φ := by simp [profileExp,C]
  rw [hC,sub_self] at hf
  simp at hf
  exact sub_eq_zero.mp hf

theorem exact_surface_rayleigh (d μ ν a : ℝ) (hd : 0<d) (hμ : 0<μ) (hν : 0<ν) (ha : 0<a) :
    ∃ k lam, 0<k ∧ symEq d μ ν a k lam ∧ 0<lam ∧ lam<a ∧ lam<μ ∧
      (∀ φ v v', Profile v v' → lam*verticalNorm μ ν φ v ≤ verticalQ d μ ν a φ v v') ∧
      ∃ φ v v', Profile v v' ∧ 0<verticalNorm μ ν φ v ∧
        verticalQ d μ ν a φ v v'=lam*verticalNorm μ ν φ v := by
  obtain ⟨k,lam,hk,hs⟩ := symEq_exists d μ ν a hd hμ hν ha
  obtain ⟨hl,hla,hlμ⟩ := symEq_bounds hd hμ hν hk hs
  let C := μ/(ν+d*k)*1
  refine ⟨k,lam,hk,hs,hl,hla,hlμ,fun φ v v' hp=>vertical_lower hd hν hk hs hp,
    1,profileExp k C,profileExpDeriv k C,exp_profile k C hk,?_,vertical_exact hd hν hk hs⟩
  unfold verticalNorm
  rw [profile_exp_norm k C hk]
  positivity

theorem rational_surface :
    symEq 1 1 1 (3/2) 1 (1/2) ∧
    (∀ φ v v', Profile v v' →
      (1/2)*verticalNorm 1 1 φ v ≤ verticalQ 1 1 1 (3/2) φ v v') ∧
    ∃ φ v v', Profile v v' ∧ 0<verticalNorm 1 1 φ v ∧
      verticalQ 1 1 1 (3/2) φ v v'=(1/2)*verticalNorm 1 1 φ v := by
  have hs : symEq 1 1 1 (3/2) 1 (1/2) := by norm_num [symEq]
  refine ⟨hs,fun φ v v' hp=>vertical_lower (by norm_num) (by norm_num) (by norm_num) hs hp,
    1,profileExp 1 (1/2),profileExpDeriv 1 (1/2),exp_profile _ _ (by norm_num),?_,?_⟩
  · unfold verticalNorm
    rw [profile_exp_norm _ _ (by norm_num)]
    norm_num
  · convert vertical_exact (φ:=1) (by norm_num) (by norm_num) (by norm_num) hs using 2 <;> norm_num

#print axioms exp_profile
#print axioms profile_exp_norm
#print axioms vertical_exact
#print axioms exact_surface_rayleigh
#print axioms rational_surface
end RoadSurface
