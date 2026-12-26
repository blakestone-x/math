import Mathlib.Analysis.Normed.Ring.Lemmas
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-!
Finite positive super-resolution. Abstract real measurement and output
matrices. Fourier synthesis of certificates and its norm estimates are
hypotheses. No equality of the masses and no structure on the second
support are assumed. All norms here use masses and sums.
-/

namespace PositiveResolution

variable {I J K : Type} [Fintype I] [Fintype J] [Fintype K]

def applyRow (Q : J → I → ℝ) (x : I → ℝ) (j : J) : ℝ :=
  ∑ i, Q j i * x i

def dual (Q : J → I → ℝ) (a : J → ℝ) (i : I) : ℝ :=
  ∑ j, Q j i * a j

def massNorm (x : I → ℝ) : ℝ := ∑ i, |x i|

theorem pairing (Q : J → I → ℝ) (a : J → ℝ) (x : I → ℝ) :
    ∑ i, dual Q a i * x i = ∑ j, a j * applyRow Q x j := by
  simp only [dual, applyRow, Finset.sum_mul, Finset.mul_sum]
  rw [Finset.sum_comm]
  exact Finset.sum_congr rfl fun j _ => Finset.sum_congr rfl fun i _ => by ring

theorem dualBound (Q : J → I → ℝ) (a : J → ℝ) (x : I → ℝ) (A : ℝ)
    (ha : ∀ j, |a j| ≤ A) :
    |∑ i, dual Q a i * x i| ≤ A * massNorm (applyRow Q x) := by
  rw [pairing, massNorm, Finset.mul_sum]
  refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
  refine Finset.sum_le_sum fun j _ => ?_
  rw [abs_mul]
  exact mul_le_mul_of_nonneg_right (ha j) (abs_nonneg _)

/-- The polynomial residual is bounded by its nonnegative envelope.
    Only x needs to be annihilated. -/
theorem residualBound (Q : J → I → ℝ) (b : J → ℝ) (x y h : I → ℝ)
    (B C : ℝ) (hC : 0 ≤ C) (hb : ∀ j, |b j| ≤ B)
    (hh : ∀ i, |h i| ≤ C)
    (hy : ∀ i, 0 ≤ y i) (hp : ∀ i, 0 ≤ dual Q b i)
    (hx : ∀ i, dual Q b i * x i = 0) :
    |∑ i, dual Q b i * h i * (x i - y i)| ≤
      C * (B * massNorm (applyRow Q (x - y))) := by
  have hn (i : I) : dual Q b i * (x i - y i) ≤ 0 := by
    rw [mul_sub, hx i, zero_sub]
    exact neg_nonpos.mpr (mul_nonneg (hp i) (hy i))
  calc
    _ ≤ ∑ i, |dual Q b i * h i * (x i - y i)| := Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ i, C * (-(dual Q b i * (x i - y i))) := by
      refine Finset.sum_le_sum fun i _ => ?_
      rw [mul_comm (dual Q b i) (h i), mul_assoc, abs_mul, abs_of_nonpos (hn i)]
      exact mul_le_mul_of_nonneg_right (hh i) (neg_nonneg.mpr (hn i))
    _ = C * (- ∑ i, dual Q b i * (x - y) i) := by
      simp only [Pi.sub_apply, Finset.mul_sum, ← Finset.sum_neg_distrib]
    _ ≤ _ := mul_le_mul_of_nonneg_left
      ((neg_le_abs _).trans (dualBound Q b (x - y) B hb)) hC

/-- A discrete version of the decomposition of each output test.
The measured polynomials are represented as adjoints of Q. -/
def Certificates (Q : J → I → ℝ) (H : K → I → ℝ) (x : I → ℝ)
    (A B C : ℝ) : Prop :=
  ∀ u : K → ℝ, (∀ k, |u k| ≤ 1) →
    ∃ (a b : J → ℝ) (h : I → ℝ),
        (∀ j, |a j| ≤ A) ∧ (∀ j, |b j| ≤ B) ∧ (∀ i, |h i| ≤ C) ∧
        (∀ i, 0 ≤ dual Q b i) ∧ (∀ i, dual Q b i * x i = 0) ∧
        (∀ i, dual H u i = dual Q a i + dual Q b i * h i)

/-- All real finite measurement and output matrices with certificates. -/
theorem stability (Q : J → I → ℝ) (H : K → I → ℝ) (x y : I → ℝ)
    (A B C : ℝ) (hC : 0 ≤ C) (hy : ∀ i, 0 ≤ y i)
    (cert : Certificates Q H x A B C) :
    massNorm (applyRow H (x - y)) ≤ (A + C * B) * massNorm (applyRow Q (x - y)) := by
  let w := applyRow H (x - y)
  let u : K → ℝ := fun k => if 0 ≤ w k then 1 else -1
  have hu (k : K) : |u k| ≤ 1 := by
    unfold u
    split <;> simp
  have hs (k : K) : |w k| = u k * w k := by
    unfold u
    split
    · rename_i hp
      simp [abs_of_nonneg hp]
    · rename_i hn
      simp [abs_of_neg (lt_of_not_ge hn)]
  obtain ⟨a,b,h,ha,hb,hh,hp,hx,he⟩ := cert u hu
  have hw : massNorm w = ∑ i, dual H u i * (x - y) i := by
    rw [pairing, massNorm]
    exact Finset.sum_congr rfl fun k _ => hs k
  change massNorm w ≤ _
  rw [hw]
  simp only [he, add_mul, Finset.sum_add_distrib]
  have ha' := (le_abs_self _).trans (dualBound Q a (x-y) A ha)
  have hb' := (le_abs_self _).trans (residualBound Q b x y h B C hC hb hh hy hp hx)
  rw [mul_assoc C]
  exact add_le_add ha' hb'

omit [Fintype J] in
theorem difference (Q : J → I → ℝ) (x y : I → ℝ) :
    applyRow Q (x - y) = applyRow Q x - applyRow Q y := by
  funext j
  simp only [applyRow, Pi.sub_apply, mul_sub, Finset.sum_sub_distrib]

/-- The comparison with the true residual covers every positive minimizer.
Equivalently z here is data, E is a certified noise budget. -/
theorem positive_fit (Q : J → I → ℝ) (H : K → I → ℝ) (x y : I → ℝ)
    (z : J → ℝ) (A B C E : ℝ)
    (hA : 0 ≤ A) (hB : 0 ≤ B) (hC : 0 ≤ C)
    (hx : ∀ i, 0 ≤ x i) (hy : ∀ i, 0 ≤ y i)
    (noise : massNorm (z - applyRow Q x) ≤ E)
    (best : ∀ u : I → ℝ, (∀ i, 0 ≤ u i) →
      massNorm (z - applyRow Q y) ≤ massNorm (z - applyRow Q u))
    (cert : Certificates Q H x A B C) :
    massNorm (applyRow H x - applyRow H y) ≤ (A + C * B) * (2 * E) := by
  rw [← difference]
  refine (stability Q H x y A B C hC hy cert).trans ?_
  refine mul_le_mul_of_nonneg_left ?_ (by positivity)
  rw [difference, two_mul]
  refine le_trans ?_ (add_le_add ((best x hx).trans noise) noise)
  unfold massNorm
  rw [← Finset.sum_add_distrib]
  refine Finset.sum_le_sum fun j _ => ?_
  simp only [Pi.sub_apply]
  rw [show applyRow Q x j - applyRow Q y j =
    (z j - applyRow Q y j) - (z j - applyRow Q x j) by ring]
  exact abs_sub _ _

#print axioms pairing
#print axioms dualBound
#print axioms residualBound
#print axioms stability
#print axioms difference
#print axioms positive_fit

end PositiveResolution
