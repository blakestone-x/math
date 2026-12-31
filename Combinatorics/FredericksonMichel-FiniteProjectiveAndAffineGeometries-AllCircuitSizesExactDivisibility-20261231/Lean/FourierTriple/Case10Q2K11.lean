import RabinCore
import CertMod
open Polynomial CircuitCertificate
noncomputable section
namespace Case10Q2K11
local instance : Fact (Nat.Prime 2) := ⟨by decide⟩
local notation "R" => (ZMod 2)[X]
def P : R := (1 + X^3 + X^10)
lemma P_degree : P.natDegree=10 := by unfold P; compute_degree!
local notation "A" => AdjoinRoot P
local notation "mk" => AdjoinRoot.mk P
lemma frob1_aux : (mk (X))^2=mk (X^2) := by
  apply mk_pow_of_identity P _ _ 0 0; unfold P; ring
lemma frob1 : (mk (X:R))^(2^1)=mk (X^2) := by exact frob1_aux
lemma cop1 : IsCoprime P (X^(2^1)-X) := by
  apply coprime_of_mk_inverse P _ (X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8)
  rw [map_mul,map_sub,map_pow,frob1,←map_sub]
  have hh := mk_mul_of_identity P ((X^2)-X) (X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8) 1 (1) (- 1 - X^3) (by unfold P; ring)
  simpa only [map_one] using hh
lemma frob2_aux : (mk (X^2))^2=mk (X^4) := by
  apply mk_pow_of_identity P _ _ 0 0; unfold P; ring
lemma frob2 : (mk (X:R))^(2^2)=mk (X^4) := by rw [pow_succ,pow_mul,frob1,frob2_aux]
lemma cop2 : IsCoprime P (X^(2^2)-X) := by
  apply coprime_of_mk_inverse P _ (X + X^5 + X^8 + X^9)
  rw [map_mul,map_sub,map_pow,frob2,←map_sub]
  have hh := mk_mul_of_identity P ((X^4)-X) (X + X^5 + X^8 + X^9) 1 (1 + X^2 + X^3) (- 1 - X^2 - X^3 - X^6 - X^10) (by unfold P; ring)
  simpa only [map_one] using hh
lemma frob3_aux : (mk (X^4))^2=mk (X^8) := by
  apply mk_pow_of_identity P _ _ 0 0; unfold P; ring
lemma frob3 : (mk (X:R))^(2^3)=mk (X^8) := by rw [pow_succ,pow_mul,frob2,frob3_aux]
lemma frob4_aux : (mk (X^8))^2=mk (X^6 + X^9) := by
  apply mk_pow_of_identity P _ _ (X^6) (- X^6 - X^9); unfold P; ring
lemma frob4 : (mk (X:R))^(2^4)=mk (X^6 + X^9) := by rw [pow_succ,pow_mul,frob3,frob4_aux]
lemma frob5_aux : (mk (X^6 + X^9))^2=mk (X + X^2 + X^4 + X^5 + X^8) := by
  apply mk_pow_of_identity P _ _ (X + X^2 + X^8) (- X - X^2 - X^4 - X^5 - X^8 - X^11 + X^15); unfold P; ring
lemma frob5 : (mk (X:R))^(2^5)=mk (X + X^2 + X^4 + X^5 + X^8) := by rw [pow_succ,pow_mul,frob4,frob5_aux]
lemma cop5 : IsCoprime P (X^(2^5)-X) := by
  apply coprime_of_mk_inverse P _ (1 + X + X^3 + X^4 + X^6)
  rw [map_mul,map_sub,map_pow,frob5,←map_sub]
  have hh := mk_mul_of_identity P ((X + X^2 + X^4 + X^5 + X^8)-X) (1 + X + X^3 + X^4 + X^6) 1 (1 + X^2 + X^4) (- 1 + X^5 + X^6 + 2*X^8 + X^9 + X^11) (by unfold P; ring)
  simpa only [map_one] using hh
lemma frob6_aux : (mk (X + X^2 + X^4 + X^5 + X^8))^2=mk (1 + X^2 + X^3 + X^4 + X^6 + X^8 + X^9) := by
  apply mk_pow_of_identity P _ _ (1 + X^6) (- 1 + X^5 + X^6 + X^7 + X^9 + X^10 + X^12 + X^13); unfold P; ring
lemma frob6 : (mk (X:R))^(2^6)=mk (1 + X^2 + X^3 + X^4 + X^6 + X^8 + X^9) := by rw [pow_succ,pow_mul,frob5,frob6_aux]
lemma frob7_aux : (mk (1 + X^2 + X^3 + X^4 + X^6 + X^8 + X^9))^2=mk (1 + X + X^2 + X^5 + X^9) := by
  apply mk_pow_of_identity P _ _ (X + X^2 + X^6 + X^8) (- X + X^3 + X^4 + 2*X^6 + X^7 + 2*X^8 + X^9 + 2*X^10 + X^11 + 2*X^12 + X^13 + X^14 + X^15 + X^17); unfold P; ring
lemma frob7 : (mk (X:R))^(2^7)=mk (1 + X + X^2 + X^5 + X^9) := by rw [pow_succ,pow_mul,frob6,frob7_aux]
lemma frob8_aux : (mk (1 + X + X^2 + X^5 + X^9))^2=mk (X + X^2 + X^3 + X^8) := by
  apply mk_pow_of_identity P _ _ (1 + X + X^8) (X^2 + X^5 + X^6 + X^7 - X^8 + X^9 + X^10 + X^14); unfold P; ring
lemma frob8 : (mk (X:R))^(2^8)=mk (X + X^2 + X^3 + X^8) := by rw [pow_succ,pow_mul,frob7,frob8_aux]
lemma frob9_aux : (mk (X + X^2 + X^3 + X^8))^2=mk (X^2 + X^4 + X^9) := by
  apply mk_pow_of_identity P _ _ (X^6) (X^3 + X^4 + X^5 + X^10 + X^11); unfold P; ring
lemma frob9 : (mk (X:R))^(2^9)=mk (X^2 + X^4 + X^9) := by rw [pow_succ,pow_mul,frob8,frob9_aux]
lemma frob10_aux : (mk (X^2 + X^4 + X^9))^2=mk (X) := by
  apply mk_pow_of_identity P _ _ (X + X^8) (- X + X^6 + X^13); unfold P; ring
lemma frob10 : (mk (X:R))^(2^10)=mk (X) := by rw [pow_succ,pow_mul,frob9,frob10_aux]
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
end Case10Q2K11
