import Case6Q5K7
import LabelCert
open Polynomial CircuitCertificate ProjectiveTiling
open scoped BigOperators
set_option linter.unusedSimpArgs false
set_option linter.unusedTactic false
noncomputable section
namespace Case6Q5K7
local instance : Fact (Nat.Prime 5) := ⟨by decide⟩
local notation "R" => (ZMod 5)[X]
local notation "E" => AdjoinRoot P
local notation "mk" => AdjoinRoot.mk P
lemma P_monic : P.Monic := by unfold P; monicity!
def bpoly : Fin 6→R := ![(1),(2 + X),(4 + 4*X + X^2),(3 + 2*X + X^2 + X^3),(1 + 2*X + 4*X^2 + 3*X^3 + X^4),(2 + X^5)]
def Cpoly : Fin 7→R := ![(2 + X + 4*X^2 + X^3 + 4*X^4 + 4*X^5),(1),(2 + X),(4 + 4*X + X^2),(3 + 2*X + X^2 + X^3),(1 + 2*X + 4*X^2 + 3*X^3 + X^4),(2 + X^5)]
def bmat : Fin 6→Fin 6→ZMod 5 := ![![1,0,0,0,0,0],![2,1,0,0,0,0],![4,4,1,0,0,0],![3,2,1,1,0,0],![1,2,4,3,1,0],![2,0,0,0,0,1]]
def Lmat : Fin 6→Fin 6→ZMod 5 := ![![1,3,4,2,1,3],![0,1,1,2,3,0],![0,0,1,4,4,0],![0,0,0,1,2,0],![0,0,0,0,1,0],![0,0,0,0,0,1]]
lemma bdegree : ∀ i,(bpoly i).natDegree<P.natDegree := by intro i; rw [P_degree]; fin_cases i <;> simp [bpoly] <;> compute_degree!
lemma bcoeff : ∀ i (j:Fin 6),(bpoly i).coeff j=bmat i j := by intro i j; fin_cases i <;> fin_cases j <;> norm_num [bpoly,bmat,coeff_add,coeff_X_pow,coeff_X,coeff_one]
lemma bleft : ∀ i j,(∑ l,Lmat i l*(bpoly j).coeff l)=if i=j then 1 else 0 := by
  simp_rw [bcoeff]
  decide
lemma bindep : LinearIndependent (ZMod 5) (fun i=>mk (bpoly i)) := linearIndependent_mk_of_left_inverse P P_monic 6 6 bpoly Lmat bdegree bleft
lemma zsum : mk (2 + X + 4*X^2 + X^3 + 4*X^4 + 4*X^5)=-(∑ i:Fin 6,mk (bpoly i)) := by
  rw [eq_neg_iff_add_eq_zero]
  have h : ((2 + X + 4*X^2 + X^3 + 4*X^4 + 4*X^5):R)+(∑ i:Fin 6,bpoly i)=(5:R)*(3 + 2*X + 2*X^2 + X^3 + X^4 + X^5) := by simp [bpoly,Fin.sum_univ_succ]; ring
  have hh := congrArg mk h
  have hp : (5:R)=0 := CharP.cast_eq_zero R 5
  rw [hp,zero_mul,map_zero] at hh
  simpa only [map_sum,map_add] using hh
lemma zne : mk (2 + X + 4*X^2 + X^3 + 4*X^4 + 4*X^5)≠0 := by
  apply AdjoinRoot.mk_ne_zero_of_natDegree_lt P_monic
  · have h : ((2 + X + 4*X^2 + X^3 + 4*X^4 + 4*X^5):R).natDegree=5 := by compute_degree!
    intro he; simp [he] at h
  · rw [P_degree]; compute_degree!
lemma sq0_1 : (mk (2 + X + 4*X^2 + X^3 + 4*X^4 + 4*X^5))^2=mk (4*X + 2*X^2 + 3*X^4) := by
  apply mk_pow_of_identity P _ _ (3 + 2*X + 2*X^3 + X^4) (- 1 - 3*X + 2*X^4 + 3*X^5 + 7*X^6 + 6*X^7 + 4*X^8 + 6*X^9 + 3*X^10); unfold P; ring
lemma pow0_1 : (mk (2 + X + 4*X^2 + X^3 + 4*X^4 + 4*X^5))^2=mk (4*X + 2*X^2 + 3*X^4) := by change (mk (2 + X + 4*X^2 + X^3 + 4*X^4 + 4*X^5))^(1*2)=mk (4*X + 2*X^2 + 3*X^4); rw [pow_mul,pow_one,sq0_1]
lemma sq0_2 : (mk (4*X + 2*X^2 + 3*X^4))^2=mk (2 + 2*X + X^2 + 4*X^3 + 3*X^4 + 4*X^5) := by
  apply mk_pow_of_identity P _ _ (1 + 4*X^2) (- 1 - X - 3*X^4 + 4*X^5 - X^6 + X^8); unfold P; ring
lemma pow0_2 : (mk (2 + X + 4*X^2 + X^3 + 4*X^4 + 4*X^5))^4=mk (2 + 2*X + X^2 + 4*X^3 + 3*X^4 + 4*X^5) := by change (mk (2 + X + 4*X^2 + X^3 + 4*X^4 + 4*X^5))^(2*2)=mk (2 + 2*X + X^2 + 4*X^3 + 3*X^4 + 4*X^5); rw [pow_mul,pow0_1,sq0_2]
lemma sq0_3 : (mk (2 + 2*X + X^2 + 4*X^3 + 3*X^4 + 4*X^5))^2=mk (3 + 4*X + 3*X^2 + 4*X^3 + 2*X^5) := by
  apply mk_pow_of_identity P _ _ (2 + X + 2*X^2 + 4*X^3 + X^4) (- 1 - X - 2*X^2 - X^3 + 3*X^5 + 5*X^6 + 3*X^7 + 7*X^8 + 4*X^9 + 3*X^10); unfold P; ring
lemma pow0_3 : (mk (2 + X + 4*X^2 + X^3 + 4*X^4 + 4*X^5))^8=mk (3 + 4*X + 3*X^2 + 4*X^3 + 2*X^5) := by change (mk (2 + X + 4*X^2 + X^3 + 4*X^4 + 4*X^5))^(4*2)=mk (3 + 4*X + 3*X^2 + 4*X^3 + 2*X^5); rw [pow_mul,pow0_2,sq0_3]
lemma sq0_4 : (mk (3 + 4*X + 3*X^2 + 4*X^3 + 2*X^5))^2=mk (4 + 3*X + 3*X^2 + 2*X^3 + 4*X^4 + X^5) := by
  apply mk_pow_of_identity P _ _ (2*X + 4*X^4) (1 + 3*X + 5*X^2 + 8*X^3 + 5*X^4 + 3*X^5 + 4*X^6 + 2*X^7); unfold P; ring
lemma mul0_4 : mk (4 + 3*X + 3*X^2 + 2*X^3 + 4*X^4 + X^5)*mk (2 + X + 4*X^2 + X^3 + 4*X^4 + 4*X^5)=mk (3 + X + 4*X^2 + 2*X^3 + 2*X^4 + X^5) := by
  apply mk_mul_of_identity P _ _ _ (3*X + 4*X^2 + 4*X^4) (1 + 3*X^4 + 4*X^5 + 3*X^6 + 5*X^7 + X^8 + 4*X^9); unfold P; ring
lemma pow0_4_even : (mk (2 + X + 4*X^2 + X^3 + 4*X^4 + 4*X^5))^16=mk (4 + 3*X + 3*X^2 + 2*X^3 + 4*X^4 + X^5) := by change (mk (2 + X + 4*X^2 + X^3 + 4*X^4 + 4*X^5))^(8*2)=mk (4 + 3*X + 3*X^2 + 2*X^3 + 4*X^4 + X^5); rw [pow_mul,pow0_3,sq0_4]
lemma pow0_4 : (mk (2 + X + 4*X^2 + X^3 + 4*X^4 + 4*X^5))^17=mk (3 + X + 4*X^2 + 2*X^3 + 2*X^4 + X^5) := by change (mk (2 + X + 4*X^2 + X^3 + 4*X^4 + 4*X^5))^(16+1)=mk (3 + X + 4*X^2 + 2*X^3 + 2*X^4 + X^5); rw [pow_succ,pow0_4_even,mul0_4]
lemma sq0_5 : (mk (3 + X + 4*X^2 + 2*X^3 + 2*X^4 + X^5))^2=mk (2*X + 4*X^2 + X^3 + 3*X^4 + X^5) := by
  apply mk_pow_of_identity P _ _ (3 + 4*X^2 + 4*X^3 + X^4) (- X - X^3 - 2*X^4 + 2*X^5); unfold P; ring
lemma pow0_5 : (mk (2 + X + 4*X^2 + X^3 + 4*X^4 + 4*X^5))^34=mk (2*X + 4*X^2 + X^3 + 3*X^4 + X^5) := by change (mk (2 + X + 4*X^2 + X^3 + 4*X^4 + 4*X^5))^(17*2)=mk (2*X + 4*X^2 + X^3 + 3*X^4 + X^5); rw [pow_mul,pow0_4,sq0_5]
lemma sq0_6 : (mk (2*X + 4*X^2 + X^3 + 3*X^4 + X^5))^2=mk (1 + X + 4*X^2 + 2*X^3 + X^4 + 4*X^5) := by
  apply mk_pow_of_identity P _ _ (3 + 2*X^2 + X^3 + X^4) (- 2 - 2*X - 3*X^2 + X^3 - X^4 + 2*X^5 + 3*X^6 + 2*X^7 + X^8 + X^9); unfold P; ring
lemma mul0_6 : mk (1 + X + 4*X^2 + 2*X^3 + X^4 + 4*X^5)*mk (2 + X + 4*X^2 + X^3 + 4*X^4 + 4*X^5)=mk (3*X + 2*X^2 + 4*X^3 + 2*X^5) := by
  apply mk_mul_of_identity P _ _ _ (4 + X + 2*X^2 + X^4) (- 2 - 3*X - 2*X^2 + 4*X^5 + 3*X^6 + 8*X^7 + 2*X^8 + 4*X^9 + 3*X^10); unfold P; ring
lemma pow0_6_even : (mk (2 + X + 4*X^2 + X^3 + 4*X^4 + 4*X^5))^68=mk (1 + X + 4*X^2 + 2*X^3 + X^4 + 4*X^5) := by change (mk (2 + X + 4*X^2 + X^3 + 4*X^4 + 4*X^5))^(34*2)=mk (1 + X + 4*X^2 + 2*X^3 + X^4 + 4*X^5); rw [pow_mul,pow0_5,sq0_6]
lemma pow0_6 : (mk (2 + X + 4*X^2 + X^3 + 4*X^4 + 4*X^5))^69=mk (3*X + 2*X^2 + 4*X^3 + 2*X^5) := by change (mk (2 + X + 4*X^2 + X^3 + 4*X^4 + 4*X^5))^(68+1)=mk (3*X + 2*X^2 + 4*X^3 + 2*X^5); rw [pow_succ,pow0_6_even,mul0_6]
lemma sq0_7 : (mk (3*X + 2*X^2 + 4*X^3 + 2*X^5))^2=mk (2 + 3*X + 2*X^2 + 3*X^3 + 2*X^4 + 2*X^5) := by
  apply mk_pow_of_identity P _ _ (1 + 3*X + 4*X^4) (- 1 - 3*X - X^2 + 2*X^4 - 2*X^5 + 3*X^6 + X^7); unfold P; ring
lemma mul0_7 : mk (2 + 3*X + 2*X^2 + 3*X^3 + 2*X^4 + 2*X^5)*mk (2 + X + 4*X^2 + X^3 + 4*X^4 + 4*X^5)=mk (2 + 3*X + X^3 + 3*X^4 + 4*X^5) := by
  apply mk_mul_of_identity P _ _ _ (4 + X + X^3 + 3*X^4) (- 2 - 2*X + 3*X^3 - X^4 + 4*X^5 + 4*X^6 + 5*X^7 + 2*X^8 + 3*X^9 + X^10); unfold P; ring
lemma pow0_7_even : (mk (2 + X + 4*X^2 + X^3 + 4*X^4 + 4*X^5))^138=mk (2 + 3*X + 2*X^2 + 3*X^3 + 2*X^4 + 2*X^5) := by change (mk (2 + X + 4*X^2 + X^3 + 4*X^4 + 4*X^5))^(69*2)=mk (2 + 3*X + 2*X^2 + 3*X^3 + 2*X^4 + 2*X^5); rw [pow_mul,pow0_6,sq0_7]
lemma pow0_7 : (mk (2 + X + 4*X^2 + X^3 + 4*X^4 + 4*X^5))^139=mk (2 + 3*X + X^3 + 3*X^4 + 4*X^5) := by change (mk (2 + X + 4*X^2 + X^3 + 4*X^4 + 4*X^5))^(138+1)=mk (2 + 3*X + X^3 + 3*X^4 + 4*X^5); rw [pow_succ,pow0_7_even,mul0_7]
lemma sq0_8 : (mk (2 + 3*X + X^3 + 3*X^4 + 4*X^5))^2=mk (4 + 2*X + 3*X^3 + 4*X^4 + 4*X^5) := by
  apply mk_pow_of_identity P _ _ (3*X^2 + 4*X^3 + X^4) (2*X - 4*X^3 - 2*X^4 + 3*X^5 + 2*X^6 - 2*X^7 + 2*X^8 + 4*X^9 + 3*X^10); unfold P; ring
lemma mul0_8 : mk (4 + 2*X + 3*X^3 + 4*X^4 + 4*X^5)*mk (2 + X + 4*X^2 + X^3 + 4*X^4 + 4*X^5)=mk (3*X + 4*X^2 + X^3 + 2*X^4 + 3*X^5) := by
  apply mk_mul_of_identity P _ _ _ (1 + 4*X + 3*X^2 + 2*X^3 + X^4) (1 - 2*X - 2*X^2 - 2*X^3 + X^4 + 4*X^5 + 3*X^6 + 4*X^7 + 5*X^8 + 6*X^9 + 3*X^10); unfold P; ring
lemma pow0_8_even : (mk (2 + X + 4*X^2 + X^3 + 4*X^4 + 4*X^5))^278=mk (4 + 2*X + 3*X^3 + 4*X^4 + 4*X^5) := by change (mk (2 + X + 4*X^2 + X^3 + 4*X^4 + 4*X^5))^(139*2)=mk (4 + 2*X + 3*X^3 + 4*X^4 + 4*X^5); rw [pow_mul,pow0_7,sq0_8]
lemma pow0_8 : (mk (2 + X + 4*X^2 + X^3 + 4*X^4 + 4*X^5))^279=mk (3*X + 4*X^2 + X^3 + 2*X^4 + 3*X^5) := by change (mk (2 + X + 4*X^2 + X^3 + 4*X^4 + 4*X^5))^(278+1)=mk (3*X + 4*X^2 + X^3 + 2*X^4 + 3*X^5); rw [pow_succ,pow0_8_even,mul0_8]
lemma sq0_9 : (mk (3*X + 4*X^2 + X^3 + 2*X^4 + 3*X^5))^2=mk (4 + 4*X + X^2 + X^3 + 4*X^4 + 2*X^5) := by
  apply mk_pow_of_identity P _ _ (2 + 4*X^2 + 2*X^3 + 4*X^4) (- 2 - 2*X - 2*X^2 + X^3 - 4*X^4 + X^6 + 4*X^7 - 2*X^8 + 2*X^9 + X^10); unfold P; ring
lemma pow0_9 : (mk (2 + X + 4*X^2 + X^3 + 4*X^4 + 4*X^5))^558=mk (4 + 4*X + X^2 + X^3 + 4*X^4 + 2*X^5) := by change (mk (2 + X + 4*X^2 + X^3 + 4*X^4 + 4*X^5))^(279*2)=mk (4 + 4*X + X^2 + X^3 + 4*X^4 + 2*X^5); rw [pow_mul,pow0_8,sq0_9]
lemma sq0_10 : (mk (4 + 4*X + X^2 + X^3 + 4*X^4 + 2*X^5))^2=mk (2*X + 2*X^2 + 2*X^3 + X^4 + 3*X^5) := by
  apply mk_pow_of_identity P _ _ (2 + 3*X + 4*X^2 + X^3 + 4*X^4) (2 + 3*X - X^2 - 2*X^3 + X^4 + 4*X^5 - X^6 + X^7 + 3*X^9); unfold P; ring
lemma pow0_10 : (mk (2 + X + 4*X^2 + X^3 + 4*X^4 + 4*X^5))^1116=mk (2*X + 2*X^2 + 2*X^3 + X^4 + 3*X^5) := by change (mk (2 + X + 4*X^2 + X^3 + 4*X^4 + 4*X^5))^(558*2)=mk (2*X + 2*X^2 + 2*X^3 + X^4 + 3*X^5); rw [pow_mul,pow0_9,sq0_10]
lemma sq0_11 : (mk (2*X + 2*X^2 + 2*X^3 + X^4 + 3*X^5))^2=mk (4*X + 2*X^2 + 3*X^3 + X^4 + 4*X^5) := by
  apply mk_pow_of_identity P _ _ (2*X + 2*X^2 + X^3 + 4*X^4) (- 2*X - 2*X^2 - 2*X^3 - 2*X^4 - 3*X^5 + 2*X^7 - X^8 + X^9 + X^10); unfold P; ring
lemma pow0_11 : (mk (2 + X + 4*X^2 + X^3 + 4*X^4 + 4*X^5))^2232=mk (4*X + 2*X^2 + 3*X^3 + X^4 + 4*X^5) := by change (mk (2 + X + 4*X^2 + X^3 + 4*X^4 + 4*X^5))^(1116*2)=mk (4*X + 2*X^2 + 3*X^3 + X^4 + 4*X^5); rw [pow_mul,pow0_10,sq0_11]
lemma sq1_1 : (mk (1))^2=mk (1) := by
  apply mk_pow_of_identity P _ _ 0 0; unfold P; ring
lemma pow1_1 : (mk (1))^2=mk (1) := by change (mk (1))^(1*2)=mk (1); rw [pow_mul,pow_one,sq1_1]
lemma sq1_2 : (mk (1))^2=mk (1) := by
  apply mk_pow_of_identity P _ _ 0 0; unfold P; ring
lemma pow1_2 : (mk (1))^4=mk (1) := by change (mk (1))^(2*2)=mk (1); rw [pow_mul,pow1_1,sq1_2]
lemma sq1_3 : (mk (1))^2=mk (1) := by
  apply mk_pow_of_identity P _ _ 0 0; unfold P; ring
lemma pow1_3 : (mk (1))^8=mk (1) := by change (mk (1))^(4*2)=mk (1); rw [pow_mul,pow1_2,sq1_3]
lemma sq1_4 : (mk (1))^2=mk (1) := by
  apply mk_pow_of_identity P _ _ 0 0; unfold P; ring
lemma mul1_4 : mk (1)*mk (1)=mk (1) := by
  apply mk_mul_of_identity P _ _ _ 0 0; unfold P; ring
lemma pow1_4_even : (mk (1))^16=mk (1) := by change (mk (1))^(8*2)=mk (1); rw [pow_mul,pow1_3,sq1_4]
lemma pow1_4 : (mk (1))^17=mk (1) := by change (mk (1))^(16+1)=mk (1); rw [pow_succ,pow1_4_even,mul1_4]
lemma sq1_5 : (mk (1))^2=mk (1) := by
  apply mk_pow_of_identity P _ _ 0 0; unfold P; ring
lemma pow1_5 : (mk (1))^34=mk (1) := by change (mk (1))^(17*2)=mk (1); rw [pow_mul,pow1_4,sq1_5]
lemma sq1_6 : (mk (1))^2=mk (1) := by
  apply mk_pow_of_identity P _ _ 0 0; unfold P; ring
lemma mul1_6 : mk (1)*mk (1)=mk (1) := by
  apply mk_mul_of_identity P _ _ _ 0 0; unfold P; ring
lemma pow1_6_even : (mk (1))^68=mk (1) := by change (mk (1))^(34*2)=mk (1); rw [pow_mul,pow1_5,sq1_6]
lemma pow1_6 : (mk (1))^69=mk (1) := by change (mk (1))^(68+1)=mk (1); rw [pow_succ,pow1_6_even,mul1_6]
lemma sq1_7 : (mk (1))^2=mk (1) := by
  apply mk_pow_of_identity P _ _ 0 0; unfold P; ring
lemma mul1_7 : mk (1)*mk (1)=mk (1) := by
  apply mk_mul_of_identity P _ _ _ 0 0; unfold P; ring
lemma pow1_7_even : (mk (1))^138=mk (1) := by change (mk (1))^(69*2)=mk (1); rw [pow_mul,pow1_6,sq1_7]
lemma pow1_7 : (mk (1))^139=mk (1) := by change (mk (1))^(138+1)=mk (1); rw [pow_succ,pow1_7_even,mul1_7]
lemma sq1_8 : (mk (1))^2=mk (1) := by
  apply mk_pow_of_identity P _ _ 0 0; unfold P; ring
lemma mul1_8 : mk (1)*mk (1)=mk (1) := by
  apply mk_mul_of_identity P _ _ _ 0 0; unfold P; ring
lemma pow1_8_even : (mk (1))^278=mk (1) := by change (mk (1))^(139*2)=mk (1); rw [pow_mul,pow1_7,sq1_8]
lemma pow1_8 : (mk (1))^279=mk (1) := by change (mk (1))^(278+1)=mk (1); rw [pow_succ,pow1_8_even,mul1_8]
lemma sq1_9 : (mk (1))^2=mk (1) := by
  apply mk_pow_of_identity P _ _ 0 0; unfold P; ring
lemma pow1_9 : (mk (1))^558=mk (1) := by change (mk (1))^(279*2)=mk (1); rw [pow_mul,pow1_8,sq1_9]
lemma sq1_10 : (mk (1))^2=mk (1) := by
  apply mk_pow_of_identity P _ _ 0 0; unfold P; ring
lemma pow1_10 : (mk (1))^1116=mk (1) := by change (mk (1))^(558*2)=mk (1); rw [pow_mul,pow1_9,sq1_10]
lemma sq1_11 : (mk (1))^2=mk (1) := by
  apply mk_pow_of_identity P _ _ 0 0; unfold P; ring
lemma pow1_11 : (mk (1))^2232=mk (1) := by change (mk (1))^(1116*2)=mk (1); rw [pow_mul,pow1_10,sq1_11]
lemma sq2_1 : (mk (2 + X))^2=mk (4 + 4*X + X^2) := by
  apply mk_pow_of_identity P _ _ 0 0; unfold P; ring
lemma pow2_1 : (mk (2 + X))^2=mk (4 + 4*X + X^2) := by change (mk (2 + X))^(1*2)=mk (4 + 4*X + X^2); rw [pow_mul,pow_one,sq2_1]
lemma sq2_2 : (mk (4 + 4*X + X^2))^2=mk (1 + 2*X + 4*X^2 + 3*X^3 + X^4) := by
  apply mk_pow_of_identity P _ _ 0 (3 + 6*X + 4*X^2 + X^3); unfold P; ring
lemma pow2_2 : (mk (2 + X))^4=mk (1 + 2*X + 4*X^2 + 3*X^3 + X^4) := by change (mk (2 + X))^(2*2)=mk (1 + 2*X + 4*X^2 + 3*X^3 + X^4); rw [pow_mul,pow2_1,sq2_2]
lemma sq2_3 : (mk (1 + 2*X + 4*X^2 + 3*X^3 + X^4))^2=mk (2 + 2*X + 2*X^2 + X^3 + 4*X^5) := by
  apply mk_pow_of_identity P _ _ (3 + X + X^2) (- 2 - 2*X - X^2 + 3*X^3 + 3*X^4 + 4*X^5 + 2*X^6 + X^7); unfold P; ring
lemma pow2_3 : (mk (2 + X))^8=mk (2 + 2*X + 2*X^2 + X^3 + 4*X^5) := by change (mk (2 + X))^(4*2)=mk (2 + 2*X + 2*X^2 + X^3 + 4*X^5); rw [pow_mul,pow2_2,sq2_3]
lemma sq2_4 : (mk (2 + 2*X + 2*X^2 + X^3 + 4*X^5))^2=mk (X + 3*X^2 + 2*X^3 + X^4 + 3*X^5) := by
  apply mk_pow_of_identity P _ _ (3 + X + 4*X^2 + X^4) (- 1 - X - 3*X^2 - X^3 - 4*X^4 + 2*X^5 - X^6 + 3*X^7 + 3*X^10); unfold P; ring
lemma mul2_4 : mk (X + 3*X^2 + 2*X^3 + X^4 + 3*X^5)*mk (2 + X)=mk (1 + 3*X + 3*X^2 + 2*X^3 + 2*X^4 + 2*X^5) := by
  apply mk_mul_of_identity P _ _ _ (3) (- 2 - 2*X - X^2 + X^3 - 2*X^4 + X^5); unfold P; ring
lemma pow2_4_even : (mk (2 + X))^16=mk (X + 3*X^2 + 2*X^3 + X^4 + 3*X^5) := by change (mk (2 + X))^(8*2)=mk (X + 3*X^2 + 2*X^3 + X^4 + 3*X^5); rw [pow_mul,pow2_3,sq2_4]
lemma pow2_4 : (mk (2 + X))^17=mk (1 + 3*X + 3*X^2 + 2*X^3 + 2*X^4 + 2*X^5) := by change (mk (2 + X))^(16+1)=mk (1 + 3*X + 3*X^2 + 2*X^3 + 2*X^4 + 2*X^5); rw [pow_succ,pow2_4_even,mul2_4]
lemma sq2_5 : (mk (1 + 3*X + 3*X^2 + 2*X^3 + 2*X^4 + 2*X^5))^2=mk (X + 2*X^2 + X^3 + 3*X^4) := by
  apply mk_pow_of_identity P _ _ (2 + 3*X + X^2 + 3*X^3 + 4*X^4) (- 1 - 2*X - X^2 - 2*X^4 - X^5 + 2*X^6 + X^7 - X^8 + X^9); unfold P; ring
lemma pow2_5 : (mk (2 + X))^34=mk (X + 2*X^2 + X^3 + 3*X^4) := by change (mk (2 + X))^(17*2)=mk (X + 2*X^2 + X^3 + 3*X^4); rw [pow_mul,pow2_4,sq2_5]
lemma sq2_6 : (mk (X + 2*X^2 + X^3 + 3*X^4))^2=mk (4 + X + 4*X^3 + X^4 + X^5) := by
  apply mk_pow_of_identity P _ _ (2 + X + 4*X^2) (- 2 - 2*X - 4*X^2 - 3*X^3 - 3*X^4 + X^5 - X^6 + X^7 + X^8); unfold P; ring
lemma mul2_6 : mk (4 + X + 4*X^3 + X^4 + X^5)*mk (2 + X)=mk (3*X + 3*X^2 + 3*X^3 + 2*X^4 + 3*X^5) := by
  apply mk_mul_of_identity P _ _ _ (1) (1 - X^2 + X^3); unfold P; ring
lemma pow2_6_even : (mk (2 + X))^68=mk (4 + X + 4*X^3 + X^4 + X^5) := by change (mk (2 + X))^(34*2)=mk (4 + X + 4*X^3 + X^4 + X^5); rw [pow_mul,pow2_5,sq2_6]
lemma pow2_6 : (mk (2 + X))^69=mk (3*X + 3*X^2 + 3*X^3 + 2*X^4 + 3*X^5) := by change (mk (2 + X))^(68+1)=mk (3*X + 3*X^2 + 3*X^3 + 2*X^4 + 3*X^5); rw [pow_succ,pow2_6_even,mul2_6]
lemma sq2_7 : (mk (3*X + 3*X^2 + 3*X^3 + 2*X^4 + 3*X^5))^2=mk (1 + X^2 + 3*X^3 + 4*X^4 + 4*X^5) := by
  apply mk_pow_of_identity P _ _ (3 + 2*X + X^2 + 2*X^3 + 4*X^4) (- 2 - 3*X - 2*X^2 - 2*X^4 + 4*X^6 + 4*X^7 + X^8 + 2*X^9 + X^10); unfold P; ring
lemma mul2_7 : mk (1 + X^2 + 3*X^3 + 4*X^4 + 4*X^5)*mk (2 + X)=mk (4*X + 2*X^3 + 2*X^5) := by
  apply mk_mul_of_identity P _ _ _ (4) (- 2 - 3*X - 2*X^2 + X^3 - X^4 + 2*X^5); unfold P; ring
lemma pow2_7_even : (mk (2 + X))^138=mk (1 + X^2 + 3*X^3 + 4*X^4 + 4*X^5) := by change (mk (2 + X))^(69*2)=mk (1 + X^2 + 3*X^3 + 4*X^4 + 4*X^5); rw [pow_mul,pow2_6,sq2_7]
lemma pow2_7 : (mk (2 + X))^139=mk (4*X + 2*X^3 + 2*X^5) := by change (mk (2 + X))^(138+1)=mk (4*X + 2*X^3 + 2*X^5); rw [pow_succ,pow2_7_even,mul2_7]
lemma sq2_8 : (mk (4*X + 2*X^3 + 2*X^5))^2=mk (4*X^3 + 3*X^4 + 3*X^5) := by
  apply mk_pow_of_identity P _ _ (2*X^2 + 4*X^4) (2*X^2 - 2*X^3 - X^4 - 3*X^5 - 2*X^8); unfold P; ring
lemma mul2_8 : mk (4*X^3 + 3*X^4 + 3*X^5)*mk (2 + X)=mk (1 + X + X^2 + 3*X^3 + 3*X^4 + 4*X^5) := by
  apply mk_mul_of_identity P _ _ _ (3) (- 2 - 2*X - 2*X^2 + X^3 - X^4 + X^5); unfold P; ring
lemma pow2_8_even : (mk (2 + X))^278=mk (4*X^3 + 3*X^4 + 3*X^5) := by change (mk (2 + X))^(139*2)=mk (4*X^3 + 3*X^4 + 3*X^5); rw [pow_mul,pow2_7,sq2_8]
lemma pow2_8 : (mk (2 + X))^279=mk (1 + X + X^2 + 3*X^3 + 3*X^4 + 4*X^5) := by change (mk (2 + X))^(278+1)=mk (1 + X + X^2 + 3*X^3 + 3*X^4 + 4*X^5); rw [pow_succ,pow2_8_even,mul2_8]
lemma sq2_9 : (mk (1 + X + X^2 + 3*X^3 + 3*X^4 + 4*X^5))^2=mk (4 + 4*X^2 + 4*X^3) := by
  apply mk_pow_of_identity P _ _ (4 + 4*X^2 + 4*X^3 + X^4) (- 3 - 2*X - 5*X^2 - 4*X^3 - 6*X^4 + X^5 + 2*X^7 + 5*X^8 + 4*X^9 + 3*X^10); unfold P; ring
lemma pow2_9 : (mk (2 + X))^558=mk (4 + 4*X^2 + 4*X^3) := by change (mk (2 + X))^(279*2)=mk (4 + 4*X^2 + 4*X^3); rw [pow_mul,pow2_8,sq2_9]
lemma sq2_10 : (mk (4 + 4*X^2 + 4*X^3))^2=mk (3 + 2*X + 4*X^2 + 2*X^3 + 2*X^4 + 2*X^5) := by
  apply mk_pow_of_identity P _ _ (1) (2 - X + 5*X^2 + 6*X^3 + 2*X^4 + 6*X^5 + 3*X^6); unfold P; ring
lemma pow2_10 : (mk (2 + X))^1116=mk (3 + 2*X + 4*X^2 + 2*X^3 + 2*X^4 + 2*X^5) := by change (mk (2 + X))^(558*2)=mk (3 + 2*X + 4*X^2 + 2*X^3 + 2*X^4 + 2*X^5); rw [pow_mul,pow2_9,sq2_10]
lemma sq2_11 : (mk (3 + 2*X + 4*X^2 + 2*X^3 + 2*X^4 + 2*X^5))^2=mk (3 + 3*X^2 + 4*X^4 + 2*X^5) := by
  apply mk_pow_of_identity P _ _ (2 + 2*X + X^2 + 3*X^3 + 4*X^4) (2*X^2 + 2*X^3 + X^5 + 2*X^6 + 2*X^7 - X^8 + X^9); unfold P; ring
lemma pow2_11 : (mk (2 + X))^2232=mk (3 + 3*X^2 + 4*X^4 + 2*X^5) := by change (mk (2 + X))^(1116*2)=mk (3 + 3*X^2 + 4*X^4 + 2*X^5); rw [pow_mul,pow2_10,sq2_11]
lemma sq3_1 : (mk (4 + 4*X + X^2))^2=mk (1 + 2*X + 4*X^2 + 3*X^3 + X^4) := by
  apply mk_pow_of_identity P _ _ 0 (3 + 6*X + 4*X^2 + X^3); unfold P; ring
lemma pow3_1 : (mk (4 + 4*X + X^2))^2=mk (1 + 2*X + 4*X^2 + 3*X^3 + X^4) := by change (mk (4 + 4*X + X^2))^(1*2)=mk (1 + 2*X + 4*X^2 + 3*X^3 + X^4); rw [pow_mul,pow_one,sq3_1]
lemma sq3_2 : (mk (1 + 2*X + 4*X^2 + 3*X^3 + X^4))^2=mk (2 + 2*X + 2*X^2 + X^3 + 4*X^5) := by
  apply mk_pow_of_identity P _ _ (3 + X + X^2) (- 2 - 2*X - X^2 + 3*X^3 + 3*X^4 + 4*X^5 + 2*X^6 + X^7); unfold P; ring
lemma pow3_2 : (mk (4 + 4*X + X^2))^4=mk (2 + 2*X + 2*X^2 + X^3 + 4*X^5) := by change (mk (4 + 4*X + X^2))^(2*2)=mk (2 + 2*X + 2*X^2 + X^3 + 4*X^5); rw [pow_mul,pow3_1,sq3_2]
lemma sq3_3 : (mk (2 + 2*X + 2*X^2 + X^3 + 4*X^5))^2=mk (X + 3*X^2 + 2*X^3 + X^4 + 3*X^5) := by
  apply mk_pow_of_identity P _ _ (3 + X + 4*X^2 + X^4) (- 1 - X - 3*X^2 - X^3 - 4*X^4 + 2*X^5 - X^6 + 3*X^7 + 3*X^10); unfold P; ring
lemma pow3_3 : (mk (4 + 4*X + X^2))^8=mk (X + 3*X^2 + 2*X^3 + X^4 + 3*X^5) := by change (mk (4 + 4*X + X^2))^(4*2)=mk (X + 3*X^2 + 2*X^3 + X^4 + 3*X^5); rw [pow_mul,pow3_2,sq3_3]
lemma sq3_4 : (mk (X + 3*X^2 + 2*X^3 + X^4 + 3*X^5))^2=mk (2 + 3*X + 3*X^2 + 3*X^3 + 3*X^4 + 2*X^5) := by
  apply mk_pow_of_identity P _ _ (1 + 3*X + 2*X^2 + X^3 + 4*X^4) (- 1 - 3*X - 4*X^2 - 3*X^3 - 3*X^4 - 3*X^5 - X^6 + 3*X^7 - X^8 + X^9 + X^10); unfold P; ring
lemma mul3_4 : mk (2 + 3*X + 3*X^2 + 3*X^3 + 3*X^4 + 2*X^5)*mk (4 + 4*X + X^2)=mk (X + 2*X^2 + X^3 + 3*X^4) := by
  apply mk_mul_of_identity P _ _ _ (1 + 2*X) (1 + 2*X + 3*X^2 + 4*X^3 + 4*X^4 + 3*X^5 + 2*X^6); unfold P; ring
lemma pow3_4_even : (mk (4 + 4*X + X^2))^16=mk (2 + 3*X + 3*X^2 + 3*X^3 + 3*X^4 + 2*X^5) := by change (mk (4 + 4*X + X^2))^(8*2)=mk (2 + 3*X + 3*X^2 + 3*X^3 + 3*X^4 + 2*X^5); rw [pow_mul,pow3_3,sq3_4]
lemma pow3_4 : (mk (4 + 4*X + X^2))^17=mk (X + 2*X^2 + X^3 + 3*X^4) := by change (mk (4 + 4*X + X^2))^(16+1)=mk (X + 2*X^2 + X^3 + 3*X^4); rw [pow_succ,pow3_4_even,mul3_4]
lemma sq3_5 : (mk (X + 2*X^2 + X^3 + 3*X^4))^2=mk (4 + X + 4*X^3 + X^4 + X^5) := by
  apply mk_pow_of_identity P _ _ (2 + X + 4*X^2) (- 2 - 2*X - 4*X^2 - 3*X^3 - 3*X^4 + X^5 - X^6 + X^7 + X^8); unfold P; ring
lemma pow3_5 : (mk (4 + 4*X + X^2))^34=mk (4 + X + 4*X^3 + X^4 + X^5) := by change (mk (4 + 4*X + X^2))^(17*2)=mk (4 + X + 4*X^3 + X^4 + X^5); rw [pow_mul,pow3_4,sq3_5]
lemma sq3_6 : (mk (4 + X + 4*X^3 + X^4 + X^5))^2=mk (1 + 3*X + X^2 + X^3 + 2*X^4 + X^5) := by
  apply mk_pow_of_identity P _ _ (2*X^3 + X^4) (3 + X + 5*X^3 + X^4 + 3*X^6 + X^8); unfold P; ring
lemma mul3_6 : mk (1 + 3*X + X^2 + X^3 + 2*X^4 + X^5)*mk (4 + 4*X + X^2)=mk (1 + X^2 + 3*X^3 + 4*X^4 + 4*X^5) := by
  apply mk_mul_of_identity P _ _ _ (1 + X) (2*X + 2*X^2 + X^3 + X^4 + X^5 + X^6); unfold P; ring
lemma pow3_6_even : (mk (4 + 4*X + X^2))^68=mk (1 + 3*X + X^2 + X^3 + 2*X^4 + X^5) := by change (mk (4 + 4*X + X^2))^(34*2)=mk (1 + 3*X + X^2 + X^3 + 2*X^4 + X^5); rw [pow_mul,pow3_5,sq3_6]
lemma pow3_6 : (mk (4 + 4*X + X^2))^69=mk (1 + X^2 + 3*X^3 + 4*X^4 + 4*X^5) := by change (mk (4 + 4*X + X^2))^(68+1)=mk (1 + X^2 + 3*X^3 + 4*X^4 + 4*X^5); rw [pow_succ,pow3_6_even,mul3_6]
lemma sq3_7 : (mk (1 + X^2 + 3*X^3 + 4*X^4 + 4*X^5))^2=mk (1 + 3*X + 2*X^2 + 2*X^4 + 4*X^5) := by
  apply mk_pow_of_identity P _ _ (4*X + X^2 + 2*X^3 + X^4) (- 3*X - 3*X^2 - 3*X^3 - X^4 - 3*X^5 + 2*X^6 + 4*X^7 + 7*X^8 + 6*X^9 + 3*X^10); unfold P; ring
lemma mul3_7 : mk (1 + 3*X + 2*X^2 + 2*X^4 + 4*X^5)*mk (4 + 4*X + X^2)=mk (4*X^3 + 3*X^4 + 3*X^5) := by
  apply mk_mul_of_identity P _ _ _ (3 + 4*X) (- 1 - X - X^3 - X^4 + X^5 + 3*X^6); unfold P; ring
lemma pow3_7_even : (mk (4 + 4*X + X^2))^138=mk (1 + 3*X + 2*X^2 + 2*X^4 + 4*X^5) := by change (mk (4 + 4*X + X^2))^(69*2)=mk (1 + 3*X + 2*X^2 + 2*X^4 + 4*X^5); rw [pow_mul,pow3_6,sq3_7]
lemma pow3_7 : (mk (4 + 4*X + X^2))^139=mk (4*X^3 + 3*X^4 + 3*X^5) := by change (mk (4 + 4*X + X^2))^(138+1)=mk (4*X^3 + 3*X^4 + 3*X^5); rw [pow_succ,pow3_7_even,mul3_7]
lemma sq3_8 : (mk (4*X^3 + 3*X^4 + 3*X^5))^2=mk (2 + X + 4*X^3 + 4*X^4 + X^5) := by
  apply mk_pow_of_identity P _ _ (1 + 2*X + 2*X^2 + 3*X^3 + 4*X^4) (- 1 - 2*X - 3*X^2 - 5*X^3 - 7*X^4 - 6*X^5 - X^6 + 2*X^7 + 3*X^8 + 3*X^9 + X^10); unfold P; ring
lemma mul3_8 : mk (2 + X + 4*X^3 + 4*X^4 + X^5)*mk (4 + 4*X + X^2)=mk (4 + 4*X^2 + 4*X^3) := by
  apply mk_mul_of_identity P _ _ _ (3 + X) (- 1 - 2*X^2 + 2*X^3 + 4*X^4 + 4*X^5 + X^6); unfold P; ring
lemma pow3_8_even : (mk (4 + 4*X + X^2))^278=mk (2 + X + 4*X^3 + 4*X^4 + X^5) := by change (mk (4 + 4*X + X^2))^(139*2)=mk (2 + X + 4*X^3 + 4*X^4 + X^5); rw [pow_mul,pow3_7,sq3_8]
lemma pow3_8 : (mk (4 + 4*X + X^2))^279=mk (4 + 4*X^2 + 4*X^3) := by change (mk (4 + 4*X + X^2))^(278+1)=mk (4 + 4*X^2 + 4*X^3); rw [pow_succ,pow3_8_even,mul3_8]
lemma sq3_9 : (mk (4 + 4*X^2 + 4*X^3))^2=mk (3 + 2*X + 4*X^2 + 2*X^3 + 2*X^4 + 2*X^5) := by
  apply mk_pow_of_identity P _ _ (1) (2 - X + 5*X^2 + 6*X^3 + 2*X^4 + 6*X^5 + 3*X^6); unfold P; ring
lemma pow3_9 : (mk (4 + 4*X + X^2))^558=mk (3 + 2*X + 4*X^2 + 2*X^3 + 2*X^4 + 2*X^5) := by change (mk (4 + 4*X + X^2))^(279*2)=mk (3 + 2*X + 4*X^2 + 2*X^3 + 2*X^4 + 2*X^5); rw [pow_mul,pow3_8,sq3_9]
lemma sq3_10 : (mk (3 + 2*X + 4*X^2 + 2*X^3 + 2*X^4 + 2*X^5))^2=mk (3 + 3*X^2 + 4*X^4 + 2*X^5) := by
  apply mk_pow_of_identity P _ _ (2 + 2*X + X^2 + 3*X^3 + 4*X^4) (2*X^2 + 2*X^3 + X^5 + 2*X^6 + 2*X^7 - X^8 + X^9); unfold P; ring
lemma pow3_10 : (mk (4 + 4*X + X^2))^1116=mk (3 + 3*X^2 + 4*X^4 + 2*X^5) := by change (mk (4 + 4*X + X^2))^(558*2)=mk (3 + 3*X^2 + 4*X^4 + 2*X^5); rw [pow_mul,pow3_9,sq3_10]
lemma sq3_11 : (mk (3 + 3*X^2 + 4*X^4 + 2*X^5))^2=mk (3 + 3*X^2 + 3*X^3) := by
  apply mk_pow_of_identity P _ _ (2 + 3*X + X^3 + 4*X^4) (- 3*X - 3*X^3 + 2*X^4 - 3*X^5 + 2*X^6 + X^7 + 3*X^9); unfold P; ring
lemma pow3_11 : (mk (4 + 4*X + X^2))^2232=mk (3 + 3*X^2 + 3*X^3) := by change (mk (4 + 4*X + X^2))^(1116*2)=mk (3 + 3*X^2 + 3*X^3); rw [pow_mul,pow3_10,sq3_11]
lemma sq4_1 : (mk (3 + 2*X + X^2 + X^3))^2=mk (1 + 4*X + 2*X^2 + X^4 + 2*X^5) := by
  apply mk_pow_of_identity P _ _ (1) (1 + X + X^2 + 2*X^3); unfold P; ring
lemma pow4_1 : (mk (3 + 2*X + X^2 + X^3))^2=mk (1 + 4*X + 2*X^2 + X^4 + 2*X^5) := by change (mk (3 + 2*X + X^2 + X^3))^(1*2)=mk (1 + 4*X + 2*X^2 + X^4 + 2*X^5); rw [pow_mul,pow_one,sq4_1]
lemma sq4_2 : (mk (1 + 4*X + 2*X^2 + X^4 + 2*X^5))^2=mk (2 + 3*X + 3*X^3) := by
  apply mk_pow_of_identity P _ _ (3 + 2*X + 4*X^3 + 4*X^4) (- 2 - 2*X + X^2 - X^3 - 6*X^4 - 4*X^5 + X^6 - 2*X^7 - 3*X^8); unfold P; ring
lemma pow4_2 : (mk (3 + 2*X + X^2 + X^3))^4=mk (2 + 3*X + 3*X^3) := by change (mk (3 + 2*X + X^2 + X^3))^(2*2)=mk (2 + 3*X + 3*X^3); rw [pow_mul,pow4_1,sq4_2]
lemma sq4_3 : (mk (2 + 3*X + 3*X^3))^2=mk (2 + 2*X^2 + 2*X^3 + 2*X^4) := by
  apply mk_pow_of_identity P _ _ (4) (- 2 - X^2 + 2*X^3 + X^6); unfold P; ring
lemma pow4_3 : (mk (3 + 2*X + X^2 + X^3))^8=mk (2 + 2*X^2 + 2*X^3 + 2*X^4) := by change (mk (3 + 2*X + X^2 + X^3))^(4*2)=mk (2 + 2*X^2 + 2*X^3 + 2*X^4); rw [pow_mul,pow4_2,sq4_3]
lemma sq4_4 : (mk (2 + 2*X^2 + 2*X^3 + 2*X^4))^2=mk (1 + 3*X + 4*X^2 + 2*X^3 + X^4 + X^5) := by
  apply mk_pow_of_identity P _ _ (1 + 3*X + 4*X^2) (- 3*X - 4*X^2 - 3*X^3 - X^4 - X^5 - X^6 + X^7); unfold P; ring
lemma mul4_4 : mk (1 + 3*X + 4*X^2 + 2*X^3 + X^4 + X^5)*mk (3 + 2*X + X^2 + X^3)=mk (2*X + 2*X^2 + 4*X^3 + 2*X^4 + 3*X^5) := by
  apply mk_mul_of_identity P _ _ _ (1 + 2*X + X^2) (X^2 + X^3 + X^4); unfold P; ring
lemma pow4_4_even : (mk (3 + 2*X + X^2 + X^3))^16=mk (1 + 3*X + 4*X^2 + 2*X^3 + X^4 + X^5) := by change (mk (3 + 2*X + X^2 + X^3))^(8*2)=mk (1 + 3*X + 4*X^2 + 2*X^3 + X^4 + X^5); rw [pow_mul,pow4_3,sq4_4]
lemma pow4_4 : (mk (3 + 2*X + X^2 + X^3))^17=mk (2*X + 2*X^2 + 4*X^3 + 2*X^4 + 3*X^5) := by change (mk (3 + 2*X + X^2 + X^3))^(16+1)=mk (2*X + 2*X^2 + 4*X^3 + 2*X^4 + 3*X^5); rw [pow_succ,pow4_4_even,mul4_4]
lemma sq4_5 : (mk (2*X + 2*X^2 + 4*X^3 + 2*X^4 + 3*X^5))^2=mk (2 + 2*X + X^3 + 2*X^4 + X^5) := by
  apply mk_pow_of_identity P _ _ (1 + 2*X^2 + 2*X^3 + 4*X^4) (- 1 - X - X^2 - X^3 - 2*X^4 + X^5 + 3*X^6 + 4*X^7 + 2*X^8 + 2*X^9 + X^10); unfold P; ring
lemma pow4_5 : (mk (3 + 2*X + X^2 + X^3))^34=mk (2 + 2*X + X^3 + 2*X^4 + X^5) := by change (mk (3 + 2*X + X^2 + X^3))^(17*2)=mk (2 + 2*X + X^3 + 2*X^4 + X^5); rw [pow_mul,pow4_4,sq4_5]
lemma sq4_6 : (mk (2 + 2*X + X^3 + 2*X^4 + X^5))^2=mk (2 + 2*X + 2*X^2 + 2*X^3) := by
  apply mk_pow_of_identity P _ _ (4 + 3*X + 2*X^2 + 4*X^3 + X^4) (- 2 - 3*X - 5*X^2 - 5*X^3 - 5*X^4 - 3*X^5 - 2*X^6 - 3*X^7); unfold P; ring
lemma mul4_6 : mk (2 + 2*X + 2*X^2 + 2*X^3)*mk (3 + 2*X + X^2 + X^3)=mk (4*X + X^2 + 4*X^3 + 4*X^5) := by
  apply mk_mul_of_identity P _ _ _ (2) (X^2 + 2*X^3); unfold P; ring
lemma pow4_6_even : (mk (3 + 2*X + X^2 + X^3))^68=mk (2 + 2*X + 2*X^2 + 2*X^3) := by change (mk (3 + 2*X + X^2 + X^3))^(34*2)=mk (2 + 2*X + 2*X^2 + 2*X^3); rw [pow_mul,pow4_5,sq4_6]
lemma pow4_6 : (mk (3 + 2*X + X^2 + X^3))^69=mk (4*X + X^2 + 4*X^3 + 4*X^5) := by change (mk (3 + 2*X + X^2 + X^3))^(68+1)=mk (4*X + X^2 + 4*X^3 + 4*X^5); rw [pow_succ,pow4_6_even,mul4_6]
lemma sq4_7 : (mk (4*X + X^2 + 4*X^3 + 4*X^5))^2=mk (1 + 2*X + 4*X^2 + 4*X^4 + 3*X^5) := by
  apply mk_pow_of_identity P _ _ (3 + 3*X + 3*X^2 + X^4) (- 2 - 4*X - 3*X^2 - 2*X^3 + X^4 - 2*X^5 + 6*X^6 + X^7 + 5*X^8 + 3*X^10); unfold P; ring
lemma mul4_7 : mk (1 + 2*X + 4*X^2 + 4*X^4 + 3*X^5)*mk (3 + 2*X + X^2 + X^3)=mk (4 + 3*X + 3*X^2 + X^3 + 2*X^4 + 3*X^5) := by
  apply mk_mul_of_identity P _ _ _ (3 + 2*X + 3*X^2) (- 2 - 2*X - 2*X^2 - X^3 - X^4 + 2*X^5 - X^6 + X^7); unfold P; ring
lemma pow4_7_even : (mk (3 + 2*X + X^2 + X^3))^138=mk (1 + 2*X + 4*X^2 + 4*X^4 + 3*X^5) := by change (mk (3 + 2*X + X^2 + X^3))^(69*2)=mk (1 + 2*X + 4*X^2 + 4*X^4 + 3*X^5); rw [pow_mul,pow4_6,sq4_7]
lemma pow4_7 : (mk (3 + 2*X + X^2 + X^3))^139=mk (4 + 3*X + 3*X^2 + X^3 + 2*X^4 + 3*X^5) := by change (mk (3 + 2*X + X^2 + X^3))^(138+1)=mk (4 + 3*X + 3*X^2 + X^3 + 2*X^4 + 3*X^5); rw [pow_succ,pow4_7_even,mul4_7]
lemma sq4_8 : (mk (4 + 3*X + 3*X^2 + X^3 + 2*X^4 + 3*X^5))^2=mk (2 + 3*X + X^3 + 4*X^4 + 3*X^5) := by
  apply mk_pow_of_identity P _ _ (3 + 4*X + 4*X^2 + 2*X^3 + 4*X^4) (1 - X^3 - 3*X^4 + X^5 + 2*X^7 - 2*X^8 + 2*X^9 + X^10); unfold P; ring
lemma mul4_8 : mk (2 + 3*X + X^3 + 4*X^4 + 3*X^5)*mk (3 + 2*X + X^2 + X^3)=mk (4 + X^2 + 3*X^3 + 2*X^4) := by
  apply mk_mul_of_identity P _ _ _ (4 + 2*X + 3*X^2) (- 2 - X - 4*X^2 - 2*X^3 - 2*X^4 + 2*X^5 - X^6 + X^7); unfold P; ring
lemma pow4_8_even : (mk (3 + 2*X + X^2 + X^3))^278=mk (2 + 3*X + X^3 + 4*X^4 + 3*X^5) := by change (mk (3 + 2*X + X^2 + X^3))^(139*2)=mk (2 + 3*X + X^3 + 4*X^4 + 3*X^5); rw [pow_mul,pow4_7,sq4_8]
lemma pow4_8 : (mk (3 + 2*X + X^2 + X^3))^279=mk (4 + X^2 + 3*X^3 + 2*X^4) := by change (mk (3 + 2*X + X^2 + X^3))^(278+1)=mk (4 + X^2 + 3*X^3 + 2*X^4); rw [pow_succ,pow4_8_even,mul4_8]
lemma sq4_9 : (mk (4 + X^2 + 3*X^3 + 2*X^4))^2=mk (3*X + 4*X^2 + X^3 + 2*X^4 + 3*X^5) := by
  apply mk_pow_of_identity P _ _ (2 + 2*X + 4*X^2) (2 - 3*X - 4*X^2 + X^3 - X^4 - X^5 - X^6 + 2*X^7); unfold P; ring
lemma pow4_9 : (mk (3 + 2*X + X^2 + X^3))^558=mk (3*X + 4*X^2 + X^3 + 2*X^4 + 3*X^5) := by change (mk (3 + 2*X + X^2 + X^3))^(279*2)=mk (3*X + 4*X^2 + X^3 + 2*X^4 + 3*X^5); rw [pow_mul,pow4_8,sq4_9]
lemma sq4_10 : (mk (3*X + 4*X^2 + X^3 + 2*X^4 + 3*X^5))^2=mk (4 + 4*X + X^2 + X^3 + 4*X^4 + 2*X^5) := by
  apply mk_pow_of_identity P _ _ (2 + 4*X^2 + 2*X^3 + 4*X^4) (- 2 - 2*X - 2*X^2 + X^3 - 4*X^4 + X^6 + 4*X^7 - 2*X^8 + 2*X^9 + X^10); unfold P; ring
lemma pow4_10 : (mk (3 + 2*X + X^2 + X^3))^1116=mk (4 + 4*X + X^2 + X^3 + 4*X^4 + 2*X^5) := by change (mk (3 + 2*X + X^2 + X^3))^(558*2)=mk (4 + 4*X + X^2 + X^3 + 4*X^4 + 2*X^5); rw [pow_mul,pow4_9,sq4_10]
lemma sq4_11 : (mk (4 + 4*X + X^2 + X^3 + 4*X^4 + 2*X^5))^2=mk (2*X + 2*X^2 + 2*X^3 + X^4 + 3*X^5) := by
  apply mk_pow_of_identity P _ _ (2 + 3*X + 4*X^2 + X^3 + 4*X^4) (2 + 3*X - X^2 - 2*X^3 + X^4 + 4*X^5 - X^6 + X^7 + 3*X^9); unfold P; ring
lemma pow4_11 : (mk (3 + 2*X + X^2 + X^3))^2232=mk (2*X + 2*X^2 + 2*X^3 + X^4 + 3*X^5) := by change (mk (3 + 2*X + X^2 + X^3))^(1116*2)=mk (2*X + 2*X^2 + 2*X^3 + X^4 + 3*X^5); rw [pow_mul,pow4_10,sq4_11]
lemma sq5_1 : (mk (1 + 2*X + 4*X^2 + 3*X^3 + X^4))^2=mk (2 + 2*X + 2*X^2 + X^3 + 4*X^5) := by
  apply mk_pow_of_identity P _ _ (3 + X + X^2) (- 2 - 2*X - X^2 + 3*X^3 + 3*X^4 + 4*X^5 + 2*X^6 + X^7); unfold P; ring
lemma pow5_1 : (mk (1 + 2*X + 4*X^2 + 3*X^3 + X^4))^2=mk (2 + 2*X + 2*X^2 + X^3 + 4*X^5) := by change (mk (1 + 2*X + 4*X^2 + 3*X^3 + X^4))^(1*2)=mk (2 + 2*X + 2*X^2 + X^3 + 4*X^5); rw [pow_mul,pow_one,sq5_1]
lemma sq5_2 : (mk (2 + 2*X + 2*X^2 + X^3 + 4*X^5))^2=mk (X + 3*X^2 + 2*X^3 + X^4 + 3*X^5) := by
  apply mk_pow_of_identity P _ _ (3 + X + 4*X^2 + X^4) (- 1 - X - 3*X^2 - X^3 - 4*X^4 + 2*X^5 - X^6 + 3*X^7 + 3*X^10); unfold P; ring
lemma pow5_2 : (mk (1 + 2*X + 4*X^2 + 3*X^3 + X^4))^4=mk (X + 3*X^2 + 2*X^3 + X^4 + 3*X^5) := by change (mk (1 + 2*X + 4*X^2 + 3*X^3 + X^4))^(2*2)=mk (X + 3*X^2 + 2*X^3 + X^4 + 3*X^5); rw [pow_mul,pow5_1,sq5_2]
lemma sq5_3 : (mk (X + 3*X^2 + 2*X^3 + X^4 + 3*X^5))^2=mk (2 + 3*X + 3*X^2 + 3*X^3 + 3*X^4 + 2*X^5) := by
  apply mk_pow_of_identity P _ _ (1 + 3*X + 2*X^2 + X^3 + 4*X^4) (- 1 - 3*X - 4*X^2 - 3*X^3 - 3*X^4 - 3*X^5 - X^6 + 3*X^7 - X^8 + X^9 + X^10); unfold P; ring
lemma pow5_3 : (mk (1 + 2*X + 4*X^2 + 3*X^3 + X^4))^8=mk (2 + 3*X + 3*X^2 + 3*X^3 + 3*X^4 + 2*X^5) := by change (mk (1 + 2*X + 4*X^2 + 3*X^3 + X^4))^(4*2)=mk (2 + 3*X + 3*X^2 + 3*X^3 + 3*X^4 + 2*X^5); rw [pow_mul,pow5_2,sq5_3]
lemma sq5_4 : (mk (2 + 3*X + 3*X^2 + 3*X^3 + 3*X^4 + 2*X^5))^2=mk (3 + 4*X^2 + 3*X^3 + 3*X^4 + 3*X^5) := by
  apply mk_pow_of_identity P _ _ (2 + 2*X + 2*X^3 + 4*X^4) (- 1 + X^2 + 3*X^3 + 2*X^4 + 3*X^5 + 5*X^6 + 4*X^7 + X^8 + 2*X^9); unfold P; ring
lemma mul5_4 : mk (3 + 4*X^2 + 3*X^3 + 3*X^4 + 3*X^5)*mk (1 + 2*X + 4*X^2 + 3*X^3 + X^4)=mk (4 + X + 4*X^3 + X^4 + X^5) := by
  apply mk_mul_of_identity P _ _ _ (3 + 2*X + 2*X^2 + 3*X^3) (- 2 - 2*X - X^2 - X^3 + 3*X^5 + 4*X^6 + 2*X^7 + 2*X^8); unfold P; ring
lemma pow5_4_even : (mk (1 + 2*X + 4*X^2 + 3*X^3 + X^4))^16=mk (3 + 4*X^2 + 3*X^3 + 3*X^4 + 3*X^5) := by change (mk (1 + 2*X + 4*X^2 + 3*X^3 + X^4))^(8*2)=mk (3 + 4*X^2 + 3*X^3 + 3*X^4 + 3*X^5); rw [pow_mul,pow5_3,sq5_4]
lemma pow5_4 : (mk (1 + 2*X + 4*X^2 + 3*X^3 + X^4))^17=mk (4 + X + 4*X^3 + X^4 + X^5) := by change (mk (1 + 2*X + 4*X^2 + 3*X^3 + X^4))^(16+1)=mk (4 + X + 4*X^3 + X^4 + X^5); rw [pow_succ,pow5_4_even,mul5_4]
lemma sq5_5 : (mk (4 + X + 4*X^3 + X^4 + X^5))^2=mk (1 + 3*X + X^2 + X^3 + 2*X^4 + X^5) := by
  apply mk_pow_of_identity P _ _ (2*X^3 + X^4) (3 + X + 5*X^3 + X^4 + 3*X^6 + X^8); unfold P; ring
lemma pow5_5 : (mk (1 + 2*X + 4*X^2 + 3*X^3 + X^4))^34=mk (1 + 3*X + X^2 + X^3 + 2*X^4 + X^5) := by change (mk (1 + 2*X + 4*X^2 + 3*X^3 + X^4))^(17*2)=mk (1 + 3*X + X^2 + X^3 + 2*X^4 + X^5); rw [pow_mul,pow5_4,sq5_5]
lemma sq5_6 : (mk (1 + 3*X + X^2 + X^3 + 2*X^4 + X^5))^2=mk (1 + X + X^5) := by
  apply mk_pow_of_identity P _ _ (2*X^2 + 4*X^3 + X^4) (X + X^2 - 2*X^3 - 2*X^4 - 2*X^7); unfold P; ring
lemma mul5_6 : mk (1 + X + X^5)*mk (1 + 2*X + 4*X^2 + 3*X^3 + X^4)=mk (1 + 3*X + 2*X^2 + 2*X^4 + 4*X^5) := by
  apply mk_mul_of_identity P _ _ _ (3*X^2 + X^3) (- X^2 - X^3 - 2*X^4 - X^5 - 2*X^6); unfold P; ring
lemma pow5_6_even : (mk (1 + 2*X + 4*X^2 + 3*X^3 + X^4))^68=mk (1 + X + X^5) := by change (mk (1 + 2*X + 4*X^2 + 3*X^3 + X^4))^(34*2)=mk (1 + X + X^5); rw [pow_mul,pow5_5,sq5_6]
lemma pow5_6 : (mk (1 + 2*X + 4*X^2 + 3*X^3 + X^4))^69=mk (1 + 3*X + 2*X^2 + 2*X^4 + 4*X^5) := by change (mk (1 + 2*X + 4*X^2 + 3*X^3 + X^4))^(68+1)=mk (1 + 3*X + 2*X^2 + 2*X^4 + 4*X^5); rw [pow_succ,pow5_6_even,mul5_6]
lemma sq5_7 : (mk (1 + 3*X + 2*X^2 + 2*X^4 + 4*X^5))^2=mk (4 + 3*X + 3*X^3 + X^4 + X^5) := by
  apply mk_pow_of_identity P _ _ (4 + 2*X + X^3 + X^4) (- 3 - 3*X - X^2 - 3*X^4 + X^5 + 5*X^6 + 2*X^7 + 3*X^9 + 3*X^10); unfold P; ring
lemma mul5_7 : mk (4 + 3*X + 3*X^3 + X^4 + X^5)*mk (1 + 2*X + 4*X^2 + 3*X^3 + X^4)=mk (2 + X + 4*X^3 + 4*X^4 + X^5) := by
  apply mk_mul_of_identity P _ _ _ (4 + X + 4*X^2 + X^3) (- 2 - X - X^2 + X^3 - 3*X^4 + 2*X^5 - X^6 + X^7); unfold P; ring
lemma pow5_7_even : (mk (1 + 2*X + 4*X^2 + 3*X^3 + X^4))^138=mk (4 + 3*X + 3*X^3 + X^4 + X^5) := by change (mk (1 + 2*X + 4*X^2 + 3*X^3 + X^4))^(69*2)=mk (4 + 3*X + 3*X^3 + X^4 + X^5); rw [pow_mul,pow5_6,sq5_7]
lemma pow5_7 : (mk (1 + 2*X + 4*X^2 + 3*X^3 + X^4))^139=mk (2 + X + 4*X^3 + 4*X^4 + X^5) := by change (mk (1 + 2*X + 4*X^2 + 3*X^3 + X^4))^(138+1)=mk (2 + X + 4*X^3 + 4*X^4 + X^5); rw [pow_succ,pow5_7_even,mul5_7]
lemma sq5_8 : (mk (2 + X + 4*X^3 + 4*X^4 + X^5))^2=mk (4 + 4*X + X^2 + 2*X^3 + 2*X^4) := by
  apply mk_pow_of_identity P _ _ (3*X^3 + X^4) (X^3 + 2*X^4 + 3*X^6 + 4*X^7 + 4*X^8 + X^9); unfold P; ring
lemma mul5_8 : mk (4 + 4*X + X^2 + 2*X^3 + 2*X^4)*mk (1 + 2*X + 4*X^2 + 3*X^3 + X^4)=mk (3 + 2*X + 4*X^2 + 2*X^3 + 2*X^4 + 2*X^5) := by
  apply mk_mul_of_identity P _ _ _ (2 + 3*X + 2*X^2) (- 1 - X + 3*X^3 + 2*X^4 + X^5 + X^6 + X^7); unfold P; ring
lemma pow5_8_even : (mk (1 + 2*X + 4*X^2 + 3*X^3 + X^4))^278=mk (4 + 4*X + X^2 + 2*X^3 + 2*X^4) := by change (mk (1 + 2*X + 4*X^2 + 3*X^3 + X^4))^(139*2)=mk (4 + 4*X + X^2 + 2*X^3 + 2*X^4); rw [pow_mul,pow5_7,sq5_8]
lemma pow5_8 : (mk (1 + 2*X + 4*X^2 + 3*X^3 + X^4))^279=mk (3 + 2*X + 4*X^2 + 2*X^3 + 2*X^4 + 2*X^5) := by change (mk (1 + 2*X + 4*X^2 + 3*X^3 + X^4))^(278+1)=mk (3 + 2*X + 4*X^2 + 2*X^3 + 2*X^4 + 2*X^5); rw [pow_succ,pow5_8_even,mul5_8]
lemma sq5_9 : (mk (3 + 2*X + 4*X^2 + 2*X^3 + 2*X^4 + 2*X^5))^2=mk (3 + 3*X^2 + 4*X^4 + 2*X^5) := by
  apply mk_pow_of_identity P _ _ (2 + 2*X + X^2 + 3*X^3 + 4*X^4) (2*X^2 + 2*X^3 + X^5 + 2*X^6 + 2*X^7 - X^8 + X^9); unfold P; ring
lemma pow5_9 : (mk (1 + 2*X + 4*X^2 + 3*X^3 + X^4))^558=mk (3 + 3*X^2 + 4*X^4 + 2*X^5) := by change (mk (1 + 2*X + 4*X^2 + 3*X^3 + X^4))^(279*2)=mk (3 + 3*X^2 + 4*X^4 + 2*X^5); rw [pow_mul,pow5_8,sq5_9]
lemma sq5_10 : (mk (3 + 3*X^2 + 4*X^4 + 2*X^5))^2=mk (3 + 3*X^2 + 3*X^3) := by
  apply mk_pow_of_identity P _ _ (2 + 3*X + X^3 + 4*X^4) (- 3*X - 3*X^3 + 2*X^4 - 3*X^5 + 2*X^6 + X^7 + 3*X^9); unfold P; ring
lemma pow5_10 : (mk (1 + 2*X + 4*X^2 + 3*X^3 + X^4))^1116=mk (3 + 3*X^2 + 3*X^3) := by change (mk (1 + 2*X + 4*X^2 + 3*X^3 + X^4))^(558*2)=mk (3 + 3*X^2 + 3*X^3); rw [pow_mul,pow5_9,sq5_10]
lemma sq5_11 : (mk (3 + 3*X^2 + 3*X^3))^2=mk (2 + 3*X + X^2 + 3*X^3 + 3*X^4 + 3*X^5) := by
  apply mk_pow_of_identity P _ _ (4) (- 1 - 3*X + X^2 + 3*X^3 - 2*X^4 + 3*X^5 + X^6); unfold P; ring
lemma pow5_11 : (mk (1 + 2*X + 4*X^2 + 3*X^3 + X^4))^2232=mk (2 + 3*X + X^2 + 3*X^3 + 3*X^4 + 3*X^5) := by change (mk (1 + 2*X + 4*X^2 + 3*X^3 + X^4))^(1116*2)=mk (2 + 3*X + X^2 + 3*X^3 + 3*X^4 + 3*X^5); rw [pow_mul,pow5_10,sq5_11]
lemma sq6_1 : (mk (2 + X^5))^2=mk (X + 3*X^2 + 2*X^3 + 2*X^4 + X^5) := by
  apply mk_pow_of_identity P _ _ (3 + X^2 + X^4) (- 1 - 2*X - 3*X^2 - X^3 - 4*X^4 - 2*X^6 - X^8); unfold P; ring
lemma pow6_1 : (mk (2 + X^5))^2=mk (X + 3*X^2 + 2*X^3 + 2*X^4 + X^5) := by change (mk (2 + X^5))^(1*2)=mk (X + 3*X^2 + 2*X^3 + 2*X^4 + X^5); rw [pow_mul,pow_one,sq6_1]
lemma sq6_2 : (mk (X + 3*X^2 + 2*X^3 + 2*X^4 + X^5))^2=mk (3 + 4*X + 3*X^2 + 3*X^3 + 4*X^5) := by
  apply mk_pow_of_identity P _ _ (4 + 3*X + 4*X^2 + 4*X^3 + X^4) (- 3 - 5*X - 7*X^2 - 6*X^3 - 6*X^4 - 3*X^5 - X^6 - X^7); unfold P; ring
lemma pow6_2 : (mk (2 + X^5))^4=mk (3 + 4*X + 3*X^2 + 3*X^3 + 4*X^5) := by change (mk (2 + X^5))^(2*2)=mk (3 + 4*X + 3*X^2 + 3*X^3 + 4*X^5); rw [pow_mul,pow6_1,sq6_2]
lemma sq6_3 : (mk (3 + 4*X + 3*X^2 + 3*X^3 + 4*X^5))^2=mk (3*X + 3*X^2 + 3*X^4 + 3*X^5) := by
  apply mk_pow_of_identity P _ _ (3 + 4*X + X^4) (2*X^2 + 6*X^3 + 3*X^4 + 4*X^5 + 7*X^6 + 4*X^7 + 4*X^8 + 3*X^10); unfold P; ring
lemma pow6_3 : (mk (2 + X^5))^8=mk (3*X + 3*X^2 + 3*X^4 + 3*X^5) := by change (mk (2 + X^5))^(4*2)=mk (3*X + 3*X^2 + 3*X^4 + 3*X^5); rw [pow_mul,pow6_2,sq6_3]
lemma sq6_4 : (mk (3*X + 3*X^2 + 3*X^4 + 3*X^5))^2=mk (4 + X + X^2 + 2*X^3 + X^4 + 3*X^5) := by
  apply mk_pow_of_identity P _ _ (2 + X + 3*X^2 + 3*X^3 + 4*X^4) (- 2 - 2*X - 2*X^2 - X^3 - 6*X^4 - 2*X^5 + 2*X^6 + X^7 - 2*X^8 + 3*X^9 + X^10); unfold P; ring
lemma mul6_4 : mk (4 + X + X^2 + 2*X^3 + X^4 + 3*X^5)*mk (2 + X^5)=mk (2 + 2*X^4) := by
  apply mk_mul_of_identity P _ _ _ (2 + 2*X + X^3 + 3*X^4) (- 2*X - 2*X^2 - X^3 - 4*X^4 - 2*X^5 - 2*X^6 - X^7 - 2*X^8); unfold P; ring
lemma pow6_4_even : (mk (2 + X^5))^16=mk (4 + X + X^2 + 2*X^3 + X^4 + 3*X^5) := by change (mk (2 + X^5))^(8*2)=mk (4 + X + X^2 + 2*X^3 + X^4 + 3*X^5); rw [pow_mul,pow6_3,sq6_4]
lemma pow6_4 : (mk (2 + X^5))^17=mk (2 + 2*X^4) := by change (mk (2 + X^5))^(16+1)=mk (2 + 2*X^4); rw [pow_succ,pow6_4_even,mul6_4]
lemma sq6_5 : (mk (2 + 2*X^4))^2=mk (2 + 3*X + X^2 + 3*X^3) := by
  apply mk_pow_of_identity P _ _ (4 + 4*X^2) (- 2 - 3*X - 5*X^2 - 3*X^3 - 4*X^4 - 4*X^6); unfold P; ring
lemma pow6_5 : (mk (2 + X^5))^34=mk (2 + 3*X + X^2 + 3*X^3) := by change (mk (2 + X^5))^(17*2)=mk (2 + 3*X + X^2 + 3*X^3); rw [pow_mul,pow6_4,sq6_5]
lemma sq6_6 : (mk (2 + 3*X + X^2 + 3*X^3))^2=mk (2 + X^2 + 3*X^3 + 3*X^4 + X^5) := by
  apply mk_pow_of_identity P _ _ (4) (- 2 + 3*X^3 + X^5 + X^6); unfold P; ring
lemma mul6_6 : mk (2 + X^2 + 3*X^3 + 3*X^4 + X^5)*mk (2 + X^5)=mk (1 + 3*X^3 + 3*X^4 + X^5) := by
  apply mk_mul_of_identity P _ _ _ (1 + 4*X + 4*X^2 + 3*X^3 + X^4) (- 3*X - 5*X^2 - 6*X^3 - 5*X^4 - 5*X^5 - 4*X^6 - 3*X^7 - X^8); unfold P; ring
lemma pow6_6_even : (mk (2 + X^5))^68=mk (2 + X^2 + 3*X^3 + 3*X^4 + X^5) := by change (mk (2 + X^5))^(34*2)=mk (2 + X^2 + 3*X^3 + 3*X^4 + X^5); rw [pow_mul,pow6_5,sq6_6]
lemma pow6_6 : (mk (2 + X^5))^69=mk (1 + 3*X^3 + 3*X^4 + X^5) := by change (mk (2 + X^5))^(68+1)=mk (1 + 3*X^3 + 3*X^4 + X^5); rw [pow_succ,pow6_6_even,mul6_6]
lemma sq6_7 : (mk (1 + 3*X^3 + 3*X^4 + X^5))^2=mk (2*X + 4*X^2 + 3*X^3 + 4*X^4) := by
  apply mk_pow_of_identity P _ _ (2 + 4*X + X^2 + X^3 + X^4) (- 1 - 4*X - 5*X^2 - 3*X^3 - 3*X^4 - 4*X^5 + 2*X^7 + 2*X^8 + X^9); unfold P; ring
lemma mul6_7 : mk (2*X + 4*X^2 + 3*X^3 + 4*X^4)*mk (2 + X^5)=mk (X^3 + 2*X^4 + X^5) := by
  apply mk_mul_of_identity P _ _ _ (3*X + 3*X^2 + 4*X^3) (- X - 2*X^2 - 5*X^3 - 3*X^4 - 5*X^5 - 2*X^6 - 3*X^7); unfold P; ring
lemma pow6_7_even : (mk (2 + X^5))^138=mk (2*X + 4*X^2 + 3*X^3 + 4*X^4) := by change (mk (2 + X^5))^(69*2)=mk (2*X + 4*X^2 + 3*X^3 + 4*X^4); rw [pow_mul,pow6_6,sq6_7]
lemma pow6_7 : (mk (2 + X^5))^139=mk (X^3 + 2*X^4 + X^5) := by change (mk (2 + X^5))^(138+1)=mk (X^3 + 2*X^4 + X^5); rw [pow_succ,pow6_7_even,mul6_7]
lemma sq6_8 : (mk (X^3 + 2*X^4 + X^5))^2=mk (X + 3*X^3 + 4*X^4 + 3*X^5) := by
  apply mk_pow_of_identity P _ _ (3*X + 2*X^2 + 4*X^3 + X^4) (- 2*X - 3*X^2 - 6*X^3 - 5*X^4 - 6*X^5 - 2*X^6 - 3*X^7); unfold P; ring
lemma mul6_8 : mk (X + 3*X^3 + 4*X^4 + 3*X^5)*mk (2 + X^5)=mk (1 + X + X^2 + 4*X^3 + 2*X^4 + 4*X^5) := by
  apply mk_mul_of_identity P _ _ _ (3 + 4*X + X^2 + 4*X^3 + 3*X^4) (- 2 - 4*X - 5*X^2 - 5*X^3 - 6*X^4 - 7*X^5 - 3*X^6 - 4*X^7 - 2*X^8); unfold P; ring
lemma pow6_8_even : (mk (2 + X^5))^278=mk (X + 3*X^3 + 4*X^4 + 3*X^5) := by change (mk (2 + X^5))^(139*2)=mk (X + 3*X^3 + 4*X^4 + 3*X^5); rw [pow_mul,pow6_7,sq6_8]
lemma pow6_8 : (mk (2 + X^5))^279=mk (1 + X + X^2 + 4*X^3 + 2*X^4 + 4*X^5) := by change (mk (2 + X^5))^(278+1)=mk (1 + X + X^2 + 4*X^3 + 2*X^4 + 4*X^5); rw [pow_succ,pow6_8_even,mul6_8]
lemma sq6_9 : (mk (1 + X + X^2 + 4*X^3 + 2*X^4 + 4*X^5))^2=mk (X + X^2 + X^3 + 3*X^4 + 4*X^5) := by
  apply mk_pow_of_identity P _ _ (2 + 2*X^2 + X^3 + X^4) (- 1 - X - 2*X^2 - 2*X^4 + 2*X^5 + 3*X^6 + 4*X^7 + 6*X^8 + 3*X^9 + 3*X^10); unfold P; ring
lemma pow6_9 : (mk (2 + X^5))^558=mk (X + X^2 + X^3 + 3*X^4 + 4*X^5) := by change (mk (2 + X^5))^(279*2)=mk (X + X^2 + X^3 + 3*X^4 + 4*X^5); rw [pow_mul,pow6_8,sq6_9]
lemma sq6_10 : (mk (X + X^2 + X^3 + 3*X^4 + 4*X^5))^2=mk (X + 3*X^2 + 2*X^3 + 4*X^4 + X^5) := by
  apply mk_pow_of_identity P _ _ (3*X + 3*X^2 + 4*X^3 + X^4) (- 2*X - 4*X^2 - 6*X^3 - 5*X^4 - 4*X^5 - X^7 + 2*X^8 + 4*X^9 + 3*X^10); unfold P; ring
lemma pow6_10 : (mk (2 + X^5))^1116=mk (X + 3*X^2 + 2*X^3 + 4*X^4 + X^5) := by change (mk (2 + X^5))^(558*2)=mk (X + 3*X^2 + 2*X^3 + 4*X^4 + X^5); rw [pow_mul,pow6_9,sq6_10]
lemma sq6_11 : (mk (X + 3*X^2 + 2*X^3 + 4*X^4 + X^5))^2=mk (1 + X + 4*X^2 + 4*X^3 + X^4 + 3*X^5) := by
  apply mk_pow_of_identity P _ _ (3 + X^2 + 3*X^3 + X^4) (- 2 - 2*X - 3*X^2 - 2*X^3 - 3*X^4 + X^5 + 4*X^6 + 2*X^7 + 3*X^8 + X^9); unfold P; ring
lemma pow6_11 : (mk (2 + X^5))^2232=mk (1 + X + 4*X^2 + 4*X^3 + X^4 + 3*X^5) := by change (mk (2 + X^5))^(1116*2)=mk (1 + X + 4*X^2 + 4*X^3 + X^4 + 3*X^5); rw [pow_mul,pow6_10,sq6_11]
def Rpoly : Fin 7→R := ![(4*X + 2*X^2 + 3*X^3 + X^4 + 4*X^5),(1),(3 + 3*X^2 + 4*X^4 + 2*X^5),(3 + 3*X^2 + 3*X^3),(2*X + 2*X^2 + 2*X^3 + X^4 + 3*X^5),(2 + 3*X + X^2 + 3*X^3 + 3*X^4 + 3*X^5),(1 + X + 4*X^2 + 4*X^3 + X^4 + 3*X^5)]
def Rmat : Fin 7→Fin 6→ZMod 5 := ![![0,4,2,3,1,4],![1,0,0,0,0,0],![3,0,3,0,4,2],![3,0,3,3,0,0],![0,2,2,2,1,3],![2,3,1,3,3,3],![1,1,4,4,1,3]]
lemma rdegree : ∀ i,(Rpoly i).natDegree<P.natDegree := by intro i; rw [P_degree]; fin_cases i <;> simp [Rpoly] <;> compute_degree!
lemma rcoeff : ∀ i (j:Fin 6),(Rpoly i).coeff j=Rmat i j := by intro i j; fin_cases i <;> fin_cases j <;> norm_num [Rpoly,Rmat,coeff_add,coeff_X_pow,coeff_X,coeff_one]
lemma label_inj : Function.Injective (fun i=>mk (Rpoly i)) := mk_labels_injective P P_monic 7 6 Rpoly rdegree Rmat rcoeff (by decide)
lemma power_label : ∀ i:Fin 7,(mk (Cpoly i))^2232=mk (Rpoly i) := by
  intro i
  fin_cases i
  · exact pow0_11
  · exact pow1_11
  · exact pow2_11
  · exact pow3_11
  · exact pow4_11
  · exact pow5_11
  · exact pow6_11
lemma hc_cons : ∀ i:Fin 7, (mk (Cpoly i))=@Fin.cons 6 (fun _=>E) (mk (2 + X + 4*X^2 + X^3 + 4*X^4 + 4*X^5)) (fun i=>mk (bpoly i)) i := by intro i; fin_cases i <;> rfl
lemma hinj : Function.Injective (fun i:Fin 7=>(@Fin.cons 6 (fun _=>E) (mk (2 + X + 4*X^2 + X^3 + 4*X^4 + 4*X^5)) (fun i=>mk (bpoly i)) i)^(2232)) := by
  intro i j h; apply label_inj; change mk (Rpoly i)=mk (Rpoly j); rw [←power_label i,←power_label j,hc_cons,hc_cons]; exact h
theorem case_partition {K F:Type*} [Field K] [Field F] [Algebra K F] [Fintype K] [Fintype F]
    [Module (ZMod 5) K] [Module (ZMod 5) F] [IsScalarTower (ZMod 5) K K] [IsScalarTower (ZMod 5) K F]
    (hK:Fintype.card K=5) (hF:Fintype.card F=15625) : hasProjectiveCircuitPartition K F 7 := by
  exact prime_witness_partition (K:=K) (F:=F) P P_irreducible hK (by norm_num [P_degree,hF]) 4 2232 (by decide)
    (by norm_num [hF]) (by rw [hK]; decide) _ bindep _ zsum zne hinj
#print axioms case_partition
end Case6Q5K7
