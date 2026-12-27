import Mathlib.Analysis.LocallyConvex.Separation
import Mathlib.Analysis.Convex.Combination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Four simultaneous bounds from all finite tests

Separate the convex hull of nonnegative multiples of the vectors
of deficits from the strictly negative orthant in four dimensions.
The finite test assumption rules out their intersection.
-/
namespace CubeFBL

theorem envelope {I : Type} (a : Fin 4 → I → ℝ) (g : I → ℝ)
    (ha : ∀ k u, 0 ≤ a k u)
    (hg : ∀ (n : ℕ) (w : Fin n → ℝ) (U : Fin n → I), (∀ i, 0 ≤ w i) →
      ∀ b : ℝ, (∀ k, ∑ i, w i * a k (U i) ≤ b) → ∑ i, w i * |g (U i)| ≤ b) :
    ∃ c : Fin 4 → ℝ, (∀ k, 0 ≤ c k) ∧ (∑ k, c k) = 1 ∧
      ∀ u, |g u| ≤ ∑ k, c k * a k u := by
  classical
  by_cases zero : ∀ u, g u = 0
  · refine ⟨fun k => if k = 0 then 1 else 0, by intro k; dsimp; split <;> simp,
      by simp, ?_⟩
    intro u
    simpa [zero u] using ha 0 u
  obtain ⟨u₀, _⟩ := not_forall.mp zero
  let V : I → Fin 4 → ℝ := fun u k => a k u - |g u|
  let C : Set (Fin 4 → ℝ) := {x | ∃ u t, 0 ≤ (t : ℝ) ∧ x = t • V u}
  let D : Set (Fin 4 → ℝ) := {x | ∀ k, x k < 0}
  have hD : D = ⋂ k : Fin 4, {x : Fin 4 → ℝ | x k < 0} := by
    ext x
    simp [D]
  have cv : Convex ℝ D := by
    rw [hD]
    apply convex_iInter
    intro k
    exact (convex_Iio (𝕜 := ℝ) (0 : ℝ)).linear_preimage (LinearMap.proj k : (Fin 4 → ℝ) →ₗ[ℝ] ℝ)
  have op : IsOpen D := by
    rw [hD]
    exact isOpen_iInter_of_finite fun k => isOpen_lt (continuous_apply k) continuous_const
  -- A finite convex combination in D would beat every coordinate at once.
  have sep : Disjoint D (convexHull ℝ C) := by
    refine Set.disjoint_left.mpr ?_
    intro x hx hcx
    obtain ⟨ι, fi, w, z, hw, _, hz, rfl⟩ := mem_convexHull_iff_exists_fintype.mp hcx
    choose U t ht he using hz
    let p : ι → ℝ := fun i => w i * t i
    obtain ⟨k, _, hk⟩ := Finset.univ.exists_max_image
      (fun k => ∑ i, p i * a k (U i)) Finset.univ_nonempty
    let e := (Fintype.equivFin ι).symm
    have hb : ∑ i, p i * |g (U i)| ≤ ∑ i, p i * a k (U i) := by
      rw [← e.sum_comp (fun i => p i * |g (U i)|)]
      apply hg _ (fun j => p (e j)) (fun j => U (e j))
      · exact fun j => mul_nonneg (hw _) (ht _)
      · intro l
        rw [e.sum_comp (fun i => p i * a l (U i))]
        exact hk l (Finset.mem_univ l)
    have hneg := hx k
    simp only [Finset.sum_apply, he, Pi.smul_apply, smul_eq_mul, V, ← mul_assoc,
      mul_sub, Finset.sum_sub_distrib] at hneg
    exact (not_lt.mpr hb) (sub_neg.mp hneg)
  -- The separating level equals zero, since C contains zero and D approaches it.
  obtain ⟨f, b, hneg, hpos⟩ := geometric_hahn_banach_open cv op (convex_convexHull ℝ C) sep
  have hzero : (0 : Fin 4 → ℝ) ∈ convexHull ℝ C :=
    subset_convexHull ℝ C ⟨u₀, 0, le_rfl, (zero_smul ℝ _).symm⟩
  have hb : b ≤ 0 := by simpa using hpos 0 hzero
  have h1 : 0 < f 1 := by
    have hn := hneg (-1) (by intro k; simp)
    rw [map_neg] at hn
    linarith
  have hb' : 0 ≤ b := by
    by_contra! h
    obtain ⟨t, ht, hlt⟩ := exists_pos_mul_lt (neg_pos.mpr h) (f 1)
    have hn := hneg (-(t • (1 : Fin 4 → ℝ))) (by intro k; simp [ht])
    rw [map_neg, map_smul, smul_eq_mul, mul_comm] at hn
    linarith
  -- Approaching each negative coordinate ray from D forces a nonnegative coefficient.
  let e : Fin 4 → Fin 4 → ℝ := fun k j => if k = j then 1 else 0
  have hcoef (k : Fin 4) : 0 ≤ f (e k) := by
    by_contra! h
    obtain ⟨t, ht, hlt⟩ := exists_pos_mul_lt (neg_pos.mpr h) (f 1)
    have hn := hneg (-(e k + t • (1 : Fin 4 → ℝ))) (by
      intro j
      simp [e]
      split <;> linarith)
    rw [map_neg, map_add, map_smul, smul_eq_mul, mul_comm] at hn
    linarith
  have repr (x : Fin 4 → ℝ) : (∑ k, f (e k) * x k) = f x := by
    calc
      _ = f (∑ k, x k • e k) := by simp [map_sum, mul_comm]
      _ = f x := by
        congr 1
        ext j
        simp [Finset.sum_apply, e]
  let c : Fin 4 → ℝ := fun k => (f 1)⁻¹ * f (e k)
  have hsum : ∑ k, c k = 1 := by
    have hh := repr 1
    simp only [Pi.one_apply, mul_one] at hh
    simp only [c, ← Finset.mul_sum, hh, inv_mul_cancel₀ h1.ne']
  refine ⟨c, fun k => mul_nonneg (inv_nonneg.mpr h1.le) (hcoef k), hsum, ?_⟩
  intro u
  have hu : V u ∈ convexHull ℝ C :=
    subset_convexHull ℝ C ⟨u, 1, zero_le_one, (one_smul ℝ _).symm⟩
  have hp : 0 ≤ ∑ k, c k * V u k := by
    simp only [c, mul_assoc, ← Finset.mul_sum, repr]
    exact mul_nonneg (inv_nonneg.mpr h1.le) (hb'.trans (hpos _ hu))
  simp only [V, mul_sub, Finset.sum_sub_distrib, ← Finset.sum_mul, hsum, one_mul] at hp
  exact sub_nonneg.mp hp

end CubeFBL

#print axioms CubeFBL.envelope
