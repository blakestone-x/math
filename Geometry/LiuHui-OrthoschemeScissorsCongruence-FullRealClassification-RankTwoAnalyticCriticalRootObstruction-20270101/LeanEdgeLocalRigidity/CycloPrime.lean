import CycloVal
import GlobalOdd
noncomputable section
namespace Orthoscheme
open Polynomial
theorem primitive_positive_place_prime_power {p n : ℕ} (hp : p.Prime)
    {v : AddValuation ℂ (WithTop ℝ)} (hv : NormalizedPlace p v) {x:ℂ}
    (hn : 1<n) (hx : IsPrimitiveRoot x n) (hpos : 0<val v (1-x)) :
    ∃ k:ℕ, 0<k ∧ n=p^k ∧ (n.totient:ℝ)*val v (1-x)=1 := by
  have H := primitive_cyclotomic_valuation v hn hx
  have ht : (0:ℝ)<n.totient := by exact_mod_cast Nat.totient_pos.mpr (by omega : 0<n)
  by_cases he : ∃ q:ℕ, q.Prime ∧ ∃ k:ℕ, n=q^k
  · obtain ⟨q,hq,k,hqk⟩:=he
    have hk : 0<k := by by_contra! H; rw [show k=0 by omega,pow_zero] at hqk; omega
    obtain ⟨l,rfl⟩ := Nat.exists_eq_succ_of_ne_zero hk.ne'
    haveI : Fact q.Prime := ⟨hq⟩
    rw [hqk,eval_one_cyclotomic_prime_pow,hv q hq.ne_zero] at H
    have hpq : p=q := by
      by_contra H'
      have hd : ¬p∣q := by intro hh; exact H' ((Nat.prime_dvd_prime_iff_eq hp hq).mp hh)
      have He := padicValNat.eq_zero_of_not_dvd hd
      rw [He,Nat.cast_zero] at H
      exact (mul_pos (by simpa [hqk] using ht) hpos).ne' H.symm
    subst q
    rw [padicValNat_self] at H
    exact ⟨l+1,by omega,hqk,by simpa only [← hqk,Nat.cast_one] using H.symm⟩
  · have HC : (cyclotomic n ℂ).eval 1=1 := eval_one_cyclotomic_not_prime_pow (fun hp k hk => he ⟨_,hp,k,hk.symm⟩)
    rw [HC,val_one] at H
    exact False.elim ((mul_pos ht hpos).ne' H.symm)
end Orthoscheme
#print axioms Orthoscheme.primitive_positive_place_prime_power
