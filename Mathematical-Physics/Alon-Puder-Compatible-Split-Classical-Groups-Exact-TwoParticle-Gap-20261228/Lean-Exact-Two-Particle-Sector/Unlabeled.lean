import Lump
open scoped BigOperators
namespace DMTwo
variable {V : Type*} [Fintype V] [DecidableEq V]
variable (a : V → ℚ) (B : Finset V)

noncomputable def configurations : Finset (V → ℕ) := by
  classical
  exact Finset.univ.image occ

noncomputable def mu (z : V → ℕ) : ℚ := by
  classical
  exact ∑ y, if occ y = z then mass a y else 0

theorem occ_member (x : V × V) : occ x ∈ configurations (V:=V) := by
  classical
  exact Finset.mem_image.mpr ⟨x,Finset.mem_univ _,rfl⟩

theorem lump_row (ha : ∀ i, 0 < a i) (x : V × V) :
    ∑ z ∈ configurations (V:=V), lump a B x z = 1 := by
  classical
  unfold lump
  rw [Finset.sum_comm]
  rw [← row_sum a B ha x]
  apply Finset.sum_congr rfl
  intro y _
  exact Finset.sum_ite_eq_of_mem _ _ _ (occ_member y)

theorem sum_lump_factor (x y : V × V) :
    mu a (occ x) * lump a B x (occ y) = ∑ u, if occ u = occ x then mass a u * lump a B u (occ y) else 0 := by
  classical
  unfold mu
  rw [Finset.sum_mul]
  apply Finset.sum_congr rfl
  intro u _
  split_ifs with h
  · rw [lump_well_defined a B h]
  · ring

theorem sum_lump_expand (x y : V × V) :
    mu a (occ x) * lump a B x (occ y) = ∑ u, ∑ v,
      if occ u = occ x ∧ occ v = occ y then mass a u * K a B u v else 0 := by
  classical
  rw [sum_lump_factor]
  apply Finset.sum_congr rfl
  intro u _
  unfold lump
  rw [Finset.mul_sum]
  by_cases hu : occ u = occ x
  · simp only [hu, true_and, if_true]
    apply Finset.sum_congr rfl
    intro v _
    split_ifs <;> ring
  · simp [hu]

theorem lump_balance (x y : V × V) : mu a (occ x) * lump a B x (occ y) = mu a (occ y) * lump a B y (occ x) := by
  classical
  rw [sum_lump_expand, sum_lump_expand, Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro v _
  apply Finset.sum_congr rfl
  intro u _
  rw [balance a B]
  simp [and_comm]

theorem occ_fiber (x : V × V) : (Finset.univ.filter fun y => occ y = occ x) = {x, x.swap} := by
  classical
  ext y
  simp only [Finset.mem_filter,Finset.mem_univ,true_and,Finset.mem_insert,Finset.mem_singleton]
  exact eq_comm.trans (occ_eq_iff x y)

theorem mu_collision (i : V) : mu a (occ (i,i)) = a i * (a i + 1) := by
  classical
  rw [mu, ← Finset.sum_filter, occ_fiber]
  simp [mass]

theorem mu_separated (i j : V) (h : i ≠ j) : mu a (occ (i,j)) = 2 * a i * a j := by
  classical
  rw [mu, ← Finset.sum_filter, occ_fiber]
  have hp : (i,j) ≠ (i,j).swap := fun e => h (congrArg Prod.fst e)
  rw [Finset.sum_insert (by simpa using hp),Finset.sum_singleton]
  simp [mass, h, Ne.symm h]
  ring

-- Exact two-particle redistribution of unlabeled occupations when both particles are inside.
theorem lump_both (x y : V × V) (h1 : x.1 ∈ B) (h2 : x.2 ∈ B) (h3 : y.1 ∈ B) (h4 : y.2 ∈ B) :
    lump a B x (occ y) = mu a (occ y) / (total a B * (total a B + 1)) := by
  classical
  unfold lump mu
  rw [← Finset.sum_filter, ← Finset.sum_filter]
  simp_rw [div_eq_mul_inv]
  rw [Finset.sum_mul]
  apply Finset.sum_congr rfl
  intro v hv
  have hv' : occ y = occ v := ((Finset.mem_filter.mp hv).2).symm
  rcases (occ_eq_iff y v).mp hv' with rfl | rfl
  · simp [transition_both a B x v h1 h2, h3, h4, div_eq_mul_inv]
  · simp [transition_both a B x y.swap h1 h2, h3, h4, div_eq_mul_inv]
end DMTwo

#print axioms DMTwo.configurations
#print axioms DMTwo.mu
#print axioms DMTwo.occ_member
#print axioms DMTwo.lump_row
#print axioms DMTwo.sum_lump_factor
#print axioms DMTwo.sum_lump_expand
#print axioms DMTwo.lump_balance
#print axioms DMTwo.occ_fiber
#print axioms DMTwo.mu_collision
#print axioms DMTwo.mu_separated
#print axioms DMTwo.lump_both
