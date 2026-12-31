import Kakeya.Collision
import Mathlib.Algebra.Order.Field.Power
open scoped BigOperators
namespace Kakeya

theorem pow_two_ge_succ (n : ℕ) : n+1≤2^n := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [pow_succ]
    omega

theorem scalar_integer_bound (a : ℕ) (ha : 0<a) :
    (2:ℚ)/(a:ℚ)≥(2:ℚ)^((2:ℤ)-(a:ℤ)) := by
  obtain ⟨n,rfl⟩ := Nat.exists_eq_succ_of_ne_zero ha.ne'
  have h : (n+1:ℚ)≤2^n := by exact_mod_cast pow_two_ge_succ n
  have hpos : (0:ℚ)<2^n := by positivity
  rw [show (2:ℤ)-(↑(n+1):ℤ)=1-(n:ℤ) by omega,zpow_sub₀ (by norm_num : (2:ℚ)≠0),zpow_one,zpow_natCast]
  apply div_le_div_of_nonneg_left (by norm_num) (by positivity)
  exact_mod_cast pow_two_ge_succ n

theorem zpow_support_zero (k : ℤ) :
    (1:ℚ)+(k:ℚ)≤(2:ℚ)^k := by
  by_cases hk : 0≤k
  · lift k to ℕ using hk
    rw [zpow_natCast]
    exact_mod_cast (show 1+k≤2^k by rw [add_comm]; exact pow_two_ge_succ k)
  · have h : k≤-1 := by omega
    have hq : (k:ℚ)≤-1 := by exact_mod_cast h
    exact (show (1:ℚ)+(k:ℚ)≤0 by linarith).trans (by positivity)

theorem zpow_support (m r : ℤ) :
    (2:ℚ)^m*(1+(r:ℚ)-(m:ℚ)) ≤ (2:ℚ)^r := by
  have h := mul_le_mul_of_nonneg_left (zpow_support_zero (r-m)) (by positivity : (0:ℚ)≤2^m)
  rw [←zpow_add₀ (by norm_num : (2:ℚ)≠0),show m+(r-m)=r by omega,Int.cast_sub] at h
  simpa only [add_sub_assoc] using h

universe u
variable (F : Type u) [Field F] [Fintype F] [DecidableEq F]

theorem weight_integer_bound (n : ℕ) (f : Offsets F n) (s : F) (x : Space F n) :
    (2:ℚ)^n*weight F n f s x≥(2:ℚ)^(deficit F n f s x) := by
  induction n with
  | zero => simp [weight,deficit]
  | succ n ih =>
    simp only [weight,deficit,pow_succ,zpow_add₀ (by norm_num : (2:ℚ)≠0)]
    have h1 := ih f.1 x.1
    have h2 := scalar_integer_bound _ (fibreSize_pos F (f.2 x.1) s x.2)
    calc (2:ℚ)^(deficit F n f.1 s x.1)*2^((2:ℤ)-(fibreSize F (f.2 x.1) s x.2:ℤ))
       ≤ ((2:ℚ)^n*weight F n f.1 s x.1)*(2/(fibreSize F (f.2 x.1) s x.2:ℚ)) :=
        mul_le_mul h1 h2 (by positivity) (mul_nonneg (by positivity) (weight_nonneg F n f.1 s x.1))
      _=_:=by ring

theorem weighted_support_total (n : ℕ) (f : Offsets F n) (m : ℤ) :
    (2:ℚ)^m*((Fintype.card F:ℚ)^(n+1)+(n:ℚ)*(Fintype.card F:ℚ)^n-(m:ℚ)*(Fintype.card F:ℚ)^(n+1)) ≤
      (2:ℚ)^n*(kakeyaSize F n f:ℚ) := by
  let q : ℚ := Fintype.card F
  have hpoint (s : F) (x : Space F n) : (2:ℚ)^m*(1+(deficit F n f s x:ℚ)-(m:ℚ)) ≤ (2:ℚ)^n*weight F n f s x :=
    (zpow_support m _).trans (weight_integer_bound F n f s x)
  have hd : (∑ s : F, ∑ x : Space F n, (deficit F n f s x:ℚ))=(n:ℚ)*q^n := by
    have h := congrArg (fun z : ℤ=>(z:ℚ)) (deficit_total F n f)
    simpa [q,Int.cast_sum] using h
  have hs := Finset.sum_le_sum (fun s (_ : s∈Finset.univ)=>Finset.sum_le_sum (fun x (_ : x∈Finset.univ)=>hpoint s x))
  have hsum : (∑ s : F, ∑ x : Space F n, (2:ℚ)^m*(1+(deficit F n f s x:ℚ)-(m:ℚ)))=
      (2:ℚ)^m*(q^(n+1)+(n:ℚ)*q^n-(m:ℚ)*q^(n+1)) := by
    simp only [←Finset.mul_sum,Finset.sum_sub_distrib,Finset.sum_add_distrib,Finset.sum_const,Finset.card_univ,nsmul_eq_mul,space_card,Nat.cast_pow]
    rw [hd]
    dsimp [q]
    ring
  rw [hsum] at hs
  simp_rw [←Finset.mul_sum] at hs
  exact hs.trans (mul_le_mul_of_nonneg_left (total_weight_lower F n f) (by positivity))

theorem triangular_integer_jensen (n : ℕ) (f : Offsets F n) :
    ((Fintype.card F:ℚ)^(n+1)/(2:ℚ)^n) * (2:ℚ)^(n/Fintype.card F) *
      (1+(n:ℚ)/(Fintype.card F:ℚ)-(n/Fintype.card F:ℕ)) ≤ (kakeyaSize F n f:ℚ) := by
  have h := weighted_support_total F n f (n/Fintype.card F:ℕ)
  rw [zpow_natCast] at h
  rw [Int.cast_natCast] at h
  have hq : (0:ℚ)<Fintype.card F := by exact_mod_cast (Fintype.card_pos : 0<Fintype.card F)
  have hpow : (0:ℚ)<2^n := by positivity
  have he : ((Fintype.card F:ℚ)^(n+1)/(2:ℚ)^n) * (2:ℚ)^(n/Fintype.card F) *
      (1+(n:ℚ)/(Fintype.card F:ℚ)-(n/Fintype.card F:ℕ)) =
      ((2:ℚ)^(n/Fintype.card F)*((Fintype.card F:ℚ)^(n+1)+(n:ℚ)*(Fintype.card F:ℚ)^n-(n/Fintype.card F:ℕ)*(Fintype.card F:ℚ)^(n+1)))/(2:ℚ)^n := by
    field_simp [hq.ne',hpow.ne']
    ring
  rw [he,div_le_iff₀ hpow]
  simpa only [mul_comm (kakeyaSize F n f:ℚ) (2^n)] using h

theorem triangular_second_order (n : ℕ) (f : Offsets F n) :
    ((Fintype.card F:ℚ)^(n+1)/(2:ℚ)^n)*(1+(n:ℚ)/(Fintype.card F:ℚ)) ≤ (kakeyaSize F n f:ℚ) := by
  have h := weighted_support_total F n f 0
  simp at h
  have hq : (0:ℚ)<Fintype.card F := by exact_mod_cast (Fintype.card_pos : 0<Fintype.card F)
  have hpow : (0:ℚ)<2^n := by positivity
  rw [div_mul_eq_mul_div,div_le_iff₀ hpow]
  have he : (Fintype.card F:ℚ)^(n+1)*(1+(n:ℚ)/(Fintype.card F:ℚ))=
      (Fintype.card F:ℚ)^(n+1)+(n:ℚ)*(Fintype.card F:ℚ)^n := by
    field_simp [hq.ne']
    ring
  rw [he]
  simpa only [mul_comm (kakeyaSize F n f:ℚ) (2^n)] using h

end Kakeya

#print axioms Kakeya.pow_two_ge_succ
#print axioms Kakeya.scalar_integer_bound
#print axioms Kakeya.zpow_support_zero
#print axioms Kakeya.zpow_support
#print axioms Kakeya.weight_integer_bound
#print axioms Kakeya.weighted_support_total
#print axioms Kakeya.triangular_integer_jensen
#print axioms Kakeya.triangular_second_order
