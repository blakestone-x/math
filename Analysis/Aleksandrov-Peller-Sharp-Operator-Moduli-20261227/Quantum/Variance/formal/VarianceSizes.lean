import VarianceCases
import Mathlib.Data.Nat.Choose.Basic

/-!
Counting equations in the descent lemmas, constructing lists of group sizes,
packing the transition graph, and making room for restrictions and regular zeros.
-/

namespace Variance

/-- Equation counts in the basic and cross tests. -/
theorem equation_counts {D k s r : ℕ} (hD : 9 ≤ D) (hr : 2 ≤ r)
    (hrk : r ≤ k) (hrs : r ≤ s) :
    (r * (2 * s - r) < D ↔ r ^ 2 - 1 + 2 * r * (s - r) < D - 1) ∧
    (((s < k ∧ r * s ≤ D - 1) ∨ r * s + s - r ≤ D - 1) ↔
      ((r ^ 2 - 1 + r * (s - r) < D - 1 ∧ s - r < k - r) ∨
        r ^ 2 - 1 + r * (s - r) + (s - r) < D - 1)) := by
  have hsq : 1 ≤ r ^ 2 := by
    rw [pow_two]
    exact Nat.mul_pos (by omega) (by omega)
  have hm : r ^ 2 ≤ r * s := by rw [pow_two]; exact Nat.mul_le_mul_left _ hrs
  rw [Nat.mul_sub_left_distrib, Nat.mul_sub_left_distrib, Nat.mul_sub_left_distrib,
    show r * (2 * s) = 2 * (r * s) by ring, ← pow_two,
    show 2 * r * s = 2 * (r * s) by ring,
    show 2 * r * r = 2 * r ^ 2 by ring]
  omega

/-- Size of the missing Hermitian subspace in either boundary case. -/
theorem boundary_dimension {D k r : ℕ} (hD : 9 ≤ D) (hr : 2 ≤ r)
    (he : (r < k ∧ r ^ 2 - r ≤ D - 1 ∧ D - 1 ≤ r ^ 2 - 2) ∨
      (r = k ∧ D - 1 = k ^ 2 - 2)) :
    2 ≤ r ^ 2 - (D - 1) ∧ r ^ 2 - (D - 1) ≤ r ∧ (r - 1) ^ 2 < D := by
  have hsq : (r - 1) ^ 2 + 2 * r = r ^ 2 + 1 := by
    obtain ⟨a, rfl⟩ := Nat.exists_eq_add_of_le hr
    rw [show 2 + a - 1 = 1 + a by omega]
    ring
  rcases he with h | ⟨rfl, h⟩ <;> omega

/-- Exactly t nonempty groups with prescribed total n and capacity a. -/
def packing (n t a : ℕ) : Prop :=
  ∃ sizes : List ℕ, sizes.length = t ∧ sizes.sum = n ∧
    ∀ i ∈ sizes, 1 ≤ i ∧ i ≤ a

theorem packing_of_bounds {n t a : ℕ} (hl : t ≤ n) (hu : n ≤ a * t) :
    packing n t a := by
  induction t generalizing n with
  | zero =>
    rw [Nat.mul_zero] at hu
    exact ⟨[], by simp [show n = 0 by omega]⟩
  | succ t ih =>
    have ha : 0 < a := by
      by_contra! h
      rw [show a = 0 by omega, Nat.zero_mul] at hu
      omega
    rw [Nat.mul_succ] at hu
    let j := min a (n - t)
    have hj : 1 ≤ j ∧ j ≤ a := by unfold j; omega
    have ht := Nat.le_mul_of_pos_left t ha
    have hrest : t ≤ n - j ∧ n - j ≤ a * t := by unfold j; omega
    obtain ⟨l, hlen, hsum, hall⟩ := ih hrest.1 hrest.2
    refine ⟨j :: l, by rw [List.length_cons, hlen], ?_, ?_⟩
    · rw [List.sum_cons, hsum]
      have : j ≤ n := by unfold j; omega
      omega
    · intro i hi
      rcases List.mem_cons.1 hi with rfl | h
      · exact hj
      · exact hall i h

theorem groupRange.packing {D b r a : ℕ} (hg : groupRange D b r a) :
    packing (D - r ^ 2) (b - r) a :=
  packing_of_bounds hg.2.2.2.1 hg.2.2.2.2

/-- Sizes of summands in the lower-dimensional obstruction. -/
theorem obstruction_packing {D k n : ℕ} (hk : 3 ≤ k) (hn : n ≤ D * (k - 1)) :
    ceilQuot n (k - 1) ≤ D ∧ packing n (ceilQuot n (k - 1)) (k - 1) := by
  have hp : 0 < k - 1 := by omega
  rw [Nat.mul_comm] at hn
  exact ⟨(ceilQuot_le_iff hp).2 hn, packing_of_bounds
    ((ceilQuot_le_iff hp).2 (Nat.le_mul_of_pos_left _ hp)) ((ceilQuot_le_iff hp).1 le_rfl)⟩

def diagCount (d : ℕ) : ℕ := if d % 2 = 1 then 1 else 2

def edgeCount (d : ℕ) : ℕ := (d - diagCount d) / 2

def cliqueSize (e : ℕ) : ℕ := (1 + (1 + 8 * e).sqrt) / 2

/-- The closed formula gives the largest clique fitting the available edges. -/
theorem le_cliqueSize_iff {q e : ℕ} (hq : 1 ≤ q) :
    q ≤ cliqueSize e ↔ q.choose 2 ≤ e := by
  have heq : (2 * q - 1) ^ 2 = 1 + 8 * q.choose 2 := by
    obtain ⟨a, rfl⟩ := Nat.exists_eq_add_of_le hq
    have hc := Nat.two_mul_choose_two (1 + a)
    rw [Nat.add_sub_cancel_left] at hc
    rw [show 2 * (1 + a) - 1 = 1 + 2 * a by omega]
    linarith only [hc]
  rw [cliqueSize, Nat.le_div_iff_mul_le (by decide),
    show q * 2 ≤ 1 + (1 + 8 * e).sqrt ↔ 2 * q - 1 ≤ (1 + 8 * e).sqrt by omega,
    Nat.le_sqrt', heq]
  omega

private theorem clique_fits {e q : ℕ} (he : 1 ≤ e) (hq : 2 ≤ q) (hfit : e ≤ q.choose 2) :
    let b := cliqueSize e
    let extra := e - b.choose 2
    2 ≤ b ∧ b.choose 2 + extra = e ∧ extra < b ∧
      b + (if 0 < extra then 1 else 0) ≤ q := by
  let b := cliqueSize e
  have hb : 2 ≤ b := (le_cliqueSize_iff (by decide)).2 he
  have hbc : b.choose 2 ≤ e := (le_cliqueSize_iff (by omega)).1 le_rfl
  have hnext : e < (b + 1).choose 2 := by
    by_contra! h
    exact (Nat.not_succ_le_self b) ((le_cliqueSize_iff (by omega)).2 h)
  have hbq : b ≤ q := by
    by_contra! h
    have hm := (le_cliqueSize_iff (show 1 ≤ q + 1 by omega)).1 (show q + 1 ≤ b from h)
    rw [Nat.choose_succ_succ' q 1, Nat.choose_one_right, show 1 + 1 = 2 by rfl] at hm
    omega
  rw [Nat.choose_succ_succ' b 1, Nat.choose_one_right, show 1 + 1 = 2 by rfl] at hnext
  refine ⟨hb, Nat.add_sub_of_le hbc, ?_, ?_⟩
  · change e - b.choose 2 < b
    omega
  · change b + (if 0 < e - b.choose 2 then 1 else 0) ≤ q
    rcases lt_or_eq_of_le hbq with hlt | heq
    · split <;> omega
    · rw [heq, Nat.sub_eq_zero_of_le hfit]
      simp

/-- For every transition dimension, all edge endpoints fit in the first k-2 slots.
The case k = 4 is included. -/
theorem transition_graph {k d : ℕ} (hk : 4 ≤ k) (hl : 3 ≤ d) (hu : d ≤ k) :
    let e := edgeCount d
    let b := cliqueSize e
    let extra := e - b.choose 2
    d = diagCount d + 2 * e ∧ 1 ≤ e ∧
    2 ≤ b ∧ b.choose 2 + extra = e ∧ extra < b ∧
      b + (if 0 < extra then 1 else 0) ≤ k - 2 := by
  have hpar : d = diagCount d + 2 * edgeCount d ∧ 1 ≤ edgeCount d ∧ 2 * edgeCount d < d := by
    unfold edgeCount diagCount
    split <;> omega
  refine ⟨hpar.1, hpar.2.1, clique_fits hpar.2.1 (by omega) ?_⟩
  have hm := Nat.le_mul_of_pos_right (k - 2) (show 0 < k - 2 - 1 by omega)
  rw [← Nat.two_mul_choose_two] at hm
  omega

/-- Counts for the disjoint test pairs in the complete and incomplete cases. -/
theorem pair_counts {r : ℕ} (hr : 3 ≤ r) :
    2 * r ≤ r ^ 2 - 1 ∧ 2 ≤ (r - 1) ^ 2 - 1 := by
  have hm := Nat.mul_le_mul_right r hr
  rw [← pow_two] at hm
  have hsq : 2 ^ 2 ≤ (r - 1) ^ 2 := by
    rw [pow_two, pow_two]
    exact Nat.mul_self_le_mul_self (by omega)
  omega

theorem transition_pair_counts {D k s : ℕ} (ht : transition D k s) :
    2 * k ≤ D - 1 ∧ 2 ≤ D - 1 - (2 * k - 1) := by
  obtain ⟨_, _, h, _, hk, _⟩ := ht
  have hm := Nat.mul_le_mul_left k (show 3 ≤ k - 1 by omega)
  rw [Nat.mul_comm k 3] at hm
  omega

theorem threshold_window {D k : ℕ} (hD : 9 ≤ D) (hk : 3 ≤ k) :
    D * (k - 1) < D * k - critical D k := by
  have hb := critical_bounds hD hk
  rw [Nat.mul_sub_left_distrib, Nat.mul_one]
  have hm := Nat.le_mul_of_pos_right D (show 0 < k by omega)
  omega

/-- In the construction window, both expressions for p agree and leave k free slots. -/
theorem ambient_dimensions {D k n : ℕ} (hD : 9 ≤ D) (hk : 3 ≤ k)
    (hl : D * (k - 1) < n) (hu : n ≤ D * k - critical D k) :
    k ≤ n - k ∧ (D - 1) * k - (D * k - n) = n - k ∧
      critical D k ≤ D * k - n ∧ D * k - n < D := by
  have hroom := Nat.mul_le_mul_right (k - 1) hD
  have hm := Nat.le_mul_of_pos_right D (show 0 < k by omega)
  rw [Nat.mul_sub_left_distrib D k 1, Nat.mul_one] at hl hroom
  rw [Nat.sub_mul, Nat.one_mul]
  omega

/-- Space for the restriction and for the regular zero, including D = 9. -/
theorem restriction_room {D k n : ℕ} (hD : 9 ≤ D) (hk : 3 ≤ k) (hn : D * (k - 1) < n) :
    2 * k + (D - 1) ≤ n ∧ 2 * k + k * ceilQuot (D - 1) 2 ≤ n := by
  suffices 2 * k + (D - 1) ≤ D * (k - 1) + 1 ∧
      2 * k + k * ceilQuot (D - 1) 2 ≤ D * (k - 1) + 1 by omega
  obtain ⟨c, rfl⟩ := Nat.exists_eq_add_of_le hk
  rw [show 3 + c - 1 = 2 + c by omega]
  rcases eq_or_lt_of_le hD with rfl | h
  · rw [show ceilQuot (9 - 1) 2 = 4 by decide]
    omega
  · obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le (show 10 ≤ D by omega)
    have hh : 2 * ceilQuot (10 + d - 1) 2 ≤ 10 + d := by unfold ceilQuot; omega
    have hmul := Nat.mul_le_mul_left (3 + c) hh
    have he : 10 + d - 1 = 9 + d := by omega
    constructor
    · linarith only [he, Nat.zero_le c, Nat.zero_le d, Nat.zero_le (d * c)]
    · linarith only [hmul, Nat.zero_le c, Nat.zero_le d, Nat.zero_le (d * c)]

/-- Integer step in the index bound. Removing a*k ambient coordinates stays
above the cutoff exactly for a below the stated ceiling. -/
theorem index_budget {D k n a : ℕ} (hD : 9 ≤ D) (hk : 3 ≤ k) :
    a < ceilQuot (n - (D * k - critical D k)) k ↔
    covered D k (D * k - (n - a * k)) := by
  rw [dimension_iff hD hk, lt_ceilQuot_iff (by omega), Nat.lt_sub_iff_add_lt,
    Nat.lt_sub_iff_add_lt, Nat.mul_comm k a, Nat.add_comm]

end Variance

#print axioms Variance.equation_counts
#print axioms Variance.boundary_dimension
#print axioms Variance.packing_of_bounds
#print axioms Variance.groupRange.packing
#print axioms Variance.obstruction_packing
#print axioms Variance.le_cliqueSize_iff
#print axioms Variance.transition_graph
#print axioms Variance.pair_counts
#print axioms Variance.transition_pair_counts
#print axioms Variance.threshold_window
#print axioms Variance.ambient_dimensions
#print axioms Variance.restriction_room
#print axioms Variance.index_budget
