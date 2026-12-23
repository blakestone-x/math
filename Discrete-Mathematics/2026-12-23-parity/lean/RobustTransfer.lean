import Survival
import Distinct
import Criterion

/-! Uniform transfer. The threshold is a multiple of m with a
constant determined solely by the starting certificate. -/
namespace Robust
open Finset Transfer
set_option maxHeartbeats 1200000

theorem from_certificate {a b : ℕ} (old : Certificate a b) :
    ∃ D₀ : ℕ, ∀ m : ℕ, 0 < m → ∀ D ≥ m*D₀,
      ∃ N : ℕ, a*D^2 < b*(m*N) ∧ Strong N D m := by
  obtain ⟨w,d,r,ne,S,E,he,hr,hs,hb,neg,cov,lt⟩ := old
  let L := w.factorial
  let C := overhead w d r L
  have hl : 0 < L := Nat.factorial_pos _
  obtain ⟨B,hB⟩ := scale a b w (d+4*r) (C+2) L (r+L+3)
    (NeZero.pos w) (by omega) hl lt
  refine ⟨B+17,?_⟩
  intro m hm D hd
  let : NeZero m := ⟨hm.ne'⟩
  let k := D/m+1
  have low : B+17 ≤ D/m := (Nat.le_div_iff_mul_le hm).mpr (by rw [mul_comm];exact hd)
  have hk : B ≤ k := by unfold k;omega
  obtain ⟨t,q,eq,_,high,cost,room,ratio⟩ := hB k hk
  have hq : 4<q := by omega
  have hcp : L.Coprime q := by rw [eq,Nat.coprime_mul_right_add_right];simp
  have sc : (d+4*r)*q + C + 1 < D/m := by unfold k at cost;omega
  obtain ⟨U,sz,inv,free,full⟩ := Robust.bundle d r q L (D/m) hr hq (by omega)
    hl (dvd_refl _) hcp sc S E hs hb neg cov
  let n := w*(q*(q+L))
  have big : 16 < n := by unfold n;unfold k at room;omega
  have : NeZero n := ⟨by omega⟩
  have ev : n%2=0 := Nat.mod_eq_zero_of_dvd (dvd_mul_of_dvd_left (Nat.dvd_of_mod_eq_zero he) _)
  have upper : D < m*k := Nat.lt_mul_div_succ D hm
  have room' : D+1 < m*n := by
    have u : m*(k+1) ≤ m*n := Nat.mul_le_mul_left _ room.le
    rw [mul_add,mul_one] at u
    omega
  refine ⟨m*n,?_,secure U big inv free full ev sz room'⟩
  calc
    a*D^2 ≤ a*(m*k)^2 := Nat.mul_le_mul_left _ (Nat.pow_le_pow_left upper.le _)
    _ = m^2*(a*k^2) := by ring
    _ < m^2*(b*n) := Nat.mul_lt_mul_of_pos_left ratio (Nat.pow_pos hm)
    _ = _ := by ring

#print axioms from_certificate
end Robust
