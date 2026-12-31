import Case4Q5K4
import LabelCert
open Polynomial CircuitCertificate ProjectiveTiling
open scoped BigOperators
noncomputable section
set_option linter.unreachableTactic false
set_option linter.unusedTactic false
set_option linter.unnecessarySeqFocus false
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace Case4Q5K4
local instance : Fact (Nat.Prime 5) := ⟨by decide⟩
local notation "R" => (ZMod 5)[X]
local notation "E" => AdjoinRoot P
local notation "mk" => AdjoinRoot.mk P
lemma P_monic : P.Monic := by unfold P; monicity!
def bpoly : Fin 3→R := ![(2),(4*X + 2*X^2 + X^3),(4*X + X^2 + 3*X^3)]
def Cpoly : Fin 4→R := ![(3 + 2*X + 2*X^2 + X^3),(2),(4*X + 2*X^2 + X^3),(4*X + X^2 + 3*X^3)]
def bmat : Fin 3→Fin 4→ZMod 5 := ![![2,0,0,0],![0,4,2,1],![0,4,1,3]]
def Lmat : Fin 3→Fin 4→ZMod 5 := ![![3,0,0,0],![0,1,1,0],![0,3,4,0]]
lemma bdegree : ∀ i,(bpoly i).natDegree<P.natDegree := by intro i; rw [P_degree]; fin_cases i <;> simp [bpoly] <;> compute_degree!
lemma bcoeff : ∀ i (j:Fin 4),(bpoly i).coeff j=bmat i j := by intro i j; fin_cases i <;> fin_cases j <;> norm_num [bpoly,bmat,coeff_add,coeff_X_pow,coeff_X,coeff_one]
lemma bleft : ∀ i j,(∑ l,Lmat i l*(bpoly j).coeff l)=if i=j then 1 else 0 := by
  simp_rw [bcoeff]
  decide
lemma bindep : LinearIndependent (ZMod 5) (fun i=>mk (bpoly i)) := linearIndependent_mk_of_left_inverse P P_monic 3 4 bpoly Lmat bdegree bleft
lemma zsum : mk (3 + 2*X + 2*X^2 + X^3)=-(∑ i:Fin 3,mk (bpoly i)) := by
  rw [eq_neg_iff_add_eq_zero]
  have h : ((3 + 2*X + 2*X^2 + X^3):R)+(∑ i:Fin 3,bpoly i)=(5:R)*(1 + 2*X + X^2 + X^3) := by simp [bpoly,Fin.sum_univ_succ]; ring
  have hh := congrArg mk h
  have hp : (5:R)=0 := CharP.cast_eq_zero R 5
  rw [hp,zero_mul,map_zero] at hh
  simpa only [map_sum,map_add] using hh
lemma zne : mk (3 + 2*X + 2*X^2 + X^3)≠0 := by
  apply AdjoinRoot.mk_ne_zero_of_natDegree_lt P_monic
  · have h : ((3 + 2*X + 2*X^2 + X^3):R).natDegree=3 := by compute_degree!
    intro he; simp [he] at h
  · rw [P_degree]; compute_degree!
lemma sq0_1 : (mk (3 + 2*X + 2*X^2 + X^3))^2=mk (2*X^2) := by
  apply mk_pow_of_identity P _ _ (2 + X^2) (1 + 2*X + 2*X^2 + X^3 + X^4); unfold P; ring
lemma pow0_1 : (mk (3 + 2*X + 2*X^2 + X^3))^2=mk (2*X^2) := by change (mk (3 + 2*X + 2*X^2 + X^3))^(1*2)=mk (2*X^2); rw [pow_mul,pow_one,sq0_1]
lemma sq0_2 : (mk (2*X^2))^2=mk (2 + X + X^2 + 4*X^3) := by
  apply mk_pow_of_identity P _ _ (4) (- 2 - X - X^2 - 4*X^3); unfold P; ring
lemma pow0_2 : (mk (3 + 2*X + 2*X^2 + X^3))^4=mk (2 + X + X^2 + 4*X^3) := by change (mk (3 + 2*X + 2*X^2 + X^3))^(2*2)=mk (2 + X + X^2 + 4*X^3); rw [pow_mul,pow0_1,sq0_2]
lemma sq0_3 : (mk (2 + X + X^2 + 4*X^3))^2=mk (4*X + 2*X^2) := by
  apply mk_pow_of_identity P _ _ (2 + 4*X + X^2) (- 2*X - X^2 + X^3 - 2*X^4 + 3*X^6); unfold P; ring
lemma mul0_3 : mk (4*X + 2*X^2)*mk (3 + 2*X + 2*X^2 + X^3)=mk (3*X + 2*X^2) := by
  apply mk_mul_of_identity P _ _ _ (2*X) (X + 2*X^2 + 2*X^3); unfold P; ring
lemma pow0_3_even : (mk (3 + 2*X + 2*X^2 + X^3))^8=mk (4*X + 2*X^2) := by change (mk (3 + 2*X + 2*X^2 + X^3))^(4*2)=mk (4*X + 2*X^2); rw [pow_mul,pow0_2,sq0_3]
lemma pow0_3 : (mk (3 + 2*X + 2*X^2 + X^3))^9=mk (3*X + 2*X^2) := by change (mk (3 + 2*X + 2*X^2 + X^3))^(8+1)=mk (3*X + 2*X^2); rw [pow_succ,pow0_3_even,mul0_3]
lemma sq0_4 : (mk (3*X + 2*X^2))^2=mk (2 + X + X^3) := by
  apply mk_pow_of_identity P _ _ (4) (- 2 - X + X^2 - X^3); unfold P; ring
lemma mul0_4 : mk (2 + X + X^3)*mk (3 + 2*X + 2*X^2 + X^3)=mk (1 + X + X^2 + 3*X^3) := by
  apply mk_mul_of_identity P _ _ _ (3*X + X^2) (1 - 2*X^4 - X^5); unfold P; ring
lemma pow0_4_even : (mk (3 + 2*X + 2*X^2 + X^3))^18=mk (2 + X + X^3) := by change (mk (3 + 2*X + 2*X^2 + X^3))^(9*2)=mk (2 + X + X^3); rw [pow_mul,pow0_3,sq0_4]
lemma pow0_4 : (mk (3 + 2*X + 2*X^2 + X^3))^19=mk (1 + X + X^2 + 3*X^3) := by change (mk (3 + 2*X + 2*X^2 + X^3))^(18+1)=mk (1 + X + X^2 + 3*X^3); rw [pow_succ,pow0_4_even,mul0_4]
lemma sq0_5 : (mk (1 + X + X^2 + 3*X^3))^2=mk (4*X + 2*X^2 + 2*X^3) := by
  apply mk_pow_of_identity P _ _ (3 + 4*X^2) (- 1 - X - 2*X^2 - 2*X^3 - 2*X^5 + X^6); unfold P; ring
lemma mul0_5 : mk (4*X + 2*X^2 + 2*X^3)*mk (3 + 2*X + 2*X^2 + X^3)=mk (4 + 3*X + 4*X^2 + X^3) := by
  apply mk_mul_of_identity P _ _ _ (3 + 3*X + 2*X^2) (- 2 - X^4 - X^5); unfold P; ring
lemma pow0_5_even : (mk (3 + 2*X + 2*X^2 + X^3))^38=mk (4*X + 2*X^2 + 2*X^3) := by change (mk (3 + 2*X + 2*X^2 + X^3))^(19*2)=mk (4*X + 2*X^2 + 2*X^3); rw [pow_mul,pow0_4,sq0_5]
lemma pow0_5 : (mk (3 + 2*X + 2*X^2 + X^3))^39=mk (4 + 3*X + 4*X^2 + X^3) := by change (mk (3 + 2*X + 2*X^2 + X^3))^(38+1)=mk (4 + 3*X + 4*X^2 + X^3); rw [pow_succ,pow0_5_even,mul0_5]
lemma sq0_6 : (mk (4 + 3*X + 4*X^2 + X^3))^2=mk (1 + X + 2*X^3) := by
  apply mk_pow_of_identity P _ _ (4*X + X^2) (3 + 3*X + 7*X^2 + 5*X^3 + X^4); unfold P; ring
lemma pow0_6 : (mk (3 + 2*X + 2*X^2 + X^3))^78=mk (1 + X + 2*X^3) := by change (mk (3 + 2*X + 2*X^2 + X^3))^(39*2)=mk (1 + X + 2*X^3); rw [pow_mul,pow0_5,sq0_6]
lemma sq0_7 : (mk (1 + X + 2*X^3))^2=mk (3) := by
  apply mk_pow_of_identity P _ _ (4 + 4*X + 4*X^2) (- 2 - 2*X - 3*X^2 - 4*X^3 - 4*X^4 - 4*X^5); unfold P; ring
lemma pow0_7 : (mk (3 + 2*X + 2*X^2 + X^3))^156=mk (3) := by change (mk (3 + 2*X + 2*X^2 + X^3))^(78*2)=mk (3); rw [pow_mul,pow0_6,sq0_7]
lemma sq1_1 : (mk (2))^2=mk (4) := by
  apply mk_pow_of_identity P _ _ 0 0; unfold P; ring
lemma pow1_1 : (mk (2))^2=mk (4) := by change (mk (2))^(1*2)=mk (4); rw [pow_mul,pow_one,sq1_1]
lemma sq1_2 : (mk (4))^2=mk (1) := by
  apply mk_pow_of_identity P _ _ 0 (3); unfold P; ring
lemma pow1_2 : (mk (2))^4=mk (1) := by change (mk (2))^(2*2)=mk (1); rw [pow_mul,pow1_1,sq1_2]
lemma sq1_3 : (mk (1))^2=mk (1) := by
  apply mk_pow_of_identity P _ _ 0 0; unfold P; ring
lemma mul1_3 : mk (1)*mk (2)=mk (2) := by
  apply mk_mul_of_identity P _ _ _ 0 0; unfold P; ring
lemma pow1_3_even : (mk (2))^8=mk (1) := by change (mk (2))^(4*2)=mk (1); rw [pow_mul,pow1_2,sq1_3]
lemma pow1_3 : (mk (2))^9=mk (2) := by change (mk (2))^(8+1)=mk (2); rw [pow_succ,pow1_3_even,mul1_3]
lemma sq1_4 : (mk (2))^2=mk (4) := by
  apply mk_pow_of_identity P _ _ 0 0; unfold P; ring
lemma mul1_4 : mk (4)*mk (2)=mk (3) := by
  apply mk_mul_of_identity P _ _ _ 0 (1); unfold P; ring
lemma pow1_4_even : (mk (2))^18=mk (4) := by change (mk (2))^(9*2)=mk (4); rw [pow_mul,pow1_3,sq1_4]
lemma pow1_4 : (mk (2))^19=mk (3) := by change (mk (2))^(18+1)=mk (3); rw [pow_succ,pow1_4_even,mul1_4]
lemma sq1_5 : (mk (3))^2=mk (4) := by
  apply mk_pow_of_identity P _ _ 0 (1); unfold P; ring
lemma mul1_5 : mk (4)*mk (2)=mk (3) := by
  apply mk_mul_of_identity P _ _ _ 0 (1); unfold P; ring
lemma pow1_5_even : (mk (2))^38=mk (4) := by change (mk (2))^(19*2)=mk (4); rw [pow_mul,pow1_4,sq1_5]
lemma pow1_5 : (mk (2))^39=mk (3) := by change (mk (2))^(38+1)=mk (3); rw [pow_succ,pow1_5_even,mul1_5]
lemma sq1_6 : (mk (3))^2=mk (4) := by
  apply mk_pow_of_identity P _ _ 0 (1); unfold P; ring
lemma pow1_6 : (mk (2))^78=mk (4) := by change (mk (2))^(39*2)=mk (4); rw [pow_mul,pow1_5,sq1_6]
lemma sq1_7 : (mk (4))^2=mk (1) := by
  apply mk_pow_of_identity P _ _ 0 (3); unfold P; ring
lemma pow1_7 : (mk (2))^156=mk (1) := by change (mk (2))^(78*2)=mk (1); rw [pow_mul,pow1_6,sq1_7]
lemma sq2_1 : (mk (4*X + 2*X^2 + X^3))^2=mk (3 + 4*X + 3*X^2 + X^3) := by
  apply mk_pow_of_identity P _ _ (1 + X^2) (- 1 - X + 2*X^2 + 2*X^3 + 2*X^4); unfold P; ring
lemma pow2_1 : (mk (4*X + 2*X^2 + X^3))^2=mk (3 + 4*X + 3*X^2 + X^3) := by change (mk (4*X + 2*X^2 + X^3))^(1*2)=mk (3 + 4*X + 3*X^2 + X^3); rw [pow_mul,pow_one,sq2_1]
lemma sq2_2 : (mk (3 + 4*X + 3*X^2 + X^3))^2=mk (3 + 2*X + 2*X^2) := by
  apply mk_pow_of_identity P _ _ (3 + 2*X + X^2) (3*X + 5*X^2 + 3*X^3 + X^4); unfold P; ring
lemma pow2_2 : (mk (4*X + 2*X^2 + X^3))^4=mk (3 + 2*X + 2*X^2) := by change (mk (4*X + 2*X^2 + X^3))^(2*2)=mk (3 + 2*X + 2*X^2); rw [pow_mul,pow2_1,sq2_2]
lemma sq2_3 : (mk (3 + 2*X + 2*X^2))^2=mk (1 + 3*X + 2*X^2 + 2*X^3) := by
  apply mk_pow_of_identity P _ _ (4) (X + 2*X^2 - 2*X^3); unfold P; ring
lemma mul2_3 : mk (1 + 3*X + 2*X^2 + 2*X^3)*mk (4*X + 2*X^2 + X^3)=mk (3 + 2*X + X^2 + X^3) := by
  apply mk_mul_of_identity P _ _ _ (1 + 3*X + 2*X^2) (- 1 - X + X^2 + X^3 - X^5); unfold P; ring
lemma pow2_3_even : (mk (4*X + 2*X^2 + X^3))^8=mk (1 + 3*X + 2*X^2 + 2*X^3) := by change (mk (4*X + 2*X^2 + X^3))^(4*2)=mk (1 + 3*X + 2*X^2 + 2*X^3); rw [pow_mul,pow2_2,sq2_3]
lemma pow2_3 : (mk (4*X + 2*X^2 + X^3))^9=mk (3 + 2*X + X^2 + X^3) := by change (mk (4*X + 2*X^2 + X^3))^(8+1)=mk (3 + 2*X + X^2 + X^3); rw [pow_succ,pow2_3_even,mul2_3]
lemma sq2_4 : (mk (3 + 2*X + X^2 + X^3))^2=mk (4*X + 3*X^2 + 3*X^3) := by
  apply mk_pow_of_identity P _ _ (2 + 3*X + X^2) (1 - X^3 - 2*X^4 - X^5); unfold P; ring
lemma mul2_4 : mk (4*X + 3*X^2 + 3*X^3)*mk (4*X + 2*X^2 + X^3)=mk (3 + 2*X^2 + X^3) := by
  apply mk_mul_of_identity P _ _ _ (1 + 2*X + 3*X^2) (- 1 - X + X^2 + 2*X^3 + 2*X^4 - X^5); unfold P; ring
lemma pow2_4_even : (mk (4*X + 2*X^2 + X^3))^18=mk (4*X + 3*X^2 + 3*X^3) := by change (mk (4*X + 2*X^2 + X^3))^(9*2)=mk (4*X + 3*X^2 + 3*X^3); rw [pow_mul,pow2_3,sq2_4]
lemma pow2_4 : (mk (4*X + 2*X^2 + X^3))^19=mk (3 + 2*X^2 + X^3) := by change (mk (4*X + 2*X^2 + X^3))^(18+1)=mk (3 + 2*X^2 + X^3); rw [pow_succ,pow2_4_even,mul2_4]
lemma sq2_5 : (mk (3 + 2*X^2 + X^3))^2=mk (3 + 2*X + 2*X^2 + 3*X^3) := by
  apply mk_pow_of_identity P _ _ (3 + X^2) (- X + X^2 - 2*X^3); unfold P; ring
lemma mul2_5 : mk (3 + 2*X + 2*X^2 + 3*X^3)*mk (4*X + 2*X^2 + X^3)=mk (3 + 4*X + X^2 + 2*X^3) := by
  apply mk_mul_of_identity P _ _ _ (1 + X + 3*X^2) (- 1 + X + X^2 + X^3 + 2*X^4 - X^5); unfold P; ring
lemma pow2_5_even : (mk (4*X + 2*X^2 + X^3))^38=mk (3 + 2*X + 2*X^2 + 3*X^3) := by change (mk (4*X + 2*X^2 + X^3))^(19*2)=mk (3 + 2*X + 2*X^2 + 3*X^3); rw [pow_mul,pow2_4,sq2_5]
lemma pow2_5 : (mk (4*X + 2*X^2 + X^3))^39=mk (3 + 4*X + X^2 + 2*X^3) := by change (mk (4*X + 2*X^2 + X^3))^(38+1)=mk (3 + 4*X + X^2 + 2*X^3); rw [pow_succ,pow2_5_even,mul2_5]
lemma sq2_6 : (mk (3 + 4*X + X^2 + 2*X^3))^2=mk (2 + 2*X + 4*X^3) := by
  apply mk_pow_of_identity P _ _ (1 + 3*X + 4*X^2) (1 + 3*X + 2*X^2 + X^3 - 3*X^5); unfold P; ring
lemma pow2_6 : (mk (4*X + 2*X^2 + X^3))^78=mk (2 + 2*X + 4*X^3) := by change (mk (4*X + 2*X^2 + X^3))^(39*2)=mk (2 + 2*X + 4*X^3); rw [pow_mul,pow2_5,sq2_6]
lemma sq2_7 : (mk (2 + 2*X + 4*X^3))^2=mk (2) := by
  apply mk_pow_of_identity P _ _ (1 + X + X^2) (X + 2*X^3 + 2*X^4 - X^5 + 3*X^6); unfold P; ring
lemma pow2_7 : (mk (4*X + 2*X^2 + X^3))^156=mk (2) := by change (mk (4*X + 2*X^2 + X^3))^(78*2)=mk (2); rw [pow_mul,pow2_6,sq2_7]
lemma sq3_1 : (mk (4*X + X^2 + 3*X^3))^2=mk (3 + 4*X + 2*X^2) := by
  apply mk_pow_of_identity P _ _ (1 + 4*X^2) (- 1 - X + X^2 + 4*X^4 - 2*X^5 + X^6); unfold P; ring
lemma pow3_1 : (mk (4*X + X^2 + 3*X^3))^2=mk (3 + 4*X + 2*X^2) := by change (mk (4*X + X^2 + 3*X^3))^(1*2)=mk (3 + 4*X + 2*X^2); rw [pow_mul,pow_one,sq3_1]
lemma sq3_2 : (mk (3 + 4*X + 2*X^2))^2=mk (1 + 4*X^2) := by
  apply mk_pow_of_identity P _ _ (4) (4*X + 4*X^2); unfold P; ring
lemma pow3_2 : (mk (4*X + X^2 + 3*X^3))^4=mk (1 + 4*X^2) := by change (mk (4*X + X^2 + 3*X^3))^(2*2)=mk (1 + 4*X^2); rw [pow_mul,pow3_1,sq3_2]
lemma sq3_3 : (mk (1 + 4*X^2))^2=mk (4 + 4*X + 2*X^2 + X^3) := by
  apply mk_pow_of_identity P _ _ (1) (- 1 - X + X^2 - X^3 + 3*X^4); unfold P; ring
lemma mul3_3 : mk (4 + 4*X + 2*X^2 + X^3)*mk (4*X + X^2 + 3*X^3)=mk (X + 4*X^2 + X^3) := by
  apply mk_mul_of_identity P _ _ _ (3*X^2) (3*X + 2*X^2 + 4*X^3 + 3*X^4 - X^5); unfold P; ring
lemma pow3_3_even : (mk (4*X + X^2 + 3*X^3))^8=mk (4 + 4*X + 2*X^2 + X^3) := by change (mk (4*X + X^2 + 3*X^3))^(4*2)=mk (4 + 4*X + 2*X^2 + X^3); rw [pow_mul,pow3_2,sq3_3]
lemma pow3_3 : (mk (4*X + X^2 + 3*X^3))^9=mk (X + 4*X^2 + X^3) := by change (mk (4*X + X^2 + 3*X^3))^(8+1)=mk (X + 4*X^2 + X^3); rw [pow_succ,pow3_3_even,mul3_3]
lemma sq3_4 : (mk (X + 4*X^2 + X^3))^2=mk (3 + X + 4*X^2 + 4*X^3) := by
  apply mk_pow_of_identity P _ _ (1 + 4*X + X^2) (- 1 - 2*X - 2*X^2 - X^3); unfold P; ring
lemma mul3_4 : mk (3 + X + 4*X^2 + 4*X^3)*mk (4*X + X^2 + 3*X^3)=mk (2 + 2*X + X^2) := by
  apply mk_mul_of_identity P _ _ _ (4 + 3*X + 2*X^2) (- 2 - X^2 + X^3 + X^4 + X^5 + 2*X^6); unfold P; ring
lemma pow3_4_even : (mk (4*X + X^2 + 3*X^3))^18=mk (3 + X + 4*X^2 + 4*X^3) := by change (mk (4*X + X^2 + 3*X^3))^(9*2)=mk (3 + X + 4*X^2 + 4*X^3); rw [pow_mul,pow3_3,sq3_4]
lemma pow3_4 : (mk (4*X + X^2 + 3*X^3))^19=mk (2 + 2*X + X^2) := by change (mk (4*X + X^2 + 3*X^3))^(18+1)=mk (2 + 2*X + X^2); rw [pow_succ,pow3_4_even,mul3_4]
lemma sq3_5 : (mk (2 + 2*X + X^2))^2=mk (2 + 2*X + 2*X^2) := by
  apply mk_pow_of_identity P _ _ (1) (X + X^2); unfold P; ring
lemma mul3_5 : mk (2 + 2*X + 2*X^2)*mk (4*X + X^2 + 3*X^3)=mk (2 + 2*X + 4*X^3) := by
  apply mk_mul_of_identity P _ _ _ (4 + X) (- 2 + X^2 - X^3 + X^5); unfold P; ring
lemma pow3_5_even : (mk (4*X + X^2 + 3*X^3))^38=mk (2 + 2*X + 2*X^2) := by change (mk (4*X + X^2 + 3*X^3))^(19*2)=mk (2 + 2*X + 2*X^2); rw [pow_mul,pow3_4,sq3_5]
lemma pow3_5 : (mk (4*X + X^2 + 3*X^3))^39=mk (2 + 2*X + 4*X^3) := by change (mk (4*X + X^2 + 3*X^3))^(38+1)=mk (2 + 2*X + 4*X^3); rw [pow_succ,pow3_5_even,mul3_5]
lemma sq3_6 : (mk (2 + 2*X + 4*X^3))^2=mk (2) := by
  apply mk_pow_of_identity P _ _ (1 + X + X^2) (X + 2*X^3 + 2*X^4 - X^5 + 3*X^6); unfold P; ring
lemma pow3_6 : (mk (4*X + X^2 + 3*X^3))^78=mk (2) := by change (mk (4*X + X^2 + 3*X^3))^(39*2)=mk (2); rw [pow_mul,pow3_5,sq3_6]
lemma sq3_7 : (mk (2))^2=mk (4) := by
  apply mk_pow_of_identity P _ _ 0 0; unfold P; ring
lemma pow3_7 : (mk (4*X + X^2 + 3*X^3))^156=mk (4) := by change (mk (4*X + X^2 + 3*X^3))^(78*2)=mk (4); rw [pow_mul,pow3_6,sq3_7]
def Rpoly : Fin 4→R := ![(3),(1),(2),(4)]
def Rmat : Fin 4→Fin 4→ZMod 5 := ![![3,0,0,0],![1,0,0,0],![2,0,0,0],![4,0,0,0]]
lemma rdegree : ∀ i,(Rpoly i).natDegree<P.natDegree := by intro i; rw [P_degree]; fin_cases i <;> simp [Rpoly] <;> compute_degree!
lemma rcoeff : ∀ i (j:Fin 4),(Rpoly i).coeff j=Rmat i j := by intro i j; fin_cases i <;> fin_cases j <;> norm_num [Rpoly,Rmat,coeff_add,coeff_X_pow,coeff_X,coeff_one]
lemma label_inj : Function.Injective (fun i=>mk (Rpoly i)) := mk_labels_injective P P_monic 4 4 Rpoly rdegree Rmat rcoeff (by decide)
lemma power_label : ∀ i:Fin 4,(mk (Cpoly i))^156=mk (Rpoly i) := by
  intro i
  fin_cases i
  · exact pow0_7
  · exact pow1_7
  · exact pow2_7
  · exact pow3_7
lemma hc_cons : ∀ i:Fin 4, (mk (Cpoly i))=@Fin.cons 3 (fun _=>E) (mk (3 + 2*X + 2*X^2 + X^3)) (fun i=>mk (bpoly i)) i := by intro i; fin_cases i <;> rfl
lemma hinj : Function.Injective (fun i:Fin 4=>(@Fin.cons 3 (fun _=>E) (mk (3 + 2*X + 2*X^2 + X^3)) (fun i=>mk (bpoly i)) i)^(156)) := by
  intro i j h; apply label_inj; change mk (Rpoly i)=mk (Rpoly j); rw [←power_label i,←power_label j,hc_cons,hc_cons]; exact h
theorem case_partition {K F:Type*} [Field K] [Field F] [Algebra K F] [Fintype K] [Fintype F]
    [Module (ZMod 5) K] [Module (ZMod 5) F] [IsScalarTower (ZMod 5) K K] [IsScalarTower (ZMod 5) K F]
    (hK:Fintype.card K=5) (hF:Fintype.card F=625) : hasProjectiveCircuitPartition K F 4 := by
  exact prime_witness_partition (K:=K) (F:=F) P P_irreducible hK (by norm_num [P_degree,hF]) 1 156 (by decide)
    (by norm_num [hF]) (by rw [hK]; decide) _ bindep _ zsum zne hinj
#print axioms case_partition
end Case4Q5K4
