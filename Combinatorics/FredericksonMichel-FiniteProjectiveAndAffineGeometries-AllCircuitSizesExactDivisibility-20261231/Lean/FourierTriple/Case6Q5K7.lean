import CertMod
open Polynomial CircuitCertificate
set_option linter.unusedSimpArgs false
set_option linter.unusedTactic false
noncomputable section
namespace Case6Q5K7
local instance : Fact (Nat.Prime 5) := ⟨by decide⟩
local notation "R" => (ZMod 5)[X]
def P : R := (3 + 3*X + 3*X^2 + 4*X^4 + X^6)
lemma P_degree : P.natDegree=6 := by unfold P; compute_degree!
local notation "A" => AdjoinRoot P
local notation "mk" => AdjoinRoot.mk P
lemma frob1_aux : (mk (X:R))^5=mk (X^5) := by
  apply mk_pow_of_identity P _ _ 0 0; unfold P; ring
lemma frob1 : (mk (X:R))^(5^1)=mk (X^5) := by exact frob1_aux
lemma cop1 : IsCoprime P (X^(5^1)-X) := by
  apply coprime_of_mk_inverse P _ (1 + 4*X + X^2 + 4*X^3 + 4*X^4)
  rw [map_mul,map_sub,map_pow,frob1,←map_sub]
  have hh := mk_mul_of_identity P ((X^5)-X) (1 + 4*X + X^2 + 4*X^3 + 4*X^4) 1 (3 + 4*X^2 + 4*X^3) (- 2 - 2*X - 5*X^2 - 5*X^3 - 8*X^4 - 3*X^5 - 3*X^6 - 3*X^7) (by unfold P; ring)
  simpa only [map_one] using hh
lemma frob2_aux : (mk (X^5))^5=mk (2 + 2*X + 4*X^2 + X^3 + X^4 + 2*X^5) := by
  apply mk_pow_of_identity P _ _ (1 + X^2 + 2*X^3 + 2*X^4 + 2*X^5 + X^6 + X^7 + 4*X^9 + 4*X^10 + 4*X^12 + 2*X^13 + 2*X^14 + 3*X^15 + X^17 + X^19) (- 1 - X - 2*X^2 - 2*X^3 - 4*X^4 - 4*X^5 - 4*X^6 - 4*X^7 - 3*X^8 - 5*X^9 - 6*X^10 - 6*X^11 - 5*X^12 - 7*X^13 - 8*X^14 - 5*X^15 - 7*X^16 - 4*X^17 - 3*X^18 - 4*X^19 - X^20 - 2*X^21 - X^23); unfold P; ring
lemma frob2 : (mk (X:R))^(5^2)=mk (2 + 2*X + 4*X^2 + X^3 + X^4 + 2*X^5) := by
  rw [pow_succ,pow_mul,frob1,frob2_aux]
lemma cop2 : IsCoprime P (X^(5^2)-X) := by
  apply coprime_of_mk_inverse P _ (3 + 3*X^3 + X^4 + 2*X^5)
  rw [map_mul,map_sub,map_pow,frob2,←map_sub]
  have hh := mk_mul_of_identity P ((2 + 2*X + 4*X^2 + X^3 + X^4 + 2*X^5)-X) (3 + 3*X^3 + X^4 + 2*X^5) 1 (X + 3*X^2 + 4*X^3 + 4*X^4) (1 - 3*X^3 - 5*X^4 - X^5 - 3*X^6 - X^7 - 2*X^8) (by unfold P; ring)
  simpa only [map_one] using hh
lemma frob3_aux : (mk (2 + 2*X + 4*X^2 + X^3 + X^4 + 2*X^5))^5=mk (2 + 2*X + 4*X^2 + X^3 + 2*X^4) := by
  apply mk_pow_of_identity P _ _ (X + X^2 + X^3 + 4*X^4 + X^5 + 2*X^6 + 2*X^7 + 2*X^8 + X^9 + X^10 + 4*X^12 + 4*X^13 + X^15 + 2*X^17 + 2*X^19) (6 + 31*X + 126*X^2 + 334*X^3 + 748*X^4 + 1346*X^5 + 2155*X^6 + 3036*X^7 + 3913*X^8 + 4676*X^9 + 5120*X^10 + 5293*X^11 + 5037*X^12 + 4556*X^13 + 3882*X^14 + 3057*X^15 + 2319*X^16 + 1601*X^17 + 1068*X^18 + 673*X^19 + 351*X^20 + 199*X^21 + 104*X^22 + 30*X^23 + 16*X^24 + 6*X^25); unfold P; ring
lemma frob3 : (mk (X:R))^(5^3)=mk (2 + 2*X + 4*X^2 + X^3 + 2*X^4) := by
  rw [pow_succ,pow_mul,frob2,frob3_aux]
lemma cop3 : IsCoprime P (X^(5^3)-X) := by
  apply coprime_of_mk_inverse P _ (3 + 3*X + X^2 + X^3 + X^5)
  rw [map_mul,map_sub,map_pow,frob3,←map_sub]
  have hh := mk_mul_of_identity P ((2 + 2*X + 4*X^2 + X^3 + 2*X^4)-X) (3 + 3*X + X^2 + X^3 + X^5) 1 (3*X + X^2 + 2*X^3) (1 + X^2 + X^4 - X^5 - X^7) (by unfold P; ring)
  simpa only [map_one] using hh
lemma frob4_aux : (mk (2 + 2*X + 4*X^2 + X^3 + 2*X^4))^5=mk (2 + 4*X + 4*X^2 + 3*X^3 + 2*X^4 + 3*X^5) := by
  apply mk_pow_of_identity P _ _ (2*X + 2*X^3 + 4*X^4 + X^5 + 4*X^7 + 4*X^8 + X^10 + 2*X^12 + 2*X^14) (6 + 30*X + 126*X^2 + 333*X^3 + 764*X^4 + 1376*X^5 + 2253*X^6 + 3067*X^7 + 3880*X^8 + 4178*X^9 + 4265*X^10 + 3684*X^11 + 3085*X^12 + 2128*X^13 + 1472*X^14 + 783*X^15 + 447*X^16 + 168*X^17 + 78*X^18 + 16*X^19 + 6*X^20); unfold P; ring
lemma frob4 : (mk (X:R))^(5^4)=mk (2 + 4*X + 4*X^2 + 3*X^3 + 2*X^4 + 3*X^5) := by
  rw [pow_succ,pow_mul,frob3,frob4_aux]
lemma cop4 : IsCoprime P (X^(5^4)-X) := by
  apply coprime_of_mk_inverse P _ (2 + 3*X + 2*X^4 + X^5)
  rw [map_mul,map_sub,map_pow,frob4,←map_sub]
  have hh := mk_mul_of_identity P ((2 + 4*X + 4*X^2 + 3*X^3 + 2*X^4 + 3*X^5)-X) (2 + 3*X + 2*X^4 + X^5) 1 (1 + 3*X + 3*X^3 + 3*X^4) (X^2 - X^4 - 2*X^5 + 2*X^6 - X^7 - X^8 + X^9) (by unfold P; ring)
  simpa only [map_one] using hh
lemma frob5_aux : (mk (2 + 4*X + 4*X^2 + 3*X^3 + 2*X^4 + 3*X^5))^5=mk (4 + X + 3*X^2 + 4*X^5) := by
  apply mk_pow_of_identity P _ _ (1 + 2*X + X^2 + 2*X^3 + 4*X^4 + 3*X^5 + 3*X^6 + 4*X^7 + 4*X^8 + 4*X^9 + 3*X^10 + 4*X^12 + X^13 + 3*X^14 + 4*X^15 + 3*X^17 + 3*X^19) (5 + 62*X + 317*X^2 + 1069*X^3 + 2715*X^4 + 5621*X^5 + 9993*X^6 + 15768*X^7 + 22518*X^8 + 29390*X^9 + 35299*X^10 + 39296*X^11 + 40762*X^12 + 39477*X^13 + 35684*X^14 + 30147*X^15 + 23830*X^16 + 17582*X^17 + 12035*X^18 + 7607*X^19 + 4450*X^20 + 2365*X^21 + 1116*X^22 + 456*X^23 + 162*X^24 + 48*X^25); unfold P; ring
lemma frob5 : (mk (X:R))^(5^5)=mk (4 + X + 3*X^2 + 4*X^5) := by
  rw [pow_succ,pow_mul,frob4,frob5_aux]
lemma cop5 : IsCoprime P (X^(5^5)-X) := by
  apply coprime_of_mk_inverse P _ (3 + 2*X + 2*X^2 + 2*X^5)
  rw [map_mul,map_sub,map_pow,frob5,←map_sub]
  have hh := mk_mul_of_identity P ((4 + X + 3*X^2 + 4*X^5)-X) (3 + 2*X + 2*X^2 + 2*X^5) 1 (2 + 4*X + 3*X^2 + 3*X^4) (1 - 2*X - 2*X^2 - 3*X^3 - 4*X^4 - X^5 - 3*X^6 + 2*X^7 - 3*X^8 + X^10) (by unfold P; ring)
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
end Case6Q5K7
