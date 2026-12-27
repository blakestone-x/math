import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Analysis.Normed.Module.FiniteDimension
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
open Module
namespace Quadric

variable {E F : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E]
    [NormedAddCommGroup F] [InnerProductSpace ℂ F]

lemma scaleEval (c : ℂ) (T : E →L[ℂ] F) (x : E) : (c • T) x = c • T x := rfl

/-- Quadratic lower bound on the whole space from a minimum on the sphere. -/
lemma extend (B : E →L[ℂ] E →L[ℂ] F) (a : ℝ)
    (h : ∀ x : E, ‖x‖ = 1 → a ≤ ‖B x x‖) (x : E) : a * ‖x‖ ^ 2 ≤ ‖B x x‖ := by
  by_cases hx : x = 0
  · simp [hx]
  have hp := norm_pos_iff.mpr hx
  have h' := h ((‖x‖ : ℂ)⁻¹ • x) (by
    rw [norm_smul, norm_inv, Complex.norm_real, Real.norm_of_nonneg hp.le,
        inv_mul_cancel₀ hp.ne'])
  simp only [map_smul, scaleEval, norm_smul,
    norm_inv, Complex.norm_real, Real.norm_of_nonneg hp.le] at h'
  field_simp at h'
  linarith

/-- Pair the two real signs, keeping the imaginary signs for the next step. -/
lemma pair (B : E →L[ℂ] E →L[ℂ] F) {a : ℝ}
    (h : ∀ x, a * ‖x‖ ^ 2 ≤ ‖B x x‖)
    (z w : E) (hw : B z w + B w z = 0) :
    a * (‖z‖ ^ 2 + ‖w‖ ^ 2) ≤ ‖B z z + B w w‖ := by
  have h₁ : B (z + w) (z + w) = B z z + B w w := by
    rw [map_add B, map_add]
    change (B z z + B w z) + (B z w + B w w) = _
    rw [← add_assoc, add_assoc (B z z), add_comm (B w z), hw, add_zero]
  have h₂ : B (z - w) (z - w) = B z z + B w w := by
    rw [map_sub B, map_sub]
    change (B z z - B w z) - (B z w - B w w) = _
    rw [sub_sub_eq_add_sub, sub_add_eq_add_sub, sub_sub, add_comm (B w z), hw, sub_zero]
  have p := h (z + w)
  have q := h (z - w)
  rw [h₁] at p
  rw [h₂] at q
  linarith only [p, q, congrArg (fun x : ℝ => a * x)
    (parallelogram_law_with_norm ℂ z w)]

lemma phase (B : E →L[ℂ] E →L[ℂ] F) {a : ℝ}
    (h : ∀ x, a * ‖x‖ ^ 2 ≤ ‖B x x‖) (ha : 0 ≤ a)
    (z w : E) (hw : B z w + B w z = 0) :
    (a * (‖z‖ ^ 2 + ‖w‖ ^ 2)) ^ 2 ≤ ‖B z z‖ ^ 2 + ‖B w w‖ ^ 2 := by
  have p := pair B h z w hw
  have q := pair B h z (Complex.I • w) (by
    simp only [map_smul, scaleEval, ← smul_add, hw, smul_zero])
  rw [norm_smul, Complex.norm_I, one_mul, map_smul B, scaleEval,
    map_smul, smul_smul, ← pow_two, Complex.I_sq, neg_one_smul, ← sub_eq_add_neg] at q
  have hn : 0 ≤ a * (‖z‖ ^ 2 + ‖w‖ ^ 2) := by positivity
  linarith only [pow_le_pow_left₀ hn p 2, pow_le_pow_left₀ hn q 2,
    parallelogram_law_with_norm ℂ (B z z) (B w w)]


variable [FiniteDimensional ℂ E] [FiniteDimensional ℂ F]

/-- A quadratic map from a larger complex space to a smaller one has a unit zero. -/
theorem commonZero (B : E →L[ℂ] E →L[ℂ] F) (hd : finrank ℂ F < finrank ℂ E) :
    ∃ z : E, ‖z‖ = 1 ∧ B z z = 0 := by
  let : Nontrivial E := finrank_pos_iff.mp (Nat.zero_lt_of_lt hd)
  let : ProperSpace E := FiniteDimensional.proper ℂ E
  obtain ⟨⟨x,hx⟩⟩ := NormedSpace.sphere_nonempty_rclike ℂ (E := E) (zero_le_one : (0:ℝ) ≤ 1)
  obtain ⟨z,hz,hmin⟩ := (isCompact_sphere (0 : E) 1).exists_isMinOn ⟨x,hx⟩
      (B.continuous.clm_apply continuous_id).norm.continuousOn
  rw [mem_sphere_zero_iff_norm] at hz
  refine ⟨z,hz,?_⟩
  by_contra hn
  let a := ‖B z z‖
  have ha : 0 < a := norm_pos_iff.mpr hn
  have hl := extend B a (fun y hy => hmin (mem_sphere_zero_iff_norm.mpr hy))
  let D := (B z + B.flip z).toLinearMap
  obtain ⟨w, hw, hnw⟩ := Submodule.exists_mem_ne_zero_of_ne_bot
    (LinearMap.ker_ne_bot_of_finrank_lt (f := D) hd)
  have hdz : B z w + B w z = 0 := hw
  have hw' := norm_pos_iff.mpr hnw
  let b := ‖B w w‖
  have hb : 0 < b := lt_of_lt_of_le (by positivity) (hl w)
  let t := a * ‖w‖ / b
  have ht : 0 < t := by unfold t; positivity
  have htb : t * b = a * ‖w‖ := div_mul_cancel₀ _ hb.ne'
  have hph := phase B hl ha.le z ((t : ℂ) • w) (by
    simp only [map_smul, scaleEval, ← smul_add, hdz, smul_zero])
  simp only [hz, map_smul, scaleEval, norm_smul, Complex.norm_real,
    Real.norm_of_nonneg ht.le] at hph
  change (a * (1 ^ 2 + (t * ‖w‖) ^ 2)) ^ 2 ≤ a ^ 2 + (t * (t * b)) ^ 2 at hph
  rw [htb] at hph
  linarith only [hph, show 0 < a^2 * t^2 * ‖w‖^2 by positivity,
    show 0 < a^2 * t^4 * ‖w‖^4 by positivity]

open scoped InnerProductSpace

/-- Orthogonal unit zeros, with the sharp dimension count. -/
theorem orthogonalZeros (B : E →L[ℂ] E →L[ℂ] F) (m : ℕ)
    (hd : m + finrank ℂ F ≤ finrank ℂ E) :
    ∃ z : Fin m → E, Orthonormal ℂ z ∧ ∀ i, B (z i) (z i) = 0 := by
  induction m with
  | zero =>
    refine ⟨Fin.elim0, orthonormal_iff_ite.mpr ?_, ?_⟩
    · intro i; exact Fin.elim0 i
    · intro i; exact Fin.elim0 i
  | succ m ih =>
    obtain ⟨z,hz,hq⟩ := ih (by omega)
    let K := Submodule.span ℂ (Set.range z)
    have hk : finrank ℂ K ≤ m := by
      simpa only [Fintype.card_fin, K, Set.finrank] using finrank_range_le_card (R := ℂ) z
    have hd' : finrank ℂ F < finrank ℂ Kᗮ := by
      have := K.finrank_add_finrank_orthogonal
      omega
    obtain ⟨u, hu, hv⟩ := commonZero (B.bilinearComp Kᗮ.subtypeL Kᗮ.subtypeL) hd'
    have hu' : ‖(u : E)‖ = 1 := hu
    have hor (i) : inner ℂ (z i) (u : E) = 0 :=
      (K.mem_orthogonal u).mp u.property (z i) (Submodule.subset_span (Set.mem_range_self i))
    let v : Fin (m+1) → E := Fin.cons (u : E) z
    have hv₀ : v 0 = (u : E) := rfl
    have hvs (i) : v i.succ = z i := by simp [v]
    refine ⟨v, orthonormal_iff_ite.mpr ?_, ?_⟩
    · intro i j
      cases i using Fin.cases <;> cases j using Fin.cases
      · simp [hv₀, inner_self_eq_norm_sq_to_K, hu']
      · simp [hv₀, hvs, Ne.symm (Fin.succ_ne_zero _), fun i => inner_eq_zero_symm.mp (hor i)]
      · simp [hv₀, hvs, hor]
      · simp only [hvs, Fin.succ_inj, orthonormal_iff_ite.mp hz]
    · intro i
      cases i using Fin.cases with
      | zero => exact hv
      | succ j => rw [hvs]; exact hq j

variable {ι κ : Type*} [Fintype ι] [Fintype κ]

omit [FiniteDimensional ℂ E] in
lemma bessel (e : OrthonormalBasis κ ℂ E) (D : E → E)
    (hs : ∀ x y, inner ℂ (D x) y = inner ℂ x (D y)) {m : ℕ}
    {z : Fin m → E} (hz : Orthonormal ℂ z) :
    ∑ l, ‖D (z l)‖ ^ 2 ≤ ∑ j, ‖D (e j)‖ ^ 2 := by
  calc
    _ = ∑ l, ∑ j, ‖inner ℂ (D (z l)) (e j)‖ ^ 2 := by
      simp_rw [e.sum_sq_norm_inner_left]
    _ ≤ _ := by
      rw [Finset.sum_comm]
      simp_rw [hs]
      exact Finset.sum_le_sum fun j _ => hz.sum_inner_products_le (D (e j))

/-- Residual estimate. B encodes the chosen quadrics. On its zeros the
remaining symmetric operators D agree with the original measurements
when paired with the conjugate vector J z. -/
theorem residual (e : OrthonormalBasis κ ℂ E) (B : E →L[ℂ] E →L[ℂ] F)
    (J : E → E) (hJ : ∀ z, ‖J z‖ = ‖z‖) (D : ι → E → E)
    (hs : ∀ i x y, inner ℂ (D i x) y = inner ℂ x (D i y))
    {c : ℝ} (hc : 0 ≤ c)
    (ho : ∀ z : E, ‖z‖ = 1 → B z z = 0 → c ≤ ∑ i, ‖inner ℂ (J z) (D i z)‖)
    (m : ℕ) (hd : m + finrank ℂ F ≤ finrank ℂ E) :
    m * c^2 ≤ (Fintype.card ι : ℝ) * ∑ i, ∑ j, ‖D i (e j)‖ ^ 2 := by
  obtain ⟨z,hz,hq⟩ := orthogonalZeros B m hd
  have hb (l : Fin m) : c^2 ≤ (Fintype.card ι : ℝ) * ∑ i, ‖D i (z l)‖ ^ 2 := by
    have ht : c ≤ ∑ i, ‖D i (z l)‖ := by
      refine (ho (z l) (hz.1 l) (hq l)).trans (Finset.sum_le_sum fun i _ => ?_)
      simpa only [hJ, hz.1 l, one_mul] using norm_inner_le_norm (𝕜 := ℂ) (J (z l)) (D i (z l))
    refine (pow_le_pow_left₀ hc ht 2).trans ?_
    simpa using Finset.sum_mul_sq_le_sq_mul_sq Finset.univ
      (fun _ : ι => (1 : ℝ)) (fun i => ‖D i (z l)‖)
  calc
    _ = ∑ _ : Fin m, c^2 := by simp
    _ ≤ ∑ l, (Fintype.card ι : ℝ) * ∑ i, ‖D i (z l)‖ ^ 2 :=
      Finset.sum_le_sum fun l _ => hb l
    _ ≤ _ := by
      rw [← Finset.mul_sum, Finset.sum_comm]
      exact mul_le_mul_of_nonneg_left (Finset.sum_le_sum fun i _ => bessel e (D i) (hs i) hz)
        (by positivity)

end Quadric
#print axioms Quadric.scaleEval
#print axioms Quadric.extend
#print axioms Quadric.pair
#print axioms Quadric.phase
#print axioms Quadric.commonZero
#print axioms Quadric.orthogonalZeros
#print axioms Quadric.bessel
#print axioms Quadric.residual
