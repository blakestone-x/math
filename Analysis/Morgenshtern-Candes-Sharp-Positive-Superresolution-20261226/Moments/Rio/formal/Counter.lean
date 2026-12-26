import Mathlib.Analysis.Calculus.Taylor
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Algebra.BigOperators.Fin

/-!
A finite counterexample to the constant in (2.3) of arXiv:2601.12197v1.
All quantities are defined by finite sums, a real supremum over tests,
and a real infimum over finite couplings. Tenth powers are used throughout.
-/
noncomputable section
namespace LineTen
open Finset Set
set_option maxHeartbeats 4000000

abbrev Index := Fin 11
def N : ℝ := 1000000000000
def x : Index → ℝ := ![0,1,2,3,4,5,6,7,8,9,N]

/-- Entries of the signed law before dividing by the common mass.
They are obtained from extrapolation at N on the sites 0 to 9. -/
def u : Index → ℝ := ![
  2755731922274581128750192901234541859567901408931327159751639660495821428571425339781746034574999999999,
  0,
  99206349202083333333411111111110329166666671379861111093818750000037208928571386650000000018000000000000,
  0,
  347222222207986111111356249999997699305555568322569444401996875000081487499999918762500000031500000000000,
  0,
  231481481472453703703850925925924621759259266080787037015622453703742734722222184950000000014000000000000,
  0,
  24801587300669642857157093253968133482142857748239087299750669642860398214285711243750000001125000000000,
  0,
  1]

def v : Index → ℝ := ![
  0,
  24801587300496031746052232142856928968253969609350198407374107142869766964285697825000000009000000000000,
  0,
  231481481471759259259431481481479810648148157782175925892484259259326452777777707900000000028000000000000,
  0,
  347222222208333333333565972222220104166666678046180555518937500000068187499999933750000000025200000000000,
  0,
  99206349202579365079424999999999481944444447095138888880725000000014646428571414757142857148000000000000,
  0,
  2755731922299382716050887345678999845679012407542438271419521604938597123015872713888888889000000000000,
  0]

def mass : ℝ :=
  705467372105467372134525573192235325573192264940388006970940388007217650793650626946031746099200000000000
def μ (i : Index) := u i / mass
def ν (i : Index) := v i / mass

theorem mass_pos : 0 < mass := by norm_num [mass]

theorem probability :
    (∀ i, 0 ≤ μ i) ∧ (∀ i, 0 ≤ ν i) ∧ (∑ i, μ i) = 1 ∧ (∑ i, ν i) = 1 := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro i
    apply div_nonneg _ mass_pos.le
    fin_cases i <;> norm_num [u]
  · intro i
    apply div_nonneg _ mass_pos.le
    fin_cases i <;> norm_num [v]
  · unfold μ
    rw [← Finset.sum_div, div_eq_iff mass_pos.ne']
    norm_num [Fin.sum_univ_succ, u, mass]
  · unfold ν
    rw [← Finset.sum_div, div_eq_iff mass_pos.ne']
    norm_num [Fin.sum_univ_succ, v, mass]

theorem moments (j : ℕ) (hj : j < 10) :
    ∑ i, (μ i - ν i) * x i ^ j = 0 := by
  simp only [μ, ν, ← sub_div, div_mul_eq_mul_div, ← Finset.sum_div]
  apply div_eq_zero_iff.mpr
  left
  interval_cases j <;> norm_num [Fin.sum_univ_succ, x, N, u, v]

/-- Test class requiring nine continuous derivatives, a differentiable
ninth derivative, and a bounded classical tenth derivative. -/
def Admissible (f : ℝ → ℝ) : Prop :=
  ContDiff ℝ 9 f ∧ Differentiable ℝ (iteratedDeriv 9 f) ∧
    ∀ t, |iteratedDeriv 10 f t| ≤ 1

def c (f : ℝ → ℝ) (j : ℕ) : ℝ :=
  (j.factorial : ℝ)⁻¹ * iteratedDeriv j f 0

def P (f : ℝ → ℝ) (y : ℝ) : ℝ :=
  ∑ j ∈ Finset.range 10, c f j * y ^ j

theorem error (f : ℝ → ℝ) (hf : Admissible f) (y : ℝ) (hy : 0 ≤ y) :
    |f y - P f y| ≤ y ^ 10 / 3628800 := by
  rcases hy.eq_or_lt with h|h
  · subst y
    simp [P, c, zero_pow_eq]
  let I := Set.uIcc 0 y
  have hu : UniqueDiffOn ℝ I := uniqueDiffOn_uIcc h.ne
  have eq9 : ∀ t ∈ I, iteratedDerivWithin 9 f I t = iteratedDeriv 9 f t := by
    intro t ht
    exact iteratedDerivWithin_eq_iteratedDeriv hu (by simpa using hf.1.contDiffAt (x := t)) ht
  have dh : DifferentiableOn ℝ (iteratedDerivWithin 9 f I) (Set.uIoo 0 y) := by
    apply hf.2.1.differentiableOn.congr
    exact fun t ht => eq9 t (Set.Ioo_subset_Icc_self ht)
  obtain ⟨z, hz, heq⟩ := taylor_mean_remainder_lagrange (n := 9)
    h.ne (by simpa using hf.1.contDiffOn (s := I)) dh
  have hz' : z ∈ I := Set.Ioo_subset_Icc_self hz
  have hD : iteratedDerivWithin 10 f I z = iteratedDeriv 10 f z := by
    rw [show 10 = 9 + 1 from rfl, iteratedDerivWithin_succ, iteratedDeriv_succ]
    exact (((hf.2.1 z).hasDerivAt.hasDerivWithinAt).congr eq9 (eq9 z hz')).derivWithin
      (hu z hz')
  have hP : taylorWithinEval f 9 I 0 y = P f y := by
    rw [taylor_within_apply]
    unfold P
    apply Finset.sum_congr rfl
    intro j hj
    have hle : (j : WithTop ℕ∞) ≤ 9 := by
      have h' : j ≤ 9 := Nat.le_of_lt_succ (Finset.mem_range.mp hj)
      exact_mod_cast h'
    rw [iteratedDerivWithin_eq_iteratedDeriv hu
      (hf.1.contDiffAt.of_le hle) Set.left_mem_uIcc]
    simp only [sub_zero, smul_eq_mul, c]
    ring
  rw [← hP, heq]
  change |iteratedDerivWithin 10 f I z * (y - 0) ^ 10 / (Nat.factorial 10 : ℝ)| ≤ _
  rw [hD, sub_zero, abs_div, abs_mul, abs_pow, abs_of_nonneg h.le]
  norm_num [Nat.factorial]
  apply div_le_div_of_nonneg_right _ (by norm_num)
  exact mul_le_of_le_one_left (pow_nonneg h.le _) (hf.2.2 z)

theorem cancel (f : ℝ → ℝ) :
    ∑ i, (μ i - ν i) * P f (x i) = 0 := by
  unfold P
  simp_rw [Finset.mul_sum]
  rw [Finset.sum_comm]
  apply Finset.sum_eq_zero
  intro j hj
  simp_rw [mul_left_comm (μ _ - ν _) (c f j), ← Finset.mul_sum]
  rw [moments j (Finset.mem_range.mp hj), mul_zero]

def expectationGap (f : ℝ → ℝ) : ℝ :=
  |∑ i, (μ i - ν i) * f (x i)|

def upper : ℝ := ∑ i, |μ i - ν i| * (x i ^ 10 / 3628800)

theorem node_nonnegative (i : Index) : 0 ≤ x i := by
  fin_cases i <;> norm_num [x, N]

theorem test_bound (f : ℝ → ℝ) (hf : Admissible f) : expectationGap f ≤ upper := by
  unfold expectationGap upper
  rw [← sub_zero (∑ i, (μ i - ν i) * f (x i)), ← cancel f, ← Finset.sum_sub_distrib]
  refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
  apply Finset.sum_le_sum
  intro i _
  rw [← mul_sub, abs_mul]
  exact mul_le_mul_of_nonneg_left (error f hf (x i) (node_nonnegative i)) (abs_nonneg _)

def gaps : Set ℝ := {a | ∃ f, Admissible f ∧ expectationGap f = a}
def Z : ℝ := sSup gaps

theorem gaps_nonempty : gaps.Nonempty := by
  refine ⟨_, (0 : ℝ → ℝ), ⟨contDiff_const, ?_, ?_⟩, rfl⟩
  · have hh : iteratedDeriv 9 (0 : ℝ → ℝ) = 0 := by
      funext t
      exact iteratedDeriv_const_zero
    rw [hh]
    exact differentiable_const _
  · intro t
    rw [iteratedDeriv_const_zero]
    norm_num

theorem Z_bound : Z ≤ upper := by
  apply csSup_le gaps_nonempty
  rintro _ ⟨f,hf,rfl⟩
  exact test_bound f hf

abbrev Plan := Index → Index → ℝ
def Coupling (π : Plan) : Prop :=
  (∀ i j, 0 ≤ π i j) ∧ (∀ i, ∑ j, π i j = μ i) ∧ (∀ j, ∑ i, π i j = ν j)

def cost (π : Plan) : ℝ := ∑ i, ∑ j, π i j * |x i - x j| ^ 10
def costs : Set ℝ := {a | ∃ π, Coupling π ∧ cost π = a}
def Wpow : ℝ := sInf costs
def lower : ℝ := μ 10 * (N - 9) ^ 10

theorem costs_nonempty : costs.Nonempty := by
  rcases probability with ⟨hμ,hν,sμ,sν⟩
  refine ⟨_, fun i j => μ i * ν j, ⟨fun i j => mul_nonneg (hμ i) (hν j), ?_, ?_⟩, rfl⟩
  · intro i
    rw [← Finset.mul_sum, sν, mul_one]
  · intro j
    rw [← Finset.sum_mul, sμ, one_mul]

theorem endpoint_empty (π : Plan) (hπ : Coupling π) : π 10 10 = 0 := by
  have hz : ν 10 = 0 := by norm_num [ν, v]
  have hc := hπ.2.2 10
  rw [hz] at hc
  exact (Finset.sum_eq_zero_iff_of_nonneg (fun i _ => hπ.1 i 10)).mp hc 10
    (Finset.mem_univ 10)

theorem far (j : Index) (hj : j ≠ 10) : N - 9 ≤ |x 10 - x j| := by
  fin_cases j <;> norm_num [x, N] at *

theorem plan_bound (π : Plan) (hπ : Coupling π) : lower ≤ cost π := by
  have ht : 0 ≤ N - 9 := by norm_num [N]
  have hc (i : Index) : 0 ≤ ∑ j, π i j * |x i - x j| ^ 10 :=
    Finset.sum_nonneg fun j _ => mul_nonneg (hπ.1 i j) (by positivity)
  unfold lower cost
  refine le_trans ?_ (Finset.single_le_sum (fun i _ => hc i) (Finset.mem_univ 10))
  rw [← hπ.2.1 10, Finset.sum_mul]
  apply Finset.sum_le_sum
  intro j _
  by_cases hj : j = 10
  · subst j
    rw [endpoint_empty π hπ, zero_mul, zero_mul]
  exact mul_le_mul_of_nonneg_left (pow_le_pow_left₀ ht (far j hj) 10) (hπ.1 10 j)

theorem Wpow_bound : lower ≤ Wpow := by
  apply le_csInf costs_nonempty
  rintro _ ⟨π,hπ,rfl⟩
  exact plan_bound π hπ

theorem strict_gap : (10 : ℝ) * 2 ^ 18 * upper < lower := by
  norm_num [upper, lower, Fin.sum_univ_succ, x, μ, ν, u, v, N, mass]

/-- The comparison constant fails, with both laws normalized, a nonempty
test class, a nonempty set of couplings, and moments zero through nine
for the difference of the laws. -/
theorem counterexample :
    (∀ i, 0 ≤ μ i) ∧ (∀ i, 0 ≤ ν i) ∧ (∑ i, μ i) = 1 ∧ (∑ i, ν i) = 1 ∧
    (∀ j : ℕ, j < 10 → ∑ i, (μ i - ν i) * x i ^ j = 0) ∧
    gaps.Nonempty ∧ costs.Nonempty ∧ 10 * 2 ^ 18 * Z < Wpow := by
  rcases probability with ⟨hm,hn,sm,sn⟩
  exact ⟨hm,hn,sm,sn,moments,gaps_nonempty,costs_nonempty,
    lt_of_le_of_lt (mul_le_mul_of_nonneg_left Z_bound (by norm_num))
      (lt_of_lt_of_le strict_gap Wpow_bound)⟩

theorem Z_nonnegative : 0 ≤ Z := by
  rcases gaps_nonempty with ⟨t,ht⟩
  have hb : BddAbove gaps := by
    refine ⟨upper, ?_⟩
    rintro _ ⟨f,hf,rfl⟩
    exact test_bound f hf
  have hl : 0 ≤ t := by
    rcases ht with ⟨f,_,rfl⟩
    exact abs_nonneg _
  exact hl.trans (le_csSup hb ht)

/-- The literal strict reverse of the claimed numerical inequality at k = 10. -/
theorem failed_bound :
    2 * (2 ^ 8 * 10 * Z) ^ ((10 : ℝ)⁻¹) < Wpow ^ ((10 : ℝ)⁻¹) := by
  have hn := Z_nonnegative
  have h : (2:ℝ) ^ 10 * (2 ^ 8 * 10 * Z) < Wpow := by
    rw [show (2:ℝ) ^ 10 * (2 ^ 8 * 10 * Z) = 10 * 2 ^ 18 * Z by ring]
    exact counterexample.2.2.2.2.2.2.2
  have p := Real.rpow_lt_rpow (by positivity) h (by norm_num : 0 < (10 : ℝ)⁻¹)
  rw [Real.mul_rpow (by norm_num) (by positivity),
    ← Real.rpow_natCast_mul (by norm_num : (0 : ℝ) ≤ 2)] at p
  norm_num at p
  norm_num
  exact p

#print axioms mass_pos
#print axioms probability
#print axioms moments
#print axioms error
#print axioms cancel
#print axioms node_nonnegative
#print axioms test_bound
#print axioms gaps_nonempty
#print axioms Z_bound
#print axioms costs_nonempty
#print axioms endpoint_empty
#print axioms far
#print axioms plan_bound
#print axioms Wpow_bound
#print axioms strict_gap
#print axioms counterexample
#print axioms Z_nonnegative
#print axioms failed_bound
end LineTen
