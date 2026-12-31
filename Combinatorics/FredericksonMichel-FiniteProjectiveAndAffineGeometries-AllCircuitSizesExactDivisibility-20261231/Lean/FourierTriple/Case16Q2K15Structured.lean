import Case16Q2K15
import PrimeWitness
open Polynomial CircuitCertificate ProjectiveTiling
open scoped BigOperators
noncomputable section
namespace Case16Q2K15
local instance : Fact (Nat.Prime 2) := ⟨by decide⟩
local notation "R" => (ZMod 2)[X]
local notation "E" => AdjoinRoot P
local notation "mk" => AdjoinRoot.mk P
lemma P_monic : P.Monic := by unfold P; monicity!
lemma sq0_1 : (mk (1 + X))^2=mk (1 + X^2) := by
  apply mk_pow_of_identity P _ _ 0 (X); unfold P; ring
lemma pow0_1 : (mk (1 + X))^2=mk (1 + X^2) := by change (mk (1 + X))^(1*2)=mk (1 + X^2); rw [pow_mul,pow_one,sq0_1]
lemma sq0_2 : (mk (1 + X^2))^2=mk (1 + X^4) := by
  apply mk_pow_of_identity P _ _ 0 (X^2); unfold P; ring
lemma pow0_2 : (mk (1 + X))^4=mk (1 + X^4) := by change (mk (1 + X))^(2*2)=mk (1 + X^4); rw [pow_mul,pow0_1,sq0_2]
lemma sq0_3 : (mk (1 + X^4))^2=mk (1 + X^8) := by
  apply mk_pow_of_identity P _ _ 0 (X^4); unfold P; ring
lemma pow0_3 : (mk (1 + X))^8=mk (1 + X^8) := by change (mk (1 + X))^(4*2)=mk (1 + X^8); rw [pow_mul,pow0_2,sq0_3]
lemma sq0_4 : (mk (1 + X^8))^2=mk (X^4 + X^6 + X^7 + X^10 + X^11 + X^12 + X^14) := by
  apply mk_pow_of_identity P _ _ (1) (- X^4 - X^6 - X^7 + X^8 - X^10 - X^11 - X^12 - X^14); unfold P; ring
lemma mul0_4 : mk (X^4 + X^6 + X^7 + X^10 + X^11 + X^12 + X^14)*mk (1 + X)=mk (X^4 + X^5 + X^6 + X^8 + X^10 + X^13 + X^14 + X^15) := by
  apply mk_mul_of_identity P _ _ _ 0 (X^7 + X^11 + X^12); unfold P; ring
lemma pow0_4_even : (mk (1 + X))^16=mk (X^4 + X^6 + X^7 + X^10 + X^11 + X^12 + X^14) := by change (mk (1 + X))^(8*2)=mk (X^4 + X^6 + X^7 + X^10 + X^11 + X^12 + X^14); rw [pow_mul,pow0_3,sq0_4]
lemma pow0_4 : (mk (1 + X))^17=mk (X^4 + X^5 + X^6 + X^8 + X^10 + X^13 + X^14 + X^15) := by change (mk (1 + X))^(16+1)=mk (X^4 + X^5 + X^6 + X^8 + X^10 + X^13 + X^14 + X^15); rw [pow_succ,pow0_4_even,mul0_4]
lemma sq0_5 : (mk (X^4 + X^5 + X^6 + X^8 + X^10 + X^13 + X^14 + X^15))^2=mk (X + X^2 + X^4 + X^8 + X^9 + X^10 + X^13 + X^14 + X^15) := by
  apply mk_pow_of_identity P _ _ (X + X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^14) (- X - X^2 - X^4 - X^5 - X^6 - X^7 - 2*X^8 - X^9 - X^11 - X^12 - 2*X^13 - X^14 - 2*X^15 - X^16 - X^17 + X^19 + X^23 + X^27 + X^28 + X^29); unfold P; ring
lemma pow0_5 : (mk (1 + X))^34=mk (X + X^2 + X^4 + X^8 + X^9 + X^10 + X^13 + X^14 + X^15) := by change (mk (1 + X))^(17*2)=mk (X + X^2 + X^4 + X^8 + X^9 + X^10 + X^13 + X^14 + X^15); rw [pow_mul,pow0_4,sq0_5]
lemma sq0_6 : (mk (X + X^2 + X^4 + X^8 + X^9 + X^10 + X^13 + X^14 + X^15))^2=mk (1 + X + X^2 + X^4 + X^7 + X^10 + X^11 + X^12 + X^14 + X^15) := by
  apply mk_pow_of_identity P _ _ (1 + X + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^14) (- 1 - X + X^3 - X^4 - 2*X^7 - X^8 - X^11 - X^12 - X^13 - X^14 - X^15 + X^17 - 2*X^20 - X^21 + X^22 + 2*X^23 + X^24 + X^27 + X^28 + X^29); unfold P; ring
lemma pow0_6 : (mk (1 + X))^68=mk (1 + X + X^2 + X^4 + X^7 + X^10 + X^11 + X^12 + X^14 + X^15) := by change (mk (1 + X))^(34*2)=mk (1 + X + X^2 + X^4 + X^7 + X^10 + X^11 + X^12 + X^14 + X^15); rw [pow_mul,pow0_5,sq0_6]
lemma sq0_7 : (mk (1 + X + X^2 + X^4 + X^7 + X^10 + X^11 + X^12 + X^14 + X^15))^2=mk (X^2 + X^3 + X^7 + X^12 + X^14 + X^15) := by
  apply mk_pow_of_identity P _ _ (1 + X^3 + X^6 + X^7 + X^8 + X^9 + X^10 + X^14) (X + X^2 + X^4 + X^5 - X^7 + X^8 - X^10 + 2*X^11 + X^12 + X^15 + X^16 - 2*X^20 + X^22 + X^25 + X^26 + X^27 + X^29); unfold P; ring
lemma pow0_7 : (mk (1 + X))^136=mk (X^2 + X^3 + X^7 + X^12 + X^14 + X^15) := by change (mk (1 + X))^(68*2)=mk (X^2 + X^3 + X^7 + X^12 + X^14 + X^15); rw [pow_mul,pow0_6,sq0_7]
lemma sq0_8 : (mk (X^2 + X^3 + X^7 + X^12 + X^14 + X^15))^2=mk (1 + X + X^2 + X^3 + X^5 + X^6 + X^8 + X^9 + X^10 + X^11 + X^13) := by
  apply mk_pow_of_identity P _ _ (1 + X + X^2 + X^3 + X^7 + X^8 + X^9 + X^10 + X^14) (- 1 - X - X^2 - X^3 - X^6 - 2*X^7 - 2*X^8 - X^9 - X^10 - 2*X^11 - 2*X^12 - 3*X^13 - 2*X^14 - X^15 - X^16 - X^18 - X^19 - 2*X^20 - X^21 - X^23 - X^24 - X^25 + X^27 + X^29); unfold P; ring
lemma mul0_8 : mk (1 + X + X^2 + X^3 + X^5 + X^6 + X^8 + X^9 + X^10 + X^11 + X^13)*mk (1 + X)=mk (1 + X^4 + X^5 + X^7 + X^8 + X^12 + X^13 + X^14) := by
  apply mk_mul_of_identity P _ _ _ 0 (X + X^2 + X^3 + X^6 + X^9 + X^10 + X^11); unfold P; ring
lemma pow0_8_even : (mk (1 + X))^272=mk (1 + X + X^2 + X^3 + X^5 + X^6 + X^8 + X^9 + X^10 + X^11 + X^13) := by change (mk (1 + X))^(136*2)=mk (1 + X + X^2 + X^3 + X^5 + X^6 + X^8 + X^9 + X^10 + X^11 + X^13); rw [pow_mul,pow0_7,sq0_8]
lemma pow0_8 : (mk (1 + X))^273=mk (1 + X^4 + X^5 + X^7 + X^8 + X^12 + X^13 + X^14) := by change (mk (1 + X))^(272+1)=mk (1 + X^4 + X^5 + X^7 + X^8 + X^12 + X^13 + X^14); rw [pow_succ,pow0_8_even,mul0_8]
lemma sq0_9 : (mk (1 + X^4 + X^5 + X^7 + X^8 + X^12 + X^13 + X^14))^2=mk (X^3 + X^5 + X^7 + X^10 + X^13 + X^14 + X^15) := by
  apply mk_pow_of_identity P _ _ (1 + X^3 + X^4 + X^5 + X^6 + X^7 + X^12) (- X^3 - X^6 - X^7 + X^8 - 2*X^10 - X^11 + X^12 - X^14 - X^15 - X^16 + X^20 + X^21 - X^23 + X^25 + X^26 + X^27); unfold P; ring
lemma pow0_9 : (mk (1 + X))^546=mk (X^3 + X^5 + X^7 + X^10 + X^13 + X^14 + X^15) := by change (mk (1 + X))^(273*2)=mk (X^3 + X^5 + X^7 + X^10 + X^13 + X^14 + X^15); rw [pow_mul,pow0_8,sq0_9]
lemma sq0_10 : (mk (X^3 + X^5 + X^7 + X^10 + X^13 + X^14 + X^15))^2=mk (1 + X + X^2 + X^7 + X^9 + X^11 + X^13 + X^14 + X^15) := by
  apply mk_pow_of_identity P _ _ (1 + X + X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^14) (- 1 - X - X^2 - X^4 - X^5 - X^6 - 2*X^7 - X^8 - 2*X^9 - 3*X^11 - 2*X^12 - 2*X^13 - 3*X^14 - 2*X^15 - 2*X^16 - X^18 - X^19 - X^21 + X^27 + X^28 + X^29); unfold P; ring
lemma pow0_10 : (mk (1 + X))^1092=mk (1 + X + X^2 + X^7 + X^9 + X^11 + X^13 + X^14 + X^15) := by change (mk (1 + X))^(546*2)=mk (1 + X + X^2 + X^7 + X^9 + X^11 + X^13 + X^14 + X^15); rw [pow_mul,pow0_9,sq0_10]
lemma sq0_11 : (mk (1 + X + X^2 + X^7 + X^9 + X^11 + X^13 + X^14 + X^15))^2=mk (1 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13) := by
  apply mk_pow_of_identity P _ _ (X^2 + X^4 + X^5 + X^7 + X^8 + X^9 + X^14) (X + X^2 + X^3 - X^5 - X^6 - X^8 - X^12 + X^15 + X^16 - X^18 - 2*X^19 - X^21 + 2*X^22 + X^24 + X^26 + X^27 + X^28 + X^29); unfold P; ring
lemma pow0_11 : (mk (1 + X))^2184=mk (1 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13) := by change (mk (1 + X))^(1092*2)=mk (1 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13); rw [pow_mul,pow0_10,sq0_11]
lemma sq0_12 : (mk (1 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13))^2=mk (1 + X + X^2 + X^3 + X^6 + X^9 + X^10 + X^13 + X^15) := by
  apply mk_pow_of_identity P _ _ (X + X^2 + X^3 + X^5 + X^10) (- X - X^2 - X^3 - X^9 + X^11 + X^12 + X^13 + X^14 + X^15 + 2*X^16 + 2*X^17 + 4*X^18 + 3*X^19 + 3*X^20 + 2*X^21 + 2*X^22 + 2*X^23 + X^24 + X^25); unfold P; ring
lemma mul0_12 : mk (1 + X + X^2 + X^3 + X^6 + X^9 + X^10 + X^13 + X^15)*mk (1 + X)=mk (X^9 + X^10 + X^12 + X^13 + X^15) := by
  apply mk_mul_of_identity P _ _ _ (1) (X + X^2 + X^3 - X^12); unfold P; ring
lemma pow0_12_even : (mk (1 + X))^4368=mk (1 + X + X^2 + X^3 + X^6 + X^9 + X^10 + X^13 + X^15) := by change (mk (1 + X))^(2184*2)=mk (1 + X + X^2 + X^3 + X^6 + X^9 + X^10 + X^13 + X^15); rw [pow_mul,pow0_11,sq0_12]
lemma pow0_12 : (mk (1 + X))^4369=mk (X^9 + X^10 + X^12 + X^13 + X^15) := by change (mk (1 + X))^(4368+1)=mk (X^9 + X^10 + X^12 + X^13 + X^15); rw [pow_succ,pow0_12_even,mul0_12]
lemma sq1_1 : (mk (X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14))^2=mk (X + X^3 + X^4 + X^7 + X^8 + X^10 + X^13) := by
  apply mk_pow_of_identity P _ _ (X + X^3 + X^4 + X^5 + X^7 + X^12) (- X - X^3 - X^4 - X^5 - 2*X^7 - X^8 + X^12 + X^13 + 2*X^14 + 2*X^15 + 3*X^16 + 3*X^17 + 4*X^18 + 3*X^19 + 4*X^20 + 3*X^21 + 3*X^22 + 2*X^23 + 2*X^24 + 2*X^25 + X^26 + X^27); unfold P; ring
lemma pow1_1 : (mk (X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14))^2=mk (X + X^3 + X^4 + X^7 + X^8 + X^10 + X^13) := by change (mk (X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14))^(1*2)=mk (X + X^3 + X^4 + X^7 + X^8 + X^10 + X^13); rw [pow_mul,pow_one,sq1_1]
lemma sq1_2 : (mk (X + X^3 + X^4 + X^7 + X^8 + X^10 + X^13))^2=mk (X^2 + X^4 + X^5 + X^6 + X^8 + X^9 + X^15) := by
  apply mk_pow_of_identity P _ _ (X^4 + X^5 + X^8 + X^10) (X^7 + 2*X^11 + X^13 + X^14 - X^15 + X^17 - X^19 - X^22 + X^23 - X^24); unfold P; ring
lemma pow1_2 : (mk (X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14))^4=mk (X^2 + X^4 + X^5 + X^6 + X^8 + X^9 + X^15) := by change (mk (X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14))^(2*2)=mk (X^2 + X^4 + X^5 + X^6 + X^8 + X^9 + X^15); rw [pow_mul,pow1_1,sq1_2]
lemma sq1_3 : (mk (X^2 + X^4 + X^5 + X^6 + X^8 + X^9 + X^15))^2=mk (X + X^2 + X^5 + X^7 + X^10 + X^12 + X^14 + X^15) := by
  apply mk_pow_of_identity P _ _ (X + X^2 + X^4 + X^6 + X^9 + X^12 + X^14) (- X - X^2 - X^5 + X^10 + X^11 - X^12 - X^15 - 2*X^16 + X^17 - 2*X^18 - X^20 - X^22 - X^25 - X^26 - X^28); unfold P; ring
lemma pow1_3 : (mk (X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14))^8=mk (X + X^2 + X^5 + X^7 + X^10 + X^12 + X^14 + X^15) := by change (mk (X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14))^(4*2)=mk (X + X^2 + X^5 + X^7 + X^10 + X^12 + X^14 + X^15); rw [pow_mul,pow1_2,sq1_3]
lemma sq1_4 : (mk (X + X^2 + X^5 + X^7 + X^10 + X^12 + X^14 + X^15))^2=mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^8 + X^10 + X^12 + X^15) := by
  apply mk_pow_of_identity P _ _ (1 + X + X^3 + X^4 + X^7 + X^8 + X^9 + X^10 + X^14) (- 1 - X - X^4 - X^5 - X^7 - X^8 - 2*X^10 - X^11 - X^13 - 2*X^14 - X^15 + X^17 - 2*X^18 - X^20 - X^21 + X^22 - X^23 + X^27 + X^29); unfold P; ring
lemma mul1_4 : mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^8 + X^10 + X^12 + X^15)*mk (X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14)=mk (X^2 + X^3 + X^4 + X^7 + X^9 + X^10 + X^11) := by
  apply mk_mul_of_identity P _ _ _ (X^2 + X^3 + X^9 + X^10 + X^12 + X^13) (- X^2 - X^3 + X^5 + X^6 + X^7 + 2*X^8 + X^9 + 2*X^10 + 3*X^11 + 3*X^12 + 2*X^13 + 3*X^14 + 3*X^15 + 2*X^16 + 2*X^17 + 2*X^18 + X^19 + X^20 + X^21 + X^22); unfold P; ring
lemma pow1_4_even : (mk (X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14))^16=mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^8 + X^10 + X^12 + X^15) := by change (mk (X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14))^(8*2)=mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^8 + X^10 + X^12 + X^15); rw [pow_mul,pow1_3,sq1_4]
lemma pow1_4 : (mk (X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14))^17=mk (X^2 + X^3 + X^4 + X^7 + X^9 + X^10 + X^11) := by change (mk (X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14))^(16+1)=mk (X^2 + X^3 + X^4 + X^7 + X^9 + X^10 + X^11); rw [pow_succ,pow1_4_even,mul1_4]
lemma sq1_5 : (mk (X^2 + X^3 + X^4 + X^7 + X^9 + X^10 + X^11))^2=mk (1 + X + X^5 + X^6 + X^12 + X^15) := by
  apply mk_pow_of_identity P _ _ (1 + X + X^6) (- 1 - X + X^9 + X^11 + 2*X^13 + 2*X^14 + X^18 + X^19 + X^20 + X^21); unfold P; ring
lemma pow1_5 : (mk (X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14))^34=mk (1 + X + X^5 + X^6 + X^12 + X^15) := by change (mk (X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14))^(17*2)=mk (1 + X + X^5 + X^6 + X^12 + X^15); rw [pow_mul,pow1_4,sq1_5]
lemma sq1_6 : (mk (1 + X + X^5 + X^6 + X^12 + X^15))^2=mk (X + X^2 + X^3 + X^5 + X^6 + X^7 + X^8 + X^11 + X^12 + X^13 + X^14 + X^15) := by
  apply mk_pow_of_identity P _ _ (1 + X + X^3 + X^4 + X^8 + X^9 + X^12 + X^14) (- X^3 - X^4 + X^6 - X^7 - 2*X^8 - X^9 - X^10 - X^11 - X^12 - X^13 - 3*X^14 - 2*X^15 - X^16 - X^18 - 2*X^19 - X^20 - X^22 - X^23 - X^24 - X^25 - X^26 + X^27 - X^28); unfold P; ring
lemma pow1_6 : (mk (X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14))^68=mk (X + X^2 + X^3 + X^5 + X^6 + X^7 + X^8 + X^11 + X^12 + X^13 + X^14 + X^15) := by change (mk (X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14))^(34*2)=mk (X + X^2 + X^3 + X^5 + X^6 + X^7 + X^8 + X^11 + X^12 + X^13 + X^14 + X^15); rw [pow_mul,pow1_5,sq1_6]
lemma sq1_7 : (mk (X + X^2 + X^3 + X^5 + X^6 + X^7 + X^8 + X^11 + X^12 + X^13 + X^14 + X^15))^2=mk (1 + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10) := by
  apply mk_pow_of_identity P _ _ (1 + X^3 + X^4 + X^5 + X^6 + X^7 + X^9 + X^14) (- 1 + 2*X^8 + X^9 + X^12 + 2*X^13 + 2*X^14 + 2*X^15 + 2*X^16 + 2*X^17 + 2*X^18 + 2*X^19 + 2*X^20 + X^21 + 2*X^22 + X^23 + X^24 + X^25 + 2*X^26 + 2*X^27 + X^28 + X^29); unfold P; ring
lemma pow1_7 : (mk (X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14))^136=mk (1 + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10) := by change (mk (X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14))^(68*2)=mk (1 + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10); rw [pow_mul,pow1_6,sq1_7]
lemma sq1_8 : (mk (1 + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10))^2=mk (1 + X^6 + X^11 + X^12 + X^15) := by
  apply mk_pow_of_identity P _ _ (X^4) (X^2 + X^3 + X^4 + 2*X^5 + 2*X^6 + 3*X^7 + 3*X^8 + 4*X^9 + 4*X^10 + 3*X^11 + 4*X^12 + 4*X^13 + 3*X^14 + 2*X^15 + 2*X^16 + 2*X^17 + X^18 + X^19); unfold P; ring
lemma mul1_8 : mk (1 + X^6 + X^11 + X^12 + X^15)*mk (X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14)=mk (1 + X^2 + X^4 + X^7 + X^8 + X^9 + X^12 + X^14) := by
  apply mk_mul_of_identity P _ _ _ (1 + X^2 + X^4 + X^5 + X^6 + X^7 + X^10 + X^12 + X^13) (- 1 - X^2 - X^4 - X^6 - X^7 - X^8 - X^9 - X^10 - X^11 - 2*X^12 - X^13 - 2*X^14 - 2*X^16 - X^17 - X^18 + X^25); unfold P; ring
lemma pow1_8_even : (mk (X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14))^272=mk (1 + X^6 + X^11 + X^12 + X^15) := by change (mk (X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14))^(136*2)=mk (1 + X^6 + X^11 + X^12 + X^15); rw [pow_mul,pow1_7,sq1_8]
lemma pow1_8 : (mk (X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14))^273=mk (1 + X^2 + X^4 + X^7 + X^8 + X^9 + X^12 + X^14) := by change (mk (X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14))^(272+1)=mk (1 + X^2 + X^4 + X^7 + X^8 + X^9 + X^12 + X^14); rw [pow_succ,pow1_8_even,mul1_8]
lemma sq1_9 : (mk (1 + X^2 + X^4 + X^7 + X^8 + X^9 + X^12 + X^14))^2=mk (X^3 + X^4 + X^7 + X^8 + X^9 + X^10 + X^11 + X^13 + X^14 + X^15) := by
  apply mk_pow_of_identity P _ _ (1 + X^3 + X^4 + X^6 + X^7 + X^8 + X^10 + X^12) (X^2 - X^3 - X^7 + X^9 - 2*X^10 - X^13 - X^14 - X^15 + X^16 - X^17 - X^18 - X^19 - X^20 + X^21 - X^22 - X^24); unfold P; ring
lemma pow1_9 : (mk (X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14))^546=mk (X^3 + X^4 + X^7 + X^8 + X^9 + X^10 + X^11 + X^13 + X^14 + X^15) := by change (mk (X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14))^(273*2)=mk (X^3 + X^4 + X^7 + X^8 + X^9 + X^10 + X^11 + X^13 + X^14 + X^15); rw [pow_mul,pow1_8,sq1_9]
lemma sq1_10 : (mk (X^3 + X^4 + X^7 + X^8 + X^9 + X^10 + X^11 + X^13 + X^14 + X^15))^2=mk (1 + X^4 + X^5 + X^10 + X^11 + X^12 + X^14 + X^15) := by
  apply mk_pow_of_identity P _ _ (1 + X^5 + X^7 + X^8 + X^9 + X^14) (- 1 - X^4 - X^5 - X^9 + X^13 + X^16 + 3*X^17 + 3*X^18 + X^19 + X^20 + X^21 + 3*X^22 + 2*X^23 + 2*X^24 + X^25 + X^26 + X^27 + X^28 + X^29); unfold P; ring
lemma pow1_10 : (mk (X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14))^1092=mk (1 + X^4 + X^5 + X^10 + X^11 + X^12 + X^14 + X^15) := by change (mk (X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14))^(546*2)=mk (1 + X^4 + X^5 + X^10 + X^11 + X^12 + X^14 + X^15); rw [pow_mul,pow1_9,sq1_10]
lemma sq1_11 : (mk (1 + X^4 + X^5 + X^10 + X^11 + X^12 + X^14 + X^15))^2=mk (X^3 + X^4 + X^7 + X^10 + X^12 + X^15) := by
  apply mk_pow_of_identity P _ _ (1 + X^3 + X^6 + X^7 + X^8 + X^9 + X^10 + X^14) (- X^3 + X^5 - X^6 - 2*X^7 - X^10 - X^12 - 2*X^13 - X^14 + X^15 - X^17 - X^18 - X^20 - X^21 + X^25 + X^26 + X^27 + X^29); unfold P; ring
lemma pow1_11 : (mk (X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14))^2184=mk (X^3 + X^4 + X^7 + X^10 + X^12 + X^15) := by change (mk (X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14))^(1092*2)=mk (X^3 + X^4 + X^7 + X^10 + X^12 + X^15); rw [pow_mul,pow1_10,sq1_11]
lemma sq1_12 : (mk (X^3 + X^4 + X^7 + X^10 + X^12 + X^15))^2=mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^9 + X^12) := by
  apply mk_pow_of_identity P _ _ (1 + X + X^2 + X^3 + X^8 + X^9 + X^12 + X^14) (- 1 - X - X^2 - X^3 - X^4 - X^5 - X^6 - X^7 - X^8 - 2*X^9 - 3*X^12 - X^13 - X^14 - X^15 - X^16 - X^18 - X^20 - X^21 + X^22 - X^23 - X^24 - X^26 + X^27 - X^28); unfold P; ring
lemma mul1_12 : mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^9 + X^12)*mk (X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14)=mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^9 + X^13 + X^14) := by
  apply mk_mul_of_identity P _ _ _ (1 + X + X^2 + X^3 + X^4 + X^6 + X^7 + X^9 + X^10) (- 1 - X - X^2 - X^3 - X^4 + X^8 + X^9 + X^10 + 2*X^11 + 2*X^12 + X^13 + X^14 + 2*X^15 + X^16 + X^17 + X^18 + X^19); unfold P; ring
lemma pow1_12_even : (mk (X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14))^4368=mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^9 + X^12) := by change (mk (X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14))^(2184*2)=mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^9 + X^12); rw [pow_mul,pow1_11,sq1_12]
lemma pow1_12 : (mk (X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14))^4369=mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^9 + X^13 + X^14) := by change (mk (X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14))^(4368+1)=mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^9 + X^13 + X^14); rw [pow_succ,pow1_12_even,mul1_12]
lemma rstep1 : mk (1)*mk (X^9 + X^10 + X^12 + X^13 + X^15)=mk (X^9 + X^10 + X^12 + X^13 + X^15) := by
  apply mk_mul_of_identity P _ _ _ 0 0; unfold P; ring
lemma rpow1 : (mk (X^9 + X^10 + X^12 + X^13 + X^15))^1=mk (X^9 + X^10 + X^12 + X^13 + X^15) := by simp
lemma rstep2 : mk (X^9 + X^10 + X^12 + X^13 + X^15)*mk (X^9 + X^10 + X^12 + X^13 + X^15)=mk (1 + X + X^2 + X^3 + X^4 + X^7 + X^10 + X^11 + X^12 + X^14) := by
  apply mk_mul_of_identity P _ _ _ (1 + X + X^2 + X^3 + X^5 + X^9 + X^10 + X^12 + X^14) (- 1 - X - X^2 - X^3 - X^4 - X^5 - X^6 - 2*X^7 - X^8 - 2*X^9 - 2*X^10 - 2*X^11 - 3*X^12 - 2*X^13 - 3*X^14 - 2*X^15 - 3*X^16 - 2*X^17 - X^18 - X^19 - X^20 - X^21 + X^22 + X^25 - X^26 + X^27); unfold P; ring
lemma rpow2 : (mk (X^9 + X^10 + X^12 + X^13 + X^15))^2=mk (1 + X + X^2 + X^3 + X^4 + X^7 + X^10 + X^11 + X^12 + X^14) := by change (mk (X^9 + X^10 + X^12 + X^13 + X^15))^(1+1)=_; rw [pow_succ,rpow1,rstep2]
lemma rstep3 : mk (1 + X + X^2 + X^3 + X^4 + X^7 + X^10 + X^11 + X^12 + X^14)*mk (X^9 + X^10 + X^12 + X^13 + X^15)=mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^9 + X^13 + X^14) := by
  apply mk_mul_of_identity P _ _ _ (1 + X + X^2 + X^3 + X^7 + X^11 + X^13) (- 1 - X - X^2 - X^3 - X^4 - X^5 - X^6 - 2*X^7 - X^8 - X^9 - X^11 - X^13 - X^14 + X^16 - X^17 - X^18 + X^20 + X^22 + X^24 + X^26); unfold P; ring
lemma rpow3 : (mk (X^9 + X^10 + X^12 + X^13 + X^15))^3=mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^9 + X^13 + X^14) := by change (mk (X^9 + X^10 + X^12 + X^13 + X^15))^(2+1)=_; rw [pow_succ,rpow2,rstep3]
lemma rstep4 : mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^9 + X^13 + X^14)*mk (X^9 + X^10 + X^12 + X^13 + X^15)=mk (X + X^2 + X^3 + X^4 + X^5 + X^9 + X^13 + X^14) := by
  apply mk_mul_of_identity P _ _ _ (X + X^2 + X^3 + X^4 + X^6 + X^8 + X^10 + X^12 + X^13) (- X - X^2 - X^3 - X^4 - X^5 - X^6 - X^7 - 2*X^8 - X^9 - X^10 - X^12 - X^13 - X^14 - X^16 - X^17 - X^18 - X^19 - 2*X^20 - X^22 - X^24); unfold P; ring
lemma rpow4 : (mk (X^9 + X^10 + X^12 + X^13 + X^15))^4=mk (X + X^2 + X^3 + X^4 + X^5 + X^9 + X^13 + X^14) := by change (mk (X^9 + X^10 + X^12 + X^13 + X^15))^(3+1)=_; rw [pow_succ,rpow3,rstep4]
lemma rstep5 : mk (X + X^2 + X^3 + X^4 + X^5 + X^9 + X^13 + X^14)*mk (X^9 + X^10 + X^12 + X^13 + X^15)=mk (X + X^2 + X^3 + X^4 + X^5 + X^10 + X^12 + X^14 + X^15) := by
  apply mk_mul_of_identity P _ _ _ (X + X^2 + X^3 + X^4 + X^6 + X^8 + X^10 + X^12 + X^13) (- X - X^2 - X^3 - X^4 - X^5 - X^6 - X^7 - 2*X^8 - X^9 - 2*X^10 - 2*X^12 - X^13 - X^14 - X^15 - X^16 - X^17 - X^18 - X^19 - 2*X^20 - X^22 - X^24); unfold P; ring
lemma rpow5 : (mk (X^9 + X^10 + X^12 + X^13 + X^15))^5=mk (X + X^2 + X^3 + X^4 + X^5 + X^10 + X^12 + X^14 + X^15) := by change (mk (X^9 + X^10 + X^12 + X^13 + X^15))^(4+1)=_; rw [pow_succ,rpow4,rstep5]
lemma rstep6 : mk (X + X^2 + X^3 + X^4 + X^5 + X^10 + X^12 + X^14 + X^15)*mk (X^9 + X^10 + X^12 + X^13 + X^15)=mk (1 + X^5 + X^7 + X^11 + X^15) := by
  apply mk_mul_of_identity P _ _ _ (1 + X^4 + X^5 + X^6 + X^8 + X^9 + X^13 + X^14) (- 1 - X^4 - X^5 - X^6 - X^7 - X^8 - X^9 - X^10 - X^11 - X^12 - X^15 - X^16 - X^18 - X^19 - 2*X^20 - X^21 + X^27); unfold P; ring
lemma rpow6 : (mk (X^9 + X^10 + X^12 + X^13 + X^15))^6=mk (1 + X^5 + X^7 + X^11 + X^15) := by change (mk (X^9 + X^10 + X^12 + X^13 + X^15))^(5+1)=_; rw [pow_succ,rpow5,rstep6]
lemma rstep7 : mk (1 + X^5 + X^7 + X^11 + X^15)*mk (X^9 + X^10 + X^12 + X^13 + X^15)=mk (X + X^2 + X^3 + X^4 + X^7 + X^9 + X^11 + X^13 + X^14 + X^15) := by
  apply mk_mul_of_identity P _ _ _ (X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^11 + X^14) (- X - X^2 - X^3 - X^4 - X^5 - X^6 - 2*X^7 - 2*X^8 - 2*X^9 - X^10 - 3*X^11 - 2*X^12 - 3*X^13 - 3*X^14 - 3*X^15 - 2*X^16 - 2*X^17 - 3*X^18 - 2*X^19 - X^20 - 2*X^21 - X^22 - X^23 - X^25); unfold P; ring
lemma rpow7 : (mk (X^9 + X^10 + X^12 + X^13 + X^15))^7=mk (X + X^2 + X^3 + X^4 + X^7 + X^9 + X^11 + X^13 + X^14 + X^15) := by change (mk (X^9 + X^10 + X^12 + X^13 + X^15))^(6+1)=_; rw [pow_succ,rpow6,rstep7]
lemma rstep8 : mk (X + X^2 + X^3 + X^4 + X^7 + X^9 + X^11 + X^13 + X^14 + X^15)*mk (X^9 + X^10 + X^12 + X^13 + X^15)=mk (X^5 + X^7 + X^11 + X^15) := by
  apply mk_mul_of_identity P _ _ _ (X^5 + X^7 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14) (- X^5 - X^7 - X^9 - X^11 - X^15 - X^17 - X^18 - X^19 - X^20 - 2*X^21 - X^23 - X^25); unfold P; ring
lemma rpow8 : (mk (X^9 + X^10 + X^12 + X^13 + X^15))^8=mk (X^5 + X^7 + X^11 + X^15) := by change (mk (X^9 + X^10 + X^12 + X^13 + X^15))^(7+1)=_; rw [pow_succ,rpow7,rstep8]
lemma rstep9 : mk (X^5 + X^7 + X^11 + X^15)*mk (X^9 + X^10 + X^12 + X^13 + X^15)=mk (X + X^2 + X^3 + X^4 + X^7 + X^10 + X^11 + X^12 + X^14) := by
  apply mk_mul_of_identity P _ _ _ (X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^11 + X^14) (- X - X^2 - X^3 - X^4 - X^5 - X^6 - 2*X^7 - 2*X^8 - 2*X^9 - 2*X^10 - 3*X^11 - 3*X^12 - 3*X^13 - 3*X^14 - 3*X^15 - 2*X^16 - 2*X^17 - 3*X^18 - 2*X^19 - X^20 - 2*X^21 - X^22 - X^23 - X^25); unfold P; ring
lemma rpow9 : (mk (X^9 + X^10 + X^12 + X^13 + X^15))^9=mk (X + X^2 + X^3 + X^4 + X^7 + X^10 + X^11 + X^12 + X^14) := by change (mk (X^9 + X^10 + X^12 + X^13 + X^15))^(8+1)=_; rw [pow_succ,rpow8,rstep9]
lemma rstep10 : mk (X + X^2 + X^3 + X^4 + X^7 + X^10 + X^11 + X^12 + X^14)*mk (X^9 + X^10 + X^12 + X^13 + X^15)=mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^10 + X^12 + X^14 + X^15) := by
  apply mk_mul_of_identity P _ _ _ (1 + X + X^2 + X^3 + X^7 + X^11 + X^13) (- 1 - X - X^2 - X^3 - X^4 - X^5 - X^6 - 2*X^7 - X^8 - X^9 - X^10 - X^11 - X^12 - X^13 - X^14 - X^15 + X^16 - X^17 - X^18 + X^20 + X^22 + X^24 + X^26); unfold P; ring
lemma rpow10 : (mk (X^9 + X^10 + X^12 + X^13 + X^15))^10=mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^10 + X^12 + X^14 + X^15) := by change (mk (X^9 + X^10 + X^12 + X^13 + X^15))^(9+1)=_; rw [pow_succ,rpow9,rstep10]
lemma rstep11 : mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^10 + X^12 + X^14 + X^15)*mk (X^9 + X^10 + X^12 + X^13 + X^15)=mk (1 + X^5 + X^7 + X^9 + X^10 + X^11 + X^12 + X^13) := by
  apply mk_mul_of_identity P _ _ _ (1 + X^4 + X^5 + X^6 + X^8 + X^9 + X^13 + X^14) (- 1 - X^4 - X^5 - X^6 - X^7 - X^8 - X^9 - X^10 - X^11 - X^12 - X^16 - X^18 - X^19 - 2*X^20 - X^21 + X^27); unfold P; ring
lemma rpow11 : (mk (X^9 + X^10 + X^12 + X^13 + X^15))^11=mk (1 + X^5 + X^7 + X^9 + X^10 + X^11 + X^12 + X^13) := by change (mk (X^9 + X^10 + X^12 + X^13 + X^15))^(10+1)=_; rw [pow_succ,rpow10,rstep11]
lemma rstep12 : mk (1 + X^5 + X^7 + X^9 + X^10 + X^11 + X^12 + X^13)*mk (X^9 + X^10 + X^12 + X^13 + X^15)=mk (1 + X^9 + X^10 + X^12 + X^13 + X^15) := by
  apply mk_mul_of_identity P _ _ _ (1 + X^4 + X^6 + X^7 + X^8 + X^10 + X^11 + X^12) (- 1 - X^4 - X^6 - X^7 - X^8 - 2*X^10 - 2*X^11 - 2*X^12 - X^13 - 2*X^14 - X^15 - 2*X^16 - X^17 - 2*X^18 + X^25); unfold P; ring
lemma rpow12 : (mk (X^9 + X^10 + X^12 + X^13 + X^15))^12=mk (1 + X^9 + X^10 + X^12 + X^13 + X^15) := by change (mk (X^9 + X^10 + X^12 + X^13 + X^15))^(11+1)=_; rw [pow_succ,rpow11,rstep12]
lemma rstep13 : mk (1 + X^9 + X^10 + X^12 + X^13 + X^15)*mk (X^9 + X^10 + X^12 + X^13 + X^15)=mk (1 + X + X^2 + X^3 + X^4 + X^7 + X^9 + X^11 + X^13 + X^14 + X^15) := by
  apply mk_mul_of_identity P _ _ _ (1 + X + X^2 + X^3 + X^5 + X^9 + X^10 + X^12 + X^14) (- 1 - X - X^2 - X^3 - X^4 - X^5 - X^6 - 2*X^7 - X^8 - 2*X^9 - X^10 - 2*X^11 - 2*X^12 - 2*X^13 - 3*X^14 - 2*X^15 - 3*X^16 - 2*X^17 - X^18 - X^19 - X^20 - X^21 + X^22 + X^25 - X^26 + X^27); unfold P; ring
lemma rpow13 : (mk (X^9 + X^10 + X^12 + X^13 + X^15))^13=mk (1 + X + X^2 + X^3 + X^4 + X^7 + X^9 + X^11 + X^13 + X^14 + X^15) := by change (mk (X^9 + X^10 + X^12 + X^13 + X^15))^(12+1)=_; rw [pow_succ,rpow12,rstep13]
lemma rstep14 : mk (1 + X + X^2 + X^3 + X^4 + X^7 + X^9 + X^11 + X^13 + X^14 + X^15)*mk (X^9 + X^10 + X^12 + X^13 + X^15)=mk (X^5 + X^7 + X^9 + X^10 + X^11 + X^12 + X^13) := by
  apply mk_mul_of_identity P _ _ _ (X^5 + X^7 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14) (- X^5 - X^7 - X^9 - X^11 - X^17 - X^18 - X^19 - X^20 - 2*X^21 - X^23 - X^25); unfold P; ring
lemma rpow14 : (mk (X^9 + X^10 + X^12 + X^13 + X^15))^14=mk (X^5 + X^7 + X^9 + X^10 + X^11 + X^12 + X^13) := by change (mk (X^9 + X^10 + X^12 + X^13 + X^15))^(13+1)=_; rw [pow_succ,rpow13,rstep14]

local instance : Fact (Irreducible P) := ⟨P_irreducible⟩

def g : E := mk (1 + X)
def z : E := mk (X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14)
def rlabel : E := mk (X^9 + X^10 + X^12 + X^13 + X^15)
def exponents : Fin 14→Fin 16 := ![0,1,2,4,5,6,7,8,9,10,11,12,13,14]
def b : Fin 14→E := fun i=>g^(exponents i:ℕ)

lemma gdegree : (minpoly (ZMod 2) g).natDegree=16 := by
  have hg : g=AdjoinRoot.root P+algebraMap (ZMod 2) E 1 := by simp [g,map_add,AdjoinRoot.mk_X,add_comm]
  rw [hg,minpoly.add_algebraMap,Polynomial.natDegree_comp,Polynomial.natDegree_X_sub_C,mul_one]
  have hp := AdjoinRoot.minpoly_powerBasis_gen_of_monic P_monic
  change minpoly (ZMod 2) (AdjoinRoot.root P)=P at hp
  rw [hp,P_degree]

lemma b_indep : LinearIndependent (ZMod 2) b := by
  have h := linearIndependent_pow (K:=ZMod 2) g
  rw [gdegree] at h
  exact h.comp exponents (by decide)

lemma z_sum : z=-(∑ i,b i) := by
  rw [eq_neg_iff_add_eq_zero]
  have he : ((X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14):R)+(∑ i:Fin 14,((1 + X):R)^(exponents i:ℕ))=(2:R)*(7 + 51*X + 226*X^2 + 682*X^3 + 1502*X^4 + 2503*X^5 + 3218*X^6 + 3218*X^7 + 2503*X^8 + 1502*X^9 + 683*X^10 + 228*X^11 + 53*X^12 + 8*X^13 + X^14) := by
    simp [exponents,Fin.sum_univ_succ]; ring
  have hh := congrArg mk he
  have hp:(2:R)=0 := CharP.cast_eq_zero R 2
  rw [hp,zero_mul,map_zero] at hh
  simpa only [z,b,g,map_add,map_sum,map_pow] using hh

lemma z_ne : z≠0 := by
  apply AdjoinRoot.mk_ne_zero_of_natDegree_lt P_monic
  · have h:((X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14):R).natDegree=14 := by compute_degree!
    intro he; simp [he] at h
  · rw [P_degree]; compute_degree!

lemma r_ne : rlabel≠0 := by
  apply AdjoinRoot.mk_ne_zero_of_natDegree_lt P_monic
  · have h:((X^9 + X^10 + X^12 + X^13 + X^15):R).natDegree=15 := by compute_degree!
    intro he; simp [he] at h
  · rw [P_degree]; compute_degree!

lemma g_power : g^4369=rlabel := pow0_12
lemma z_power : z^4369=rlabel^3 := by rw [show z^4369=mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^9 + X^13 + X^14) from pow1_12,show rlabel^3=mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^9 + X^13 + X^14) from rpow3]

lemma rstep15 : mk (X^5 + X^7 + X^9 + X^10 + X^11 + X^12 + X^13) *mk (X^9 + X^10 + X^12 + X^13 + X^15)=1 := by
  have hh := mk_mul_of_identity P (X^5 + X^7 + X^9 + X^10 + X^11 + X^12 + X^13) (X^9 + X^10 + X^12 + X^13 + X^15) 1 (1 + X^4 + X^6 + X^7 + X^8 + X^10 + X^11 + X^12) (- 1 - X^4 - X^6 - X^7 - X^8 - 2*X^10 - 2*X^11 - 2*X^12 - X^13 - 2*X^14 - X^15 - 2*X^16 - X^17 - 2*X^18 + X^25) (by unfold P; ring)
  simpa only [map_one] using hh

lemma rpow15 : rlabel^15=1 := by
  change (mk (X^9 + X^10 + X^12 + X^13 + X^15))^(14+1)=_
  rw [pow_succ,rpow14,rstep15]

lemma rpow3ne : rlabel^3≠1 := by
  change (mk (X^9 + X^10 + X^12 + X^13 + X^15))^3≠1
  rw [rpow3,←map_one (AdjoinRoot.mk P)]
  intro h
  have hh : mk ((1 + X + X^2 + X^3 + X^4 + X^5 + X^9 + X^13 + X^14)-1)=0 := by rw [map_sub,h,sub_self]
  apply AdjoinRoot.mk_ne_zero_of_natDegree_lt P_monic _ _ hh
  · have hdeg:(((1 + X + X^2 + X^3 + X^4 + X^5 + X^9 + X^13 + X^14):R)-1).natDegree=14 := by compute_degree!
    intro hz; simp [hz] at hdeg
  · rw [P_degree]; compute_degree!

lemma rpow5ne : rlabel^5≠1 := by
  change (mk (X^9 + X^10 + X^12 + X^13 + X^15))^5≠1
  rw [rpow5,←map_one (AdjoinRoot.mk P)]
  intro h
  have hh : mk ((X + X^2 + X^3 + X^4 + X^5 + X^10 + X^12 + X^14 + X^15)-1)=0 := by rw [map_sub,h,sub_self]
  apply AdjoinRoot.mk_ne_zero_of_natDegree_lt P_monic _ _ hh
  · have hdeg:(((X + X^2 + X^3 + X^4 + X^5 + X^10 + X^12 + X^14 + X^15):R)-1).natDegree=15 := by compute_degree!
    intro hz; simp [hz] at hdeg
  · rw [P_degree]; compute_degree!

def u : Eˣ := Units.mk0 rlabel r_ne
lemma uorder : orderOf u=15 := by
  have h15:u^15=1 := Units.ext rpow15
  have hdiv := orderOf_dvd_iff_pow_eq_one.mpr h15
  have hpos : 0<orderOf u := Nat.pos_of_dvd_of_pos hdiv (by decide)
  have hle:=Nat.le_of_dvd (by decide : 0<15) hdiv
  have h3 : u^3≠1 := fun h=>rpow3ne (congrArg Units.val h)
  have h5 : u^5≠1 := fun h=>rpow5ne (congrArg Units.val h)
  have h1 : u≠1 := by intro h; simp [h] at h3
  have hh := pow_orderOf_eq_one u
  have hord : orderOf u=1∨orderOf u=3∨orderOf u=5∨orderOf u=15 := by
    let a := orderOf u
    change a=1∨a=3∨a=5∨a=15
    change a∣15 at hdiv
    change 0<a at hpos
    change a≤15 at hle
    interval_cases a <;> (first | decide | norm_num at hdiv)
  rcases hord with h|h|h|h
  · rw [h,pow_one] at hh; contradiction
  · rw [h] at hh; contradiction
  · rw [h] at hh; contradiction
  · exact h

def labels : Fin 15→Fin 15 := ![3,0,1,2,4,5,6,7,8,9,10,11,12,13,14]
lemma label_power (i:Fin 15) : (@Fin.cons 14 (fun _=>E) z b i)^4369=rlabel^(labels i:ℕ) := by
  refine Fin.cases ?_ (fun j=>?_) i
  · exact z_power
  · have he : (labels j.succ:ℕ)=(exponents j:ℕ) := by fin_cases j <;> rfl
    rw [he]
    change (g^(exponents j:ℕ))^4369=_
    rw [←pow_mul,Nat.mul_comm,pow_mul,g_power]

lemma labels_inj : Function.Injective (fun i:Fin 15=>(@Fin.cons 14 (fun _=>E) z b i)^4369) := by
  intro i j h
  have hh : rlabel^(labels i:ℕ)=rlabel^(labels j:ℕ) := by simpa only [label_power] using h
  have hu : u^(labels i:ℕ)=u^(labels j:ℕ) := Units.ext hh
  have hm := pow_eq_pow_iff_modEq.mp hu
  rw [uorder,Nat.ModEq] at hm
  have hi : (labels i:ℕ)<15 := (labels i).isLt
  have hj : (labels j:ℕ)<15 := (labels j).isLt
  rw [Nat.mod_eq_of_lt hi,Nat.mod_eq_of_lt hj] at hm
  exact (show Function.Injective labels by decide) (Fin.ext hm)

theorem case_partition {K F:Type*} [Field K] [Field F] [Algebra K F] [Fintype K] [Fintype F]
    [Module (ZMod 2) K] [Module (ZMod 2) F] [IsScalarTower (ZMod 2) K K] [IsScalarTower (ZMod 2) K F]
    (hK:Fintype.card K=2) (hF:Fintype.card F=65536) : hasProjectiveCircuitPartition K F 15 := by
  exact prime_witness_partition (K:=K) (F:=F) P P_irreducible hK (by norm_num [P_degree,hF]) 12 4369 (by decide)
    (by norm_num [hF]) (by rw [hK]; decide) b b_indep z z_sum z_ne labels_inj
#print axioms case_partition
end Case16Q2K15
