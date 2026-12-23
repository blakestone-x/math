import Boost

/-! A finite induction suffices for each rational strictly below √2−1. -/
namespace Parity
open Lewis Transfer
set_option maxHeartbeats 800000

private theorem grid_step {j n t : ℕ} (h : (j+n)^2+t^2 ≤ 2*n^2)
    (ht : t^2=32*n) (hn : 32 ≤ n) (hj : 2*n < 5*(j+1)) :
    (j+1)*(j+n)^2 < 2*n*j*n := by
  have jn : n ≤ 4*j := by omega
  have hpos : 0<n^2 := Nat.pow_pos (by omega)
  have strict : (j+n)^2 < j*t^2 := by
    rw [ht]
    nlinarith [Nat.mul_le_mul_right n jn]
  calc
    _ = j*(j+n)^2+(j+n)^2 := by ring
    _ < j*(j+n)^2+j*t^2 := Nat.add_lt_add_left strict _
    _ = j*((j+n)^2+t^2) := by ring
    _ ≤ j*(2*n^2) := Nat.mul_le_mul_left _ h
    _ = _ := by ring

theorem rational (a b : ℕ) (hb : 0 < b) (h : (a+b)^2 < 2*b^2) :
    ∃ D₀ : ℕ, ∀ D ≥ D₀, ∃ N : ℕ, a*D^2 < b*N ∧ ExactTwo N D := by
  let t := 32*b
  let n := b*t
  have ht : t^2=32*n := by unfold n t;ring
  have hn : 32 ≤ n := by
    have : 32 ≤ t := by unfold t;omega
    exact this.trans (Nat.le_mul_of_pos_left _ hb)
  have grid (j : ℕ) (hj : j ≤ a*t) : Good j n := by
    induction j with
    | zero => exact all_degrees 0 n (by omega) (by omega)
    | succ j ih =>
      by_cases small : 5*(j+1) ≤ 2*n
      · exact all_degrees _ _ (by omega) (by omega)
      have margin : (j+n)^2+t^2 ≤ 2*n^2 := by
        calc
          _ ≤ (a*t+n)^2+t^2 := Nat.add_le_add_right (Nat.pow_le_pow_left (by omega) _) _
          _ = ((a+b)^2+1)*t^2 := by unfold n;ring
          _ ≤ 2*b^2*t^2 := Nat.mul_le_mul_right _ h
          _ = _ := by unfold n;ring
      exact boost (ih (by omega)) (grid_step margin ht hn (by omega))
  obtain ⟨D₀,g⟩ := grid (a*t) le_rfl
  refine ⟨D₀,fun D hd => ?_⟩
  obtain ⟨N,hh,e⟩ := g D hd
  refine ⟨N,Nat.lt_of_mul_lt_mul_left (a:=t) ?_,e⟩
  calc
    _ = a*t*D^2 := by ring
    _ < n*N := hh
    _ = _ := by unfold n;ring

#print axioms rational
end Parity
