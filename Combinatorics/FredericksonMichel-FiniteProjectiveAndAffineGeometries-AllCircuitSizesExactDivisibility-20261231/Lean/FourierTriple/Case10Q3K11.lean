import RabinCore
import CertMod
open Polynomial CircuitCertificate
noncomputable section
namespace Case10Q3K11
local instance : Fact (Nat.Prime 3) := ⟨by decide⟩
local notation "R" => (ZMod 3)[X]
def P : R := (1 + 2*X^3 + 2*X^5 + X^7 + X^8 + 2*X^9 + X^10)
lemma P_degree : P.natDegree=10 := by unfold P; compute_degree!
local notation "A" => AdjoinRoot P
local notation "mk" => AdjoinRoot.mk P
lemma frob1_aux : (mk (X))^3=mk (X^3) := by
  apply mk_pow_of_identity P _ _ 0 0; unfold P; ring
lemma frob1 : (mk (X:R))^(3^1)=mk (X^3) := by exact frob1_aux
lemma cop1 : IsCoprime P (X^(3^1)-X) := by
  apply coprime_of_mk_inverse P _ (1 + 2*X + X^3 + 2*X^6 + 2*X^7 + X^8 + X^9)
  rw [map_mul,map_sub,map_pow,frob1,←map_sub]
  have hh := mk_mul_of_identity P ((X^3)-X) (1 + 2*X + X^3 + 2*X^6 + 2*X^7 + X^8 + X^9) 1 (2 + 2*X + X^2) (- 1 - X - X^2 - X^3 - X^4 - 2*X^5 - X^6 - 2*X^7 - 2*X^8 - 2*X^9 - 2*X^10 - X^11) (by unfold P; ring)
  simpa only [map_one] using hh
lemma frob2_aux : (mk (X^3))^3=mk (X^9) := by
  apply mk_pow_of_identity P _ _ 0 0; unfold P; ring
lemma frob2 : (mk (X:R))^(3^2)=mk (X^9) := by rw [pow_succ,pow_mul,frob1,frob2_aux]
lemma cop2 : IsCoprime P (X^(3^2)-X) := by
  apply coprime_of_mk_inverse P _ (1 + 2*X + 2*X^2 + 2*X^5 + X^6 + X^7 + 2*X^8 + X^9)
  rw [map_mul,map_sub,map_pow,frob2,←map_sub]
  have hh := mk_mul_of_identity P ((X^9)-X) (1 + 2*X + 2*X^2 + 2*X^5 + X^6 + X^7 + 2*X^8 + X^9) 1 (2 + 2*X + X^2 + 2*X^4 + X^8) (- 1 - X - X^2 - 2*X^3 - 2*X^4 - 2*X^5 - 2*X^6 - 3*X^7 - 2*X^8 - 4*X^9 - 2*X^10 - 2*X^11 - X^12 - 2*X^13) (by unfold P; ring)
  simpa only [map_one] using hh
lemma frob3_aux : (mk (X^9))^3=mk (1 + 2*X + X^2 + 2*X^4 + 2*X^5 + 2*X^6 + X^7 + 2*X^8 + 2*X^9) := by
  apply mk_pow_of_identity P _ _ (2 + X + 2*X^2 + 2*X^3 + 2*X^4 + 2*X^5 + X^6 + X^7 + 2*X^8 + X^10 + X^14 + X^16 + X^17) (- 1 - X - X^2 - 2*X^3 - 2*X^4 - 4*X^5 - 3*X^6 - 4*X^7 - 5*X^8 - 5*X^9 - 5*X^10 - 5*X^11 - 4*X^12 - 5*X^13 - 3*X^14 - 3*X^15 - 2*X^16 - 3*X^17 - X^18 - 2*X^19 - X^20 - X^21 - X^22 - X^23 - X^24 - X^25 - X^26); unfold P; ring
lemma frob3 : (mk (X:R))^(3^3)=mk (1 + 2*X + X^2 + 2*X^4 + 2*X^5 + 2*X^6 + X^7 + 2*X^8 + 2*X^9) := by rw [pow_succ,pow_mul,frob2,frob3_aux]
lemma frob4_aux : (mk (1 + 2*X + X^2 + 2*X^4 + 2*X^5 + 2*X^6 + X^7 + 2*X^8 + 2*X^9))^3=mk (1 + X + X^2 + 2*X^3 + 2*X^4 + 2*X^5 + X^6 + 2*X^7 + X^9) := by
  apply mk_pow_of_identity P _ _ (2*X + 2*X^2 + 2*X^6 + X^8 + 2*X^13 + X^14 + 2*X^16 + 2*X^17) (X + 4*X^2 + 6*X^3 + 5*X^4 + 10*X^5 + 20*X^6 + 27*X^7 + 31*X^8 + 39*X^9 + 56*X^10 + 61*X^11 + 64*X^12 + 72*X^13 + 88*X^14 + 87*X^15 + 78*X^16 + 78*X^17 + 79*X^18 + 68*X^19 + 52*X^20 + 46*X^21 + 39*X^22 + 28*X^23 + 17*X^24 + 10*X^25 + 6*X^26 + 2*X^27); unfold P; ring
lemma frob4 : (mk (X:R))^(3^4)=mk (1 + X + X^2 + 2*X^3 + 2*X^4 + 2*X^5 + X^6 + 2*X^7 + X^9) := by rw [pow_succ,pow_mul,frob3,frob4_aux]
lemma frob5_aux : (mk (1 + X + X^2 + 2*X^3 + 2*X^4 + 2*X^5 + X^6 + 2*X^7 + X^9))^3=mk (2*X^2 + 2*X^6 + X^7 + X^8) := by
  apply mk_pow_of_identity P _ _ (1 + X^2 + 2*X^3 + 2*X^5 + X^6 + 2*X^7 + 2*X^8 + 2*X^11 + X^14 + X^16 + X^17) (X + X^2 + 3*X^3 + 8*X^4 + 11*X^5 + 17*X^6 + 26*X^7 + 33*X^8 + 44*X^9 + 51*X^10 + 57*X^11 + 62*X^12 + 63*X^13 + 61*X^14 + 56*X^15 + 48*X^16 + 41*X^17 + 32*X^18 + 25*X^19 + 15*X^20 + 12*X^21 + 5*X^22 + 5*X^23 + X^25 - X^26); unfold P; ring
lemma frob5 : (mk (X:R))^(3^5)=mk (2*X^2 + 2*X^6 + X^7 + X^8) := by rw [pow_succ,pow_mul,frob4,frob5_aux]
lemma cop5 : IsCoprime P (X^(3^5)-X) := by
  apply coprime_of_mk_inverse P _ (1 + 2*X + X^2 + 2*X^3 + 2*X^4 + X^7 + 2*X^9)
  rw [map_mul,map_sub,map_pow,frob5,←map_sub]
  have hh := mk_mul_of_identity P ((2*X^2 + 2*X^6 + X^7 + X^8)-X) (1 + 2*X + X^2 + 2*X^3 + 2*X^4 + X^7 + 2*X^9) 1 (2 + 2*X + 2*X^3 + 2*X^4 + X^5 + X^6 + 2*X^7) (- 1 - X - X^3 - 2*X^4 - X^5 - X^6 - X^7 - 2*X^8 - X^9 - 3*X^10 - 3*X^12 - 2*X^13 - 2*X^14 - X^16) (by unfold P; ring)
  simpa only [map_one] using hh
lemma frob6_aux : (mk (2*X^2 + 2*X^6 + X^7 + X^8))^3=mk (X + 2*X^2 + 2*X^3 + 2*X^6 + 2*X^9) := by
  apply mk_pow_of_identity P _ _ (2*X + X^2 + X^3 + 2*X^4 + X^5 + X^10 + 2*X^11 + X^13 + X^14) (- X - X^2 - X^3 - 2*X^4 - X^5 - 2*X^7 - 2*X^8 - 3*X^9 + 5*X^10 + X^11 + 2*X^12 - 3*X^13 + 5*X^14 + 7*X^15 + 8*X^16 + 3*X^17 + 3*X^18 + 2*X^19 + 4*X^20 + 3*X^21 + 2*X^22); unfold P; ring
lemma frob6 : (mk (X:R))^(3^6)=mk (X + 2*X^2 + 2*X^3 + 2*X^6 + 2*X^9) := by rw [pow_succ,pow_mul,frob5,frob6_aux]
lemma frob7_aux : (mk (X + 2*X^2 + 2*X^3 + 2*X^6 + 2*X^9))^3=mk (2 + 2*X + 2*X^2 + X^3 + 2*X^5 + 2*X^6 + 2*X^8 + X^9) := by
  apply mk_pow_of_identity P _ _ (1 + X + X^2 + X^3 + X^4 + 2*X^6 + X^7 + 2*X^10 + 2*X^14 + 2*X^16 + 2*X^17) (- 1 - X - X^2 - X^3 + X^4 + 4*X^5 + 8*X^6 + 10*X^7 + 8*X^8 + 7*X^9 + 13*X^10 + 15*X^11 + 14*X^12 + 17*X^13 + 22*X^14 + 13*X^15 + 6*X^16 + 13*X^17 + 18*X^18 + 6*X^20 + 14*X^21 - 2*X^22 - 2*X^23 + 6*X^24 - 2*X^25 - 2*X^26 + 2*X^27); unfold P; ring
lemma frob7 : (mk (X:R))^(3^7)=mk (2 + 2*X + 2*X^2 + X^3 + 2*X^5 + 2*X^6 + 2*X^8 + X^9) := by rw [pow_succ,pow_mul,frob6,frob7_aux]
lemma frob8_aux : (mk (2 + 2*X + 2*X^2 + X^3 + 2*X^5 + 2*X^6 + 2*X^8 + X^9))^3=mk (2 + 2*X + X^2 + X^3 + X^4 + X^5 + 2*X^9) := by
  apply mk_pow_of_identity P _ _ (X + 2*X^2 + X^3 + X^5 + X^6 + 2*X^7 + X^8 + X^10 + 2*X^11 + 2*X^13 + X^16 + X^17) (2 + 7*X + 15*X^2 + 22*X^3 + 23*X^4 + 26*X^5 + 35*X^6 + 44*X^7 + 56*X^8 + 58*X^9 + 60*X^10 + 66*X^11 + 59*X^12 + 57*X^13 + 59*X^14 + 53*X^15 + 51*X^16 + 42*X^17 + 30*X^18 + 32*X^19 + 19*X^20 + 11*X^21 + 14*X^22 + 9*X^23 + 4*X^24 + 3*X^25 + X^26); unfold P; ring
lemma frob8 : (mk (X:R))^(3^8)=mk (2 + 2*X + X^2 + X^3 + X^4 + X^5 + 2*X^9) := by rw [pow_succ,pow_mul,frob7,frob8_aux]
lemma frob9_aux : (mk (2 + 2*X + X^2 + X^3 + X^4 + X^5 + 2*X^9))^3=mk (1 + 2*X^3 + X^4 + 2*X^5 + 2*X^7 + X^8) := by
  apply mk_pow_of_identity P _ _ (1 + X^3 + 2*X^4 + 2*X^5 + 2*X^6 + 2*X^7 + X^8 + 2*X^10 + 2*X^14 + 2*X^16 + 2*X^17) (2 + 8*X + 12*X^2 + 13*X^3 + 17*X^4 + 20*X^5 + 21*X^6 + 16*X^7 + 13*X^8 + 18*X^9 + 22*X^10 + 19*X^11 + 16*X^12 + 15*X^13 + 17*X^14 + 10*X^15 + 5*X^16 + 2*X^17 + 11*X^18 + 6*X^19 + 2*X^20 + 2*X^21 + 2*X^22 + 2*X^23 - 2*X^24 - 2*X^25 - 2*X^26 + 2*X^27); unfold P; ring
lemma frob9 : (mk (X:R))^(3^9)=mk (1 + 2*X^3 + X^4 + 2*X^5 + 2*X^7 + X^8) := by rw [pow_succ,pow_mul,frob8,frob9_aux]
lemma frob10_aux : (mk (1 + 2*X^3 + X^4 + 2*X^5 + 2*X^7 + X^8))^3=mk (X) := by
  apply mk_pow_of_identity P _ _ (1 + 2*X + X^3 + 2*X^4 + X^5 + X^7 + 2*X^8 + 2*X^10 + X^13 + X^14) (- X + X^3 - X^4 + X^5 + 2*X^6 + 4*X^7 + 7*X^8 + 4*X^9 + 12*X^10 + 15*X^11 + 16*X^12 + 17*X^13 + 18*X^14 + 26*X^15 + 16*X^16 + 17*X^17 + 14*X^18 + 12*X^19 + 8*X^20 + 4*X^21 + 3*X^22 + X^23); unfold P; ring
lemma frob10 : (mk (X:R))^(3^10)=mk (X) := by rw [pow_succ,pow_mul,frob9,frob10_aux]
theorem P_irreducible : Irreducible P := by
  apply irred_of_coprime_divisors P (by rw [P_degree]; decide)
  · rw [P_degree,←AdjoinRoot.mk_eq_zero,map_sub,map_pow,frob10,sub_self]
  · intro e he he2 hd
    rw [P_degree] at he2 hd
    interval_cases e
    · exact cop1
    · exact cop2
    · norm_num at hd
    · norm_num at hd
    · exact cop5
    · norm_num at hd
    · norm_num at hd
    · norm_num at hd
    · norm_num at hd
#print axioms P_irreducible
end Case10Q3K11
