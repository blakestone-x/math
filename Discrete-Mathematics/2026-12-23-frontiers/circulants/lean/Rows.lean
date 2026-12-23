import Radix
import Mathlib.RingTheory.Int.Basic

/-! Nine ordinary directions rotate so each gets two consecutive zeros.
The positive nodes are L and L+L/k, with L = 93222360 and
k = 54,55,56,57,59,60,63. -/
namespace Lewis

private def mark (i : I) : ℤ :=
  [0,93222360,94948700,94917312,94887045,94857840,94802400,94776066,94702080].get i

private def rotIndex (i : I) (j : J) : I :=
  ⟨(i.val + 9 - j.val / 2) % 9, Nat.mod_lt _ (by decide)⟩

def node (i : I) (j : J) : ℤ := mark (rotIndex i j)

theorem nodeBound (i : I) (j : J) : |node i j| ≤ 1000000000 := by
  have h : ∀ a : I, |mark a| ≤ 1000000000 := by decide +kernel
  exact h (rotIndex i j)

theorem nodeBreak (i : I) : ∃ b : J, node i (prev b) = 0 ∧ node i b = 0 := by
  have h : ∀ a : I, ∃ b : J, node a (prev b) = 0 ∧ node a b = 0 := by decide +kernel
  exact h i

theorem nodes (i k : I) (j : J) (h : i ≠ k) :
    node i j ≠ node k j ∧ node i j - node k j ∣ node k j := by
  have h₁ : ∀ a b : I, a ≠ b → mark a ≠ mark b ∧ mark a - mark b ∣ mark b := by
    decide +kernel
  have h₂ : ∀ a b : I, ∀ c : J, a ≠ b → rotIndex a c ≠ rotIndex b c := by
    decide +kernel
  exact h₁ _ _ (h₂ i k j h)

private theorem nodeCoprime (i k : I) (h : i ≠ k) (j : J)
    (p : ℕ) (hp : Nat.Prime p) (hl : 2000000000 < p) :
    IsCoprime (node i j - node k j) (p : ℤ) := by
  rw [Int.isCoprime_iff_nat_coprime, Int.natAbs_natCast]
  apply Nat.coprime_comm.mpr
  apply hp.coprime_iff_not_dvd.mpr
  intro hd
  have he := Nat.le_of_dvd (Int.natAbs_pos.mpr (sub_ne_zero.mpr (nodes i k j h).1)) hd
  have hi := abs_le.mp (nodeBound i j)
  have hk := abs_le.mp (nodeBound k j)
  omega

theorem digit (x : ℕ) (hx : 10^25 ≤ x) (p : J → ℕ)
    (hp : ∀ j, Nat.Prime (p j) ∧ 10^20*x < p j ∧ p j ≤ (10^20+1)*x)
    (H : ℤ) (hh : (10^20+10^11)*(x : ℤ) ≤ 2*H)
    (i k : I) (h : i ≠ k) (j : J) (s : ℤ) (z : ZMod (p (nextJ j))) :
    ∃ a b e : ℤ, |a| ≤ H ∧ |b| ≤ H ∧ s = a + b + ((p j : ℤ)-1)*e ∧
      ((node i j*a + node k j*b : ℤ) : ZMod (p (nextJ j))) = z := by
  obtain ⟨hz,hl,hu⟩ := hp (nextJ j)
  obtain ⟨_,hl',hu'⟩ := hp j
  obtain ⟨hne,hd⟩ := nodes i k j h
  have hc := nodeCoprime i k h j _ hz (lt_trans (show 2000000000 < 10^20*x from
    lt_of_lt_of_le (by decide) (Nat.mul_le_mul_left _ hx)) hl)
  have hs : ((p j : ℤ)-1) + 10000000000 * |(p (nextJ j) : ℤ)-((p j : ℤ)-1)| + 10 ≤ 2*H := by
    rw [abs_eq_max_neg]
    omega
  obtain ⟨z,rfl⟩ := ZMod.intCast_surjective z
  obtain ⟨a,b,ha,hb,h₁,h₂⟩ := pairDigit (p (nextJ j)) ((p j : ℤ)-1)
    (node i j) (node k j) H (by omega) (by omega)
    (nodeBound i j) (nodeBound k j) hne hd hc hs s z
  obtain ⟨u,hu⟩ := Int.dvd_iff_emod_eq_zero.mpr h₁
  refine ⟨a,b,-u,ha,hb,?_,?_⟩
  · linear_combination -hu
  · apply (ZMod.intCast_eq_intCast_iff_dvd_sub _ _ _).mpr
    rw [← neg_sub]
    exact dvd_neg.mpr (Int.dvd_iff_emod_eq_zero.mpr h₂)

#print axioms nodeBound
#print axioms nodeBreak
#print axioms nodes
#print axioms digit
end Lewis
