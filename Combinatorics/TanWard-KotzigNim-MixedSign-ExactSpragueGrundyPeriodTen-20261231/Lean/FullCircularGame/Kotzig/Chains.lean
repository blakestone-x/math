import Kotzig.Game
namespace Kotzig

theorem plus_lt (n v : ℕ) (h : v+1<n) : plus n v=v+1 := Nat.mod_eq_of_lt h

theorem plus_last (n : ℕ) (hn : 0<n) : plus n (n-1)=0 := by
  unfold plus; rw [show n-1+1=n by omega, Nat.mod_self]

theorem minus_two (n v : ℕ) (h : 2≤v) (hv : v<n) : minus n v=v-2 := by
  unfold minus
  rw [show v+n-2=(v-2)+n by omega,Nat.add_mod_right, Nat.mod_eq_of_lt (by omega)]

theorem minus_one (n : ℕ) (hn : 3≤n) : minus n 1=n-1 := by
  unfold minus; rw [Nat.mod_eq_of_lt (by omega)]; omega

theorem minus_zero (n : ℕ) (_hn : 3≤n) : minus n 0=n-2 := by
  unfold minus; simp

def forward (n v : ℕ) := (Finset.range n).filter (fun x => v<x)

@[simp] theorem mem_forward (n v x : ℕ) : x ∈ forward n v ↔ v<x ∧ x<n := by
  simp [forward,and_comm]

theorem forward_erase (n v : ℕ) : (forward n v).erase (v+1)=forward n (v+1) := by
  ext x; simp; omega

theorem forward_value (n v : ℕ) (h : 2≤v) (hv : v<n) :
    circ n v (forward n v) = (n-1-v)%2 := by
  unfold circ
  by_cases he : v+1<n
  · rw [value_plus]
    · rw [plus_lt n v he, forward_erase, ← show circ n (v+1) (forward n (v+1)) =
          value (plus n) (minus n) (v+1) (forward n (v+1)) from rfl,
          forward_value n (v+1) (by omega) he, flip_eq]
      split <;> omega
    · rw [plus_lt n v he]; simp [he]
    · rw [minus_two n v h hv]; simp
  · have hv' : v=n-1 := by omega
    rw [value_terminal]
    · omega
    · rw [hv', plus_last n (by omega)]; simp
    · rw [minus_two n v h hv]; simp
termination_by n-v
decreasing_by omega

/-- A descending chain of r unused vertices below the current l+2r. -/
def backward (l r : ℕ) := (Finset.range (l+2*r)).filter (fun x => l≤x ∧ x%2=l%2)

@[simp] theorem mem_backward (l r x : ℕ) :
    x ∈ backward l r ↔ l≤x ∧ x<l+2*r ∧ x%2=l%2 := by
  simp [backward]; tauto

theorem backward_erase (l r : ℕ) (hr : 0<r) :
    (backward l r).erase (l+2*r-2)=backward l (r-1) := by
  ext x; simp; omega

theorem backward_value (n l r : ℕ) (hl : 1≤l) (hv : l+2*r<n)
    (hn : 3≤n) : circ n (l+2*r) (backward l r) = r%2 := by
  unfold circ
  by_cases hr : 0<r
  · have h2 : 2≤l+2*r := by omega
    rw [value_minus]
    · rw [minus_two n _ h2 hv, backward_erase l r hr,
          show l+2*r-2=l+2*(r-1) by omega,
          ← show circ n (l+2*(r-1)) (backward l (r-1)) =
            value (plus n) (minus n) _ _ from rfl,
          backward_value n l (r-1) hl (by omega) hn, flip_eq]
      split <;> omega
    · by_cases h : l+2*r+1<n
      · rw [plus_lt n _ h]; simp
      · rw [show l+2*r=n-1 by omega,plus_last n (by omega)]; simp; omega
    · rw [minus_two n _ h2 hv]; simp; omega
  · have hr0 : r=0 := by omega
    subst r
    have he : backward l 0=∅ := by ext x; simp; omega
    rw [he,value_empty]
termination_by r
decreasing_by omega

end Kotzig

#print axioms Kotzig.plus_lt
#print axioms Kotzig.plus_last
#print axioms Kotzig.minus_two
#print axioms Kotzig.minus_one
#print axioms Kotzig.minus_zero
#print axioms Kotzig.mem_forward
#print axioms Kotzig.forward_erase
#print axioms Kotzig.forward_value
#print axioms Kotzig.mem_backward
#print axioms Kotzig.backward_erase
#print axioms Kotzig.backward_value
