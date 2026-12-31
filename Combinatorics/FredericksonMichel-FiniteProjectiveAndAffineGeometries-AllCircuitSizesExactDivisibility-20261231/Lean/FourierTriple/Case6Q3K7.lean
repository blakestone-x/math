import CertMod
open Polynomial CircuitCertificate
set_option linter.unusedSimpArgs false
set_option linter.unusedTactic false
noncomputable section
namespace Case6Q3K7
local instance : Fact (Nat.Prime 3) := ⟨by decide⟩
local notation "R" => (ZMod 3)[X]
def P : R := (1 + X^2 + 2*X^3 + 2*X^5 + X^6)
lemma P_degree : P.natDegree=6 := by unfold P; compute_degree!
local notation "A" => AdjoinRoot P
local notation "mk" => AdjoinRoot.mk P
lemma frob1_aux : (mk (X:R))^3=mk (X^3) := by
  apply mk_pow_of_identity P _ _ 0 0; unfold P; ring
lemma frob1 : (mk (X:R))^(3^1)=mk (X^3) := by exact frob1_aux
lemma cop1 : IsCoprime P (X^(3^1)-X) := by
  apply coprime_of_mk_inverse P _ (1 + X^2 + X^3 + X^4 + X^5)
  rw [map_mul,map_sub,map_pow,frob1,←map_sub]
  have hh := mk_mul_of_identity P ((X^3)-X) (1 + X^2 + X^3 + X^4 + X^5) 1 (2 + 2*X + X^2) (- 1 - X - X^2 - 2*X^3 - 2*X^4 - 2*X^5 - 2*X^6 - X^7) (by unfold P; ring)
  simpa only [map_one] using hh
lemma frob2_aux : (mk (X^3))^3=mk (1 + 2*X + 2*X^5) := by
  apply mk_pow_of_identity P _ _ (2 + X + X^2 + X^3) (- 1 - X - X^2 - 2*X^3 - X^4 - 3*X^5 - 2*X^6 - X^7 - X^8); unfold P; ring
lemma frob2 : (mk (X:R))^(3^2)=mk (1 + 2*X + 2*X^5) := by
  rw [pow_succ,pow_mul,frob1,frob2_aux]
lemma cop2 : IsCoprime P (X^(3^2)-X) := by
  apply coprime_of_mk_inverse P _ (2*X + X^2 + 2*X^3 + 2*X^4 + X^5)
  rw [map_mul,map_sub,map_pow,frob2,←map_sub]
  have hh := mk_mul_of_identity P ((1 + 2*X + 2*X^5)-X) (2*X + X^2 + 2*X^3 + 2*X^4 + X^5) 1 (2 + 2*X + X^2 + 2*X^4) (- 1 - X^3 - X^4 - X^5 - X^6 - 2*X^7 + X^8) (by unfold P; ring)
  simpa only [map_one] using hh
lemma frob3_aux : (mk (1 + 2*X + 2*X^5))^3=mk (2 + 2*X^2 + 2*X^5) := by
  apply mk_pow_of_identity P _ _ (2 + 2*X^2 + X^3 + X^4 + X^5 + X^6 + 2*X^7 + 2*X^8 + 2*X^9) (- 1 + 2*X + 2*X^2 + X^3 - X^4 - 2*X^5 + 6*X^6 + 5*X^7 - 3*X^8 - 3*X^9 + X^10 + 5*X^11 - 3*X^12 - 2*X^13 - 2*X^14 + 2*X^15); unfold P; ring
lemma frob3 : (mk (X:R))^(3^3)=mk (2 + 2*X^2 + 2*X^5) := by
  rw [pow_succ,pow_mul,frob2,frob3_aux]
lemma cop3 : IsCoprime P (X^(3^3)-X) := by
  apply coprime_of_mk_inverse P _ (X + X^2 + X^3 + 2*X^4 + X^5)
  rw [map_mul,map_sub,map_pow,frob3,←map_sub]
  have hh := mk_mul_of_identity P ((2 + 2*X^2 + 2*X^5)-X) (X + X^2 + X^3 + 2*X^4 + X^5) 1 (2 + 2*X + 2*X^2 + 2*X^4) (- 1 - X^2 - X^3 - X^4 - 2*X^5 - X^6 - 2*X^7) (by unfold P; ring)
  simpa only [map_one] using hh
lemma frob4_aux : (mk (2 + 2*X^2 + 2*X^5))^3=mk (1 + X^5) := by
  apply mk_pow_of_identity P _ _ (1 + 2*X^2 + X^3 + X^4 + X^5 + X^6 + 2*X^7 + 2*X^8 + 2*X^9) (2 + 7*X^2 - X^3 + 7*X^4 + 5*X^5 + X^6 + 13*X^7 - 3*X^8 + 5*X^9 + 5*X^10 - 3*X^11 + 5*X^12 - 2*X^13 - 2*X^14 + 2*X^15); unfold P; ring
lemma frob4 : (mk (X:R))^(3^4)=mk (1 + X^5) := by
  rw [pow_succ,pow_mul,frob3,frob4_aux]
lemma cop4 : IsCoprime P (X^(3^4)-X) := by
  apply coprime_of_mk_inverse P _ (X + X^3 + X^4 + X^5)
  rw [map_mul,map_sub,map_pow,frob4,←map_sub]
  have hh := mk_mul_of_identity P ((1 + X^5)-X) (X + X^3 + X^4 + X^5) 1 (2 + X + 2*X^3 + X^4) (- 1 - X^2 - 2*X^3 - X^4 - 2*X^5 - 3*X^6 - X^7 - X^8 - X^9) (by unfold P; ring)
  simpa only [map_one] using hh
lemma frob5_aux : (mk (1 + X^5))^3=mk (X^2 + 2*X^3 + X^5) := by
  apply mk_pow_of_identity P _ _ (1 + X^2 + 2*X^3 + 2*X^4 + 2*X^5 + 2*X^6 + X^7 + X^8 + X^9) (- X^2 - 2*X^3 - X^4 - 2*X^5 - 3*X^6 - 3*X^7 - 4*X^8 - 4*X^9 - 2*X^10 - 3*X^11 - 2*X^12 - X^13 - X^14); unfold P; ring
lemma frob5 : (mk (X:R))^(3^5)=mk (X^2 + 2*X^3 + X^5) := by
  rw [pow_succ,pow_mul,frob4,frob5_aux]
lemma cop5 : IsCoprime P (X^(3^5)-X) := by
  apply coprime_of_mk_inverse P _ (2 + X + X^2 + X^3 + X^4 + X^5)
  rw [map_mul,map_sub,map_pow,frob5,←map_sub]
  have hh := mk_mul_of_identity P ((X^2 + 2*X^3 + X^5)-X) (2 + X + X^2 + X^3 + X^4 + X^5) 1 (2 + X + 2*X^2 + 2*X^3 + X^4) (- 1 - X - X^2 - X^3 - X^4 - 2*X^5 - 2*X^6 - X^7 - X^8 - X^9) (by unfold P; ring)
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
#print axioms P_irreducible
end Case6Q3K7
