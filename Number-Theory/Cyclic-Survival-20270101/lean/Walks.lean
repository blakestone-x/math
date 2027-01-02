import Count
import Strip

/-!
# Interior parity multiplicities for the joint count

The cumulative signs are +1 followed by an interior list l of length 2h−1.
The terminal product −1 is fixed, and is not counted among the interior
positions. A positive entry in l corresponds to an even interior exponent.
The main theorem `Walks.multiplicity` resolves the number of surviving
lists for every pair of interior parity counts, including all zero cases.
-/

namespace Walks

open SurvivalCount
noncomputable section

/-- The two descriptions of the negative-product test agree at each cut. -/
theorem test_sweep (a : Int) (l : List Int) :
    Strip.test 3 a l ↔ sweep (-1) a l := by
  induction l generalizing a with
  | nil => simp [Strip.test, sweep]
  | cons b l ih =>
    rw [Strip.test, sweep, ih, Int.dvd_iff_emod_eq_zero,
      show b+l.sum + (-1)*(a+b) = l.sum-a by rw [Int.neg_one_mul]; omega]

theorem signed_counts {l : List Int} (hl : Signed l) :
    l.count 1 + l.count (-1) = l.length ∧
    (l.count 1 : Int) - l.count (-1) = l.sum := by
  induction l with
  | nil => decide
  | cons b l ih =>
    specialize ih (fun c hc => hl c (by simp [hc]))
    rcases hl b (by simp) with h|h
    · rw [h, List.count_cons_self, List.count_cons_of_ne (by decide : (1:Int) ≠ -1),
          List.length_cons, List.sum_cons]
      omega
    · rw [h, List.count_cons_self, List.count_cons_of_ne (by decide : (-1:Int) ≠ 1),
          List.length_cons, List.sum_cons]
      omega

/-- The interior sum is ±1. The third possible start at vertex 1 would
give interior sum −3, which fails the first modulo-3 test. -/
theorem interior_sum {l : List Int} (hl : Signed l) (ho : l.length % 2 = 1)
    (ht : Strip.test 3 0 (1::l)) : l.sum = -1 ∨ l.sum = 1 := by
  have hs : Signed (1::l) := by simpa [Signed] using hl
  have hp := Strip.signed_parity hl
  have hx : 2*((4+(1::l).sum)/2) = 4 + (1::l).sum := by
    rw [List.sum_cons]
    omega
  have hb := Strip.start_bounds (n := 4) (by decide) hs hx ht
  have hfirst : ¬ 3 ∣ l.sum-0 := (show (¬ 3 ∣ l.sum-0) ∧ _ from ht).1
  rw [List.sum_cons] at hb
  omega

theorem possible_counts {h : Nat} (hh : 0 < h) {l : List Int} (hl : Signed l)
    (hlen : l.length = 2*h-1) (ht : Strip.test 3 0 (1::l)) :
    (l.count 1 = h-1 ∧ l.count (-1) = h) ∨
    (l.count 1 = h ∧ l.count (-1) = h-1) := by
  have hs := interior_sum hl (by omega) ht
  have hc := signed_counts hl
  omega

/-- Separate the two starts of the three-state residue walk. -/
theorem starts (l : List Int) :
    (walk 1 0 l ↔ (1+l.sum)%3 = 0 ∧ Strip.test 3 0 (1::l)) ∧
    (walk 0 1 l ↔ (1+l.sum)%3 = 2 ∧ Strip.test 3 0 (1::l)) := by
  have h0 := walk_iff 0 (1::l)
  have h2 := walk_iff (-1) (1::l)
  rw [walk, walk_mod _ 1 _ 0 l (by decide) (by decide)] at h0
  rw [walk, walk_mod _ 0 _ 1 l (by decide) (by decide)] at h2
  simp only [test_sweep]
  constructor
  · simpa using h0
  · simpa using h2

theorem walks_by_counts {h : Nat} (hh : 0 < h) {l : List Int} (hl : Signed l)
    (hlen : l.length = 2*h-1) :
    (walk 1 0 l ↔ Strip.test 3 0 (1::l) ∧ l.count 1 = h-1 ∧ l.count (-1) = h) ∧
    (walk 0 1 l ↔ Strip.test 3 0 (1::l) ∧ l.count 1 = h ∧ l.count (-1) = h-1) := by
  rw [(starts l).1, (starts l).2]
  by_cases ht : Strip.test 3 0 (1::l)
  · have hs := interior_sum hl (by omega) ht
    have hc := signed_counts hl
    simp only [ht, and_true, true_and]
    omega
  · simp [ht]

/-- Each extra pair of steps doubles the number of walks. -/
theorem center_paths (m : Nat) (y : Int) :
    paths (2*m+2) 0 y = 2 * paths (2*m) 0 y := path_two _ _

theorem path_counts (m : Nat) :
    paths (2*m+1) 1 0 = 2^m ∧ paths (2*m+1) 0 1 = 2^m := by
  induction m with
  | zero =>
    simp [paths, total, bit, walk]
  | succ m ih =>
    rw [show 2*(m+1)+1 = (2*m+1)+2 by omega, path_two, ih.2, Int.pow_succ]
    rw [path_pos] at ih
    rw [show 2*m+1+2 = 2*m+2+1 by omega, path_pos, center_paths, ih.1]
    omega

/-- h is half the gap count. The two indices p,q count even and odd
interior exponents, respectively. -/
def count (h p q : Nat) : Int :=
  total (2*h-1) (fun l =>
    bit (Strip.test 3 0 (1::l) ∧ l.count 1 = p ∧ l.count (-1) = q))

theorem two_counts {h : Nat} (hh : 0 < h) :
    count h (h-1) h = 2^(h-1) ∧ count h h (h-1) = 2^(h-1) := by
  have hpaths := path_counts (h-1)
  rw [show 2*(h-1)+1 = 2*h-1 by omega] at hpaths
  constructor
  · rw [← hpaths.1]
    unfold count paths
    apply Strip.total_congr_length
    intro l hl hlen
    rw [(walks_by_counts hh hl hlen).1]
  · rw [← hpaths.2]
    unfold count paths
    apply Strip.total_congr_length
    intro l hl hlen
    rw [(walks_by_counts hh hl hlen).2]

/-- Exactly 2^(h−1) lists of each of the two stated types survive, and
no list of any other type does. -/
theorem multiplicity {h : Nat} (hh : 0 < h) (p q : Nat) :
    count h p q = if (p=h-1 ∧ q=h) ∨ (p=h ∧ q=h-1) then 2^(h-1) else 0 := by
  split
  · next he =>
      rcases he with ⟨rfl,rfl⟩|⟨rfl,rfl⟩
      · exact (two_counts hh).1
      · exact (two_counts hh).2
  · next he =>
      unfold count
      refine Eq.trans ?_ (total_zero (2*h-1))
      apply Strip.total_congr_length
      intro l hl hlen
      have hfalse : ¬ (Strip.test 3 0 (1::l) ∧ l.count 1 = p ∧ l.count (-1) = q) := by
        rintro ⟨ht,rfl,rfl⟩
        exact he (possible_counts hh hl hlen ht)
      exact if_neg hfalse

end
end Walks
