import PrimeWitness
namespace CircuitCertificate
theorem small_prime_arithmetic (p s q:ℕ) (hp:Nat.Prime p) (hs:0<s) (hcard:q=p^s) (hq:q=2∨q=3∨q=4∨q=5) :
    (q=2→p=2) ∧ (q=3→p=3) ∧ (q=4→p=2) ∧ (q=5→p=5) := by
  have hp2:2≤p := hp.two_le
  have hp4 : p≠4 := by intro h; rw [h] at hp; exact (by decide : ¬Nat.Prime 4) hp
  have hpq : p≤p^s := by
    simpa using (Nat.pow_le_pow_right (by omega : 0<p) (show 1≤s by omega))
  have hp5:p≤5 := by omega
  have hs2:s≤2 := by
    by_contra! h
    have h1:2^s≤p^s := Nat.pow_le_pow_left hp2 _
    have h2:2^3≤2^s := Nat.pow_le_pow_right (by decide : 0<2) h
    omega
  interval_cases p
  all_goals interval_cases s
  all_goals rcases hq with rfl|rfl|rfl|rfl
  all_goals try (norm_num at hcard hp ⊢)
  all_goals try omega
#print axioms small_prime_arithmetic
variable {p:ℕ} [Fact p.Prime] {K:Type*} [Field K] [Fintype K] [Module (ZMod p) K]
theorem small_prime_of_card (hq:Fintype.card K=2∨Fintype.card K=3∨Fintype.card K=4∨Fintype.card K=5) :
    (Fintype.card K=2→p=2) ∧ (Fintype.card K=3→p=3) ∧
    (Fintype.card K=4→p=2) ∧ (Fintype.card K=5→p=5) := by
  let s:=Module.finrank (ZMod p) K
  have hs:0<s := Module.finrank_pos
  have hcard : Fintype.card K=p^s := by rw [Module.card_eq_pow_finrank (K:=ZMod p),ZMod.card p]
  exact small_prime_arithmetic p s _ (Fact.out) hs hcard hq
#print axioms small_prime_of_card
end CircuitCertificate
