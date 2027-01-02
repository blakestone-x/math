import Cell
import Mathlib.Analysis.Convex.Segment
import Mathlib.Analysis.Convex.Combination
import Mathlib.Analysis.Convex.Topology
open scoped BigOperators
namespace FreyerHenk
open Set
noncomputable section
def cubeVertices (n : ℕ) (r : ℝ) : Set (RVec n) :=
  (Set.univ : Set (Fin n)).pi (fun _=>{ -r,r })
theorem cubeVertices_finite (n : ℕ) (r : ℝ) : (cubeVertices n r).Finite :=
  Set.Finite.pi (fun _=>Set.Finite.insert (-r) (Set.finite_singleton r))
theorem cubeVertices_abs {n : ℕ} {r : ℝ} (hr : 0≤r) {x : RVec n}
    (hx : x∈cubeVertices n r) (i : Fin n) : |x i|=r := by
  have h : x i∈({-r,r} : Set ℝ) := hx i (Set.mem_univ _)
  rw [Set.mem_insert_iff,Set.mem_singleton_iff] at h
  rcases h with h|h <;> rw [h] <;> simp [abs_of_nonneg hr]
theorem cubeVertices_symm {n : ℕ} {r : ℝ} (x : RVec n) (hx : x∈cubeVertices n r) :
    -x∈cubeVertices n r := by
  intro i hi
  have h : x i∈({-r,r} : Set ℝ) := hx i hi
  rw [Set.mem_insert_iff,Set.mem_singleton_iff] at h
  change -x i∈({-r,r} : Set ℝ)
  rcases h with h|h <;> simp [h]
theorem cube_subset_hull {n : ℕ} {r : ℝ} (hr : 0≤r) (x : RVec n) (hx : ∀ i,|x i|≤r) :
    x∈convexHull ℝ (cubeVertices n r) := by
  rw [cubeVertices,convexHull_pi]
  intro i hi
  rw [convexHull_pair,segment_eq_Icc (by linarith : -r≤r)]
  exact abs_le.mp (hx i)
theorem cubeVertices_in_cell {n : ℕ} (A : ZVec n→+ZVec n) (w : RVec n) (δ r : ℝ)
    (hw : nsq w≤1) (hδ : 0≤δ) (hδ' : δ≤1) (hr : 0≤r) (hr' : r≤1)
    (hsize : 2*(n:ℝ)*r≤1/16) :
    cubeVertices n r⊆qCell w δ (castLattice A) := by
  intro x hx
  apply small_qnorm_mem_cell A w δ hδ
  have hnsq : nsq x≤(n:ℝ)*r := by
    calc
      _ ≤ ∑ i : Fin n,r := Finset.sum_le_sum (fun i _=>by
        rw [←sq_abs,cubeVertices_abs hr hx i]
        nlinarith [mul_nonneg hr (sub_nonneg.mpr hr')])
      _ = _ := by simp
  exact (qnorm_upper w hδ hδ' hw x).trans ((mul_le_mul_of_nonneg_left hnsq (by norm_num)).trans (by linarith))
theorem exists_strict_cell_body {n : ℕ} (A : ZVec n→+ZVec n) (w : RVec n) (δ : ℝ)
    (hw : nsq w≤1) (hδ : 0≤δ) (hδ' : δ≤1) (P : Set (RVec n)) (hPfin : P.Finite)
    (hP : P⊆qCell w δ (castLattice A)) :
    ∃ C : Set (RVec n),Convex ℝ C ∧ IsCompact C ∧ (0:RVec n)∈interior C ∧
      (∀ x∈C,-x∈C) ∧ P⊆C ∧ C⊆qCell w δ (castLattice A) := by
  classical
  let r : ℝ := 1/(32*((n:ℝ)+1))
  have hr : 0<r := by unfold r; positivity
  have hr' : r≤1 := by
    unfold r
    apply (div_le_iff₀ (by positivity : 0<32*((n:ℝ)+1))).mpr
    nlinarith
  have hsize : 2*(n:ℝ)*r≤1/16 := by
    unfold r
    have hd : 0<32*((n:ℝ)+1) := by positivity
    field_simp [hd.ne']
    nlinarith
  let E : Set (RVec n) := (P ∪ (fun x : RVec n=>-x) '' P) ∪ cubeVertices n r
  let C := convexHull ℝ E
  have hEfin : E.Finite := (hPfin.union (hPfin.image _)).union (cubeVertices_finite n r)
  have hEsub : E⊆qCell w δ (castLattice A) := by
    intro x hx
    rcases hx with (hx|⟨y,hy,rfl⟩)|hx
    · exact hP hx
    · exact qCell_symm w δ _ y (hP hy)
    · exact cubeVertices_in_cell A w δ r hw hδ hδ' hr.le hr' hsize hx
  have hEsym : ∀ x∈E,-x∈E := by
    intro x hx
    rcases hx with (hx|⟨y,hy,rfl⟩)|hx
    · exact Or.inl (Or.inr ⟨x,hx,rfl⟩)
    · exact Or.inl (Or.inl (by simpa using hy))
    · exact Or.inr (cubeVertices_symm x hx)
  have hEeq : (fun x : RVec n=>-x) '' E=E := by
    ext x
    constructor
    · rintro ⟨y,hy,rfl⟩
      exact hEsym y hy
    · intro hx
      exact ⟨-x,hEsym x hx,neg_neg x⟩
  have hCeq : (fun x : RVec n=>-x) '' C=C := by
    have h := LinearMap.image_convexHull (-(LinearMap.id : RVec n→ₗ[ℝ] RVec n)) E
    change (fun x : RVec n=>-x) '' C=convexHull ℝ ((fun x : RVec n=>-x) '' E) at h
    simpa [hEeq] using h
  have hcube : convexHull ℝ (cubeVertices n r)⊆C :=
    convexHull_mono (fun x hx=>Or.inr hx)
  let U : Set (RVec n) := (Set.univ : Set (Fin n)).pi (fun _=>Set.Ioo (-r) r)
  have hUopen : IsOpen U := isOpen_set_pi Set.finite_univ (fun _ _=>isOpen_Ioo)
  have hUzero : (0:RVec n)∈U := by
    intro i hi
    change -r<(0:ℝ) ∧ (0:ℝ)<r
    exact ⟨neg_lt_zero.mpr hr,hr⟩
  have hUC : U⊆C := by
    intro x hx
    apply hcube
    apply cube_subset_hull hr.le
    intro i
    have hi : -r<x i∧x i<r := hx i (Set.mem_univ _)
    exact abs_le.mpr ⟨hi.1.le,hi.2.le⟩
  refine ⟨C,convex_convexHull ℝ E,hEfin.isCompact_convexHull ℝ,
    (interior_maximal hUC hUopen) hUzero,?_,?_,convexHull_min hEsub (qCell_convex w δ _)⟩
  · intro x hx
    rw [←hCeq]
    exact ⟨x,hx,rfl⟩
  · intro x hx
    exact subset_convexHull ℝ E (Or.inl (Or.inl hx))
end
end FreyerHenk
#print axioms FreyerHenk.cubeVertices_finite
#print axioms FreyerHenk.cubeVertices_abs
#print axioms FreyerHenk.cubeVertices_symm
#print axioms FreyerHenk.cube_subset_hull
#print axioms FreyerHenk.cubeVertices_in_cell
#print axioms FreyerHenk.exists_strict_cell_body
