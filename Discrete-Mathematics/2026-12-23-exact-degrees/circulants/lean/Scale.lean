import Comparison
import Mathlib.Tactic.Linarith

/-! Take a sufficiently large member of an arithmetic progression.
The loss in degree is bounded independently of the requested degree. -/
namespace Transfer

private theorem large (a b n B E q D : ℕ) (hn : 0 < n) (h : a*B^2 < b*n)
    (hq : a*(2*B*E+E^2)+B+E+2 < q) (hd : D ≤ B*q+E) :
    D+1 < n*(q*(q+0)) ∧ a*D^2 < b*(n*(q*(q+0))) := by
  have hp : 0 < q := by omega
  have hd' : D+1 < q^2 := by
    calc
      D+1 ≤ B*q+E+1 := by omega
      _ ≤ (B+E+1)*q := by nlinarith [Nat.mul_le_mul_left E hp]
      _ < q^2 := by rw [sq]; exact Nat.mul_lt_mul_of_pos_right (by omega) hp
  rw [add_zero,← sq]
  refine ⟨hd'.trans_le (Nat.le_mul_of_pos_left _ hn),?_⟩
  have hh : a*(2*B*E+E^2)*q < q^2 := by
    rw [sq q]
    exact Nat.mul_lt_mul_of_pos_right (by omega) hp
  calc
    a*D^2 ≤ a*(B*q+E)^2 := Nat.mul_le_mul_left _ (Nat.pow_le_pow_left hd _)
    _ = a*B^2*q^2 + a*(2*B*E)*q + a*E^2 := by ring
    _ ≤ a*B^2*q^2 + a*(2*B*E+E^2)*q := by
        have aux := Nat.le_mul_of_pos_right (a*E^2) hp
        rw [mul_add a (2*B*E),add_mul,← add_assoc]
        exact Nat.add_le_add_left aux _
    _ < (a*B^2+1)*q^2 := by rw [add_mul,one_mul]; exact Nat.add_lt_add_left hh _
    _ ≤ b*n*q^2 := Nat.mul_le_mul_right _ h
    _ = _ := by ring

theorem scale (a b n B C L r : ℕ) (hn : 0 < n) (hB : 0 < B)
    (hl : 0 < L) (h : a*B^2 < b*n) :
    ∃ D₀ : ℕ, ∀ D ≥ D₀, ∃ t q : ℕ, q=t*L+1 ∧ 2 < q ∧ r+r < q+L ∧
      B*q+C+1 < D ∧ D+1 < n*(q*(q+L)) ∧ a*D^2 < b*(n*(q*(q+L))) := by
  let E := C+2+B*L
  let Q := a*(2*B*E+E^2)+B+E+2+2*r+3
  refine ⟨B*Q+E,?_⟩
  intro D hD
  let t := (D-(B+C+2))/(B*L)
  let q := t*L+1
  have h1 := Nat.div_mul_le_self (D-(B+C+2)) (B*L)
  have h2 := Nat.lt_mul_div_succ (D-(B+C+2)) (Nat.mul_pos hB hl)
  change t*(B*L) ≤ D-(B+C+2) at h1
  change D-(B+C+2) < B*L*(t+1) at h2
  have low : B+C+2 ≤ D := by
    have := Nat.le_mul_of_pos_right B hl
    unfold E at *
    omega
  have hq : B*q = t*(B*L)+B := by unfold q;ring
  rw [mul_add, mul_one, mul_comm (B*L) t] at h2
  have hupper : D ≤ B*q+E := by unfold E;omega
  have lower : Q ≤ q := by
    apply Nat.le_of_mul_le_mul_left _ hB
    omega
  unfold Q at lower
  obtain ⟨hd,hc⟩ := large a b n B E q D hn h (by omega) hupper
  have grow := Nat.mul_le_mul_left n (Nat.mul_le_mul_left q (show q+0 ≤ q+L by omega))
  exact ⟨t,q,rfl,by omega,by omega,by omega,hd.trans_le grow,
    hc.trans_le (Nat.mul_le_mul_left b grow)⟩
#print axioms scale
end Transfer
