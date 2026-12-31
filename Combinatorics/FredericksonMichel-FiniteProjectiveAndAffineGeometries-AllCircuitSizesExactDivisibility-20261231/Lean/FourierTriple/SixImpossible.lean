import SmallPrime
namespace CircuitCertificate
private theorem prime_pow_ne_six (p d:ℕ) (hp:p.Prime) : 6≠p^d := by
  intro hc
  have hd:0<d := by
    by_contra! hh
    have he:d=0:=by omega
    rw [he,pow_zero] at hc
    omega
  have hpd:p∣6 := by rw [hc]; exact dvd_pow_self p (by omega)
  have hple:p≤6 := Nat.le_of_dvd (by decide) hpd
  have hp2:2≤p:=hp.two_le
  have hcases:p=2∨p=3 := by
    interval_cases p
    · decide
    · decide
    · norm_num at hpd
    · norm_num at hpd
    · norm_num at hp
  rcases hcases with hp|hp
  · rw [hp] at hc
    have hle:(2:ℕ)^d≤2^3:=by rw [←hc]; decide
    have hd3:d≤3 := (Nat.pow_le_pow_iff_right (by decide :1<2)).mp hle
    interval_cases d <;> norm_num at hc
  · rw [hp] at hc
    have hle:(3:ℕ)^d≤3^2:=by rw [←hc]; decide
    have hd2:d≤2 := (Nat.pow_le_pow_iff_right (by decide :1<3)).mp hle
    interval_cases d <;> norm_num at hc
variable {K:Type*} [Field K] [Fintype K]
theorem card_ne_six {p:ℕ} [Fact p.Prime] [Module (ZMod p) K] [IsScalarTower (ZMod p) K K] : Fintype.card K≠6 := by
  intro h
  have hc := Module.card_eq_pow_finrank (K:=ZMod p) (V:=K)
  rw [ZMod.card,h] at hc
  exact prime_pow_ne_six p _ Fact.out hc
#print axioms card_ne_six
end CircuitCertificate
