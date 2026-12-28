import Unlabeled
open scoped BigOperators
namespace DMTwo
variable {V : Type*} [Fintype V] [DecidableEq V]
variable (a : V → ℚ) (B : Finset V)

theorem same_kernel {x y : V × V} (h : sig B y = sig B x) (z : V × V) : K a B y z = K a B x z := by
  simp [K, h, norm_congr a B h]

theorem fiber_kernel_mul (x y z : V × V) : K a B x y * K a B y z = K a B x y * K a B x z := by
  by_cases h : sig B y = sig B x
  · rw [same_kernel a B h]
  · simp [K, h]

theorem K_idempotent (ha : ∀ i, 0 < a i) (x z : V × V) : ∑ y, K a B x y * K a B y z = K a B x z := by
  simp_rw [fiber_kernel_mul]
  rw [← Finset.sum_mul, row_sum a B ha x, one_mul]

theorem mu_pos (ha : ∀ i, 0 < a i) (x : V × V) : 0 < mu a (occ x) := by
  classical
  unfold mu
  rw [← Finset.sum_filter, occ_fiber]
  exact Finset.sum_pos (fun y _ => mass_pos a ha y) ⟨x, Finset.mem_insert_self _ _⟩

theorem mu_total [Nonempty V] : ∑ z ∈ configurations (V:=V), mu a z = total a (Finset.univ : Finset V) * (total a Finset.univ + 1) := by
  classical
  unfold mu
  rw [Finset.sum_comm, ← mass_total a]
  apply Finset.sum_congr rfl
  intro y _
  exact Finset.sum_ite_eq_of_mem _ _ _ (occ_member y)

-- Actual finite reversible Markov matrices over the occupation set, with all rates.
variable {L : Type*} [Fintype L]
noncomputable def blockLump (blocks : L → Finset V) (w : L → ℚ) (x : V × V) (z : V → ℕ) : ℚ :=
  ∑ b, w b * lump a (blocks b) x z

theorem blockLump_well_defined (blocks : L → Finset V) (w : L → ℚ) (x y : V × V) (h : occ x = occ y) (z : V → ℕ) :
    blockLump a blocks w x z = blockLump a blocks w y z := by
  unfold blockLump
  simp_rw [lump_well_defined a _ h]

theorem blockLump_balance (blocks : L → Finset V) (w : L → ℚ) (x y : V × V) :
    mu a (occ x) * blockLump a blocks w x (occ y) = mu a (occ y) * blockLump a blocks w y (occ x) := by
  simp only [blockLump, Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro b _
  rw [mul_left_comm, lump_balance a (blocks b), mul_left_comm]

theorem blockLump_row (ha : ∀ i, 0 < a i) (blocks : L → Finset V) (w : L → ℚ) (x : V × V) :
    ∑ z ∈ configurations (V:=V), blockLump a blocks w x z = ∑ b, w b := by
  unfold blockLump
  rw [Finset.sum_comm]
  simp_rw [← Finset.mul_sum, lump_row a _ ha, mul_one]

theorem lump_nonneg (ha : ∀ i, 0 < a i) (x : V × V) (z : V → ℕ) : 0 ≤ lump a B x z := by
  classical
  unfold lump
  apply Finset.sum_nonneg
  intro y _
  split_ifs
  · exact K_nonneg a B ha x y
  · exact le_rfl

theorem blockLump_nonneg (ha : ∀ i, 0 < a i) (blocks : L → Finset V) (w : L → ℚ) (hw : ∀ b, 0 ≤ w b) (x : V × V) (z : V → ℕ) : 0 ≤ blockLump a blocks w x z := by
  unfold blockLump
  exact Finset.sum_nonneg (fun b _ => mul_nonneg (hw b) (lump_nonneg a _ ha x z))

-- One theorem collecting the complete rate-matrix properties in the two-particle sector.
theorem exact_two_particle_sector [Nonempty V] (ha : ∀ i, 0 < a i) (blocks : L → Finset V) (w : L → ℚ) (hw : ∀ b, 0 ≤ w b) :
    (∀ x y : V × V, occ x = occ y → ∀ z, blockLump a blocks w x z = blockLump a blocks w y z) ∧
    (∀ x : V × V, ∀ z, 0 ≤ blockLump a blocks w x z) ∧
    (∀ x : V × V, ∑ z ∈ configurations (V:=V), blockLump a blocks w x z = ∑ b, w b) ∧
    (∀ x y : V × V, mu a (occ x) * blockLump a blocks w x (occ y) = mu a (occ y) * blockLump a blocks w y (occ x)) ∧
    (∀ x : V × V, 0 < mu a (occ x)) ∧
    (∑ z ∈ configurations (V:=V), mu a z = total a (Finset.univ : Finset V) * (total a Finset.univ + 1)) ∧
    (∀ i, mu a (occ (i,i)) = a i * (a i + 1)) ∧
    (∀ i j, i ≠ j → mu a (occ (i,j)) = 2 * a i * a j) :=
  ⟨blockLump_well_defined a blocks w, blockLump_nonneg a ha blocks w hw, blockLump_row a ha blocks w,
    blockLump_balance a blocks w, mu_pos a ha, mu_total a, mu_collision a, mu_separated a⟩
end DMTwo

#print axioms DMTwo.same_kernel
#print axioms DMTwo.fiber_kernel_mul
#print axioms DMTwo.K_idempotent
#print axioms DMTwo.mu_pos
#print axioms DMTwo.mu_total
#print axioms DMTwo.blockLump
#print axioms DMTwo.blockLump_well_defined
#print axioms DMTwo.blockLump_balance
#print axioms DMTwo.blockLump_row
#print axioms DMTwo.lump_nonneg
#print axioms DMTwo.blockLump_nonneg
#print axioms DMTwo.exact_two_particle_sector
