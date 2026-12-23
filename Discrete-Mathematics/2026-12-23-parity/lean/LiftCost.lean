import CyclicLift
import Mathlib.Tactic.GCongr
/-! All estimates use natural numbers. Put z=K*x, the exact degree
of the input graph, and measure costs in units of q*r. -/
namespace Parity
set_option maxHeartbeats 1200000
variable {w p K q L r M h x z : ℕ}

private theorem narrow {K n q L : ℕ} (hk : 0<K) (hq : K*margin n L ≤ q) :
    q+L ≤ width n q L ∧ width n q L ≤ 2*q ∧
    K*width n q L ≤ (K+1)*q := by
  have := (Nat.le_mul_of_pos_left _ hk).trans hq
  have := Nat.le_mul_of_pos_left L (show 0 < 2*(n+1) by omega)
  rw [show width n q L = q + margin n L by unfold margin width;omega,mul_add,add_mul,one_mul]
  unfold margin at *
  omega

private theorem box (P : Params w p K q L r M h) (hk : 0<K) :
    K * (width w q L * width (p-1) r M) ≤ (K+3) * (q*r) := by
  have a := (narrow hk P.first).2.2
  have b := (narrow hk P.second).2.2
  apply Nat.le_of_mul_le_mul_left _ hk
  calc
    _ = K*width w q L * (K*width (p-1) r M) := by ring
    _ ≤ (K+1)*q*((K+1)*r) := Nat.mul_le_mul a b
    _ = ((K+1)*(K+1))*(q*r) := by ring
    _ ≤ (K*(K+3))*(q*r) := Nat.mul_le_mul_right _ (by nlinarith)
    _ = _ := by ring

private theorem cost_raw (P : Params w p K q L r M h) (hk : 0<K) :
    K*(p*cost w p q L r M h) ≤ (p^2+w)*((K+3)*(q*r)) := by
  let I := width w q L
  let J := width (p-1) r M
  have a : q+L ≤ I := (narrow hk P.first).1
  have b : r+M ≤ J := (narrow hk P.second).1
  have S : p*cost w p q L r M h ≤ (p^2+w)*(I*J) := by
    calc
      _ = p^2*(I*J)+w*((q+L)*(p*h)) := by unfold cost I J;ring
      _ ≤ p^2*(I*J)+w*(I*J) := by rw [← P.split];gcongr
      _ = _ := by ring
  exact (Nat.mul_le_mul_left K S).trans (by rw [mul_left_comm];exact Nat.mul_le_mul_left _ (box P hk))

theorem cost_bound (P : Params w p K q L r M h) (hk : 0<K) (hz : z=K*x)
    (hw : w ≤ 4*z^2) (lo : z ≤ p) (hi : p ≤ z+2*x) :
    z * cost w p q L r M h ≤ (z^2+47*z*x+w)*(q*r) := by
  have xz : x ≤ z := hz.symm ▸ Nat.le_mul_of_pos_left _ hk
  have a : p^2 ≤ z^2+8*z*x := by
    calc
      _ ≤ (z+2*x)^2 := Nat.pow_le_pow_left hi _
      _ ≤ _ := by nlinarith [Nat.mul_le_mul_right x xz]
  have b : p^2+w ≤ 13*z^2 := by nlinarith [Nat.mul_le_mul_left z xz]
  have e : 3*(13*z^2) = K*(39*z*x) := by rw [hz];ring
  have c : (p^2+w)*(K+3) ≤ K*(z^2+47*z*x+w) := by
    calc
      _ = K*(p^2+w)+3*(p^2+w) := by ring
      _ ≤ K*(z^2+8*z*x+w)+3*(13*z^2) := by gcongr
      _ = _ := by rw [e];ring
  apply Nat.le_of_mul_le_mul_left _ hk
  calc
    _ ≤ K*(p*cost w p q L r M h) := Nat.mul_le_mul_left _ (Nat.mul_le_mul_right _ lo)
    _ ≤ _ := cost_raw P hk
    _ = ((p^2+w)*(K+3))*(q*r) := by ring
    _ ≤ _ := by rw [← mul_assoc K];exact Nat.mul_le_mul_right _ c

theorem loss_bound (P : Params w p K q L r M h) (hk : 0<K) (hz : 0<z)
    (hw : w ≤ 4*z^2) (lo : z ≤ p) :
    loss w (z+1) p q L r M ≤ 156*z*(q*r)^2 := by
  have a : q+L ≤ 2*q := (narrow hk P.first).1.trans (narrow hk P.first).2.1
  have b : r+M ≤ 2*r := (narrow hk P.second).1.trans (narrow hk P.second).2.1
  have c : z*(r/p+1) ≤ 2*r := by
    have e := Nat.mul_div_le r p
    have := P.pr
    exact (Nat.mul_le_mul_right _ lo).trans (by rw [mul_add,mul_one];omega)
  have f : w*(r/p+1) ≤ 8*z*r := by
    calc
      _ ≤ 4*z^2*(r/p+1) := Nat.mul_le_mul_right _ hw
      _ = 4*z*(z*(r/p+1)) := by ring
      _ ≤ 4*z*(2*r) := Nat.mul_le_mul_left _ c
      _ = _ := by ring
  unfold loss
  calc
    _ = (3*(z+1)+1)*(q*((q+L)*(r*(r+M)))) +
        4*(w*(r/p+1))*q*(q+L)*(r+M) := by ring
    _ ≤ (7*z)*(q*((2*q)*(r*(2*r)))) + 4*(8*z*r)*q*(2*q)*(2*r) := by gcongr;omega
    _ = _ := by ring

theorem reserve (P : Params w p K q L r M h) (hk : 0<K) (hz : z=K*x)
    (hx : 400*K ≤ x) (hw : w ≤ 4*z^2) (lo : z ≤ p) (hi : p ≤ z+2*x) :
    loss w (z+1) p q L r M + 3*cost w p q L r M h + 1 ≤ (x*(q*r))^2 := by
  have px : 0<x := by omega
  have pz : 0<z := hz.symm ▸ Nat.mul_pos hk px
  have xz : x ≤ z := hz.symm ▸ Nat.le_mul_of_pos_left _ hk
  have a : z^2+47*z*x+w ≤ 52*z^2 := by nlinarith [Nat.mul_le_mul_left z xz]
  have c : cost w p q L r M h ≤ 52*z*(q*r) := by
    apply Nat.le_of_mul_le_mul_left _ pz
    exact (cost_bound P hk hz hw lo hi).trans ((Nat.mul_le_mul_right (q*r) a).trans_eq (by ring))
  have pp := Nat.mul_pos P.qpos P.rpos
  have b : q*r ≤ (q*r)^2 := by rw [sq];exact Nat.le_mul_of_pos_left _ pp
  have c' := c.trans (Nat.mul_le_mul_left _ b)
  have l := loss_bound P hk pz hw lo
  have ps : 0< z*(q*r)^2 := Nat.mul_pos pz (Nat.pow_pos pp)
  have m : 400*z ≤ x^2 := by rw [hz,← mul_assoc,sq]; exact Nat.mul_le_mul_right _ hx
  calc
    _ ≤ 400*z*(q*r)^2 := by nlinarith
    _ ≤ x^2*(q*r)^2 := Nat.mul_le_mul_right _ m
    _ = _ := (mul_pow _ _ _).symm

#print axioms reserve
end Parity
