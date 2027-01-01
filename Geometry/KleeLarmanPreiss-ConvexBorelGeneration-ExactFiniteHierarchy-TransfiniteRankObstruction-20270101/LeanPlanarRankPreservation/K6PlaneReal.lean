import K6PlaneCoverage
namespace K6Plane
open Set Classical
noncomputable section
theorem one_dimensional_upper {C : Set ℝ} (hC : Convex ℝ C) : K6.ConvRank 1 C :=
  fsigma_convex_rank_one (convex_real_fsigma hC) hC

theorem one_dimensional_not_zero : ¬K6.ConvRank 0 (Ioo (0:ℝ) 1) := by
  intro h
  have hc := rank_zero_closed h
  have hh : closure (Ioo (0:ℝ) 1)=Icc (0:ℝ) 1 := closure_Ioo (by norm_num)
  rw [hc.closure_eq] at hh
  have h0 : (0:ℝ)∈Icc 0 1 := by simp
  rw [← hh] at h0
  simp at h0

theorem one_dimensional_all_positive_levels {n : ℕ} (hn : 1≤n) {C : Set ℝ} (hC : Convex ℝ C) :
    K6.ConvRank n C := K6.rank_mono hn (one_dimensional_upper hC)
end
end K6Plane

#print axioms K6Plane.one_dimensional_upper
#print axioms K6Plane.one_dimensional_not_zero
#print axioms K6Plane.one_dimensional_all_positive_levels
