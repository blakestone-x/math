import Index
import Mathlib.Data.Pi.Interval
import Mathlib.Data.Set.Card
import Mathlib.Topology.Order.Compact
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Algebra.Order.Floor.Ring
import Mathlib.Analysis.Normed.Module.FiniteDimension
namespace FreyerHenk
open Set
def intPoints {n : ℕ} (K : Set (RVec n)) : Set (ZVec n) := {x | castVec x∈K}
def transformedIntPoints {n : ℕ} (B : RVec n ≃ₗ[ℝ] RVec n) (t : RVec n) (K : Set (RVec n)) :
    Set (ZVec n) := {x | transformedPoint B t x∈K}
theorem intPoints_finite {n : ℕ} (K : Set (RVec n)) (hK : IsCompact K) : (intPoints K).Finite := by
  have hlo (i : Fin n) : ∃ a : ℝ,∀ y∈K,a≤y i := by
    obtain ⟨a,ha⟩ := hK.bddBelow_image (continuous_apply i).continuousOn
    exact ⟨a,fun y hy=>ha ⟨y,hy,rfl⟩⟩
  have hhi (i : Fin n) : ∃ b : ℝ,∀ y∈K,y i≤b := by
    obtain ⟨b,hb⟩ := hK.bddAbove_image (continuous_apply i).continuousOn
    exact ⟨b,fun y hy=>hb ⟨y,hy,rfl⟩⟩
  let a (i : Fin n) := Classical.choose (hlo i)
  let b (i : Fin n) := Classical.choose (hhi i)
  let lo : ZVec n := fun i=>⌊a i⌋
  let hi : ZVec n := fun i=>⌈b i⌉
  apply (Set.finite_Icc lo hi).subset
  intro x hx
  have hxa (i : Fin n) : a i≤castVec x i := Classical.choose_spec (hlo i) _ hx
  have hxb (i : Fin n) : castVec x i≤b i := Classical.choose_spec (hhi i) _ hx
  refine ⟨fun i=>?_,fun i=>?_⟩
  · have h : ((lo i:ℤ):ℝ)≤(x i:ℝ) := (Int.floor_le (a i)).trans (hxa i)
    exact_mod_cast h
  · have h : (x i:ℝ)≤((hi i:ℤ):ℝ) := (hxb i).trans (Int.le_ceil (b i))
    exact_mod_cast h
theorem transformedIntPoints_eq {n : ℕ} (B : RVec n ≃ₗ[ℝ] RVec n) (t : RVec n) (K : Set (RVec n)) :
    transformedIntPoints B t K=intPoints ((fun y=>B y+t) '' K) := by
  ext x
  constructor
  · intro hx
    exact ⟨transformedPoint B t x,hx,by simp [transformedPoint]⟩
  · rintro ⟨y,hy,he⟩
    change transformedPoint B t x∈K
    have h : transformedPoint B t x=y := by
      unfold transformedPoint
      rw [←he,add_sub_cancel_right,LinearEquiv.symm_apply_apply]
    simpa [h] using hy
theorem transformedIntPoints_finite {n : ℕ} (B : RVec n ≃ₗ[ℝ] RVec n) (t : RVec n)
    (K : Set (RVec n)) (hK : IsCompact K) : (transformedIntPoints B t K).Finite := by
  rw [transformedIntPoints_eq]
  have hB : Continuous B := LinearMap.continuous_of_finiteDimensional B.toLinearMap
  exact intPoints_finite _ (hK.image (hB.add continuous_const))
theorem castVec_add {n : ℕ} (x y : ZVec n) : castVec (x+y)=castVec x+castVec y := by
  funext i
  simp [castVec]
theorem transformed_integral_shift {n : ℕ} (B : RVec n ≃ₗ[ℝ] RVec n) (z : ZVec n) (K : Set (RVec n)) :
    transformedIntPoints B (castVec z) K=(fun x : ZVec n=>x+z) '' transformedIntPoints B 0 K := by
  ext x
  constructor
  · intro hx
    refine ⟨x-z,?_,sub_add_cancel _ _⟩
    change B.symm (castVec (x-z)-0)∈K
    have h : castVec (x-z)=castVec x-castVec z := by funext i; simp [castVec]
    rw [h,sub_zero]
    exact hx
  · rintro ⟨y,hy,rfl⟩
    change B.symm (castVec (y+z)-castVec z)∈K
    rw [castVec_add,add_sub_cancel_right]
    simpa [transformedIntPoints,transformedPoint] using hy
theorem transformed_integral_shift_count {n : ℕ} (B : RVec n ≃ₗ[ℝ] RVec n) (z : ZVec n) (K : Set (RVec n)) :
    (transformedIntPoints B (castVec z) K).ncard=(transformedIntPoints B 0 K).ncard := by
  rw [transformed_integral_shift,Set.ncard_image_of_injective]
  exact add_left_injective z
theorem lattice_count_translation {n : ℕ} (A : Matrix (Fin n) (Fin n) ℤ) (hA : A.det≠0)
    (K : Set (RVec n)) (hK : Convex ℝ K) (hsym : ∀ x∈K,-x∈K) (hcompact : IsCompact K) (t : RVec n) :
    (transformedIntPoints (realMap A hA) t K).ncard≤2^n*A.det.natAbs*(intPoints K).ncard := by
  classical
  let hS := intPoints_finite K hcompact
  let hT := transformedIntPoints_finite (realMap A hA) t K hcompact
  rw [Set.ncard_eq_toFinset_card _ hT,Set.ncard_eq_toFinset_card _ hS]
  apply integer_matrix_translation_bound A hA K hK hsym _ _ t
  · intro x
    exact Set.Finite.mem_toFinset hS
  · intro x
    exact Set.Finite.mem_toFinset hT
theorem lattice_count_integral_shift {n : ℕ} (A : Matrix (Fin n) (Fin n) ℤ) (hA : A.det≠0)
    (K : Set (RVec n)) (hK : Convex ℝ K) (hsym : ∀ x∈K,-x∈K) (hcompact : IsCompact K) (z : ZVec n) :
    (transformedIntPoints (realMap A hA) (castVec z) K).ncard≤
      (2^n*A.det.natAbs-2^n+1)*(intPoints K).ncard := by
  classical
  rw [transformed_integral_shift_count]
  let hS := intPoints_finite K hcompact
  let hT := transformedIntPoints_finite (realMap A hA) 0 K hcompact
  rw [Set.ncard_eq_toFinset_card _ hT,Set.ncard_eq_toFinset_card _ hS]
  apply integer_matrix_centered_bound A hA K hK hsym
  · intro x
    exact Set.Finite.mem_toFinset hS
  · intro x
    exact Set.Finite.mem_toFinset hT
end FreyerHenk
#print axioms FreyerHenk.intPoints_finite
#print axioms FreyerHenk.transformedIntPoints_eq
#print axioms FreyerHenk.transformedIntPoints_finite
#print axioms FreyerHenk.castVec_add
#print axioms FreyerHenk.transformed_integral_shift
#print axioms FreyerHenk.transformed_integral_shift_count
#print axioms FreyerHenk.lattice_count_translation
#print axioms FreyerHenk.lattice_count_integral_shift
