import Mathlib.Tactic
namespace PrimePowerCartierFormal
open Ideal Ideal.Quotient

-- The standard geom-sum quotient proof of the library's NumberTheory.Basic lemma,
-- reproduced locally since the exact module is not in the pinned cache.
theorem prime_power_lift {R : Type*} [CommRing R] {p : ℕ} {a b : R}
    (h : (p:R)∣a-b) (k : ℕ) : (p^(k+1):R)∣a^(p^k)-b^(p^k) := by
  induction k with
  | zero => rwa [pow_one,pow_zero,pow_one,pow_one]
  | succ k ih =>
    rw [pow_succ p k,pow_mul,pow_mul,← geom_sum₂_mul,pow_succ']
    refine mul_dvd_mul ?_ ih
    let f : R →+* R ⧸ span {(p:R)} := mk (span {(p:R)})
    have hf : ∀ r : R,(p:R)∣r ↔ f r=0 := fun r => by rw [eq_zero_iff_mem,mem_span_singleton]
    rw [hf,map_sub,sub_eq_zero] at h
    rw [hf,RingHom.map_geom_sum₂,map_pow,map_pow,h,geom_sum₂_self,mul_eq_zero_of_left]
    rw [← map_natCast f,eq_zero_iff_mem,mem_span_singleton]

open MvPolynomial

noncomputable def expandLocal {σ R : Type*} [CommSemiring R] (p : ℕ) :
    MvPolynomial σ R →+* MvPolynomial σ R :=
  MvPolynomial.eval₂Hom MvPolynomial.C (fun i => (MvPolynomial.X i)^p)

theorem expand_C {σ R : Type*} [CommSemiring R] (p : ℕ) (a : R) :
    expandLocal p (MvPolynomial.C a : MvPolynomial σ R)=MvPolynomial.C a := by
  exact MvPolynomial.eval₂Hom_C _ _ _

theorem expand_X {σ R : Type*} [CommSemiring R] (p : ℕ) (i : σ) :
    expandLocal p (MvPolynomial.X i : MvPolynomial σ R)=(MvPolynomial.X i)^p := by
  exact MvPolynomial.eval₂_X _ _ _

theorem expand_natural {σ R S : Type*} [CommSemiring R] [CommSemiring S]
    (p : ℕ) (f : R →+* S) (Q : MvPolynomial σ R) :
    MvPolynomial.map f (expandLocal p Q)=expandLocal p (MvPolynomial.map f Q) := by
  induction Q using MvPolynomial.induction_on with
  | C a => simp [expand_C]
  | add Q P hQ hP => simp only [map_add,hQ,hP]
  | mul_X Q i hQ => simp only [map_mul,expand_X,MvPolynomial.map_X,map_pow,hQ]

theorem frobenius_zmod_local {σ : Type*} (p : ℕ) [Fact p.Prime]
    (Q : MvPolynomial σ (ZMod p)) : Q^p=expandLocal p Q := by
  induction Q using MvPolynomial.induction_on with
  | C a => rw [expand_C,← MvPolynomial.C_pow,ZMod.pow_card]
  | add Q P hQ hP => rw [add_pow_char,map_add,hQ,hP]
  | mul_X Q i hQ => rw [mul_pow,map_mul,hQ,expand_X]

theorem int_poly_prime_congruence {σ : Type*} (p : ℕ) [Fact p.Prime]
    (Q : MvPolynomial σ ℤ) :
    (p : MvPolynomial σ ℤ)∣Q^p-expandLocal p Q := by
  rw [← map_natCast (MvPolynomial.C : ℤ →+* MvPolynomial σ ℤ)]
  apply (MvPolynomial.C_dvd_iff_map_hom_eq_zero (Int.castRingHom (ZMod p)) (p:ℤ)
    (CharP.intCast_eq_zero_iff (ZMod p) p) _).mpr
  rw [map_sub,map_pow,expand_natural,frobenius_zmod_local,sub_self]

theorem integer_lift_identity {σ : Type*} (p k : ℕ) [Fact p.Prime]
    (Q : MvPolynomial σ ℤ) :
    (p^(k+1):MvPolynomial σ ℤ)∣Q^(p^(k+1))-(expandLocal p Q)^(p^k) := by
  rw [pow_succ' p k,pow_mul]
  exact prime_power_lift (int_poly_prime_congruence p Q) k

theorem prime_power_expand {σ : Type*} (p k : ℕ) [Fact p.Prime]
    (Q : MvPolynomial σ (ZMod (p^(k+1)))) :
    Q^(p^(k+1))=(expandLocal p Q)^(p^k) := by
  let f : MvPolynomial σ ℤ →+* MvPolynomial σ (ZMod (p^(k+1))) := MvPolynomial.map (Int.castRingHom (ZMod (p^(k+1))))
  obtain ⟨P,hP⟩ : ∃ P : MvPolynomial σ ℤ,f P=Q :=
    MvPolynomial.map_surjective _ ZMod.intCast_surjective Q
  obtain ⟨B,hB⟩ := integer_lift_identity p k P
  have hm := congrArg f hB
  rw [map_sub,map_pow,map_pow,show f (expandLocal p P)=expandLocal p Q from
    (expand_natural p _ P).trans (congrArg (expandLocal p) hP),hP,map_mul,map_pow,map_natCast] at hm
  have hz : (p:MvPolynomial σ (ZMod (p^(k+1))))^(k+1)=0 := by
    rw [← Nat.cast_pow,← map_natCast (MvPolynomial.C : ZMod (p^(k+1)) →+* MvPolynomial σ (ZMod (p^(k+1)))),ZMod.natCast_self,map_zero]
  rw [hz,zero_mul,sub_eq_zero] at hm
  exact hm

section Cartier
variable {σ R : Type*} [CommSemiring R] [DecidableEq σ]
open Finset

noncomputable def quotientExponent (p : ℕ) (m : σ →₀ ℕ) : σ →₀ ℕ :=
  Finsupp.mapRange (fun n=>n/p) (Nat.zero_div p) m

noncomputable def cartier (p : ℕ) (e : σ →₀ ℕ) (Q : MvPolynomial σ R) : MvPolynomial σ R := by
  classical
  exact ∑ m∈Q.support, if ∀ i,m i%p=e i then
    MvPolynomial.monomial (quotientExponent p m) (MvPolynomial.coeff m Q) else 0

omit [DecidableEq σ] in
theorem quotient_apply (p : ℕ) (m : σ →₀ ℕ) (i : σ) :
    quotientExponent p m i=m i/p := rfl

omit [DecidableEq σ] in
theorem residue_quotient_unique (p : ℕ) (e m t : σ →₀ ℕ)
    (hr : ∀ i,m i%p=e i) (hq : quotientExponent p m=t) :
    m=p • t+e := by
  ext i
  have hd : m i/p=t i := by rw [← quotient_apply, hq]
  simp only [Finsupp.add_apply,Finsupp.smul_apply,nsmul_eq_mul]
  rw [← hd,← hr i]
  exact (Nat.div_add_mod _ _).symm

omit [DecidableEq σ] in
theorem residue_quotient_target (p : ℕ) (e t : σ →₀ ℕ) (hp : 0<p) (he : ∀ i,e i<p) :
    (∀ i,(p • t+e) i%p=e i) ∧ quotientExponent p (p • t+e)=t := by
  constructor
  · intro i
    simp only [Finsupp.add_apply,Finsupp.smul_apply,nsmul_eq_mul]
    simp [Nat.mod_eq_of_lt (he i)]
  · ext i
    simp only [quotient_apply,Finsupp.add_apply,Finsupp.smul_apply,nsmul_eq_mul]
    rw [Nat.add_comm]
    change (e i+p*t i)/p=t i
    rw [Nat.add_mul_div_left _ _ hp]
    simp [Nat.div_eq_of_lt (he i)]

theorem cartier_coefficient (p : ℕ) (e t : σ →₀ ℕ) (hp : 0<p) (he : ∀ i,e i<p)
    (Q : MvPolynomial σ R) :
    MvPolynomial.coeff t (cartier p e Q)=MvPolynomial.coeff (p • t+e) Q := by
  classical
  unfold cartier
  rw [MvPolynomial.coeff_sum]
  rw [Finset.sum_eq_single (p • t+e)]
  · have hh := residue_quotient_target p e t hp he
    rw [if_pos hh.1,hh.2,MvPolynomial.coeff_monomial,if_pos rfl]
  · intro m hm hne
    by_cases hr : ∀ i,m i%p=e i
    · simp only [if_pos hr,MvPolynomial.coeff_monomial]
      have hq : quotientExponent p m≠t := fun h => hne (residue_quotient_unique p e m t hr h)
      rw [if_neg hq]
    · simp [hr]
  · intro hn
    have hzero : MvPolynomial.coeff (p • t+e) Q=0 := by
      by_contra h
      exact hn (MvPolynomial.mem_support_iff.mpr h)
    have hh := residue_quotient_target p e t hp he
    rw [if_pos hh.1,hh.2,MvPolynomial.coeff_monomial,if_pos rfl,hzero]

omit [DecidableEq σ] in
theorem cartier_degree_bound (p : ℕ) (e : σ →₀ ℕ) (Q : MvPolynomial σ R) (i : σ) :
    MvPolynomial.degreeOf i (cartier p e Q) ≤ MvPolynomial.degreeOf i Q/p := by
  classical
  rw [MvPolynomial.degreeOf_le_iff]
  intro t ht
  by_contra h
  have hlt : MvPolynomial.degreeOf i Q/p<t i := lt_of_not_ge h
  have hc : MvPolynomial.coeff t (cartier p e Q)=0 := by
    unfold cartier
    rw [MvPolynomial.coeff_sum]
    apply Finset.sum_eq_zero
    intro m hm
    by_cases hr : ∀ j,m j%p=e j
    · simp only [if_pos hr,MvPolynomial.coeff_monomial]
      have hne : quotientExponent p m≠t := by
        intro heq
        have hmi : m i≤MvPolynomial.degreeOf i Q :=
          (MvPolynomial.degreeOf_le_iff.mp (le_refl _)) m hm
        have hdiv : m i/p ≤ MvPolynomial.degreeOf i Q/p := Nat.div_le_div_right hmi
        rw [← quotient_apply,heq] at hdiv
        omega
      rw [if_neg hne]
    · simp [hr]
  exact (MvPolynomial.mem_support_iff.mp ht) hc

omit [DecidableEq σ] in
theorem bounded_numerator (p M D : ℕ) (hp : 0<p) (e : σ →₀ ℕ)
    (U Q : MvPolynomial σ R) (i : σ)
    (hU : MvPolynomial.degreeOf i U≤D) (hQ : M * MvPolynomial.degreeOf i Q≤D) :
    MvPolynomial.degreeOf i (cartier p e (U*Q^((p-1)*M)))≤D := by
  apply (cartier_degree_bound p e _ i).trans
  apply (Nat.div_le_iff_le_mul_add_pred hp).2
  have hmul := MvPolynomial.degreeOf_mul_le i U (Q^((p-1)*M))
  have hpow := MvPolynomial.degreeOf_pow_le i Q ((p-1)*M)
  have h : MvPolynomial.degreeOf i (U*Q^((p-1)*M))≤p*D := by
    calc
      _ ≤ MvPolynomial.degreeOf i U+MvPolynomial.degreeOf i (Q^((p-1)*M)) := hmul
      _ ≤ D+(p-1)*(M*MvPolynomial.degreeOf i Q) := by nlinarith [hpow]
      _ ≤ D+(p-1)*D := Nat.add_le_add_left (Nat.mul_le_mul_left _ hQ) _
      _ = p*D := by rw [← one_add_mul]; congr 1; omega
  calc
    _ ≤ p*D := h
    _ ≤ _ := by rw [mul_comm]; omega

theorem cartier_add_local (p : ℕ) (e : σ →₀ ℕ) (hp : 0<p) (he : ∀ i,e i<p)
    (U V : MvPolynomial σ R) :
    cartier p e (U+V)=cartier p e U+cartier p e V := by
  ext t
  rw [cartier_coefficient p e t hp he,MvPolynomial.coeff_add,MvPolynomial.coeff_add,
    cartier_coefficient p e t hp he,cartier_coefficient p e t hp he]

theorem cartier_mul_X_power (p : ℕ) (e : σ →₀ ℕ) (hp : 0<p) (he : ∀ i,e i<p)
    (U : MvPolynomial σ R) (j : σ) :
    cartier p e (U*(MvPolynomial.X j)^p)=cartier p e U*MvPolynomial.X j := by
  ext t
  have hX : (MvPolynomial.X j : MvPolynomial σ R)=MvPolynomial.monomial (Finsupp.single j 1) 1 := by
    simpa using (MvPolynomial.X_pow_eq_monomial (R:=R) (n:=j) (e:=1))
  rw [cartier_coefficient p e t hp he,MvPolynomial.X_pow_eq_monomial,MvPolynomial.coeff_mul_monomial',hX,
    MvPolynomial.coeff_mul_monomial']
  have hiff : Finsupp.single j p ≤ p • t+e ↔ Finsupp.single j 1≤t := by
    rw [Finsupp.single_le_iff,Finsupp.single_le_iff]
    simp only [Finsupp.add_apply,Finsupp.smul_apply,nsmul_eq_mul]
    by_cases ht : t j=0
    · simp [ht,not_le_of_gt (he j)]
    · have ht1 : 1≤t j := Nat.one_le_iff_ne_zero.mpr ht
      have hm : p≤p*t j := by simpa using Nat.mul_le_mul_left p ht1
      exact iff_of_true (hm.trans (Nat.le_add_right _ _)) ht1
  by_cases h : Finsupp.single j 1≤t
  · rw [if_pos (hiff.mpr h),if_pos h,cartier_coefficient p e _ hp he]
    congr 2
    ext i
    simp only [Finsupp.tsub_apply,Finsupp.add_apply,Finsupp.smul_apply,nsmul_eq_mul]
    by_cases hij : j=i
    · subst i
      simp only [Finsupp.single_apply,if_true]
      have ht1 : 1≤t j := Finsupp.single_le_iff.mp h
      have hm : p≤p*t j := by simpa using Nat.mul_le_mul_left p ht1
      rw [Nat.mul_sub_left_distrib,mul_one]
      change p*t j+e j-p=p*t j-p+e j
      omega
    · simp [hij]
  · rw [if_neg (fun h₁=>h (hiff.mp h₁)),if_neg h]

theorem cartier_mul_expanded (p : ℕ) (e : σ →₀ ℕ) (hp : 0<p) (he : ∀ i,e i<p)
    (U V : MvPolynomial σ R) :
    cartier p e (U*expandLocal p V)=cartier p e U*V := by
  induction V using MvPolynomial.induction_on generalizing U with
  | C a =>
    rw [expand_C,mul_comm U,mul_comm (cartier p e U)]
    ext t
    rw [cartier_coefficient p e t hp he,MvPolynomial.coeff_C_mul,MvPolynomial.coeff_C_mul,
      cartier_coefficient p e t hp he]
  | add V W hV hW =>
    rw [map_add,mul_add,cartier_add_local p e hp he,hV,hW,mul_add]
  | mul_X V j ih =>
    rw [map_mul,expand_X,← mul_assoc,cartier_mul_X_power p e hp he,ih,mul_assoc]

theorem cartier_prime_power_product (p k : ℕ) [Fact p.Prime] (e : σ →₀ ℕ)
    (he : ∀ i,e i<p) (U Q : MvPolynomial σ (ZMod (p^(k+1)))) :
    cartier p e (U*Q^(p^(k+1)))=cartier p e U*Q^(p^k) := by
  rw [prime_power_expand p k Q,← map_pow]
  exact cartier_mul_expanded p e (Fact.out : p.Prime).pos he U _

end Cartier
end PrimePowerCartierFormal
#print axioms PrimePowerCartierFormal.prime_power_lift
#print axioms PrimePowerCartierFormal.expand_C
#print axioms PrimePowerCartierFormal.expand_X
#print axioms PrimePowerCartierFormal.expand_natural
#print axioms PrimePowerCartierFormal.frobenius_zmod_local
#print axioms PrimePowerCartierFormal.int_poly_prime_congruence
#print axioms PrimePowerCartierFormal.integer_lift_identity
#print axioms PrimePowerCartierFormal.prime_power_expand
#print axioms PrimePowerCartierFormal.quotient_apply
#print axioms PrimePowerCartierFormal.residue_quotient_unique
#print axioms PrimePowerCartierFormal.residue_quotient_target
#print axioms PrimePowerCartierFormal.cartier_coefficient
#print axioms PrimePowerCartierFormal.cartier_degree_bound
#print axioms PrimePowerCartierFormal.bounded_numerator
#print axioms PrimePowerCartierFormal.cartier_add_local
#print axioms PrimePowerCartierFormal.cartier_mul_X_power
#print axioms PrimePowerCartierFormal.cartier_mul_expanded
#print axioms PrimePowerCartierFormal.cartier_prime_power_product
