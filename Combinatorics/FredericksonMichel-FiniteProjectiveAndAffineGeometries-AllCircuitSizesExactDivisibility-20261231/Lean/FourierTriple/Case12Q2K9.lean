import CertMod
open Polynomial CircuitCertificate
noncomputable section
namespace Case12Q2K9
local instance : Fact (Nat.Prime 2) := ⟨by decide⟩
local notation "R" => (ZMod 2)[X]
def P : R := (1 + X^2 + X^4 + X^5 + X^8 + X^11 + X^12)
lemma P_degree : P.natDegree=12 := by unfold P; compute_degree!
local notation "A" => AdjoinRoot P
local notation "mk" => AdjoinRoot.mk P
lemma frob1_aux : (mk (X:R))^2=mk (X^2) := by
  apply mk_pow_of_identity P _ _ 0 0; unfold P; ring
lemma frob1 : (mk (X:R))^(2^1)=mk (X^2) := by exact frob1_aux
lemma cop1 : IsCoprime P (X^(2^1)-X) := by
  apply coprime_of_mk_inverse P _ (X + X^2 + X^4 + X^5 + X^6 + X^10)
  rw [map_mul,map_sub,map_pow,frob1,←map_sub]
  have hh := mk_mul_of_identity P ((X^2)-X) (X + X^2 + X^4 + X^5 + X^6 + X^10) 1 (1) (- 1 - X^2 - X^5 - X^11) (by unfold P; ring)
  simpa only [map_one] using hh
lemma frob2_aux : (mk (X^2))^2=mk (X^4) := by
  apply mk_pow_of_identity P _ _ 0 0; unfold P; ring
lemma frob2 : (mk (X:R))^(2^2)=mk (X^4) := by
  rw [pow_succ,pow_mul,frob1,frob2_aux]
lemma cop2 : IsCoprime P (X^(2^2)-X) := by
  apply coprime_of_mk_inverse P _ (X^2 + X^9 + X^11)
  rw [map_mul,map_sub,map_pow,frob2,←map_sub]
  have hh := mk_mul_of_identity P ((X^4)-X) (X^2 + X^9 + X^11) 1 (1 + X^2 + X^3) (- 1 - X^2 - X^3 - X^4 - X^5 - X^7 - X^8 - X^10 - X^11 - X^12 - X^14) (by unfold P; ring)
  simpa only [map_one] using hh
lemma frob3_aux : (mk (X^4))^2=mk (X^8) := by
  apply mk_pow_of_identity P _ _ 0 0; unfold P; ring
lemma frob3 : (mk (X:R))^(2^3)=mk (X^8) := by
  rw [pow_succ,pow_mul,frob2,frob3_aux]
lemma cop3 : IsCoprime P (X^(2^3)-X) := by
  apply coprime_of_mk_inverse P _ (X^2 + X^4 + X^6 + X^7 + X^8 + X^10)
  rw [map_mul,map_sub,map_pow,frob3,←map_sub]
  have hh := mk_mul_of_identity P ((X^8)-X) (X^2 + X^4 + X^6 + X^7 + X^8 + X^10) 1 (1 + X^2 + X^3 + X^5 + X^6) (- 1 - X^2 - X^3 - X^4 - 2*X^5 - X^6 - 2*X^7 - 2*X^8 - X^9 - X^10 - 2*X^11 - X^13 - X^14 - X^17) (by unfold P; ring)
  simpa only [map_one] using hh
lemma frob4_aux : (mk (X^8))^2=mk (X + X^2 + X^6 + X^10 + X^11) := by
  apply mk_pow_of_identity P _ _ (X + X^2 + X^3 + X^4) (- X - X^2 - X^3 - X^4 - X^5 - 2*X^6 - X^7 - X^8 - X^9 - X^10 - X^11 - X^12 - X^13 - X^14 - X^15); unfold P; ring
lemma frob4 : (mk (X:R))^(2^4)=mk (X + X^2 + X^6 + X^10 + X^11) := by
  rw [pow_succ,pow_mul,frob3,frob4_aux]
lemma cop4 : IsCoprime P (X^(2^4)-X) := by
  apply coprime_of_mk_inverse P _ (X + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^11)
  rw [map_mul,map_sub,map_pow,frob4,←map_sub]
  have hh := mk_mul_of_identity P ((X + X^2 + X^6 + X^10 + X^11)-X) (X + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^11) 1 (1 + X^2 + X^3 + X^5 + X^7 + X^8 + X^10) (- 1 - X^2 - X^4 - X^5 - X^7 - X^8 - X^10 - X^12 + X^17) (by unfold P; ring)
  simpa only [map_one] using hh
lemma frob5_aux : (mk (X + X^2 + X^6 + X^10 + X^11))^2=mk (1 + X + X^5 + X^7 + X^8) := by
  apply mk_pow_of_identity P _ _ (1 + X + X^3 + X^6 + X^9 + X^10) (- 1 - X - 2*X^5 - X^6 - X^8 - X^9 - X^10 - X^11 + X^12 - 2*X^14 - X^15 + X^16 - X^18); unfold P; ring
lemma frob5 : (mk (X:R))^(2^5)=mk (1 + X + X^5 + X^7 + X^8) := by
  rw [pow_succ,pow_mul,frob4,frob5_aux]
lemma cop5 : IsCoprime P (X^(2^5)-X) := by
  apply coprime_of_mk_inverse P _ (X^2 + X^5 + X^7 + X^8 + X^10)
  rw [map_mul,map_sub,map_pow,frob5,←map_sub]
  have hh := mk_mul_of_identity P ((1 + X + X^5 + X^7 + X^8)-X) (X^2 + X^5 + X^7 + X^8 + X^10) 1 (1 + X^4 + X^6) (- 1 - X^4 - X^6 + X^7 - X^8 + X^10 - X^11 + X^13 + X^15) (by unfold P; ring)
  simpa only [map_one] using hh
lemma frob6_aux : (mk (1 + X + X^5 + X^7 + X^8))^2=mk (X^3 + X^6 + X^7 + X^8 + X^9 + X^10) := by
  apply mk_pow_of_identity P _ _ (1 + X^3 + X^4) (X - X^3 - X^4 - X^11 + X^13); unfold P; ring
lemma frob6 : (mk (X:R))^(2^6)=mk (X^3 + X^6 + X^7 + X^8 + X^9 + X^10) := by
  rw [pow_succ,pow_mul,frob5,frob6_aux]
lemma cop6 : IsCoprime P (X^(2^6)-X) := by
  apply coprime_of_mk_inverse P _ (X^2 + X^3 + X^5 + X^8 + X^9 + X^10)
  rw [map_mul,map_sub,map_pow,frob6,←map_sub]
  have hh := mk_mul_of_identity P ((X^3 + X^6 + X^7 + X^8 + X^9 + X^10)-X) (X^2 + X^3 + X^5 + X^8 + X^9 + X^10) 1 (1 + X^2 + X^3 + X^4 + X^5 + X^7 + X^8) (- 1 - X^2 - X^3 - 2*X^4 - X^5 - X^6 - 2*X^7 - X^8 - X^9 - X^10 + X^17 + X^18) (by unfold P; ring)
  simpa only [map_one] using hh
lemma frob7_aux : (mk (X^3 + X^6 + X^7 + X^8 + X^9 + X^10))^2=mk (X + X^10) := by
  apply mk_pow_of_identity P _ _ (X + X^3 + X^7 + X^8) (- X - X^3 - X^5 - X^7 - X^8 + X^13 + X^14 + X^15 + 2*X^16 + 2*X^17 + X^18); unfold P; ring
lemma frob7 : (mk (X:R))^(2^7)=mk (X + X^10) := by
  rw [pow_succ,pow_mul,frob6,frob7_aux]
lemma cop7 : IsCoprime P (X^(2^7)-X) := by
  apply coprime_of_mk_inverse P _ (1 + X + X^2 + X^3 + X^4 + X^6 + X^7 + X^8 + X^10 + X^11)
  rw [map_mul,map_sub,map_pow,frob7,←map_sub]
  have hh := mk_mul_of_identity P ((X + X^10)-X) (1 + X + X^2 + X^3 + X^4 + X^6 + X^7 + X^8 + X^10 + X^11) 1 (1 + X^2 + X^5 + X^6 + X^9) (- 1 - X^2 - X^4 - X^5 - X^6 - X^7 - X^8 - X^9 - X^10 - X^11 - X^13 - X^14 - X^17) (by unfold P; ring)
  simpa only [map_one] using hh
lemma frob8_aux : (mk (X + X^10))^2=mk (X^2 + X^3 + X^6 + X^7 + X^8 + X^10 + X^11) := by
  apply mk_pow_of_identity P _ _ (X^3 + X^5 + X^6 + X^7 + X^8) (- X^3 - X^5 - X^6 - 2*X^7 - 2*X^8 - X^9 - 2*X^10 - X^11 - X^12 - X^13 - X^14 - X^15 - X^16 - X^17 - X^18 - X^19); unfold P; ring
lemma frob8 : (mk (X:R))^(2^8)=mk (X^2 + X^3 + X^6 + X^7 + X^8 + X^10 + X^11) := by
  rw [pow_succ,pow_mul,frob7,frob8_aux]
lemma cop8 : IsCoprime P (X^(2^8)-X) := by
  apply coprime_of_mk_inverse P _ (X + X^2 + X^5 + X^6 + X^10 + X^11)
  rw [map_mul,map_sub,map_pow,frob8,←map_sub]
  have hh := mk_mul_of_identity P ((X^2 + X^3 + X^6 + X^7 + X^8 + X^10 + X^11)-X) (X + X^2 + X^5 + X^6 + X^10 + X^11) 1 (1 + X^4 + X^7 + X^9 + X^10) (- 1 - X^2 - X^6 + X^8 - X^11 + 2*X^13 - X^15 + X^16 + X^17) (by unfold P; ring)
  simpa only [map_one] using hh
lemma frob9_aux : (mk (X^2 + X^3 + X^6 + X^7 + X^8 + X^10 + X^11))^2=mk (X + X^3 + X^5 + X^9) := by
  apply mk_pow_of_identity P _ _ (X + X^4 + X^6 + X^9 + X^10) (- X - X^3 - X^6 + X^10 + 2*X^13 + X^14 + X^16 + X^17 + X^18 + X^19); unfold P; ring
lemma frob9 : (mk (X:R))^(2^9)=mk (X + X^3 + X^5 + X^9) := by
  rw [pow_succ,pow_mul,frob8,frob9_aux]
lemma cop9 : IsCoprime P (X^(2^9)-X) := by
  apply coprime_of_mk_inverse P _ (X^4 + X^5 + X^6 + X^7 + X^11)
  rw [map_mul,map_sub,map_pow,frob9,←map_sub]
  have hh := mk_mul_of_identity P ((X + X^3 + X^5 + X^9)-X) (X^4 + X^5 + X^6 + X^7 + X^11) 1 (1 + X^2 + X^5 + X^6 + X^7 + X^8) (- 1 - X^2 - X^4 - X^5 - X^6 - X^7 - X^8 - X^10 - X^11 - X^12 - X^13 - X^17 - X^18 - X^19) (by unfold P; ring)
  simpa only [map_one] using hh
lemma frob10_aux : (mk (X + X^3 + X^5 + X^9))^2=mk (X + X^2 + X^4 + X^5 + X^8 + X^9 + X^10) := by
  apply mk_pow_of_identity P _ _ (X + X^3 + X^4 + X^5 + X^6) (- X - X^3 - 2*X^5 - X^7 - X^8 - 2*X^9 - X^11 - X^13 - X^15 - X^16 - X^17); unfold P; ring
lemma frob10 : (mk (X:R))^(2^10)=mk (X + X^2 + X^4 + X^5 + X^8 + X^9 + X^10) := by
  rw [pow_succ,pow_mul,frob9,frob10_aux]
lemma cop10 : IsCoprime P (X^(2^10)-X) := by
  apply coprime_of_mk_inverse P _ (X + X^2 + X^3 + X^7 + X^8 + X^9 + X^11)
  rw [map_mul,map_sub,map_pow,frob10,←map_sub]
  have hh := mk_mul_of_identity P ((X + X^2 + X^4 + X^5 + X^8 + X^9 + X^10)-X) (X + X^2 + X^3 + X^7 + X^8 + X^9 + X^11) 1 (1 + X^2 + X^3 + X^4 + X^9) (- 1 - X^2 - X^4 - X^8 + X^10 + X^11 + X^12 + X^13 - X^14 + X^16 + X^17 + X^18 + X^19) (by unfold P; ring)
  simpa only [map_one] using hh
lemma frob11_aux : (mk (X + X^2 + X^4 + X^5 + X^8 + X^9 + X^10))^2=mk (X^3 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10) := by
  apply mk_pow_of_identity P _ _ (X^2 + X^3 + X^7 + X^8) (X^6 - X^7 - X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14 + X^17 + X^18); unfold P; ring
lemma frob11 : (mk (X:R))^(2^11)=mk (X^3 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10) := by
  rw [pow_succ,pow_mul,frob10,frob11_aux]
lemma cop11 : IsCoprime P (X^(2^11)-X) := by
  apply coprime_of_mk_inverse P _ (1 + X + X^4 + X^6 + X^8)
  rw [map_mul,map_sub,map_pow,frob11,←map_sub]
  have hh := mk_mul_of_identity P ((X^3 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10)-X) (1 + X + X^4 + X^6 + X^8) 1 (1 + X + X^6) (- 1 - X - X^2 - X^5 + X^7 + X^9 + X^10 + X^11 + X^13 + X^14 + X^15 + X^16) (by unfold P; ring)
  simpa only [map_one] using hh
theorem P_irreducible : Irreducible P := by
  apply irred_of_coprime_small P (by rw [P_degree]; decide)
  intro e he he2
  rw [P_degree] at he2
  interval_cases e
  · exact cop1
  · exact cop2
  · exact cop3
  · exact cop4
  · exact cop5
  · exact cop6
  · exact cop7
  · exact cop8
  · exact cop9
  · exact cop10
  · exact cop11
#print axioms P_irreducible
end Case12Q2K9
