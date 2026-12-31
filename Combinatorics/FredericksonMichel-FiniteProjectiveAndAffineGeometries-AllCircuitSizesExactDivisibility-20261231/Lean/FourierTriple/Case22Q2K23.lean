import RabinCore
import CertMod
open Polynomial CircuitCertificate
noncomputable section
namespace Case22Q2K23
local instance : Fact (Nat.Prime 2) := ⟨by decide⟩
local notation "R" => (ZMod 2)[X]
def P : R := (1 + X + X^22)
lemma P_degree : P.natDegree=22 := by unfold P; compute_degree!
local notation "A" => AdjoinRoot P
local notation "mk" => AdjoinRoot.mk P
lemma frob1_aux : (mk (X))^2=mk (X^2) := by
  apply mk_pow_of_identity P _ _ 0 0; unfold P; ring
lemma frob1 : (mk (X:R))^(2^1)=mk (X^2) := by exact frob1_aux
lemma cop1 : IsCoprime P (X^(2^1)-X) := by
  apply coprime_of_mk_inverse P _ (1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14 + X^15 + X^16 + X^17 + X^18 + X^19 + X^20)
  rw [map_mul,map_sub,map_pow,frob1,←map_sub]
  have hh := mk_mul_of_identity P ((X^2)-X) (1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14 + X^15 + X^16 + X^17 + X^18 + X^19 + X^20) 1 (1) (- 1 - X) (by unfold P; ring)
  simpa only [map_one] using hh
lemma frob2_aux : (mk (X^2))^2=mk (X^4) := by
  apply mk_pow_of_identity P _ _ 0 0; unfold P; ring
lemma frob2 : (mk (X:R))^(2^2)=mk (X^4) := by rw [pow_succ,pow_mul,frob1,frob2_aux]
lemma cop2 : IsCoprime P (X^(2^2)-X) := by
  apply coprime_of_mk_inverse P _ (1 + X^3 + X^6 + X^9 + X^12 + X^15 + X^18)
  rw [map_mul,map_sub,map_pow,frob2,←map_sub]
  have hh := mk_mul_of_identity P ((X^4)-X) (1 + X^3 + X^6 + X^9 + X^12 + X^15 + X^18) 1 (1) (- 1 - X) (by unfold P; ring)
  simpa only [map_one] using hh
lemma frob3_aux : (mk (X^4))^2=mk (X^8) := by
  apply mk_pow_of_identity P _ _ 0 0; unfold P; ring
lemma frob3 : (mk (X:R))^(2^3)=mk (X^8) := by rw [pow_succ,pow_mul,frob2,frob3_aux]
lemma frob4_aux : (mk (X^8))^2=mk (X^16) := by
  apply mk_pow_of_identity P _ _ 0 0; unfold P; ring
lemma frob4 : (mk (X:R))^(2^4)=mk (X^16) := by rw [pow_succ,pow_mul,frob3,frob4_aux]
lemma frob5_aux : (mk (X^16))^2=mk (X^10 + X^11) := by
  apply mk_pow_of_identity P _ _ (X^10) (- X^10 - X^11); unfold P; ring
lemma frob5 : (mk (X:R))^(2^5)=mk (X^10 + X^11) := by rw [pow_succ,pow_mul,frob4,frob5_aux]
lemma frob6_aux : (mk (X^10 + X^11))^2=mk (1 + X + X^20) := by
  apply mk_pow_of_identity P _ _ (1) (- 1 - X + X^21); unfold P; ring
lemma frob6 : (mk (X:R))^(2^6)=mk (1 + X + X^20) := by rw [pow_succ,pow_mul,frob5,frob6_aux]
lemma frob7_aux : (mk (1 + X + X^20))^2=mk (1 + X^2 + X^18 + X^19) := by
  apply mk_pow_of_identity P _ _ (X^18) (X - X^18 - X^19 + X^20 + X^21); unfold P; ring
lemma frob7 : (mk (X:R))^(2^7)=mk (1 + X^2 + X^18 + X^19) := by rw [pow_succ,pow_mul,frob6,frob7_aux]
lemma frob8_aux : (mk (1 + X^2 + X^18 + X^19))^2=mk (1 + X^4 + X^14 + X^15 + X^16 + X^17) := by
  apply mk_pow_of_identity P _ _ (X^14 + X^16) (X^2 - X^14 - X^15 - X^16 - X^17 + X^18 + X^19 + X^20 + X^21 + X^37); unfold P; ring
lemma frob8 : (mk (X:R))^(2^8)=mk (1 + X^4 + X^14 + X^15 + X^16 + X^17) := by rw [pow_succ,pow_mul,frob7,frob8_aux]
lemma frob9_aux : (mk (1 + X^4 + X^14 + X^15 + X^16 + X^17))^2=mk (1 + X^6 + X^7 + X^9 + X^10 + X^11 + X^12 + X^13) := by
  apply mk_pow_of_identity P _ _ (X^6 + X^8 + X^10 + X^12) (X^4 - X^6 - X^7 - X^9 - X^10 - X^11 - X^12 - X^13 + X^14 + X^15 + X^16 + X^17 + X^18 + X^19 + X^20 + X^21 + X^29 + X^30 + 2*X^31 + X^32 + X^33); unfold P; ring
lemma frob9 : (mk (X:R))^(2^9)=mk (1 + X^6 + X^7 + X^9 + X^10 + X^11 + X^12 + X^13) := by rw [pow_succ,pow_mul,frob8,frob9_aux]
lemma frob10_aux : (mk (1 + X^6 + X^7 + X^9 + X^10 + X^11 + X^12 + X^13))^2=mk (X + X^2 + X^3 + X^4 + X^5 + X^12 + X^14 + X^18 + X^20) := by
  apply mk_pow_of_identity P _ _ (1 + X^2 + X^4) (- X - X^2 - X^3 - X^4 - X^5 + X^6 + X^7 + X^9 + X^10 + X^11 + X^12 + 2*X^13 + X^15 + 2*X^16 + 2*X^17 + 2*X^18 + 3*X^19 + 2*X^20 + 2*X^21 + 2*X^22 + 2*X^23 + X^24 + X^25); unfold P; ring
lemma frob10 : (mk (X:R))^(2^10)=mk (X + X^2 + X^3 + X^4 + X^5 + X^12 + X^14 + X^18 + X^20) := by rw [pow_succ,pow_mul,frob9,frob10_aux]
lemma frob11_aux : (mk (X + X^2 + X^3 + X^4 + X^5 + X^12 + X^14 + X^18 + X^20))^2=mk (X^3 + X^4 + X^7 + X^8 + X^10 + X^14 + X^15 + X^18 + X^19) := by
  apply mk_pow_of_identity P _ _ (X^2 + X^6 + X^14 + X^18) (X^4 + 2*X^5 + 2*X^6 + X^7 + X^8 + X^9 + X^13 + X^15 + 2*X^16 + 2*X^17 + X^19 + X^20 + 2*X^21 + 2*X^22 + 2*X^23 + X^24 + X^25 + X^26 + X^30 + 2*X^32 + X^34 + X^38); unfold P; ring
lemma frob11 : (mk (X:R))^(2^11)=mk (X^3 + X^4 + X^7 + X^8 + X^10 + X^14 + X^15 + X^18 + X^19) := by rw [pow_succ,pow_mul,frob10,frob11_aux]
lemma cop11 : IsCoprime P (X^(2^11)-X) := by
  apply coprime_of_mk_inverse P _ (1 + X^2 + X^4 + X^6 + X^7 + X^8 + X^9 + X^10 + X^13 + X^16 + X^17 + X^20)
  rw [map_mul,map_sub,map_pow,frob11,←map_sub]
  have hh := mk_mul_of_identity P ((X^3 + X^4 + X^7 + X^8 + X^10 + X^14 + X^15 + X^18 + X^19)-X) (1 + X^2 + X^4 + X^6 + X^7 + X^8 + X^9 + X^10 + X^13 + X^16 + X^17 + X^20) 1 (1 + X^4 + X^5 + X^7 + X^9 + X^13 + X^14 + X^16 + X^17) (- 1 - X - X^5 + X^10 + X^11 + 2*X^12 + X^13 + X^14 + X^15 + 2*X^16 + X^17 + X^18 + 2*X^19 + 3*X^20 + 2*X^21 + X^22 + 3*X^23 + 3*X^24 + 2*X^25 + X^26 + 2*X^27 + 2*X^28 + X^30 + X^31 + X^32 + X^34 + X^35) (by unfold P; ring)
  simpa only [map_one] using hh
lemma frob12_aux : (mk (X^3 + X^4 + X^7 + X^8 + X^10 + X^14 + X^15 + X^18 + X^19))^2=mk (X^7 + X^9 + X^15 + X^17 + X^20) := by
  apply mk_pow_of_identity P _ _ (X^6 + X^8 + X^14 + X^16) (- X^9 + X^10 + 2*X^11 + X^12 + X^13 + X^14 + X^17 + 3*X^18 + X^19 + 2*X^21 + 4*X^22 + 2*X^23 + X^24 + 2*X^25 + 2*X^26 + X^27 + X^28 + 2*X^29 + X^32 + 2*X^33 + X^34 + X^37); unfold P; ring
lemma frob12 : (mk (X:R))^(2^12)=mk (X^7 + X^9 + X^15 + X^17 + X^20) := by rw [pow_succ,pow_mul,frob11,frob12_aux]
lemma frob13_aux : (mk (X^7 + X^9 + X^15 + X^17 + X^20))^2=mk (X^8 + X^9 + X^12 + X^13 + X^14 + X^19) := by
  apply mk_pow_of_identity P _ _ (X^8 + X^12 + X^18) (- X^8 - X^9 - X^12 - X^13 + X^16 - X^19 + X^22 + 2*X^24 + X^26 + X^27 + X^29 + X^32 + X^35 + X^37); unfold P; ring
lemma frob13 : (mk (X:R))^(2^13)=mk (X^8 + X^9 + X^12 + X^13 + X^14 + X^19) := by rw [pow_succ,pow_mul,frob12,frob13_aux]
lemma frob14_aux : (mk (X^8 + X^9 + X^12 + X^13 + X^14 + X^19))^2=mk (X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^17 + X^18) := by
  apply mk_pow_of_identity P _ _ (X^2 + X^4 + X^6 + X^16) (- X^2 - X^3 - X^4 - X^5 - X^6 - X^7 + X^20 + 2*X^21 + 2*X^22 + X^23 + X^25 + X^26 + 2*X^27 + X^28 + X^31 + X^32 + X^33); unfold P; ring
lemma frob14 : (mk (X:R))^(2^14)=mk (X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^17 + X^18) := by rw [pow_succ,pow_mul,frob13,frob14_aux]
lemma frob15_aux : (mk (X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^17 + X^18))^2=mk (X^4 + X^6 + X^8 + X^10 + X^13 + X^15) := by
  apply mk_pow_of_identity P _ _ (X^12 + X^14) (X^5 + X^6 + 2*X^7 + 2*X^8 + 3*X^9 + 2*X^10 + 2*X^11 + X^12 - X^15 + X^19 + 2*X^20 + 2*X^21 + 2*X^22 + 2*X^23 + 2*X^24 + X^25 + X^35); unfold P; ring
lemma frob15 : (mk (X:R))^(2^15)=mk (X^4 + X^6 + X^8 + X^10 + X^13 + X^15) := by rw [pow_succ,pow_mul,frob14,frob15_aux]
lemma frob16_aux : (mk (X^4 + X^6 + X^8 + X^10 + X^13 + X^15))^2=mk (X^4 + X^5 + X^9 + X^12 + X^16 + X^20) := by
  apply mk_pow_of_identity P _ _ (X^4 + X^8) (- X^4 - X^5 - X^9 + X^10 + X^12 + 2*X^14 + X^16 + X^17 + X^18 + 2*X^19 + 2*X^21 + 2*X^23 + X^25 + X^28); unfold P; ring
lemma frob16 : (mk (X:R))^(2^16)=mk (X^4 + X^5 + X^9 + X^12 + X^16 + X^20) := by rw [pow_succ,pow_mul,frob15,frob16_aux]
lemma frob17_aux : (mk (X^4 + X^5 + X^9 + X^12 + X^16 + X^20))^2=mk (X^2 + X^3 + X^8 + X^11 + X^19) := by
  apply mk_pow_of_identity P _ _ (X^2 + X^10 + X^18) (- X^2 - X^3 + X^9 - X^11 + X^13 + X^14 + X^16 + X^17 - X^19 + X^20 + 2*X^21 + X^24 + 2*X^25 + X^28 + X^29 + X^32 + X^36); unfold P; ring
lemma frob17 : (mk (X:R))^(2^17)=mk (X^2 + X^3 + X^8 + X^11 + X^19) := by rw [pow_succ,pow_mul,frob16,frob17_aux]
lemma frob18_aux : (mk (X^2 + X^3 + X^8 + X^11 + X^19))^2=mk (1 + X + X^4 + X^6 + X^17) := by
  apply mk_pow_of_identity P _ _ (1 + X^16) (- 1 - X + X^5 + X^10 + X^11 + X^13 + X^14 - X^17 + X^19 + X^21 + X^22 + X^27 + X^30); unfold P; ring
lemma frob18 : (mk (X:R))^(2^18)=mk (1 + X + X^4 + X^6 + X^17) := by rw [pow_succ,pow_mul,frob17,frob18_aux]
lemma frob19_aux : (mk (1 + X + X^4 + X^6 + X^17))^2=mk (1 + X^2 + X^8 + X^13) := by
  apply mk_pow_of_identity P _ _ (X^12) (X + X^4 + X^5 + X^6 + X^7 + X^10 - X^13 + X^17 + X^18 + X^21 + X^23); unfold P; ring
lemma frob19 : (mk (X:R))^(2^19)=mk (1 + X^2 + X^8 + X^13) := by rw [pow_succ,pow_mul,frob18,frob19_aux]
lemma frob20_aux : (mk (1 + X^2 + X^8 + X^13))^2=mk (1 + X^5 + X^16) := by
  apply mk_pow_of_identity P _ _ (X^4) (X^2 - X^5 + X^8 + X^10 + X^13 + X^15 + X^21); unfold P; ring
lemma frob20 : (mk (X:R))^(2^20)=mk (1 + X^5 + X^16) := by rw [pow_succ,pow_mul,frob19,frob20_aux]
lemma frob21_aux : (mk (1 + X^5 + X^16))^2=mk (1 + X^11) := by
  apply mk_pow_of_identity P _ _ (X^10) (X^5 - X^11 + X^16 + X^21); unfold P; ring
lemma frob21 : (mk (X:R))^(2^21)=mk (1 + X^11) := by rw [pow_succ,pow_mul,frob20,frob21_aux]
lemma frob22_aux : (mk (1 + X^11))^2=mk (X) := by
  apply mk_pow_of_identity P _ _ (1) (- X + X^11); unfold P; ring
lemma frob22 : (mk (X:R))^(2^22)=mk (X) := by rw [pow_succ,pow_mul,frob21,frob22_aux]
theorem P_irreducible : Irreducible P := by
  apply irred_of_coprime_divisors P (by rw [P_degree]; decide)
  · rw [P_degree,←AdjoinRoot.mk_eq_zero,map_sub,map_pow,frob22,sub_self]
  · intro e he he2 hd
    rw [P_degree] at he2 hd
    interval_cases e
    · exact cop1
    · exact cop2
    · norm_num at hd
    · norm_num at hd
    · norm_num at hd
    · norm_num at hd
    · norm_num at hd
    · norm_num at hd
    · norm_num at hd
    · norm_num at hd
    · exact cop11
    · norm_num at hd
    · norm_num at hd
    · norm_num at hd
    · norm_num at hd
    · norm_num at hd
    · norm_num at hd
    · norm_num at hd
    · norm_num at hd
    · norm_num at hd
    · norm_num at hd
#print axioms P_irreducible
end Case22Q2K23
