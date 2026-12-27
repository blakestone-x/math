import Cube

noncomputable section
namespace CubeFBL

theorem key {g : Row → ℝ} (c : Fin 4 → ℝ)
    (hc : ∀ k, 0 ≤ c k) (he : ∑ i, c i = 1)
    (h : ∀ u, |g u| ≤ ∑ i, c i * a i u) (k : Fin 4) (hk : 1/4 ≤ c k) :
    Cap (tests k + g) (7/4) := by
  let b : Fin 4 → ℝ := fun i => c i + 1/3 - if i = k then 7/12 else 0
  have hb : ∑ i, b i = 7/4 := by
    simp [b, Finset.sum_sub_distrib, Finset.sum_add_distrib, he]
    norm_num
  rw [← hb]
  apply cap_of_bound
  · intro i
    unfold b
    split
    · subst i; linarith
    · linarith [hc i]
  · intro u
    calc
      _ ≤ |tests k u| + |g u| := abs_add_le _ _
      _ ≤ _ := by
        rw [abs_of_nonneg (test_nonneg k u)]
        simp only [b, sub_mul, add_mul, Finset.sum_add_distrib,
          Finset.sum_sub_distrib, ite_mul, zero_mul,
          ← Finset.mul_sum, Finset.sum_ite_eq', Finset.mem_univ, ite_true]
        unfold tests
        linarith [h u, a_nonneg k u]

theorem large (c : Fin 4 → ℝ) (he : ∑ i, c i = 1) : ∃ k, 1/4 ≤ c k := by
  by_contra! h
  rw [Fin.sum_univ_four] at he
  linarith [h 0, h 1, h 2, h 3]

end CubeFBL

#print axioms CubeFBL.key
#print axioms CubeFBL.large
