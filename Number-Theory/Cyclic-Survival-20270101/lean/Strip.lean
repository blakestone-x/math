import Count
import Rotations

/-!
# From a modular sweep to reflected walks

For product −1, the signed sum at a cut is the sum strictly after the
current step, minus the sum strictly before it. We count the lists of
cumulative signs, including a leading +1 but omitting the terminal −1.
When n and k are even the strip has n−1 vertices and the test modulus is n−1.

The main equality is `Strip.trace_eq_twice`. The proof works directly with
the lists being summed. It pairs a list with its global negation only after
accounting for the unique initial vertex of each surviving list.
-/

namespace Strip

open SurvivalCount
noncomputable section

def inside (n x y : Int) : List Int → Prop
  | [] => 0 < x ∧ x < n ∧ x = y
  | b::l => 0 < x ∧ x < n ∧ inside n (x-b) y l

def paths (n x y : Int) (k : Nat) := total k (fun l => bit (inside n x y l))

def trace (n k : Nat) : Int :=
  ((List.range n).map (fun i : Nat => paths n i ((n:Int)-i) k)).sum

/-- f is the modulus and a is the sum of the signs strictly before the cut. -/
def test (f a : Int) : List Int → Prop
  | [] => True
  | b::l => (¬ f ∣ l.sum - a) ∧ test f (a+b) l

/-- Count the lists of k signs that start with +1 and pass at every cut. -/
def negativeTotal (n k : Nat) : Int :=
  total (k-1) (fun l => bit (test ((n:Int)-1) 0 (1::l)))

theorem signed_parity {l : List Int} (hl : Signed l) :
    l.sum % 2 = (l.length : Int) % 2 := by
  induction l with
  | nil => rfl
  | cons b l ih =>
    have hb := hl b (by simp)
    specialize ih (fun c hc => hl c (by simp [hc]))
    rw [List.sum_cons, List.length_cons]
    rcases hb with h | h <;> omega

theorem inside_end {n x y : Int} {l : List Int} (h : inside n x y l) :
    x-l.sum = y := by
  induction l generalizing x with
  | nil => simpa [inside] using h.2.2
  | cons b l ih =>
    rw [inside] at h
    rw [List.sum_cons]
    have := ih h.2.2
    omega

/-- On the step x → x−b the tested sum is 2x−n−b. Crossing the edge
between 0 and 1 gives exactly −(n−1). -/
theorem same_side {l : List Int} {n x a : Int} (hl : Signed l)
    (hx : 2*x = n + l.sum - a) (ht : test (n-1) a l) :
    x ≤ 0 ↔ x-l.sum ≤ 0 := by
  induction l generalizing x a with
  | nil => simp
  | cons b l ih =>
    rw [test] at ht
    rw [List.sum_cons] at hx ⊢
    have hb := hl b (by simp)
    have hs : Signed l := fun c hc => hl c (by simp [hc])
    have hw : l.sum-a ≠ -(n-1) := by
      intro h
      exact ht.1 ⟨-1, by rw [Int.mul_neg_one, h]⟩
    have e : x ≤ 0 ↔ x-b ≤ 0 := by rcases hb with h|h <;> omega
    rw [e, ih (x := x-b) hs (by omega) ht.2]
    omega

theorem start_bounds {l : List Int} {n x : Int} (hn : 4 ≤ n)
    (hl : Signed l) (hx : 2*x = n+l.sum) (ht : test (n-1) 0 l) :
    0 < x ∧ x < n := by
  have h := same_side (x := x) hl (by omega) ht
  omega

/-- With the start in the strip, a step passes iff it stays in the strip.
In the interior its tested sum is odd and has magnitude strictly below n−1. -/
theorem step_iff {n x b : Int} (hn : 4 ≤ n) (he : n % 2 = 0)
    (hx : 0 < x) (hy : x < n) (hb : b = 1 ∨ b = -1) :
    (¬ (n-1) ∣ 2*x-n-b) ↔ 0 < x-b ∧ x-b < n := by
  constructor
  · intro h
    have lo : 2*x-n-b ≠ -(n-1) := by
      intro e
      exact h ⟨-1, by rw [Int.mul_neg_one, e]⟩
    have hi : 2*x-n-b ≠ n-1 := by
      intro e
      exact h ⟨1, by rw [Int.mul_one, e]⟩
    rcases hb with h|h <;> omega
  · intro h
    apply Rotations.small_not_dvd (by omega) <;> rcases hb with h|h <;> omega

theorem inside_test {l : List Int} {n x a : Int} (hn : 4 ≤ n) (he : n % 2 = 0)
    (hl : Signed l) (hx : 2*x = n+l.sum-a) :
    inside n x (x-l.sum) l ↔ 0 < x ∧ x < n ∧ test (n-1) a l := by
  induction l generalizing x a with
  | nil => simp [inside, test]
  | cons b l ih =>
    have hb := hl b (by simp)
    have hs : Signed l := fun c hc => hl c (by simp [hc])
    rw [List.sum_cons] at hx ⊢
    rw [inside, test, show x-(b+l.sum) = x-b-l.sum by omega,
        ih (x := x-b) (a := a+b) hs (by omega), show l.sum-a = 2*x-n-b by omega]
    constructor
    · rintro ⟨h₁, h₂, h₃, h₄, h₅⟩
      exact ⟨h₁, h₂, (step_iff hn he h₁ h₂ hb).2 ⟨h₃,h₄⟩, h₅⟩
    · rintro ⟨h₁, h₂, hw, ht⟩
      obtain ⟨h₃, h₄⟩ := (step_iff hn he h₁ h₂ hb).1 hw
      exact ⟨h₁, h₂, h₃, h₄, ht⟩

/-- For even length, the start is uniquely determined by the signed sum.
No additional choices are lost in taking the integer half. -/
theorem inside_iff {l : List Int} {n : Int} (x : Int) (hn : 4 ≤ n)
    (he : n % 2 = 0) (hl : Signed l) (hk : l.length % 2 = 0) :
    inside n x (n-x) l ↔ x = (n+l.sum)/2 ∧ test (n-1) 0 l := by
  have hpar := signed_parity hl
  constructor
  · intro h
    have hsum := inside_end h
    refine ⟨by omega, ?_⟩
    rw [← hsum] at h
    exact ((inside_test hn he hl (x := x) (a := 0) (by omega)).1 h).2.2
  · rintro ⟨h, ht⟩
    have hx : 2*x = n+l.sum := by omega
    obtain ⟨hx₁,hx₂⟩ := start_bounds hn hl hx ht
    rw [show n-x = x-l.sum by omega]
    exact (inside_test hn he hl (a := 0) (by omega)).2 ⟨hx₁,hx₂,ht⟩

/-! ## Summing over the possible starts -/

theorem sum_last (l : List Int) (a : Int) : (l++[a]).sum = l.sum+a := by
  induction l with
  | nil => simp
  | cons b l ih => simp [ih, Int.add_assoc]

theorem sum_unique (x : Int) (p : Prop) (m : Nat) :
    ((List.range m).map (fun i : Nat => bit ((i:Int) = x ∧ p))).sum =
      bit (0 ≤ x ∧ x < m ∧ p) := by
  induction m with
  | zero => simp [bit]; omega
  | succ m ih =>
    rw [List.range_succ, List.map_append, List.map_singleton, sum_last, ih]
    unfold bit
    repeat' split
    all_goals first | omega | grind

theorem one_start {l : List Int} {n : Nat} (hn : 4 ≤ n) (he : n % 2 = 0)
    (hl : Signed l) (hk : l.length % 2 = 0) :
    ((List.range n).map
      (fun i : Nat => bit (inside n i ((n:Int)-i) l))).sum =
      bit (test ((n:Int)-1) 0 l) := by
  have hn' : 4 ≤ (n:Int) := by omega
  have he' : (n:Int) % 2 = 0 := by omega
  simp only [inside_iff _ hn' he' hl hk, sum_unique]
  by_cases ht : test ((n:Int)-1) 0 l
  · have hpar := signed_parity hl
    obtain ⟨hx,hy⟩ := start_bounds (x := ((n:Int)+l.sum)/2) hn' hl (by omega) ht
    simp [ht, Int.le_of_lt hx, hy]
  · simp [ht]

theorem swap (k : Nat) (is : List Nat) (f : Nat → List Int → Int) :
    (is.map (fun i => total k (f i))).sum =
    total k (fun l => (is.map (fun i => f i l)).sum) := by
  induction is with
  | nil => simp [total_zero]
  | cons i is ih => simp only [List.map_cons, List.sum_cons, ih, total_add]

theorem total_congr_length {k : Nat} {f g : List Int → Int}
    (h : ∀ l, Signed l → l.length = k → f l = g l) : total k f = total k g := by
  induction k generalizing f g with
  | zero => exact h [] (by simp [Signed]) rfl
  | succ k ih =>
    rw [total,total]
    congr 1
    · apply ih
      intro l hl he
      exact h (1::l) (by simpa [Signed] using hl) (by simp [he])
    · apply ih
      intro l hl he
      exact h ((-1)::l) (by simpa [Signed] using hl) (by simp [he])

theorem trace_count {n k : Nat} (hn : 4 ≤ n) (he : n % 2 = 0) (hk : k % 2 = 0) :
    trace n k = total k (fun l => bit (test ((n:Int)-1) 0 l)) := by
  unfold trace paths
  rw [swap k (List.range n) (fun i l => bit (inside n i ((n:Int)-i) l))]
  apply total_congr_length
  intro l hl hlen
  exact one_start hn he hl (by omega)

/-! ## Pairing opposite initial steps -/

theorem sum_neg (l : List Int) : (l.map Neg.neg).sum = -l.sum := by
  induction l with
  | nil => simp
  | cons b l ih => simp only [List.map_cons, List.sum_cons, ih]; omega

theorem test_neg (f a : Int) (l : List Int) :
    test f (-a) (l.map Neg.neg) ↔ test f a l := by
  induction l generalizing a with
  | nil => simp [test]
  | cons b l ih =>
    rw [List.map_cons, test, test, sum_neg,
      show -l.sum - -a = -(l.sum-a) by omega, Int.dvd_neg,
      show -a + -b = -(a+b) by omega, ih]

theorem total_neg (k : Nat) (f : List Int → Int) :
    total k (fun l => f (l.map Neg.neg)) = total k f := by
  induction k generalizing f with
  | zero => rfl
  | succ k ih =>
    simp only [total, List.map_cons, Int.neg_neg]
    rw [ih (fun l => f ((-1)::l)), ih (fun l => f (1::l)), Int.add_comm]

theorem half (f : Int) (m : Nat) :
    total m (fun l => bit (test f 0 ((-1)::l))) =
    total m (fun l => bit (test f 0 (1::l))) := by
  rw [← total_neg m (fun l => bit (test f 0 ((-1)::l)))]
  apply total_congr
  intro l _
  have h := test_neg f 0 (1::l)
  rw [Int.neg_zero, List.map_cons] at h
  rw [h]

/-- The full trace counts both initial steps. Fixing the first cumulative
sign to +1 cuts the count exactly in half for every positive even length. -/
theorem trace_eq_twice {n k : Nat} (hn : 4 ≤ n) (he : n % 2 = 0)
    (hpos : 0 < k) (hk : k % 2 = 0) :
    trace n k = 2 * negativeTotal n k := by
  rw [trace_count hn he hk]
  cases k with
  | zero => contradiction
  | succ m =>
    rw [total, half, negativeTotal, Nat.succ_sub_one]
    omega

end
end Strip
