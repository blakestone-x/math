import Mathlib.Tactic
import Mathlib.Data.ZMod.Basic

namespace VajpeyiCertificateFormal

theorem prime8161 : Nat.Prime 8161 := by norm_num

def mpFuel (a m : ℕ) : ℕ → ℕ → ℕ
  | 0, _ => 1 % m
  | fuel+1, n =>
    let b := mpFuel a m fuel (n/2)
    if n%2=0 then (b*b)%m else (b*b*a)%m

theorem mpFuel_correct (a m fuel n : ℕ) (hn : n<2^fuel) :
    (mpFuel a m fuel n : ZMod m)=(a:ZMod m)^n := by
  induction fuel generalizing n with
  | zero =>
    have he : n=0 := by simpa using hn
    subst n
    simp [mpFuel,ZMod.natCast_mod]
  | succ fuel ih =>
    have ht : n/2<2^fuel := by rw [pow_succ] at hn; omega
    have h := ih (n/2) ht
    rw [mpFuel]
    split
    · rename_i he
      rw [ZMod.natCast_mod,Nat.cast_mul,h]
      calc
        _ = (a:ZMod m)^(n/2+n/2) := (pow_add _ _ _).symm
        _ = _ := by congr 1; omega
    · rename_i he
      rw [ZMod.natCast_mod,Nat.cast_mul,Nat.cast_mul,h]
      calc
        _ = (a:ZMod m)^(n/2+n/2+1) := by rw [pow_succ,pow_add]
        _ = _ := by congr 1; omega

def mp (a m n : ℕ) : ℕ := mpFuel a m 16 n

theorem powmod_value (a n v : ℕ) (hn : n<65536) (h : mp a 8161 n=v) :
    (a:ZMod 8161)^n=(v:ZMod 8161) := by
  have he := mpFuel_correct a 8161 16 n (by exact hn)
  change (mp a 8161 n : ZMod 8161)=_ at he
  rw [h] at he
  exact he.symm

theorem p3_1360 : (3:ZMod 8161)^1360 = 1 := powmod_value 3 1360 1 (by decide) (by decide)
theorem p3_680 : (3:ZMod 8161)^680 = 8160 := powmod_value 3 680 8160 (by decide) (by decide)
theorem p3_272 : (3:ZMod 8161)^272 = 3076 := powmod_value 3 272 3076 (by decide) (by decide)
theorem p3_80 : (3:ZMod 8161)^80 = 4065 := powmod_value 3 80 4065 (by decide) (by decide)
theorem p5_680 : (5:ZMod 8161)^680 = 1 := powmod_value 5 680 1 (by decide) (by decide)
theorem p5_340 : (5:ZMod 8161)^340 = 8160 := powmod_value 5 340 8160 (by decide) (by decide)
theorem p5_136 : (5:ZMod 8161)^136 = 3177 := powmod_value 5 136 3177 (by decide) (by decide)
theorem p5_40 : (5:ZMod 8161)^40 = 3394 := powmod_value 5 40 3394 (by decide) (by decide)
theorem p2_1360 : (2:ZMod 8161)^1360 = 2903 := powmod_value 2 1360 2903 (by decide) (by decide)
theorem p3_494 : (3:ZMod 8161)^494=5 := powmod_value 3 494 5 (by decide) (by decide)
theorem square5 : ((3:ZMod 8161)^247)^2=5 := by
  rw [← pow_mul]
  exact p3_494

theorem prime_divisors_1360 (p : ℕ) (hp : Nat.Prime p) (hd : p ∣ 1360) :
    p=2 ∨ p=5 ∨ p=17 := by
  have h : p ∣ 2^4*5*17 := by exact hd
  rcases hp.dvd_mul.mp h with hf|hf
  · rcases hp.dvd_mul.mp hf with hh|hh
    · exact Or.inl ((Nat.prime_dvd_prime_iff_eq hp (by norm_num)).mp (hp.dvd_of_dvd_pow hh))
    · exact Or.inr (Or.inl ((Nat.prime_dvd_prime_iff_eq hp (by norm_num)).mp hh))
  · exact Or.inr (Or.inr ((Nat.prime_dvd_prime_iff_eq hp (by norm_num)).mp hf))

theorem order3 : orderOf (3:ZMod 8161)=1360 := by
  apply orderOf_eq_of_pow_and_pow_div_prime (by decide) p3_1360
  intro p hp hd
  rcases prime_divisors_1360 p hp hd with rfl|rfl|rfl
  · change (3:ZMod 8161)^680≠1; rw [p3_680]; decide
  · change (3:ZMod 8161)^272≠1; rw [p3_272]; decide
  · change (3:ZMod 8161)^80≠1; rw [p3_80]; decide

theorem order5 : orderOf (5:ZMod 8161)=680 := by
  apply orderOf_eq_of_pow_and_pow_div_prime (by decide) p5_680
  intro p hp hd
  have hh : p∣1360 := dvd_trans hd (by decide)
  rcases prime_divisors_1360 p hp hh with rfl|rfl|rfl
  · change (5:ZMod 8161)^340≠1; rw [p5_340]; decide
  · change (5:ZMod 8161)^136≠1; rw [p5_136]; decide
  · change (5:ZMod 8161)^40≠1; rw [p5_40]; decide

theorem no_nonsquare_submonoid (H : Submonoid (ZMod 8161)) (h3 : 3∈H) :
    ∃ z∈H, z^2=5 :=
  ⟨3^247,H.pow_mem h3 _,square5⟩

def witnessH : Submonoid (ZMod 8161) where
  carrier := {r | r^1360=1}
  one_mem' := by simp
  mul_mem' := by
    intro a b ha hb
    change a^1360=1 at ha
    change b^1360=1 at hb
    change (a*b)^1360=1
    rw [mul_pow,ha,hb]
    simp

theorem membership_certificate :
    (3:ZMod 8161)∈witnessH ∧ (5:ZMod 8161)∈witnessH ∧
    (-1:ZMod 8161)∈witnessH ∧ (2:ZMod 8161)∉witnessH := by
  change (3:ZMod 8161)^1360=1 ∧ (5:ZMod 8161)^1360=1 ∧
    (-1:ZMod 8161)^1360=1 ∧ (2:ZMod 8161)^1360≠1
  refine ⟨p3_1360,?_,?_,?_⟩
  · rw [show 1360=680*2 by decide,pow_mul,p5_680]; simp
  · rw [show 1360=2*680 by decide,pow_mul]; simp
  · rw [p2_1360]; decide

theorem neg_five_half : (5:ZMod 8161)^340 = -1 := by rw [p5_340]; decide

theorem power_density_witness :
    8161%192=97 ∧ (3:ZMod 8161)^((8161-1)/6)=1 ∧
    (3:ZMod 8161)^((8161-1)/12)=-1 ∧
    (5:ZMod 8161)^((8161-1)/12)=1 ∧
    (5:ZMod 8161)^((8161-1)/24)=-1 ∧
    (2:ZMod 8161)^((8161-1)/6)≠1 := by
  refine ⟨by decide,p3_1360,?_,p5_680,neg_five_half,?_⟩
  · change (3:ZMod 8161)^680=-1
    rw [p3_680]; decide
  · change (2:ZMod 8161)^1360≠1
    rw [p2_1360]; decide

end VajpeyiCertificateFormal

#print axioms VajpeyiCertificateFormal.prime8161
#print axioms VajpeyiCertificateFormal.mpFuel_correct
#print axioms VajpeyiCertificateFormal.powmod_value
#print axioms VajpeyiCertificateFormal.p3_1360
#print axioms VajpeyiCertificateFormal.p3_680
#print axioms VajpeyiCertificateFormal.p3_272
#print axioms VajpeyiCertificateFormal.p3_80
#print axioms VajpeyiCertificateFormal.p5_680
#print axioms VajpeyiCertificateFormal.p5_340
#print axioms VajpeyiCertificateFormal.p5_136
#print axioms VajpeyiCertificateFormal.p5_40
#print axioms VajpeyiCertificateFormal.p2_1360
#print axioms VajpeyiCertificateFormal.p3_494
#print axioms VajpeyiCertificateFormal.square5
#print axioms VajpeyiCertificateFormal.order3
#print axioms VajpeyiCertificateFormal.order5
#print axioms VajpeyiCertificateFormal.no_nonsquare_submonoid
#print axioms VajpeyiCertificateFormal.prime_divisors_1360
#print axioms VajpeyiCertificateFormal.membership_certificate
#print axioms VajpeyiCertificateFormal.neg_five_half
#print axioms VajpeyiCertificateFormal.power_density_witness
