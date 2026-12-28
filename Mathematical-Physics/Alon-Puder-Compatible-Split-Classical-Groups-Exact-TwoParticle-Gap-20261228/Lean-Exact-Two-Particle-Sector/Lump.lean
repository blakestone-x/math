import Explicit
open scoped BigOperators
namespace DMTwo
variable {V : Type*} [Fintype V] [DecidableEq V]
variable (a : V → ℚ) (B : Finset V)

omit [Fintype V] in
theorem sig_swap (x : V × V) : sig B x.swap = (sig B x).swap := rfl

omit [Fintype V] in
theorem swap_eq_sig (x y : V × V) : sig B y.swap = sig B x.swap ↔ sig B y = sig B x := by
  rw [sig_swap, sig_swap]
  constructor
  · intro h; exact congrArg Prod.swap h
  · exact congrArg Prod.swap

theorem norm_swap (x : V × V) : norm a B x.swap = norm a B x := by
  unfold norm fiber
  simp only [Finset.sum_filter]
  apply Fintype.sum_equiv (Equiv.prodComm V V)
  intro y
  change (if sig B y = sig B x.swap then mass a y else 0) =
    (if sig B y.swap = sig B x then mass a y.swap else 0)
  have he : sig B y = sig B x.swap ↔ sig B y.swap = sig B x := by
    constructor
    · intro h; exact congrArg Prod.swap h
    · intro h; exact congrArg Prod.swap h
  simp only [he, mass_symm a]

theorem K_swap (x y : V × V) : K a B x.swap y.swap = K a B x y := by
  simp [K, swap_eq_sig, mass_symm, norm_swap]

-- A lump of unordered two-particle configurations can be represented by multiplicity of each site.
def occ (x : V × V) (i : V) : ℕ := (if x.1 = i then 1 else 0) + (if x.2 = i then 1 else 0)

omit [Fintype V] in
theorem occ_swap (x : V × V) : occ x.swap = occ x := by
  funext i; exact Nat.add_comm _ _

omit [Fintype V] in
theorem occ_eq_iff (x y : V × V) : occ x = occ y ↔ y = x ∨ y = x.swap := by
  constructor
  · intro h
    have h1 := congrFun h x.1
    have h2 := congrFun h x.2
    by_cases he : x.1 = x.2
    · simp only [occ, he, if_true] at h1
      have hy1 : y.1 = x.2 := by split_ifs at h1 <;> omega
      have hy2 : y.2 = x.2 := by split_ifs at h1 <;> omega
      exact Or.inl (Prod.ext (hy1.trans he.symm) hy2)
    · simp only [occ, if_true, he, Ne.symm he, if_false] at h1 h2
      by_cases hy : y.1 = x.1
      · have hy2 : y.2 = x.2 := by simp [hy, he] at h2; exact h2
        exact Or.inl (Prod.ext hy hy2)
      · have hy2 : y.2 = x.1 := by simp [hy] at h1; exact h1
        have hy1 : y.1 = x.2 := by simp [hy2, he] at h2; exact h2
        exact Or.inr (Prod.ext hy1 hy2)
  · rintro (rfl | rfl)
    · rfl
    · exact (occ_swap x).symm

noncomputable def lump (x : V × V) (z : V → ℕ) : ℚ := by
  classical
  exact ∑ y, if occ y = z then K a B x y else 0

theorem lump_swap (x : V × V) (z : V → ℕ) : lump a B x.swap z = lump a B x z := by
  classical
  unfold lump
  apply Fintype.sum_equiv (Equiv.prodComm V V)
  intro y
  change (if occ y = z then K a B x.swap y else 0) = (if occ y.swap = z then K a B x y.swap else 0)
  have he : K a B x.swap y = K a B x y.swap := K_swap a B x y.swap
  simp [occ_swap, he]

theorem lump_well_defined {x x' : V × V} (h : occ x = occ x') (z : V → ℕ) : lump a B x z = lump a B x' z := by
  rcases (occ_eq_iff x x').mp h with rfl | rfl
  · rfl
  · exact (lump_swap a B x z).symm

-- Total ordered mass, independent of the selected update block.
theorem mass_total [Nonempty V] : ∑ y, mass a y = total a (Finset.univ : Finset V) * (total a Finset.univ + 1) := by
  let x : V × V := (Classical.arbitrary V, Classical.arbitrary V)
  have h := norm_both a (Finset.univ : Finset V) x (Finset.mem_univ _) (Finset.mem_univ _)
  rw [norm, fiber_both _ _ (Finset.mem_univ _) (Finset.mem_univ _), Finset.univ_product_univ] at h
  exact h
end DMTwo

#print axioms DMTwo.sig_swap
#print axioms DMTwo.swap_eq_sig
#print axioms DMTwo.norm_swap
#print axioms DMTwo.K_swap
#print axioms DMTwo.occ
#print axioms DMTwo.occ_swap
#print axioms DMTwo.occ_eq_iff
#print axioms DMTwo.lump
#print axioms DMTwo.lump_swap
#print axioms DMTwo.lump_well_defined
#print axioms DMTwo.mass_total
