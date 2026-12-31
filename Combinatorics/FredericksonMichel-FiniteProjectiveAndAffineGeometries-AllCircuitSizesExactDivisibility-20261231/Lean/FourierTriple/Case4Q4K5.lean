import CertMod
open Polynomial CircuitCertificate
set_option linter.unusedSimpArgs false
set_option linter.unusedTactic false
noncomputable section
namespace Case4Q4K5
local instance : Fact (Nat.Prime 2) := ⟨by decide⟩
local notation "R" => (ZMod 2)[X]
def P : R := (1 + X^2 + X^3 + X^4 + X^5 + X^7 + X^8)
lemma P_degree : P.natDegree=8 := by unfold P; compute_degree!
local notation "A" => AdjoinRoot P
local notation "mk" => AdjoinRoot.mk P
lemma frob1_aux : (mk (X:R))^2=mk (X^2) := by
  apply mk_pow_of_identity P _ _ 0 0; unfold P; ring
lemma frob1 : (mk (X:R))^(2^1)=mk (X^2) := by exact frob1_aux
lemma cop1 : IsCoprime P (X^(2^1)-X) := by
  apply coprime_of_mk_inverse P _ (X + X^3 + X^6)
  rw [map_mul,map_sub,map_pow,frob1,←map_sub]
  have hh := mk_mul_of_identity P ((X^2)-X) (X + X^3 + X^6) 1 (1) (- 1 - X^2 - X^4 - X^7) (by unfold P; ring)
  simpa only [map_one] using hh
lemma frob2_aux : (mk (X^2))^2=mk (X^4) := by
  apply mk_pow_of_identity P _ _ 0 0; unfold P; ring
lemma frob2 : (mk (X:R))^(2^2)=mk (X^4) := by
  rw [pow_succ,pow_mul,frob1,frob2_aux]
lemma cop2 : IsCoprime P (X^(2^2)-X) := by
  apply coprime_of_mk_inverse P _ (1 + X + X^2 + X^3 + X^5 + X^6 + X^7)
  rw [map_mul,map_sub,map_pow,frob2,←map_sub]
  have hh := mk_mul_of_identity P ((X^4)-X) (1 + X + X^2 + X^3 + X^5 + X^6 + X^7) 1 (1 + X + X^3) (- 1 - X - X^2 - 2*X^3 - X^4 - X^5 - X^6 - X^7 - 2*X^8) (by unfold P; ring)
  simpa only [map_one] using hh
lemma frob3_aux : (mk (X^4))^2=mk (1 + X^2 + X^3 + X^4 + X^5 + X^7) := by
  apply mk_pow_of_identity P _ _ (1) (- 1 - X^2 - X^3 - X^4 - X^5 - X^7); unfold P; ring
lemma frob3 : (mk (X:R))^(2^3)=mk (1 + X^2 + X^3 + X^4 + X^5 + X^7) := by
  rw [pow_succ,pow_mul,frob2,frob3_aux]
lemma cop3 : IsCoprime P (X^(2^3)-X) := by
  apply coprime_of_mk_inverse P _ (X^2 + X^3 + X^5 + X^7)
  rw [map_mul,map_sub,map_pow,frob3,←map_sub]
  have hh := mk_mul_of_identity P ((1 + X^2 + X^3 + X^4 + X^5 + X^7)-X) (X^2 + X^3 + X^5 + X^7) 1 (1 + X^3 + X^4 + X^5 + X^6) (- 1 - X^3 - X^4 - X^6 - 2*X^8 - X^11 - X^13) (by unfold P; ring)
  simpa only [map_one] using hh
lemma frob4_aux : (mk (1 + X^2 + X^3 + X^4 + X^5 + X^7))^2=mk (1 + X^2 + X^4 + X^7) := by
  apply mk_pow_of_identity P _ _ (X^2 + X^4 + X^5 + X^6) (X^3 + X^5 + X^7 - X^13); unfold P; ring
lemma frob4 : (mk (X:R))^(2^4)=mk (1 + X^2 + X^4 + X^7) := by
  rw [pow_succ,pow_mul,frob3,frob4_aux]
lemma cop4 : IsCoprime P (X^(2^4)-X) := by
  apply coprime_of_mk_inverse P _ (1 + X^4 + X^5 + X^7)
  rw [map_mul,map_sub,map_pow,frob4,←map_sub]
  have hh := mk_mul_of_identity P ((1 + X^2 + X^4 + X^7)-X) (1 + X^4 + X^5 + X^7) 1 (X + X^2 + X^3 + X^5 + X^6) (- X - X^3 - 2*X^5 - 2*X^6 - 2*X^8 - X^9 - 2*X^10 - X^13) (by unfold P; ring)
  simpa only [map_one] using hh
lemma frob5_aux : (mk (1 + X^2 + X^4 + X^7))^2=mk (X + X^2 + X^5 + X^6 + X^7) := by
  apply mk_pow_of_identity P _ _ (1 + X + X^4 + X^5 + X^6) (- X - X^3 - 2*X^5 - X^6 - X^7 - 2*X^8 - X^9 - X^10 - X^12 - X^13); unfold P; ring
lemma frob5 : (mk (X:R))^(2^5)=mk (X + X^2 + X^5 + X^6 + X^7) := by
  rw [pow_succ,pow_mul,frob4,frob5_aux]
lemma cop5 : IsCoprime P (X^(2^5)-X) := by
  apply coprime_of_mk_inverse P _ (1 + X + X^3 + X^4 + X^5 + X^6)
  rw [map_mul,map_sub,map_pow,frob5,←map_sub]
  have hh := mk_mul_of_identity P ((X + X^2 + X^5 + X^6 + X^7)-X) (1 + X + X^3 + X^4 + X^5 + X^6) 1 (1 + X^4 + X^5) (- 1 - X^4 + X^6 + X^10 + X^11) (by unfold P; ring)
  simpa only [map_one] using hh
lemma frob6_aux : (mk (X + X^2 + X^5 + X^6 + X^7))^2=mk (1 + X^5 + X^7) := by
  apply mk_pow_of_identity P _ _ (1 + X^3 + X^5 + X^6) (- 1 - 2*X^5 - X^10 + X^12); unfold P; ring
lemma frob6 : (mk (X:R))^(2^6)=mk (1 + X^5 + X^7) := by
  rw [pow_succ,pow_mul,frob5,frob6_aux]
lemma cop6 : IsCoprime P (X^(2^6)-X) := by
  apply coprime_of_mk_inverse P _ (1 + X + X^2 + X^4 + X^6)
  rw [map_mul,map_sub,map_pow,frob6,←map_sub]
  have hh := mk_mul_of_identity P ((1 + X^5 + X^7)-X) (1 + X + X^2 + X^4 + X^6) 1 (X^3 + X^4 + X^5) (- X^3 - X^5 - X^7 - X^8 - X^10 - X^12) (by unfold P; ring)
  simpa only [map_one] using hh
lemma frob7_aux : (mk (1 + X^5 + X^7))^2=mk (X^3 + X^4 + X^5 + X^6) := by
  apply mk_pow_of_identity P _ _ (1 + X^2 + X^4 + X^5 + X^6) (- X^2 - X^3 - 2*X^4 - X^5 - 2*X^6 - X^7 - 2*X^8 - 2*X^9 - X^10 - X^11 - X^13); unfold P; ring
lemma frob7 : (mk (X:R))^(2^7)=mk (X^3 + X^4 + X^5 + X^6) := by
  rw [pow_succ,pow_mul,frob6,frob7_aux]
lemma cop7 : IsCoprime P (X^(2^7)-X) := by
  apply coprime_of_mk_inverse P _ (X^7)
  rw [map_mul,map_sub,map_pow,frob7,←map_sub]
  have hh := mk_mul_of_identity P ((X^3 + X^4 + X^5 + X^6)-X) (X^7) 1 (1 + X^2 + X^3 + X^5) (- 1 - X^2 - X^3 - X^4 - 2*X^5 - X^6 - 2*X^7 - 2*X^8 - X^9 - X^10) (by unfold P; ring)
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
#print axioms P_irreducible
end Case4Q4K5
