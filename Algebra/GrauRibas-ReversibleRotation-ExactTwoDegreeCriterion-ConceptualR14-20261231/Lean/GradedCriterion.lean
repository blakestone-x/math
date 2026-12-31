import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Group.Hom.Defs
import Mathlib.Data.Nat.Find
namespace GradedReversibility
open scoped BigOperators
variable {R:Type*} [Ring R]

/-- A truncated graded additive decomposition. The product axioms say that the projections
really select the homogeneous degree of each homogeneous product. The low nonzero hypothesis
includes the scalar layer as well as all lower degrees, and is precisely the nondecomposable
penultimate-relation subcase in a connected tensor algebra over a field. -/
structure Data (n:ℕ) where
  piece : ℕ → R →+ R
  decompose : ∀ x:R, (∑ i ∈ Finset.range (n+1),piece i x)=x
  homogeneous : ∀ i j k:ℕ,∀ x y:R,
    piece k (piece i x * piece j y)=if k=i+j then piece i x * piece j y else 0
  vanish : ∀ i j:ℕ,n<i+j→∀ x y:R,piece i x*piece j y=0
  low_nonzero : ∀ i j:ℕ,i+j<n→∀ x y:R,piece i x≠0→piece j y≠0→piece i x*piece j y≠0
  top_zero_rotate : ∀ i j:ℕ,i+j=n→∀ x y:R,piece i x*piece j y=0→piece j y*piece i x=0

variable {n:ℕ} (D:Data (R:=R) n)

lemma product_expansion (x y:R) : x*y=∑ i∈Finset.range (n+1),∑ j∈Finset.range (n+1),D.piece i x*D.piece j y := by
  calc
    x*y=(∑ i∈Finset.range (n+1),D.piece i x)*(∑ j∈Finset.range (n+1),D.piece j y) := by rw [D.decompose,D.decompose]
    _=_ := by rw [Finset.sum_mul]; simp_rw [Finset.mul_sum]
#print axioms product_expansion

lemma leading_exists (x:R) (hx:x≠0) : ∃ i:ℕ,i≤n ∧ D.piece i x≠0 ∧ ∀ k<i,D.piece k x=0 := by
  classical
  have hex:∃ i:ℕ,i≤n ∧ D.piece i x≠0 := by
    by_contra! h
    apply hx
    rw [←D.decompose x]
    apply Finset.sum_eq_zero
    intro k hk
    exact h k (by have hh:=Finset.mem_range.mp hk; omega)
  let i:=Nat.find hex
  have hi:=Nat.find_spec hex
  refine ⟨i,hi.1,hi.2,?_⟩
  intro k hk
  by_contra hne
  have hki: k≤n:=by omega
  exact (Nat.not_lt_of_ge (Nat.find_min' hex ⟨hki,hne⟩)) hk
#print axioms leading_exists

lemma leading_component {x y:R} {i j:ℕ} (hi:i≤n) (hj:j≤n)
    (hxi:∀ k<i,D.piece k x=0) (hyj:∀ k<j,D.piece k y=0) :
    D.piece (i+j) (x*y)=D.piece i x*D.piece j y := by
  rw [product_expansion D x y,map_sum]
  simp_rw [map_sum]
  calc
    _ = ∑ b∈Finset.range (n+1),D.piece (i+j) (D.piece i x*D.piece b y) := by
      apply Finset.sum_eq_single i
      · intro a ha hne
        by_cases hlt:a<i
        · simp [hxi a hlt]
        · apply Finset.sum_eq_zero
          intro b hb
          by_cases hblt:b<j
          · simp [hyj b hblt]
          · rw [D.homogeneous,if_neg (by omega)]
      · intro h;
        exfalso; apply h; simp [Finset.mem_range]; omega
    _ = D.piece (i+j) (D.piece i x*D.piece j y) := by
      apply Finset.sum_eq_single j
      · intro b hb hne
        rw [D.homogeneous,if_neg (by omega)]
      · intro h; exfalso; apply h; simp [Finset.mem_range]; omega
    _ = _ := by rw [D.homogeneous,if_pos rfl]
#print axioms leading_component

lemma product_at_top {x y:R} {i j:ℕ} (hi:i≤n) (hj:j≤n) (hij:i+j=n)
    (hxi:∀ k<i,D.piece k x=0) (hyj:∀ k<j,D.piece k y=0) :
    x*y=D.piece i x*D.piece j y := by
  rw [product_expansion D x y]
  calc
    _ = ∑ b∈Finset.range (n+1),D.piece i x*D.piece b y := by
      apply Finset.sum_eq_single i
      · intro a ha hne
        by_cases hlt:a<i
        · simp [hxi a hlt]
        · apply Finset.sum_eq_zero
          intro b hb
          by_cases hblt:b<j
          · simp [hyj b hblt]
          · exact D.vanish a b (by omega) x y
      · intro h; exfalso; apply h; simp [Finset.mem_range]; omega
    _ = _ := by
      apply Finset.sum_eq_single j
      · intro b hb hne
        by_cases hlt:b<j
        · simp [hyj b hlt]
        · exact D.vanish i b (by omega) x y
      · intro h; exfalso; apply h; simp [Finset.mem_range]; omega
#print axioms product_at_top

lemma product_above_top {x y:R} {i j:ℕ} (hij:n<i+j)
    (hxi:∀ k<i,D.piece k x=0) (hyj:∀ k<j,D.piece k y=0) : x*y=0 := by
  rw [product_expansion D x y]
  apply Finset.sum_eq_zero
  intro a ha
  apply Finset.sum_eq_zero
  intro b hb
  by_cases hal:a<i
  · simp [hxi a hal]
  by_cases hbl:b<j
  · simp [hyj b hbl]
  exact D.vanish a b (by omega) x y
#print axioms product_above_top

theorem reversible_of_nondecomposable_penultimate (D:Data (R:=R) n) (x y:R) (hxy:x*y=0) : y*x=0 := by
  by_cases hx:x=0
  · simp [hx]
  by_cases hy:y=0
  · simp [hy]
  obtain ⟨i,hi,hxi,hxlt⟩:=leading_exists D x hx
  obtain ⟨j,hj,hyj,hylt⟩:=leading_exists D y hy
  by_cases hlt:i+j<n
  · exfalso
    apply D.low_nonzero i j hlt x y hxi hyj
    rw [←leading_component D hi hj hxlt hylt,hxy,map_zero]
  by_cases heq:i+j=n
  · rw [product_at_top D hj hi (by omega) hylt hxlt]
    apply D.top_zero_rotate i j heq x y
    rw [←product_at_top D hi hj heq hxlt hylt,hxy]
  · exact product_above_top D (by omega) hylt hxlt
#print axioms reversible_of_nondecomposable_penultimate
end GradedReversibility
