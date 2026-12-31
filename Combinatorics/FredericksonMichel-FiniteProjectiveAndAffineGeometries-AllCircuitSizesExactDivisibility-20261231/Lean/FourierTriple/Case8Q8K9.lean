import RabinCore
import CertMod
open Polynomial CircuitCertificate
noncomputable section
namespace Case8Q8K9
local instance : Fact (Nat.Prime 2) := ⟨by decide⟩
local notation "R" => (ZMod 2)[X]
def P : R := (1 + X^3 + X^4 + X^5 + X^7 + X^9 + X^10 + X^12 + X^13 + X^14 + X^15 + X^18 + X^19 + X^20 + X^22 + X^23 + X^24)
lemma P_degree : P.natDegree=24 := by unfold P; compute_degree!
local notation "A" => AdjoinRoot P
local notation "mk" => AdjoinRoot.mk P
lemma frob1_aux : (mk (X))^2=mk (X^2) := by
  apply mk_pow_of_identity P _ _ 0 0; unfold P; ring
lemma frob1 : (mk (X:R))^(2^1)=mk (X^2) := by exact frob1_aux
lemma cop1 : IsCoprime P (X^(2^1)-X) := by
  apply coprime_of_mk_inverse P _ (X^2 + X^4 + X^5 + X^8 + X^11 + X^13 + X^17 + X^19 + X^20 + X^22)
  rw [map_mul,map_sub,map_pow,frob1,←map_sub]
  have hh := mk_mul_of_identity P ((X^2)-X) (X^2 + X^4 + X^5 + X^8 + X^11 + X^13 + X^17 + X^19 + X^20 + X^22) 1 (1) (- 1 - X^3 - X^5 - X^9 - X^12 - X^14 - X^18 - X^20 - X^23) (by unfold P; ring)
  simpa only [map_one] using hh
lemma frob2_aux : (mk (X^2))^2=mk (X^4) := by
  apply mk_pow_of_identity P _ _ 0 0; unfold P; ring
lemma frob2 : (mk (X:R))^(2^2)=mk (X^4) := by rw [pow_succ,pow_mul,frob1,frob2_aux]
lemma cop2 : IsCoprime P (X^(2^2)-X) := by
  apply coprime_of_mk_inverse P _ (X^2 + X^3 + X^4 + X^5 + X^7 + X^9 + X^10 + X^11 + X^17 + X^18 + X^19 + X^20)
  rw [map_mul,map_sub,map_pow,frob2,←map_sub]
  have hh := mk_mul_of_identity P ((X^4)-X) (X^2 + X^3 + X^4 + X^5 + X^7 + X^9 + X^10 + X^11 + X^17 + X^18 + X^19 + X^20) 1 (1) (- 1 - X^3 - X^4 - X^5 - X^10 - X^12 - X^18 - X^19 - X^20) (by unfold P; ring)
  simpa only [map_one] using hh
lemma frob3_aux : (mk (X^4))^2=mk (X^8) := by
  apply mk_pow_of_identity P _ _ 0 0; unfold P; ring
lemma frob3 : (mk (X:R))^(2^3)=mk (X^8) := by rw [pow_succ,pow_mul,frob2,frob3_aux]
lemma cop3 : IsCoprime P (X^(2^3)-X) := by
  apply coprime_of_mk_inverse P _ (1 + X + X^3 + X^4 + X^5 + X^9 + X^12 + X^17 + X^18 + X^20)
  rw [map_mul,map_sub,map_pow,frob3,←map_sub]
  have hh := mk_mul_of_identity P ((X^8)-X) (1 + X + X^3 + X^4 + X^5 + X^9 + X^12 + X^17 + X^18 + X^20) 1 (1 + X + X^2 + X^3 + X^4) (- 1 - X - X^2 - X^3 - 2*X^4 - 2*X^5 - 2*X^6 - 2*X^7 - X^8 - X^9 - 2*X^10 - X^11 - X^12 - 2*X^13 - 2*X^14 - 2*X^15 - 2*X^16 - X^17 - 2*X^18 - 2*X^19 - X^20 - 2*X^21 - 2*X^22 - 2*X^23 - 2*X^24 - X^25 - X^26 - X^27) (by unfold P; ring)
  simpa only [map_one] using hh
lemma frob4_aux : (mk (X^8))^2=mk (X^16) := by
  apply mk_pow_of_identity P _ _ 0 0; unfold P; ring
lemma frob4 : (mk (X:R))^(2^4)=mk (X^16) := by rw [pow_succ,pow_mul,frob3,frob4_aux]
lemma cop4 : IsCoprime P (X^(2^4)-X) := by
  apply coprime_of_mk_inverse P _ (X^4 + X^5 + X^6 + X^9 + X^10 + X^11 + X^13 + X^15 + X^17 + X^19 + X^20)
  rw [map_mul,map_sub,map_pow,frob4,←map_sub]
  have hh := mk_mul_of_identity P ((X^16)-X) (X^4 + X^5 + X^6 + X^9 + X^10 + X^11 + X^13 + X^15 + X^17 + X^19 + X^20) 1 (1 + X^3 + X^4 + X^10 + X^12) (- 1 - X^3 - X^4 - X^5 - X^6 - 2*X^7 - X^8 - X^9 - 2*X^10 - X^11 - 2*X^12 - 2*X^13 - 2*X^14 - 2*X^15 - 2*X^16 - 2*X^17 - 2*X^18 - 2*X^19 - X^20 - X^21 - 2*X^22 - 2*X^23 - 2*X^24 - X^25 - X^26 - X^27 - X^28 - X^30 - X^32 - X^34) (by unfold P; ring)
  simpa only [map_one] using hh
lemma frob5_aux : (mk (X^16))^2=mk (X^2 + X^3 + X^7 + X^8 + X^10 + X^11 + X^12 + X^14 + X^16 + X^17 + X^18 + X^23) := by
  apply mk_pow_of_identity P _ _ (X^2 + X^3 + X^5 + X^7 + X^8) (- X^2 - X^3 - X^5 - X^6 - 2*X^7 - 2*X^8 - X^9 - 2*X^10 - 2*X^11 - 3*X^12 - X^13 - 2*X^14 - 2*X^15 - 2*X^16 - 3*X^17 - 2*X^18 - X^19 - 2*X^20 - 2*X^21 - 2*X^22 - 2*X^23 - X^24 - 2*X^25 - 2*X^26 - 2*X^27 - X^28 - X^29 - X^30 - X^31); unfold P; ring
lemma frob5 : (mk (X:R))^(2^5)=mk (X^2 + X^3 + X^7 + X^8 + X^10 + X^11 + X^12 + X^14 + X^16 + X^17 + X^18 + X^23) := by rw [pow_succ,pow_mul,frob4,frob5_aux]
lemma frob6_aux : (mk (X^2 + X^3 + X^7 + X^8 + X^10 + X^11 + X^12 + X^14 + X^16 + X^17 + X^18 + X^23))^2=mk (X^2 + X^3 + X^5 + X^7 + X^8 + X^9 + X^11 + X^12 + X^13 + X^15 + X^22 + X^23) := by
  apply mk_pow_of_identity P _ _ (X^2 + X^3 + X^4 + X^6 + X^8 + X^11 + X^13 + X^16 + X^17 + X^19 + X^21 + X^22) (- X^2 - X^3 - X^6 - 2*X^7 - 2*X^8 - X^9 + X^10 - 2*X^11 - X^12 - X^13 + X^14 - X^15 - 2*X^16 - X^17 + 2*X^19 - X^21 - 2*X^22 - 2*X^23 - 2*X^26 - X^27 - X^29 - 2*X^31 - X^32 - X^35 - 2*X^36 - X^37 - X^38 - X^39 - X^40 - X^41 - X^42 - X^43 - X^44 - X^45); unfold P; ring
lemma frob6 : (mk (X:R))^(2^6)=mk (X^2 + X^3 + X^5 + X^7 + X^8 + X^9 + X^11 + X^12 + X^13 + X^15 + X^22 + X^23) := by rw [pow_succ,pow_mul,frob5,frob6_aux]
lemma cop6 : IsCoprime P (X^(2^6)-X) := by
  apply coprime_of_mk_inverse P _ (X^2 + X^3 + X^4 + X^6 + X^7 + X^8 + X^10 + X^11 + X^12 + X^14 + X^16 + X^18 + X^22)
  rw [map_mul,map_sub,map_pow,frob6,←map_sub]
  have hh := mk_mul_of_identity P ((X^2 + X^3 + X^5 + X^7 + X^8 + X^9 + X^11 + X^12 + X^13 + X^15 + X^22 + X^23)-X) (X^2 + X^3 + X^4 + X^6 + X^7 + X^8 + X^10 + X^11 + X^12 + X^14 + X^16 + X^18 + X^22) 1 (1 + X^4 + X^7 + X^9 + X^16 + X^18 + X^19 + X^21) (- 1 - X^3 - X^4 + X^6 - X^7 + X^10 + X^11 + X^13 + X^14 + 3*X^15 + X^16 + 2*X^17 + X^18 + X^19 + X^20 + X^21 - X^22 + 2*X^25 + X^27 - 2*X^28 + X^29 - X^31 - X^32 - X^36 - X^38 - X^39 - X^40 - X^41 - X^42 - X^43) (by unfold P; ring)
  simpa only [map_one] using hh
lemma frob7_aux : (mk (X^2 + X^3 + X^5 + X^7 + X^8 + X^9 + X^11 + X^12 + X^13 + X^15 + X^22 + X^23))^2=mk (X^2 + X^3 + X^5 + X^8 + X^9 + X^12 + X^13 + X^15 + X^18 + X^19 + X^20) := by
  apply mk_pow_of_identity P _ _ (X^2 + X^3 + X^4 + X^6 + X^7 + X^8 + X^11 + X^12 + X^13 + X^14 + X^15 + X^16 + X^20 + X^21 + X^22) (- X^2 - X^3 - X^6 - X^7 - X^8 - X^9 + X^10 - X^11 - X^12 - X^13 + X^14 - X^15 - X^16 - X^17 - X^18 - 2*X^19 - X^20 - 3*X^21 - 2*X^22 - 2*X^23 - X^24 - 3*X^25 - 4*X^26 - 3*X^27 - 2*X^28 - 3*X^29 - 2*X^30 - 2*X^31 - 2*X^32 - 2*X^33 - 2*X^34 - 2*X^35 - 2*X^36 - X^37 - X^38 - 2*X^39 - 2*X^40 - X^41 - X^42 - X^43 - X^44); unfold P; ring
lemma frob7 : (mk (X:R))^(2^7)=mk (X^2 + X^3 + X^5 + X^8 + X^9 + X^12 + X^13 + X^15 + X^18 + X^19 + X^20) := by rw [pow_succ,pow_mul,frob6,frob7_aux]
lemma frob8_aux : (mk (X^2 + X^3 + X^5 + X^8 + X^9 + X^12 + X^13 + X^15 + X^18 + X^19 + X^20))^2=mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^9 + X^10 + X^11 + X^13 + X^15 + X^16 + X^17 + X^18 + X^20 + X^23) := by
  apply mk_pow_of_identity P _ _ (1 + X + X^2 + X^6 + X^8 + X^10 + X^11 + X^12 + X^14 + X^15 + X^16) (- 1 - X - X^2 - X^3 - X^4 - X^5 - X^6 - 2*X^9 - X^10 - X^11 - X^12 - 2*X^13 - X^14 - 3*X^15 - 2*X^16 - X^18 - 4*X^19 - 2*X^20 - X^23 - 2*X^24 - 2*X^25 - 2*X^26 + X^27 - 2*X^29 - 2*X^30 - 2*X^34 - X^35 - X^36); unfold P; ring
lemma frob8 : (mk (X:R))^(2^8)=mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^9 + X^10 + X^11 + X^13 + X^15 + X^16 + X^17 + X^18 + X^20 + X^23) := by rw [pow_succ,pow_mul,frob7,frob8_aux]
lemma cop8 : IsCoprime P (X^(2^8)-X) := by
  apply coprime_of_mk_inverse P _ (1 + X + X^4 + X^5 + X^6 + X^7 + X^12 + X^13 + X^15 + X^17 + X^18 + X^20)
  rw [map_mul,map_sub,map_pow,frob8,←map_sub]
  have hh := mk_mul_of_identity P ((1 + X + X^2 + X^3 + X^4 + X^5 + X^9 + X^10 + X^11 + X^13 + X^15 + X^16 + X^17 + X^18 + X^20 + X^23)-X) (1 + X + X^4 + X^5 + X^6 + X^7 + X^12 + X^13 + X^15 + X^17 + X^18 + X^20) 1 (X + X^2 + X^5 + X^6 + X^8 + X^14 + X^17 + X^18 + X^19) (X^3 + X^4 + X^7 + X^9 + X^10 + X^15 + 2*X^16 + 2*X^17 + X^18 + X^20 + 2*X^22 + X^23 - X^26 + X^30 - X^32 + X^33 + 2*X^35 - X^37 - X^39 - X^41 - X^42) (by unfold P; ring)
  simpa only [map_one] using hh
lemma frob9_aux : (mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^9 + X^10 + X^11 + X^13 + X^15 + X^16 + X^17 + X^18 + X^20 + X^23))^2=mk (1 + X^2 + X^3 + X^5 + X^6 + X^7 + X^8 + X^9 + X^13 + X^17 + X^18 + X^19) := by
  apply mk_pow_of_identity P _ _ (X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^10 + X^15 + X^17 + X^19 + X^21 + X^22) (X + X^2 + X^3 + 2*X^4 + 2*X^5 + X^6 - X^8 + X^11 + X^12 + X^13 + 2*X^14 + X^15 + 2*X^16 + 2*X^18 + X^19 + 3*X^20 + 2*X^21 + X^23 - X^29 - X^30 + 2*X^33 + X^36 - X^37 + X^38 - X^39 - X^41 - X^42 - X^44 - X^45); unfold P; ring
lemma frob9 : (mk (X:R))^(2^9)=mk (1 + X^2 + X^3 + X^5 + X^6 + X^7 + X^8 + X^9 + X^13 + X^17 + X^18 + X^19) := by rw [pow_succ,pow_mul,frob8,frob9_aux]
lemma frob10_aux : (mk (1 + X^2 + X^3 + X^5 + X^6 + X^7 + X^8 + X^9 + X^13 + X^17 + X^18 + X^19))^2=mk (1 + X^2 + X^3 + X^4 + X^5 + X^9 + X^11 + X^14 + X^16 + X^17 + X^18 + X^19 + X^20 + X^21 + X^22) := by
  apply mk_pow_of_identity P _ _ (X^2 + X^3 + X^6 + X^8 + X^9 + X^10 + X^12 + X^13 + X^14) (X^5 + X^7 + 2*X^8 + X^9 + X^10 + X^11 - X^16 - 2*X^17 - X^18 - X^21 - X^22 - X^23 - X^27 - 2*X^28 - 2*X^29 - X^30 - X^31 - 2*X^32 - 2*X^33 - X^34); unfold P; ring
lemma frob10 : (mk (X:R))^(2^10)=mk (1 + X^2 + X^3 + X^4 + X^5 + X^9 + X^11 + X^14 + X^16 + X^17 + X^18 + X^19 + X^20 + X^21 + X^22) := by rw [pow_succ,pow_mul,frob9,frob10_aux]
lemma frob11_aux : (mk (1 + X^2 + X^3 + X^4 + X^5 + X^9 + X^11 + X^14 + X^16 + X^17 + X^18 + X^19 + X^20 + X^21 + X^22))^2=mk (1 + X + X^5 + X^6 + X^9 + X^18 + X^20 + X^23) := by
  apply mk_pow_of_identity P _ _ (X + X^6 + X^10 + X^13 + X^15 + X^16 + X^18 + X^19 + X^20) (- X + X^2 + X^3 + X^4 + X^5 + 2*X^7 + X^8 + X^9 - X^10 + X^11 + X^12 + 2*X^14 - X^15 + X^16 + X^17 + X^18 + X^19 + X^20 + 3*X^21 + 3*X^22 + X^23 + X^24 + X^25 + X^26 + X^27 - X^28 - X^29 + X^31 + X^35 + 2*X^36 + X^37 + X^38 + X^39 + X^40 + X^41); unfold P; ring
lemma frob11 : (mk (X:R))^(2^11)=mk (1 + X + X^5 + X^6 + X^9 + X^18 + X^20 + X^23) := by rw [pow_succ,pow_mul,frob10,frob11_aux]
lemma frob12_aux : (mk (1 + X + X^5 + X^6 + X^9 + X^18 + X^20 + X^23))^2=mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^9 + X^13 + X^14 + X^15 + X^17 + X^19 + X^22) := by
  apply mk_pow_of_identity P _ _ (X + X^3 + X^7 + X^9 + X^15 + X^17 + X^19 + X^21 + X^22) (- X^3 - X^4 + X^6 - X^8 - X^12 - 2*X^13 - X^14 - X^15 - 2*X^16 - 2*X^17 - 2*X^19 - X^20 - 2*X^21 - 4*X^22 - X^24 - 2*X^25 - 2*X^26 - 2*X^27 - X^28 - X^29 - 2*X^30 - 3*X^31 - X^32 - 2*X^33 - 2*X^34 - 2*X^35 - X^36 - 2*X^37 - 2*X^39 - X^40 - X^41 - X^42 - X^44 - X^45); unfold P; ring
lemma frob12 : (mk (X:R))^(2^12)=mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^9 + X^13 + X^14 + X^15 + X^17 + X^19 + X^22) := by rw [pow_succ,pow_mul,frob11,frob12_aux]
lemma cop12 : IsCoprime P (X^(2^12)-X) := by
  apply coprime_of_mk_inverse P _ (1 + X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^11 + X^13 + X^14 + X^15 + X^16 + X^22 + X^23)
  rw [map_mul,map_sub,map_pow,frob12,←map_sub]
  have hh := mk_mul_of_identity P ((1 + X + X^2 + X^3 + X^4 + X^5 + X^9 + X^13 + X^14 + X^15 + X^17 + X^19 + X^22)-X) (1 + X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^11 + X^13 + X^14 + X^15 + X^16 + X^22 + X^23) 1 (X^3 + X^4 + X^5 + X^8 + X^13 + X^14 + X^15 + X^16 + X^17 + X^19 + X^21) (X^2 + X^4 + X^5 + X^6 + X^7 + 2*X^9 + X^10 + 2*X^11 + X^13 + X^14 + X^15 + X^16 + X^19 - X^23 - X^26 - X^27 - X^28 - X^29 - X^31 - X^32 - X^33 - 2*X^34 - X^35 - X^36 - X^37 - X^38 - 2*X^39 - X^40 - X^41 - X^43) (by unfold P; ring)
  simpa only [map_one] using hh
lemma frob13_aux : (mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^9 + X^13 + X^14 + X^15 + X^17 + X^19 + X^22))^2=mk (X^3 + X^4 + X^6 + X^12 + X^16 + X^17 + X^23) := by
  apply mk_pow_of_identity P _ _ (1 + X^2 + X^4 + X^6 + X^7 + X^13 + X^15 + X^17 + X^19 + X^20) (X + X^2 + X^3 + X^4 + 2*X^5 + X^6 + X^8 - X^11 - X^12 + X^14 + X^15 + X^17 + 2*X^18 + X^19 - X^20 - X^24 - 2*X^25 - X^26 - X^27 - 2*X^29 - X^30 - X^33 - X^35 + X^36 - X^37 - X^38 - X^39 - X^40 - X^42 - X^43); unfold P; ring
lemma frob13 : (mk (X:R))^(2^13)=mk (X^3 + X^4 + X^6 + X^12 + X^16 + X^17 + X^23) := by rw [pow_succ,pow_mul,frob12,frob13_aux]
lemma frob14_aux : (mk (X^3 + X^4 + X^6 + X^12 + X^16 + X^17 + X^23))^2=mk (1 + X + X^6 + X^7 + X^11 + X^12 + X^15 + X^16 + X^18 + X^19 + X^20 + X^21) := by
  apply mk_pow_of_identity P _ _ (1 + X + X^3 + X^7 + X^8 + X^9 + X^12 + X^13 + X^16 + X^17 + X^19 + X^21 + X^22) (- 1 - X - X^3 - X^4 - X^5 - X^6 - X^7 - X^8 - X^10 - 2*X^11 - 3*X^12 - 3*X^13 - 2*X^14 - 2*X^15 - 3*X^16 - 3*X^17 - 2*X^18 - 3*X^19 - 2*X^20 - 4*X^21 - 4*X^22 - 3*X^23 - 3*X^24 - 4*X^25 - 4*X^26 - 3*X^27 - 2*X^28 - X^29 - 3*X^30 - 5*X^31 - 3*X^32 - X^33 - 2*X^34 - 2*X^35 - 3*X^36 - 2*X^37 - X^38 - X^39 - X^40 - 2*X^41 - X^42 - X^43 - X^44 - X^45); unfold P; ring
lemma frob14 : (mk (X:R))^(2^14)=mk (1 + X + X^6 + X^7 + X^11 + X^12 + X^15 + X^16 + X^18 + X^19 + X^20 + X^21) := by rw [pow_succ,pow_mul,frob13,frob14_aux]
lemma frob15_aux : (mk (1 + X + X^6 + X^7 + X^11 + X^12 + X^15 + X^16 + X^18 + X^19 + X^20 + X^21))^2=mk (1 + X^6 + X^9 + X^10 + X^15 + X^18 + X^20 + X^21 + X^22 + X^23) := by
  apply mk_pow_of_identity P _ _ (X^2 + X^5 + X^7 + X^8 + X^9 + X^10 + X^11 + X^13 + X^14 + X^16 + X^17 + X^18) (X - X^5 + X^7 - 2*X^9 - 2*X^10 - X^11 - 3*X^14 - 2*X^15 - X^16 - 2*X^17 - X^18 - 3*X^20 - 2*X^21 - X^22 - 3*X^23 - 2*X^24 - 2*X^25 - X^26 - 2*X^28 - 3*X^29 - X^30 - X^31 - X^32 - X^33 + X^39); unfold P; ring
lemma frob15 : (mk (X:R))^(2^15)=mk (1 + X^6 + X^9 + X^10 + X^15 + X^18 + X^20 + X^21 + X^22 + X^23) := by rw [pow_succ,pow_mul,frob14,frob15_aux]
lemma frob16_aux : (mk (1 + X^6 + X^9 + X^10 + X^15 + X^18 + X^20 + X^21 + X^22 + X^23))^2=mk (X^2 + X^4 + X^8 + X^11 + X^15 + X^21 + X^22) := by
  apply mk_pow_of_identity P _ _ (1 + X^2 + X^3 + X^7 + X^10 + X^11 + X^12 + X^13 + X^14 + X^15 + X^17 + X^18 + X^20 + X^21 + X^22) (- X^2 - X^3 - X^4 - X^5 - 2*X^7 - X^8 - X^10 - 2*X^11 - 2*X^12 - 2*X^13 - 3*X^14 - 2*X^15 - 2*X^16 - 4*X^17 - 2*X^18 - 2*X^19 - 3*X^20 - 3*X^21 - 5*X^22 - 3*X^23 - 3*X^24 - 5*X^25 - 4*X^26 - 3*X^27 - X^28 - 2*X^29 - 2*X^30 - 2*X^31 - 2*X^32 - 2*X^33 - 4*X^34 - 3*X^35 - 2*X^36 - 2*X^37 - X^39 - X^40 + X^43); unfold P; ring
lemma frob16 : (mk (X:R))^(2^16)=mk (X^2 + X^4 + X^8 + X^11 + X^15 + X^21 + X^22) := by rw [pow_succ,pow_mul,frob15,frob16_aux]
lemma frob17_aux : (mk (X^2 + X^4 + X^8 + X^11 + X^15 + X^21 + X^22))^2=mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^9 + X^10 + X^11 + X^13 + X^14 + X^16 + X^17 + X^19 + X^20 + X^21 + X^22) := by
  apply mk_pow_of_identity P _ _ (1 + X + X^2 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14 + X^18 + X^19 + X^20) (- 1 - X - X^2 - X^3 - X^4 - 2*X^5 - X^7 - 2*X^9 - X^10 - 2*X^11 - X^12 - 2*X^13 - 4*X^14 - 2*X^15 - 3*X^16 - 2*X^17 - 3*X^18 - 2*X^19 - 4*X^20 - 4*X^21 - 4*X^22 - 3*X^23 - 4*X^24 - 3*X^25 - X^26 - 3*X^27 - 3*X^28 - 2*X^29 - X^30 - 3*X^31 - 3*X^32 - 3*X^33 - 3*X^34 - 2*X^35 - X^36 - X^37 - 2*X^38 - X^39 - X^40 - X^41 - X^42); unfold P; ring
lemma frob17 : (mk (X:R))^(2^17)=mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^9 + X^10 + X^11 + X^13 + X^14 + X^16 + X^17 + X^19 + X^20 + X^21 + X^22) := by rw [pow_succ,pow_mul,frob16,frob17_aux]
lemma frob18_aux : (mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^9 + X^10 + X^11 + X^13 + X^14 + X^16 + X^17 + X^19 + X^20 + X^21 + X^22))^2=mk (X^2 + X^5 + X^7 + X^10 + X^12 + X^13 + X^14 + X^16 + X^17 + X^20 + X^21 + X^22) := by
  apply mk_pow_of_identity P _ _ (1 + X^3 + X^7 + X^9 + X^10 + X^11 + X^12 + X^13 + X^15 + X^16 + X^18 + X^19 + X^20) (X + X^2 + X^3 + 2*X^4 + 2*X^5 + 2*X^6 + X^8 + X^9 + 2*X^11 + X^13 + 2*X^14 + X^15 + X^17 + X^18 + X^19 + X^20 + 2*X^21 + X^22 + X^23 + 2*X^24 + X^26 - X^28 - X^29 + X^30 - X^34 + X^36 + X^41); unfold P; ring
lemma frob18 : (mk (X:R))^(2^18)=mk (X^2 + X^5 + X^7 + X^10 + X^12 + X^13 + X^14 + X^16 + X^17 + X^20 + X^21 + X^22) := by rw [pow_succ,pow_mul,frob17,frob18_aux]
lemma frob19_aux : (mk (X^2 + X^5 + X^7 + X^10 + X^12 + X^13 + X^14 + X^16 + X^17 + X^20 + X^21 + X^22))^2=mk (X^2 + X^3 + X^9 + X^10 + X^14 + X^15 + X^17 + X^18 + X^19 + X^20) := by
  apply mk_pow_of_identity P _ _ (X^2 + X^3 + X^4 + X^5 + X^7 + X^8 + X^10 + X^12 + X^14 + X^15 + X^16 + X^18 + X^19 + X^20) (- X^2 - X^3 - X^5 - X^6 - X^7 - 2*X^8 - X^9 - 2*X^10 - 2*X^11 - X^12 - 2*X^13 - 2*X^14 - 2*X^15 - 2*X^16 - 3*X^17 - 2*X^18 - 2*X^19 - 3*X^20 - 2*X^21 - 2*X^22 - 2*X^23 - X^24 - 3*X^25 - X^26 - X^27 - 2*X^28 - X^29 - X^30 - X^31 - X^32 - X^38 - X^39 - X^40); unfold P; ring
lemma frob19 : (mk (X:R))^(2^19)=mk (X^2 + X^3 + X^9 + X^10 + X^14 + X^15 + X^17 + X^18 + X^19 + X^20) := by rw [pow_succ,pow_mul,frob18,frob19_aux]
lemma frob20_aux : (mk (X^2 + X^3 + X^9 + X^10 + X^14 + X^15 + X^17 + X^18 + X^19 + X^20))^2=mk (1 + X^6 + X^7 + X^8 + X^10 + X^12 + X^13 + X^16 + X^19 + X^20 + X^21 + X^22) := by
  apply mk_pow_of_identity P _ _ (1 + X^3 + X^5 + X^6 + X^7 + X^8 + X^9 + X^11 + X^12 + X^14 + X^15 + X^16) (- 1 - X^3 - X^6 - 2*X^7 - 2*X^8 - 2*X^9 - 3*X^10 - X^11 - 2*X^12 - 2*X^13 - 3*X^14 - 4*X^15 - 3*X^16 - X^17 - 3*X^18 - 3*X^19 - 2*X^20 - 3*X^21 - 2*X^22 - 2*X^23 - 2*X^24 - 3*X^25 - 3*X^26 - 2*X^27 - X^28 - X^29 - 2*X^30 - 2*X^31 + X^37); unfold P; ring
lemma frob20 : (mk (X:R))^(2^20)=mk (1 + X^6 + X^7 + X^8 + X^10 + X^12 + X^13 + X^16 + X^19 + X^20 + X^21 + X^22) := by rw [pow_succ,pow_mul,frob19,frob20_aux]
lemma frob21_aux : (mk (1 + X^6 + X^7 + X^8 + X^10 + X^12 + X^13 + X^16 + X^19 + X^20 + X^21 + X^22))^2=mk (X^3 + X^4 + X^7 + X^8 + X^11 + X^15 + X^16 + X^17) := by
  apply mk_pow_of_identity P _ _ (1 + X^5 + X^11 + X^12 + X^13 + X^15 + X^16 + X^18 + X^19 + X^20) (- X^3 - X^4 - X^5 + X^6 - X^9 - X^11 + X^13 - 2*X^15 - X^17 - X^18 - 2*X^23 - 2*X^24 - 2*X^25 + X^26 + X^28 + X^29 - X^30 - X^31 + X^32 - X^33 - X^34 - X^35 - X^36 - X^37 - X^38 - X^39 + X^41); unfold P; ring
lemma frob21 : (mk (X:R))^(2^21)=mk (X^3 + X^4 + X^7 + X^8 + X^11 + X^15 + X^16 + X^17) := by rw [pow_succ,pow_mul,frob20,frob21_aux]
lemma frob22_aux : (mk (X^3 + X^4 + X^7 + X^8 + X^11 + X^15 + X^16 + X^17))^2=mk (X^2 + X^4 + X^6 + X^9 + X^10 + X^13 + X^15 + X^16 + X^17 + X^18 + X^19 + X^20 + X^23) := by
  apply mk_pow_of_identity P _ _ (X^2 + X^4 + X^5 + X^6 + X^8 + X^9 + X^10) (- X^2 - X^4 - X^5 - X^6 - X^8 - 3*X^9 - X^10 - X^12 - 3*X^13 - X^14 - X^15 - 2*X^16 - 3*X^17 - X^18 - X^20 - X^21 - X^22 - X^23 - X^24 - X^25 - X^26 - X^27 - 2*X^28 - 2*X^29 - X^30); unfold P; ring
lemma frob22 : (mk (X:R))^(2^22)=mk (X^2 + X^4 + X^6 + X^9 + X^10 + X^13 + X^15 + X^16 + X^17 + X^18 + X^19 + X^20 + X^23) := by rw [pow_succ,pow_mul,frob21,frob22_aux]
lemma frob23_aux : (mk (X^2 + X^4 + X^6 + X^9 + X^10 + X^13 + X^15 + X^16 + X^17 + X^18 + X^19 + X^20 + X^23))^2=mk (X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^9 + X^12 + X^13 + X^16 + X^17 + X^19 + X^20 + X^21 + X^23) := by
  apply mk_pow_of_identity P _ _ (X^2 + X^3 + X^6 + X^7 + X^9 + X^10 + X^11 + X^13 + X^14 + X^15 + X^17 + X^19 + X^21 + X^22) (- X^2 - X^3 - X^5 - X^6 - 2*X^7 + X^8 - 2*X^9 - X^10 - X^11 - X^12 - 2*X^13 - 2*X^14 - X^15 - 3*X^16 - 2*X^17 - 2*X^18 - 2*X^20 - 2*X^21 - X^22 - X^23 - 2*X^24 - X^25 - 2*X^26 - X^27 - X^28 - X^29 - X^30 - 2*X^31 - X^34 + X^36 - X^37 + X^38 - X^41 - X^44 - X^45); unfold P; ring
lemma frob23 : (mk (X:R))^(2^23)=mk (X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^9 + X^12 + X^13 + X^16 + X^17 + X^19 + X^20 + X^21 + X^23) := by rw [pow_succ,pow_mul,frob22,frob23_aux]
lemma frob24_aux : (mk (X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^9 + X^12 + X^13 + X^16 + X^17 + X^19 + X^20 + X^21 + X^23))^2=mk (X) := by
  apply mk_pow_of_identity P _ _ (X + X^5 + X^8 + X^9 + X^10 + X^14 + X^18 + X^19 + X^21 + X^22) (- X + X^6 + 2*X^7 + X^8 + 2*X^9 + X^10 + 2*X^11 + X^12 + X^15 + 2*X^16 + X^18 + X^19 + X^20 + X^21 + 2*X^22 + X^23 + X^24 + 3*X^25 + 3*X^26 + X^29 + X^30 - 2*X^31 - X^34 + X^35 + X^36 + X^39 + X^40 - X^41 - X^45); unfold P; ring
lemma frob24 : (mk (X:R))^(2^24)=mk (X) := by rw [pow_succ,pow_mul,frob23,frob24_aux]
theorem P_irreducible : Irreducible P := by
  apply irred_of_coprime_divisors P (by rw [P_degree]; decide)
  · rw [P_degree,←AdjoinRoot.mk_eq_zero,map_sub,map_pow,frob24,sub_self]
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
    · exact cop8
    · norm_num at hd
    · norm_num at hd
    · norm_num at hd
    · exact cop12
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
    · norm_num at hd
#print axioms P_irreducible
end Case8Q8K9
