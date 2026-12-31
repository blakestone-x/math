import SmallPrime
namespace CircuitCertificate
variable {p:ℕ} [Fact p.Prime] {K:Type*} [Field K] [Fintype K] [Module (ZMod p) K]
theorem prime_of_card_eight (h:Fintype.card K=8) : p=2 := by
  let s:=Module.finrank (ZMod p) K
  have hs:0<s:=Module.finrank_pos
  have hcard:Fintype.card K=p^s:=by rw [Module.card_eq_pow_finrank (K:=ZMod p),ZMod.card p]
  have hdiv:p∣8:=by rw [←h,hcard]; exact dvd_pow_self p (by omega)
  have hpow:p∣2^3:=hdiv
  have hp:p.Prime:=Fact.out
  have hd:p∣2:=hp.dvd_of_dvd_pow hpow
  rcases (Nat.dvd_prime Nat.prime_two).mp hd with h|h
  · exact False.elim (hp.ne_one h)
  · exact h
#print axioms prime_of_card_eight
end CircuitCertificate
