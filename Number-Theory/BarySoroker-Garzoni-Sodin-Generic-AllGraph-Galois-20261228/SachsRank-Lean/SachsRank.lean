import Mathlib.LinearAlgebra.Matrix.Charpoly.Basic
import Mathlib.GroupTheory.Perm.Cycle.Factors
import Mathlib.Tactic
open Matrix Finset Polynomial
namespace SachsRank
variable {ι : Type*} [Fintype ι] [DecidableEq ι]
/-- A permutation's nontrivial orbits are exactly its vertex-disjoint
oriented edges and cycles. Each moved vertex must use a permitted edge. -/
def Packing (E : ι → ι → Prop) (p : Equiv.Perm ι) : Prop :=
  ∀ i, p i ≠ i → E (p i) i

def moved (p : Equiv.Perm ι) : Finset ι := univ.filter (fun i => p i ≠ i)

noncomputable def packings (E : ι → ι → Prop) : Finset (Equiv.Perm ι) := by
  classical
  exact univ.filter (Packing E)

omit [Fintype ι] [DecidableEq ι] in
theorem id_packing (E : ι → ι → Prop) : Packing E (Equiv.refl ι) := by
  intro i h
  exact (h rfl).elim

theorem packings_nonempty (E : ι → ι → Prop) : (packings E).Nonempty := by
  classical
  refine ⟨Equiv.refl ι, ?_⟩
  simp [packings, id_packing]

noncomputable def capacity (E : ι → ι → Prop) : ℕ :=
  ((packings E).image (fun p => (moved p).card)).max' ((packings_nonempty E).image _)

theorem moved_le_capacity (E : ι → ι → Prop) (p : Equiv.Perm ι) (hp : Packing E p) :
    (moved p).card ≤ capacity E := by
  classical
  apply Finset.le_max'
  apply Finset.mem_image_of_mem
  simp [packings, hp]


theorem capacity_attained (E : ι → ι → Prop) :
    ∃ p : Equiv.Perm ι, Packing E p ∧ (moved p).card = capacity E := by
  classical
  have h := Finset.max'_mem ((packings E).image (fun p => (moved p).card))
    ((packings_nonempty E).image _)
  change capacity E ∈ _ at h
  obtain ⟨p,hp,hc⟩ := Finset.mem_image.mp h
  exact ⟨p, by simpa [packings] using hp, hc⟩

theorem moved_eq_support (p : Equiv.Perm ι) : moved p = p.support := by
  ext i
  simp [moved, Equiv.Perm.mem_support]

theorem packing_iff_cycles (E : ι → ι → Prop) (p : Equiv.Perm ι) :
    Packing E p ↔ ∀ c ∈ p.cycleFactorsFinset, Packing E c := by
  constructor
  · intro hp c hc i hi
    have hh := (Equiv.Perm.mem_cycleFactorsFinset_iff.mp hc).2 i
      (Equiv.Perm.mem_support.mpr hi)
    rw [hh] at hi ⊢
    exact hp i hi
  · intro hp i hi
    obtain ⟨c,hc,hi'⟩ := Equiv.Perm.mem_support_iff_mem_support_of_mem_cycleFactorsFinset.mp
      (Equiv.Perm.mem_support.mpr hi)
    have hh := (Equiv.Perm.mem_cycleFactorsFinset_iff.mp hc).2 i hi'
    rw [← hh]
    exact hp c hc i (Equiv.Perm.mem_support.mp hi')

/-- Actual vertex-disjoint nontrivial cycle family. Length-two cycles
correspond to single undirected edges. -/
def CycleFamily (E : ι → ι → Prop) (s : Finset (Equiv.Perm ι)) : Prop :=
  (∀ p ∈ s, p.IsCycle ∧ Packing E p) ∧ (s : Set (Equiv.Perm ι)).Pairwise Equiv.Perm.Disjoint

theorem packing_family_equiv (E : ι → ι → Prop) (s : Finset (Equiv.Perm ι)) :
    CycleFamily E s ↔ ∃ p : Equiv.Perm ι, Packing E p ∧ p.cycleFactorsFinset = s := by
  constructor
  · rintro ⟨hcy,hdis⟩
    let p := s.noncommProd id (hdis.mono' fun _ _ => Equiv.Perm.Disjoint.commute)
    have hfac : p.cycleFactorsFinset = s := by
      apply Equiv.Perm.cycleFactorsFinset_eq_finset.mpr
      exact ⟨fun c hc => (hcy c hc).1, hdis, rfl⟩
    refine ⟨p, (packing_iff_cycles E p).mpr ?_, hfac⟩
    intro c hc
    exact (hcy c (hfac ▸ hc)).2
  · rintro ⟨p,hp,rfl⟩
    exact ⟨fun c hc => ⟨(Equiv.Perm.mem_cycleFactorsFinset_iff.mp hc).1,
      (packing_iff_cycles E p).mp hp c hc⟩, Equiv.Perm.cycleFactorsFinset_pairwise_disjoint p⟩


def covered (s : Finset (Equiv.Perm ι)) : Finset ι :=
  s.biUnion Equiv.Perm.support

theorem covered_cycles (p : Equiv.Perm ι) :
    covered p.cycleFactorsFinset = moved p := by
  ext i
  rw [moved_eq_support, covered, Finset.mem_biUnion]
  exact Equiv.Perm.mem_support_iff_mem_support_of_mem_cycleFactorsFinset.symm

theorem family_capacity (E : ι → ι → Prop) (s : Finset (Equiv.Perm ι))
    (hs : CycleFamily E s) : (covered s).card ≤ capacity E := by
  obtain ⟨p,hp,hfac⟩ := (packing_family_equiv E s).mp hs
  rw [← hfac, covered_cycles]
  exact moved_le_capacity E p hp

theorem family_capacity_attained (E : ι → ι → Prop) :
    ∃ s : Finset (Equiv.Perm ι), CycleFamily E s ∧ (covered s).card = capacity E := by
  obtain ⟨p,hp,hcard⟩ := capacity_attained E
  refine ⟨p.cycleFactorsFinset, (packing_family_equiv E _).mpr ⟨p,hp,rfl⟩, ?_⟩
  rw [covered_cycles, hcard]

variable {R : Type*} [CommRing R]

/-- Permanent zero factor from the actual determinant expansion for
a zero-diagonal matrix supported on E. This holds for all weights,
including degenerate complex specializations. -/
theorem zero_factor (E : ι → ι → Prop) (A : Matrix ι ι R)
    (hdiag : ∀ i, A i i = 0) (hsupport : ∀ i j, ¬ E i j → A i j = 0) :
    (X : R[X])^(Fintype.card ι-capacity E) ∣ A.charpoly := by
  classical
  rw [Matrix.charpoly, Matrix.det_apply]
  apply Finset.dvd_sum
  intro p _
  change (X : R[X])^(Fintype.card ι-capacity E) ∣
    (Equiv.Perm.sign p : ℤ) • ∏ i, Matrix.charmatrix A (p i) i
  rw [zsmul_eq_mul]
  apply dvd_mul_of_dvd_right
  by_cases hp : Packing E p
  · have hcard : Fintype.card ι - capacity E ≤ (univ.filter (fun i => p i = i)).card := by
      have hsum := Finset.card_filter_add_card_filter_not (s:= (univ : Finset ι))
        (p:=fun i => p i = i)
      have hle := moved_le_capacity E p hp
      change (univ.filter (fun i => ¬ p i = i)).card ≤ capacity E at hle
      simp only [Finset.card_univ] at hsum
      omega
    have hfix : (∏ i ∈ univ.filter (fun i => p i = i), Matrix.charmatrix A (p i) i) =
        (X : R[X]) ^ (univ.filter (fun i => p i = i)).card := by
      rw [← Finset.prod_const]
      apply Finset.prod_congr rfl
      intro i hi
      rw [Finset.mem_filter] at hi
      rw [hi.2, Matrix.charmatrix_apply_eq, hdiag]
      simp
    rw [← Finset.prod_filter_mul_prod_filter_not univ (fun i => p i = i), hfix]
    refine dvd_mul_of_dvd_left ?_ _
    exact pow_dvd_pow X hcard
  · unfold Packing at hp
    push Not at hp
    obtain ⟨i, hi, he⟩ := hp
    have hz : Matrix.charmatrix A (p i) i = 0 := by
      rw [Matrix.charmatrix_apply_ne _ _ _ hi, hsupport _ _ he]
      simp
    have hprod : (∏ j, Matrix.charmatrix A (p j) j) = 0 :=
      Finset.prod_eq_zero (Finset.mem_univ i) hz
    rw [hprod]
    exact dvd_zero _


theorem coeff_zero_below (E : ι → ι → Prop) (A : Matrix ι ι R)
    (hdiag : ∀ i, A i i = 0) (hsupport : ∀ i j, ¬ E i j → A i j = 0)
    (d : ℕ) (hd : d < Fintype.card ι - capacity E) :
    A.charpoly.coeff d = 0 :=
  Polynomial.X_pow_dvd_iff.mp (zero_factor E A hdiag hsupport) d hd

/-- Canonical edge-supported weighted adjacency matrix. For symmetric E
and symmetric weights the matrix is symmetric. -/
def adjacency (E : ι → ι → Prop) [DecidableRel E] (w : ι → ι → R) : Matrix ι ι R :=
  fun i j => if E i j then w i j else 0

omit [Fintype ι] [DecidableEq ι] in
theorem adjacency_symmetric (E : ι → ι → Prop) [DecidableRel E]
    (hs : Symmetric E) (w : ι → ι → R) (hw : ∀ i j, w i j = w j i) :
    (adjacency E w).transpose = adjacency E w := by
  ext i j
  have h : E j i ↔ E i j := ⟨fun h => hs h, fun h => hs h⟩
  simp only [Matrix.transpose_apply, adjacency, h, hw j i]

theorem adjacency_zero_factor (E : ι → ι → Prop) [DecidableRel E]
    (hi : ∀ i, ¬ E i i) (w : ι → ι → R) :
    (X : R[X])^(Fintype.card ι-capacity E) ∣ (adjacency E w).charpoly := by
  apply zero_factor E
  · intro i; simp [adjacency, hi i]
  · intro i j hij; simp [adjacency, hij]

end SachsRank
#print axioms SachsRank.Packing
#print axioms SachsRank.moved
#print axioms SachsRank.packings
#print axioms SachsRank.id_packing
#print axioms SachsRank.packings_nonempty
#print axioms SachsRank.capacity
#print axioms SachsRank.moved_le_capacity
#print axioms SachsRank.capacity_attained
#print axioms SachsRank.moved_eq_support
#print axioms SachsRank.packing_iff_cycles
#print axioms SachsRank.CycleFamily
#print axioms SachsRank.packing_family_equiv
#print axioms SachsRank.covered
#print axioms SachsRank.covered_cycles
#print axioms SachsRank.family_capacity
#print axioms SachsRank.family_capacity_attained
#print axioms SachsRank.zero_factor
#print axioms SachsRank.coeff_zero_below
#print axioms SachsRank.adjacency
#print axioms SachsRank.adjacency_symmetric
#print axioms SachsRank.adjacency_zero_factor
