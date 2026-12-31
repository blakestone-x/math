import PrimeWitness
namespace CircuitCertificate
variable {E:Type*} [Field E]
theorem prime_label_powers_injective {k:ℕ} (hk:k.Prime) (r:E) (hr0:r≠0)
    (hr:r^k=1) (hne:r≠1) : Function.Injective (fun i:Fin k=>r^(i:ℕ)) := by
  let u : Eˣ:=Units.mk0 r hr0
  have hu:u^k=1 := Units.ext hr
  have hdiv:=orderOf_dvd_iff_pow_eq_one.mpr hu
  rcases (Nat.dvd_prime hk).mp hdiv with h|h
  · have h1:=pow_orderOf_eq_one u
    rw [h,pow_one] at h1
    exact False.elim (hne (congrArg Units.val h1))
  · intro i j he
    have hh:u^(i:ℕ)=u^(j:ℕ) := Units.ext he
    have hm:=pow_eq_pow_iff_modEq.mp hh
    rw [h,Nat.ModEq,Nat.mod_eq_of_lt i.isLt,Nat.mod_eq_of_lt j.isLt] at hm
    exact Fin.ext hm
#print axioms prime_label_powers_injective
end CircuitCertificate
