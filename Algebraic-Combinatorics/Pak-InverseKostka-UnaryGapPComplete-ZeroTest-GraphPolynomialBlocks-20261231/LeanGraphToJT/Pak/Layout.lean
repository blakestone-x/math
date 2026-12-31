import Mathlib.Tactic
namespace Pak
def p (M j : ℕ) : ℕ := 1+j*(4*M+1)
def q (M j u v : ℕ) : ℕ := p M j+u+v
def C (n M : ℕ) : ℤ := n+M+1
def active (n M j t : ℕ) : ℤ := C n M - t - p M j
def dummy (n M d i : ℕ) : ℤ := C n M + M + 2*n + ((d-i:ℕ):ℤ)*(n+1)

theorem p_gap {M i j : ℕ} (h : i<j) : p M i+4*M+1 ≤ p M j := by
  unfold p
  have h' : i+1 ≤ j := h
  have := Nat.mul_le_mul_right (4*M+1) h'
  nlinarith

theorem separated {M i j u v : ℕ} (h : i<j) (hu : u≤M) (hv : v≤M) :
    q M i u v < p M j := by
  have := p_gap (M:=M) h
  unfold q
  omega

theorem active_positive {n M j t : ℕ} (ht : t≤M) (hp : p M j≤n) :
    0 < active n M j t := by unfold active C; omega

theorem active_decreasing {n M j u v : ℕ} (h : u<v) :
    active n M j v < active n M j u := by unfold active; omega

theorem across_decreasing {n M i j u v : ℕ} (h : i<j) (hu : u≤M) :
    active n M j v < active n M i u := by
  have := p_gap (M:=M) h
  unfold active
  omega

theorem dummy_gap {n M d i j : ℕ} (h : i<j) (hj : j≤d) :
    dummy n M d j + n < dummy n M d i + 1 := by
  have hh : d-j+1≤d-i := by omega
  have hh' := Nat.mul_le_mul_right (n+1) hh
  unfold dummy
  have hhh : ((d-j+1:ℕ):ℤ)*(n+1) ≤ ((d-i:ℕ):ℤ)*(n+1) := by exact_mod_cast hh'
  push_cast at hhh
  rw [Nat.cast_sub (by omega : j≤d), Nat.cast_sub (by omega : i≤d)] at hhh
  nlinarith

theorem active_below_dummy {n M d i j t a : ℕ} (ha : a≤n) :
    active n M j t + a < dummy n M d i + 1 := by
  unfold active dummy
  have h : (0:ℤ) ≤ (↑(d-i):ℤ)*(↑n+1) := by positivity
  omega

theorem later_outside {n M i j t a : ℕ} (h : i<j) (ht : t≤M) (ha : p M j≤a) :
    C n M + M < active n M i t + a := by
  have := p_gap (M:=M) h
  unfold active
  omega

theorem earlier_outside {n M i j t u v a : ℕ} (h : i<j) (hu : u≤M) (hv : v≤M)
    (ha : a≤q M i u v) :
    active n M j t + a < C n M - M := by
  have := p_gap (M:=M) h
  unfold active q at *
  omega

theorem block_indices (n M j u v : ℕ) :
    active n M j u + p M j = C n M - u ∧
    active n M j v + q M j u v = C n M + u ∧
    active n M j u + q M j u v = C n M + v ∧
    active n M j v + p M j = C n M - v := by
  unfold active q
  push_cast
  omega

theorem total_edge (n M j u v : ℕ) :
    active n M j u + active n M j v + p M j + q M j u v = 2*C n M := by
  unfold active q
  push_cast
  ring
end Pak

#print axioms Pak.p
#print axioms Pak.q
#print axioms Pak.C
#print axioms Pak.active
#print axioms Pak.dummy
#print axioms Pak.p_gap
#print axioms Pak.separated
#print axioms Pak.active_positive
#print axioms Pak.active_decreasing
#print axioms Pak.across_decreasing
#print axioms Pak.dummy_gap
#print axioms Pak.active_below_dummy
#print axioms Pak.later_outside
#print axioms Pak.earlier_outside
#print axioms Pak.block_indices
#print axioms Pak.total_edge
