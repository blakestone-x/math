import Comparison

/-! Integer estimates for the variable-width order-130 cover. -/

namespace Lewis

-- Only the order of the error term matters. This induction avoids
-- computing a binomial expansion or using a limit over the reals.
private theorem powerError (C n : ℕ) :
    ∃ u : ℕ, ∀ K : ℕ, 0 < K → (K+C)^(n+1) ≤ K^(n+1) + u*K^n := by
  induction n with
  | zero => exact ⟨C,by simp⟩
  | succ n ih =>
    obtain ⟨u,hu⟩ := ih
    refine ⟨C+u+C*u, fun K hK => ?_⟩
    calc
      (K+C)^(n+1+1) = (K+C)^(n+1)*(K+C) := pow_succ _ _
      _ ≤ (K^(n+1) + u*K^n)*(K+C) := Nat.mul_le_mul_right _ (hu K hK)
      _ = K^(n+1+1) + (C+u)*K^(n+1) + C*u*K^n := by ring
      _ ≤ K^(n+1+1) + (C+u)*K^(n+1) + C*u*K^(n+1) :=
        Nat.add_le_add_left (Nat.mul_le_mul_left _ (Nat.pow_le_pow_right hK (by omega))) _
      _ = K^(n+1+1) + (C+u+C*u)*K^(n+1) := by ring

-- The strict gap absorbs the term of order K^37.
theorem sharpScale (a b : ℕ) (h : 324*a < 130*b) :
    ∃ K : ℕ, 2*10^20 ≤ K ∧
      324*a * (K+(10^12+1))^38 < 130*b * K^38 := by
  obtain ⟨u,hu⟩ := powerError (10^12+1) 37
  let K := 2*10^20 + 324*a*u
  have hK : 324*a*u < K := by unfold K; omega
  have hpos : 0 < K := Nat.zero_lt_of_lt hK
  refine ⟨K, Nat.le_add_right _ _, ?_⟩
  calc
    _ ≤ 324*a * (K^38 + u*K^37) := Nat.mul_le_mul_left _ (hu K hpos)
    _ = 324*a * K^38 + 324*a*u * K^37 := by ring
    _ < 324*a * K^38 + K*K^37 :=
      Nat.add_lt_add_left (Nat.mul_lt_mul_of_pos_right hK (Nat.pow_pos hpos)) _
    _ = (324*a+1) * K^38 := by ring
    _ ≤ _ := Nat.mul_le_mul_right _ h

-- The allowance r = M^10 can be charged to a single extra
-- point on each side length of the nineteen-dimensional box.
theorem sharpReserve (M : ℕ) (hm : 55 ≤ M) :
    0 < M^10 ∧ 3*(18*M^19)+1 ≤ (M^10)^2 ∧
    (18*M^19+4*M^10)^2 ≤ 324*(M+1)^38 := by
  have hpos : 0 < M := by omega
  refine ⟨Nat.pow_pos hpos, ?_, ?_⟩
  · have hp : 0 < M^19 := Nat.pow_pos hpos
    calc
      _ ≤ 55*M^19 := by omega
      _ ≤ M*M^19 := Nat.mul_le_mul_right _ hm
      _ = (M^10)^2 := by ring
  · have hpow : M^10 ≤ M^18 := Nat.pow_le_pow_right hpos (by decide)
    have hinc : M^19 + M^18 ≤ (M+1)^19 := by
      calc
        _ = M^18*(M+1) := by ring
        _ ≤ (M+1)^18*(M+1) := Nat.mul_le_mul_right _ (Nat.pow_le_pow_left (by omega) _)
        _ = _ := (pow_succ _ 18).symm
    calc
      _ ≤ (18*(M+1)^19)^2 := Nat.pow_le_pow_left (by omega) _
      _ = _ := by rw [mul_pow, ← pow_mul]; rfl

theorem sharpEstimate (a b K x M : ℕ) (hx : 0 < x) (hM : M = K*x + 10^12*x)
    (hs : 324*a * (K+(10^12+1))^38 < 130*b * K^38)
    (hr : (18*M^19+4*M^10)^2 ≤ 324*(M+1)^38) :
    a*(18*M^19 + 4*M^10)^2 < b*(130*(K*x)^38) := by
  have h : M+1 ≤ (K+(10^12+1))*x := by rw [add_mul]; omega
  calc
    _ ≤ a*(324*(M+1)^38) := Nat.mul_le_mul_left _ hr
    _ = 324*a*(M+1)^38 := by rw [← mul_assoc, mul_comm a]
    _ ≤ 324*a*((K+(10^12+1))*x)^38 := Nat.mul_le_mul_left _ (Nat.pow_le_pow_left h _)
    _ = 324*a*(K+(10^12+1))^38*x^38 := by rw [mul_pow, mul_assoc (324*a)]
    _ < 130*b*K^38*x^38 := Nat.mul_lt_mul_of_pos_right hs (Nat.pow_pos hx)
    _ = _ := by rw [mul_pow]; ring

#print axioms sharpScale
#print axioms sharpReserve
#print axioms sharpEstimate
end Lewis
