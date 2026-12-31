import RabinCore
import CertMod
open Polynomial CircuitCertificate
noncomputable section
namespace Case12Q3K13
local instance : Fact (Nat.Prime 3) := ⟨by decide⟩
local notation "R" => (ZMod 3)[X]
def P : R := (2 + X^2 + X^5 + 2*X^8 + X^9 + 2*X^11 + X^12)
lemma P_degree : P.natDegree=12 := by unfold P; compute_degree!
local notation "A" => AdjoinRoot P
local notation "mk" => AdjoinRoot.mk P
lemma frob1_aux : (mk (X))^3=mk (X^3) := by
  apply mk_pow_of_identity P _ _ 0 0; unfold P; ring
lemma frob1 : (mk (X:R))^(3^1)=mk (X^3) := by exact frob1_aux
lemma cop1 : IsCoprime P (X^(3^1)-X) := by
  apply coprime_of_mk_inverse P _ (2 + X + 2*X^3 + 2*X^4 + X^7 + X^8 + X^9 + 2*X^11)
  rw [map_mul,map_sub,map_pow,frob1,←map_sub]
  have hh := mk_mul_of_identity P ((X^3)-X) (2 + X + 2*X^3 + 2*X^4 + X^7 + X^8 + X^9 + 2*X^11) 1 (1 + 2*X + 2*X^2) (- 1 - 2*X - 2*X^2 - X^4 - X^5 - X^8 - 2*X^9 - 2*X^10 - X^11 - 2*X^12 - 2*X^13) (by unfold P; ring)
  simpa only [map_one] using hh
lemma frob2_aux : (mk (X^3))^3=mk (X^9) := by
  apply mk_pow_of_identity P _ _ 0 0; unfold P; ring
lemma frob2 : (mk (X:R))^(3^2)=mk (X^9) := by rw [pow_succ,pow_mul,frob1,frob2_aux]
lemma cop2 : IsCoprime P (X^(3^2)-X) := by
  apply coprime_of_mk_inverse P _ (1 + X + 2*X^2 + X^3 + 2*X^4 + 2*X^5 + 2*X^6 + X^7 + 2*X^9 + X^10)
  rw [map_mul,map_sub,map_pow,frob2,←map_sub]
  have hh := mk_mul_of_identity P ((X^9)-X) (1 + X + 2*X^2 + X^3 + 2*X^4 + 2*X^5 + 2*X^6 + X^7 + 2*X^9 + X^10) 1 (1 + X + 2*X^2 + X^7) (- 1 - X - 2*X^2 - X^3 - X^4 - X^5 - X^6 - 2*X^7 - X^8 - X^9 - 2*X^10 - X^11 - X^12 - X^13) (by unfold P; ring)
  simpa only [map_one] using hh
lemma frob3_aux : (mk (X^9))^3=mk (2 + 2*X^3 + X^4 + 2*X^5 + 2*X^10 + X^11) := by
  apply mk_pow_of_identity P _ _ (2 + 2*X^2 + 2*X^3 + 2*X^7 + X^9 + X^13 + X^14 + X^15) (- 2 - 2*X^2 - 2*X^3 - X^4 - 2*X^5 - 2*X^7 - 2*X^8 - 2*X^9 - 2*X^10 - 4*X^11 - 2*X^12 - 2*X^13 - 3*X^14 - 3*X^15 - X^16 - X^17 - 2*X^18 - X^19 - X^20 - X^21 - X^22 - X^23 - X^24 - X^25 - X^26); unfold P; ring
lemma frob3 : (mk (X:R))^(3^3)=mk (2 + 2*X^3 + X^4 + 2*X^5 + 2*X^10 + X^11) := by rw [pow_succ,pow_mul,frob2,frob3_aux]
lemma cop3 : IsCoprime P (X^(3^3)-X) := by
  apply coprime_of_mk_inverse P _ (X^2 + 2*X^4 + X^5 + 2*X^10 + X^11)
  rw [map_mul,map_sub,map_pow,frob3,←map_sub]
  have hh := mk_mul_of_identity P ((2 + 2*X^3 + X^4 + 2*X^5 + 2*X^10 + X^11)-X) (X^2 + 2*X^4 + X^5 + 2*X^10 + X^11) 1 (1 + 2*X^2 + X^3 + X^4 + X^6 + 2*X^7 + 2*X^9 + X^10) (- 1 - X^2 - X^3 - X^6 - X^9 - 3*X^11 - 2*X^12 - 2*X^17 - 3*X^18 - X^19) (by unfold P; ring)
  simpa only [map_one] using hh
lemma frob4_aux : (mk (2 + 2*X^3 + X^4 + 2*X^5 + 2*X^10 + X^11))^3=mk (2*X + 2*X^2 + X^3 + X^5 + X^6 + X^7 + 2*X^9 + X^10 + 2*X^11) := by
  apply mk_pow_of_identity P _ _ (1 + 2*X + 2*X^5 + 2*X^8 + 2*X^9 + X^10 + 2*X^12 + 2*X^13 + X^15 + 2*X^16 + 2*X^17 + 2*X^18 + X^19 + X^20 + X^21) (2 - 2*X - X^2 + 7*X^3 + 4*X^4 + 6*X^5 + 7*X^6 + 7*X^7 + 16*X^8 + 7*X^9 + 17*X^10 + 12*X^11 + 5*X^12 + 22*X^13 + 18*X^14 + 21*X^15 + 12*X^16 + 7*X^17 + 18*X^18 + 14*X^19 + 15*X^20 + 7*X^21 + 5*X^23 + 8*X^24 + 11*X^25 + 6*X^26 - X^27 - 3*X^28 - 3*X^29 + X^30 + 3*X^31 + X^32); unfold P; ring
lemma frob4 : (mk (X:R))^(3^4)=mk (2*X + 2*X^2 + X^3 + X^5 + X^6 + X^7 + 2*X^9 + X^10 + 2*X^11) := by rw [pow_succ,pow_mul,frob3,frob4_aux]
lemma cop4 : IsCoprime P (X^(3^4)-X) := by
  apply coprime_of_mk_inverse P _ (X + 2*X^4 + 2*X^6 + X^7 + 2*X^9 + 2*X^10 + X^11)
  rw [map_mul,map_sub,map_pow,frob4,←map_sub]
  have hh := mk_mul_of_identity P ((2*X + 2*X^2 + X^3 + X^5 + X^6 + X^7 + 2*X^9 + X^10 + 2*X^11)-X) (X + 2*X^4 + 2*X^6 + X^7 + 2*X^9 + 2*X^10 + X^11) 1 (1 + X^3 + 2*X^4 + X^7 + X^9 + 2*X^10) (- 1 - X^4 + X^6 + X^7 + X^8 + X^10 + 2*X^11 + X^12 + 3*X^13 + X^14 + X^15 + 2*X^16 + 2*X^17 + X^19 + 2*X^20) (by unfold P; ring)
  simpa only [map_one] using hh
lemma frob5_aux : (mk (2*X + 2*X^2 + X^3 + X^5 + X^6 + X^7 + 2*X^9 + X^10 + 2*X^11))^3=mk (2 + 2*X^2 + X^3 + X^5 + 2*X^6 + 2*X^7 + X^8 + 2*X^10 + X^11) := by
  apply mk_pow_of_identity P _ _ (2 + X^2 + 2*X^3 + X^4 + 2*X^5 + X^6 + 2*X^7 + 2*X^8 + X^9 + 2*X^10 + X^12 + 2*X^14 + X^15 + X^16 + X^17 + X^18 + 2*X^19 + 2*X^20 + 2*X^21) (- 2 - 2*X^2 + X^3 + 7*X^4 + 9*X^5 + 9*X^6 + 7*X^7 + 10*X^8 + 18*X^9 + 16*X^10 + 19*X^11 + 27*X^12 + 41*X^13 + 39*X^14 + 35*X^15 + 29*X^16 + 37*X^17 + 36*X^18 + 37*X^19 + 32*X^20 + 40*X^21 + 38*X^22 + 36*X^23 + 23*X^24 + 20*X^25 + 14*X^26 + 17*X^27 + 9*X^28 + 11*X^29 + 6*X^30 + 8*X^31 + 2*X^32 + 2*X^33); unfold P; ring
lemma frob5 : (mk (X:R))^(3^5)=mk (2 + 2*X^2 + X^3 + X^5 + 2*X^6 + 2*X^7 + X^8 + 2*X^10 + X^11) := by rw [pow_succ,pow_mul,frob4,frob5_aux]
lemma frob6_aux : (mk (2 + 2*X^2 + X^3 + X^5 + 2*X^6 + 2*X^7 + X^8 + 2*X^10 + X^11))^3=mk (2*X + X^2 + 2*X^3 + 2*X^4 + 2*X^5 + 2*X^6 + 2*X^7 + X^8) := by
  apply mk_pow_of_identity P _ _ (1 + 2*X + 2*X^2 + X^3 + X^4 + X^5 + 2*X^7 + X^8 + X^9 + 2*X^10 + X^11 + 2*X^13 + X^15 + 2*X^16 + 2*X^17 + 2*X^18 + X^19 + X^20 + X^21) (2 - 2*X + 6*X^2 + 2*X^3 + 6*X^4 + 10*X^5 + 11*X^6 + 17*X^7 + 24*X^8 + 25*X^9 + 34*X^10 + 30*X^11 + 44*X^12 + 46*X^13 + 47*X^14 + 52*X^15 + 52*X^16 + 52*X^17 + 52*X^18 + 51*X^19 + 51*X^20 + 36*X^21 + 35*X^22 + 40*X^23 + 29*X^24 + 18*X^25 + 15*X^26 + 15*X^27 + 11*X^28 + 3*X^29 + 2*X^30 + 3*X^31 + X^32); unfold P; ring
lemma frob6 : (mk (X:R))^(3^6)=mk (2*X + X^2 + 2*X^3 + 2*X^4 + 2*X^5 + 2*X^6 + 2*X^7 + X^8) := by rw [pow_succ,pow_mul,frob5,frob6_aux]
lemma cop6 : IsCoprime P (X^(3^6)-X) := by
  apply coprime_of_mk_inverse P _ (2 + 2*X + X^2 + 2*X^4 + X^6 + 2*X^7 + X^8 + 2*X^9 + X^10 + X^11)
  rw [map_mul,map_sub,map_pow,frob6,←map_sub]
  have hh := mk_mul_of_identity P ((2*X + X^2 + 2*X^3 + 2*X^4 + 2*X^5 + 2*X^6 + 2*X^7 + X^8)-X) (2 + 2*X + X^2 + 2*X^4 + X^6 + 2*X^7 + X^8 + 2*X^9 + X^10 + X^11) 1 (1 + X + X^5 + X^6 + X^7) (- 1 + X^2 + 2*X^3 + 3*X^4 + 3*X^5 + 3*X^6 + 4*X^7 + 4*X^8 + 3*X^9 + 4*X^10 + 4*X^11 + 4*X^12 + 4*X^13 + 4*X^14 + 3*X^15 + 2*X^16 + X^17) (by unfold P; ring)
  simpa only [map_one] using hh
lemma frob7_aux : (mk (2*X + X^2 + 2*X^3 + 2*X^4 + 2*X^5 + 2*X^6 + 2*X^7 + X^8))^3=mk (2*X^2 + 2*X^4 + X^5 + X^7 + X^8 + X^9 + 2*X^10 + X^11) := by
  apply mk_pow_of_identity P _ _ (2*X^2 + X^3 + X^4 + 2*X^5 + 2*X^7 + 2*X^8 + 2*X^9 + X^10 + X^11 + X^12) (- 2*X^2 + 2*X^3 + 2*X^4 + 8*X^5 + 16*X^6 + 23*X^7 + 36*X^8 + 50*X^9 + 62*X^10 + 75*X^11 + 85*X^12 + 88*X^13 + 89*X^14 + 84*X^15 + 72*X^16 + 59*X^17 + 45*X^18 + 31*X^19 + 19*X^20 + 11*X^21 + 5*X^22 + X^23); unfold P; ring
lemma frob7 : (mk (X:R))^(3^7)=mk (2*X^2 + 2*X^4 + X^5 + X^7 + X^8 + X^9 + 2*X^10 + X^11) := by rw [pow_succ,pow_mul,frob6,frob7_aux]
lemma frob8_aux : (mk (2*X^2 + 2*X^4 + X^5 + X^7 + X^8 + X^9 + 2*X^10 + X^11))^3=mk (X^2 + 2*X^3 + X^4 + X^6 + 2*X^9 + X^10) := by
  apply mk_pow_of_identity P _ _ (X^2 + 2*X^3 + 2*X^4 + 2*X^5 + X^6 + X^9 + 2*X^10 + X^11 + X^14 + 2*X^15 + 2*X^16 + 2*X^17 + 2*X^18 + X^19 + X^20 + X^21) (- X^2 - 2*X^3 - 2*X^4 - 2*X^5 + X^6 - X^7 + 7*X^8 + 2*X^9 + 5*X^10 + 9*X^11 + 6*X^12 + 13*X^13 + 18*X^14 + 16*X^15 + 26*X^16 + 25*X^17 + 21*X^18 + 27*X^19 + 25*X^20 + 25*X^21 + 30*X^22 + 26*X^23 + 22*X^24 + 18*X^25 + 11*X^26 + 9*X^27 + 9*X^28 + 7*X^29 + 6*X^30 + 4*X^31 + X^32); unfold P; ring
lemma frob8 : (mk (X:R))^(3^8)=mk (X^2 + 2*X^3 + X^4 + X^6 + 2*X^9 + X^10) := by rw [pow_succ,pow_mul,frob7,frob8_aux]
lemma frob9_aux : (mk (X^2 + 2*X^3 + X^4 + X^6 + 2*X^9 + X^10))^3=mk (2*X^2 + 2*X^4 + 2*X^7 + 2*X^9 + X^10 + 2*X^11) := by
  apply mk_pow_of_identity P _ _ (2*X^2 + X^4 + X^7 + 2*X^9 + 2*X^10 + X^12 + 2*X^13 + 2*X^14 + 2*X^15 + X^16 + X^17 + X^18) (- 2*X^2 - 2*X^4 + 5*X^8 + 4*X^9 + 3*X^10 + 4*X^11 + 4*X^12 + 3*X^13 + 8*X^14 + 14*X^15 + 13*X^16 + 7*X^17 + 7*X^18 + 6*X^19 + 3*X^20 + 10*X^21 + 11*X^22 + 3*X^23 + 2*X^24 + X^25 - 2*X^26 + X^27 + 3*X^28 + X^29); unfold P; ring
lemma frob9 : (mk (X:R))^(3^9)=mk (2*X^2 + 2*X^4 + 2*X^7 + 2*X^9 + X^10 + 2*X^11) := by rw [pow_succ,pow_mul,frob8,frob9_aux]
lemma frob10_aux : (mk (2*X^2 + 2*X^4 + 2*X^7 + 2*X^9 + X^10 + 2*X^11))^3=mk (X + X^3 + 2*X^5 + X^6 + 2*X^7 + X^8) := by
  apply mk_pow_of_identity P _ _ (X + 2*X^3 + X^5 + 2*X^9 + 2*X^10 + X^12 + 2*X^14 + X^15 + X^16 + X^17 + X^18 + 2*X^19 + 2*X^20 + 2*X^21) (- X - 2*X^3 - 2*X^5 + 2*X^6 - X^7 + 7*X^8 - 2*X^9 + 6*X^10 + 6*X^11 + 23*X^13 + 30*X^15 + 14*X^16 + 21*X^17 + 25*X^18 + 13*X^19 + 36*X^20 + 14*X^21 + 39*X^22 + 21*X^23 + 28*X^24 + 21*X^25 + 13*X^26 + 18*X^27 + 9*X^28 + 15*X^29 + 6*X^30 + 8*X^31 + 2*X^32 + 2*X^33); unfold P; ring
lemma frob10 : (mk (X:R))^(3^10)=mk (X + X^3 + 2*X^5 + X^6 + 2*X^7 + X^8) := by rw [pow_succ,pow_mul,frob9,frob10_aux]
lemma frob11_aux : (mk (X + X^3 + 2*X^5 + X^6 + 2*X^7 + X^8))^3=mk (2*X^2 + 2*X^3 + X^4 + 2*X^6 + 2*X^7 + 2*X^8 + X^9 + 2*X^11) := by
  apply mk_pow_of_identity P _ _ (2*X^2 + X^3 + X^5 + 2*X^6 + 2*X^7 + 2*X^8 + 2*X^9 + X^10 + X^11 + X^12) (- 2*X^2 - X^3 - X^4 - 2*X^6 - 2*X^8 + 4*X^9 + 6*X^11 + 5*X^12 + 12*X^13 + 9*X^14 + 15*X^15 + 13*X^16 + 13*X^17 + 13*X^18 + 12*X^19 + 10*X^20 + 7*X^21 + 4*X^22 + X^23); unfold P; ring
lemma frob11 : (mk (X:R))^(3^11)=mk (2*X^2 + 2*X^3 + X^4 + 2*X^6 + 2*X^7 + 2*X^8 + X^9 + 2*X^11) := by rw [pow_succ,pow_mul,frob10,frob11_aux]
lemma frob12_aux : (mk (2*X^2 + 2*X^3 + X^4 + 2*X^6 + 2*X^7 + 2*X^8 + X^9 + 2*X^11))^3=mk (X) := by
  apply mk_pow_of_identity P _ _ (X + X^3 + X^5 + 2*X^6 + X^7 + X^9 + 2*X^10 + 2*X^11 + 2*X^12 + 2*X^13 + X^14 + 2*X^19 + 2*X^20 + 2*X^21) (- X - X^3 - X^5 + X^6 + 7*X^7 + 11*X^8 + 9*X^9 + 12*X^10 + 23*X^11 + 37*X^12 + 41*X^13 + 38*X^14 + 47*X^15 + 64*X^16 + 70*X^17 + 59*X^18 + 58*X^19 + 62*X^20 + 63*X^21 + 53*X^22 + 41*X^23 + 38*X^24 + 36*X^25 + 29*X^26 + 15*X^27 + 14*X^28 + 8*X^29 + 6*X^30 + 2*X^31 - 2*X^32 + 2*X^33); unfold P; ring
lemma frob12 : (mk (X:R))^(3^12)=mk (X) := by rw [pow_succ,pow_mul,frob11,frob12_aux]
theorem P_irreducible : Irreducible P := by
  apply irred_of_coprime_divisors P (by rw [P_degree]; decide)
  · rw [P_degree,←AdjoinRoot.mk_eq_zero,map_sub,map_pow,frob12,sub_self]
  · intro e he he2 hd
    rw [P_degree] at he2 hd
    interval_cases e
    · exact cop1
    · exact cop2
    · exact cop3
    · exact cop4
    · norm_num at hd
    · exact cop6
    · norm_num at hd
    · norm_num at hd
    · norm_num at hd
    · norm_num at hd
    · norm_num at hd
#print axioms P_irreducible
end Case12Q3K13
