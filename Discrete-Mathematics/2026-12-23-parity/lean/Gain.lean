import LiftCost

/-! Absorb the finite repair with the strict margin in the desired gain. -/
namespace Parity
set_option maxHeartbeats 1500000

theorem scale_gap {a b A B : ℕ} (gap : a*(A+B)^2 < 2*b*A*B) :
    ∃ K : ℕ, 0 < K ∧ a*((A+B)*K+51*B)^2 < 2*b*A*B*K^2 := by
  let C := 51*B
  let J := a*(2*(A+B)*C+C^2)
  let K := J+1
  have hk : 0<K := by unfold K;omega
  have lk : J*K < K^2 := by rw [sq];exact Nat.mul_lt_mul_of_pos_right (by unfold K;omega) hk
  have le : a*C^2 ≤ a*C^2*K := Nat.le_mul_of_pos_right _ hk
  refine ⟨K,hk,?_⟩
  change a*((A+B)*K+C)^2 < _
  calc
    _ ≤ a*(A+B)^2*K^2+J*K := by unfold J;nlinarith
    _ < a*(A+B)^2*K^2+K^2 := Nat.add_lt_add_left lk _
    _ = (a*(A+B)^2+1)*K^2 := by ring
    _ ≤ _ := Nat.mul_le_mul_right _ gap

-- Cross-multiplied monotonicity of y/(D+y)^2 on 0 ≤ y ≤ D.
private theorem mono (X Y D : ℕ) (h : X ≤ Y) (k : Y ≤ D) :
    X*(D+Y)^2 ≤ Y*(D+X)^2 := by
  have t : X*Y ≤ D^2 := by rw [sq];exact Nat.mul_le_mul (h.trans k) k
  obtain ⟨u,e⟩ := Nat.exists_eq_add_of_le h
  have := Nat.mul_le_mul_left u t
  rw [e] at this ⊢
  nlinarith

private theorem compare {a b A B K x z w : ℕ} (hk : 0<K) (hx : 0<x)
    (gap : a*((A+B)*K+51*B)^2 < 2*b*A*B*K^2)
    (hz : z=K*x) (hw : 0<w) (low : A*z^2 ≤ B*w) (upp : w ≤ z^2+51*z*x) :
    a*(z^2+51*z*x+w)^2 < 2*b*w*z^2 := by
  let C := z^2+51*z*x
  have m := mono _ _ _ low (Nat.mul_le_mul_left B upp)
  have bound : a*(B*C+A*z^2)^2 < 2*b*A*B*(z^2)^2 := by
    have hp : 0 < (K*x^2)^2 := by positivity
    calc
      _ = a*((A+B)*K+51*B)^2*(K*x^2)^2 := by unfold C;rw [hz];ring
      _ < (2*b*A*B*K^2)*(K*x^2)^2 := Nat.mul_lt_mul_of_pos_right gap hp
      _ = _ := by rw [hz];ring
  change a*(C+w)^2 < _
  apply Nat.lt_of_mul_lt_mul_left (a:=A*z^2*B^2)
  calc
    _ = a*(A*z^2*(B*(z^2+51*z*x)+B*w)^2) := by unfold C;ring
    _ ≤ _ := Nat.mul_le_mul_left a m
    _ = B*w*(a*(B*C+A*z^2)^2) := by unfold C;ring
    _ < B*w*(2*b*A*B*(z^2)^2) := by
      have : 0<B := Nat.pos_of_ne_zero (by intro e;simp [e] at gap)
      exact Nat.mul_lt_mul_of_pos_left bound (Nat.mul_pos this hw)
    _ = _ := by ring

variable {a b A B K x z w p q L r M h : ℕ}

theorem gain (P : Params w p K q L r M h)
    (hk : 0<K) (hx : 400*K ≤ x) (hz : z=K*x)
    (gap : a*((A+B)*K+51*B)^2 < 2*b*A*B*K^2)
    (hw : 0<w) (low : A*z^2 ≤ B*w) (upp : w ≤ (z+1)^2)
    (lo : z ≤ p) (hi : p ≤ z+2*x) :
    a*(cost w p q L r M h + 4*(x*(q*r)))^2 < b * size w q L r M := by
  have px : 0<x := by omega
  have pz := (show 0<z from hz.symm ▸ Nat.mul_pos hk px)
  have u : w ≤ z^2+51*z*x := by
    have := Nat.le_mul_of_pos_right z px
    nlinarith
  have u' : w ≤ 4*z^2 := by nlinarith
  have c := compare hk px gap hz hw low u
  have d := cost_bound P hk hz u' lo hi
  have l : z*(cost w p q L r M h + 4*(x*(q*r))) ≤ (z^2+51*z*x+w)*(q*r) := by
    rw [mul_add]
    exact (Nat.add_le_add_right d _).trans_eq (by ring)
  have pp := Nat.mul_pos P.qpos P.rpos
  have t : 2*w*(q*(q*(r*r))) ≤ size w q L r M := by unfold size;gcongr <;> omega
  apply Nat.lt_of_mul_lt_mul_left (a:=z^2)
  calc
    _ = a*(z*(cost w p q L r M h + 4*(x*(q*r))))^2 := by ring
    _ ≤ a*((z^2+51*z*x+w)*(q*r))^2 := Nat.mul_le_mul_left _ (Nat.pow_le_pow_left l _)
    _ = a*(z^2+51*z*x+w)^2*(q*r)^2 := by ring
    _ < (2*b*w*z^2)*(q*r)^2 := Nat.mul_lt_mul_of_pos_right c (Nat.pow_pos pp)
    _ = z^2*(b*(2*w*(q*(q*(r*r)))) ) := by ring
    _ ≤ _ := Nat.mul_le_mul_left _ (Nat.mul_le_mul_left _ t)

#print axioms gain
end Parity
