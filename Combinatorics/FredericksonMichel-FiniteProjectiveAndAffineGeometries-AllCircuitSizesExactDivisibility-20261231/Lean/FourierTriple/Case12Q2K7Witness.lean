import Case12Q2K7
import LabelCert
open Polynomial CircuitCertificate ProjectiveTiling
open scoped BigOperators
noncomputable section
set_option linter.unreachableTactic false
set_option linter.unusedTactic false
set_option linter.unnecessarySeqFocus false
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace Case12Q2K7
local instance : Fact (Nat.Prime 2) := ⟨by decide⟩
local notation "R" => (ZMod 2)[X]
local notation "E" => AdjoinRoot P
local notation "mk" => AdjoinRoot.mk P
lemma P_monic : P.Monic := by unfold P; monicity!
def bpoly : Fin 6→R := ![(1 + X + X^3 + X^4 + X^5 + X^6 + X^7 + X^9 + X^10 + X^11),(X + X^2 + X^4 + X^7 + X^8 + X^10 + X^11),(X + X^2 + X^4 + X^5 + X^8 + X^9 + X^11),(X + X^3 + X^4),(X + X^2 + X^3 + X^7 + X^8 + X^10 + X^11),(X^2 + X^3 + X^7 + X^11)]
def Cpoly : Fin 7→R := ![(1 + X + X^6 + X^8 + X^10 + X^11),(1 + X + X^3 + X^4 + X^5 + X^6 + X^7 + X^9 + X^10 + X^11),(X + X^2 + X^4 + X^7 + X^8 + X^10 + X^11),(X + X^2 + X^4 + X^5 + X^8 + X^9 + X^11),(X + X^3 + X^4),(X + X^2 + X^3 + X^7 + X^8 + X^10 + X^11),(X^2 + X^3 + X^7 + X^11)]
def bmat : Fin 6→Fin 12→ZMod 2 := ![![1,1,0,1,1,1,1,1,0,1,1,1],![0,1,1,0,1,0,0,1,1,0,1,1],![0,1,1,0,1,1,0,0,1,1,0,1],![0,1,0,1,1,0,0,0,0,0,0,0],![0,1,1,1,0,0,0,1,1,0,1,1],![0,0,1,1,0,0,0,1,0,0,0,1]]
def Lmat : Fin 6→Fin 12→ZMod 2 := ![![1,0,0,0,0,0,0,0,0,0,0,0],![1,1,1,1,0,1,0,0,1,0,0,0],![1,0,0,0,0,1,0,0,0,0,0,0],![1,1,0,0,0,0,0,0,1,0,0,0],![0,1,1,1,0,0,0,0,0,0,0,0],![0,0,1,0,0,0,0,0,1,0,0,0]]
lemma bdegree : ∀ i,(bpoly i).natDegree<P.natDegree := by intro i; rw [P_degree]; fin_cases i <;> simp [bpoly] <;> compute_degree!
lemma bcoeff : ∀ i (j:Fin 12),(bpoly i).coeff j=bmat i j := by intro i j; fin_cases i <;> fin_cases j <;> norm_num [bpoly,bmat,coeff_add,coeff_X_pow,coeff_X,coeff_one]
lemma bleft : ∀ i j,(∑ l,Lmat i l*(bpoly j).coeff l)=if i=j then 1 else 0 := by
  simp_rw [bcoeff]
  decide
lemma bindep : LinearIndependent (ZMod 2) (fun i=>mk (bpoly i)) := linearIndependent_mk_of_left_inverse P P_monic 6 12 bpoly Lmat bdegree bleft
lemma zsum : mk (1 + X + X^6 + X^8 + X^10 + X^11)=-(∑ i:Fin 6,mk (bpoly i)) := by
  rw [eq_neg_iff_add_eq_zero]
  have h : ((1 + X + X^6 + X^8 + X^10 + X^11):R)+(∑ i:Fin 6,bpoly i)=(2:R)*(1 + 3*X + 2*X^2 + 2*X^3 + 2*X^4 + X^5 + X^6 + 2*X^7 + 2*X^8 + X^9 + 2*X^10 + 3*X^11) := by simp [bpoly,Fin.sum_univ_succ]; ring
  have hh := congrArg mk h
  have hp : (2:R)=0 := CharP.cast_eq_zero R 2
  rw [hp,zero_mul,map_zero] at hh
  simpa only [map_sum,map_add] using hh
lemma zne : mk (1 + X + X^6 + X^8 + X^10 + X^11)≠0 := by
  apply AdjoinRoot.mk_ne_zero_of_natDegree_lt P_monic
  · have h : ((1 + X + X^6 + X^8 + X^10 + X^11):R).natDegree=11 := by compute_degree!
    intro he; simp [he] at h
  · rw [P_degree]; compute_degree!
lemma sq0_1 : (mk (1 + X + X^6 + X^8 + X^10 + X^11))^2=mk (1 + X + X^2 + X^4 + X^5 + X^6 + X^8 + X^10) := by
  apply mk_pow_of_identity P _ _ (X + X^4 + X^9 + X^10) (- X^4 - X^5 + X^7 + 2*X^11 + X^12 - X^13 - X^15 + X^16 + X^17 + X^18 + X^19); unfold P; ring
lemma pow0_1 : (mk (1 + X + X^6 + X^8 + X^10 + X^11))^2=mk (1 + X + X^2 + X^4 + X^5 + X^6 + X^8 + X^10) := by change (mk (1 + X + X^6 + X^8 + X^10 + X^11))^(1*2)=mk (1 + X + X^2 + X^4 + X^5 + X^6 + X^8 + X^10); rw [pow_mul,pow_one,sq0_1]
lemma sq0_2 : (mk (1 + X + X^2 + X^4 + X^5 + X^6 + X^8 + X^10))^2=mk (1 + X + X^2 + X^4 + X^7 + X^9 + X^10) := by
  apply mk_pow_of_identity P _ _ (X + X^5 + X^6 + X^7 + X^8) (X^2 + X^3 + X^4 + X^5 + 2*X^6 + X^7 + 2*X^8 + X^9 + 2*X^10 + X^11 + X^12 + 2*X^14 + X^15 + X^16 - X^17 - X^19); unfold P; ring
lemma pow0_2 : (mk (1 + X + X^6 + X^8 + X^10 + X^11))^4=mk (1 + X + X^2 + X^4 + X^7 + X^9 + X^10) := by change (mk (1 + X + X^6 + X^8 + X^10 + X^11))^(2*2)=mk (1 + X + X^2 + X^4 + X^7 + X^9 + X^10); rw [pow_mul,pow0_1,sq0_2]
lemma sq0_3 : (mk (1 + X + X^2 + X^4 + X^7 + X^9 + X^10))^2=mk (1 + X^4 + X^6 + X^11) := by
  apply mk_pow_of_identity P _ _ (X^2 + X^7 + X^8) (X + X^2 + X^3 + X^4 + X^5 + X^8 + 2*X^9 + 2*X^10 + 2*X^11 + X^14 + X^16 + X^17); unfold P; ring
lemma mul0_3 : mk (1 + X^4 + X^6 + X^11)*mk (1 + X + X^6 + X^8 + X^10 + X^11)=mk (X^2 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11) := by
  apply mk_mul_of_identity P _ _ _ (1 + X + X^2 + X^5 + X^6 + X^7 + X^10) (- X^2 - X^5 - X^6 - X^7 - X^9 - X^10 - X^11 - X^13 - X^18); unfold P; ring
lemma pow0_3_even : (mk (1 + X + X^6 + X^8 + X^10 + X^11))^8=mk (1 + X^4 + X^6 + X^11) := by change (mk (1 + X + X^6 + X^8 + X^10 + X^11))^(4*2)=mk (1 + X^4 + X^6 + X^11); rw [pow_mul,pow0_2,sq0_3]
lemma pow0_3 : (mk (1 + X + X^6 + X^8 + X^10 + X^11))^9=mk (X^2 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11) := by change (mk (1 + X + X^6 + X^8 + X^10 + X^11))^(8+1)=mk (X^2 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11); rw [pow_succ,pow0_3_even,mul0_3]
lemma sq0_4 : (mk (X^2 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11))^2=mk (X + X^3 + X^4 + X^7 + X^8 + X^10 + X^11) := by
  apply mk_pow_of_identity P _ _ (X + X^3 + X^5 + X^6 + X^9 + X^10) (- X - X^3 - X^5 - X^6 - X^7 - X^10 + X^12 + X^13 + X^15 + 2*X^16 + 2*X^17 + 2*X^18 + 2*X^19 + X^20); unfold P; ring
lemma pow0_4 : (mk (1 + X + X^6 + X^8 + X^10 + X^11))^18=mk (X + X^3 + X^4 + X^7 + X^8 + X^10 + X^11) := by change (mk (1 + X + X^6 + X^8 + X^10 + X^11))^(9*2)=mk (X + X^3 + X^4 + X^7 + X^8 + X^10 + X^11); rw [pow_mul,pow0_3,sq0_4]
lemma sq0_5 : (mk (X + X^3 + X^4 + X^7 + X^8 + X^10 + X^11))^2=mk (X^4 + X^7 + X^10) := by
  apply mk_pow_of_identity P _ _ (X^2 + X^4 + X^9 + X^10) (X^5 + X^8 + 3*X^11 + 2*X^12 + X^14 + X^15 + X^17 + 2*X^18 + X^19); unfold P; ring
lemma pow0_5 : (mk (1 + X + X^6 + X^8 + X^10 + X^11))^36=mk (X^4 + X^7 + X^10) := by change (mk (1 + X + X^6 + X^8 + X^10 + X^11))^(18*2)=mk (X^4 + X^7 + X^10); rw [pow_mul,pow0_4,sq0_5]
lemma sq0_6 : (mk (X^4 + X^7 + X^10))^2=mk (1 + X + X^3 + X^5 + X^11) := by
  apply mk_pow_of_identity P _ _ (1 + X + X^3 + X^4 + X^5 + X^6 + X^7 + X^8) (- 1 - X - X^3 - X^4 - 2*X^5 - X^6 - X^7 - X^8 - X^9 - X^10 - X^11 - 2*X^12 - X^13 + X^14 - X^15 - X^16 - X^18 - X^19); unfold P; ring
lemma mul0_6 : mk (1 + X + X^3 + X^5 + X^11)*mk (1 + X + X^6 + X^8 + X^10 + X^11)=mk (1 + X + X^6 + X^8 + X^9 + X^10 + X^11) := by
  apply mk_mul_of_identity P _ _ _ (X + X^2 + X^3 + X^4 + X^6 + X^7 + X^10) (- X^6 - X^7 - X^8 - X^10 + X^11 - X^14 - X^15 - X^18); unfold P; ring
lemma pow0_6_even : (mk (1 + X + X^6 + X^8 + X^10 + X^11))^72=mk (1 + X + X^3 + X^5 + X^11) := by change (mk (1 + X + X^6 + X^8 + X^10 + X^11))^(36*2)=mk (1 + X + X^3 + X^5 + X^11); rw [pow_mul,pow0_5,sq0_6]
lemma pow0_6 : (mk (1 + X + X^6 + X^8 + X^10 + X^11))^73=mk (1 + X + X^6 + X^8 + X^9 + X^10 + X^11) := by change (mk (1 + X + X^6 + X^8 + X^10 + X^11))^(72+1)=mk (1 + X + X^6 + X^8 + X^9 + X^10 + X^11); rw [pow_succ,pow0_6_even,mul0_6]
lemma sq0_7 : (mk (1 + X + X^6 + X^8 + X^9 + X^10 + X^11))^2=mk (X^3 + X^4 + X^8 + X^10) := by
  apply mk_pow_of_identity P _ _ (1 + X^2 + X^3 + X^5 + X^6 + X^9 + X^10) (X - X^3 - X^4 - X^5 + X^9 + X^11 + X^12 - X^13 - X^14 + X^16 + X^17 + X^18 + 2*X^19 + X^20); unfold P; ring
lemma pow0_7 : (mk (1 + X + X^6 + X^8 + X^10 + X^11))^146=mk (X^3 + X^4 + X^8 + X^10) := by change (mk (1 + X + X^6 + X^8 + X^10 + X^11))^(73*2)=mk (X^3 + X^4 + X^8 + X^10); rw [pow_mul,pow0_6,sq0_7]
lemma sq0_8 : (mk (X^3 + X^4 + X^8 + X^10))^2=mk (1 + X + X^4 + X^5 + X^6 + X^7 + X^9 + X^11) := by
  apply mk_pow_of_identity P _ _ (1 + X + X^5 + X^6 + X^7 + X^8) (- 1 - X - X^4 - 2*X^5 - X^6 - X^9 - X^10 - X^11 - X^12 + X^14 - X^17 - X^19); unfold P; ring
lemma pow0_8 : (mk (1 + X + X^6 + X^8 + X^10 + X^11))^292=mk (1 + X + X^4 + X^5 + X^6 + X^7 + X^9 + X^11) := by change (mk (1 + X + X^6 + X^8 + X^10 + X^11))^(146*2)=mk (1 + X + X^4 + X^5 + X^6 + X^7 + X^9 + X^11); rw [pow_mul,pow0_7,sq0_8]
lemma sq0_9 : (mk (1 + X + X^4 + X^5 + X^6 + X^7 + X^9 + X^11))^2=mk (X^2 + X^3 + X^4 + X^5 + X^8 + X^9) := by
  apply mk_pow_of_identity P _ _ (1 + X^3 + X^7 + X^8 + X^9 + X^10) (X - X^3 + X^5 + 2*X^6 + X^7 + X^9 + 2*X^10 + 2*X^11 + X^12 + X^13 + X^15 + 2*X^16 + X^17 + X^18 - X^19 - X^21); unfold P; ring
lemma mul0_9 : mk (X^2 + X^3 + X^4 + X^5 + X^8 + X^9)*mk (1 + X + X^6 + X^8 + X^10 + X^11)=mk (1 + X + X^5 + X^6 + X^9) := by
  apply mk_mul_of_identity P _ _ _ (1 + X + X^2 + X^4 + X^5 + X^7 + X^8) (- 1 - X + X^3 - X^5 - X^6 - X^7 + X^10 - X^12 + X^14 + X^15); unfold P; ring
lemma pow0_9_even : (mk (1 + X + X^6 + X^8 + X^10 + X^11))^584=mk (X^2 + X^3 + X^4 + X^5 + X^8 + X^9) := by change (mk (1 + X + X^6 + X^8 + X^10 + X^11))^(292*2)=mk (X^2 + X^3 + X^4 + X^5 + X^8 + X^9); rw [pow_mul,pow0_8,sq0_9]
lemma pow0_9 : (mk (1 + X + X^6 + X^8 + X^10 + X^11))^585=mk (1 + X + X^5 + X^6 + X^9) := by change (mk (1 + X + X^6 + X^8 + X^10 + X^11))^(584+1)=mk (1 + X + X^5 + X^6 + X^9); rw [pow_succ,pow0_9_even,mul0_9]
lemma sq1_1 : (mk (1 + X + X^3 + X^4 + X^5 + X^6 + X^7 + X^9 + X^10 + X^11))^2=mk (X^6 + X^7 + X^9) := by
  apply mk_pow_of_identity P _ _ (1 + X^2 + X^4 + X^5 + X^6 + X^9 + X^10) (X + X^3 + X^4 + X^5 + X^6 + 2*X^7 + 2*X^8 + X^9 + 3*X^10 + 3*X^11 + 3*X^12 + 2*X^13 + 2*X^14 + 2*X^15 + 2*X^16 + X^17 + X^18 + X^19 + X^20); unfold P; ring
lemma pow1_1 : (mk (1 + X + X^3 + X^4 + X^5 + X^6 + X^7 + X^9 + X^10 + X^11))^2=mk (X^6 + X^7 + X^9) := by change (mk (1 + X + X^3 + X^4 + X^5 + X^6 + X^7 + X^9 + X^10 + X^11))^(1*2)=mk (X^6 + X^7 + X^9); rw [pow_mul,pow_one,sq1_1]
lemma sq1_2 : (mk (X^6 + X^7 + X^9))^2=mk (1 + X^3 + X^6 + X^7) := by
  apply mk_pow_of_identity P _ _ (1 + X^3 + X^4 + X^5 + X^6) (- 1 - X^3 - X^4 - X^5 - X^6 - X^7 - X^8 - X^9 - X^10 - X^11 + X^13 - X^17); unfold P; ring
lemma pow1_2 : (mk (1 + X + X^3 + X^4 + X^5 + X^6 + X^7 + X^9 + X^10 + X^11))^4=mk (1 + X^3 + X^6 + X^7) := by change (mk (1 + X + X^3 + X^4 + X^5 + X^6 + X^7 + X^9 + X^10 + X^11))^(2*2)=mk (1 + X^3 + X^6 + X^7); rw [pow_mul,pow1_1,sq1_2]
lemma sq1_3 : (mk (1 + X^3 + X^6 + X^7))^2=mk (1 + X + X^2 + X^5 + X^6 + X^7) := by
  apply mk_pow_of_identity P _ _ (X + X^2) (- X - X^2 + X^3 - X^5 + X^9 + X^10); unfold P; ring
lemma mul1_3 : mk (1 + X + X^2 + X^5 + X^6 + X^7)*mk (1 + X + X^3 + X^4 + X^5 + X^6 + X^7 + X^9 + X^10 + X^11)=mk (1 + X + X^6 + X^7 + X^9 + X^10 + X^11) := by
  apply mk_mul_of_identity P _ _ _ (X + X^5 + X^6) (X^2 + X^3 + X^4 + X^5 + X^6 + 2*X^7 + 2*X^8 + X^9 + X^10 + 2*X^11 + 2*X^12 + X^13 + X^14 + X^15 + X^16); unfold P; ring
lemma pow1_3_even : (mk (1 + X + X^3 + X^4 + X^5 + X^6 + X^7 + X^9 + X^10 + X^11))^8=mk (1 + X + X^2 + X^5 + X^6 + X^7) := by change (mk (1 + X + X^3 + X^4 + X^5 + X^6 + X^7 + X^9 + X^10 + X^11))^(4*2)=mk (1 + X + X^2 + X^5 + X^6 + X^7); rw [pow_mul,pow1_2,sq1_3]
lemma pow1_3 : (mk (1 + X + X^3 + X^4 + X^5 + X^6 + X^7 + X^9 + X^10 + X^11))^9=mk (1 + X + X^6 + X^7 + X^9 + X^10 + X^11) := by change (mk (1 + X + X^3 + X^4 + X^5 + X^6 + X^7 + X^9 + X^10 + X^11))^(8+1)=mk (1 + X + X^6 + X^7 + X^9 + X^10 + X^11); rw [pow_succ,pow1_3_even,mul1_3]
lemma sq1_4 : (mk (1 + X + X^6 + X^7 + X^9 + X^10 + X^11))^2=mk (X^7 + X^8 + X^9 + X^10) := by
  apply mk_pow_of_identity P _ _ (1 + X^2 + X^4 + X^5 + X^6 + X^9 + X^10) (X - X^4 - X^5 + X^7 - X^9 + X^11 + X^12 - X^14 + X^16 + X^17 + X^18 + X^19 + X^20); unfold P; ring
lemma pow1_4 : (mk (1 + X + X^3 + X^4 + X^5 + X^6 + X^7 + X^9 + X^10 + X^11))^18=mk (X^7 + X^8 + X^9 + X^10) := by change (mk (1 + X + X^3 + X^4 + X^5 + X^6 + X^7 + X^9 + X^10 + X^11))^(9*2)=mk (X^7 + X^8 + X^9 + X^10); rw [pow_mul,pow1_3,sq1_4]
lemma sq1_5 : (mk (X^7 + X^8 + X^9 + X^10))^2=mk (1 + X + X^3 + X^6 + X^8 + X^9) := by
  apply mk_pow_of_identity P _ _ (1 + X + X^3 + X^4 + X^7 + X^8) (- 1 - X - X^3 - X^4 - X^5 - X^6 - X^7 - 2*X^8 - X^9 - X^11 - 2*X^12 - X^13 + X^16 + 2*X^17 + X^18); unfold P; ring
lemma pow1_5 : (mk (1 + X + X^3 + X^4 + X^5 + X^6 + X^7 + X^9 + X^10 + X^11))^36=mk (1 + X + X^3 + X^6 + X^8 + X^9) := by change (mk (1 + X + X^3 + X^4 + X^5 + X^6 + X^7 + X^9 + X^10 + X^11))^(18*2)=mk (1 + X + X^3 + X^6 + X^8 + X^9); rw [pow_mul,pow1_4,sq1_5]
lemma sq1_6 : (mk (1 + X + X^3 + X^6 + X^8 + X^9))^2=mk (X^2 + X^4 + X^9) := by
  apply mk_pow_of_identity P _ _ (1 + X^5 + X^6) (X + X^3 - X^5 + X^6 + X^7 + X^8 + 2*X^9 + X^12 + X^14 + X^15); unfold P; ring
lemma mul1_6 : mk (X^2 + X^4 + X^9)*mk (1 + X + X^3 + X^4 + X^5 + X^6 + X^7 + X^9 + X^10 + X^11)=mk (1 + X^2 + X^3 + X^8) := by
  apply mk_mul_of_identity P _ _ _ (1 + X^5 + X^6 + X^8) (- 1 + X^7 + X^9 + X^13 + X^14 + X^15 - X^17); unfold P; ring
lemma pow1_6_even : (mk (1 + X + X^3 + X^4 + X^5 + X^6 + X^7 + X^9 + X^10 + X^11))^72=mk (X^2 + X^4 + X^9) := by change (mk (1 + X + X^3 + X^4 + X^5 + X^6 + X^7 + X^9 + X^10 + X^11))^(36*2)=mk (X^2 + X^4 + X^9); rw [pow_mul,pow1_5,sq1_6]
lemma pow1_6 : (mk (1 + X + X^3 + X^4 + X^5 + X^6 + X^7 + X^9 + X^10 + X^11))^73=mk (1 + X^2 + X^3 + X^8) := by change (mk (1 + X + X^3 + X^4 + X^5 + X^6 + X^7 + X^9 + X^10 + X^11))^(72+1)=mk (1 + X^2 + X^3 + X^8); rw [pow_succ,pow1_6_even,mul1_6]
lemma sq1_7 : (mk (1 + X^2 + X^3 + X^8))^2=mk (X + X^2 + X^3 + X^4 + X^6 + X^9 + X^11) := by
  apply mk_pow_of_identity P _ _ (1 + X + X^2 + X^3 + X^4) (- X - X^4 - X^6 - X^7 - X^9 + X^10 - X^12 - X^13 - X^14 - X^15); unfold P; ring
lemma pow1_7 : (mk (1 + X + X^3 + X^4 + X^5 + X^6 + X^7 + X^9 + X^10 + X^11))^146=mk (X + X^2 + X^3 + X^4 + X^6 + X^9 + X^11) := by change (mk (1 + X + X^3 + X^4 + X^5 + X^6 + X^7 + X^9 + X^10 + X^11))^(73*2)=mk (X + X^2 + X^3 + X^4 + X^6 + X^9 + X^11); rw [pow_mul,pow1_6,sq1_7]
lemma sq1_8 : (mk (X + X^2 + X^3 + X^4 + X^6 + X^9 + X^11))^2=mk (X + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11) := by
  apply mk_pow_of_identity P _ _ (X + X^2 + X^3 + X^7 + X^8 + X^9 + X^10) (- X + X^4 + X^5 + X^10 + X^12 - X^14 + X^15 + X^17 - X^19 - X^21); unfold P; ring
lemma pow1_8 : (mk (1 + X + X^3 + X^4 + X^5 + X^6 + X^7 + X^9 + X^10 + X^11))^292=mk (X + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11) := by change (mk (1 + X + X^3 + X^4 + X^5 + X^6 + X^7 + X^9 + X^10 + X^11))^(146*2)=mk (X + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11); rw [pow_mul,pow1_7,sq1_8]
lemma sq1_9 : (mk (X + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11))^2=mk (X + X^2 + X^3 + X^6 + X^7 + X^11) := by
  apply mk_pow_of_identity P _ _ (X + X^3 + X^5 + X^6 + X^9 + X^10) (- X - X^3 + X^4 + X^7 + 2*X^8 + 2*X^9 + 2*X^10 + 3*X^11 + 4*X^12 + 3*X^13 + 3*X^14 + 3*X^15 + 3*X^16 + 2*X^17 + 2*X^18 + 2*X^19 + X^20); unfold P; ring
lemma mul1_9 : mk (X + X^2 + X^3 + X^6 + X^7 + X^11)*mk (1 + X + X^3 + X^4 + X^5 + X^6 + X^7 + X^9 + X^10 + X^11)=mk (1) := by
  apply mk_mul_of_identity P _ _ _ (1 + X + X^4 + X^6 + X^7 + X^8 + X^10) (- 1 + X^2 + X^3 + X^6 + 2*X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13 + X^14 + X^16 + X^17 - X^19); unfold P; ring
lemma pow1_9_even : (mk (1 + X + X^3 + X^4 + X^5 + X^6 + X^7 + X^9 + X^10 + X^11))^584=mk (X + X^2 + X^3 + X^6 + X^7 + X^11) := by change (mk (1 + X + X^3 + X^4 + X^5 + X^6 + X^7 + X^9 + X^10 + X^11))^(292*2)=mk (X + X^2 + X^3 + X^6 + X^7 + X^11); rw [pow_mul,pow1_8,sq1_9]
lemma pow1_9 : (mk (1 + X + X^3 + X^4 + X^5 + X^6 + X^7 + X^9 + X^10 + X^11))^585=mk (1) := by change (mk (1 + X + X^3 + X^4 + X^5 + X^6 + X^7 + X^9 + X^10 + X^11))^(584+1)=mk (1); rw [pow_succ,pow1_9_even,mul1_9]
lemma sq2_1 : (mk (X + X^2 + X^4 + X^7 + X^8 + X^10 + X^11))^2=mk (X^6 + X^7 + X^10) := by
  apply mk_pow_of_identity P _ _ (X^2 + X^4 + X^9 + X^10) (X^3 + X^5 - X^7 + X^8 + X^9 + 2*X^11 + 3*X^12 + X^15 + X^17 + 2*X^18 + X^19); unfold P; ring
lemma pow2_1 : (mk (X + X^2 + X^4 + X^7 + X^8 + X^10 + X^11))^2=mk (X^6 + X^7 + X^10) := by change (mk (X + X^2 + X^4 + X^7 + X^8 + X^10 + X^11))^(1*2)=mk (X^6 + X^7 + X^10); rw [pow_mul,pow_one,sq2_1]
lemma sq2_2 : (mk (X^6 + X^7 + X^10))^2=mk (X + X^3 + X^4 + X^8) := by
  apply mk_pow_of_identity P _ _ (X + X^3 + X^4 + X^5 + X^6 + X^7 + X^8) (- X - X^3 - X^4 - X^5 - X^6 - X^7 - 2*X^8 - X^9 - X^10 - X^11 - X^12 - X^15 - X^18 - X^19); unfold P; ring
lemma pow2_2 : (mk (X + X^2 + X^4 + X^7 + X^8 + X^10 + X^11))^4=mk (X + X^3 + X^4 + X^8) := by change (mk (X + X^2 + X^4 + X^7 + X^8 + X^10 + X^11))^(2*2)=mk (X + X^3 + X^4 + X^8); rw [pow_mul,pow2_1,sq2_2]
lemma sq2_3 : (mk (X + X^3 + X^4 + X^8))^2=mk (1 + X + X^3 + X^6 + X^8 + X^9 + X^11) := by
  apply mk_pow_of_identity P _ _ (1 + X + X^2 + X^3 + X^4) (- 1 - X - X^3 - X^6 - X^8 - X^13 - X^14 - X^15); unfold P; ring
lemma mul2_3 : mk (1 + X + X^3 + X^6 + X^8 + X^9 + X^11)*mk (X + X^2 + X^4 + X^7 + X^8 + X^10 + X^11)=mk (X + X^2 + X^3 + X^4 + X^6 + X^8 + X^9) := by
  apply mk_mul_of_identity P _ _ _ (X^2 + X^4 + X^8 + X^10) (X^5 - X^6 + X^7 + 2*X^10 + 2*X^11 + X^12 + X^13 + X^16 + X^17 + X^18 + X^19); unfold P; ring
lemma pow2_3_even : (mk (X + X^2 + X^4 + X^7 + X^8 + X^10 + X^11))^8=mk (1 + X + X^3 + X^6 + X^8 + X^9 + X^11) := by change (mk (X + X^2 + X^4 + X^7 + X^8 + X^10 + X^11))^(4*2)=mk (1 + X + X^3 + X^6 + X^8 + X^9 + X^11); rw [pow_mul,pow2_2,sq2_3]
lemma pow2_3 : (mk (X + X^2 + X^4 + X^7 + X^8 + X^10 + X^11))^9=mk (X + X^2 + X^3 + X^4 + X^6 + X^8 + X^9) := by change (mk (X + X^2 + X^4 + X^7 + X^8 + X^10 + X^11))^(8+1)=mk (X + X^2 + X^3 + X^4 + X^6 + X^8 + X^9); rw [pow_succ,pow2_3_even,mul2_3]
lemma sq2_4 : (mk (X + X^2 + X^3 + X^4 + X^6 + X^8 + X^9))^2=mk (1 + X^2 + X^8 + X^9) := by
  apply mk_pow_of_identity P _ _ (1 + X^5 + X^6) (- 1 + X^3 + X^4 + X^5 + X^6 + 2*X^7 + X^8 + X^9 + 2*X^10 + X^11 + 2*X^12 + X^13 + X^14 + X^15); unfold P; ring
lemma pow2_4 : (mk (X + X^2 + X^4 + X^7 + X^8 + X^10 + X^11))^18=mk (1 + X^2 + X^8 + X^9) := by change (mk (X + X^2 + X^4 + X^7 + X^8 + X^10 + X^11))^(9*2)=mk (1 + X^2 + X^8 + X^9); rw [pow_mul,pow2_3,sq2_4]
lemma sq2_5 : (mk (1 + X^2 + X^8 + X^9))^2=mk (1 + X^4 + X^5 + X^6 + X^9 + X^11) := by
  apply mk_pow_of_identity P _ _ (X^5 + X^6) (X^2 - X^5 - X^6 + X^8); unfold P; ring
lemma pow2_5 : (mk (X + X^2 + X^4 + X^7 + X^8 + X^10 + X^11))^36=mk (1 + X^4 + X^5 + X^6 + X^9 + X^11) := by change (mk (X + X^2 + X^4 + X^7 + X^8 + X^10 + X^11))^(18*2)=mk (1 + X^4 + X^5 + X^6 + X^9 + X^11); rw [pow_mul,pow2_4,sq2_5]
lemma sq2_6 : (mk (1 + X^4 + X^5 + X^6 + X^9 + X^11))^2=mk (1 + X + X^2 + X^3 + X^5 + X^7 + X^8 + X^9 + X^11) := by
  apply mk_pow_of_identity P _ _ (X + X^2 + X^3 + X^7 + X^8 + X^9 + X^10) (- X - X^2 - X^3 + X^4 - 2*X^7 - X^8 + X^9 + X^10 + X^11 - X^12 - X^13 - X^14 + X^15 + X^16 + X^17 - X^19 - X^21); unfold P; ring
lemma mul2_6 : mk (1 + X + X^2 + X^3 + X^5 + X^7 + X^8 + X^9 + X^11)*mk (X + X^2 + X^4 + X^7 + X^8 + X^10 + X^11)=mk (X + X^3 + X^4 + X^5 + X^6 + X^8) := by
  apply mk_mul_of_identity P _ _ _ (X^3 + X^5 + X^6 + X^8 + X^10) (X^2 + X^4 + X^7 + 2*X^9 + X^10 + 2*X^11 + 2*X^12 + 2*X^13 + X^15 + X^16 + X^18 + X^19); unfold P; ring
lemma pow2_6_even : (mk (X + X^2 + X^4 + X^7 + X^8 + X^10 + X^11))^72=mk (1 + X + X^2 + X^3 + X^5 + X^7 + X^8 + X^9 + X^11) := by change (mk (X + X^2 + X^4 + X^7 + X^8 + X^10 + X^11))^(36*2)=mk (1 + X + X^2 + X^3 + X^5 + X^7 + X^8 + X^9 + X^11); rw [pow_mul,pow2_5,sq2_6]
lemma pow2_6 : (mk (X + X^2 + X^4 + X^7 + X^8 + X^10 + X^11))^73=mk (X + X^3 + X^4 + X^5 + X^6 + X^8) := by change (mk (X + X^2 + X^4 + X^7 + X^8 + X^10 + X^11))^(72+1)=mk (X + X^3 + X^4 + X^5 + X^6 + X^8); rw [pow_succ,pow2_6_even,mul2_6]
lemma sq2_7 : (mk (X + X^3 + X^4 + X^5 + X^6 + X^8))^2=mk (X + X^3 + X^4 + X^5 + X^6 + X^8 + X^9 + X^10) := by
  apply mk_pow_of_identity P _ _ (X + X^2 + X^3 + X^4) (- X - X^3 + X^7 + 2*X^9 + X^10 + 2*X^11 + X^12 - X^15); unfold P; ring
lemma pow2_7 : (mk (X + X^2 + X^4 + X^7 + X^8 + X^10 + X^11))^146=mk (X + X^3 + X^4 + X^5 + X^6 + X^8 + X^9 + X^10) := by change (mk (X + X^2 + X^4 + X^7 + X^8 + X^10 + X^11))^(73*2)=mk (X + X^3 + X^4 + X^5 + X^6 + X^8 + X^9 + X^10); rw [pow_mul,pow2_6,sq2_7]
lemma sq2_8 : (mk (X + X^3 + X^4 + X^5 + X^6 + X^8 + X^9 + X^10))^2=mk (1 + X^3 + X^5 + X^7 + X^9 + X^10) := by
  apply mk_pow_of_identity P _ _ (1 + X^2 + X^3 + X^4 + X^7 + X^8) (- 1 - X^3 + X^6 + 2*X^9 + 2*X^10 + 2*X^11 + X^12 + 2*X^13 + 2*X^14 + X^15 + X^16 + X^17 + X^18); unfold P; ring
lemma pow2_8 : (mk (X + X^2 + X^4 + X^7 + X^8 + X^10 + X^11))^292=mk (1 + X^3 + X^5 + X^7 + X^9 + X^10) := by change (mk (X + X^2 + X^4 + X^7 + X^8 + X^10 + X^11))^(146*2)=mk (1 + X^3 + X^5 + X^7 + X^9 + X^10); rw [pow_mul,pow2_7,sq2_8]
lemma sq2_9 : (mk (1 + X^3 + X^5 + X^7 + X^9 + X^10))^2=mk (1 + X^2 + X^8 + X^10 + X^11) := by
  apply mk_pow_of_identity P _ _ (X^2 + X^7 + X^8) (- X^2 + X^3 + X^5 + X^9 + 2*X^10 - X^11 + X^12 + X^14 + X^15 + X^16 + X^17); unfold P; ring
lemma mul2_9 : mk (1 + X^2 + X^8 + X^10 + X^11)*mk (X + X^2 + X^4 + X^7 + X^8 + X^10 + X^11)=mk (X + X^3 + X^4 + X^6 + X^10 + X^11) := by
  apply mk_mul_of_identity P _ _ _ (X^2 + X^4 + X^6 + X^9 + X^10) (- X^6 + 2*X^12 - X^14 + X^18 + X^19); unfold P; ring
lemma pow2_9_even : (mk (X + X^2 + X^4 + X^7 + X^8 + X^10 + X^11))^584=mk (1 + X^2 + X^8 + X^10 + X^11) := by change (mk (X + X^2 + X^4 + X^7 + X^8 + X^10 + X^11))^(292*2)=mk (1 + X^2 + X^8 + X^10 + X^11); rw [pow_mul,pow2_8,sq2_9]
lemma pow2_9 : (mk (X + X^2 + X^4 + X^7 + X^8 + X^10 + X^11))^585=mk (X + X^3 + X^4 + X^6 + X^10 + X^11) := by change (mk (X + X^2 + X^4 + X^7 + X^8 + X^10 + X^11))^(584+1)=mk (X + X^3 + X^4 + X^6 + X^10 + X^11); rw [pow_succ,pow2_9_even,mul2_9]
lemma sq3_1 : (mk (X + X^2 + X^4 + X^5 + X^8 + X^9 + X^11))^2=mk (X^2 + X^7 + X^8 + X^11) := by
  apply mk_pow_of_identity P _ _ (X^4 + X^7 + X^8 + X^9 + X^10) (X^3 + X^5 + 2*X^6 - X^8 + X^9 + 2*X^10 + X^12 + 2*X^13 + X^16 + X^17 - X^21); unfold P; ring
lemma pow3_1 : (mk (X + X^2 + X^4 + X^5 + X^8 + X^9 + X^11))^2=mk (X^2 + X^7 + X^8 + X^11) := by change (mk (X + X^2 + X^4 + X^5 + X^8 + X^9 + X^11))^(1*2)=mk (X^2 + X^7 + X^8 + X^11); rw [pow_mul,pow_one,sq3_1]
lemma sq3_2 : (mk (X^2 + X^7 + X^8 + X^11))^2=mk (X^3 + X^4 + X^5 + X^6 + X^10) := by
  apply mk_pow_of_identity P _ _ (X^3 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10) (- X^3 - X^5 - X^6 - X^7 - X^8 - X^10 - X^11 - X^12 - X^14 - X^17 - X^20 - X^21); unfold P; ring
lemma pow3_2 : (mk (X + X^2 + X^4 + X^5 + X^8 + X^9 + X^11))^4=mk (X^3 + X^4 + X^5 + X^6 + X^10) := by change (mk (X + X^2 + X^4 + X^5 + X^8 + X^9 + X^11))^(2*2)=mk (X^3 + X^4 + X^5 + X^6 + X^10); rw [pow_mul,pow3_1,sq3_2]
lemma sq3_3 : (mk (X^3 + X^4 + X^5 + X^6 + X^10))^2=mk (1 + X^2 + X^3 + X^6 + X^7 + X^10 + X^11) := by
  apply mk_pow_of_identity P _ _ (1 + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8) (- 1 - X^2 - X^3 - X^4 - X^5 - X^6 - X^7 + X^9 - X^11 - X^12 - X^17 - X^18 - X^19); unfold P; ring
lemma mul3_3 : mk (1 + X^2 + X^3 + X^6 + X^7 + X^10 + X^11)*mk (X + X^2 + X^4 + X^5 + X^8 + X^9 + X^11)=mk (X + X^4 + X^6) := by
  apply mk_mul_of_identity P _ _ _ (X^2 + X^3 + X^6 + X^7 + X^8 + X^10) (X^4 + X^5 - X^6 + X^8 + X^9 + 2*X^11 + X^12 + X^15 + X^16); unfold P; ring
lemma pow3_3_even : (mk (X + X^2 + X^4 + X^5 + X^8 + X^9 + X^11))^8=mk (1 + X^2 + X^3 + X^6 + X^7 + X^10 + X^11) := by change (mk (X + X^2 + X^4 + X^5 + X^8 + X^9 + X^11))^(4*2)=mk (1 + X^2 + X^3 + X^6 + X^7 + X^10 + X^11); rw [pow_mul,pow3_2,sq3_3]
lemma pow3_3 : (mk (X + X^2 + X^4 + X^5 + X^8 + X^9 + X^11))^9=mk (X + X^4 + X^6) := by change (mk (X + X^2 + X^4 + X^5 + X^8 + X^9 + X^11))^(8+1)=mk (X + X^4 + X^6); rw [pow_succ,pow3_3_even,mul3_3]
lemma sq3_4 : (mk (X + X^4 + X^6))^2=mk (1 + X^2 + X^4 + X^5 + X^8 + X^11) := by
  apply mk_pow_of_identity P _ _ (1) (- 1 - X^4 + X^7 + X^10 - X^11); unfold P; ring
lemma pow3_4 : (mk (X + X^2 + X^4 + X^5 + X^8 + X^9 + X^11))^18=mk (1 + X^2 + X^4 + X^5 + X^8 + X^11) := by change (mk (X + X^2 + X^4 + X^5 + X^8 + X^9 + X^11))^(9*2)=mk (1 + X^2 + X^4 + X^5 + X^8 + X^11); rw [pow_mul,pow3_3,sq3_4]
lemma sq3_5 : (mk (1 + X^2 + X^4 + X^5 + X^8 + X^11))^2=mk (X + X^2 + X^3 + X^5 + X^6 + X^7 + X^8 + X^11) := by
  apply mk_pow_of_identity P _ _ (1 + X + X^2 + X^3 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10) (- X - X^3 + X^4 - X^5 - X^6 - X^7 - X^11 - X^12 - 2*X^14 + X^16 - X^17 - X^18 - X^20 - X^21); unfold P; ring
lemma pow3_5 : (mk (X + X^2 + X^4 + X^5 + X^8 + X^9 + X^11))^36=mk (X + X^2 + X^3 + X^5 + X^6 + X^7 + X^8 + X^11) := by change (mk (X + X^2 + X^4 + X^5 + X^8 + X^9 + X^11))^(18*2)=mk (X + X^2 + X^3 + X^5 + X^6 + X^7 + X^8 + X^11); rw [pow_mul,pow3_4,sq3_5]
lemma sq3_6 : (mk (X + X^2 + X^3 + X^5 + X^6 + X^7 + X^8 + X^11))^2=mk (1 + X^2 + X^3 + X^11) := by
  apply mk_pow_of_identity P _ _ (1 + X^3 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10) (- 1 + X^4 + X^6 + X^7 + 2*X^8 + 2*X^9 + X^10 + X^12 + 2*X^13 + X^14 + X^16 - X^20 - X^21); unfold P; ring
lemma mul3_6 : mk (1 + X^2 + X^3 + X^11)*mk (X + X^2 + X^4 + X^5 + X^8 + X^9 + X^11)=mk (1 + X + X^3 + X^6 + X^9) := by
  apply mk_mul_of_identity P _ _ _ (1 + X^2 + X^5 + X^6 + X^7 + X^9 + X^10) (- 1 + X^4 - X^6 + X^8 - X^9 - X^10 - X^14 - X^17 - X^18 - X^21); unfold P; ring
lemma pow3_6_even : (mk (X + X^2 + X^4 + X^5 + X^8 + X^9 + X^11))^72=mk (1 + X^2 + X^3 + X^11) := by change (mk (X + X^2 + X^4 + X^5 + X^8 + X^9 + X^11))^(36*2)=mk (1 + X^2 + X^3 + X^11); rw [pow_mul,pow3_5,sq3_6]
lemma pow3_6 : (mk (X + X^2 + X^4 + X^5 + X^8 + X^9 + X^11))^73=mk (1 + X + X^3 + X^6 + X^9) := by change (mk (X + X^2 + X^4 + X^5 + X^8 + X^9 + X^11))^(72+1)=mk (1 + X + X^3 + X^6 + X^9); rw [pow_succ,pow3_6_even,mul3_6]
lemma sq3_7 : (mk (1 + X + X^3 + X^6 + X^9))^2=mk (1 + X + X^3 + X^4 + X^11) := by
  apply mk_pow_of_identity P _ _ (X + X^2 + X^3 + X^4 + X^5 + X^6) (- X^5 - X^8 + X^9 - X^11 + X^12 - X^13 - X^14 - X^16 - X^17); unfold P; ring
lemma pow3_7 : (mk (X + X^2 + X^4 + X^5 + X^8 + X^9 + X^11))^146=mk (1 + X + X^3 + X^4 + X^11) := by change (mk (X + X^2 + X^4 + X^5 + X^8 + X^9 + X^11))^(73*2)=mk (1 + X + X^3 + X^4 + X^11); rw [pow_mul,pow3_6,sq3_7]
lemma sq3_8 : (mk (1 + X + X^3 + X^4 + X^11))^2=mk (1 + X^2 + X^4 + X^5 + X^7 + X^8 + X^9 + X^10) := by
  apply mk_pow_of_identity P _ _ (X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10) (X + X^3 + X^4 - X^8 - 2*X^9 - 2*X^10 - X^13 - X^16 - X^17 - X^18 - X^19 - X^20 - X^21); unfold P; ring
lemma pow3_8 : (mk (X + X^2 + X^4 + X^5 + X^8 + X^9 + X^11))^292=mk (1 + X^2 + X^4 + X^5 + X^7 + X^8 + X^9 + X^10) := by change (mk (X + X^2 + X^4 + X^5 + X^8 + X^9 + X^11))^(146*2)=mk (1 + X^2 + X^4 + X^5 + X^7 + X^8 + X^9 + X^10); rw [pow_mul,pow3_7,sq3_8]
lemma sq3_9 : (mk (1 + X^2 + X^4 + X^5 + X^7 + X^8 + X^9 + X^10))^2=mk (X + X^3 + X^4 + X^6 + X^9 + X^10) := by
  apply mk_pow_of_identity P _ _ (1 + X + X^3 + X^4 + X^7 + X^8) (- X + X^2 - X^3 + X^7 + 2*X^9 + 2*X^10 + X^11 + X^12 + X^13 + 2*X^14 + X^15 + X^16 + 2*X^17 + X^18); unfold P; ring
lemma mul3_9 : mk (X + X^3 + X^4 + X^6 + X^9 + X^10)*mk (X + X^2 + X^4 + X^5 + X^8 + X^9 + X^11)=mk (1 + X^3 + X^4 + X^5 + X^9 + X^10 + X^11) := by
  apply mk_mul_of_identity P _ _ _ (1 + X^2 + X^4 + X^5 + X^6 + X^7 + X^9) (- 1 - X^4 + X^8 - X^9 + X^12 + X^14 + X^15 - X^16); unfold P; ring
lemma pow3_9_even : (mk (X + X^2 + X^4 + X^5 + X^8 + X^9 + X^11))^584=mk (X + X^3 + X^4 + X^6 + X^9 + X^10) := by change (mk (X + X^2 + X^4 + X^5 + X^8 + X^9 + X^11))^(292*2)=mk (X + X^3 + X^4 + X^6 + X^9 + X^10); rw [pow_mul,pow3_8,sq3_9]
lemma pow3_9 : (mk (X + X^2 + X^4 + X^5 + X^8 + X^9 + X^11))^585=mk (1 + X^3 + X^4 + X^5 + X^9 + X^10 + X^11) := by change (mk (X + X^2 + X^4 + X^5 + X^8 + X^9 + X^11))^(584+1)=mk (1 + X^3 + X^4 + X^5 + X^9 + X^10 + X^11); rw [pow_succ,pow3_9_even,mul3_9]
lemma sq4_1 : (mk (X + X^3 + X^4))^2=mk (X^2 + X^6 + X^8) := by
  apply mk_pow_of_identity P _ _ 0 (X^4 + X^5 + X^7); unfold P; ring
lemma pow4_1 : (mk (X + X^3 + X^4))^2=mk (X^2 + X^6 + X^8) := by change (mk (X + X^3 + X^4))^(1*2)=mk (X^2 + X^6 + X^8); rw [pow_mul,pow_one,sq4_1]
lemma sq4_2 : (mk (X^2 + X^6 + X^8))^2=mk (X + X^2 + X^3 + X^5 + X^9) := by
  apply mk_pow_of_identity P _ _ (X + X^2 + X^3 + X^4) (- X - X^2 - X^3 - X^5 - X^6 - X^7 - X^9 + X^10 - X^13 - X^15); unfold P; ring
lemma pow4_2 : (mk (X + X^3 + X^4))^4=mk (X + X^2 + X^3 + X^5 + X^9) := by change (mk (X + X^3 + X^4))^(2*2)=mk (X + X^2 + X^3 + X^5 + X^9); rw [pow_mul,pow4_1,sq4_2]
lemma sq4_3 : (mk (X + X^2 + X^3 + X^5 + X^9))^2=mk (1 + X + X^3 + X^4 + X^5 + X^10) := by
  apply mk_pow_of_identity P _ _ (1 + X + X^2 + X^3 + X^4 + X^5 + X^6) (- 1 - X - X^5 - X^9 - X^13 - X^15 - X^16 - X^17); unfold P; ring
lemma mul4_3 : mk (1 + X + X^3 + X^4 + X^5 + X^10)*mk (X + X^3 + X^4)=mk (X + X^3 + X^4 + X^6 + X^7 + X^9 + X^11) := by
  apply mk_mul_of_identity P _ _ _ (X^2) (X^4 + X^5 + X^8); unfold P; ring
lemma pow4_3_even : (mk (X + X^3 + X^4))^8=mk (1 + X + X^3 + X^4 + X^5 + X^10) := by change (mk (X + X^3 + X^4))^(4*2)=mk (1 + X + X^3 + X^4 + X^5 + X^10); rw [pow_mul,pow4_2,sq4_3]
lemma pow4_3 : (mk (X + X^3 + X^4))^9=mk (X + X^3 + X^4 + X^6 + X^7 + X^9 + X^11) := by change (mk (X + X^3 + X^4))^(8+1)=mk (X + X^3 + X^4 + X^6 + X^7 + X^9 + X^11); rw [pow_succ,pow4_3_even,mul4_3]
lemma sq4_4 : (mk (X + X^3 + X^4 + X^6 + X^7 + X^9 + X^11))^2=mk (1 + X^2 + X^3 + X^4 + X^5 + X^6 + X^8 + X^9 + X^10) := by
  apply mk_pow_of_identity P _ _ (1 + X^3 + X^7 + X^8 + X^9 + X^10) (- 1 - X^3 + X^7 + 2*X^10 + X^12 + X^13 + X^15 + X^16 + X^17 + X^18 - X^19 - X^21); unfold P; ring
lemma pow4_4 : (mk (X + X^3 + X^4))^18=mk (1 + X^2 + X^3 + X^4 + X^5 + X^6 + X^8 + X^9 + X^10) := by change (mk (X + X^3 + X^4))^(9*2)=mk (1 + X^2 + X^3 + X^4 + X^5 + X^6 + X^8 + X^9 + X^10); rw [pow_mul,pow4_3,sq4_4]
lemma sq4_5 : (mk (1 + X^2 + X^3 + X^4 + X^5 + X^6 + X^8 + X^9 + X^10))^2=mk (X^2 + X^3 + X^4 + X^5 + X^7 + X^9 + X^10) := by
  apply mk_pow_of_identity P _ _ (1 + X^2 + X^3 + X^4 + X^7 + X^8) (X^5 + 2*X^6 + 2*X^8 + 2*X^9 + 3*X^10 + 2*X^11 + 2*X^12 + 2*X^13 + 2*X^14 + X^15 + X^16 + X^17 + X^18); unfold P; ring
lemma pow4_5 : (mk (X + X^3 + X^4))^36=mk (X^2 + X^3 + X^4 + X^5 + X^7 + X^9 + X^10) := by change (mk (X + X^3 + X^4))^(18*2)=mk (X^2 + X^3 + X^4 + X^5 + X^7 + X^9 + X^10); rw [pow_mul,pow4_4,sq4_5]
lemma sq4_6 : (mk (X^2 + X^3 + X^4 + X^5 + X^7 + X^9 + X^10))^2=mk (X^2 + X^4 + X^10 + X^11) := by
  apply mk_pow_of_identity P _ _ (X^2 + X^7 + X^8) (- X^2 + X^5 + X^6 + X^7 + X^8 + 2*X^9 + X^10 + X^11 + 2*X^12 + X^13 + 2*X^14 + X^15 + X^16 + X^17); unfold P; ring
lemma mul4_6 : mk (X^2 + X^4 + X^10 + X^11)*mk (X + X^3 + X^4)=mk (1 + X^2 + X^4 + X^5 + X^7) := by
  apply mk_mul_of_identity P _ _ _ (1 + X^2 + X^3) (- 1 - X^2 - X^4 - X^7); unfold P; ring
lemma pow4_6_even : (mk (X + X^3 + X^4))^72=mk (X^2 + X^4 + X^10 + X^11) := by change (mk (X + X^3 + X^4))^(36*2)=mk (X^2 + X^4 + X^10 + X^11); rw [pow_mul,pow4_5,sq4_6]
lemma pow4_6 : (mk (X + X^3 + X^4))^73=mk (1 + X^2 + X^4 + X^5 + X^7) := by change (mk (X + X^3 + X^4))^(72+1)=mk (1 + X^2 + X^4 + X^5 + X^7); rw [pow_succ,pow4_6_even,mul4_6]
lemma sq4_7 : (mk (1 + X^2 + X^4 + X^5 + X^7))^2=mk (X + X^2 + X^7 + X^8 + X^10 + X^11) := by
  apply mk_pow_of_identity P _ _ (1 + X + X^2) (- X + X^4 + X^7 + 2*X^9 - X^13); unfold P; ring
lemma pow4_7 : (mk (X + X^3 + X^4))^146=mk (X + X^2 + X^7 + X^8 + X^10 + X^11) := by change (mk (X + X^3 + X^4))^(73*2)=mk (X + X^2 + X^7 + X^8 + X^10 + X^11); rw [pow_mul,pow4_6,sq4_7]
lemma sq4_8 : (mk (X + X^2 + X^7 + X^8 + X^10 + X^11))^2=mk (X^6 + X^7 + X^8 + X^10) := by
  apply mk_pow_of_identity P _ _ (X^2 + X^4 + X^9 + X^10) (X^3 - X^6 - X^7 + X^9 + X^11 + 2*X^12 - X^14 + X^17 + 2*X^18 + X^19); unfold P; ring
lemma pow4_8 : (mk (X + X^3 + X^4))^292=mk (X^6 + X^7 + X^8 + X^10) := by change (mk (X + X^3 + X^4))^(146*2)=mk (X^6 + X^7 + X^8 + X^10); rw [pow_mul,pow4_7,sq4_8]
lemma sq4_9 : (mk (X^6 + X^7 + X^8 + X^10))^2=mk (1 + X^2 + X^4 + X^8 + X^9 + X^11) := by
  apply mk_pow_of_identity P _ _ (1 + X^2 + X^5 + X^6 + X^7 + X^8) (- 1 - X^2 - X^4 - X^5 - X^6 - X^7 - X^8 - X^9 - X^10 - 2*X^11 - X^12 + X^14 + X^15 + X^16 - X^19); unfold P; ring
lemma mul4_9 : mk (1 + X^2 + X^4 + X^8 + X^9 + X^11)*mk (X + X^3 + X^4)=mk (X^3 + X^4 + X^5 + X^9 + X^10 + X^11) := by
  apply mk_mul_of_identity P _ _ _ (X + X^3) (X^12); unfold P; ring
lemma pow4_9_even : (mk (X + X^3 + X^4))^584=mk (1 + X^2 + X^4 + X^8 + X^9 + X^11) := by change (mk (X + X^3 + X^4))^(292*2)=mk (1 + X^2 + X^4 + X^8 + X^9 + X^11); rw [pow_mul,pow4_8,sq4_9]
lemma pow4_9 : (mk (X + X^3 + X^4))^585=mk (X^3 + X^4 + X^5 + X^9 + X^10 + X^11) := by change (mk (X + X^3 + X^4))^(584+1)=mk (X^3 + X^4 + X^5 + X^9 + X^10 + X^11); rw [pow_succ,pow4_9_even,mul4_9]
lemma sq5_1 : (mk (X + X^2 + X^3 + X^7 + X^8 + X^10 + X^11))^2=mk (X^7 + X^8 + X^10) := by
  apply mk_pow_of_identity P _ _ (X^2 + X^4 + X^9 + X^10) (X^3 + X^4 + X^5 - X^7 + X^9 + X^10 + 2*X^11 + 2*X^12 + X^13 + X^17 + 2*X^18 + X^19); unfold P; ring
lemma pow5_1 : (mk (X + X^2 + X^3 + X^7 + X^8 + X^10 + X^11))^2=mk (X^7 + X^8 + X^10) := by change (mk (X + X^2 + X^3 + X^7 + X^8 + X^10 + X^11))^(1*2)=mk (X^7 + X^8 + X^10); rw [pow_mul,pow_one,sq5_1]
lemma sq5_2 : (mk (X^7 + X^8 + X^10))^2=mk (X^2 + X^5 + X^8 + X^9) := by
  apply mk_pow_of_identity P _ _ (X^2 + X^5 + X^6 + X^7 + X^8) (- X^2 - X^5 - X^6 - X^7 - X^8 - X^9 - X^10 - X^11 - X^12 - X^13 + X^15 - X^19); unfold P; ring
lemma pow5_2 : (mk (X + X^2 + X^3 + X^7 + X^8 + X^10 + X^11))^4=mk (X^2 + X^5 + X^8 + X^9) := by change (mk (X + X^2 + X^3 + X^7 + X^8 + X^10 + X^11))^(2*2)=mk (X^2 + X^5 + X^8 + X^9); rw [pow_mul,pow5_1,sq5_2]
lemma sq5_3 : (mk (X^2 + X^5 + X^8 + X^9))^2=mk (X^4 + X^5 + X^6 + X^9 + X^10 + X^11) := by
  apply mk_pow_of_identity P _ _ (X^5 + X^6) (- X^5 - X^6 + X^7 - X^9 + X^13 + X^14); unfold P; ring
lemma mul5_3 : mk (X^4 + X^5 + X^6 + X^9 + X^10 + X^11)*mk (X + X^2 + X^3 + X^7 + X^8 + X^10 + X^11)=mk (X + X^2 + X^4 + X^6 + X^7 + X^9 + X^10 + X^11) := by
  apply mk_mul_of_identity P _ _ _ (X + X^2 + X^4 + X^6 + X^7 + X^8 + X^9 + X^10) (- X - X^2 - X^4 - X^6 - X^9 - X^10 + X^12 + X^16 + X^17); unfold P; ring
lemma pow5_3_even : (mk (X + X^2 + X^3 + X^7 + X^8 + X^10 + X^11))^8=mk (X^4 + X^5 + X^6 + X^9 + X^10 + X^11) := by change (mk (X + X^2 + X^3 + X^7 + X^8 + X^10 + X^11))^(4*2)=mk (X^4 + X^5 + X^6 + X^9 + X^10 + X^11); rw [pow_mul,pow5_2,sq5_3]
lemma pow5_3 : (mk (X + X^2 + X^3 + X^7 + X^8 + X^10 + X^11))^9=mk (X + X^2 + X^4 + X^6 + X^7 + X^9 + X^10 + X^11) := by change (mk (X + X^2 + X^3 + X^7 + X^8 + X^10 + X^11))^(8+1)=mk (X + X^2 + X^4 + X^6 + X^7 + X^9 + X^10 + X^11); rw [pow_succ,pow5_3_even,mul5_3]
lemma sq5_4 : (mk (X + X^2 + X^4 + X^6 + X^7 + X^9 + X^10 + X^11))^2=mk (1 + X^4 + X^7 + X^9 + X^10) := by
  apply mk_pow_of_identity P _ _ (1 + X^2 + X^4 + X^5 + X^6 + X^9 + X^10) (- 1 + X^3 - X^4 + 2*X^8 - X^9 + 2*X^11 + 2*X^12 + 2*X^13 + X^15 + X^16 + X^17 + X^18 + X^19 + X^20); unfold P; ring
lemma pow5_4 : (mk (X + X^2 + X^3 + X^7 + X^8 + X^10 + X^11))^18=mk (1 + X^4 + X^7 + X^9 + X^10) := by change (mk (X + X^2 + X^3 + X^7 + X^8 + X^10 + X^11))^(9*2)=mk (1 + X^4 + X^7 + X^9 + X^10); rw [pow_mul,pow5_3,sq5_4]
lemma sq5_5 : (mk (1 + X^4 + X^7 + X^9 + X^10))^2=mk (1 + X^2 + X^6 + X^11) := by
  apply mk_pow_of_identity P _ _ (X^2 + X^7 + X^8) (- X^2 + X^4 - X^6 + X^9 + X^10 - X^12 + X^14 + X^16 + X^17); unfold P; ring
lemma pow5_5 : (mk (X + X^2 + X^3 + X^7 + X^8 + X^10 + X^11))^36=mk (1 + X^2 + X^6 + X^11) := by change (mk (X + X^2 + X^3 + X^7 + X^8 + X^10 + X^11))^(18*2)=mk (1 + X^2 + X^6 + X^11); rw [pow_mul,pow5_4,sq5_5]
lemma sq5_6 : (mk (1 + X^2 + X^6 + X^11))^2=mk (X^4 + X^6 + X^7 + X^9 + X^10 + X^11) := by
  apply mk_pow_of_identity P _ _ (1 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10) (X^2 - X^4 - X^5 - X^7 - 2*X^9 - 2*X^10 - X^11 - X^12 - X^14 - X^15 - X^16 - X^18 - X^19 - X^20 - X^21); unfold P; ring
lemma mul5_6 : mk (X^4 + X^6 + X^7 + X^9 + X^10 + X^11)*mk (X + X^2 + X^3 + X^7 + X^8 + X^10 + X^11)=mk (X^2 + X^3 + X^5 + X^7 + X^9 + X^10) := by
  apply mk_mul_of_identity P _ _ _ (X^2 + X^3 + X^7 + X^8 + X^9 + X^10) (- X^2 - X^3 - X^7 + X^11 + X^12 + X^16 + 2*X^17 + X^18); unfold P; ring
lemma pow5_6_even : (mk (X + X^2 + X^3 + X^7 + X^8 + X^10 + X^11))^72=mk (X^4 + X^6 + X^7 + X^9 + X^10 + X^11) := by change (mk (X + X^2 + X^3 + X^7 + X^8 + X^10 + X^11))^(36*2)=mk (X^4 + X^6 + X^7 + X^9 + X^10 + X^11); rw [pow_mul,pow5_5,sq5_6]
lemma pow5_6 : (mk (X + X^2 + X^3 + X^7 + X^8 + X^10 + X^11))^73=mk (X^2 + X^3 + X^5 + X^7 + X^9 + X^10) := by change (mk (X + X^2 + X^3 + X^7 + X^8 + X^10 + X^11))^(72+1)=mk (X^2 + X^3 + X^5 + X^7 + X^9 + X^10); rw [pow_succ,pow5_6_even,mul5_6]
lemma sq5_7 : (mk (X^2 + X^3 + X^5 + X^7 + X^9 + X^10))^2=mk (X^2 + X^4 + X^8 + X^10 + X^11) := by
  apply mk_pow_of_identity P _ _ (X^2 + X^7 + X^8) (- X^2 + X^5 + X^9 + X^10 + 2*X^12 + X^14 + X^15 + X^16 + X^17); unfold P; ring
lemma pow5_7 : (mk (X + X^2 + X^3 + X^7 + X^8 + X^10 + X^11))^146=mk (X^2 + X^4 + X^8 + X^10 + X^11) := by change (mk (X + X^2 + X^3 + X^7 + X^8 + X^10 + X^11))^(73*2)=mk (X^2 + X^4 + X^8 + X^10 + X^11); rw [pow_mul,pow5_6,sq5_7]
lemma sq5_8 : (mk (X^2 + X^4 + X^8 + X^10 + X^11))^2=mk (1 + X + X^4 + X^6 + X^10 + X^11) := by
  apply mk_pow_of_identity P _ _ (1 + X + X^4 + X^9 + X^10) (- 1 - X - X^4 - X^5 - X^9 - X^11 + X^12 + X^18 + X^19); unfold P; ring
lemma pow5_8 : (mk (X + X^2 + X^3 + X^7 + X^8 + X^10 + X^11))^292=mk (1 + X + X^4 + X^6 + X^10 + X^11) := by change (mk (X + X^2 + X^3 + X^7 + X^8 + X^10 + X^11))^(146*2)=mk (1 + X + X^4 + X^6 + X^10 + X^11); rw [pow_mul,pow5_7,sq5_8]
lemma sq5_9 : (mk (1 + X + X^4 + X^6 + X^10 + X^11))^2=mk (X^3 + X^4 + X^5 + X^6 + X^9 + X^10 + X^11) := by
  apply mk_pow_of_identity P _ _ (1 + X^2 + X^3 + X^9 + X^10) (X - X^3 - X^9 + X^10 + X^11 + X^12 - X^13 - X^14 + X^16 + X^17); unfold P; ring
lemma mul5_9 : mk (X^3 + X^4 + X^5 + X^6 + X^9 + X^10 + X^11)*mk (X + X^2 + X^3 + X^7 + X^8 + X^10 + X^11)=mk (X + X^5 + X^6 + X^9) := by
  apply mk_mul_of_identity P _ _ _ (X + X^4 + X^6 + X^7 + X^8 + X^9 + X^10) (- X + X^7 - X^9 + X^11 + X^12 + X^13 + X^14 + X^16 + X^17); unfold P; ring
lemma pow5_9_even : (mk (X + X^2 + X^3 + X^7 + X^8 + X^10 + X^11))^584=mk (X^3 + X^4 + X^5 + X^6 + X^9 + X^10 + X^11) := by change (mk (X + X^2 + X^3 + X^7 + X^8 + X^10 + X^11))^(292*2)=mk (X^3 + X^4 + X^5 + X^6 + X^9 + X^10 + X^11); rw [pow_mul,pow5_8,sq5_9]
lemma pow5_9 : (mk (X + X^2 + X^3 + X^7 + X^8 + X^10 + X^11))^585=mk (X + X^5 + X^6 + X^9) := by change (mk (X + X^2 + X^3 + X^7 + X^8 + X^10 + X^11))^(584+1)=mk (X + X^5 + X^6 + X^9); rw [pow_succ,pow5_9_even,mul5_9]
lemma sq6_1 : (mk (X^2 + X^3 + X^7 + X^11))^2=mk (1 + X + X^2 + X^4 + X^5 + X^9 + X^10 + X^11) := by
  apply mk_pow_of_identity P _ _ (1 + X + X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10) (- 1 - X - X^2 - X^4 - X^5 - X^6 - X^7 - X^8 - X^9 - X^10 - 2*X^11 - 2*X^12 - X^13 - X^15 - X^16 - X^17 - X^19 - X^20 - X^21); unfold P; ring
lemma pow6_1 : (mk (X^2 + X^3 + X^7 + X^11))^2=mk (1 + X + X^2 + X^4 + X^5 + X^9 + X^10 + X^11) := by change (mk (X^2 + X^3 + X^7 + X^11))^(1*2)=mk (1 + X + X^2 + X^4 + X^5 + X^9 + X^10 + X^11); rw [pow_mul,pow_one,sq6_1]
lemma sq6_2 : (mk (1 + X + X^2 + X^4 + X^5 + X^9 + X^10 + X^11))^2=mk (X + X^2 + X^4 + X^5 + X^9) := by
  apply mk_pow_of_identity P _ _ (1 + X + X^4 + X^5 + X^6 + X^9 + X^10) (X^2 + X^3 + X^6 + X^7 + X^10 + 2*X^11 + X^12 + X^13 + X^14 + X^15 - X^17 + X^19 + X^20); unfold P; ring
lemma pow6_2 : (mk (X^2 + X^3 + X^7 + X^11))^4=mk (X + X^2 + X^4 + X^5 + X^9) := by change (mk (X^2 + X^3 + X^7 + X^11))^(2*2)=mk (X + X^2 + X^4 + X^5 + X^9); rw [pow_mul,pow6_1,sq6_2]
lemma sq6_3 : (mk (X + X^2 + X^4 + X^5 + X^9))^2=mk (1 + X + X^3 + X^4 + X^5 + X^6 + X^8 + X^10) := by
  apply mk_pow_of_identity P _ _ (1 + X + X^2 + X^3 + X^4 + X^5 + X^6) (- 1 - X - X^4 - X^5 - X^8 - X^12 - X^15 - X^16 - X^17); unfold P; ring
lemma mul6_3 : mk (1 + X + X^3 + X^4 + X^5 + X^6 + X^8 + X^10)*mk (X^2 + X^3 + X^7 + X^11)=mk (1 + X + X^3 + X^4 + X^5 + X^7 + X^9) := by
  apply mk_mul_of_identity P _ _ _ (1 + X + X^2 + X^3 + X^4 + X^8 + X^9) (- 1 - X - X^4 - X^5 - X^9 + X^10 + X^11 - X^13 - X^14 + X^17 - X^20); unfold P; ring
lemma pow6_3_even : (mk (X^2 + X^3 + X^7 + X^11))^8=mk (1 + X + X^3 + X^4 + X^5 + X^6 + X^8 + X^10) := by change (mk (X^2 + X^3 + X^7 + X^11))^(4*2)=mk (1 + X + X^3 + X^4 + X^5 + X^6 + X^8 + X^10); rw [pow_mul,pow6_2,sq6_3]
lemma pow6_3 : (mk (X^2 + X^3 + X^7 + X^11))^9=mk (1 + X + X^3 + X^4 + X^5 + X^7 + X^9) := by change (mk (X^2 + X^3 + X^7 + X^11))^(8+1)=mk (1 + X + X^3 + X^4 + X^5 + X^7 + X^9); rw [pow_succ,pow6_3_even,mul6_3]
lemma sq6_4 : (mk (1 + X + X^3 + X^4 + X^5 + X^7 + X^9))^2=mk (1 + X^2 + X^3 + X^4 + X^5 + X^7 + X^8 + X^10 + X^11) := by
  apply mk_pow_of_identity P _ _ (X^3 + X^4 + X^5 + X^6) (X + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + 2*X^12 + X^13 + X^14 - X^15 - X^17); unfold P; ring
lemma pow6_4 : (mk (X^2 + X^3 + X^7 + X^11))^18=mk (1 + X^2 + X^3 + X^4 + X^5 + X^7 + X^8 + X^10 + X^11) := by change (mk (X^2 + X^3 + X^7 + X^11))^(9*2)=mk (1 + X^2 + X^3 + X^4 + X^5 + X^7 + X^8 + X^10 + X^11); rw [pow_mul,pow6_3,sq6_4]
lemma sq6_5 : (mk (1 + X^2 + X^3 + X^4 + X^5 + X^7 + X^8 + X^10 + X^11))^2=mk (1 + X^2 + X^7) := by
  apply mk_pow_of_identity P _ _ (X^2 + X^4 + X^9 + X^10) (X^3 + X^4 + 2*X^5 + X^6 + 2*X^7 + 2*X^8 + X^9 + 3*X^10 + 3*X^11 + 3*X^12 + 2*X^13 + X^14 + 2*X^15 + X^16 + X^17 + 2*X^18 + X^19); unfold P; ring
lemma pow6_5 : (mk (X^2 + X^3 + X^7 + X^11))^36=mk (1 + X^2 + X^7) := by change (mk (X^2 + X^3 + X^7 + X^11))^(18*2)=mk (1 + X^2 + X^7); rw [pow_mul,pow6_4,sq6_5]
lemma sq6_6 : (mk (1 + X^2 + X^7))^2=mk (X + X^2 + X^7 + X^11) := by
  apply mk_pow_of_identity P _ _ (1 + X + X^2) (- X - X^5 - X^6 + X^9 - X^11 - X^12 - X^13); unfold P; ring
lemma mul6_6 : mk (X + X^2 + X^7 + X^11)*mk (X^2 + X^3 + X^7 + X^11)=mk (1 + X^3 + X^5 + X^6 + X^7 + X^8 + X^9 + X^11) := by
  apply mk_mul_of_identity P _ _ _ (1 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10) (- 1 - X^5 - X^6 - X^7 - X^8 - X^9 - X^10 - 2*X^11 - X^12 - X^15 - X^16 - X^17 - X^19 - X^20 - X^21); unfold P; ring
lemma pow6_6_even : (mk (X^2 + X^3 + X^7 + X^11))^72=mk (X + X^2 + X^7 + X^11) := by change (mk (X^2 + X^3 + X^7 + X^11))^(36*2)=mk (X + X^2 + X^7 + X^11); rw [pow_mul,pow6_5,sq6_6]
lemma pow6_6 : (mk (X^2 + X^3 + X^7 + X^11))^73=mk (1 + X^3 + X^5 + X^6 + X^7 + X^8 + X^9 + X^11) := by change (mk (X^2 + X^3 + X^7 + X^11))^(72+1)=mk (1 + X^3 + X^5 + X^6 + X^7 + X^8 + X^9 + X^11); rw [pow_succ,pow6_6_even,mul6_6]
lemma sq6_7 : (mk (1 + X^3 + X^5 + X^6 + X^7 + X^8 + X^9 + X^11))^2=mk (1 + X + X^2 + X^4 + X^5 + X^6 + X^11) := by
  apply mk_pow_of_identity P _ _ (X + X^2 + X^4 + X^7 + X^8 + X^9 + X^10) (- X - X^2 + X^3 - X^4 + X^8 + X^9 + X^10 + 2*X^11 + X^12 + 2*X^14 + X^15 + 2*X^16 + 2*X^17 + X^18 - X^21); unfold P; ring
lemma pow6_7 : (mk (X^2 + X^3 + X^7 + X^11))^146=mk (1 + X + X^2 + X^4 + X^5 + X^6 + X^11) := by change (mk (X^2 + X^3 + X^7 + X^11))^(73*2)=mk (1 + X + X^2 + X^4 + X^5 + X^6 + X^11); rw [pow_mul,pow6_6,sq6_7]
lemma sq6_8 : (mk (1 + X + X^2 + X^4 + X^5 + X^6 + X^11))^2=mk (X^2 + X^4 + X^6 + X^7 + X^8 + X^9 + X^11) := by
  apply mk_pow_of_identity P _ _ (1 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10) (X + X^2 + X^3 + X^5 + 2*X^6 + X^7 - X^9 - X^14 - X^18 - X^19 - X^20 - X^21); unfold P; ring
lemma pow6_8 : (mk (X^2 + X^3 + X^7 + X^11))^292=mk (X^2 + X^4 + X^6 + X^7 + X^8 + X^9 + X^11) := by change (mk (X^2 + X^3 + X^7 + X^11))^(146*2)=mk (X^2 + X^4 + X^6 + X^7 + X^8 + X^9 + X^11); rw [pow_mul,pow6_7,sq6_8]
lemma sq6_9 : (mk (X^2 + X^4 + X^6 + X^7 + X^8 + X^9 + X^11))^2=mk (X + X^2 + X^5 + X^8 + X^10 + X^11) := by
  apply mk_pow_of_identity P _ _ (X + X^2 + X^4 + X^7 + X^8 + X^9 + X^10) (- X - X^2 - X^5 - X^7 + X^10 + X^11 + X^13 + 2*X^15 + X^16 + 2*X^17 + X^18 - X^21); unfold P; ring
lemma mul6_9 : mk (X + X^2 + X^5 + X^8 + X^10 + X^11)*mk (X^2 + X^3 + X^7 + X^11)=mk (1 + X + X^3 + X^4 + X^6 + X^10 + X^11) := by
  apply mk_mul_of_identity P _ _ _ (1 + X + X^5 + X^7 + X^10) (- 1 - X - X^5 - X^6 + X^8 - X^10 - X^11 + X^13); unfold P; ring
lemma pow6_9_even : (mk (X^2 + X^3 + X^7 + X^11))^584=mk (X + X^2 + X^5 + X^8 + X^10 + X^11) := by change (mk (X^2 + X^3 + X^7 + X^11))^(292*2)=mk (X + X^2 + X^5 + X^8 + X^10 + X^11); rw [pow_mul,pow6_8,sq6_9]
lemma pow6_9 : (mk (X^2 + X^3 + X^7 + X^11))^585=mk (1 + X + X^3 + X^4 + X^6 + X^10 + X^11) := by change (mk (X^2 + X^3 + X^7 + X^11))^(584+1)=mk (1 + X + X^3 + X^4 + X^6 + X^10 + X^11); rw [pow_succ,pow6_9_even,mul6_9]
def Rpoly : Fin 7→R := ![(1 + X + X^5 + X^6 + X^9),(1),(X + X^3 + X^4 + X^6 + X^10 + X^11),(1 + X^3 + X^4 + X^5 + X^9 + X^10 + X^11),(X^3 + X^4 + X^5 + X^9 + X^10 + X^11),(X + X^5 + X^6 + X^9),(1 + X + X^3 + X^4 + X^6 + X^10 + X^11)]
def Rmat : Fin 7→Fin 12→ZMod 2 := ![![1,1,0,0,0,1,1,0,0,1,0,0],![1,0,0,0,0,0,0,0,0,0,0,0],![0,1,0,1,1,0,1,0,0,0,1,1],![1,0,0,1,1,1,0,0,0,1,1,1],![0,0,0,1,1,1,0,0,0,1,1,1],![0,1,0,0,0,1,1,0,0,1,0,0],![1,1,0,1,1,0,1,0,0,0,1,1]]
lemma rdegree : ∀ i,(Rpoly i).natDegree<P.natDegree := by intro i; rw [P_degree]; fin_cases i <;> simp [Rpoly] <;> compute_degree!
lemma rcoeff : ∀ i (j:Fin 12),(Rpoly i).coeff j=Rmat i j := by intro i j; fin_cases i <;> fin_cases j <;> norm_num [Rpoly,Rmat,coeff_add,coeff_X_pow,coeff_X,coeff_one]
lemma label_inj : Function.Injective (fun i=>mk (Rpoly i)) := mk_labels_injective P P_monic 7 12 Rpoly rdegree Rmat rcoeff (by decide)
lemma power_label : ∀ i:Fin 7,(mk (Cpoly i))^585=mk (Rpoly i) := by
  intro i
  fin_cases i
  · exact pow0_9
  · exact pow1_9
  · exact pow2_9
  · exact pow3_9
  · exact pow4_9
  · exact pow5_9
  · exact pow6_9
lemma hc_cons : ∀ i:Fin 7, (mk (Cpoly i))=@Fin.cons 6 (fun _=>E) (mk (1 + X + X^6 + X^8 + X^10 + X^11)) (fun i=>mk (bpoly i)) i := by intro i; fin_cases i <;> rfl
lemma hinj : Function.Injective (fun i:Fin 7=>(@Fin.cons 6 (fun _=>E) (mk (1 + X + X^6 + X^8 + X^10 + X^11)) (fun i=>mk (bpoly i)) i)^(585)) := by
  intro i j h; apply label_inj; change mk (Rpoly i)=mk (Rpoly j); rw [←power_label i,←power_label j,hc_cons,hc_cons]; exact h
theorem case_partition {K F:Type*} [Field K] [Field F] [Algebra K F] [Fintype K] [Fintype F]
    [Module (ZMod 2) K] [Module (ZMod 2) F] [IsScalarTower (ZMod 2) K K] [IsScalarTower (ZMod 2) K F]
    (hK:Fintype.card K=2) (hF:Fintype.card F=4096) : hasProjectiveCircuitPartition K F 7 := by
  exact prime_witness_partition (K:=K) (F:=F) P P_irreducible hK (by norm_num [P_degree,hF]) 4 585 (by decide)
    (by norm_num [hF]) (by rw [hK]; decide) _ bindep _ zsum zne hinj
#print axioms case_partition
end Case12Q2K7
