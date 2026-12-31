import CertMod
open Polynomial CircuitCertificate
set_option linter.unusedSimpArgs false
set_option linter.unusedTactic false
noncomputable section
namespace Case4Q2K5
local instance : Fact (Nat.Prime 2) := ⟨by decide⟩
local notation "R" => (ZMod 2)[X]
def P : R := (1 + X + X^4)
lemma P_degree : P.natDegree=4 := by unfold P; compute_degree!
local notation "A" => AdjoinRoot P
local notation "mk" => AdjoinRoot.mk P
lemma frob1_aux : (mk (X:R))^2=mk (X^2) := by
  apply mk_pow_of_identity P _ _ 0 0; unfold P; ring
lemma frob1 : (mk (X:R))^(2^1)=mk (X^2) := by exact frob1_aux
lemma cop1 : IsCoprime P (X^(2^1)-X) := by
  apply coprime_of_mk_inverse P _ (1 + X + X^2)
  rw [map_mul,map_sub,map_pow,frob1,←map_sub]
  have hh := mk_mul_of_identity P ((X^2)-X) (1 + X + X^2) 1 (1) (- 1 - X) (by unfold P; ring)
  simpa only [map_one] using hh
lemma frob2_aux : (mk (X^2))^2=mk (1 + X) := by
  apply mk_pow_of_identity P _ _ (1) (- 1 - X); unfold P; ring
lemma frob2 : (mk (X:R))^(2^2)=mk (1 + X) := by
  rw [pow_succ,pow_mul,frob1,frob2_aux]
lemma cop2 : IsCoprime P (X^(2^2)-X) := by
  apply coprime_of_mk_inverse P _ (1)
  rw [map_mul,map_sub,map_pow,frob2,←map_sub]
  have hh := mk_mul_of_identity P ((1 + X)-X) (1) 1 0 0 (by unfold P; ring)
  simpa only [map_one] using hh
lemma frob3_aux : (mk (1 + X))^2=mk (1 + X^2) := by
  apply mk_pow_of_identity P _ _ 0 (X); unfold P; ring
lemma frob3 : (mk (X:R))^(2^3)=mk (1 + X^2) := by
  rw [pow_succ,pow_mul,frob2,frob3_aux]
lemma cop3 : IsCoprime P (X^(2^3)-X) := by
  apply coprime_of_mk_inverse P _ (X + X^2)
  rw [map_mul,map_sub,map_pow,frob3,←map_sub]
  have hh := mk_mul_of_identity P ((1 + X^2)-X) (X + X^2) 1 (1) (- 1) (by unfold P; ring)
  simpa only [map_one] using hh
theorem P_irreducible : Irreducible P := by
  apply irred_of_coprime_small P (by rw [P_degree]; decide)
  intro e he he2
  rw [P_degree] at he2
  interval_cases e
  · exact cop1
  · exact cop2
  · exact cop3
#print axioms P_irreducible
end Case4Q2K5
