import Case6Q3K7
import LabelCert
open Polynomial CircuitCertificate ProjectiveTiling
open scoped BigOperators
set_option linter.unusedSimpArgs false
set_option linter.unusedTactic false
set_option linter.unnecessarySeqFocus false
noncomputable section
namespace Case6Q3K7
local instance : Fact (Nat.Prime 3) := ⟨by decide⟩
local notation "R" => (ZMod 3)[X]
local notation "E" => AdjoinRoot P
local notation "mk" => AdjoinRoot.mk P
lemma P_monic : P.Monic := by unfold P; monicity!
def bpoly : Fin 6→R := ![(1),(X),(X^2),(1 + X + 2*X^3 + 2*X^5),(X^4),(X^5)]
def Cpoly : Fin 7→R := ![(1 + X + 2*X^2 + X^3 + 2*X^4),(1),(X),(X^2),(1 + X + 2*X^3 + 2*X^5),(X^4),(X^5)]
def bmat : Fin 6→Fin 6→ZMod 3 := ![![1,0,0,0,0,0],![0,1,0,0,0,0],![0,0,1,0,0,0],![1,1,0,2,0,2],![0,0,0,0,1,0],![0,0,0,0,0,1]]
def Lmat : Fin 6→Fin 6→ZMod 3 := ![![1,0,0,1,0,0],![0,1,0,1,0,0],![0,0,1,0,0,0],![0,0,0,2,0,0],![0,0,0,0,1,0],![0,0,0,2,0,1]]
lemma bdegree : ∀ i,(bpoly i).natDegree<P.natDegree := by intro i; rw [P_degree]; fin_cases i <;> simp [bpoly] <;> compute_degree!
lemma bcoeff : ∀ i (j:Fin 6),(bpoly i).coeff j=bmat i j := by intro i j; fin_cases i <;> fin_cases j <;> norm_num [bpoly,bmat,coeff_add,coeff_X_pow,coeff_X,coeff_one]
lemma bleft : ∀ i j,(∑ l,Lmat i l*(bpoly j).coeff l)=if i=j then 1 else 0 := by
  simp_rw [bcoeff]
  decide
lemma bindep : LinearIndependent (ZMod 3) (fun i=>mk (bpoly i)) := linearIndependent_mk_of_left_inverse P P_monic 6 6 bpoly Lmat bdegree bleft
lemma zsum : mk (1 + X + 2*X^2 + X^3 + 2*X^4)=-(∑ i:Fin 6,mk (bpoly i)) := by
  rw [eq_neg_iff_add_eq_zero]
  have h : ((1 + X + 2*X^2 + X^3 + 2*X^4):R)+(∑ i:Fin 6,bpoly i)=(3:R)*(1 + X + X^2 + X^3 + X^4 + X^5) := by simp [bpoly,Fin.sum_univ_succ]; ring
  have hh := congrArg mk h
  have hp : (3:R)=0 := CharP.cast_eq_zero R 3
  rw [hp,zero_mul,map_zero] at hh
  simpa only [map_sum,map_add] using hh
lemma zne : mk (1 + X + 2*X^2 + X^3 + 2*X^4)≠0 := by
  apply AdjoinRoot.mk_ne_zero_of_natDegree_lt P_monic
  · have h : ((1 + X + 2*X^2 + X^3 + 2*X^4):R).natDegree=4 := by compute_degree!
    intro he; simp [he] at h
  · rw [P_degree]; compute_degree!
lemma sq0_1 : (mk (1 + X + 2*X^2 + X^3 + 2*X^4))^2=mk (2 + 2*X^2 + 2*X^4 + 2*X^5) := by
  apply mk_pow_of_identity P _ _ (2 + 2*X + X^2) (- 1 + X^4 + X^6 + X^8); unfold P; ring
lemma mul0_1 : mk (2 + 2*X^2 + 2*X^4 + 2*X^5)*mk (1 + X + 2*X^2 + X^3 + 2*X^4)=mk (2 + X + 2*X^2 + 2*X^3 + X^4) := by
  apply mk_mul_of_identity P _ _ _ (X + X^2 + X^3) (X^2 + 2*X^4 + X^5 + 2*X^6 + X^7 + X^8 + X^9); unfold P; ring
lemma pow0_1_even : (mk (1 + X + 2*X^2 + X^3 + 2*X^4))^2=mk (2 + 2*X^2 + 2*X^4 + 2*X^5) := by change (mk (1 + X + 2*X^2 + X^3 + 2*X^4))^(1*2)=mk (2 + 2*X^2 + 2*X^4 + 2*X^5); rw [pow_mul,pow_one,sq0_1]
lemma pow0_1 : (mk (1 + X + 2*X^2 + X^3 + 2*X^4))^3=mk (2 + X + 2*X^2 + 2*X^3 + X^4) := by change (mk (1 + X + 2*X^2 + X^3 + 2*X^4))^(2+1)=mk (2 + X + 2*X^2 + 2*X^3 + X^4); rw [pow_succ,pow0_1_even,mul0_1]
lemma sq0_2 : (mk (2 + X + 2*X^2 + 2*X^3 + X^4))^2=mk (2*X + X^2 + 2*X^3 + X^4) := by
  apply mk_pow_of_identity P _ _ (1 + 2*X + X^2) (1 + 2*X^2 + 2*X^3 + 2*X^4 + 2*X^5 + X^6); unfold P; ring
lemma pow0_2 : (mk (1 + X + 2*X^2 + X^3 + 2*X^4))^6=mk (2*X + X^2 + 2*X^3 + X^4) := by change (mk (1 + X + 2*X^2 + X^3 + 2*X^4))^(3*2)=mk (2*X + X^2 + 2*X^3 + X^4); rw [pow_mul,pow0_1,sq0_2]
lemma sq0_3 : (mk (2*X + X^2 + 2*X^3 + X^4))^2=mk (1 + X + X^2 + X^3 + X^4 + 2*X^5) := by
  apply mk_pow_of_identity P _ _ (2 + 2*X + X^2) (- 1 - X - X^3 + X^4); unfold P; ring
lemma mul0_3 : mk (1 + X + X^2 + X^3 + X^4 + 2*X^5)*mk (1 + X + 2*X^2 + X^3 + 2*X^4)=mk (2 + 2*X + 2*X^4 + 2*X^5) := by
  apply mk_mul_of_identity P _ _ _ (2 + 2*X^2 + X^3) (- 1 + X^4 - X^5 + X^6 + X^7 + X^9); unfold P; ring
lemma pow0_3_even : (mk (1 + X + 2*X^2 + X^3 + 2*X^4))^12=mk (1 + X + X^2 + X^3 + X^4 + 2*X^5) := by change (mk (1 + X + 2*X^2 + X^3 + 2*X^4))^(6*2)=mk (1 + X + X^2 + X^3 + X^4 + 2*X^5); rw [pow_mul,pow0_2,sq0_3]
lemma pow0_3 : (mk (1 + X + 2*X^2 + X^3 + 2*X^4))^13=mk (2 + 2*X + 2*X^4 + 2*X^5) := by change (mk (1 + X + 2*X^2 + X^3 + 2*X^4))^(12+1)=mk (2 + 2*X + 2*X^4 + 2*X^5); rw [pow_succ,pow0_3_even,mul0_3]
lemma sq0_4 : (mk (2 + 2*X + 2*X^4 + 2*X^5))^2=mk (1 + X^3 + 2*X^4 + 2*X^5) := by
  apply mk_pow_of_identity P _ _ (2*X + X^2 + X^4) (1 + 2*X + X^2 - X^3 + 4*X^5 + X^6 - 2*X^7 + X^8 + 2*X^9 + X^10); unfold P; ring
lemma pow0_4 : (mk (1 + X + 2*X^2 + X^3 + 2*X^4))^26=mk (1 + X^3 + 2*X^4 + 2*X^5) := by change (mk (1 + X + 2*X^2 + X^3 + 2*X^4))^(13*2)=mk (1 + X^3 + 2*X^4 + 2*X^5); rw [pow_mul,pow0_3,sq0_4]
lemma sq0_5 : (mk (1 + X^3 + 2*X^4 + 2*X^5))^2=mk (2*X + 2*X^3 + 2*X^4 + X^5) := by
  apply mk_pow_of_identity P _ _ (1 + X + 2*X^2 + X^4) (- X - X^2 - X^3 - X^4 - X^5 - X^6 - X^7 + 2*X^8 + 2*X^9 + X^10); unfold P; ring
lemma pow0_5 : (mk (1 + X + 2*X^2 + X^3 + 2*X^4))^52=mk (2*X + 2*X^3 + 2*X^4 + X^5) := by change (mk (1 + X + 2*X^2 + X^3 + 2*X^4))^(26*2)=mk (2*X + 2*X^3 + 2*X^4 + X^5); rw [pow_mul,pow0_4,sq0_5]
lemma sq0_6 : (mk (2*X + 2*X^3 + 2*X^4 + X^5))^2=mk (2 + 2*X + 2*X^2 + X^3 + X^4 + 2*X^5) := by
  apply mk_pow_of_identity P _ _ (1 + X + X^2 + 2*X^3 + X^4) (- 1 - X - 2*X^3 + X^4 + X^7 + X^8); unfold P; ring
lemma pow0_6 : (mk (1 + X + 2*X^2 + X^3 + 2*X^4))^104=mk (2 + 2*X + 2*X^2 + X^3 + X^4 + 2*X^5) := by change (mk (1 + X + 2*X^2 + X^3 + 2*X^4))^(52*2)=mk (2 + 2*X + 2*X^2 + X^3 + X^4 + 2*X^5); rw [pow_mul,pow0_5,sq0_6]
lemma sq1_1 : (mk (1))^2=mk (1) := by
  apply mk_pow_of_identity P _ _ 0 0; unfold P; ring
lemma mul1_1 : mk (1)*mk (1)=mk (1) := by
  apply mk_mul_of_identity P _ _ _ 0 0; unfold P; ring
lemma pow1_1_even : (mk (1))^2=mk (1) := by change (mk (1))^(1*2)=mk (1); rw [pow_mul,pow_one,sq1_1]
lemma pow1_1 : (mk (1))^3=mk (1) := by change (mk (1))^(2+1)=mk (1); rw [pow_succ,pow1_1_even,mul1_1]
lemma sq1_2 : (mk (1))^2=mk (1) := by
  apply mk_pow_of_identity P _ _ 0 0; unfold P; ring
lemma pow1_2 : (mk (1))^6=mk (1) := by change (mk (1))^(3*2)=mk (1); rw [pow_mul,pow1_1,sq1_2]
lemma sq1_3 : (mk (1))^2=mk (1) := by
  apply mk_pow_of_identity P _ _ 0 0; unfold P; ring
lemma mul1_3 : mk (1)*mk (1)=mk (1) := by
  apply mk_mul_of_identity P _ _ _ 0 0; unfold P; ring
lemma pow1_3_even : (mk (1))^12=mk (1) := by change (mk (1))^(6*2)=mk (1); rw [pow_mul,pow1_2,sq1_3]
lemma pow1_3 : (mk (1))^13=mk (1) := by change (mk (1))^(12+1)=mk (1); rw [pow_succ,pow1_3_even,mul1_3]
lemma sq1_4 : (mk (1))^2=mk (1) := by
  apply mk_pow_of_identity P _ _ 0 0; unfold P; ring
lemma pow1_4 : (mk (1))^26=mk (1) := by change (mk (1))^(13*2)=mk (1); rw [pow_mul,pow1_3,sq1_4]
lemma sq1_5 : (mk (1))^2=mk (1) := by
  apply mk_pow_of_identity P _ _ 0 0; unfold P; ring
lemma pow1_5 : (mk (1))^52=mk (1) := by change (mk (1))^(26*2)=mk (1); rw [pow_mul,pow1_4,sq1_5]
lemma sq1_6 : (mk (1))^2=mk (1) := by
  apply mk_pow_of_identity P _ _ 0 0; unfold P; ring
lemma pow1_6 : (mk (1))^104=mk (1) := by change (mk (1))^(52*2)=mk (1); rw [pow_mul,pow1_5,sq1_6]
lemma sq2_1 : (mk (X))^2=mk (X^2) := by
  apply mk_pow_of_identity P _ _ 0 0; unfold P; ring
lemma mul2_1 : mk (X^2)*mk (X)=mk (X^3) := by
  apply mk_mul_of_identity P _ _ _ 0 0; unfold P; ring
lemma pow2_1_even : (mk (X))^2=mk (X^2) := by change (mk (X))^(1*2)=mk (X^2); rw [pow_mul,pow_one,sq2_1]
lemma pow2_1 : (mk (X))^3=mk (X^3) := by change (mk (X))^(2+1)=mk (X^3); rw [pow_succ,pow2_1_even,mul2_1]
lemma sq2_2 : (mk (X^3))^2=mk (2 + 2*X^2 + X^3 + X^5) := by
  apply mk_pow_of_identity P _ _ (1) (- 1 - X^2 - X^3 - X^5); unfold P; ring
lemma pow2_2 : (mk (X))^6=mk (2 + 2*X^2 + X^3 + X^5) := by change (mk (X))^(3*2)=mk (2 + 2*X^2 + X^3 + X^5); rw [pow_mul,pow2_1,sq2_2]
lemma sq2_3 : (mk (2 + 2*X^2 + X^3 + X^5))^2=mk (1 + X + 2*X^2 + X^3 + 2*X^4 + X^5) := by
  apply mk_pow_of_identity P _ _ (2*X + X^3 + X^4) (1 - X + 2*X^2 - X^4 + 2*X^5 - 2*X^6 - X^9); unfold P; ring
lemma mul2_3 : mk (1 + X + 2*X^2 + X^3 + 2*X^4 + X^5)*mk (X)=mk (2 + X + X^4) := by
  apply mk_mul_of_identity P _ _ _ (1) (- 1); unfold P; ring
lemma pow2_3_even : (mk (X))^12=mk (1 + X + 2*X^2 + X^3 + 2*X^4 + X^5) := by change (mk (X))^(6*2)=mk (1 + X + 2*X^2 + X^3 + 2*X^4 + X^5); rw [pow_mul,pow2_2,sq2_3]
lemma pow2_3 : (mk (X))^13=mk (2 + X + X^4) := by change (mk (X))^(12+1)=mk (2 + X + X^4); rw [pow_succ,pow2_3_even,mul2_3]
lemma sq2_4 : (mk (2 + X + X^4))^2=mk (2*X^2 + X^4 + X^5) := by
  apply mk_pow_of_identity P _ _ (1 + X + X^2) (1 + X - X^2 - X^3 - X^5 - X^6 - X^7); unfold P; ring
lemma pow2_4 : (mk (X))^26=mk (2*X^2 + X^4 + X^5) := by change (mk (X))^(13*2)=mk (2*X^2 + X^4 + X^5); rw [pow_mul,pow2_3,sq2_4]
lemma sq2_5 : (mk (2*X^2 + X^4 + X^5))^2=mk (2*X^2 + 2*X^4 + X^5) := by
  apply mk_pow_of_identity P _ _ (X^2 + X^4) (- X^2 - X^5 + X^6); unfold P; ring
lemma pow2_5 : (mk (X))^52=mk (2*X^2 + 2*X^4 + X^5) := by change (mk (X))^(26*2)=mk (2*X^2 + 2*X^4 + X^5); rw [pow_mul,pow2_4,sq2_5]
lemma sq2_6 : (mk (2*X^2 + 2*X^4 + X^5))^2=mk (1 + X + X^2 + X^3 + 2*X^4) := by
  apply mk_pow_of_identity P _ _ (2 + 2*X + 2*X^3 + X^4) (- 1 - X - X^2 - 3*X^3 - X^4 - 2*X^5 - X^6); unfold P; ring
lemma pow2_6 : (mk (X))^104=mk (1 + X + X^2 + X^3 + 2*X^4) := by change (mk (X))^(52*2)=mk (1 + X + X^2 + X^3 + 2*X^4); rw [pow_mul,pow2_5,sq2_6]
lemma sq3_1 : (mk (X^2))^2=mk (X^4) := by
  apply mk_pow_of_identity P _ _ 0 0; unfold P; ring
lemma mul3_1 : mk (X^4)*mk (X^2)=mk (2 + 2*X^2 + X^3 + X^5) := by
  apply mk_mul_of_identity P _ _ _ (1) (- 1 - X^2 - X^3 - X^5); unfold P; ring
lemma pow3_1_even : (mk (X^2))^2=mk (X^4) := by change (mk (X^2))^(1*2)=mk (X^4); rw [pow_mul,pow_one,sq3_1]
lemma pow3_1 : (mk (X^2))^3=mk (2 + 2*X^2 + X^3 + X^5) := by change (mk (X^2))^(2+1)=mk (2 + 2*X^2 + X^3 + X^5); rw [pow_succ,pow3_1_even,mul3_1]
lemma sq3_2 : (mk (2 + 2*X^2 + X^3 + X^5))^2=mk (1 + X + 2*X^2 + X^3 + 2*X^4 + X^5) := by
  apply mk_pow_of_identity P _ _ (2*X + X^3 + X^4) (1 - X + 2*X^2 - X^4 + 2*X^5 - 2*X^6 - X^9); unfold P; ring
lemma pow3_2 : (mk (X^2))^6=mk (1 + X + 2*X^2 + X^3 + 2*X^4 + X^5) := by change (mk (X^2))^(3*2)=mk (1 + X + 2*X^2 + X^3 + 2*X^4 + X^5); rw [pow_mul,pow3_1,sq3_2]
lemma sq3_3 : (mk (1 + X + 2*X^2 + X^3 + 2*X^4 + X^5))^2=mk (2 + X^2 + X^3) := by
  apply mk_pow_of_identity P _ _ (2 + 2*X + 2*X^2 + 2*X^3 + X^4) (- 1 - X^3 + X^4); unfold P; ring
lemma mul3_3 : mk (2 + X^2 + X^3)*mk (X^2)=mk (2*X^2 + X^4 + X^5) := by
  apply mk_mul_of_identity P _ _ _ 0 0; unfold P; ring
lemma pow3_3_even : (mk (X^2))^12=mk (2 + X^2 + X^3) := by change (mk (X^2))^(6*2)=mk (2 + X^2 + X^3); rw [pow_mul,pow3_2,sq3_3]
lemma pow3_3 : (mk (X^2))^13=mk (2*X^2 + X^4 + X^5) := by change (mk (X^2))^(12+1)=mk (2*X^2 + X^4 + X^5); rw [pow_succ,pow3_3_even,mul3_3]
lemma sq3_4 : (mk (2*X^2 + X^4 + X^5))^2=mk (2*X^2 + 2*X^4 + X^5) := by
  apply mk_pow_of_identity P _ _ (X^2 + X^4) (- X^2 - X^5 + X^6); unfold P; ring
lemma pow3_4 : (mk (X^2))^26=mk (2*X^2 + 2*X^4 + X^5) := by change (mk (X^2))^(13*2)=mk (2*X^2 + 2*X^4 + X^5); rw [pow_mul,pow3_3,sq3_4]
lemma sq3_5 : (mk (2*X^2 + 2*X^4 + X^5))^2=mk (1 + X + X^2 + X^3 + 2*X^4) := by
  apply mk_pow_of_identity P _ _ (2 + 2*X + 2*X^3 + X^4) (- 1 - X - X^2 - 3*X^3 - X^4 - 2*X^5 - X^6); unfold P; ring
lemma pow3_5 : (mk (X^2))^52=mk (1 + X + X^2 + X^3 + 2*X^4) := by change (mk (X^2))^(26*2)=mk (1 + X + X^2 + X^3 + 2*X^4); rw [pow_mul,pow3_4,sq3_5]
lemma sq3_6 : (mk (1 + X + X^2 + X^3 + 2*X^4))^2=mk (X^2 + 2*X^4 + 2*X^5) := by
  apply mk_pow_of_identity P _ _ (1 + 2*X + X^2) (X^8); unfold P; ring
lemma pow3_6 : (mk (X^2))^104=mk (X^2 + 2*X^4 + 2*X^5) := by change (mk (X^2))^(52*2)=mk (X^2 + 2*X^4 + 2*X^5); rw [pow_mul,pow3_5,sq3_6]
lemma sq4_1 : (mk (1 + X + 2*X^3 + 2*X^5))^2=mk (1 + X + X^2 + 2*X^3 + X^4) := by
  apply mk_pow_of_identity P _ _ (X + X^3 + X^4) (X^5 + X^6 - X^7 + 2*X^8 - X^9 + X^10); unfold P; ring
lemma mul4_1 : mk (1 + X + X^2 + 2*X^3 + X^4)*mk (1 + X + 2*X^3 + 2*X^5)=mk (1 + X + 2*X^2 + 2*X^3) := by
  apply mk_mul_of_identity P _ _ _ (X + 2*X^3) (X^4 + X^5 + X^7); unfold P; ring
lemma pow4_1_even : (mk (1 + X + 2*X^3 + 2*X^5))^2=mk (1 + X + X^2 + 2*X^3 + X^4) := by change (mk (1 + X + 2*X^3 + 2*X^5))^(1*2)=mk (1 + X + X^2 + 2*X^3 + X^4); rw [pow_mul,pow_one,sq4_1]
lemma pow4_1 : (mk (1 + X + 2*X^3 + 2*X^5))^3=mk (1 + X + 2*X^2 + 2*X^3) := by change (mk (1 + X + 2*X^3 + 2*X^5))^(2+1)=mk (1 + X + 2*X^2 + 2*X^3); rw [pow_succ,pow4_1_even,mul4_1]
lemma sq4_2 : (mk (1 + X + 2*X^2 + 2*X^3))^2=mk (2*X + X^2 + 2*X^4) := by
  apply mk_pow_of_identity P _ _ (1) (X^2 + 2*X^3 + 2*X^4 + 2*X^5 + X^6); unfold P; ring
lemma pow4_2 : (mk (1 + X + 2*X^3 + 2*X^5))^6=mk (2*X + X^2 + 2*X^4) := by change (mk (1 + X + 2*X^3 + 2*X^5))^(3*2)=mk (2*X + X^2 + 2*X^4); rw [pow_mul,pow4_1,sq4_2]
lemma sq4_3 : (mk (2*X + X^2 + 2*X^4))^2=mk (1 + 2*X + X^2 + 2*X^3 + X^4 + 2*X^5) := by
  apply mk_pow_of_identity P _ _ (2 + X + X^2) (- 1 - X - X^3 - X^4 - X^7 + X^8); unfold P; ring
lemma mul4_3 : mk (1 + 2*X + X^2 + 2*X^3 + X^4 + 2*X^5)*mk (1 + X + 2*X^3 + 2*X^5)=mk (2*X + 2*X^3 + 2*X^4 + X^5) := by
  apply mk_mul_of_identity P _ _ _ (1 + X + 2*X^2 + X^4) (2*X^6 - X^7 + 2*X^8 + X^10); unfold P; ring
lemma pow4_3_even : (mk (1 + X + 2*X^3 + 2*X^5))^12=mk (1 + 2*X + X^2 + 2*X^3 + X^4 + 2*X^5) := by change (mk (1 + X + 2*X^3 + 2*X^5))^(6*2)=mk (1 + 2*X + X^2 + 2*X^3 + X^4 + 2*X^5); rw [pow_mul,pow4_2,sq4_3]
lemma pow4_3 : (mk (1 + X + 2*X^3 + 2*X^5))^13=mk (2*X + 2*X^3 + 2*X^4 + X^5) := by change (mk (1 + X + 2*X^3 + 2*X^5))^(12+1)=mk (2*X + 2*X^3 + 2*X^4 + X^5); rw [pow_succ,pow4_3_even,mul4_3]
lemma sq4_4 : (mk (2*X + 2*X^3 + 2*X^4 + X^5))^2=mk (2 + 2*X + 2*X^2 + X^3 + X^4 + 2*X^5) := by
  apply mk_pow_of_identity P _ _ (1 + X + X^2 + 2*X^3 + X^4) (- 1 - X - 2*X^3 + X^4 + X^7 + X^8); unfold P; ring
lemma pow4_4 : (mk (1 + X + 2*X^3 + 2*X^5))^26=mk (2 + 2*X + 2*X^2 + X^3 + X^4 + 2*X^5) := by change (mk (1 + X + 2*X^3 + 2*X^5))^(13*2)=mk (2 + 2*X + 2*X^2 + X^3 + X^4 + 2*X^5); rw [pow_mul,pow4_3,sq4_4]
lemma sq4_5 : (mk (2 + 2*X + 2*X^2 + X^3 + X^4 + 2*X^5))^2=mk (2 + 2*X + X^4 + 2*X^5) := by
  apply mk_pow_of_identity P _ _ (2 + X^2 + 2*X^3 + X^4) (2*X + 3*X^2 + 2*X^3 + 3*X^4 + 2*X^5 + 2*X^6 + 2*X^7 + X^10); unfold P; ring
lemma pow4_5 : (mk (1 + X + 2*X^3 + 2*X^5))^52=mk (2 + 2*X + X^4 + 2*X^5) := by change (mk (1 + X + 2*X^3 + 2*X^5))^(26*2)=mk (2 + 2*X + X^4 + 2*X^5); rw [pow_mul,pow4_4,sq4_5]
lemma sq4_6 : (mk (2 + 2*X + X^4 + 2*X^5))^2=mk (X + X^3 + X^4 + 2*X^5) := by
  apply mk_pow_of_identity P _ _ (1 + X + 2*X^3 + X^4) (1 + 2*X + X^2 - 2*X^3 + 2*X^5 - X^7 - X^8 + X^10); unfold P; ring
lemma pow4_6 : (mk (1 + X + 2*X^3 + 2*X^5))^104=mk (X + X^3 + X^4 + 2*X^5) := by change (mk (1 + X + 2*X^3 + 2*X^5))^(52*2)=mk (X + X^3 + X^4 + 2*X^5); rw [pow_mul,pow4_5,sq4_6]
lemma sq5_1 : (mk (X^4))^2=mk (2 + 2*X + X^2 + 2*X^5) := by
  apply mk_pow_of_identity P _ _ (1 + X + X^2) (- 1 - X - X^2 - X^3 - X^4 - 2*X^5 - X^6 - X^7); unfold P; ring
lemma mul5_1 : mk (2 + 2*X + X^2 + 2*X^5)*mk (X^4)=mk (1 + X + 2*X^2 + X^3 + 2*X^4 + X^5) := by
  apply mk_mul_of_identity P _ _ _ (2 + 2*X + 2*X^2 + 2*X^3) (- 1 - X - 2*X^2 - 3*X^3 - 2*X^4 - 3*X^5 - 3*X^6 - 2*X^7 - 2*X^8); unfold P; ring
lemma pow5_1_even : (mk (X^4))^2=mk (2 + 2*X + X^2 + 2*X^5) := by change (mk (X^4))^(1*2)=mk (2 + 2*X + X^2 + 2*X^5); rw [pow_mul,pow_one,sq5_1]
lemma pow5_1 : (mk (X^4))^3=mk (1 + X + 2*X^2 + X^3 + 2*X^4 + X^5) := by change (mk (X^4))^(2+1)=mk (1 + X + 2*X^2 + X^3 + 2*X^4 + X^5); rw [pow_succ,pow5_1_even,mul5_1]
lemma sq5_2 : (mk (1 + X + 2*X^2 + X^3 + 2*X^4 + X^5))^2=mk (2 + X^2 + X^3) := by
  apply mk_pow_of_identity P _ _ (2 + 2*X + 2*X^2 + 2*X^3 + X^4) (- 1 - X^3 + X^4); unfold P; ring
lemma pow5_2 : (mk (X^4))^6=mk (2 + X^2 + X^3) := by change (mk (X^4))^(3*2)=mk (2 + X^2 + X^3); rw [pow_mul,pow5_1,sq5_2]
lemma sq5_3 : (mk (2 + X^2 + X^3))^2=mk (2*X^3 + X^4) := by
  apply mk_pow_of_identity P _ _ (1) (1 + X^2); unfold P; ring
lemma mul5_3 : mk (2*X^3 + X^4)*mk (X^4)=mk (2*X^2 + 2*X^4 + X^5) := by
  apply mk_mul_of_identity P _ _ _ (X^2) (- X^2 - X^4 - X^5); unfold P; ring
lemma pow5_3_even : (mk (X^4))^12=mk (2*X^3 + X^4) := by change (mk (X^4))^(6*2)=mk (2*X^3 + X^4); rw [pow_mul,pow5_2,sq5_3]
lemma pow5_3 : (mk (X^4))^13=mk (2*X^2 + 2*X^4 + X^5) := by change (mk (X^4))^(12+1)=mk (2*X^2 + 2*X^4 + X^5); rw [pow_succ,pow5_3_even,mul5_3]
lemma sq5_4 : (mk (2*X^2 + 2*X^4 + X^5))^2=mk (1 + X + X^2 + X^3 + 2*X^4) := by
  apply mk_pow_of_identity P _ _ (2 + 2*X + 2*X^3 + X^4) (- 1 - X - X^2 - 3*X^3 - X^4 - 2*X^5 - X^6); unfold P; ring
lemma pow5_4 : (mk (X^4))^26=mk (1 + X + X^2 + X^3 + 2*X^4) := by change (mk (X^4))^(13*2)=mk (1 + X + X^2 + X^3 + 2*X^4); rw [pow_mul,pow5_3,sq5_4]
lemma sq5_5 : (mk (1 + X + X^2 + X^3 + 2*X^4))^2=mk (X^2 + 2*X^4 + 2*X^5) := by
  apply mk_pow_of_identity P _ _ (1 + 2*X + X^2) (X^8); unfold P; ring
lemma pow5_5 : (mk (X^4))^52=mk (X^2 + 2*X^4 + 2*X^5) := by change (mk (X^4))^(26*2)=mk (X^2 + 2*X^4 + 2*X^5); rw [pow_mul,pow5_4,sq5_5]
lemma sq5_6 : (mk (X^2 + 2*X^4 + 2*X^5))^2=mk (2*X^2 + 2*X^4 + X^5) := by
  apply mk_pow_of_identity P _ _ (X^2 + X^4) (- X^2 - X^4 - X^5 + X^6 + X^8 + 2*X^9 + X^10); unfold P; ring
lemma pow5_6 : (mk (X^4))^104=mk (2*X^2 + 2*X^4 + X^5) := by change (mk (X^4))^(52*2)=mk (2*X^2 + 2*X^4 + X^5); rw [pow_mul,pow5_5,sq5_6]
lemma sq6_1 : (mk (X^5))^2=mk (1 + X + 2*X^3 + 2*X^5) := by
  apply mk_pow_of_identity P _ _ (2 + 2*X + X^2 + X^3 + X^4) (- 1 - X - X^2 - 3*X^3 - 2*X^4 - 3*X^5 - 3*X^6 - 2*X^7 - X^8 - X^9); unfold P; ring
lemma mul6_1 : mk (1 + X + 2*X^3 + 2*X^5)*mk (X^5)=mk (2 + X^2 + 2*X^3 + X^5) := by
  apply mk_mul_of_identity P _ _ _ (1 + X^2 + 2*X^3 + 2*X^4) (- 1 - X^2 - 2*X^3 - X^4 - 2*X^5 - 2*X^6 - 2*X^7 - X^8 - 2*X^9); unfold P; ring
lemma pow6_1_even : (mk (X^5))^2=mk (1 + X + 2*X^3 + 2*X^5) := by change (mk (X^5))^(1*2)=mk (1 + X + 2*X^3 + 2*X^5); rw [pow_mul,pow_one,sq6_1]
lemma pow6_1 : (mk (X^5))^3=mk (2 + X^2 + 2*X^3 + X^5) := by change (mk (X^5))^(2+1)=mk (2 + X^2 + 2*X^3 + X^5); rw [pow_succ,pow6_1_even,mul6_1]
lemma sq6_2 : (mk (2 + X^2 + 2*X^3 + X^5))^2=mk (1 + X + 2*X^2 + 2*X^3) := by
  apply mk_pow_of_identity P _ _ (2*X + 2*X^2 + X^3 + X^4) (1 - X + X^3 - 2*X^4 + X^5 - X^6 - 2*X^7 - X^9); unfold P; ring
lemma pow6_2 : (mk (X^5))^6=mk (1 + X + 2*X^2 + 2*X^3) := by change (mk (X^5))^(3*2)=mk (1 + X + 2*X^2 + 2*X^3); rw [pow_mul,pow6_1,sq6_2]
lemma sq6_3 : (mk (1 + X + 2*X^2 + 2*X^3))^2=mk (2*X + X^2 + 2*X^4) := by
  apply mk_pow_of_identity P _ _ (1) (X^2 + 2*X^3 + 2*X^4 + 2*X^5 + X^6); unfold P; ring
lemma mul6_3 : mk (2*X + X^2 + 2*X^4)*mk (X^5)=mk (2 + 2*X^3 + X^4 + X^5) := by
  apply mk_mul_of_identity P _ _ _ (1 + 2*X^2 + 2*X^3) (- 1 - X^2 - 2*X^3 - X^4 - 3*X^5 - X^6 - X^7 - 2*X^8); unfold P; ring
lemma pow6_3_even : (mk (X^5))^12=mk (2*X + X^2 + 2*X^4) := by change (mk (X^5))^(6*2)=mk (2*X + X^2 + 2*X^4); rw [pow_mul,pow6_2,sq6_3]
lemma pow6_3 : (mk (X^5))^13=mk (2 + 2*X^3 + X^4 + X^5) := by change (mk (X^5))^(12+1)=mk (2 + 2*X^3 + X^4 + X^5); rw [pow_succ,pow6_3_even,mul6_3]
lemma sq6_4 : (mk (2 + 2*X^3 + X^4 + X^5))^2=mk (2*X + 2*X^3 + 2*X^4 + X^5) := by
  apply mk_pow_of_identity P _ _ (1 + X + 2*X^2 + X^4) (1 - X - X^2 + X^3 - X^4 - X^5 - X^7 + X^8); unfold P; ring
lemma pow6_4 : (mk (X^5))^26=mk (2*X + 2*X^3 + 2*X^4 + X^5) := by change (mk (X^5))^(13*2)=mk (2*X + 2*X^3 + 2*X^4 + X^5); rw [pow_mul,pow6_3,sq6_4]
lemma sq6_5 : (mk (2*X + 2*X^3 + 2*X^4 + X^5))^2=mk (2 + 2*X + 2*X^2 + X^3 + X^4 + 2*X^5) := by
  apply mk_pow_of_identity P _ _ (1 + X + X^2 + 2*X^3 + X^4) (- 1 - X - 2*X^3 + X^4 + X^7 + X^8); unfold P; ring
lemma pow6_5 : (mk (X^5))^52=mk (2 + 2*X + 2*X^2 + X^3 + X^4 + 2*X^5) := by change (mk (X^5))^(26*2)=mk (2 + 2*X + 2*X^2 + X^3 + X^4 + 2*X^5); rw [pow_mul,pow6_4,sq6_5]
lemma sq6_6 : (mk (2 + 2*X + 2*X^2 + X^3 + X^4 + 2*X^5))^2=mk (2 + 2*X + X^4 + 2*X^5) := by
  apply mk_pow_of_identity P _ _ (2 + X^2 + 2*X^3 + X^4) (2*X + 3*X^2 + 2*X^3 + 3*X^4 + 2*X^5 + 2*X^6 + 2*X^7 + X^10); unfold P; ring
lemma pow6_6 : (mk (X^5))^104=mk (2 + 2*X + X^4 + 2*X^5) := by change (mk (X^5))^(52*2)=mk (2 + 2*X + X^4 + 2*X^5); rw [pow_mul,pow6_5,sq6_6]
def Rpoly : Fin 7→R := ![(2 + 2*X + 2*X^2 + X^3 + X^4 + 2*X^5),(1),(1 + X + X^2 + X^3 + 2*X^4),(X^2 + 2*X^4 + 2*X^5),(X + X^3 + X^4 + 2*X^5),(2*X^2 + 2*X^4 + X^5),(2 + 2*X + X^4 + 2*X^5)]
def Rmat : Fin 7→Fin 6→ZMod 3 := ![![2,2,2,1,1,2],![1,0,0,0,0,0],![1,1,1,1,2,0],![0,0,1,0,2,2],![0,1,0,1,1,2],![0,0,2,0,2,1],![2,2,0,0,1,2]]
lemma rdegree : ∀ i,(Rpoly i).natDegree<P.natDegree := by intro i; rw [P_degree]; fin_cases i <;> simp [Rpoly] <;> compute_degree!
lemma rcoeff : ∀ i (j:Fin 6),(Rpoly i).coeff j=Rmat i j := by intro i j; fin_cases i <;> fin_cases j <;> norm_num [Rpoly,Rmat,coeff_add,coeff_X_pow,coeff_X,coeff_one]
lemma label_inj : Function.Injective (fun i=>mk (Rpoly i)) := mk_labels_injective P P_monic 7 6 Rpoly rdegree Rmat rcoeff (by decide)
lemma power_label : ∀ i:Fin 7,(mk (Cpoly i))^104=mk (Rpoly i) := by
  intro i
  fin_cases i
  · exact pow0_6
  · exact pow1_6
  · exact pow2_6
  · exact pow3_6
  · exact pow4_6
  · exact pow5_6
  · exact pow6_6
lemma hc_cons : ∀ i:Fin 7, (mk (Cpoly i))=@Fin.cons 6 (fun _=>E) (mk (1 + X + 2*X^2 + X^3 + 2*X^4)) (fun i=>mk (bpoly i)) i := by intro i; fin_cases i <;> rfl
lemma hinj : Function.Injective (fun i:Fin 7=>(@Fin.cons 6 (fun _=>E) (mk (1 + X + 2*X^2 + X^3 + 2*X^4)) (fun i=>mk (bpoly i)) i)^(104)) := by
  intro i j h; apply label_inj; change mk (Rpoly i)=mk (Rpoly j); rw [←power_label i,←power_label j,hc_cons,hc_cons]; exact h
theorem case_partition {K F:Type*} [Field K] [Field F] [Algebra K F] [Fintype K] [Fintype F]
    [Module (ZMod 3) K] [Module (ZMod 3) F] [IsScalarTower (ZMod 3) K K] [IsScalarTower (ZMod 3) K F]
    (hK:Fintype.card K=3) (hF:Fintype.card F=729) : hasProjectiveCircuitPartition K F 7 := by
  exact prime_witness_partition (K:=K) (F:=F) P P_irreducible hK (by norm_num [P_degree,hF]) 4 104 (by decide)
    (by norm_num [hF]) (by rw [hK]; decide) _ bindep _ zsum zne hinj
#print axioms case_partition
end Case6Q3K7
