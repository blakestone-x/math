import OddPart
import IntegerData
import SharedInteger
import Mathlib.Data.Nat.Factorization.Basic
noncomputable section
namespace Orthoscheme
open scoped Nat
def NormalizedPlace (p : ℕ) (v : AddValuation ℂ (WithTop ℝ)) : Prop :=
  ∀ n : ℕ, n≠0 → val v (n:ℂ)=padicValNat p n
def AllNormalizedPlaces : Prop := ∀ p : ℕ, p.Prime → ∃ v, NormalizedPlace p v
theorem lengths_lt_diagonal {a c d : ℕ} (_ha : 0<a) (_hc : 0<c) (hd : a^2+c^2<d^2) :
    a<d ∧ c<d := by
  constructor
  · by_contra! H
    have hh := Nat.pow_le_pow_left H 2
    omega
  · by_contra! H
    have hh := Nat.pow_le_pow_left H 2
    omega
theorem normalized_difference_squares {p c d : ℕ} {v : AddValuation ℂ (WithTop ℝ)}
    (hv : NormalizedPlace p v) (hcd : c<d) :
    val v ((d:ℂ)^2-(c:ℂ)^2)=padicValNat p (d^2-c^2) := by
  have H : c^2<d^2 := Nat.pow_lt_pow_left hcd (by norm_num)
  rw [← Nat.cast_pow,← Nat.cast_pow,← Nat.cast_sub H.le,hv _ (by omega)]
theorem normalized_odd_place_bound {a c d p : ℕ} [Fact p.Prime]
    (ha : 0<a) (hc : 0<c) (hd : a^2+c^2<d^2)
    (hangle : integerSliceAngleCondition a c d)
    (hp : 3≤p) (hpa : ¬ p∣a) (hpd : ¬ p∣d)
    {v : AddValuation ℂ (WithTop ℝ)} (hv : NormalizedPlace p v) :
    padicValNat p (d^2-a^2)≤2*padicValNat p c := by
  have ⟨had,hcd⟩ := lengths_lt_diagonal ha hc hd
  have h2 : val v (2:ℂ)=0 := by
    rw [show (2:ℂ)=((2:ℕ):ℂ) by norm_num,hv 2 (by norm_num),padicValNat.eq_zero_of_not_dvd (show ¬p∣2 by intro h; have H:=Nat.le_of_dvd (by norm_num : 0<2) h; omega),Nat.cast_zero]
  have hav : val v (a:ℂ)=0 := by rw [hv a ha.ne',padicValNat.eq_zero_of_not_dvd hpa,Nat.cast_zero]
  have hdv : val v (d:ℂ)=0 := by rw [hv d (lt_trans ha had).ne',padicValNat.eq_zero_of_not_dvd hpd,Nat.cast_zero]
  have hcv : 0≤val v (c:ℂ) := by rw [hv c hc.ne']; positivity
  have H := integer_slice_odd_place_bound ha hc hd hangle v h2 hav hdv hcv
  rw [normalized_difference_squares hv had,hv c hc.ne'] at H
  exact_mod_cast H
theorem no_odd_common_divisor_oddpart_bound {a c d : ℕ}
    (ha : 0<a) (hc : 0<c) (hd : a^2+c^2<d^2)
    (hangle : integerSliceAngleCondition a c d)
    (hplaces : AllNormalizedPlaces)
    (hcommon : ∀ p, p.Prime → 3≤p → ¬p∣Nat.gcd c d) :
    ordCompl[2] (d^2-c^2) ∣ a^2 := by
  have ⟨had,hcd⟩ := lengths_lt_diagonal ha hc hd
  have hN : d^2-c^2≠0 := by have H := Nat.pow_lt_pow_left hcd (by norm_num : 2≠0); omega
  apply oddpart_divides_of_odd_prime_bounds hN ha.ne'
  intro p hprime hp2
  letI : Fact p.Prime := ⟨hprime⟩
  have hp : 3≤p := by have := hprime.two_le; omega
  by_cases hdvd : p∣d^2-c^2
  · have hpc : ¬p∣c := by
      intro H
      have h1 : p∣c^2 := dvd_pow H (by norm_num)
      have h2 : p∣d^2 := by
        have H := Nat.dvd_add hdvd h1
        rwa [Nat.sub_add_cancel (Nat.pow_le_pow_left hcd.le 2)] at H
      exact hcommon p hprime hp (Nat.dvd_gcd H (hprime.dvd_of_dvd_pow h2))
    have hpd : ¬p∣d := by
      intro H
      have h1 : p∣d^2 := dvd_pow H (by norm_num)
      have h2 : p∣c^2 := by
        have H := Nat.dvd_sub h1 hdvd
        rwa [Nat.sub_sub_self (Nat.pow_le_pow_left hcd.le 2)] at H
      exact hcommon p hprime hp (Nat.dvd_gcd (hprime.dvd_of_dvd_pow h2) H)
    obtain ⟨v,hv⟩ := hplaces p hprime
    have hswap : c^2+a^2<d^2 := by simpa [add_comm] using hd
    exact normalized_odd_place_bound hc ha hswap (integer_slice_swap hangle) hp hpc hpd hv
  · rw [padicValNat.eq_zero_of_not_dvd hdvd]; omega
theorem prime_gcd_division {a d : ℕ} (ha : 0<a) (had : a<d) :
    let g:=Nat.gcd a d; let A:=a/g; let D:=d/g
    0<g ∧ 0<A ∧ A<D ∧ a=g*A ∧ d=g*D ∧ Nat.Coprime A D := by
  dsimp
  have hg : 0<Nat.gcd a d := Nat.gcd_pos_of_pos_left _ ha
  have ha' : a=Nat.gcd a d*(a/Nat.gcd a d) := by rw [mul_comm,Nat.div_mul_cancel (Nat.gcd_dvd_left a d)]
  have hd' : d=Nat.gcd a d*(d/Nat.gcd a d) := by rw [mul_comm,Nat.div_mul_cancel (Nat.gcd_dvd_right a d)]
  refine ⟨hg,?_,?_,ha',hd',Nat.coprime_div_gcd_div_gcd hg⟩
  · apply Nat.pos_of_ne_zero
    intro H'
    rw [H',mul_zero] at ha'
    exact ha.ne' ha'
  · by_contra! H
    have H' := Nat.mul_le_mul_left (Nat.gcd a d) H
    rw [← hd',← ha'] at H'
    omega
theorem common_odd_prime_size {a c d p : ℕ} [Fact p.Prime]
    (ha : 0<a) (hc : 0<c) (hd : a^2+c^2<d^2)
    (hangle : integerSliceAngleCondition a c d)
    (hplaces : AllNormalizedPlaces) (hprim : Nat.gcd (Nat.gcd a d) c=1)
    (hp : 3≤p) (hpg : p∣Nat.gcd a d) :
    p∣d / Nat.gcd a d-a / Nat.gcd a d ∧
    Nat.gcd a d>d / Nat.gcd a d := by
  have ⟨had,hcd⟩ := lengths_lt_diagonal ha hc hd
  obtain ⟨hg,hA,hAD,hag,hdg,hcop⟩ := prime_gcd_division ha had
  have hpc : ¬p∣c := by
    intro H
    have H' := Nat.dvd_gcd hpg H
    rw [hprim] at H'
    have H'' := Nat.le_of_dvd (by norm_num : 0<1) H'
    omega
  obtain ⟨v,hv⟩ := hplaces p (Fact.out : Nat.Prime p)
  obtain ⟨h1,h2,h3⟩ := integer_slice_shared_prime_bound ha hc hd hg hA hAD hag hdg hcop hp hpg hpc hangle v hv
  exact ⟨h1,h3⟩
theorem primitivity_swap {a c d : ℕ} (h : Nat.gcd (Nat.gcd a d) c=1) :
    Nat.gcd (Nat.gcd c d) a=1 := by simpa only [Nat.gcd_comm,Nat.gcd_left_comm,Nat.gcd_assoc] using h
theorem shared_gcd_coprime {a c d : ℕ} (h : Nat.gcd (Nat.gcd a d) c=1) :
    Nat.Coprime (Nat.gcd a d) (Nat.gcd c d) := by
  exact Nat.Coprime.coprime_dvd_right (Nat.gcd_dvd_left c d) h
theorem at_most_one_odd_shared_gcd {a c d : ℕ}
    (ha : 0<a) (hc : 0<c) (hd : a^2+c^2<d^2)
    (hangle : integerSliceAngleCondition a c d)
    (hplaces : AllNormalizedPlaces) (hprim : Nat.gcd (Nat.gcd a d) c=1) :
    (∀ p, p.Prime → 3≤p → ¬p∣Nat.gcd a d) ∨
    (∀ p, p.Prime → 3≤p → ¬p∣Nat.gcd c d) := by
  by_contra! H
  obtain ⟨⟨p,hp,hp3,hpg⟩,⟨q,hq,hq3,hqg⟩⟩ := H
  letI : Fact p.Prime := ⟨hp⟩
  letI : Fact q.Prime := ⟨hq⟩
  have h1 := (common_odd_prime_size ha hc hd hangle hplaces hprim hp3 hpg).2
  have h2 := (common_odd_prime_size hc ha (by simpa [add_comm] using hd) (integer_slice_swap hangle)
    hplaces (primitivity_swap hprim) hq3 hqg).2
  have ⟨had,hcd⟩ := lengths_lt_diagonal ha hc hd
  obtain ⟨hg1,hA1,hAD1,ha1,hd1,hcop1⟩ := prime_gcd_division ha had
  obtain ⟨hg2,hA2,hAD2,ha2,hd2,hcop2⟩ := prime_gcd_division hc hcd
  have hcop := shared_gcd_coprime hprim
  have hdiv1 : Nat.gcd a d ∣ d/Nat.gcd c d := by
    apply hcop.dvd_of_dvd_mul_left
    rw [← hd2]; exact Nat.gcd_dvd_right a d
  have hdiv2 : Nat.gcd c d ∣ d/Nat.gcd a d := by
    apply hcop.symm.dvd_of_dvd_mul_left
    rw [← hd1]; exact Nat.gcd_dvd_right c d
  exact two_shared_divisors_impossible h1 h2 hdiv1 hdiv2 (lt_trans hA1 hAD1) (lt_trans hA2 hAD2)
end Orthoscheme
#print axioms Orthoscheme.NormalizedPlace
#print axioms Orthoscheme.AllNormalizedPlaces
#print axioms Orthoscheme.lengths_lt_diagonal
#print axioms Orthoscheme.normalized_difference_squares
#print axioms Orthoscheme.normalized_odd_place_bound
#print axioms Orthoscheme.no_odd_common_divisor_oddpart_bound
#print axioms Orthoscheme.prime_gcd_division
#print axioms Orthoscheme.common_odd_prime_size
#print axioms Orthoscheme.primitivity_swap
#print axioms Orthoscheme.shared_gcd_coprime
#print axioms Orthoscheme.at_most_one_odd_shared_gcd
