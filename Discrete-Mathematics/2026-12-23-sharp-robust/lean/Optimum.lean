import SharpTradeoff

/-! The extremal order itself, and a two-sided uniform estimate.
The zero budgets independently switch off the two constraints. -/
namespace Sharp
set_option maxHeartbeats 1200000

def orders (D r j : ℕ) : Set ℕ :=
  {N | ∃ (_ : NeZero N) (T : Finset (ZMod N)), Fits N D r j T}

noncomputable def optimum (D r j : ℕ) : ℕ := sSup (orders D r j)

theorem bounded {D r j : ℕ} (h : 0 < max r (2*j)) : BddAbove (orders D r j) := by
  refine ⟨D*(D+2)+1,?_⟩
  rintro N ⟨nz,T,f⟩
  have u := (Nat.le_mul_of_pos_left _ h).trans (upper f)
  change N ≤ _
  omega

theorem attained {D r j : ℕ} (h : 0 < max r (2*j)) (ne : (orders D r j).Nonempty) :
    optimum D r j ∈ orders D r j := Nat.sSup_mem ne (bounded h)

private theorem small_error {ε : ℝ} (he : 0<ε) {w D M : ℕ}
    (hw : 0<w) (hd : w ≤ D) (large : 3/ε < D) (hm : 0<M)
    (cap : w*(M-1) ≤ D*(D+2)) :
    (w:ℝ)*M < (1+ε)*D^2 := by
  have a : w*M ≤ D^2 + 3*D := by
    have g : w*M = w*(M-1)+w := by
      calc
        w*M = w*(M-1+1) := by rw [Nat.sub_add_cancel hm]
        _ = _ := by ring
    nlinarith
  have b : (w:ℝ)*M ≤ (D:ℝ)^2+3*D := by exact_mod_cast a
  have e := (div_lt_iff₀ he).mp large
  have p : 0 < (D:ℝ) := Nat.cast_pos.mpr (hw.trans_le hd)
  nlinarith [mul_lt_mul_of_pos_right e p]

/-- For M = max(r, 2j), the maximum order is (1+o(1)) D²/M
uniformly as M and D/M both tend to infinity. -/
theorem sharp (ε : ℝ) (he : 0 < ε) :
    ∃ K : ℕ, 0 < K ∧ ∀ r j : ℕ, K ≤ max r (2*j) → ∀ D ≥ max r (2*j)*K,
      optimum D r j ∈ orders D r j ∧
      |(max r (2*j) : ℕ)*(optimum D r j : ℝ)/(D:ℝ)^2 - 1| < ε := by
  obtain ⟨A,p,g⟩ := tradeoff (1-ε) (by linarith)
  obtain ⟨B,b⟩ := exists_nat_gt (3/ε)
  let K := A+B
  refine ⟨K,by unfold K;omega,fun r j h D hd => ?_⟩
  let w := max r (2*j)
  change K ≤ w at h
  have pa : A ≤ K := Nat.le_add_right _ _
  have pw := p.trans_le (pa.trans h)
  have wd : w ≤ D := (Nat.le_mul_of_pos_right _ (p.trans_le pa)).trans hd
  obtain ⟨N,nz,T,low,f,_⟩ := g r j (pa.trans h) D ((Nat.mul_le_mul_left w pa).trans hd)
  have mem : N ∈ orders D r j := ⟨nz,T,f⟩
  have hit := attained pw (show (orders D r j).Nonempty from ⟨N,mem⟩)
  refine ⟨hit,?_⟩
  obtain ⟨nz',S,fit⟩ := hit
  have dp : 0 < (D:ℝ) := Nat.cast_pos.mpr (pw.trans_le wd)
  have a : N ≤ optimum D r j := le_csSup (bounded pw) mem
  have lo : (1-ε)*D^2 < (w:ℝ)*(optimum D r j : ℝ) :=
    low.trans_le (mul_le_mul_of_nonneg_left (Nat.cast_le.mpr a) (Nat.cast_nonneg _))
  have y : 3/ε < D := b.trans_le (Nat.cast_le.mpr
    ((show B ≤ K by unfold K;omega).trans (h.trans wd)))
  have hi := small_error he pw wd y (NeZero.pos _) (upper fit)
  have d : 0 < (D:ℝ)^2 := by positivity
  apply abs_lt.mpr
  constructor
  · rw [lt_sub_iff_add_lt,lt_div_iff₀ d,neg_add_eq_sub]
    exact lo
  · rw [sub_lt_iff_lt_add,div_lt_iff₀ d,add_comm ε]
    exact hi

#print axioms sharp
end Sharp
