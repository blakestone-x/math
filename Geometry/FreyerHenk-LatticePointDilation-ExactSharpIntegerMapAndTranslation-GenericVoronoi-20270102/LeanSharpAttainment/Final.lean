import Attainment
namespace FreyerHenk
noncomputable section
def sharpFactor {n : ℕ} (A : Matrix (Fin n) (Fin n) ℤ) (t : RVec n) : ℕ := by
  classical
  exact if ∃ z : ZVec n,castVec z=t then 2^n*A.det.natAbs-2^n+1 else 2^n*A.det.natAbs
theorem sharp_factor_upper {n : ℕ} (A : Matrix (Fin n) (Fin n) ℤ) (hA : A.det≠0)
    (t : RVec n) (K : Set (RVec n)) (hc : Convex ℝ K) (hs : ∀ x∈K,-x∈K) (hk : IsCompact K) :
    (transformedIntPoints (realMap A hA) t K).ncard≤sharpFactor A t*(intPoints K).ncard := by
  classical
  by_cases h : ∃ z : ZVec n,castVec z=t
  · obtain ⟨z,rfl⟩ := h
    have he : ∃ u : ZVec n,castVec u=castVec z := ⟨z,rfl⟩
    simpa [sharpFactor,he] using lattice_count_integral_shift A hA K hc hs hk z
  · simpa [sharpFactor,h] using lattice_count_translation A hA K hc hs hk t
theorem sharp_factor_attained {n : ℕ} (A : Matrix (Fin n) (Fin n) ℤ) (hA : A.det≠0)
    (t : RVec n) :
    ∃ K : Set (RVec n),Convex ℝ K ∧ IsCompact K ∧ (0:RVec n)∈interior K ∧
      (∀ x∈K,-x∈K) ∧ (intPoints K).ncard=1 ∧
      (transformedIntPoints (realMap A hA) t K).ncard=sharpFactor A t := by
  classical
  by_cases h : ∃ z : ZVec n,castVec z=t
  · obtain ⟨z,rfl⟩ := h
    have he : ∃ u : ZVec n,castVec u=castVec z := ⟨z,rfl⟩
    simpa [sharpFactor,he] using sharp_integral_attainment A hA z
  · simpa [sharpFactor,h] using sharp_nonintegral_attainment A hA t
theorem freyer_henk_exact_sharp_factor {n : ℕ} (A : Matrix (Fin n) (Fin n) ℤ) (hA : A.det≠0)
    (t : RVec n) :
    (∀ K : Set (RVec n),Convex ℝ K→IsCompact K→(∀ x∈K,-x∈K)→
      (transformedIntPoints (realMap A hA) t K).ncard≤sharpFactor A t*(intPoints K).ncard) ∧
    (∃ K : Set (RVec n),Convex ℝ K ∧ IsCompact K ∧ (0:RVec n)∈interior K ∧
      (∀ x∈K,-x∈K) ∧ (intPoints K).ncard=1 ∧
      (transformedIntPoints (realMap A hA) t K).ncard=sharpFactor A t) := by
  refine ⟨?_,sharp_factor_attained A hA t⟩
  intro K hc hk hs
  exact sharp_factor_upper A hA t K hc hs hk
end
end FreyerHenk
#print axioms FreyerHenk.sharp_factor_upper
#print axioms FreyerHenk.sharp_factor_attained
#print axioms FreyerHenk.freyer_henk_exact_sharp_factor
