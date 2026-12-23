import Mathlib.Data.ZMod.QuotientRing
import Mathlib.GroupTheory.SpecificGroups.Cyclic
import Mathlib.Data.Nat.GCD.BigOperators

/-! Each prime exceeds half of every p_j - 1 and is odd. Consequently the
nineteen prime coordinates and the horizontal coordinate are coprime. -/
namespace Lewis

private theorem large_prime (p q : ℕ) (hp : Nat.Prime p) (hq : Nat.Prime q) (pp : 2 < p)
    (pq : 2 < q) (h : q ≤ 2*p) : Nat.Coprime (q-1) p := by
  apply Nat.coprime_comm.mpr
  apply hp.coprime_iff_not_dvd.mpr
  intro hd
  have he := Nat.eq_of_dvd_of_lt_two_mul (by omega : q-1 ≠ 0) hd (by omega)
  have op := hp.eq_two_or_odd
  have oq := hq.eq_two_or_odd
  omega

private theorem split_coprime {ι : Type} [Fintype ι] (p : ι → ℕ)
    (hinj : Function.Injective p) (hp : ∀ i, Nat.Prime (p i))
    (hl : ∀ i, 130 < p i) (hu : ∀ i j, p j ≤ 2*p i) :
    IsAddCyclic (ZMod (130 * ∏ i, (p i - 1)) × ((i : ι) → ZMod (p i))) := by
  have hdist : Pairwise (Function.onFun Nat.Coprime p) := by
    intro i j hij
    exact (Nat.coprime_primes (hp i) (hp j)).mpr (fun e => hij (hinj e))
  have hprod : Nat.Coprime (130 * ∏ i, (p i - 1)) (∏ i, p i) := by
    refine Nat.coprime_prod_right_iff.mpr ?_
    intro i _
    refine Nat.coprime_mul_iff_left.mpr ⟨?_, Nat.coprime_prod_left_iff.mpr ?_⟩
    · exact Nat.coprime_comm.mpr ((hp i).coprime_iff_not_dvd.mpr (fun hd =>
        (hl i).not_ge (Nat.le_of_dvd (by decide : 0 < 130) hd)))
    · exact fun j _ => large_prime _ _ (hp i) (hp j)
        (lt_trans (by decide) (hl i)) (lt_trans (by decide) (hl j)) (hu i j)
  let e := (ZMod.chineseRemainder hprod).trans
    (RingEquiv.prodCongr (RingEquiv.refl _) (ZMod.prodEquivPi p hdist))
  exact e.toAddEquiv.isAddCyclic.mp (by infer_instance)

theorem cyclic (x : ℕ) (hx : 10000 ≤ x) (p : Fin 19 → ℕ)
    (hinj : Function.Injective p)
    (hp : ∀ i, Nat.Prime (p i) ∧ 10^20*x < p i ∧ p i ≤ (10^20+1)*x) :
    IsAddCyclic (ZMod (130 * ∏ i, (p i - 1)) × ((i : Fin 19) → ZMod (p i))) := by
  refine split_coprime p hinj (fun i => (hp i).1) ?_ ?_
  · intro i
    have h := (hp i).2.1
    omega
  · intro i j
    have h := (hp i).2.1
    have h' := (hp j).2.2
    omega

#print axioms cyclic
end Lewis
