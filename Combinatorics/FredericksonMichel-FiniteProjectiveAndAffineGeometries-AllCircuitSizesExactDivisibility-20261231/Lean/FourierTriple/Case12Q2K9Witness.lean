import Case12Q2K9
import LabelCert
open Polynomial CircuitCertificate ProjectiveTiling
open scoped BigOperators
noncomputable section
set_option linter.unreachableTactic false
set_option linter.unusedTactic false
set_option linter.unnecessarySeqFocus false
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace Case12Q2K9
local instance : Fact (Nat.Prime 2) := ⟨by decide⟩
local notation "R" => (ZMod 2)[X]
local notation "E" => AdjoinRoot P
local notation "mk" => AdjoinRoot.mk P
lemma P_monic : P.Monic := by unfold P; monicity!
def bpoly : Fin 8→R := ![(1 + X + X^4 + X^5 + X^10),(1 + X + X^3 + X^6 + X^8 + X^9 + X^10),(1 + X^3),(1 + X^2 + X^4 + X^8 + X^9 + X^11),(X + X^2 + X^7 + X^8 + X^9 + X^11),(1 + X^6 + X^10 + X^11),(1 + X + X^7 + X^9 + X^11),(X + X^2 + X^3 + X^6 + X^7 + X^8 + X^9)]
def Cpoly : Fin 9→R := ![(X + X^2 + X^3 + X^5 + X^6 + X^7 + X^9 + X^10),(1 + X + X^4 + X^5 + X^10),(1 + X + X^3 + X^6 + X^8 + X^9 + X^10),(1 + X^3),(1 + X^2 + X^4 + X^8 + X^9 + X^11),(X + X^2 + X^7 + X^8 + X^9 + X^11),(1 + X^6 + X^10 + X^11),(1 + X + X^7 + X^9 + X^11),(X + X^2 + X^3 + X^6 + X^7 + X^8 + X^9)]
def bmat : Fin 8→Fin 12→ZMod 2 := ![![1,1,0,0,1,1,0,0,0,0,1,0],![1,1,0,1,0,0,1,0,1,1,1,0],![1,0,0,1,0,0,0,0,0,0,0,0],![1,0,1,0,1,0,0,0,1,1,0,1],![0,1,1,0,0,0,0,1,1,1,0,1],![1,0,0,0,0,0,1,0,0,0,1,1],![1,1,0,0,0,0,0,1,0,1,0,1],![0,1,1,1,0,0,1,1,1,1,0,0]]
def Lmat : Fin 8→Fin 12→ZMod 2 := ![![0,0,0,0,0,1,0,0,0,0,0,0],![0,1,0,0,0,1,0,1,0,0,0,0],![1,0,1,0,0,0,0,1,0,0,1,0],![0,0,0,0,1,1,0,0,0,0,0,0],![1,1,0,1,1,0,0,0,0,0,1,0],![0,1,0,0,0,0,0,1,0,0,1,0],![0,0,1,0,1,1,0,1,0,0,0,0],![1,1,1,1,0,1,0,0,0,0,1,0]]
lemma bdegree : ∀ i,(bpoly i).natDegree<P.natDegree := by intro i; rw [P_degree]; fin_cases i <;> simp [bpoly] <;> compute_degree!
lemma bcoeff : ∀ i (j:Fin 12),(bpoly i).coeff j=bmat i j := by intro i j; fin_cases i <;> fin_cases j <;> norm_num [bpoly,bmat,coeff_add,coeff_X_pow,coeff_X,coeff_one]
lemma bleft : ∀ i j,(∑ l,Lmat i l*(bpoly j).coeff l)=if i=j then 1 else 0 := by
  simp_rw [bcoeff]
  decide
lemma bindep : LinearIndependent (ZMod 2) (fun i=>mk (bpoly i)) := linearIndependent_mk_of_left_inverse P P_monic 8 12 bpoly Lmat bdegree bleft
lemma zsum : mk (X + X^2 + X^3 + X^5 + X^6 + X^7 + X^9 + X^10)=-(∑ i:Fin 8,mk (bpoly i)) := by
  rw [eq_neg_iff_add_eq_zero]
  have h : ((X + X^2 + X^3 + X^5 + X^6 + X^7 + X^9 + X^10):R)+(∑ i:Fin 8,bpoly i)=(2:R)*(3 + 3*X + 2*X^2 + 2*X^3 + X^4 + X^5 + 2*X^6 + 2*X^7 + 2*X^8 + 3*X^9 + 2*X^10 + 2*X^11) := by simp [bpoly,Fin.sum_univ_succ]; ring
  have hh := congrArg mk h
  have hp : (2:R)=0 := CharP.cast_eq_zero R 2
  rw [hp,zero_mul,map_zero] at hh
  simpa only [map_sum,map_add] using hh
lemma zne : mk (X + X^2 + X^3 + X^5 + X^6 + X^7 + X^9 + X^10)≠0 := by
  apply AdjoinRoot.mk_ne_zero_of_natDegree_lt P_monic
  · have h : ((X + X^2 + X^3 + X^5 + X^6 + X^7 + X^9 + X^10):R).natDegree=10 := by compute_degree!
    intro he; simp [he] at h
  · rw [P_degree]; compute_degree!
lemma sq0_1 : (mk (X + X^2 + X^3 + X^5 + X^6 + X^7 + X^9 + X^10))^2=mk (X^4 + X^6 + X^10 + X^11) := by
  apply mk_pow_of_identity P _ _ (X^2 + X^4 + X^7 + X^8) (X^3 + X^5 + X^7 + 2*X^8 + X^9 + X^10 + 2*X^11 + 2*X^12 + X^13 + X^14 + X^15 + X^16 + X^17); unfold P; ring
lemma mul0_1 : mk (X^4 + X^6 + X^10 + X^11)*mk (X + X^2 + X^3 + X^5 + X^6 + X^7 + X^9 + X^10)=mk (X^5 + X^8 + X^9 + X^10 + X^11) := by
  apply mk_mul_of_identity P _ _ _ (X^6 + X^8 + X^9) (X^7 - X^8 - X^10 + X^12 + X^13 + X^15 + X^16); unfold P; ring
lemma pow0_1_even : (mk (X + X^2 + X^3 + X^5 + X^6 + X^7 + X^9 + X^10))^2=mk (X^4 + X^6 + X^10 + X^11) := by change (mk (X + X^2 + X^3 + X^5 + X^6 + X^7 + X^9 + X^10))^(1*2)=mk (X^4 + X^6 + X^10 + X^11); rw [pow_mul,pow_one,sq0_1]
lemma pow0_1 : (mk (X + X^2 + X^3 + X^5 + X^6 + X^7 + X^9 + X^10))^3=mk (X^5 + X^8 + X^9 + X^10 + X^11) := by change (mk (X + X^2 + X^3 + X^5 + X^6 + X^7 + X^9 + X^10))^(2+1)=mk (X^5 + X^8 + X^9 + X^10 + X^11); rw [pow_succ,pow0_1_even,mul0_1]
lemma sq0_2 : (mk (X^5 + X^8 + X^9 + X^10 + X^11))^2=mk (X + X^2 + X^4 + X^5 + X^7 + X^8 + X^9) := by
  apply mk_pow_of_identity P _ _ (X + X^2 + X^3 + X^5 + X^9 + X^10) (- X - X^2 - X^3 - X^4 - 2*X^5 - X^6 - 2*X^7 - X^8 - 2*X^9 - X^10 - X^11 - X^12 - X^13 - X^14 + X^16 + X^18 + 2*X^19 + X^20); unfold P; ring
lemma mul0_2 : mk (X + X^2 + X^4 + X^5 + X^7 + X^8 + X^9)*mk (X + X^2 + X^3 + X^5 + X^6 + X^7 + X^9 + X^10)=mk (1 + X + X^2 + X^4 + X^6 + X^10) := by
  apply mk_mul_of_identity P _ _ _ (1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7) (- 1 - X - X^2 - X^4 - X^5 - X^6 + X^10 + X^11 + X^14); unfold P; ring
lemma pow0_2_even : (mk (X + X^2 + X^3 + X^5 + X^6 + X^7 + X^9 + X^10))^6=mk (X + X^2 + X^4 + X^5 + X^7 + X^8 + X^9) := by change (mk (X + X^2 + X^3 + X^5 + X^6 + X^7 + X^9 + X^10))^(3*2)=mk (X + X^2 + X^4 + X^5 + X^7 + X^8 + X^9); rw [pow_mul,pow0_1,sq0_2]
lemma pow0_2 : (mk (X + X^2 + X^3 + X^5 + X^6 + X^7 + X^9 + X^10))^7=mk (1 + X + X^2 + X^4 + X^6 + X^10) := by change (mk (X + X^2 + X^3 + X^5 + X^6 + X^7 + X^9 + X^10))^(6+1)=mk (1 + X + X^2 + X^4 + X^6 + X^10); rw [pow_succ,pow0_2_even,mul0_2]
lemma sq0_3 : (mk (1 + X + X^2 + X^4 + X^6 + X^10))^2=mk (X^3 + X^5 + X^6 + X^7 + X^8 + X^10) := by
  apply mk_pow_of_identity P _ _ (1 + X^3 + X^5 + X^6 + X^7 + X^8) (X + X^2 + X^4 - X^5 + X^6 - X^7 - X^8 - X^9 - X^11 - X^13 - X^15 - X^17 - X^18 - X^19); unfold P; ring
lemma pow0_3 : (mk (X + X^2 + X^3 + X^5 + X^6 + X^7 + X^9 + X^10))^14=mk (X^3 + X^5 + X^6 + X^7 + X^8 + X^10) := by change (mk (X + X^2 + X^3 + X^5 + X^6 + X^7 + X^9 + X^10))^(7*2)=mk (X^3 + X^5 + X^6 + X^7 + X^8 + X^10); rw [pow_mul,pow0_2,sq0_3]
lemma sq0_4 : (mk (X^3 + X^5 + X^6 + X^7 + X^8 + X^10))^2=mk (X^4 + X^5 + X^6 + X^8 + X^9) := by
  apply mk_pow_of_identity P _ _ (X^4 + X^5 + X^6 + X^7 + X^8) (- X^4 - X^5 - X^6 - X^7 - X^8 - X^9 + X^11 + 2*X^13 + X^14 + X^15 - X^19); unfold P; ring
lemma pow0_4 : (mk (X + X^2 + X^3 + X^5 + X^6 + X^7 + X^9 + X^10))^28=mk (X^4 + X^5 + X^6 + X^8 + X^9) := by change (mk (X + X^2 + X^3 + X^5 + X^6 + X^7 + X^9 + X^10))^(14*2)=mk (X^4 + X^5 + X^6 + X^8 + X^9); rw [pow_mul,pow0_3,sq0_4]
lemma sq0_5 : (mk (X^4 + X^5 + X^6 + X^8 + X^9))^2=mk (1 + X^8 + X^9) := by
  apply mk_pow_of_identity P _ _ (1 + X^2 + X^5 + X^6) (- 1 - X^2 - X^4 - X^5 - X^6 - X^7 - X^8 + X^12 + X^13 + X^14 + X^15); unfold P; ring
lemma pow0_5 : (mk (X + X^2 + X^3 + X^5 + X^6 + X^7 + X^9 + X^10))^56=mk (1 + X^8 + X^9) := by change (mk (X + X^2 + X^3 + X^5 + X^6 + X^7 + X^9 + X^10))^(28*2)=mk (1 + X^8 + X^9); rw [pow_mul,pow0_4,sq0_5]
lemma sq0_6 : (mk (1 + X^8 + X^9))^2=mk (1 + X^2 + X^4 + X^5 + X^8 + X^9 + X^10 + X^11) := by
  apply mk_pow_of_identity P _ _ (X^2 + X^5 + X^6) (- X^2 - X^4 - X^5 - X^6 - X^7 - 2*X^10 - X^11 - X^13 - X^14); unfold P; ring
lemma mul0_6 : mk (1 + X^2 + X^4 + X^5 + X^8 + X^9 + X^10 + X^11)*mk (X + X^2 + X^3 + X^5 + X^6 + X^7 + X^9 + X^10)=mk (X^5 + X^6 + X^7 + X^9 + X^10 + X^11) := by
  apply mk_mul_of_identity P _ _ _ (X + X^2 + X^3 + X^7 + X^8 + X^9) (X^10 + X^11 + X^12 + X^14 + X^15 + X^16 + X^17 + X^18); unfold P; ring
lemma pow0_6_even : (mk (X + X^2 + X^3 + X^5 + X^6 + X^7 + X^9 + X^10))^112=mk (1 + X^2 + X^4 + X^5 + X^8 + X^9 + X^10 + X^11) := by change (mk (X + X^2 + X^3 + X^5 + X^6 + X^7 + X^9 + X^10))^(56*2)=mk (1 + X^2 + X^4 + X^5 + X^8 + X^9 + X^10 + X^11); rw [pow_mul,pow0_5,sq0_6]
lemma pow0_6 : (mk (X + X^2 + X^3 + X^5 + X^6 + X^7 + X^9 + X^10))^113=mk (X^5 + X^6 + X^7 + X^9 + X^10 + X^11) := by change (mk (X + X^2 + X^3 + X^5 + X^6 + X^7 + X^9 + X^10))^(112+1)=mk (X^5 + X^6 + X^7 + X^9 + X^10 + X^11); rw [pow_succ,pow0_6_even,mul0_6]
lemma sq0_7 : (mk (X^5 + X^6 + X^7 + X^9 + X^10 + X^11))^2=mk (X + X^2 + X^3 + X^6 + X^8 + X^11) := by
  apply mk_pow_of_identity P _ _ (X + X^2 + X^4 + X^5 + X^9 + X^10) (- X - X^2 - X^3 - X^4 - X^5 - 2*X^6 - X^7 - X^8 - 2*X^9 - X^10 - X^13 + X^15 + 2*X^16 + X^17 + X^18 + X^19 + X^20); unfold P; ring
lemma mul0_7 : mk (X + X^2 + X^3 + X^6 + X^8 + X^11)*mk (X + X^2 + X^3 + X^5 + X^6 + X^7 + X^9 + X^10)=mk (1 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^11) := by
  apply mk_mul_of_identity P _ _ _ (1 + X^3 + X^4 + X^5 + X^9) (- 1 - X^5 + X^10 + X^12 + X^13 + X^18); unfold P; ring
lemma pow0_7_even : (mk (X + X^2 + X^3 + X^5 + X^6 + X^7 + X^9 + X^10))^226=mk (X + X^2 + X^3 + X^6 + X^8 + X^11) := by change (mk (X + X^2 + X^3 + X^5 + X^6 + X^7 + X^9 + X^10))^(113*2)=mk (X + X^2 + X^3 + X^6 + X^8 + X^11); rw [pow_mul,pow0_6,sq0_7]
lemma pow0_7 : (mk (X + X^2 + X^3 + X^5 + X^6 + X^7 + X^9 + X^10))^227=mk (1 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^11) := by change (mk (X + X^2 + X^3 + X^5 + X^6 + X^7 + X^9 + X^10))^(226+1)=mk (1 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^11); rw [pow_succ,pow0_7_even,mul0_7]
lemma sq0_8 : (mk (1 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^11))^2=mk (1 + X^7 + X^8 + X^11) := by
  apply mk_pow_of_identity P _ _ (X^6 + X^7 + X^8 + X^9 + X^10) (X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + 2*X^9 + X^10 + 2*X^11 + 2*X^12 + 2*X^13 + 2*X^14 + 2*X^15 + 2*X^16 + X^17 - X^21); unfold P; ring
lemma mul0_8 : mk (1 + X^7 + X^8 + X^11)*mk (X + X^2 + X^3 + X^5 + X^6 + X^7 + X^9 + X^10)=mk (1 + X^2 + X^3 + X^6 + X^7 + X^8 + X^9) := by
  apply mk_mul_of_identity P _ _ _ (1 + X + X^2 + X^3 + X^9) (- 1 - X^2 - X^3 - X^4 - X^5 - X^6 - X^7 - X^8 + X^10 - X^11 + X^16 + X^17 + X^18); unfold P; ring
lemma pow0_8_even : (mk (X + X^2 + X^3 + X^5 + X^6 + X^7 + X^9 + X^10))^454=mk (1 + X^7 + X^8 + X^11) := by change (mk (X + X^2 + X^3 + X^5 + X^6 + X^7 + X^9 + X^10))^(227*2)=mk (1 + X^7 + X^8 + X^11); rw [pow_mul,pow0_7,sq0_8]
lemma pow0_8 : (mk (X + X^2 + X^3 + X^5 + X^6 + X^7 + X^9 + X^10))^455=mk (1 + X^2 + X^3 + X^6 + X^7 + X^8 + X^9) := by change (mk (X + X^2 + X^3 + X^5 + X^6 + X^7 + X^9 + X^10))^(454+1)=mk (1 + X^2 + X^3 + X^6 + X^7 + X^8 + X^9); rw [pow_succ,pow0_8_even,mul0_8]
lemma sq1_1 : (mk (1 + X + X^4 + X^5 + X^10))^2=mk (1 + X^2 + X^3 + X^6 + X^7 + X^11) := by
  apply mk_pow_of_identity P _ _ (X^3 + X^5 + X^6 + X^7 + X^8) (X - X^3 + X^4 + X^5 - 2*X^7 - X^8 - X^11 - X^12 - X^13 - X^16 - X^17 - X^18 - X^19); unfold P; ring
lemma mul1_1 : mk (1 + X^2 + X^3 + X^6 + X^7 + X^11)*mk (1 + X + X^4 + X^5 + X^10)=mk (X + X^4 + X^5 + X^6 + X^8 + X^9 + X^10 + X^11) := by
  apply mk_mul_of_identity P _ _ _ (1 + X^5 + X^6 + X^7 + X^8 + X^9) (X^3 - X^5 + X^7 - X^8 - 2*X^9 - X^10 - X^11 - X^13 - X^14 - X^17 - X^18 - X^19 - X^20); unfold P; ring
lemma pow1_1_even : (mk (1 + X + X^4 + X^5 + X^10))^2=mk (1 + X^2 + X^3 + X^6 + X^7 + X^11) := by change (mk (1 + X + X^4 + X^5 + X^10))^(1*2)=mk (1 + X^2 + X^3 + X^6 + X^7 + X^11); rw [pow_mul,pow_one,sq1_1]
lemma pow1_1 : (mk (1 + X + X^4 + X^5 + X^10))^3=mk (X + X^4 + X^5 + X^6 + X^8 + X^9 + X^10 + X^11) := by change (mk (1 + X + X^4 + X^5 + X^10))^(2+1)=mk (X + X^4 + X^5 + X^6 + X^8 + X^9 + X^10 + X^11); rw [pow_succ,pow1_1_even,mul1_1]
lemma sq1_2 : (mk (X + X^4 + X^5 + X^6 + X^8 + X^9 + X^10 + X^11))^2=mk (1 + X + X^2 + X^7 + X^8 + X^9 + X^11) := by
  apply mk_pow_of_identity P _ _ (1 + X + X^2 + X^3 + X^5 + X^9 + X^10) (- 1 - X - X^2 - X^3 - X^4 - X^5 - X^7 - X^8 + X^10 + X^12 + X^14 + 2*X^15 + 2*X^16 + X^17 + X^18 + 2*X^19 + X^20); unfold P; ring
lemma mul1_2 : mk (1 + X + X^2 + X^7 + X^8 + X^9 + X^11)*mk (1 + X + X^4 + X^5 + X^10)=mk (1 + X^2 + X^3 + X^4 + X^5 + X^6 + X^8 + X^9 + X^11) := by
  apply mk_mul_of_identity P _ _ _ (X^2 + X^4 + X^5 + X^6 + X^8 + X^9) (X - X^4 - X^6 - X^8 - X^9 - X^10 + X^12 - X^13 - X^14 - X^16 - X^17 - X^20); unfold P; ring
lemma pow1_2_even : (mk (1 + X + X^4 + X^5 + X^10))^6=mk (1 + X + X^2 + X^7 + X^8 + X^9 + X^11) := by change (mk (1 + X + X^4 + X^5 + X^10))^(3*2)=mk (1 + X + X^2 + X^7 + X^8 + X^9 + X^11); rw [pow_mul,pow1_1,sq1_2]
lemma pow1_2 : (mk (1 + X + X^4 + X^5 + X^10))^7=mk (1 + X^2 + X^3 + X^4 + X^5 + X^6 + X^8 + X^9 + X^11) := by change (mk (1 + X + X^4 + X^5 + X^10))^(6+1)=mk (1 + X^2 + X^3 + X^4 + X^5 + X^6 + X^8 + X^9 + X^11); rw [pow_succ,pow1_2_even,mul1_2]
lemma sq1_3 : (mk (1 + X^2 + X^3 + X^4 + X^5 + X^6 + X^8 + X^9 + X^11))^2=mk (X + X^3 + X^4 + X^9 + X^10) := by
  apply mk_pow_of_identity P _ _ (1 + X + X^2 + X^6 + X^7 + X^8 + X^9 + X^10) (- X + X^5 + X^6 + X^7 + 2*X^8 + X^9 + 2*X^11 + X^13 + X^14 + X^15 + X^16 + X^17 - X^18 - X^21); unfold P; ring
lemma pow1_3 : (mk (1 + X + X^4 + X^5 + X^10))^14=mk (X + X^3 + X^4 + X^9 + X^10) := by change (mk (1 + X + X^4 + X^5 + X^10))^(7*2)=mk (X + X^3 + X^4 + X^9 + X^10); rw [pow_mul,pow1_2,sq1_3]
lemma sq1_4 : (mk (X + X^3 + X^4 + X^9 + X^10))^2=mk (X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11) := by
  apply mk_pow_of_identity P _ _ (X + X^4 + X^7 + X^8) (- X - X^3 - X^6 - X^8 - 2*X^9 - X^12 + X^13 + X^14 - X^15 - X^16); unfold P; ring
lemma pow1_4 : (mk (1 + X + X^4 + X^5 + X^10))^28=mk (X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11) := by change (mk (1 + X + X^4 + X^5 + X^10))^(14*2)=mk (X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11); rw [pow_mul,pow1_3,sq1_4]
lemma sq1_5 : (mk (X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11))^2=mk (X^2 + X^3 + X^4 + X^6 + X^10) := by
  apply mk_pow_of_identity P _ _ (X^3 + X^5 + X^9 + X^10) (X^4 + X^5 + 2*X^6 + 2*X^7 + 3*X^8 + 3*X^9 + 3*X^10 + 4*X^11 + 5*X^12 + 4*X^13 + 3*X^14 + 3*X^15 + 3*X^16 + 2*X^17 + 2*X^18 + 2*X^19 + X^20); unfold P; ring
lemma pow1_5 : (mk (1 + X + X^4 + X^5 + X^10))^56=mk (X^2 + X^3 + X^4 + X^6 + X^10) := by change (mk (1 + X + X^4 + X^5 + X^10))^(28*2)=mk (X^2 + X^3 + X^4 + X^6 + X^10); rw [pow_mul,pow1_4,sq1_5]
lemma sq1_6 : (mk (X^2 + X^3 + X^4 + X^6 + X^10))^2=mk (1 + X^2 + X^3 + X^5 + X^7 + X^8 + X^10) := by
  apply mk_pow_of_identity P _ _ (1 + X^3 + X^5 + X^6 + X^7 + X^8) (- 1 - X^2 - X^3 - X^5 + X^6 - X^7 - X^8 - X^10 - 2*X^11 - X^15 - X^17 - X^18 - X^19); unfold P; ring
lemma mul1_6 : mk (1 + X^2 + X^3 + X^5 + X^7 + X^8 + X^10)*mk (1 + X + X^4 + X^5 + X^10)=mk (X + X^3 + X^4 + X^5 + X^10 + X^11) := by
  apply mk_mul_of_identity P _ _ _ (1 + X^3 + X^5 + X^7 + X^8) (- X^5 + X^6 - X^11 - X^16 - X^19); unfold P; ring
lemma pow1_6_even : (mk (1 + X + X^4 + X^5 + X^10))^112=mk (1 + X^2 + X^3 + X^5 + X^7 + X^8 + X^10) := by change (mk (1 + X + X^4 + X^5 + X^10))^(56*2)=mk (1 + X^2 + X^3 + X^5 + X^7 + X^8 + X^10); rw [pow_mul,pow1_5,sq1_6]
lemma pow1_6 : (mk (1 + X + X^4 + X^5 + X^10))^113=mk (X + X^3 + X^4 + X^5 + X^10 + X^11) := by change (mk (1 + X + X^4 + X^5 + X^10))^(112+1)=mk (X + X^3 + X^4 + X^5 + X^10 + X^11); rw [pow_succ,pow1_6_even,mul1_6]
lemma sq1_7 : (mk (X + X^3 + X^4 + X^5 + X^10 + X^11))^2=mk (X + X^2 + X^6 + X^7 + X^8 + X^10 + X^11) := by
  apply mk_pow_of_identity P _ _ (X + X^3 + X^6 + X^9 + X^10) (- X - X^3 + X^4 - X^10 - X^11 + X^15 + X^16 - X^17 - X^18); unfold P; ring
lemma mul1_7 : mk (X + X^2 + X^6 + X^7 + X^8 + X^10 + X^11)*mk (1 + X + X^4 + X^5 + X^10)=mk (X^3 + X^4 + X^7 + X^8 + X^9) := by
  apply mk_mul_of_identity P _ _ _ (X + X^3 + X^4 + X^5 + X^6 + X^9) (X^2 - X^3 - X^4 - X^5 - X^8 - 2*X^9 + X^11 + X^12 - X^13 - X^14 - X^17); unfold P; ring
lemma pow1_7_even : (mk (1 + X + X^4 + X^5 + X^10))^226=mk (X + X^2 + X^6 + X^7 + X^8 + X^10 + X^11) := by change (mk (1 + X + X^4 + X^5 + X^10))^(113*2)=mk (X + X^2 + X^6 + X^7 + X^8 + X^10 + X^11); rw [pow_mul,pow1_6,sq1_7]
lemma pow1_7 : (mk (1 + X + X^4 + X^5 + X^10))^227=mk (X^3 + X^4 + X^7 + X^8 + X^9) := by change (mk (1 + X + X^4 + X^5 + X^10))^(226+1)=mk (X^3 + X^4 + X^7 + X^8 + X^9); rw [pow_succ,pow1_7_even,mul1_7]
lemma sq1_8 : (mk (X^3 + X^4 + X^7 + X^8 + X^9))^2=mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8) := by
  apply mk_pow_of_identity P _ _ (1 + X + X^5 + X^6) (- 1 - X - X^2 - X^3 - X^4 - 2*X^5 - X^6 - X^8 - X^9 + X^11 + X^12 + X^15 + X^16); unfold P; ring
lemma mul1_8 : mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8)*mk (1 + X + X^4 + X^5 + X^10)=mk (1) := by
  apply mk_mul_of_identity P _ _ _ (X^4 + X^6) (X + X^2 + X^3 + X^4 + 2*X^5 + X^6 + 2*X^7 + X^8 + X^9 + X^10 + X^11 + X^12 + X^13); unfold P; ring
lemma pow1_8_even : (mk (1 + X + X^4 + X^5 + X^10))^454=mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8) := by change (mk (1 + X + X^4 + X^5 + X^10))^(227*2)=mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8); rw [pow_mul,pow1_7,sq1_8]
lemma pow1_8 : (mk (1 + X + X^4 + X^5 + X^10))^455=mk (1) := by change (mk (1 + X + X^4 + X^5 + X^10))^(454+1)=mk (1); rw [pow_succ,pow1_8_even,mul1_8]
lemma sq2_1 : (mk (1 + X + X^3 + X^6 + X^8 + X^9 + X^10))^2=mk (X^2 + X^3 + X^7 + X^8 + X^9 + X^11) := by
  apply mk_pow_of_identity P _ _ (1 + X^2 + X^3 + X^7 + X^8) (X - X^2 - X^5 + X^6 - X^7 - X^8 + 2*X^9 + X^10 + X^16 + X^17 + X^18); unfold P; ring
lemma mul2_1 : mk (X^2 + X^3 + X^7 + X^8 + X^9 + X^11)*mk (1 + X + X^3 + X^6 + X^8 + X^9 + X^10)=mk (1 + X^3 + X^4 + X^7 + X^11) := by
  apply mk_mul_of_identity P _ _ _ (1 + X^3 + X^4 + X^5 + X^9) (- 1 - X^4 - X^5 - X^7 + X^10 + X^12 + X^17 + X^18 + X^19); unfold P; ring
lemma pow2_1_even : (mk (1 + X + X^3 + X^6 + X^8 + X^9 + X^10))^2=mk (X^2 + X^3 + X^7 + X^8 + X^9 + X^11) := by change (mk (1 + X + X^3 + X^6 + X^8 + X^9 + X^10))^(1*2)=mk (X^2 + X^3 + X^7 + X^8 + X^9 + X^11); rw [pow_mul,pow_one,sq2_1]
lemma pow2_1 : (mk (1 + X + X^3 + X^6 + X^8 + X^9 + X^10))^3=mk (1 + X^3 + X^4 + X^7 + X^11) := by change (mk (1 + X + X^3 + X^6 + X^8 + X^9 + X^10))^(2+1)=mk (1 + X^3 + X^4 + X^7 + X^11); rw [pow_succ,pow2_1_even,mul2_1]
lemma sq2_2 : (mk (1 + X^3 + X^4 + X^7 + X^11))^2=mk (X^7 + X^8 + X^9 + X^11) := by
  apply mk_pow_of_identity P _ _ (1 + X^2 + X^5 + X^7 + X^8 + X^9 + X^10) (- X^2 + X^3 - X^5 - X^8 - 2*X^9 - X^10 - 2*X^12 - 2*X^13 - X^16 - X^17 - X^19 - X^20 - X^21); unfold P; ring
lemma mul2_2 : mk (X^7 + X^8 + X^9 + X^11)*mk (1 + X + X^3 + X^6 + X^8 + X^9 + X^10)=mk (X + X^4 + X^5 + X^7 + X^10) := by
  apply mk_mul_of_identity P _ _ _ (X + X^3 + X^4 + X^5 + X^9) (- X - X^3 - X^4 - 2*X^5 - X^6 - X^7 - X^9 - X^13 + X^17 + X^18 + X^19); unfold P; ring
lemma pow2_2_even : (mk (1 + X + X^3 + X^6 + X^8 + X^9 + X^10))^6=mk (X^7 + X^8 + X^9 + X^11) := by change (mk (1 + X + X^3 + X^6 + X^8 + X^9 + X^10))^(3*2)=mk (X^7 + X^8 + X^9 + X^11); rw [pow_mul,pow2_1,sq2_2]
lemma pow2_2 : (mk (1 + X + X^3 + X^6 + X^8 + X^9 + X^10))^7=mk (X + X^4 + X^5 + X^7 + X^10) := by change (mk (1 + X + X^3 + X^6 + X^8 + X^9 + X^10))^(6+1)=mk (X + X^4 + X^5 + X^7 + X^10); rw [pow_succ,pow2_2_even,mul2_2]
lemma sq2_3 : (mk (X + X^4 + X^5 + X^7 + X^10))^2=mk (1 + X + X^2 + X^6 + X^8 + X^9 + X^10) := by
  apply mk_pow_of_identity P _ _ (1 + X + X^2 + X^3 + X^5 + X^6 + X^7 + X^8) (- 1 - X - X^2 - X^3 - X^4 - X^5 - X^6 - 2*X^7 - X^8 - X^9 - 2*X^10 - X^12 - 2*X^13 - X^16 - X^18 - X^19); unfold P; ring
lemma pow2_3 : (mk (1 + X + X^3 + X^6 + X^8 + X^9 + X^10))^14=mk (1 + X + X^2 + X^6 + X^8 + X^9 + X^10) := by change (mk (1 + X + X^3 + X^6 + X^8 + X^9 + X^10))^(7*2)=mk (1 + X + X^2 + X^6 + X^8 + X^9 + X^10); rw [pow_mul,pow2_2,sq2_3]
lemma sq2_4 : (mk (1 + X + X^2 + X^6 + X^8 + X^9 + X^10))^2=mk (X^2 + X^3 + X^4 + X^6 + X^7 + X^8 + X^9 + X^11) := by
  apply mk_pow_of_identity P _ _ (1 + X^2 + X^3 + X^7 + X^8) (X - X^4 - X^5 - X^7 + X^9 + 2*X^10 - X^13 + X^16 + X^17 + X^18); unfold P; ring
lemma pow2_4 : (mk (1 + X + X^3 + X^6 + X^8 + X^9 + X^10))^28=mk (X^2 + X^3 + X^4 + X^6 + X^7 + X^8 + X^9 + X^11) := by change (mk (1 + X + X^3 + X^6 + X^8 + X^9 + X^10))^(14*2)=mk (X^2 + X^3 + X^4 + X^6 + X^7 + X^8 + X^9 + X^11); rw [pow_mul,pow2_3,sq2_4]
lemma sq2_5 : (mk (X^2 + X^3 + X^4 + X^6 + X^7 + X^8 + X^9 + X^11))^2=mk (X^4 + X^7 + X^8 + X^10 + X^11) := by
  apply mk_pow_of_identity P _ _ (X^6 + X^7 + X^8 + X^9 + X^10) (X^5 + X^6 + X^9 + X^10 + X^11 + X^12 + 2*X^13 + X^14 + 2*X^15 + X^16 + X^17 - X^21); unfold P; ring
lemma pow2_5 : (mk (1 + X + X^3 + X^6 + X^8 + X^9 + X^10))^56=mk (X^4 + X^7 + X^8 + X^10 + X^11) := by change (mk (1 + X + X^3 + X^6 + X^8 + X^9 + X^10))^(28*2)=mk (X^4 + X^7 + X^8 + X^10 + X^11); rw [pow_mul,pow2_4,sq2_5]
lemma sq2_6 : (mk (X^4 + X^7 + X^8 + X^10 + X^11))^2=mk (1 + X + X^2 + X^3 + X^6 + X^9 + X^11) := by
  apply mk_pow_of_identity P _ _ (1 + X + X^4 + X^6 + X^9 + X^10) (- 1 - X - X^2 - X^3 - X^4 - X^5 - 2*X^6 - X^8 - 2*X^9 - X^10 - X^11 - X^12 - X^13 + X^15 + X^18 + X^19); unfold P; ring
lemma mul2_6 : mk (1 + X + X^2 + X^3 + X^6 + X^9 + X^11)*mk (1 + X + X^3 + X^6 + X^8 + X^9 + X^10)=mk (X + X^3 + X^4 + X^6) := by
  apply mk_mul_of_identity P _ _ _ (1 + X + X^2 + X^3 + X^4 + X^6 + X^9) (- X^4 - X^5 - X^6 - X^8 + X^9 + X^10 + X^12 - X^13 - X^14 + X^19); unfold P; ring
lemma pow2_6_even : (mk (1 + X + X^3 + X^6 + X^8 + X^9 + X^10))^112=mk (1 + X + X^2 + X^3 + X^6 + X^9 + X^11) := by change (mk (1 + X + X^3 + X^6 + X^8 + X^9 + X^10))^(56*2)=mk (1 + X + X^2 + X^3 + X^6 + X^9 + X^11); rw [pow_mul,pow2_5,sq2_6]
lemma pow2_6 : (mk (1 + X + X^3 + X^6 + X^8 + X^9 + X^10))^113=mk (X + X^3 + X^4 + X^6) := by change (mk (1 + X + X^3 + X^6 + X^8 + X^9 + X^10))^(112+1)=mk (X + X^3 + X^4 + X^6); rw [pow_succ,pow2_6_even,mul2_6]
lemma sq2_7 : (mk (X + X^3 + X^4 + X^6))^2=mk (1 + X^4 + X^5 + X^6 + X^11) := by
  apply mk_pow_of_identity P _ _ (1) (- 1 + 2*X^7 + X^9 + X^10 - X^11); unfold P; ring
lemma mul2_7 : mk (1 + X^4 + X^5 + X^6 + X^11)*mk (1 + X + X^3 + X^6 + X^8 + X^9 + X^10)=mk (X^3 + X^4 + X^8 + X^10 + X^11) := by
  apply mk_mul_of_identity P _ _ _ (1 + X + X^2 + X^3 + X^5 + X^6 + X^7 + X^9) (- X^2 - X^3 - X^4 - X^5 - X^7 - X^8 - X^9 - X^10 - 2*X^11 - X^13 - X^17 - X^18); unfold P; ring
lemma pow2_7_even : (mk (1 + X + X^3 + X^6 + X^8 + X^9 + X^10))^226=mk (1 + X^4 + X^5 + X^6 + X^11) := by change (mk (1 + X + X^3 + X^6 + X^8 + X^9 + X^10))^(113*2)=mk (1 + X^4 + X^5 + X^6 + X^11); rw [pow_mul,pow2_6,sq2_7]
lemma pow2_7 : (mk (1 + X + X^3 + X^6 + X^8 + X^9 + X^10))^227=mk (X^3 + X^4 + X^8 + X^10 + X^11) := by change (mk (1 + X + X^3 + X^6 + X^8 + X^9 + X^10))^(226+1)=mk (X^3 + X^4 + X^8 + X^10 + X^11); rw [pow_succ,pow2_7_even,mul2_7]
lemma sq2_8 : (mk (X^3 + X^4 + X^8 + X^10 + X^11))^2=mk (X^2 + X^7 + X^8 + X^10) := by
  apply mk_pow_of_identity P _ _ (X^2 + X^4 + X^6 + X^9 + X^10) (- X^2 - X^4 - X^6 - X^8 - X^9 - 2*X^10 - X^17 + X^19); unfold P; ring
lemma mul2_8 : mk (X^2 + X^7 + X^8 + X^10)*mk (1 + X + X^3 + X^6 + X^8 + X^9 + X^10)=mk (1 + X + X^3 + X^4 + X^6 + X^11) := by
  apply mk_mul_of_identity P _ _ _ (1 + X + X^3 + X^8) (- 1 - X - X^3 - X^4 - X^5 - X^6 + X^10 - X^12 + X^16 + X^17 + X^18); unfold P; ring
lemma pow2_8_even : (mk (1 + X + X^3 + X^6 + X^8 + X^9 + X^10))^454=mk (X^2 + X^7 + X^8 + X^10) := by change (mk (1 + X + X^3 + X^6 + X^8 + X^9 + X^10))^(227*2)=mk (X^2 + X^7 + X^8 + X^10); rw [pow_mul,pow2_7,sq2_8]
lemma pow2_8 : (mk (1 + X + X^3 + X^6 + X^8 + X^9 + X^10))^455=mk (1 + X + X^3 + X^4 + X^6 + X^11) := by change (mk (1 + X + X^3 + X^6 + X^8 + X^9 + X^10))^(454+1)=mk (1 + X + X^3 + X^4 + X^6 + X^11); rw [pow_succ,pow2_8_even,mul2_8]
lemma sq3_1 : (mk (1 + X^3))^2=mk (1 + X^6) := by
  apply mk_pow_of_identity P _ _ 0 (X^3); unfold P; ring
lemma mul3_1 : mk (1 + X^6)*mk (1 + X^3)=mk (1 + X^3 + X^6 + X^9) := by
  apply mk_mul_of_identity P _ _ _ 0 0; unfold P; ring
lemma pow3_1_even : (mk (1 + X^3))^2=mk (1 + X^6) := by change (mk (1 + X^3))^(1*2)=mk (1 + X^6); rw [pow_mul,pow_one,sq3_1]
lemma pow3_1 : (mk (1 + X^3))^3=mk (1 + X^3 + X^6 + X^9) := by change (mk (1 + X^3))^(2+1)=mk (1 + X^3 + X^6 + X^9); rw [pow_succ,pow3_1_even,mul3_1]
lemma sq3_2 : (mk (1 + X^3 + X^6 + X^9))^2=mk (X + X^2 + X^9 + X^11) := by
  apply mk_pow_of_identity P _ _ (1 + X + X^3 + X^4 + X^5 + X^6) (- X - X^2 - X^4 - 2*X^5 - X^7 - 2*X^8 - X^10 - 2*X^11 - X^13 - X^14 - X^16 - X^17); unfold P; ring
lemma mul3_2 : mk (X + X^2 + X^9 + X^11)*mk (1 + X^3)=mk (X^3 + X^7 + X^10 + X^11) := by
  apply mk_mul_of_identity P _ _ _ (X + X^2) (- X^3 - X^6 - X^7 - X^10 - X^13); unfold P; ring
lemma pow3_2_even : (mk (1 + X^3))^6=mk (X + X^2 + X^9 + X^11) := by change (mk (1 + X^3))^(3*2)=mk (X + X^2 + X^9 + X^11); rw [pow_mul,pow3_1,sq3_2]
lemma pow3_2 : (mk (1 + X^3))^7=mk (X^3 + X^7 + X^10 + X^11) := by change (mk (1 + X^3))^(6+1)=mk (X^3 + X^7 + X^10 + X^11); rw [pow_succ,pow3_2_even,mul3_2]
lemma sq3_3 : (mk (X^3 + X^7 + X^10 + X^11))^2=mk (1 + X^3 + X^6 + X^8 + X^9 + X^10) := by
  apply mk_pow_of_identity P _ _ (1 + X^2 + X^3 + X^6 + X^9 + X^10) (- 1 - X^2 - X^3 - X^4 - X^5 - X^6 - X^7 - 2*X^8 - X^9 - X^10 - 2*X^11 - X^12 - X^14 - X^15); unfold P; ring
lemma pow3_3 : (mk (1 + X^3))^14=mk (1 + X^3 + X^6 + X^8 + X^9 + X^10) := by change (mk (1 + X^3))^(7*2)=mk (1 + X^3 + X^6 + X^8 + X^9 + X^10); rw [pow_mul,pow3_2,sq3_3]
lemma sq3_4 : (mk (1 + X^3 + X^6 + X^8 + X^9 + X^10))^2=mk (X^3 + X^7 + X^8 + X^9 + X^11) := by
  apply mk_pow_of_identity P _ _ (1 + X^2 + X^3 + X^7 + X^8) (- X^2 - X^4 - X^5 + X^6 - 2*X^7 - X^8 + X^9 - X^11 + X^16 + X^17 + X^18); unfold P; ring
lemma pow3_4 : (mk (1 + X^3))^28=mk (X^3 + X^7 + X^8 + X^9 + X^11) := by change (mk (1 + X^3))^(14*2)=mk (X^3 + X^7 + X^8 + X^9 + X^11); rw [pow_mul,pow3_3,sq3_4]
lemma sq3_5 : (mk (X^3 + X^7 + X^8 + X^9 + X^11))^2=mk (1 + X^2 + X^4 + X^5 + X^7 + X^8 + X^10) := by
  apply mk_pow_of_identity P _ _ (1 + X^6 + X^7 + X^8 + X^9 + X^10) (- 1 - X^2 - X^4 - X^5 - X^7 - 2*X^8 - X^9 - X^10 - X^11 - X^12 - X^13 + X^16 - X^21); unfold P; ring
lemma pow3_5 : (mk (1 + X^3))^56=mk (1 + X^2 + X^4 + X^5 + X^7 + X^8 + X^10) := by change (mk (1 + X^3))^(28*2)=mk (1 + X^2 + X^4 + X^5 + X^7 + X^8 + X^10); rw [pow_mul,pow3_4,sq3_5]
lemma sq3_6 : (mk (1 + X^2 + X^4 + X^5 + X^7 + X^8 + X^10))^2=mk (X^2 + X^4 + X^8 + X^9 + X^11) := by
  apply mk_pow_of_identity P _ _ (1 + X^4 + X^5 + X^6 + X^7 + X^8) (X^7 - X^8 + X^10 - X^11 + X^12 + X^14 + X^15 - X^16 - X^19); unfold P; ring
lemma mul3_6 : mk (X^2 + X^4 + X^8 + X^9 + X^11)*mk (1 + X^3)=mk (X + X^3 + X^8 + X^10) := by
  apply mk_mul_of_identity P _ _ _ (X + X^2) (- X - X^3 - X^6 - X^10 + X^11 - X^13); unfold P; ring
lemma pow3_6_even : (mk (1 + X^3))^112=mk (X^2 + X^4 + X^8 + X^9 + X^11) := by change (mk (1 + X^3))^(56*2)=mk (X^2 + X^4 + X^8 + X^9 + X^11); rw [pow_mul,pow3_5,sq3_6]
lemma pow3_6 : (mk (1 + X^3))^113=mk (X + X^3 + X^8 + X^10) := by change (mk (1 + X^3))^(112+1)=mk (X + X^3 + X^8 + X^10); rw [pow_succ,pow3_6_even,mul3_6]
lemma sq3_7 : (mk (X + X^3 + X^8 + X^10))^2=mk (X + X^3 + X^6 + X^7 + X^8) := by
  apply mk_pow_of_identity P _ _ (X + X^2 + X^4 + X^5 + X^6 + X^7 + X^8) (- X - X^3 - X^5 - 2*X^6 - 2*X^7 - 2*X^8 - X^9 - 2*X^10 + X^11 - 2*X^12 - X^13 - X^14 - X^15 - X^16 - X^17 - X^19); unfold P; ring
lemma mul3_7 : mk (X + X^3 + X^6 + X^7 + X^8)*mk (1 + X^3)=mk (X + X^3 + X^4 + X^7 + X^8 + X^9 + X^10 + X^11) := by
  apply mk_mul_of_identity P _ _ _ 0 (X^6); unfold P; ring
lemma pow3_7_even : (mk (1 + X^3))^226=mk (X + X^3 + X^6 + X^7 + X^8) := by change (mk (1 + X^3))^(113*2)=mk (X + X^3 + X^6 + X^7 + X^8); rw [pow_mul,pow3_6,sq3_7]
lemma pow3_7 : (mk (1 + X^3))^227=mk (X + X^3 + X^4 + X^7 + X^8 + X^9 + X^10 + X^11) := by change (mk (1 + X^3))^(226+1)=mk (X + X^3 + X^4 + X^7 + X^8 + X^9 + X^10 + X^11); rw [pow_succ,pow3_7_even,mul3_7]
lemma sq3_8 : (mk (X + X^3 + X^4 + X^7 + X^8 + X^9 + X^10 + X^11))^2=mk (1 + X^3 + X^4 + X^5 + X^6 + X^8 + X^11) := by
  apply mk_pow_of_identity P _ _ (1 + X^3 + X^5 + X^9 + X^10) (- 1 - X^3 - X^5 + X^10 + X^11 + 2*X^12 + X^13 + X^14 + X^15 + X^16 + X^17 + 2*X^18 + 2*X^19 + X^20); unfold P; ring
lemma mul3_8 : mk (1 + X^3 + X^4 + X^5 + X^6 + X^8 + X^11)*mk (1 + X^3)=mk (X + X^3 + X^4 + X^5 + X^8 + X^10 + X^11) := by
  apply mk_mul_of_identity P _ _ _ (1 + X + X^2) (- X - X^2 - X^4 - X^5 - X^10 - X^12 - X^13); unfold P; ring
lemma pow3_8_even : (mk (1 + X^3))^454=mk (1 + X^3 + X^4 + X^5 + X^6 + X^8 + X^11) := by change (mk (1 + X^3))^(227*2)=mk (1 + X^3 + X^4 + X^5 + X^6 + X^8 + X^11); rw [pow_mul,pow3_7,sq3_8]
lemma pow3_8 : (mk (1 + X^3))^455=mk (X + X^3 + X^4 + X^5 + X^8 + X^10 + X^11) := by change (mk (1 + X^3))^(454+1)=mk (X + X^3 + X^4 + X^5 + X^8 + X^10 + X^11); rw [pow_succ,pow3_8_even,mul3_8]
lemma sq4_1 : (mk (1 + X^2 + X^4 + X^8 + X^9 + X^11))^2=mk (1 + X + X^2 + X^3 + X^5 + X^6 + X^8 + X^9 + X^11) := by
  apply mk_pow_of_identity P _ _ (X + X^2 + X^6 + X^7 + X^8 + X^9 + X^10) (- X - X^3 + X^4 - X^5 - X^6 - X^7 - X^9 - X^10 - X^12 - 2*X^14 - X^18 - X^21); unfold P; ring
lemma mul4_1 : mk (1 + X + X^2 + X^3 + X^5 + X^6 + X^8 + X^9 + X^11)*mk (1 + X^2 + X^4 + X^8 + X^9 + X^11)=mk (X^2 + X^3 + X^4 + X^11) := by
  apply mk_mul_of_identity P _ _ _ (1 + X + X^5 + X^6 + X^7 + X^8 + X^9 + X^10) (- X^12 - X^18 - X^21); unfold P; ring
lemma pow4_1_even : (mk (1 + X^2 + X^4 + X^8 + X^9 + X^11))^2=mk (1 + X + X^2 + X^3 + X^5 + X^6 + X^8 + X^9 + X^11) := by change (mk (1 + X^2 + X^4 + X^8 + X^9 + X^11))^(1*2)=mk (1 + X + X^2 + X^3 + X^5 + X^6 + X^8 + X^9 + X^11); rw [pow_mul,pow_one,sq4_1]
lemma pow4_1 : (mk (1 + X^2 + X^4 + X^8 + X^9 + X^11))^3=mk (X^2 + X^3 + X^4 + X^11) := by change (mk (1 + X^2 + X^4 + X^8 + X^9 + X^11))^(2+1)=mk (X^2 + X^3 + X^4 + X^11); rw [pow_succ,pow4_1_even,mul4_1]
lemma sq4_2 : (mk (X^2 + X^3 + X^4 + X^11))^2=mk (X + X^3 + X^4 + X^10) := by
  apply mk_pow_of_identity P _ _ (X + X^5 + X^7 + X^8 + X^9 + X^10) (- X - X^3 + X^6 - 2*X^9 - 2*X^10 - X^11 - 2*X^12 - X^13 - X^16 - X^17 - X^18 - X^19 - X^20 - X^21); unfold P; ring
lemma mul4_2 : mk (X + X^3 + X^4 + X^10)*mk (1 + X^2 + X^4 + X^8 + X^9 + X^11)=mk (1 + X^2 + X^3 + X^4 + X^7 + X^8) := by
  apply mk_mul_of_identity P _ _ _ (1 + X + X^4 + X^6 + X^8 + X^9) (- 1 - X^2 - X^4 - X^6 - 2*X^8 - X^9 - X^11 - X^13 - X^16 - X^17 - X^20); unfold P; ring
lemma pow4_2_even : (mk (1 + X^2 + X^4 + X^8 + X^9 + X^11))^6=mk (X + X^3 + X^4 + X^10) := by change (mk (1 + X^2 + X^4 + X^8 + X^9 + X^11))^(3*2)=mk (X + X^3 + X^4 + X^10); rw [pow_mul,pow4_1,sq4_2]
lemma pow4_2 : (mk (1 + X^2 + X^4 + X^8 + X^9 + X^11))^7=mk (1 + X^2 + X^3 + X^4 + X^7 + X^8) := by change (mk (1 + X^2 + X^4 + X^8 + X^9 + X^11))^(6+1)=mk (1 + X^2 + X^3 + X^4 + X^7 + X^8); rw [pow_succ,pow4_2_even,mul4_2]
lemma sq4_3 : (mk (1 + X^2 + X^3 + X^4 + X^7 + X^8))^2=mk (X^2 + X^3 + X^4 + X^7 + X^9) := by
  apply mk_pow_of_identity P _ _ (1 + X^3 + X^4) (X^6 + X^7 + 2*X^10 + X^11); unfold P; ring
lemma pow4_3 : (mk (1 + X^2 + X^4 + X^8 + X^9 + X^11))^14=mk (X^2 + X^3 + X^4 + X^7 + X^9) := by change (mk (1 + X^2 + X^4 + X^8 + X^9 + X^11))^(7*2)=mk (X^2 + X^3 + X^4 + X^7 + X^9); rw [pow_mul,pow4_2,sq4_3]
lemma sq4_4 : (mk (X^2 + X^3 + X^4 + X^7 + X^9))^2=mk (1 + X^3 + X^5 + X^7 + X^8 + X^10 + X^11) := by
  apply mk_pow_of_identity P _ _ (1 + X^2 + X^3 + X^4 + X^5 + X^6) (- 1 - X^2 - X^3 - X^4 - X^5 - X^7 - 2*X^8 - X^10 - X^14 - X^15 - X^17); unfold P; ring
lemma pow4_4 : (mk (1 + X^2 + X^4 + X^8 + X^9 + X^11))^28=mk (1 + X^3 + X^5 + X^7 + X^8 + X^10 + X^11) := by change (mk (1 + X^2 + X^4 + X^8 + X^9 + X^11))^(14*2)=mk (1 + X^3 + X^5 + X^7 + X^8 + X^10 + X^11); rw [pow_mul,pow4_3,sq4_4]
lemma sq4_5 : (mk (1 + X^3 + X^5 + X^7 + X^8 + X^10 + X^11))^2=mk (X + X^2 + X^3 + X^8 + X^9 + X^10 + X^11) := by
  apply mk_pow_of_identity P _ _ (1 + X + X^4 + X^6 + X^9 + X^10) (- X - X^2 - X^4 - X^6 + X^7 - 2*X^9 + X^10 - X^12 + X^13 + X^15 + X^16 + X^18 + X^19); unfold P; ring
lemma pow4_5 : (mk (1 + X^2 + X^4 + X^8 + X^9 + X^11))^56=mk (X + X^2 + X^3 + X^8 + X^9 + X^10 + X^11) := by change (mk (1 + X^2 + X^4 + X^8 + X^9 + X^11))^(28*2)=mk (X + X^2 + X^3 + X^8 + X^9 + X^10 + X^11); rw [pow_mul,pow4_4,sq4_5]
lemma sq4_6 : (mk (X + X^2 + X^3 + X^8 + X^9 + X^10 + X^11))^2=mk (X + X^5 + X^6 + X^7 + X^8 + X^9 + X^10) := by
  apply mk_pow_of_identity P _ _ (X + X^2 + X^3 + X^5 + X^9 + X^10) (- X + X^4 - X^5 - X^6 - 2*X^7 - X^8 - X^9 + 2*X^11 + 2*X^12 - X^14 - X^15 + X^18 + 2*X^19 + X^20); unfold P; ring
lemma mul4_6 : mk (X + X^5 + X^6 + X^7 + X^8 + X^9 + X^10)*mk (1 + X^2 + X^4 + X^8 + X^9 + X^11)=mk (X^2 + X^4 + X^8 + X^9 + X^10) := by
  apply mk_mul_of_identity P _ _ _ (X + X^2 + X^5 + X^6 + X^9) (- X^2 - X^4 - X^6 + X^12 - X^13 + X^15 + X^16 + X^18 + X^19); unfold P; ring
lemma pow4_6_even : (mk (1 + X^2 + X^4 + X^8 + X^9 + X^11))^112=mk (X + X^5 + X^6 + X^7 + X^8 + X^9 + X^10) := by change (mk (1 + X^2 + X^4 + X^8 + X^9 + X^11))^(56*2)=mk (X + X^5 + X^6 + X^7 + X^8 + X^9 + X^10); rw [pow_mul,pow4_5,sq4_6]
lemma pow4_6 : (mk (1 + X^2 + X^4 + X^8 + X^9 + X^11))^113=mk (X^2 + X^4 + X^8 + X^9 + X^10) := by change (mk (1 + X^2 + X^4 + X^8 + X^9 + X^11))^(112+1)=mk (X^2 + X^4 + X^8 + X^9 + X^10); rw [pow_succ,pow4_6_even,mul4_6]
lemma sq4_7 : (mk (X^2 + X^4 + X^8 + X^9 + X^10))^2=mk (X^2 + X^3 + X^5 + X^6 + X^7 + X^8 + X^9) := by
  apply mk_pow_of_identity P _ _ (X^2 + X^3 + X^7 + X^8) (- X^2 - X^3 - X^5 - 2*X^7 - X^8 - X^9 + X^12 - X^15 + X^17 + X^18); unfold P; ring
lemma mul4_7 : mk (X^2 + X^3 + X^5 + X^6 + X^7 + X^8 + X^9)*mk (1 + X^2 + X^4 + X^8 + X^9 + X^11)=mk (1 + X + X^3 + X^4 + X^7 + X^10) := by
  apply mk_mul_of_identity P _ _ _ (1 + X + X^3 + X^4 + X^5 + X^8) (- 1 - X - X^3 - X^4 - X^5 - X^8 + X^11 - X^12 + X^14 + X^17 + X^18); unfold P; ring
lemma pow4_7_even : (mk (1 + X^2 + X^4 + X^8 + X^9 + X^11))^226=mk (X^2 + X^3 + X^5 + X^6 + X^7 + X^8 + X^9) := by change (mk (1 + X^2 + X^4 + X^8 + X^9 + X^11))^(113*2)=mk (X^2 + X^3 + X^5 + X^6 + X^7 + X^8 + X^9); rw [pow_mul,pow4_6,sq4_7]
lemma pow4_7 : (mk (1 + X^2 + X^4 + X^8 + X^9 + X^11))^227=mk (1 + X + X^3 + X^4 + X^7 + X^10) := by change (mk (1 + X^2 + X^4 + X^8 + X^9 + X^11))^(226+1)=mk (1 + X + X^3 + X^4 + X^7 + X^10); rw [pow_succ,pow4_7_even,mul4_7]
lemma sq4_8 : (mk (1 + X + X^3 + X^4 + X^7 + X^10))^2=mk (X + X^2 + X^8 + X^9) := by
  apply mk_pow_of_identity P _ _ (1 + X + X^2 + X^3 + X^5 + X^6 + X^7 + X^8) (- X^2 + X^4 - X^5 - X^6 - X^8 - 2*X^9 - 2*X^12 - X^13 - X^15 - X^16 - X^18 - X^19); unfold P; ring
lemma mul4_8 : mk (X + X^2 + X^8 + X^9)*mk (1 + X^2 + X^4 + X^8 + X^9 + X^11)=mk (X + X^2 + X^5 + X^6 + X^8) := by
  apply mk_mul_of_identity P _ _ _ (X^3 + X^4 + X^5 + X^6 + X^8) (- X^5 - X^6 - X^7 - 2*X^8 - X^14 - X^15 - X^16); unfold P; ring
lemma pow4_8_even : (mk (1 + X^2 + X^4 + X^8 + X^9 + X^11))^454=mk (X + X^2 + X^8 + X^9) := by change (mk (1 + X^2 + X^4 + X^8 + X^9 + X^11))^(227*2)=mk (X + X^2 + X^8 + X^9); rw [pow_mul,pow4_7,sq4_8]
lemma pow4_8 : (mk (1 + X^2 + X^4 + X^8 + X^9 + X^11))^455=mk (X + X^2 + X^5 + X^6 + X^8) := by change (mk (1 + X^2 + X^4 + X^8 + X^9 + X^11))^(454+1)=mk (X + X^2 + X^5 + X^6 + X^8); rw [pow_succ,pow4_8_even,mul4_8]
lemma sq5_1 : (mk (X + X^2 + X^7 + X^8 + X^9 + X^11))^2=mk (1 + X^5 + X^6 + X^7 + X^8 + X^10) := by
  apply mk_pow_of_identity P _ _ (1 + X^6 + X^7 + X^8 + X^9 + X^10) (- 1 + X^3 - X^5 - X^6 - X^7 - X^8 + X^9 - X^11 - X^12 - X^14 + X^16 - X^21); unfold P; ring
lemma mul5_1 : mk (1 + X^5 + X^6 + X^7 + X^8 + X^10)*mk (X + X^2 + X^7 + X^8 + X^9 + X^11)=mk (X^2 + X^4 + X^5 + X^8) := by
  apply mk_mul_of_identity P _ _ _ (X + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9) (- X^3 - X^4 - 2*X^5 - X^6 - X^8 - X^9 - X^10 - X^11 - X^12 - X^13 - X^20); unfold P; ring
lemma pow5_1_even : (mk (X + X^2 + X^7 + X^8 + X^9 + X^11))^2=mk (1 + X^5 + X^6 + X^7 + X^8 + X^10) := by change (mk (X + X^2 + X^7 + X^8 + X^9 + X^11))^(1*2)=mk (1 + X^5 + X^6 + X^7 + X^8 + X^10); rw [pow_mul,pow_one,sq5_1]
lemma pow5_1 : (mk (X + X^2 + X^7 + X^8 + X^9 + X^11))^3=mk (X^2 + X^4 + X^5 + X^8) := by change (mk (X + X^2 + X^7 + X^8 + X^9 + X^11))^(2+1)=mk (X^2 + X^4 + X^5 + X^8); rw [pow_succ,pow5_1_even,mul5_1]
lemma sq5_2 : (mk (X^2 + X^4 + X^5 + X^8))^2=mk (X + X^2 + X^4 + X^6 + X^8 + X^11) := by
  apply mk_pow_of_identity P _ _ (X + X^2 + X^3 + X^4) (- X - X^2 - X^3 - X^4 - X^5 - X^6 - X^8 + X^10 - X^11 - X^14 - X^15); unfold P; ring
lemma mul5_2 : mk (X + X^2 + X^4 + X^6 + X^8 + X^11)*mk (X + X^2 + X^7 + X^8 + X^9 + X^11)=mk (1 + X + X^2 + X^3 + X^4 + X^6 + X^7 + X^8) := by
  apply mk_mul_of_identity P _ _ _ (1 + X + X^2 + X^5 + X^9 + X^10) (- 1 - X - X^2 - X^4 - X^5 - X^6 - X^7 - X^14 + X^15 + X^19 - X^21); unfold P; ring
lemma pow5_2_even : (mk (X + X^2 + X^7 + X^8 + X^9 + X^11))^6=mk (X + X^2 + X^4 + X^6 + X^8 + X^11) := by change (mk (X + X^2 + X^7 + X^8 + X^9 + X^11))^(3*2)=mk (X + X^2 + X^4 + X^6 + X^8 + X^11); rw [pow_mul,pow5_1,sq5_2]
lemma pow5_2 : (mk (X + X^2 + X^7 + X^8 + X^9 + X^11))^7=mk (1 + X + X^2 + X^3 + X^4 + X^6 + X^7 + X^8) := by change (mk (X + X^2 + X^7 + X^8 + X^9 + X^11))^(6+1)=mk (1 + X + X^2 + X^3 + X^4 + X^6 + X^7 + X^8); rw [pow_succ,pow5_2_even,mul5_2]
lemma sq5_3 : (mk (1 + X + X^2 + X^3 + X^4 + X^6 + X^7 + X^8))^2=mk (1 + X^2 + X^3 + X^5 + X^7 + X^8 + X^9 + X^11) := by
  apply mk_pow_of_identity P _ _ (X^3 + X^4) (X + X^2 + X^3 + 2*X^4 + X^5 + 2*X^6 + 2*X^7 + 2*X^8 + 2*X^9 + 3*X^10 + X^11 + X^12 + X^13 + X^14); unfold P; ring
lemma pow5_3 : (mk (X + X^2 + X^7 + X^8 + X^9 + X^11))^14=mk (1 + X^2 + X^3 + X^5 + X^7 + X^8 + X^9 + X^11) := by change (mk (X + X^2 + X^7 + X^8 + X^9 + X^11))^(7*2)=mk (1 + X^2 + X^3 + X^5 + X^7 + X^8 + X^9 + X^11); rw [pow_mul,pow5_2,sq5_3]
lemma sq5_4 : (mk (1 + X^2 + X^3 + X^5 + X^7 + X^8 + X^9 + X^11))^2=mk (X^2 + X^5 + X^7 + X^8) := by
  apply mk_pow_of_identity P _ _ (1 + X^6 + X^7 + X^8 + X^9 + X^10) (X^3 + X^5 + X^7 + X^9 + X^10 + X^11 + X^13 + X^14 + 2*X^16 - X^21); unfold P; ring
lemma pow5_4 : (mk (X + X^2 + X^7 + X^8 + X^9 + X^11))^28=mk (X^2 + X^5 + X^7 + X^8) := by change (mk (X + X^2 + X^7 + X^8 + X^9 + X^11))^(14*2)=mk (X^2 + X^5 + X^7 + X^8); rw [pow_mul,pow5_3,sq5_4]
lemma sq5_5 : (mk (X^2 + X^5 + X^7 + X^8))^2=mk (1 + X^2 + X^3 + X^4 + X^6 + X^7 + X^8 + X^9 + X^10) := by
  apply mk_pow_of_identity P _ _ (1 + X^3 + X^4) (- 1 - X^2 - X^3 - X^4 - X^5 - X^6 - 2*X^8 + X^10 - X^11 + X^13); unfold P; ring
lemma pow5_5 : (mk (X + X^2 + X^7 + X^8 + X^9 + X^11))^56=mk (1 + X^2 + X^3 + X^4 + X^6 + X^7 + X^8 + X^9 + X^10) := by change (mk (X + X^2 + X^7 + X^8 + X^9 + X^11))^(28*2)=mk (1 + X^2 + X^3 + X^4 + X^6 + X^7 + X^8 + X^9 + X^10); rw [pow_mul,pow5_4,sq5_5]
lemma sq5_6 : (mk (1 + X^2 + X^3 + X^4 + X^6 + X^7 + X^8 + X^9 + X^10))^2=mk (1 + X + X^4 + X^8 + X^10) := by
  apply mk_pow_of_identity P _ _ (X + X^3 + X^7 + X^8) (- X + X^2 + X^4 + 2*X^6 + X^7 + X^8 + 2*X^9 + 3*X^10 + 2*X^11 + 2*X^12 + 2*X^13 + 2*X^14 + X^15 + 2*X^16 + 2*X^17 + X^18); unfold P; ring
lemma mul5_6 : mk (1 + X + X^4 + X^8 + X^10)*mk (X + X^2 + X^7 + X^8 + X^9 + X^11)=mk (1 + X^4 + X^8 + X^10) := by
  apply mk_mul_of_identity P _ _ _ (1 + X + X^2 + X^4 + X^5 + X^7 + X^8 + X^9) (- 1 - 2*X^4 - X^5 - X^6 - X^7 - X^8 - X^9 - X^10 - X^12 - 2*X^13 - X^14 - X^16 - X^20); unfold P; ring
lemma pow5_6_even : (mk (X + X^2 + X^7 + X^8 + X^9 + X^11))^112=mk (1 + X + X^4 + X^8 + X^10) := by change (mk (X + X^2 + X^7 + X^8 + X^9 + X^11))^(56*2)=mk (1 + X + X^4 + X^8 + X^10); rw [pow_mul,pow5_5,sq5_6]
lemma pow5_6 : (mk (X + X^2 + X^7 + X^8 + X^9 + X^11))^113=mk (1 + X^4 + X^8 + X^10) := by change (mk (X + X^2 + X^7 + X^8 + X^9 + X^11))^(112+1)=mk (1 + X^4 + X^8 + X^10); rw [pow_succ,pow5_6_even,mul5_6]
lemma sq5_7 : (mk (1 + X^4 + X^8 + X^10))^2=mk (1 + X + X^2 + X^3 + X^7) := by
  apply mk_pow_of_identity P _ _ (X + X^2 + X^4 + X^5 + X^6 + X^7 + X^8) (- X - X^2 - X^3 - X^5 - 2*X^6 - 2*X^7 - 2*X^9 - X^10 - X^11 - X^12 - 2*X^13 - X^15 - X^16 - X^17 - X^19); unfold P; ring
lemma mul5_7 : mk (1 + X + X^2 + X^3 + X^7)*mk (X + X^2 + X^7 + X^8 + X^9 + X^11)=mk (X + X^3 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11) := by
  apply mk_mul_of_identity P _ _ _ (X^3 + X^5 + X^6) (X^2 + X^4 - X^5 - X^6 - X^7 + X^9 + X^12 - X^17); unfold P; ring
lemma pow5_7_even : (mk (X + X^2 + X^7 + X^8 + X^9 + X^11))^226=mk (1 + X + X^2 + X^3 + X^7) := by change (mk (X + X^2 + X^7 + X^8 + X^9 + X^11))^(113*2)=mk (1 + X + X^2 + X^3 + X^7); rw [pow_mul,pow5_6,sq5_7]
lemma pow5_7 : (mk (X + X^2 + X^7 + X^8 + X^9 + X^11))^227=mk (X + X^3 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11) := by change (mk (X + X^2 + X^7 + X^8 + X^9 + X^11))^(226+1)=mk (X + X^3 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11); rw [pow_succ,pow5_7_even,mul5_7]
lemma sq5_8 : (mk (X + X^3 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10 + X^11))^2=mk (X^2 + X^3 + X^6 + X^8 + X^10) := by
  apply mk_pow_of_identity P _ _ (X^3 + X^5 + X^9 + X^10) (- X^3 + X^4 - X^5 + X^6 + X^8 + X^9 + X^10 + 2*X^11 + 3*X^12 + 2*X^13 + 2*X^14 + 2*X^15 + 3*X^16 + 2*X^17 + 2*X^18 + 2*X^19 + X^20); unfold P; ring
lemma mul5_8 : mk (X^2 + X^3 + X^6 + X^8 + X^10)*mk (X + X^2 + X^7 + X^8 + X^9 + X^11)=mk (X^7 + X^8) := by
  apply mk_mul_of_identity P _ _ _ (X^3 + X^7 + X^8 + X^9) (X^4 - X^7 - X^8 + X^10 + X^17 - X^20); unfold P; ring
lemma pow5_8_even : (mk (X + X^2 + X^7 + X^8 + X^9 + X^11))^454=mk (X^2 + X^3 + X^6 + X^8 + X^10) := by change (mk (X + X^2 + X^7 + X^8 + X^9 + X^11))^(227*2)=mk (X^2 + X^3 + X^6 + X^8 + X^10); rw [pow_mul,pow5_7,sq5_8]
lemma pow5_8 : (mk (X + X^2 + X^7 + X^8 + X^9 + X^11))^455=mk (X^7 + X^8) := by change (mk (X + X^2 + X^7 + X^8 + X^9 + X^11))^(454+1)=mk (X^7 + X^8); rw [pow_succ,pow5_8_even,mul5_8]
lemma sq6_1 : (mk (1 + X^6 + X^10 + X^11))^2=mk (X + X^2 + X^4 + X^5 + X^7 + X^8) := by
  apply mk_pow_of_identity P _ _ (1 + X + X^3 + X^6 + X^9 + X^10) (- X - X^2 - X^3 - X^4 - 2*X^5 - X^7 - 2*X^8 - X^9 - X^11 - X^12 - X^13 - 2*X^14 - X^15 + X^16 - X^18); unfold P; ring
lemma mul6_1 : mk (X + X^2 + X^4 + X^5 + X^7 + X^8)*mk (1 + X^6 + X^10 + X^11)=mk (1 + X^2 + X^3 + X^5 + X^8 + X^9 + X^10 + X^11) := by
  apply mk_mul_of_identity P _ _ _ (1 + X + X^2 + X^4 + X^6 + X^7) (- 1 - X^2 - X^3 - X^4 - X^5 - 2*X^6 - X^8 - 2*X^9 - X^10 - X^11 - X^12); unfold P; ring
lemma pow6_1_even : (mk (1 + X^6 + X^10 + X^11))^2=mk (X + X^2 + X^4 + X^5 + X^7 + X^8) := by change (mk (1 + X^6 + X^10 + X^11))^(1*2)=mk (X + X^2 + X^4 + X^5 + X^7 + X^8); rw [pow_mul,pow_one,sq6_1]
lemma pow6_1 : (mk (1 + X^6 + X^10 + X^11))^3=mk (1 + X^2 + X^3 + X^5 + X^8 + X^9 + X^10 + X^11) := by change (mk (1 + X^6 + X^10 + X^11))^(2+1)=mk (1 + X^2 + X^3 + X^5 + X^8 + X^9 + X^10 + X^11); rw [pow_succ,pow6_1_even,mul6_1]
lemma sq6_2 : (mk (1 + X^2 + X^3 + X^5 + X^8 + X^9 + X^10 + X^11))^2=mk (1 + X + X^2 + X^5 + X^6 + X^7 + X^8 + X^9) := by
  apply mk_pow_of_identity P _ _ (X + X^2 + X^3 + X^5 + X^9 + X^10) (- X - X^6 - X^7 + X^8 - X^9 + X^10 + 2*X^11 + X^12 + X^13 + X^16 + X^18 + 2*X^19 + X^20); unfold P; ring
lemma mul6_2 : mk (1 + X + X^2 + X^5 + X^6 + X^7 + X^8 + X^9)*mk (1 + X^6 + X^10 + X^11)=mk (1 + X^4 + X^6 + X^8 + X^10) := by
  apply mk_mul_of_identity P _ _ _ (X + X^2 + X^3 + X^5 + X^6 + X^7 + X^8) (- X^3 - X^4 - X^5 - X^6 - X^7 - X^8 - X^9 - 2*X^10 - X^13 - X^14); unfold P; ring
lemma pow6_2_even : (mk (1 + X^6 + X^10 + X^11))^6=mk (1 + X + X^2 + X^5 + X^6 + X^7 + X^8 + X^9) := by change (mk (1 + X^6 + X^10 + X^11))^(3*2)=mk (1 + X + X^2 + X^5 + X^6 + X^7 + X^8 + X^9); rw [pow_mul,pow6_1,sq6_2]
lemma pow6_2 : (mk (1 + X^6 + X^10 + X^11))^7=mk (1 + X^4 + X^6 + X^8 + X^10) := by change (mk (1 + X^6 + X^10 + X^11))^(6+1)=mk (1 + X^4 + X^6 + X^8 + X^10); rw [pow_succ,pow6_2_even,mul6_2]
lemma sq6_3 : (mk (1 + X^4 + X^6 + X^8 + X^10))^2=mk (X + X^3 + X^4 + X^5 + X^7 + X^8 + X^11) := by
  apply mk_pow_of_identity P _ _ (1 + X + X^2 + X^4 + X^5 + X^6 + X^7 + X^8) (- X - X^2 - X^3 - X^4 - 2*X^5 - X^6 - 2*X^7 - X^8 - 2*X^9 - 2*X^11 - X^12 - 2*X^13 + X^14 - X^15 - X^17 - X^19); unfold P; ring
lemma pow6_3 : (mk (1 + X^6 + X^10 + X^11))^14=mk (X + X^3 + X^4 + X^5 + X^7 + X^8 + X^11) := by change (mk (1 + X^6 + X^10 + X^11))^(7*2)=mk (X + X^3 + X^4 + X^5 + X^7 + X^8 + X^11); rw [pow_mul,pow6_2,sq6_3]
lemma sq6_4 : (mk (X + X^3 + X^4 + X^5 + X^7 + X^8 + X^11))^2=mk (1 + X + X^6 + X^7 + X^8 + X^9) := by
  apply mk_pow_of_identity P _ _ (1 + X + X^3 + X^4 + X^5 + X^7 + X^8 + X^9 + X^10) (- 1 - X - X^3 - X^5 - X^7 - X^9 - X^13 - X^17 - X^20 - X^21); unfold P; ring
lemma pow6_4 : (mk (1 + X^6 + X^10 + X^11))^28=mk (1 + X + X^6 + X^7 + X^8 + X^9) := by change (mk (1 + X^6 + X^10 + X^11))^(14*2)=mk (1 + X + X^6 + X^7 + X^8 + X^9); rw [pow_mul,pow6_3,sq6_4]
lemma sq6_5 : (mk (1 + X + X^6 + X^7 + X^8 + X^9))^2=mk (1 + X + X^2 + X^3 + X^7 + X^8 + X^11) := by
  apply mk_pow_of_identity P _ _ (X + X^5 + X^6) (- X^3 - X^5 + X^7 + X^8 + X^9 - X^11 + X^14 + 2*X^15 + X^16); unfold P; ring
lemma pow6_5 : (mk (1 + X^6 + X^10 + X^11))^56=mk (1 + X + X^2 + X^3 + X^7 + X^8 + X^11) := by change (mk (1 + X^6 + X^10 + X^11))^(28*2)=mk (1 + X + X^2 + X^3 + X^7 + X^8 + X^11); rw [pow_mul,pow6_4,sq6_5]
lemma sq6_6 : (mk (1 + X + X^2 + X^3 + X^7 + X^8 + X^11))^2=mk (X + X^4 + X^6 + X^7 + X^9 + X^10) := by
  apply mk_pow_of_identity P _ _ (1 + X + X^3 + X^4 + X^5 + X^7 + X^8 + X^9 + X^10) (X^2 + X^3 - X^5 - X^6 - X^7 - X^9 - 2*X^12 - X^13 - X^15 - X^16 - X^17 - X^20 - X^21); unfold P; ring
lemma mul6_6 : mk (X + X^4 + X^6 + X^7 + X^9 + X^10)*mk (1 + X^6 + X^10 + X^11)=mk (1 + X^2 + X^4 + X^5 + X^7 + X^8 + X^11) := by
  apply mk_mul_of_identity P _ _ _ (1 + X + X^3 + X^4 + X^6 + X^8 + X^9) (- 1 - X^2 - X^3 - X^4 - 2*X^5 - X^6 - 3*X^8 - X^9 - 2*X^11 - X^12 - X^13 - X^14); unfold P; ring
lemma pow6_6_even : (mk (1 + X^6 + X^10 + X^11))^112=mk (X + X^4 + X^6 + X^7 + X^9 + X^10) := by change (mk (1 + X^6 + X^10 + X^11))^(56*2)=mk (X + X^4 + X^6 + X^7 + X^9 + X^10); rw [pow_mul,pow6_5,sq6_6]
lemma pow6_6 : (mk (1 + X^6 + X^10 + X^11))^113=mk (1 + X^2 + X^4 + X^5 + X^7 + X^8 + X^11) := by change (mk (1 + X^6 + X^10 + X^11))^(112+1)=mk (1 + X^2 + X^4 + X^5 + X^7 + X^8 + X^11); rw [pow_succ,pow6_6_even,mul6_6]
lemma sq6_7 : (mk (1 + X^2 + X^4 + X^5 + X^7 + X^8 + X^11))^2=mk (X + X^2 + X^4 + X^7 + X^8 + X^9) := by
  apply mk_pow_of_identity P _ _ (1 + X + X^3 + X^4 + X^5 + X^7 + X^8 + X^9 + X^10) (- X - X^3 - X^5 - X^8 - X^9 - X^12 - X^14 - X^17 - X^20 - X^21); unfold P; ring
lemma mul6_7 : mk (X + X^2 + X^4 + X^7 + X^8 + X^9)*mk (1 + X^6 + X^10 + X^11)=mk (1 + X + X^2 + X^5 + X^6 + X^9) := by
  apply mk_mul_of_identity P _ _ _ (1 + X^2 + X^4 + X^6 + X^7 + X^8) (- 1 - X^2 - X^4 - X^5 - 2*X^6 - X^8 - X^9 - X^10 - X^11 - X^12 - X^16); unfold P; ring
lemma pow6_7_even : (mk (1 + X^6 + X^10 + X^11))^226=mk (X + X^2 + X^4 + X^7 + X^8 + X^9) := by change (mk (1 + X^6 + X^10 + X^11))^(113*2)=mk (X + X^2 + X^4 + X^7 + X^8 + X^9); rw [pow_mul,pow6_6,sq6_7]
lemma pow6_7 : (mk (1 + X^6 + X^10 + X^11))^227=mk (1 + X + X^2 + X^5 + X^6 + X^9) := by change (mk (1 + X^6 + X^10 + X^11))^(226+1)=mk (1 + X + X^2 + X^5 + X^6 + X^9); rw [pow_succ,pow6_7_even,mul6_7]
lemma sq6_8 : (mk (1 + X + X^2 + X^5 + X^6 + X^9))^2=mk (X + X^4 + X^6 + X^9 + X^10 + X^11) := by
  apply mk_pow_of_identity P _ _ (1 + X + X^3 + X^4 + X^5 + X^6) (X^2 - X^4 - X^5 + X^7 - X^8 - X^9 - X^12 - X^13 - X^16 - X^17); unfold P; ring
lemma mul6_8 : mk (X + X^4 + X^6 + X^9 + X^10 + X^11)*mk (1 + X^6 + X^10 + X^11)=mk (1 + X + X^2 + X^4 + X^5 + X^6 + X^7 + X^9 + X^10 + X^11) := by
  apply mk_mul_of_identity P _ _ _ (1 + X^4 + X^6 + X^8 + X^9 + X^10) (- 1 - X^2 - X^4 - X^5 - X^6 - 2*X^8 - X^9 - X^10 - X^11 - X^12 - X^13 - X^14 - X^18); unfold P; ring
lemma pow6_8_even : (mk (1 + X^6 + X^10 + X^11))^454=mk (X + X^4 + X^6 + X^9 + X^10 + X^11) := by change (mk (1 + X^6 + X^10 + X^11))^(227*2)=mk (X + X^4 + X^6 + X^9 + X^10 + X^11); rw [pow_mul,pow6_7,sq6_8]
lemma pow6_8 : (mk (1 + X^6 + X^10 + X^11))^455=mk (1 + X + X^2 + X^4 + X^5 + X^6 + X^7 + X^9 + X^10 + X^11) := by change (mk (1 + X^6 + X^10 + X^11))^(454+1)=mk (1 + X + X^2 + X^4 + X^5 + X^6 + X^7 + X^9 + X^10 + X^11); rw [pow_succ,pow6_8_even,mul6_8]
lemma sq7_1 : (mk (1 + X + X^7 + X^9 + X^11))^2=mk (X + X^2 + X^4 + X^5 + X^7 + X^8 + X^11) := by
  apply mk_pow_of_identity P _ _ (1 + X + X^2 + X^3 + X^4 + X^6 + X^7 + X^8 + X^9 + X^10) (- X^2 - X^3 - 2*X^4 - 2*X^5 - 2*X^6 - X^7 - 2*X^8 - X^9 - X^10 - 2*X^11 - 2*X^12 - 2*X^13 - 2*X^14 - 2*X^15 - X^17 - X^19 - X^21); unfold P; ring
lemma mul7_1 : mk (X + X^2 + X^4 + X^5 + X^7 + X^8 + X^11)*mk (1 + X + X^7 + X^9 + X^11)=mk (X^4 + X^5 + X^8 + X^9 + X^11) := by
  apply mk_mul_of_identity P _ _ _ (X + X^7 + X^9 + X^10) (X^2 + X^8 - X^9 + X^16 - X^21); unfold P; ring
lemma pow7_1_even : (mk (1 + X + X^7 + X^9 + X^11))^2=mk (X + X^2 + X^4 + X^5 + X^7 + X^8 + X^11) := by change (mk (1 + X + X^7 + X^9 + X^11))^(1*2)=mk (X + X^2 + X^4 + X^5 + X^7 + X^8 + X^11); rw [pow_mul,pow_one,sq7_1]
lemma pow7_1 : (mk (1 + X + X^7 + X^9 + X^11))^3=mk (X^4 + X^5 + X^8 + X^9 + X^11) := by change (mk (1 + X + X^7 + X^9 + X^11))^(2+1)=mk (X^4 + X^5 + X^8 + X^9 + X^11); rw [pow_succ,pow7_1_even,mul7_1]
lemma sq7_2 : (mk (X^4 + X^5 + X^8 + X^9 + X^11))^2=mk (X + X^2 + X^3 + X^4 + X^5 + X^6 + X^8 + X^9 + X^10 + X^11) := by
  apply mk_pow_of_identity P _ _ (X + X^2 + X^6 + X^7 + X^8 + X^9 + X^10) (- X - X^2 - X^3 - X^4 - X^5 - 2*X^6 - X^7 - X^8 - X^9 - 2*X^10 - 2*X^11 - X^12 - X^14 + X^16 - X^18 - X^21); unfold P; ring
lemma mul7_2 : mk (X + X^2 + X^3 + X^4 + X^5 + X^6 + X^8 + X^9 + X^10 + X^11)*mk (1 + X + X^7 + X^9 + X^11)=mk (X^3 + X^5 + X^7 + X^8 + X^11) := by
  apply mk_mul_of_identity P _ _ _ (X + X^6 + X^10) (X^2 + X^4 + X^9 + X^10 + X^11 + X^12 + X^13 + X^15 + X^16 + X^17 + X^19 + X^20); unfold P; ring
lemma pow7_2_even : (mk (1 + X + X^7 + X^9 + X^11))^6=mk (X + X^2 + X^3 + X^4 + X^5 + X^6 + X^8 + X^9 + X^10 + X^11) := by change (mk (1 + X + X^7 + X^9 + X^11))^(3*2)=mk (X + X^2 + X^3 + X^4 + X^5 + X^6 + X^8 + X^9 + X^10 + X^11); rw [pow_mul,pow7_1,sq7_2]
lemma pow7_2 : (mk (1 + X + X^7 + X^9 + X^11))^7=mk (X^3 + X^5 + X^7 + X^8 + X^11) := by change (mk (1 + X + X^7 + X^9 + X^11))^(6+1)=mk (X^3 + X^5 + X^7 + X^8 + X^11); rw [pow_succ,pow7_2_even,mul7_2]
lemma sq7_3 : (mk (X^3 + X^5 + X^7 + X^8 + X^11))^2=mk (1 + X + X^2 + X^6 + X^7 + X^9) := by
  apply mk_pow_of_identity P _ _ (1 + X + X^3 + X^4 + X^5 + X^7 + X^8 + X^9 + X^10) (- 1 - X - X^2 - X^3 - X^4 - 2*X^5 - X^6 - 2*X^7 - X^8 - 3*X^9 - X^11 - 2*X^12 - X^13 - X^15 - X^17 - X^20 - X^21); unfold P; ring
lemma pow7_3 : (mk (1 + X + X^7 + X^9 + X^11))^14=mk (1 + X + X^2 + X^6 + X^7 + X^9) := by change (mk (1 + X + X^7 + X^9 + X^11))^(7*2)=mk (1 + X + X^2 + X^6 + X^7 + X^9); rw [pow_mul,pow7_2,sq7_3]
lemma sq7_4 : (mk (1 + X + X^2 + X^6 + X^7 + X^9))^2=mk (1 + X^3 + X^4 + X^6 + X^7 + X^8 + X^10) := by
  apply mk_pow_of_identity P _ _ (X^2 + X^3 + X^4 + X^5 + X^6) (X + X^2 - X^4 - X^5 - X^6 + X^9 - X^10 - X^14 - X^17); unfold P; ring
lemma pow7_4 : (mk (1 + X + X^7 + X^9 + X^11))^28=mk (1 + X^3 + X^4 + X^6 + X^7 + X^8 + X^10) := by change (mk (1 + X + X^7 + X^9 + X^11))^(14*2)=mk (1 + X^3 + X^4 + X^6 + X^7 + X^8 + X^10); rw [pow_mul,pow7_3,sq7_4]
lemma sq7_5 : (mk (1 + X^3 + X^4 + X^6 + X^7 + X^8 + X^10))^2=mk (1 + X^4 + X^5 + X^6 + X^9 + X^10) := by
  apply mk_pow_of_identity P _ _ (X^4 + X^5 + X^6 + X^7 + X^8) (X^3 - X^5 + X^7 - X^9 + X^10 + X^11 + X^13 + 2*X^14 - X^19); unfold P; ring
lemma pow7_5 : (mk (1 + X + X^7 + X^9 + X^11))^56=mk (1 + X^4 + X^5 + X^6 + X^9 + X^10) := by change (mk (1 + X + X^7 + X^9 + X^11))^(28*2)=mk (1 + X^4 + X^5 + X^6 + X^9 + X^10); rw [pow_mul,pow7_4,sq7_5]
lemma sq7_6 : (mk (1 + X^4 + X^5 + X^6 + X^9 + X^10))^2=mk (X + X^2 + X^3 + X^7 + X^9) := by
  apply mk_pow_of_identity P _ _ (1 + X + X^4 + X^7 + X^8) (- X - X^2 - X^3 - X^7 - X^8 + 2*X^10 - 2*X^12 + 2*X^14 + X^15); unfold P; ring
lemma mul7_6 : mk (X + X^2 + X^3 + X^7 + X^9)*mk (1 + X + X^7 + X^9 + X^11)=mk (1 + X^2 + X^9 + X^11) := by
  apply mk_mul_of_identity P _ _ _ (1 + X + X^3 + X^5 + X^6 + X^7 + X^8) (- 1 - 2*X^5 - X^6 - X^7 - X^8 - X^9 - 2*X^11 - X^12 - X^13 - X^15 - X^17 - X^19); unfold P; ring
lemma pow7_6_even : (mk (1 + X + X^7 + X^9 + X^11))^112=mk (X + X^2 + X^3 + X^7 + X^9) := by change (mk (1 + X + X^7 + X^9 + X^11))^(56*2)=mk (X + X^2 + X^3 + X^7 + X^9); rw [pow_mul,pow7_5,sq7_6]
lemma pow7_6 : (mk (1 + X + X^7 + X^9 + X^11))^113=mk (1 + X^2 + X^9 + X^11) := by change (mk (1 + X + X^7 + X^9 + X^11))^(112+1)=mk (1 + X^2 + X^9 + X^11); rw [pow_succ,pow7_6_even,mul7_6]
lemma sq7_7 : (mk (1 + X^2 + X^9 + X^11))^2=mk (1 + X^3 + X^5 + X^9 + X^10) := by
  apply mk_pow_of_identity P _ _ (X^3 + X^4 + X^6 + X^7 + X^8 + X^9 + X^10) (X^2 - X^3 - X^5 - X^6 - X^7 - 2*X^8 - X^9 - 2*X^10 - 2*X^12 - 2*X^14 - 2*X^15 - X^16 - X^17 - X^18 - X^19 - X^21); unfold P; ring
lemma mul7_7 : mk (1 + X^3 + X^5 + X^9 + X^10)*mk (1 + X + X^7 + X^9 + X^11)=mk (1 + X^3 + X^4 + X^5 + X^7 + X^8 + X^9 + X^10 + X^11) := by
  apply mk_mul_of_identity P _ _ _ (X + X^3 + X^7 + X^9) (- X^3 - X^5 - X^7 - X^8 - X^9 + X^10 - X^11 - X^13 - X^15 + X^16); unfold P; ring
lemma pow7_7_even : (mk (1 + X + X^7 + X^9 + X^11))^226=mk (1 + X^3 + X^5 + X^9 + X^10) := by change (mk (1 + X + X^7 + X^9 + X^11))^(113*2)=mk (1 + X^3 + X^5 + X^9 + X^10); rw [pow_mul,pow7_6,sq7_7]
lemma pow7_7 : (mk (1 + X + X^7 + X^9 + X^11))^227=mk (1 + X^3 + X^4 + X^5 + X^7 + X^8 + X^9 + X^10 + X^11) := by change (mk (1 + X + X^7 + X^9 + X^11))^(226+1)=mk (1 + X^3 + X^4 + X^5 + X^7 + X^8 + X^9 + X^10 + X^11); rw [pow_succ,pow7_7_even,mul7_7]
lemma sq7_8 : (mk (1 + X^3 + X^4 + X^5 + X^7 + X^8 + X^9 + X^10 + X^11))^2=mk (X^2 + X^3 + X^4 + X^5 + X^6 + X^8 + X^10 + X^11) := by
  apply mk_pow_of_identity P _ _ (1 + X^3 + X^5 + X^9 + X^10) (- X^2 - X^5 + X^7 + X^8 + X^9 + X^10 + X^11 + 2*X^12 + 2*X^13 + 2*X^14 + 2*X^15 + 2*X^16 + X^17 + 2*X^18 + 2*X^19 + X^20); unfold P; ring
lemma mul7_8 : mk (X^2 + X^3 + X^4 + X^5 + X^6 + X^8 + X^10 + X^11)*mk (1 + X + X^7 + X^9 + X^11)=mk (1 + X + X^2 + X^5 + X^6 + X^8) := by
  apply mk_mul_of_identity P _ _ _ (1 + X + X^2 + X^3 + X^6 + X^7 + X^8 + X^10) (- 1 - X - X^2 - X^5 - X^6 - X^7 - 2*X^8 - X^10 - X^12 - X^14 + X^17 - X^18); unfold P; ring
lemma pow7_8_even : (mk (1 + X + X^7 + X^9 + X^11))^454=mk (X^2 + X^3 + X^4 + X^5 + X^6 + X^8 + X^10 + X^11) := by change (mk (1 + X + X^7 + X^9 + X^11))^(227*2)=mk (X^2 + X^3 + X^4 + X^5 + X^6 + X^8 + X^10 + X^11); rw [pow_mul,pow7_7,sq7_8]
lemma pow7_8 : (mk (1 + X + X^7 + X^9 + X^11))^455=mk (1 + X + X^2 + X^5 + X^6 + X^8) := by change (mk (1 + X + X^7 + X^9 + X^11))^(454+1)=mk (1 + X + X^2 + X^5 + X^6 + X^8); rw [pow_succ,pow7_8_even,mul7_8]
lemma sq8_1 : (mk (X + X^2 + X^3 + X^6 + X^7 + X^8 + X^9))^2=mk (X + X^2 + X^3 + X^4 + X^6 + X^7 + X^8 + X^11) := by
  apply mk_pow_of_identity P _ _ (X + X^5 + X^6) (- X + X^4 - X^6 + X^8 + 2*X^9 + 2*X^10 + X^11 + X^12 + X^14 + 2*X^15 + X^16); unfold P; ring
lemma mul8_1 : mk (X + X^2 + X^3 + X^4 + X^6 + X^7 + X^8 + X^11)*mk (X + X^2 + X^3 + X^6 + X^7 + X^8 + X^9)=mk (1 + X^3 + X^6 + X^7 + X^9 + X^10 + X^11) := by
  apply mk_mul_of_identity P _ _ _ (1 + X^3 + X^5 + X^6 + X^8) (- 1 + X^4 + 2*X^9 + X^10 + X^12 + X^13 + X^14 + X^15); unfold P; ring
lemma pow8_1_even : (mk (X + X^2 + X^3 + X^6 + X^7 + X^8 + X^9))^2=mk (X + X^2 + X^3 + X^4 + X^6 + X^7 + X^8 + X^11) := by change (mk (X + X^2 + X^3 + X^6 + X^7 + X^8 + X^9))^(1*2)=mk (X + X^2 + X^3 + X^4 + X^6 + X^7 + X^8 + X^11); rw [pow_mul,pow_one,sq8_1]
lemma pow8_1 : (mk (X + X^2 + X^3 + X^6 + X^7 + X^8 + X^9))^3=mk (1 + X^3 + X^6 + X^7 + X^9 + X^10 + X^11) := by change (mk (X + X^2 + X^3 + X^6 + X^7 + X^8 + X^9))^(2+1)=mk (1 + X^3 + X^6 + X^7 + X^9 + X^10 + X^11); rw [pow_succ,pow8_1_even,mul8_1]
lemma sq8_2 : (mk (1 + X^3 + X^6 + X^7 + X^9 + X^10 + X^11))^2=mk (1 + X + X^2 + X^3 + X^8 + X^10 + X^11) := by
  apply mk_pow_of_identity P _ _ (X + X^2 + X^4 + X^5 + X^9 + X^10) (- X - X^2 - X^4 - X^5 - X^8 + X^16 + X^17 + X^18 + X^19 + X^20); unfold P; ring
lemma mul8_2 : mk (1 + X + X^2 + X^3 + X^8 + X^10 + X^11)*mk (X + X^2 + X^3 + X^6 + X^7 + X^8 + X^9)=mk (1 + X^2 + X^3 + X^4 + X^5 + X^6) := by
  apply mk_mul_of_identity P _ _ _ (1 + X + X^3 + X^4 + X^6 + X^7 + X^8) (- 1 - X^5 - X^6 - X^8 + X^9 + X^10 - X^12 - X^15 + X^17); unfold P; ring
lemma pow8_2_even : (mk (X + X^2 + X^3 + X^6 + X^7 + X^8 + X^9))^6=mk (1 + X + X^2 + X^3 + X^8 + X^10 + X^11) := by change (mk (X + X^2 + X^3 + X^6 + X^7 + X^8 + X^9))^(3*2)=mk (1 + X + X^2 + X^3 + X^8 + X^10 + X^11); rw [pow_mul,pow8_1,sq8_2]
lemma pow8_2 : (mk (X + X^2 + X^3 + X^6 + X^7 + X^8 + X^9))^7=mk (1 + X^2 + X^3 + X^4 + X^5 + X^6) := by change (mk (X + X^2 + X^3 + X^6 + X^7 + X^8 + X^9))^(6+1)=mk (1 + X^2 + X^3 + X^4 + X^5 + X^6); rw [pow_succ,pow8_2_even,mul8_2]
lemma sq8_3 : (mk (1 + X^2 + X^3 + X^4 + X^5 + X^6))^2=mk (X^2 + X^5 + X^6 + X^10 + X^11) := by
  apply mk_pow_of_identity P _ _ (1) (X^3 + X^4 + X^5 + 2*X^6 + 2*X^7 + 2*X^8 + 2*X^9 + X^10); unfold P; ring
lemma pow8_3 : (mk (X + X^2 + X^3 + X^6 + X^7 + X^8 + X^9))^14=mk (X^2 + X^5 + X^6 + X^10 + X^11) := by change (mk (X + X^2 + X^3 + X^6 + X^7 + X^8 + X^9))^(7*2)=mk (X^2 + X^5 + X^6 + X^10 + X^11); rw [pow_mul,pow8_2,sq8_3]
lemma sq8_4 : (mk (X^2 + X^5 + X^6 + X^10 + X^11))^2=mk (1 + X + X^2 + X^5 + X^7 + X^8 + X^10) := by
  apply mk_pow_of_identity P _ _ (1 + X + X^3 + X^6 + X^9 + X^10) (- 1 - X - X^2 - X^3 - 2*X^5 - X^6 - X^8 - X^9 - X^10 - X^11 - 2*X^14 + 2*X^16 - X^18); unfold P; ring
lemma pow8_4 : (mk (X + X^2 + X^3 + X^6 + X^7 + X^8 + X^9))^28=mk (1 + X + X^2 + X^5 + X^7 + X^8 + X^10) := by change (mk (X + X^2 + X^3 + X^6 + X^7 + X^8 + X^9))^(14*2)=mk (1 + X + X^2 + X^5 + X^7 + X^8 + X^10); rw [pow_mul,pow8_3,sq8_4]
lemma sq8_5 : (mk (1 + X + X^2 + X^5 + X^7 + X^8 + X^10))^2=mk (X^4 + X^9 + X^11) := by
  apply mk_pow_of_identity P _ _ (1 + X^4 + X^5 + X^6 + X^7 + X^8) (X + X^2 + X^3 - X^4 + X^7 + X^10 - X^11 + X^15 - X^16 - X^19); unfold P; ring
lemma pow8_5 : (mk (X + X^2 + X^3 + X^6 + X^7 + X^8 + X^9))^56=mk (X^4 + X^9 + X^11) := by change (mk (X + X^2 + X^3 + X^6 + X^7 + X^8 + X^9))^(28*2)=mk (X^4 + X^9 + X^11); rw [pow_mul,pow8_4,sq8_5]
lemma sq8_6 : (mk (X^4 + X^9 + X^11))^2=mk (X^3 + X^4 + X^5 + X^8 + X^9 + X^10) := by
  apply mk_pow_of_identity P _ _ (X^3 + X^4 + X^6 + X^7 + X^8 + X^9 + X^10) (- X^3 - X^4 - X^5 - X^6 - X^7 - 2*X^8 - 2*X^9 - 2*X^10 - 2*X^11 - 2*X^12 - 2*X^14 - X^15 - X^16 - X^17 - X^18 - X^19 - X^21); unfold P; ring
lemma mul8_6 : mk (X^3 + X^4 + X^5 + X^8 + X^9 + X^10)*mk (X + X^2 + X^3 + X^6 + X^7 + X^8 + X^9)=mk (1 + X^5 + X^11) := by
  apply mk_mul_of_identity P _ _ _ (1 + X^2 + X^4 + X^6 + X^7) (- 1 - X^2 - X^4 - X^8 + X^10 + X^11 + X^12 + X^13 + X^16 + X^17); unfold P; ring
lemma pow8_6_even : (mk (X + X^2 + X^3 + X^6 + X^7 + X^8 + X^9))^112=mk (X^3 + X^4 + X^5 + X^8 + X^9 + X^10) := by change (mk (X + X^2 + X^3 + X^6 + X^7 + X^8 + X^9))^(56*2)=mk (X^3 + X^4 + X^5 + X^8 + X^9 + X^10); rw [pow_mul,pow8_5,sq8_6]
lemma pow8_6 : (mk (X + X^2 + X^3 + X^6 + X^7 + X^8 + X^9))^113=mk (1 + X^5 + X^11) := by change (mk (X + X^2 + X^3 + X^6 + X^7 + X^8 + X^9))^(112+1)=mk (1 + X^5 + X^11); rw [pow_succ,pow8_6_even,mul8_6]
lemma sq8_7 : (mk (1 + X^5 + X^11))^2=mk (1 + X + X^3 + X^6 + X^8) := by
  apply mk_pow_of_identity P _ _ (X + X^5 + X^7 + X^8 + X^9 + X^10) (- X - X^3 - X^6 - X^7 - X^8 - 2*X^9 - X^10 - 2*X^12 - 2*X^13 - X^14 - X^15 - X^17 - X^18 - X^19 - X^20 - X^21); unfold P; ring
lemma mul8_7 : mk (1 + X + X^3 + X^6 + X^8)*mk (X + X^2 + X^3 + X^6 + X^7 + X^8 + X^9)=mk (X + X^8) := by
  apply mk_mul_of_identity P _ _ _ (X^5) (X^2 + X^3 + X^4 + X^6 + X^7 + X^8 + 2*X^9 + X^10 + X^11 + X^12 + X^14 + X^15); unfold P; ring
lemma pow8_7_even : (mk (X + X^2 + X^3 + X^6 + X^7 + X^8 + X^9))^226=mk (1 + X + X^3 + X^6 + X^8) := by change (mk (X + X^2 + X^3 + X^6 + X^7 + X^8 + X^9))^(113*2)=mk (1 + X + X^3 + X^6 + X^8); rw [pow_mul,pow8_6,sq8_7]
lemma pow8_7 : (mk (X + X^2 + X^3 + X^6 + X^7 + X^8 + X^9))^227=mk (X + X^8) := by change (mk (X + X^2 + X^3 + X^6 + X^7 + X^8 + X^9))^(226+1)=mk (X + X^8); rw [pow_succ,pow8_7_even,mul8_7]
lemma sq8_8 : (mk (X + X^8))^2=mk (X + X^6 + X^10 + X^11) := by
  apply mk_pow_of_identity P _ _ (X + X^2 + X^3 + X^4) (- X - X^3 - X^4 - X^5 - 2*X^6 - X^7 - X^8 - X^10 - X^11 - X^12 - X^13 - X^14 - X^15); unfold P; ring
lemma mul8_8 : mk (X + X^6 + X^10 + X^11)*mk (X + X^2 + X^3 + X^6 + X^7 + X^8 + X^9)=mk (1 + X + X^3 + X^4 + X^6 + X^7 + X^8 + X^11) := by
  apply mk_mul_of_identity P _ _ _ (1 + X + X^3 + X^4 + X^5 + X^6 + X^7 + X^8) (- 1 - X - X^3 - X^4 - 2*X^5 - 2*X^6 - X^7 - 2*X^8 - X^9 - X^10 - 2*X^11 - X^12 - X^15 - X^16); unfold P; ring
lemma pow8_8_even : (mk (X + X^2 + X^3 + X^6 + X^7 + X^8 + X^9))^454=mk (X + X^6 + X^10 + X^11) := by change (mk (X + X^2 + X^3 + X^6 + X^7 + X^8 + X^9))^(227*2)=mk (X + X^6 + X^10 + X^11); rw [pow_mul,pow8_7,sq8_8]
lemma pow8_8 : (mk (X + X^2 + X^3 + X^6 + X^7 + X^8 + X^9))^455=mk (1 + X + X^3 + X^4 + X^6 + X^7 + X^8 + X^11) := by change (mk (X + X^2 + X^3 + X^6 + X^7 + X^8 + X^9))^(454+1)=mk (1 + X + X^3 + X^4 + X^6 + X^7 + X^8 + X^11); rw [pow_succ,pow8_8_even,mul8_8]
def Rpoly : Fin 9→R := ![(1 + X^2 + X^3 + X^6 + X^7 + X^8 + X^9),(1),(1 + X + X^3 + X^4 + X^6 + X^11),(X + X^3 + X^4 + X^5 + X^8 + X^10 + X^11),(X + X^2 + X^5 + X^6 + X^8),(X^7 + X^8),(1 + X + X^2 + X^4 + X^5 + X^6 + X^7 + X^9 + X^10 + X^11),(1 + X + X^2 + X^5 + X^6 + X^8),(1 + X + X^3 + X^4 + X^6 + X^7 + X^8 + X^11)]
def Rmat : Fin 9→Fin 12→ZMod 2 := ![![1,0,1,1,0,0,1,1,1,1,0,0],![1,0,0,0,0,0,0,0,0,0,0,0],![1,1,0,1,1,0,1,0,0,0,0,1],![0,1,0,1,1,1,0,0,1,0,1,1],![0,1,1,0,0,1,1,0,1,0,0,0],![0,0,0,0,0,0,0,1,1,0,0,0],![1,1,1,0,1,1,1,1,0,1,1,1],![1,1,1,0,0,1,1,0,1,0,0,0],![1,1,0,1,1,0,1,1,1,0,0,1]]
lemma rdegree : ∀ i,(Rpoly i).natDegree<P.natDegree := by intro i; rw [P_degree]; fin_cases i <;> simp [Rpoly] <;> compute_degree!
lemma rcoeff : ∀ i (j:Fin 12),(Rpoly i).coeff j=Rmat i j := by intro i j; fin_cases i <;> fin_cases j <;> norm_num [Rpoly,Rmat,coeff_add,coeff_X_pow,coeff_X,coeff_one]
lemma label_inj : Function.Injective (fun i=>mk (Rpoly i)) := mk_labels_injective P P_monic 9 12 Rpoly rdegree Rmat rcoeff (by decide)
lemma power_label : ∀ i:Fin 9,(mk (Cpoly i))^455=mk (Rpoly i) := by
  intro i
  fin_cases i
  · exact pow0_8
  · exact pow1_8
  · exact pow2_8
  · exact pow3_8
  · exact pow4_8
  · exact pow5_8
  · exact pow6_8
  · exact pow7_8
  · exact pow8_8
lemma hc_cons : ∀ i:Fin 9, (mk (Cpoly i))=@Fin.cons 8 (fun _=>E) (mk (X + X^2 + X^3 + X^5 + X^6 + X^7 + X^9 + X^10)) (fun i=>mk (bpoly i)) i := by intro i; fin_cases i <;> rfl
lemma hinj : Function.Injective (fun i:Fin 9=>(@Fin.cons 8 (fun _=>E) (mk (X + X^2 + X^3 + X^5 + X^6 + X^7 + X^9 + X^10)) (fun i=>mk (bpoly i)) i)^(455)) := by
  intro i j h; apply label_inj; change mk (Rpoly i)=mk (Rpoly j); rw [←power_label i,←power_label j,hc_cons,hc_cons]; exact h
theorem case_partition {K F:Type*} [Field K] [Field F] [Algebra K F] [Fintype K] [Fintype F]
    [Module (ZMod 2) K] [Module (ZMod 2) F] [IsScalarTower (ZMod 2) K K] [IsScalarTower (ZMod 2) K F]
    (hK:Fintype.card K=2) (hF:Fintype.card F=4096) : hasProjectiveCircuitPartition K F 9 := by
  exact prime_witness_partition (K:=K) (F:=F) P P_irreducible hK (by norm_num [P_degree,hF]) 6 455 (by decide)
    (by norm_num [hF]) (by rw [hK]; decide) _ bindep _ zsum zne hinj
#print axioms case_partition
end Case12Q2K9
