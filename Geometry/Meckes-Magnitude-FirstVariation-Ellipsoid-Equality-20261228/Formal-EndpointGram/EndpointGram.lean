import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Topology.Algebra.Polynomial
import Mathlib.Algebra.Polynomial.Roots
import Mathlib.Order.Interval.Set.Infinite
import Mathlib.LinearAlgebra.Matrix.PosDef
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

open MeasureTheory Finset BigOperators Matrix
open scoped Interval
set_option linter.unusedSectionVars false
noncomputable section
namespace EndpointGram

variable {I A : Type*} [Fintype I] [Fintype A] [DecidableEq A]
variable (a b w : I → ℝ) (k : A → ℕ) (c : A → I → ℝ)

def basisPoly (r : A) (i : I) : Polynomial ℝ :=
  Polynomial.monomial (k r-1) ((k r : ℝ)*c r i/w i)

def ridge (z : A → ℝ) (i : I) : Polynomial ℝ :=
  ∑ r, Polynomial.C (z r) * basisPoly w k c r i

def gram : Matrix A A ℝ := fun r s =>
  ∑ i, w i * ∫ x in a i..b i, (basisPoly w k c r i).eval x * (basisPoly w k c s i).eval x

def endpointGram : Matrix A A ℝ := fun r s =>
  ∑ i, ((k r : ℝ)*(k s : ℝ))/(k r+k s-1 : ℕ) *
    (c r i*c s i/w i) * ((b i)^(k r+k s-1)-(a i)^(k r+k s-1))

def midpoint : A → ℝ := fun r => (1/2)* ∑ i, c r i*((a i)^k r+(b i)^k r)

def width : ℝ := ∑ i, w i * (b i-a i)

theorem basisPoly_eval (r : A) (i : I) (x : ℝ) :
    (basisPoly w k c r i).eval x = (k r : ℝ)*c r i/w i*x^(k r-1) := by
  simp [basisPoly]

theorem ridge_eval (z : A → ℝ) (i : I) (x : ℝ) :
    (ridge w k c z i).eval x = ∑ r, z r * (basisPoly w k c r i).eval x := by
  simp [ridge,Polynomial.eval_finset_sum]

theorem gram_entry (hw : ∀ i, 0<w i) (hk : ∀ r, 0<k r) (r s : A) :
    gram a b w k c r s = endpointGram a b w k c r s := by
  unfold gram endpointGram
  apply sum_congr rfl
  intro i _
  simp only [basisPoly_eval]
  have hpow : k r - 1 + (k s-1) + 1 = k r+k s-1 := by have := hk r; have := hk s; omega
  have hfun : (fun x : ℝ => (↑(k r)*c r i/w i*x^(k r-1))*(↑(k s)*c s i/w i*x^(k s-1)))
       = (fun x : ℝ => (↑(k r)*c r i/w i*(↑(k s)*c s i/w i))*x^(k r-1+(k s-1))) := by
    funext x
    rw [pow_add]
    ring
  have hcast : ((k r-1+(k s-1):ℕ):ℝ)+1 = ((k r+k s-1:ℕ):ℝ) := by exact_mod_cast hpow
  rw [hfun,intervalIntegral.integral_const_mul,integral_pow,hpow,hcast]
  field_simp [ne_of_gt (hw i)]

theorem gram_eq_endpoint (hw : ∀ i, 0<w i) (hk : ∀ r, 0<k r) :
    gram a b w k c = endpointGram a b w k c := by
  ext r s
  exact gram_entry a b w k c hw hk r s

theorem square_integral_pos (p : Polynomial ℝ) (hp : p ≠ 0) (u v : ℝ) (huv : u<v) :
    0 < ∫ x in u..v, (p.eval x)^2 := by
  apply intervalIntegral.integral_pos huv (p.continuous.pow 2).continuousOn
    (fun x _ => sq_nonneg _)
  by_contra hn
  push Not at hn
  apply hp
  apply p.eq_zero_of_infinite_isRoot
  refine (Set.Icc_infinite huv).mono ?_
  intro x hx
  exact show p.eval x=0 from by
    have := hn x hx
    nlinarith

theorem ridge_coeff (z : A → ℝ) (i : I) (d : ℕ) :
    (ridge w k c z i).coeff d =
      ∑ r with k r-1=d, z r*((k r : ℝ)*c r i/w i) := by
  simp [ridge,basisPoly,Polynomial.finset_sum_coeff,
    Polynomial.coeff_monomial,Finset.sum_filter]

theorem ridge_injective
    (hw : ∀ i, 0<w i) (hk : ∀ r, 0<k r)
    (hind : ∀ z : A → ℝ, (∀ d : ℕ, ∀ i, ∑ r with k r=d, z r*c r i=0) → z=0)
    (z : A → ℝ) (hz : z≠0) :
    ∃ i, ridge w k c z i ≠ 0 := by
  by_contra h
  push Not at h
  apply hz
  apply hind
  intro d i
  by_cases hd : d=0
  · subst d
    have he : (univ : Finset A).filter (fun r => k r=0) = ∅ := by
      ext r
      simp [ne_of_gt (hk r)]
    rw [he,sum_empty]
  · have hc := congrArg (fun p : Polynomial ℝ => p.coeff (d-1)) (h i)
    change (ridge w k c z i).coeff (d-1) = (0 : Polynomial ℝ).coeff (d-1) at hc
    rw [ridge_coeff] at hc
    simp only [Polynomial.coeff_zero] at hc
    have he : (univ : Finset A).filter (fun r => k r-1=d-1) = univ.filter (fun r => k r=d) := by
      ext r
      simp only [mem_filter,mem_univ,true_and]
      have := hk r
      omega
    rw [he] at hc
    have hc' : ∑ r with k r=d, z r*((k r : ℝ)*c r i/w i) =
        ((d : ℝ)/w i)*∑ r with k r=d, z r*c r i := by
      rw [mul_sum]
      apply sum_congr rfl
      intro r hr
      have hr' := (mem_filter.mp hr).2
      rw [hr']
      ring
    rw [hc'] at hc
    exact (mul_eq_zero.mp hc).resolve_left (div_ne_zero (by exact_mod_cast hd) (ne_of_gt (hw i)))

theorem gram_symm (r s : A) : gram a b w k c r s = gram a b w k c s r := by
  unfold gram
  apply sum_congr rfl
  intro i _
  congr 2
  funext x
  ring

theorem gram_hermitian : (gram a b w k c).IsHermitian := by
  ext r s
  simpa [Matrix.conjTranspose_apply] using gram_symm a b w k c s r

theorem quadratic_integral (z : A → ℝ) :
    z ⬝ᵥ (gram a b w k c *ᵥ z) =
      ∑ i, w i * ∫ x in a i..b i, ((ridge w k c z i).eval x)^2 := by
  calc
    z ⬝ᵥ (gram a b w k c *ᵥ z) =
        ∑ r, ∑ s, ∑ i, w i*(z r*z s*(∫ x in a i..b i,
          (basisPoly w k c r i).eval x*(basisPoly w k c s i).eval x)) := by
      simp only [dotProduct,Matrix.mulVec,gram,mul_sum,sum_mul]
      apply sum_congr rfl
      intro r _
      apply sum_congr rfl
      intro s _
      apply sum_congr rfl
      intro i _
      ring
    _ = ∑ r, ∑ i, ∑ s, w i*(z r*z s*(∫ x in a i..b i,
          (basisPoly w k c r i).eval x*(basisPoly w k c s i).eval x)) := by
      apply sum_congr rfl
      intro r _
      rw [sum_comm]
    _ = ∑ i, ∑ r, ∑ s, w i*(z r*z s*(∫ x in a i..b i,
          (basisPoly w k c r i).eval x*(basisPoly w k c s i).eval x)) := by rw [sum_comm]
    _ = _ := by
      apply sum_congr rfl
      intro i _
      simp only [← mul_sum]
      congr 1
      have hcont : ∀ r s, Continuous (fun x : ℝ => z r*z s*((basisPoly w k c r i).eval x*(basisPoly w k c s i).eval x)) := fun r s =>
        continuous_const.mul ((basisPoly w k c r i).continuous.mul (basisPoly w k c s i).continuous)
      simp_rw [← intervalIntegral.integral_const_mul]
      have hinner (r : A) :
          (∑ s, ∫ x in a i..b i, z r*z s*((basisPoly w k c r i).eval x*(basisPoly w k c s i).eval x)) =
          ∫ x in a i..b i, ∑ s, z r*z s*((basisPoly w k c r i).eval x*(basisPoly w k c s i).eval x) := by
        symm
        exact intervalIntegral.integral_finset_sum (fun s _ => (hcont r s).intervalIntegrable _ _)
      simp_rw [hinner]
      rw [← intervalIntegral.integral_finset_sum]
      · congr 1
        funext x
        rw [ridge_eval,pow_two,Finset.sum_mul]
        simp_rw [mul_sum]
        apply sum_congr rfl
        intro r _
        apply sum_congr rfl
        intro s _
        ring
      · intro r _
        exact (continuous_finset_sum _ fun s _ => hcont r s).intervalIntegrable _ _

theorem gram_posDef
    (hab : ∀ i, a i < b i) (hw : ∀ i, 0<w i) (hk : ∀ r, 0<k r)
    (hind : ∀ z : A → ℝ, (∀ d : ℕ, ∀ i, ∑ r with k r=d, z r*c r i=0) → z=0) :
    (gram a b w k c).PosDef := by
  refine Matrix.PosDef.of_dotProduct_mulVec_pos (gram_hermitian a b w k c) ?_
  intro z hz
  simp only [star_trivial] 
  rw [quadratic_integral]
  obtain ⟨i,hi⟩ := ridge_injective w k c hw hk hind z hz
  exact sum_pos' (fun j _ => mul_nonneg (hw j).le
    (intervalIntegral.integral_nonneg_of_forall (hab j).le (fun x => sq_nonneg _)))
    ⟨i,mem_univ _,mul_pos (hw i) (square_integral_pos _ hi _ _ (hab i))⟩

theorem endpoint_posDef
    (hab : ∀ i, a i < b i) (hw : ∀ i, 0<w i) (hk : ∀ r, 0<k r)
    (hind : ∀ z : A → ℝ, (∀ d : ℕ, ∀ i, ∑ r with k r=d, z r*c r i=0) → z=0) :
    (endpointGram a b w k c).PosDef := by
  rw [← gram_eq_endpoint a b w k c hw hk]
  exact gram_posDef a b w k c hab hw hk hind

theorem basis_primitive (hw : ∀ i, 0<w i) (hk : ∀ r, 0<k r)
    (r : A) (i : I) (t : ℝ) :
    w i * (∫ x in a i..t,(basisPoly w k c r i).eval x) =
      c r i*(t^k r-(a i)^k r) := by
  simp only [basisPoly_eval]
  have he : k r-1+1=k r := by have := hk r; omega
  have hcast : ((k r-1:ℕ):ℝ)+1 = (k r : ℝ) := by exact_mod_cast he
  rw [intervalIntegral.integral_const_mul,integral_pow,he,hcast]
  have hn : (k r:ℝ) ≠ 0 := by exact_mod_cast (ne_of_gt (hk r))
  field_simp [ne_of_gt (hw i),hn]

def pairing (t : I → ℝ) (r : A) : ℝ :=
    ∑ i, ((1/2)* (w i * ∫ x in a i..b i, (basisPoly w k c r i).eval x) -
      w i * ∫ x in a i..t i, (basisPoly w k c r i).eval x)

theorem pairing_midpoint (hw : ∀ i, 0<w i) (hk : ∀ r, 0<k r)
    (t : I → ℝ) (ht : ∀ r, ∑ i, c r i*(t i)^k r=0) :
    pairing a b w k c t = midpoint a b k c := by
  funext r
  unfold pairing midpoint
  simp_rw [basis_primitive a w k c hw hk]
  calc
    _ = ∑ i, ((1/2)*(c r i*((a i)^k r+(b i)^k r)) - c r i*(t i)^k r) := by
      apply sum_congr rfl
      intro i _
      ring
    _ = _ := by rw [sum_sub_distrib,← mul_sum,ht r,sub_zero]

theorem bilinear_symm (z v : A → ℝ) :
    z ⬝ᵥ (gram a b w k c *ᵥ v) = v ⬝ᵥ (gram a b w k c *ᵥ z) := by
  simp only [dotProduct,mulVec,mul_sum]
  rw [sum_comm]
  apply sum_congr rfl
  intro r _
  apply sum_congr rfl
  intro s _
  rw [gram_symm a b w k c s r]
  ring

def solve : A → ℝ := (endpointGram a b w k c)⁻¹ *ᵥ midpoint a b k c

theorem solve_equation
    (hab : ∀ i, a i < b i) (hw : ∀ i, 0<w i) (hk : ∀ r, 0<k r)
    (hind : ∀ z : A → ℝ, (∀ d : ℕ, ∀ i, ∑ r with k r=d, z r*c r i=0) → z=0) :
    endpointGram a b w k c *ᵥ solve a b w k c = midpoint a b k c := by
  have hU := (endpoint_posDef a b w k c hab hw hk hind).isUnit
  have hu : IsUnit (endpointGram a b w k c).det := by
    exact (Matrix.isUnit_iff_isUnit_det _).mp hU
  rw [solve,mulVec_mulVec,Matrix.mul_nonsing_inv _ hu,one_mulVec]

def dualValue (z : A → ℝ) : ℝ :=
  2*(midpoint a b k c ⬝ᵥ z) - z ⬝ᵥ (endpointGram a b w k c *ᵥ z)

def deficit : ℝ := midpoint a b k c ⬝ᵥ solve a b w k c

def coefficient : ℝ := width a b w/2 - 2*deficit a b w k c

theorem complete_square
    (hab : ∀ i, a i < b i) (hw : ∀ i, 0<w i) (hk : ∀ r, 0<k r)
    (hind : ∀ z : A → ℝ, (∀ d : ℕ, ∀ i, ∑ r with k r=d, z r*c r i=0) → z=0)
    (z : A → ℝ) :
    deficit a b w k c - dualValue a b w k c z =
      (z-solve a b w k c) ⬝ᵥ (endpointGram a b w k c *ᵥ (z-solve a b w k c)) := by
  have he := solve_equation a b w k c hab hw hk hind
  have hs := bilinear_symm a b w k c z (solve a b w k c)
  rw [gram_eq_endpoint a b w k c hw hk,he] at hs
  unfold deficit dualValue
  rw [mulVec_sub,sub_dotProduct,dotProduct_sub,dotProduct_sub,he,← hs]
  rw [dotProduct_comm z (midpoint a b k c),dotProduct_comm (solve a b w k c) (midpoint a b k c)]
  ring

theorem max_dual
    (hab : ∀ i, a i < b i) (hw : ∀ i, 0<w i) (hk : ∀ r, 0<k r)
    (hind : ∀ z : A → ℝ, (∀ d : ℕ, ∀ i, ∑ r with k r=d, z r*c r i=0) → z=0) :
    dualValue a b w k c (solve a b w k c) = deficit a b w k c ∧
    ∀ z, dualValue a b w k c z ≤ deficit a b w k c ∧
      (dualValue a b w k c z = deficit a b w k c ↔ z=solve a b w k c) := by
  have hpd := endpoint_posDef a b w k c hab hw hk hind
  refine ⟨?_,?_⟩
  · have hh := complete_square a b w k c hab hw hk hind (solve a b w k c)
    simp at hh
    linarith
  · intro z
    have hh := complete_square a b w k c hab hw hk hind z
    have hn := hpd.posSemidef.dotProduct_mulVec_nonneg (z-solve a b w k c)
    simp only [star_trivial] at hn
    refine ⟨by linarith,?_⟩
    constructor
    · intro he
      by_contra hne
      have hp := hpd.dotProduct_mulVec_pos (sub_ne_zero.mpr hne)
      simp only [star_trivial] at hp
      linarith
    · intro he
      subst z
      simp at hh
      linarith

theorem deficit_nonnegative
    (hab : ∀ i, a i < b i) (hw : ∀ i, 0<w i) (hk : ∀ r, 0<k r)
    (hind : ∀ z : A → ℝ, (∀ d : ℕ, ∀ i, ∑ r with k r=d, z r*c r i=0) → z=0) :
    0 ≤ deficit a b w k c := by
  have h := (max_dual a b w k c hab hw hk hind).2 0
  simpa [dualValue] using h.1

theorem coefficient_le_width
    (hab : ∀ i, a i < b i) (hw : ∀ i, 0<w i) (hk : ∀ r, 0<k r)
    (hind : ∀ z : A → ℝ, (∀ d : ℕ, ∀ i, ∑ r with k r=d, z r*c r i=0) → z=0) :
    coefficient a b w k c ≤ width a b w/2 ∧
    (coefficient a b w k c = width a b w/2 ↔ midpoint a b k c=0) := by
  have hn := deficit_nonnegative a b w k c hab hw hk hind
  have hu := (max_dual a b w k c hab hw hk hind).2 0
  have he := solve_equation a b w k c hab hw hk hind
  unfold coefficient
  refine ⟨by linarith,?_⟩
  constructor
  · intro h
    have h0 : deficit a b w k c=0 := by linarith
    have hz : (0 : A → ℝ)=solve a b w k c := hu.2.mp (by simp [dualValue,h0])
    rw [← hz,mulVec_zero] at he
    exact he.symm
  · intro h
    simp [deficit,h]

theorem independent_degree_fibers
    (hlin : ∀ d : ℕ, LinearIndependent ℝ (fun r : {r : A // k r = d} => c r.1)) :
    ∀ z : A → ℝ, (∀ d : ℕ, ∀ i, ∑ r with k r=d, z r*c r i=0) → z=0 := by
  intro z hz
  funext r
  let d := k r
  have hh : (∑ j : {r : A // k r=d}, z j.1 • c j.1) = (0 : I → ℝ) := by
    funext i
    simp only [Finset.sum_apply,Pi.smul_apply,smul_eq_mul,Pi.zero_apply]
    have he : (univ : Finset {r : A // k r=d}) = (univ : Finset A).subtype (fun r => k r=d) := by ext j; simp
    rw [he,Finset.sum_subtype_eq_sum_filter (fun r : A => z r*c r i)]
    exact hz d i
  have hz' := (linearIndependent_iff'.mp (hlin d)) univ (fun j => z j.1) hh ⟨r,rfl⟩ (mem_univ _)
  exact hz'

theorem endpoint_gram_spd_from_basis
    (hab : ∀ i, a i < b i) (hw : ∀ i, 0<w i) (hk : ∀ r, 0<k r)
    (hlin : ∀ d : ℕ, LinearIndependent ℝ (fun r : {r : A // k r=d} => c r.1)) :
    (endpointGram a b w k c).PosDef :=
  endpoint_posDef a b w k c hab hw hk (independent_degree_fibers k c hlin)

def signedStep (t x : ℝ) : ℝ := 1/2 - if x ≤ t then 1 else 0

theorem signedStep_square (t x : ℝ) : signedStep t x ^ 2 = 1/4 := by
  unfold signedStep
  split <;> norm_num

theorem step_mul_integrable (p : Polynomial ℝ) (u v t : ℝ) :
    IntervalIntegrable (fun x => signedStep t x * p.eval x) volume u v := by
  have hf : IntervalIntegrable (fun x => p.eval x) volume u v := p.continuous.intervalIntegrable _ _
  have hi : IntervalIntegrable (Set.indicator {x : ℝ | x≤t} (fun x => p.eval x)) volume u v :=
    ⟨hf.1.indicator measurableSet_Iic,hf.2.indicator measurableSet_Iic⟩
  have hfun : (fun x => signedStep t x * p.eval x) =
      (fun x => (1/2)*p.eval x - Set.indicator {x : ℝ | x≤t} (fun x => p.eval x) x) := by
    funext x
    by_cases hx : x≤t
    · simp [signedStep,hx,Set.indicator_of_mem]
      ring
    · simp [signedStep,hx,Set.indicator_of_notMem]
  rw [hfun]
  exact (hf.const_mul _).sub hi

theorem step_mul_integral (p : Polynomial ℝ) (u v t : ℝ) (ht : t ∈ Set.Icc u v) :
    (∫ x in u..v, signedStep t x * p.eval x) =
       (1/2)*(∫ x in u..v,p.eval x)-(∫ x in u..t,p.eval x) := by
  have hf : IntervalIntegrable (fun x => p.eval x) volume u v := p.continuous.intervalIntegrable _ _
  have hi : IntervalIntegrable (Set.indicator {x : ℝ | x≤t} (fun x => p.eval x)) volume u v :=
    ⟨hf.1.indicator measurableSet_Iic,hf.2.indicator measurableSet_Iic⟩
  have hfun : (fun x => signedStep t x * p.eval x) =
      (fun x => (1/2)*p.eval x - Set.indicator {x : ℝ | x≤t} (fun x => p.eval x) x) := by
    funext x
    by_cases hx : x≤t
    · simp [signedStep,hx,Set.indicator_of_mem]
      ring
    · simp [signedStep,hx,Set.indicator_of_notMem]
  rw [hfun,intervalIntegral.integral_sub (hf.const_mul _) hi,intervalIntegral.integral_const_mul,
    intervalIntegral.integral_indicator ht]

theorem pairing_step (t : I → ℝ) (ht : ∀ i, t i ∈ Set.Icc (a i) (b i)) (r : A) :
    pairing a b w k c t r =
       ∑ i, w i*(∫ x in a i..b i,signedStep (t i) x*(basisPoly w k c r i).eval x) := by
  unfold pairing
  apply sum_congr rfl
  intro i _
  rw [step_mul_integral _ _ _ _ (ht i)]
  ring

theorem ridge_step (t : I → ℝ) (ht : ∀ i, t i ∈ Set.Icc (a i) (b i)) (z : A → ℝ) :
    (∑ i, w i*(∫ x in a i..b i,signedStep (t i) x*(ridge w k c z i).eval x)) =
       pairing a b w k c t ⬝ᵥ z := by
  unfold dotProduct
  simp only [pairing_step a b w k c t ht,sum_mul]
  rw [sum_comm]
  apply sum_congr rfl
  intro i _
  have hfun : (fun x => signedStep (t i) x*(ridge w k c z i).eval x) =
      fun x => ∑ r, z r*(signedStep (t i) x*(basisPoly w k c r i).eval x) := by
    funext x
    rw [ridge_eval,mul_sum]
    apply sum_congr rfl
    intro r _
    ring
  rw [hfun,intervalIntegral.integral_finset_sum]
  · rw [mul_sum]
    simp_rw [intervalIntegral.integral_const_mul]
    apply sum_congr rfl
    intro r _
    ring
  · intro r _
    exact (step_mul_integrable (basisPoly w k c r i) _ _ _).const_mul _

def residualNormSq (t : I → ℝ) (z : A → ℝ) : ℝ :=
  ∑ i, w i * ∫ x in a i..b i, (signedStep (t i) x - (ridge w k c z i).eval x)^2

theorem residual_expansion (t : I → ℝ) (ht : ∀ i, t i ∈ Set.Icc (a i) (b i))
    (z : A → ℝ) :
    residualNormSq a b w k c t z =
       width a b w/4 - 2*(pairing a b w k c t ⬝ᵥ z) +
           z ⬝ᵥ (gram a b w k c *ᵥ z) := by
  unfold residualNormSq width
  rw [← ridge_step a b w k c t ht z,quadratic_integral,div_eq_mul_inv,sum_mul,mul_sum,
      ← sum_sub_distrib,← sum_add_distrib]
  apply sum_congr rfl
  intro i _
  let p := ridge w k c z i
  have hfun : (fun x => (signedStep (t i) x - p.eval x)^2) =
      (fun x => 1/4 - 2*(signedStep (t i) x*p.eval x) + (p.eval x)^2) := by
    funext x
    have h := signedStep_square (t i) x
    nlinarith
  have hf := step_mul_integrable p (a i) (b i) (t i)
  have hp : IntervalIntegrable (fun x => (p.eval x)^2) volume (a i) (b i) := (p.continuous.pow 2).intervalIntegrable _ _
  have hc : IntervalIntegrable (fun _ : ℝ => (1/4:ℝ)) volume (a i) (b i) := continuous_const.intervalIntegrable _ _
  change w i*(∫ x in a i..b i,(signedStep (t i) x-p.eval x)^2) = _
  rw [hfun,intervalIntegral.integral_add (hc.sub (hf.const_mul _)) hp,
      intervalIntegral.integral_sub hc (hf.const_mul _),intervalIntegral.integral_const_mul,
      intervalIntegral.integral_const]
  simp [smul_eq_mul]
  ring

theorem actual_residual_minimum
    (hab : ∀ i, a i < b i) (hw : ∀ i, 0<w i) (hk : ∀ r, 0<k r)
    (hlin : ∀ d : ℕ, LinearIndependent ℝ (fun r : {r : A // k r=d} => c r.1))
    (t : I → ℝ) (ht : ∀ i, t i ∈ Set.Icc (a i) (b i))
    (hrel : ∀ r, ∑ i, c r i*(t i)^k r=0) :
    2*residualNormSq a b w k c t (solve a b w k c) = coefficient a b w k c ∧
    ∀ z, coefficient a b w k c ≤ 2*residualNormSq a b w k c t z ∧
       (coefficient a b w k c = 2*residualNormSq a b w k c t z ↔ z=solve a b w k c) := by
  have hind := independent_degree_fibers k c hlin
  have hh := max_dual a b w k c hab hw hk hind
  have he : ∀ z, 2*residualNormSq a b w k c t z = width a b w/2-2*dualValue a b w k c z := by
    intro z
    rw [residual_expansion a b w k c t ht z,pairing_midpoint a b w k c hw hk t hrel,
      gram_eq_endpoint a b w k c hw hk]
    unfold dualValue
    ring
  refine ⟨?_,?_⟩
  · rw [he,hh.1,coefficient]
  · intro z
    rw [he,coefficient]
    refine ⟨by linarith [(hh.2 z).1],?_⟩
    constructor
    · intro h
      exact (hh.2 z).2.mp (by linarith)
    · intro h
      have h' := (hh.2 z).2.mpr h
      linarith

theorem coefficient_nonnegative
    (hab : ∀ i, a i < b i) (hw : ∀ i, 0<w i) (hk : ∀ r, 0<k r)
    (hlin : ∀ d : ℕ, LinearIndependent ℝ (fun r : {r : A // k r=d} => c r.1))
    (t : I → ℝ) (ht : ∀ i, t i ∈ Set.Icc (a i) (b i))
    (hrel : ∀ r, ∑ i, c r i*(t i)^k r=0) :
    0 ≤ coefficient a b w k c := by
  rw [← (actual_residual_minimum a b w k c hab hw hk hlin t ht hrel).1]
  apply mul_nonneg (by norm_num)
  unfold residualNormSq
  apply sum_nonneg
  intro i _
  apply mul_nonneg (hw i).le
  exact intervalIntegral.integral_nonneg_of_forall (hab i).le (fun x => sq_nonneg _)

variable {D : Type*} [Fintype D]

def directionEval (u : I → D → ℝ) (x : D → ℝ) (i : I) := ∑ j, u i j*x j

def tensorRelations (u : I → D → ℝ) : Prop :=
  ∀ r : A, ∀ p : Fin (k r) → D, ∑ i, c r i * ∏ j, u i (p j) = 0

theorem tensor_eval_annihilation (u : I → D → ℝ) (h : tensorRelations k c u) (x : D → ℝ) :
    ∀ r, ∑ i, c r i * (directionEval u x i)^k r=0 := by
  intro r
  simp only [directionEval,Fintype.sum_pow,mul_sum,prod_mul_distrib]
  rw [sum_comm]
  apply sum_eq_zero
  intro p _
  have he : (∑ i, c r i * ((∏ j : Fin (k r), u i (p j))*(∏ j : Fin (k r), x (p j)))) =
     (∑ i, c r i*(∏ j : Fin (k r),u i (p j)))*(∏ j : Fin (k r),x (p j)) := by
    rw [sum_mul]
    apply sum_congr rfl
    intro i _
    ring
  rw [he,h r p,zero_mul]

theorem tensor_residual_minimum
    (hab : ∀ i, a i < b i) (hw : ∀ i, 0<w i) (hk : ∀ r, 0<k r)
    (hlin : ∀ d : ℕ, LinearIndependent ℝ (fun r : {r : A // k r=d} => c r.1))
    (u : I → D → ℝ) (hrel : tensorRelations k c u) (x : D → ℝ)
    (ht : ∀ i, directionEval u x i ∈ Set.Icc (a i) (b i)) :
    2*residualNormSq a b w k c (directionEval u x) (solve a b w k c) = coefficient a b w k c ∧
    ∀ z, coefficient a b w k c ≤ 2*residualNormSq a b w k c (directionEval u x) z ∧
       (coefficient a b w k c = 2*residualNormSq a b w k c (directionEval u x) z ↔ z=solve a b w k c) :=
  actual_residual_minimum a b w k c hab hw hk hlin (directionEval u x) ht (tensor_eval_annihilation k c u hrel x)

end EndpointGram

#print axioms EndpointGram.basisPoly
#print axioms EndpointGram.ridge
#print axioms EndpointGram.gram
#print axioms EndpointGram.endpointGram
#print axioms EndpointGram.midpoint
#print axioms EndpointGram.width
#print axioms EndpointGram.basisPoly_eval
#print axioms EndpointGram.ridge_eval
#print axioms EndpointGram.gram_entry
#print axioms EndpointGram.gram_eq_endpoint
#print axioms EndpointGram.square_integral_pos
#print axioms EndpointGram.ridge_coeff
#print axioms EndpointGram.ridge_injective
#print axioms EndpointGram.gram_symm
#print axioms EndpointGram.gram_hermitian
#print axioms EndpointGram.quadratic_integral
#print axioms EndpointGram.gram_posDef
#print axioms EndpointGram.endpoint_posDef
#print axioms EndpointGram.basis_primitive
#print axioms EndpointGram.pairing
#print axioms EndpointGram.pairing_midpoint
#print axioms EndpointGram.bilinear_symm
#print axioms EndpointGram.solve
#print axioms EndpointGram.solve_equation
#print axioms EndpointGram.dualValue
#print axioms EndpointGram.deficit
#print axioms EndpointGram.coefficient
#print axioms EndpointGram.complete_square
#print axioms EndpointGram.max_dual
#print axioms EndpointGram.deficit_nonnegative
#print axioms EndpointGram.coefficient_le_width
#print axioms EndpointGram.independent_degree_fibers
#print axioms EndpointGram.endpoint_gram_spd_from_basis
#print axioms EndpointGram.signedStep
#print axioms EndpointGram.signedStep_square
#print axioms EndpointGram.step_mul_integrable
#print axioms EndpointGram.step_mul_integral
#print axioms EndpointGram.pairing_step
#print axioms EndpointGram.ridge_step
#print axioms EndpointGram.residualNormSq
#print axioms EndpointGram.residual_expansion
#print axioms EndpointGram.actual_residual_minimum
#print axioms EndpointGram.coefficient_nonnegative
#print axioms EndpointGram.directionEval
#print axioms EndpointGram.tensorRelations
#print axioms EndpointGram.tensor_eval_annihilation
#print axioms EndpointGram.tensor_residual_minimum
