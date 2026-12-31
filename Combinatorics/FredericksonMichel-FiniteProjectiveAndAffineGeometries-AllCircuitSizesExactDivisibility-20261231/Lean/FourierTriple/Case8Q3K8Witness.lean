import Case8Q3K8
import LabelCert
open Polynomial CircuitCertificate ProjectiveTiling
open scoped BigOperators
noncomputable section
set_option linter.unreachableTactic false
set_option linter.unusedTactic false
set_option linter.unnecessarySeqFocus false
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace Case8Q3K8
local instance : Fact (Nat.Prime 3) := ⟨by decide⟩
local notation "R" => (ZMod 3)[X]
local notation "E" => AdjoinRoot P
local notation "mk" => AdjoinRoot.mk P
lemma P_monic : P.Monic := by unfold P; monicity!
def bpoly : Fin 7→R := ![(1 + X^4 + 2*X^5 + 2*X^6 + X^7),(2 + 2*X^3 + 2*X^4 + 2*X^5 + 2*X^6 + 2*X^7),(1 + 2*X + 2*X^2 + X^3 + 2*X^4 + X^5),(2 + 2*X + 2*X^2 + 2*X^4 + X^7),(2 + 2*X + X^2 + 2*X^4 + 2*X^6 + 2*X^7),(2*X^2 + X^3 + X^4 + 2*X^5 + X^6),(1 + 2*X^2 + X^3 + X^4 + 2*X^5 + X^6 + 2*X^7)]
def Cpoly : Fin 8→R := ![(X^3 + X^4 + X^6 + X^7),(1 + X^4 + 2*X^5 + 2*X^6 + X^7),(2 + 2*X^3 + 2*X^4 + 2*X^5 + 2*X^6 + 2*X^7),(1 + 2*X + 2*X^2 + X^3 + 2*X^4 + X^5),(2 + 2*X + 2*X^2 + 2*X^4 + X^7),(2 + 2*X + X^2 + 2*X^4 + 2*X^6 + 2*X^7),(2*X^2 + X^3 + X^4 + 2*X^5 + X^6),(1 + 2*X^2 + X^3 + X^4 + 2*X^5 + X^6 + 2*X^7)]
def bmat : Fin 7→Fin 8→ZMod 3 := ![![1,0,0,0,1,2,2,1],![2,0,0,2,2,2,2,2],![1,2,2,1,2,1,0,0],![2,2,2,0,2,0,0,1],![2,2,1,0,2,0,2,2],![0,0,2,1,1,2,1,0],![1,0,2,1,1,2,1,2]]
def Lmat : Fin 7→Fin 8→ZMod 3 := ![![0,1,1,2,1,1,2,0],![0,0,2,0,1,0,1,0],![0,2,1,0,0,1,2,0],![0,0,1,1,1,1,0,0],![0,0,1,2,2,1,1,0],![2,1,2,0,1,2,1,0],![1,0,2,1,0,0,1,0]]
lemma bdegree : ∀ i,(bpoly i).natDegree<P.natDegree := by intro i; rw [P_degree]; fin_cases i <;> simp [bpoly] <;> compute_degree!
lemma bcoeff : ∀ i (j:Fin 8),(bpoly i).coeff j=bmat i j := by intro i j; fin_cases i <;> fin_cases j <;> norm_num [bpoly,bmat,coeff_add,coeff_X_pow,coeff_X,coeff_one]
lemma bleft : ∀ i j,(∑ l,Lmat i l*(bpoly j).coeff l)=if i=j then 1 else 0 := by
  simp_rw [bcoeff]
  decide
lemma bindep : LinearIndependent (ZMod 3) (fun i=>mk (bpoly i)) := linearIndependent_mk_of_left_inverse P P_monic 7 8 bpoly Lmat bdegree bleft
lemma zsum : mk (X^3 + X^4 + X^6 + X^7)=-(∑ i:Fin 7,mk (bpoly i)) := by
  rw [eq_neg_iff_add_eq_zero]
  have h : ((X^3 + X^4 + X^6 + X^7):R)+(∑ i:Fin 7,bpoly i)=(3:R)*(3 + 2*X + 3*X^2 + 2*X^3 + 4*X^4 + 3*X^5 + 3*X^6 + 3*X^7) := by simp [bpoly,Fin.sum_univ_succ]; ring
  have hh := congrArg mk h
  have hp : (3:R)=0 := CharP.cast_eq_zero R 3
  rw [hp,zero_mul,map_zero] at hh
  simpa only [map_sum,map_add] using hh
lemma zne : mk (X^3 + X^4 + X^6 + X^7)≠0 := by
  apply AdjoinRoot.mk_ne_zero_of_natDegree_lt P_monic
  · have h : ((X^3 + X^4 + X^6 + X^7):R).natDegree=7 := by compute_degree!
    intro he; simp [he] at h
  · rw [P_degree]; compute_degree!
lemma sq0_1 : (mk (X^3 + X^4 + X^6 + X^7))^2=mk (1 + X^2 + 2*X^4 + 2*X^5 + X^7) := by
  apply mk_pow_of_identity P _ _ (1 + X + X^3 + 2*X^5 + X^6) (- 1 - X - X^2 - X^3 - X^4 - 3*X^5 - 2*X^6 - X^7 - X^8 - X^11); unfold P; ring
lemma mul0_1 : mk (1 + X^2 + 2*X^4 + 2*X^5 + X^7)*mk (X^3 + X^4 + X^6 + X^7)=mk (2*X + X^2 + X^3 + 2*X^5 + 2*X^7) := by
  apply mk_mul_of_identity P _ _ _ (2*X + 2*X^3 + X^4 + X^5 + X^6) (- 2*X - X^2 - 2*X^3 - X^4 - 2*X^5 - 2*X^6 - X^7 - X^9); unfold P; ring
lemma pow0_1_even : (mk (X^3 + X^4 + X^6 + X^7))^2=mk (1 + X^2 + 2*X^4 + 2*X^5 + X^7) := by change (mk (X^3 + X^4 + X^6 + X^7))^(1*2)=mk (1 + X^2 + 2*X^4 + 2*X^5 + X^7); rw [pow_mul,pow_one,sq0_1]
lemma pow0_1 : (mk (X^3 + X^4 + X^6 + X^7))^3=mk (2*X + X^2 + X^3 + 2*X^5 + 2*X^7) := by change (mk (X^3 + X^4 + X^6 + X^7))^(2+1)=mk (2*X + X^2 + X^3 + 2*X^5 + 2*X^7); rw [pow_succ,pow0_1_even,mul0_1]
lemma sq0_2 : (mk (2*X + X^2 + X^3 + 2*X^5 + 2*X^7))^2=mk (2 + 2*X + 2*X^2 + X^4 + 2*X^5 + 2*X^6) := by
  apply mk_pow_of_identity P _ _ (2 + X + X^2 + X^3 + X^4 + X^6) (- 2 - 2*X - X^2 - 2*X^5 + 2*X^8 + 2*X^10 - X^11 + 2*X^12 + X^14); unfold P; ring
lemma pow0_2 : (mk (X^3 + X^4 + X^6 + X^7))^6=mk (2 + 2*X + 2*X^2 + X^4 + 2*X^5 + 2*X^6) := by change (mk (X^3 + X^4 + X^6 + X^7))^(3*2)=mk (2 + 2*X + 2*X^2 + X^4 + 2*X^5 + 2*X^6); rw [pow_mul,pow0_1,sq0_2]
lemma sq0_3 : (mk (2 + 2*X + 2*X^2 + X^4 + 2*X^5 + 2*X^6))^2=mk (2 + X + X^5 + 2*X^7) := by
  apply mk_pow_of_identity P _ _ (1 + X^2 + 2*X^3 + X^4) (2*X + 3*X^2 + X^3 + X^4 + 2*X^5 + 6*X^6 + 4*X^7 + X^8 + 2*X^10 + 2*X^11 + X^12); unfold P; ring
lemma pow0_3 : (mk (X^3 + X^4 + X^6 + X^7))^12=mk (2 + X + X^5 + 2*X^7) := by change (mk (X^3 + X^4 + X^6 + X^7))^(6*2)=mk (2 + X + X^5 + 2*X^7); rw [pow_mul,pow0_2,sq0_3]
lemma sq0_4 : (mk (2 + X + X^5 + 2*X^7))^2=mk (1 + X^3 + X^4 + 2*X^6) := by
  apply mk_pow_of_identity P _ _ (2*X + X^2 + X^3 + X^6) (1 - X^2 - 2*X^3 - X^4 + X^5 - 2*X^6 + X^7 - X^9 - X^11 + X^12 + X^14); unfold P; ring
lemma mul0_4 : mk (1 + X^3 + X^4 + 2*X^6)*mk (X^3 + X^4 + X^6 + X^7)=mk (2 + X + 2*X^2 + 2*X^3 + 2*X^6 + 2*X^7) := by
  apply mk_mul_of_identity P _ _ _ (2 + X^2 + 2*X^3 + 2*X^4 + 2*X^5) (- 2 - X - 2*X^2 - 2*X^3 - 2*X^4 - 4*X^5 - 2*X^6 - X^7 - 2*X^8 - X^9 - X^10 - X^11); unfold P; ring
lemma pow0_4_even : (mk (X^3 + X^4 + X^6 + X^7))^24=mk (1 + X^3 + X^4 + 2*X^6) := by change (mk (X^3 + X^4 + X^6 + X^7))^(12*2)=mk (1 + X^3 + X^4 + 2*X^6); rw [pow_mul,pow0_3,sq0_4]
lemma pow0_4 : (mk (X^3 + X^4 + X^6 + X^7))^25=mk (2 + X + 2*X^2 + 2*X^3 + 2*X^6 + 2*X^7) := by change (mk (X^3 + X^4 + X^6 + X^7))^(24+1)=mk (2 + X + 2*X^2 + 2*X^3 + 2*X^6 + 2*X^7); rw [pow_succ,pow0_4_even,mul0_4]
lemma sq0_5 : (mk (2 + X + 2*X^2 + 2*X^3 + 2*X^6 + 2*X^7))^2=mk (1 + 2*X^2 + 2*X^3 + 2*X^4 + 2*X^5 + X^6 + 2*X^7) := by
  apply mk_pow_of_identity P _ _ (2*X + X^2 + 2*X^3 + 2*X^5 + X^6) (1 + X^2 + X^3 + X^4 + X^6 + X^7 + 2*X^8 + 4*X^9 + X^10 - 2*X^11 + X^12 + 2*X^13 + X^14); unfold P; ring
lemma mul0_5 : mk (1 + 2*X^2 + 2*X^3 + 2*X^4 + 2*X^5 + X^6 + 2*X^7)*mk (X^3 + X^4 + X^6 + X^7)=mk (2*X^5) := by
  apply mk_mul_of_identity P _ _ _ (2*X^3 + X^4 + 2*X^6) (- X^3 - X^4 - X^5 + X^7 + X^9 + 2*X^10 + X^13); unfold P; ring
lemma pow0_5_even : (mk (X^3 + X^4 + X^6 + X^7))^50=mk (1 + 2*X^2 + 2*X^3 + 2*X^4 + 2*X^5 + X^6 + 2*X^7) := by change (mk (X^3 + X^4 + X^6 + X^7))^(25*2)=mk (1 + 2*X^2 + 2*X^3 + 2*X^4 + 2*X^5 + X^6 + 2*X^7); rw [pow_mul,pow0_4,sq0_5]
lemma pow0_5 : (mk (X^3 + X^4 + X^6 + X^7))^51=mk (2*X^5) := by change (mk (X^3 + X^4 + X^6 + X^7))^(50+1)=mk (2*X^5); rw [pow_succ,pow0_5_even,mul0_5]
lemma sq0_6 : (mk (2*X^5))^2=mk (2 + X + 2*X^2 + 2*X^3 + 2*X^4 + 2*X^5 + X^6 + X^7) := by
  apply mk_pow_of_identity P _ _ (2 + X^2) (- 2 - X - 2*X^2 - X^3 - X^4 - 2*X^5 - X^6 - X^7 - X^8 + X^10); unfold P; ring
lemma pow0_6 : (mk (X^3 + X^4 + X^6 + X^7))^102=mk (2 + X + 2*X^2 + 2*X^3 + 2*X^4 + 2*X^5 + X^6 + X^7) := by change (mk (X^3 + X^4 + X^6 + X^7))^(51*2)=mk (2 + X + 2*X^2 + 2*X^3 + 2*X^4 + 2*X^5 + X^6 + X^7); rw [pow_mul,pow0_5,sq0_6]
lemma sq0_7 : (mk (2 + X + 2*X^2 + 2*X^3 + 2*X^4 + 2*X^5 + X^6 + X^7))^2=mk (X^2 + 2*X^3 + X^5 + 2*X^6 + X^7) := by
  apply mk_pow_of_identity P _ _ (2 + X + X^2 + X^3 + X^4 + 2*X^5 + X^6) (X^2 + 2*X^3 + 4*X^4 + 3*X^5 + 3*X^6 + 5*X^7 + 4*X^8 + 4*X^9 + 2*X^10 + X^11 + X^12); unfold P; ring
lemma mul0_7 : mk (X^2 + 2*X^3 + X^5 + 2*X^6 + X^7)*mk (X^3 + X^4 + X^6 + X^7)=mk (1 + X + X^3 + 2*X^4 + 2*X^7) := by
  apply mk_mul_of_identity P _ _ _ (1 + 2*X + 2*X^4 + X^6) (- 1 - 2*X - X^2 - X^3 - 2*X^4 - X^5 - 2*X^6 - X^7 + X^10 + X^13); unfold P; ring
lemma pow0_7_even : (mk (X^3 + X^4 + X^6 + X^7))^204=mk (X^2 + 2*X^3 + X^5 + 2*X^6 + X^7) := by change (mk (X^3 + X^4 + X^6 + X^7))^(102*2)=mk (X^2 + 2*X^3 + X^5 + 2*X^6 + X^7); rw [pow_mul,pow0_6,sq0_7]
lemma pow0_7 : (mk (X^3 + X^4 + X^6 + X^7))^205=mk (1 + X + X^3 + 2*X^4 + 2*X^7) := by change (mk (X^3 + X^4 + X^6 + X^7))^(204+1)=mk (1 + X + X^3 + 2*X^4 + 2*X^7); rw [pow_succ,pow0_7_even,mul0_7]
lemma sq0_8 : (mk (1 + X + X^3 + 2*X^4 + 2*X^7))^2=mk (2*X + 2*X^2 + X^3 + X^5 + X^7) := by
  apply mk_pow_of_identity P _ _ (2 + 2*X + 2*X^2 + 2*X^4 + X^6) (- 1 - 2*X - 3*X^2 - X^3 - X^5 - 3*X^6 + X^8 - 2*X^9 + 2*X^11 - X^12 + X^14); unfold P; ring
lemma pow0_8 : (mk (X^3 + X^4 + X^6 + X^7))^410=mk (2*X + 2*X^2 + X^3 + X^5 + X^7) := by change (mk (X^3 + X^4 + X^6 + X^7))^(205*2)=mk (2*X + 2*X^2 + X^3 + X^5 + X^7); rw [pow_mul,pow0_7,sq0_8]
lemma sq0_9 : (mk (2*X + 2*X^2 + X^3 + X^5 + X^7))^2=mk (1 + X^2 + 2*X^6 + X^7) := by
  apply mk_pow_of_identity P _ _ (1 + X + 2*X^2 + X^3 + X^4 + X^6) (- 1 - X - X^2 + X^3 + X^4 - X^6 - X^7 - X^11); unfold P; ring
lemma pow0_9 : (mk (X^3 + X^4 + X^6 + X^7))^820=mk (1 + X^2 + 2*X^6 + X^7) := by change (mk (X^3 + X^4 + X^6 + X^7))^(410*2)=mk (1 + X^2 + 2*X^6 + X^7); rw [pow_mul,pow0_8,sq0_9]
lemma sq1_1 : (mk (1 + X^4 + 2*X^5 + 2*X^6 + X^7))^2=mk (2*X + 2*X^2 + X^3 + 2*X^5 + 2*X^6 + X^7) := by
  apply mk_pow_of_identity P _ _ (2 + X + 2*X^2 + X^3 + X^4 + X^5 + X^6) (- 1 - 2*X - 3*X^2 - 2*X^3 - X^4 - 2*X^5 - 2*X^6 - 2*X^7 - 2*X^8 + X^10 + 2*X^11 + 2*X^12 + X^13); unfold P; ring
lemma mul1_1 : mk (2*X + 2*X^2 + X^3 + 2*X^5 + 2*X^6 + X^7)*mk (1 + X^4 + 2*X^5 + 2*X^6 + X^7)=mk (2*X^2 + 2*X^3 + X^5 + 2*X^6 + 2*X^7) := by
  apply mk_mul_of_identity P _ _ _ (X + X^2 + X^4 + X^5 + X^6) (- X^2 - X^3 - X^4 + X^7 + 2*X^8 + X^9 + X^10 + 2*X^11 + 2*X^12 + X^13); unfold P; ring
lemma pow1_1_even : (mk (1 + X^4 + 2*X^5 + 2*X^6 + X^7))^2=mk (2*X + 2*X^2 + X^3 + 2*X^5 + 2*X^6 + X^7) := by change (mk (1 + X^4 + 2*X^5 + 2*X^6 + X^7))^(1*2)=mk (2*X + 2*X^2 + X^3 + 2*X^5 + 2*X^6 + X^7); rw [pow_mul,pow_one,sq1_1]
lemma pow1_1 : (mk (1 + X^4 + 2*X^5 + 2*X^6 + X^7))^3=mk (2*X^2 + 2*X^3 + X^5 + 2*X^6 + 2*X^7) := by change (mk (1 + X^4 + 2*X^5 + 2*X^6 + X^7))^(2+1)=mk (2*X^2 + 2*X^3 + X^5 + 2*X^6 + 2*X^7); rw [pow_succ,pow1_1_even,mul1_1]
lemma sq1_2 : (mk (2*X^2 + 2*X^3 + X^5 + 2*X^6 + 2*X^7))^2=mk (1 + X + X^2 + X^4 + X^5) := by
  apply mk_pow_of_identity P _ _ (1 + 2*X + X^2 + X^4 + 2*X^5 + X^6) (- 1 - 2*X - 2*X^2 - X^3 - 2*X^6 - X^7 + 3*X^8 + 4*X^9 + X^10 + 2*X^12 + 2*X^13 + X^14); unfold P; ring
lemma pow1_2 : (mk (1 + X^4 + 2*X^5 + 2*X^6 + X^7))^6=mk (1 + X + X^2 + X^4 + X^5) := by change (mk (1 + X^4 + 2*X^5 + 2*X^6 + X^7))^(3*2)=mk (1 + X + X^2 + X^4 + X^5); rw [pow_mul,pow1_1,sq1_2]
lemma sq1_3 : (mk (1 + X + X^2 + X^4 + X^5))^2=mk (1 + X + 2*X^2 + 2*X^3 + 2*X^4 + X^5 + X^7) := by
  apply mk_pow_of_identity P _ _ (2*X + X^2) (- X - X^2 - X^3 + X^5 - X^7); unfold P; ring
lemma pow1_3 : (mk (1 + X^4 + 2*X^5 + 2*X^6 + X^7))^12=mk (1 + X + 2*X^2 + 2*X^3 + 2*X^4 + X^5 + X^7) := by change (mk (1 + X^4 + 2*X^5 + 2*X^6 + X^7))^(6*2)=mk (1 + X + 2*X^2 + 2*X^3 + 2*X^4 + X^5 + X^7); rw [pow_mul,pow1_2,sq1_3]
lemma sq1_4 : (mk (1 + X + 2*X^2 + 2*X^3 + 2*X^4 + X^5 + X^7))^2=mk (2 + 2*X + X^2 + 2*X^3 + X^4 + 2*X^6 + X^7) := by
  apply mk_pow_of_identity P _ _ (1 + X + X^2 + 2*X^3 + X^4 + X^6) (- 1 - X + 2*X^4 + 3*X^5 + 2*X^6 + 3*X^7 + X^8 + X^9 + X^10); unfold P; ring
lemma mul1_4 : mk (2 + 2*X + X^2 + 2*X^3 + X^4 + 2*X^6 + X^7)*mk (1 + X^4 + 2*X^5 + 2*X^6 + X^7)=mk (2 + 2*X + 2*X^5 + 2*X^7) := by
  apply mk_mul_of_identity P _ _ _ (2*X^2 + 2*X^4 + X^5 + X^6) (- X^2 - X^4 + 2*X^6 + X^7 + 2*X^8 + X^9 + X^11 + X^12 + X^13); unfold P; ring
lemma pow1_4_even : (mk (1 + X^4 + 2*X^5 + 2*X^6 + X^7))^24=mk (2 + 2*X + X^2 + 2*X^3 + X^4 + 2*X^6 + X^7) := by change (mk (1 + X^4 + 2*X^5 + 2*X^6 + X^7))^(12*2)=mk (2 + 2*X + X^2 + 2*X^3 + X^4 + 2*X^6 + X^7); rw [pow_mul,pow1_3,sq1_4]
lemma pow1_4 : (mk (1 + X^4 + 2*X^5 + 2*X^6 + X^7))^25=mk (2 + 2*X + 2*X^5 + 2*X^7) := by change (mk (1 + X^4 + 2*X^5 + 2*X^6 + X^7))^(24+1)=mk (2 + 2*X + 2*X^5 + 2*X^7); rw [pow_succ,pow1_4_even,mul1_4]
lemma sq1_5 : (mk (2 + 2*X + 2*X^5 + 2*X^7))^2=mk (2*X^2 + X^3 + 2*X^5 + X^7) := by
  apply mk_pow_of_identity P _ _ (2 + X^3 + X^4 + X^6) (2*X - X^3 - X^4 + X^6 + 2*X^7 + X^8 - X^9 + X^10 - X^11 + 2*X^12 + X^14); unfold P; ring
lemma mul1_5 : mk (2*X^2 + X^3 + 2*X^5 + X^7)*mk (1 + X^4 + 2*X^5 + 2*X^6 + X^7)=mk (2 + 2*X^2 + 2*X^3 + X^4 + 2*X^5 + X^6 + 2*X^7) := by
  apply mk_mul_of_identity P _ _ _ (2 + 2*X + X^2 + X^3 + 2*X^5 + X^6) (- 2 - 2*X - 2*X^2 - 2*X^3 - X^4 - 3*X^5 - 3*X^6 - X^7 + X^9 + X^12); unfold P; ring
lemma pow1_5_even : (mk (1 + X^4 + 2*X^5 + 2*X^6 + X^7))^50=mk (2*X^2 + X^3 + 2*X^5 + X^7) := by change (mk (1 + X^4 + 2*X^5 + 2*X^6 + X^7))^(25*2)=mk (2*X^2 + X^3 + 2*X^5 + X^7); rw [pow_mul,pow1_4,sq1_5]
lemma pow1_5 : (mk (1 + X^4 + 2*X^5 + 2*X^6 + X^7))^51=mk (2 + 2*X^2 + 2*X^3 + X^4 + 2*X^5 + X^6 + 2*X^7) := by change (mk (1 + X^4 + 2*X^5 + 2*X^6 + X^7))^(50+1)=mk (2 + 2*X^2 + 2*X^3 + X^4 + 2*X^5 + X^6 + 2*X^7); rw [pow_succ,pow1_5_even,mul1_5]
lemma sq1_6 : (mk (2 + 2*X^2 + 2*X^3 + X^4 + 2*X^5 + X^6 + 2*X^7))^2=mk (2 + X^2 + 2*X^3 + X^4 + 2*X^5 + X^6) := by
  apply mk_pow_of_identity P _ _ (1 + X + X^2 + 2*X^3 + 2*X^4 + X^5 + X^6) (- X + X^2 + 2*X^5 + X^6 + 5*X^7 + 2*X^8 + 3*X^9 + 3*X^10 + X^11 + 2*X^12 + X^13 + X^14); unfold P; ring
lemma pow1_6 : (mk (1 + X^4 + 2*X^5 + 2*X^6 + X^7))^102=mk (2 + X^2 + 2*X^3 + X^4 + 2*X^5 + X^6) := by change (mk (1 + X^4 + 2*X^5 + 2*X^6 + X^7))^(51*2)=mk (2 + X^2 + 2*X^3 + X^4 + 2*X^5 + X^6); rw [pow_mul,pow1_5,sq1_6]
lemma sq1_7 : (mk (2 + X^2 + 2*X^3 + X^4 + 2*X^5 + X^6))^2=mk (2 + X + 2*X^3 + 2*X^5 + X^6 + 2*X^7) := by
  apply mk_pow_of_identity P _ _ (1 + 2*X + 2*X^2 + X^3 + X^4) (- 2*X - X^2 + 2*X^5 + X^6 + 2*X^8 + X^9 + X^10 + X^11); unfold P; ring
lemma mul1_7 : mk (2 + X + 2*X^3 + 2*X^5 + X^6 + 2*X^7)*mk (1 + X^4 + 2*X^5 + 2*X^6 + X^7)=mk (1) := by
  apply mk_mul_of_identity P _ _ _ (2 + X + 2*X^3 + 2*X^5 + 2*X^6) (- 1 - X - X^2 - X^3 - X^5 - X^6 + X^7 - X^8 + X^9 + X^10 + 2*X^12 + X^13); unfold P; ring
lemma pow1_7_even : (mk (1 + X^4 + 2*X^5 + 2*X^6 + X^7))^204=mk (2 + X + 2*X^3 + 2*X^5 + X^6 + 2*X^7) := by change (mk (1 + X^4 + 2*X^5 + 2*X^6 + X^7))^(102*2)=mk (2 + X + 2*X^3 + 2*X^5 + X^6 + 2*X^7); rw [pow_mul,pow1_6,sq1_7]
lemma pow1_7 : (mk (1 + X^4 + 2*X^5 + 2*X^6 + X^7))^205=mk (1) := by change (mk (1 + X^4 + 2*X^5 + 2*X^6 + X^7))^(204+1)=mk (1); rw [pow_succ,pow1_7_even,mul1_7]
lemma sq1_8 : (mk (1))^2=mk (1) := by
  apply mk_pow_of_identity P _ _ 0 0; unfold P; ring
lemma pow1_8 : (mk (1 + X^4 + 2*X^5 + 2*X^6 + X^7))^410=mk (1) := by change (mk (1 + X^4 + 2*X^5 + 2*X^6 + X^7))^(205*2)=mk (1); rw [pow_mul,pow1_7,sq1_8]
lemma sq1_9 : (mk (1))^2=mk (1) := by
  apply mk_pow_of_identity P _ _ 0 0; unfold P; ring
lemma pow1_9 : (mk (1 + X^4 + 2*X^5 + 2*X^6 + X^7))^820=mk (1) := by change (mk (1 + X^4 + 2*X^5 + 2*X^6 + X^7))^(410*2)=mk (1); rw [pow_mul,pow1_8,sq1_9]
lemma sq2_1 : (mk (2 + 2*X^3 + 2*X^4 + 2*X^5 + 2*X^6 + 2*X^7))^2=mk (1 + 2*X^2 + 2*X^4 + 2*X^5) := by
  apply mk_pow_of_identity P _ _ (2*X^2 + 2*X^4 + 2*X^5 + X^6) (1 - 2*X^2 + 2*X^3 + 2*X^6 + 3*X^7 + 3*X^8 + 4*X^9 + 4*X^10 + 4*X^11 + 3*X^12 + 2*X^13 + X^14); unfold P; ring
lemma mul2_1 : mk (1 + 2*X^2 + 2*X^4 + 2*X^5)*mk (2 + 2*X^3 + 2*X^4 + 2*X^5 + 2*X^6 + 2*X^7)=mk (X + 2*X^2 + X^3 + X^4 + 2*X^5) := by
  apply mk_mul_of_identity P _ _ _ (1 + 2*X + X^2 + 2*X^3 + X^4) (- 2*X - X^2 - 2*X^3 + X^5 + 2*X^7 + 2*X^8 + 2*X^9 + 2*X^10 + 2*X^11 + X^12); unfold P; ring
lemma pow2_1_even : (mk (2 + 2*X^3 + 2*X^4 + 2*X^5 + 2*X^6 + 2*X^7))^2=mk (1 + 2*X^2 + 2*X^4 + 2*X^5) := by change (mk (2 + 2*X^3 + 2*X^4 + 2*X^5 + 2*X^6 + 2*X^7))^(1*2)=mk (1 + 2*X^2 + 2*X^4 + 2*X^5); rw [pow_mul,pow_one,sq2_1]
lemma pow2_1 : (mk (2 + 2*X^3 + 2*X^4 + 2*X^5 + 2*X^6 + 2*X^7))^3=mk (X + 2*X^2 + X^3 + X^4 + 2*X^5) := by change (mk (2 + 2*X^3 + 2*X^4 + 2*X^5 + 2*X^6 + 2*X^7))^(2+1)=mk (X + 2*X^2 + X^3 + X^4 + 2*X^5); rw [pow_succ,pow2_1_even,mul2_1]
lemma sq2_2 : (mk (X + 2*X^2 + X^3 + X^4 + 2*X^5))^2=mk (1 + 2*X^3 + 2*X^4 + X^5 + X^7) := by
  apply mk_pow_of_identity P _ _ (1 + X + X^2) (- 1 - X - X^2 + X^4 + X^5 + 2*X^6 + 2*X^7 + X^8 + X^9 + X^10); unfold P; ring
lemma pow2_2 : (mk (2 + 2*X^3 + 2*X^4 + 2*X^5 + 2*X^6 + 2*X^7))^6=mk (1 + 2*X^3 + 2*X^4 + X^5 + X^7) := by change (mk (2 + 2*X^3 + 2*X^4 + 2*X^5 + 2*X^6 + 2*X^7))^(3*2)=mk (1 + 2*X^3 + 2*X^4 + X^5 + X^7); rw [pow_mul,pow2_1,sq2_2]
lemma sq2_3 : (mk (1 + 2*X^3 + 2*X^4 + X^5 + X^7))^2=mk (X + 2*X^2 + 2*X^3 + 2*X^4 + X^5 + 2*X^6 + X^7) := by
  apply mk_pow_of_identity P _ _ (2 + X^2 + 2*X^3 + X^4 + X^6) (- 1 - X - 2*X^2 - X^3 - X^4 - 2*X^5 - X^6 + 2*X^7 + X^10); unfold P; ring
lemma pow2_3 : (mk (2 + 2*X^3 + 2*X^4 + 2*X^5 + 2*X^6 + 2*X^7))^12=mk (X + 2*X^2 + 2*X^3 + 2*X^4 + X^5 + 2*X^6 + X^7) := by change (mk (2 + 2*X^3 + 2*X^4 + 2*X^5 + 2*X^6 + 2*X^7))^(6*2)=mk (X + 2*X^2 + 2*X^3 + 2*X^4 + X^5 + 2*X^6 + X^7); rw [pow_mul,pow2_2,sq2_3]
lemma sq2_4 : (mk (X + 2*X^2 + 2*X^3 + 2*X^4 + X^5 + 2*X^6 + X^7))^2=mk (1 + 2*X^2 + 2*X^3 + 2*X^4 + X^5 + X^7) := by
  apply mk_pow_of_identity P _ _ (1 + X + 2*X^3 + 2*X^4 + X^5 + X^6) (- 1 - X - X^2 - X^3 + X^5 + 2*X^6 + 4*X^7 + 4*X^8 + 3*X^9 + 3*X^10 + X^11 + X^12 + X^13); unfold P; ring
lemma mul2_4 : mk (1 + 2*X^2 + 2*X^3 + 2*X^4 + X^5 + X^7)*mk (2 + 2*X^3 + 2*X^4 + 2*X^5 + 2*X^6 + 2*X^7)=mk (1 + 2*X^5 + 2*X^6 + X^7) := by
  apply mk_mul_of_identity P _ _ _ (2 + 2*X + 2*X^3 + 2*X^4 + 2*X^5 + 2*X^6) (- 1 - 2*X - 2*X^5 - 2*X^6 + 3*X^7 + 2*X^8 + 2*X^9 + 2*X^10); unfold P; ring
lemma pow2_4_even : (mk (2 + 2*X^3 + 2*X^4 + 2*X^5 + 2*X^6 + 2*X^7))^24=mk (1 + 2*X^2 + 2*X^3 + 2*X^4 + X^5 + X^7) := by change (mk (2 + 2*X^3 + 2*X^4 + 2*X^5 + 2*X^6 + 2*X^7))^(12*2)=mk (1 + 2*X^2 + 2*X^3 + 2*X^4 + X^5 + X^7); rw [pow_mul,pow2_3,sq2_4]
lemma pow2_4 : (mk (2 + 2*X^3 + 2*X^4 + 2*X^5 + 2*X^6 + 2*X^7))^25=mk (1 + 2*X^5 + 2*X^6 + X^7) := by change (mk (2 + 2*X^3 + 2*X^4 + 2*X^5 + 2*X^6 + 2*X^7))^(24+1)=mk (1 + 2*X^5 + 2*X^6 + X^7); rw [pow_succ,pow2_4_even,mul2_4]
lemma sq2_5 : (mk (1 + 2*X^5 + 2*X^6 + X^7))^2=mk (1 + 2*X + 2*X^2 + 2*X^3 + X^4 + 2*X^5 + 2*X^6 + 2*X^7) := by
  apply mk_pow_of_identity P _ _ (2*X + X^2 + 2*X^3 + X^4 + X^5 + X^6) (- 2*X - 2*X^2 - 3*X^3 - 2*X^4 - X^5 - 2*X^6 - 2*X^7 - 2*X^8 - 2*X^9 + X^11 + 2*X^12 + X^13); unfold P; ring
lemma mul2_5 : mk (1 + 2*X + 2*X^2 + 2*X^3 + X^4 + 2*X^5 + 2*X^6 + 2*X^7)*mk (2 + 2*X^3 + 2*X^4 + 2*X^5 + 2*X^6 + 2*X^7)=mk (2 + 2*X + X^5 + X^6 + X^7) := by
  apply mk_mul_of_identity P _ _ _ (X + X^3 + 2*X^4 + 2*X^5 + X^6) (X^2 + X^3 + X^4 + 2*X^5 + 3*X^6 + 5*X^7 + 5*X^8 + 4*X^9 + 4*X^10 + 3*X^11 + 3*X^12 + 2*X^13 + X^14); unfold P; ring
lemma pow2_5_even : (mk (2 + 2*X^3 + 2*X^4 + 2*X^5 + 2*X^6 + 2*X^7))^50=mk (1 + 2*X + 2*X^2 + 2*X^3 + X^4 + 2*X^5 + 2*X^6 + 2*X^7) := by change (mk (2 + 2*X^3 + 2*X^4 + 2*X^5 + 2*X^6 + 2*X^7))^(25*2)=mk (1 + 2*X + 2*X^2 + 2*X^3 + X^4 + 2*X^5 + 2*X^6 + 2*X^7); rw [pow_mul,pow2_4,sq2_5]
lemma pow2_5 : (mk (2 + 2*X^3 + 2*X^4 + 2*X^5 + 2*X^6 + 2*X^7))^51=mk (2 + 2*X + X^5 + X^6 + X^7) := by change (mk (2 + 2*X^3 + 2*X^4 + 2*X^5 + 2*X^6 + 2*X^7))^(50+1)=mk (2 + 2*X + X^5 + X^6 + X^7); rw [pow_succ,pow2_5_even,mul2_5]
lemma sq2_6 : (mk (2 + 2*X + X^5 + X^6 + X^7))^2=mk (1 + X^2 + 2*X^3 + 2*X^7) := by
  apply mk_pow_of_identity P _ _ (X + X^2 + X^3 + 2*X^4 + 2*X^5 + X^6) (1 + 2*X - 2*X^3 - 2*X^4 - X^5 - 2*X^9 - 2*X^10 - X^11); unfold P; ring
lemma pow2_6 : (mk (2 + 2*X^3 + 2*X^4 + 2*X^5 + 2*X^6 + 2*X^7))^102=mk (1 + X^2 + 2*X^3 + 2*X^7) := by change (mk (2 + 2*X^3 + 2*X^4 + 2*X^5 + 2*X^6 + 2*X^7))^(51*2)=mk (1 + X^2 + 2*X^3 + 2*X^7); rw [pow_mul,pow2_5,sq2_6]
lemma sq2_7 : (mk (1 + X^2 + 2*X^3 + 2*X^7))^2=mk (1 + 2*X + 2*X^4 + X^5 + 2*X^6 + X^7) := by
  apply mk_pow_of_identity P _ _ (2*X + X^3 + 2*X^4 + X^6) (- 2*X - 2*X^4 - 2*X^6 - X^8 - X^9 + 2*X^10 - X^11 - X^12 + X^14); unfold P; ring
lemma mul2_7 : mk (1 + 2*X + 2*X^4 + X^5 + 2*X^6 + X^7)*mk (2 + 2*X^3 + 2*X^4 + 2*X^5 + 2*X^6 + 2*X^7)=mk (2*X + 2*X^3 + 2*X^4 + X^5 + X^6 + 2*X^7) := by
  apply mk_mul_of_identity P _ _ _ (1 + 2*X + 2*X^3 + 2*X^6) (- X - X^2 - 2*X^3 + 2*X^4 + X^5 + 2*X^7 + X^8 + 2*X^9 + 4*X^10 + 2*X^11 + 2*X^12 + 2*X^13); unfold P; ring
lemma pow2_7_even : (mk (2 + 2*X^3 + 2*X^4 + 2*X^5 + 2*X^6 + 2*X^7))^204=mk (1 + 2*X + 2*X^4 + X^5 + 2*X^6 + X^7) := by change (mk (2 + 2*X^3 + 2*X^4 + 2*X^5 + 2*X^6 + 2*X^7))^(102*2)=mk (1 + 2*X + 2*X^4 + X^5 + 2*X^6 + X^7); rw [pow_mul,pow2_6,sq2_7]
lemma pow2_7 : (mk (2 + 2*X^3 + 2*X^4 + 2*X^5 + 2*X^6 + 2*X^7))^205=mk (2*X + 2*X^3 + 2*X^4 + X^5 + X^6 + 2*X^7) := by change (mk (2 + 2*X^3 + 2*X^4 + 2*X^5 + 2*X^6 + 2*X^7))^(204+1)=mk (2*X + 2*X^3 + 2*X^4 + X^5 + X^6 + 2*X^7); rw [pow_succ,pow2_7_even,mul2_7]
lemma sq2_8 : (mk (2*X + 2*X^3 + 2*X^4 + X^5 + X^6 + 2*X^7))^2=mk (2*X + X^3 + X^4 + X^5) := by
  apply mk_pow_of_identity P _ _ (2*X + X^2 + X^3 + X^4 + X^5 + X^6) (- 2*X - 2*X^3 + X^4 + X^5 + 2*X^7 + 4*X^8 + X^9 + 3*X^10 + 2*X^11 + X^12 + X^13 + X^14); unfold P; ring
lemma pow2_8 : (mk (2 + 2*X^3 + 2*X^4 + 2*X^5 + 2*X^6 + 2*X^7))^410=mk (2*X + X^3 + X^4 + X^5) := by change (mk (2 + 2*X^3 + 2*X^4 + 2*X^5 + 2*X^6 + 2*X^7))^(205*2)=mk (2*X + X^3 + X^4 + X^5); rw [pow_mul,pow2_7,sq2_8]
lemma sq2_9 : (mk (2*X + X^3 + X^4 + X^5))^2=mk (2 + X^2 + 2*X^6 + X^7) := by
  apply mk_pow_of_identity P _ _ (2 + 2*X + X^2) (- 2 - 2*X - X^2 - X^3 + X^4 - X^6 - X^7); unfold P; ring
lemma pow2_9 : (mk (2 + 2*X^3 + 2*X^4 + 2*X^5 + 2*X^6 + 2*X^7))^820=mk (2 + X^2 + 2*X^6 + X^7) := by change (mk (2 + 2*X^3 + 2*X^4 + 2*X^5 + 2*X^6 + 2*X^7))^(410*2)=mk (2 + X^2 + 2*X^6 + X^7); rw [pow_mul,pow2_8,sq2_9]
lemma sq3_1 : (mk (1 + 2*X + 2*X^2 + X^3 + 2*X^4 + X^5))^2=mk (2*X^3 + 2*X^4 + X^5 + 2*X^7) := by
  apply mk_pow_of_identity P _ _ (2 + X + X^2) (- 1 + X^2 + 2*X^3 + 3*X^4 + 3*X^5 + 3*X^6 + X^7 + X^8 + X^9); unfold P; ring
lemma mul3_1 : mk (2*X^3 + 2*X^4 + X^5 + 2*X^7)*mk (1 + 2*X + 2*X^2 + X^3 + 2*X^4 + X^5)=mk (2 + X + 2*X^2 + 2*X^3 + 2*X^5 + X^6 + 2*X^7) := by
  apply mk_mul_of_identity P _ _ _ (2 + X^2 + X^3 + 2*X^4) (- 2 - X - 2*X^2 - X^3 + X^6 + 2*X^7 + 2*X^8 + X^9 + X^11); unfold P; ring
lemma pow3_1_even : (mk (1 + 2*X + 2*X^2 + X^3 + 2*X^4 + X^5))^2=mk (2*X^3 + 2*X^4 + X^5 + 2*X^7) := by change (mk (1 + 2*X + 2*X^2 + X^3 + 2*X^4 + X^5))^(1*2)=mk (2*X^3 + 2*X^4 + X^5 + 2*X^7); rw [pow_mul,pow_one,sq3_1]
lemma pow3_1 : (mk (1 + 2*X + 2*X^2 + X^3 + 2*X^4 + X^5))^3=mk (2 + X + 2*X^2 + 2*X^3 + 2*X^5 + X^6 + 2*X^7) := by change (mk (1 + 2*X + 2*X^2 + X^3 + 2*X^4 + X^5))^(2+1)=mk (2 + X + 2*X^2 + 2*X^3 + 2*X^5 + X^6 + 2*X^7); rw [pow_succ,pow3_1_even,mul3_1]
lemma sq3_2 : (mk (2 + X + 2*X^2 + 2*X^3 + 2*X^5 + X^6 + 2*X^7))^2=mk (2*X^2 + X^3 + X^4 + X^5 + 2*X^7) := by
  apply mk_pow_of_identity P _ _ (2 + X + 2*X^2 + X^3 + 2*X^4 + X^5 + X^6) (2*X^3 + 2*X^5 + X^6 + 3*X^7 + 3*X^8 + 2*X^9 + 2*X^10 + 2*X^12 + X^13 + X^14); unfold P; ring
lemma pow3_2 : (mk (1 + 2*X + 2*X^2 + X^3 + 2*X^4 + X^5))^6=mk (2*X^2 + X^3 + X^4 + X^5 + 2*X^7) := by change (mk (1 + 2*X + 2*X^2 + X^3 + 2*X^4 + X^5))^(3*2)=mk (2*X^2 + X^3 + X^4 + X^5 + 2*X^7); rw [pow_mul,pow3_1,sq3_2]
lemma sq3_3 : (mk (2*X^2 + X^3 + X^4 + X^5 + 2*X^7))^2=mk (2 + X^2 + X^3 + X^5 + 2*X^7) := by
  apply mk_pow_of_identity P _ _ (2 + 2*X + 2*X^2 + 2*X^3 + X^6) (- 2 - 2*X - 3*X^2 - 3*X^3 - X^5 - X^6 - X^7 - 2*X^8 + 2*X^9 + X^10 + X^12 + X^14); unfold P; ring
lemma pow3_3 : (mk (1 + 2*X + 2*X^2 + X^3 + 2*X^4 + X^5))^12=mk (2 + X^2 + X^3 + X^5 + 2*X^7) := by change (mk (1 + 2*X + 2*X^2 + X^3 + 2*X^4 + X^5))^(6*2)=mk (2 + X^2 + X^3 + X^5 + 2*X^7); rw [pow_mul,pow3_2,sq3_3]
lemma sq3_4 : (mk (2 + X^2 + X^3 + X^5 + 2*X^7))^2=mk (1 + X^4 + 2*X^5 + 2*X^6 + 2*X^7) := by
  apply mk_pow_of_identity P _ _ (2*X^2 + X^3 + X^6) (1 - X^4 + X^5 - X^6 + X^7 - X^8 + X^9 + X^10 - X^11 + X^12 + X^14); unfold P; ring
lemma mul3_4 : mk (1 + X^4 + 2*X^5 + 2*X^6 + 2*X^7)*mk (1 + 2*X + 2*X^2 + X^3 + 2*X^4 + X^5)=mk (1 + X^2 + 2*X^4 + X^6 + X^7) := by
  apply mk_mul_of_identity P _ _ _ (X + 2*X^4) (- X^4 + X^5 + X^6 + 3*X^7 + 4*X^8 + 2*X^9 + 2*X^10 + 2*X^11); unfold P; ring
lemma pow3_4_even : (mk (1 + 2*X + 2*X^2 + X^3 + 2*X^4 + X^5))^24=mk (1 + X^4 + 2*X^5 + 2*X^6 + 2*X^7) := by change (mk (1 + 2*X + 2*X^2 + X^3 + 2*X^4 + X^5))^(12*2)=mk (1 + X^4 + 2*X^5 + 2*X^6 + 2*X^7); rw [pow_mul,pow3_3,sq3_4]
lemma pow3_4 : (mk (1 + 2*X + 2*X^2 + X^3 + 2*X^4 + X^5))^25=mk (1 + X^2 + 2*X^4 + X^6 + X^7) := by change (mk (1 + 2*X + 2*X^2 + X^3 + 2*X^4 + X^5))^(24+1)=mk (1 + X^2 + 2*X^4 + X^6 + X^7); rw [pow_succ,pow3_4_even,mul3_4]
lemma sq3_5 : (mk (1 + X^2 + 2*X^4 + X^6 + X^7))^2=mk (X^2 + X^3 + 2*X^4 + X^5 + 2*X^6) := by
  apply mk_pow_of_identity P _ _ (2 + 2*X + 2*X^5 + X^6) (- 1 - 2*X - X^2 - X^3 + X^4 - 3*X^5 - 2*X^6 - X^7 + X^8); unfold P; ring
lemma mul3_5 : mk (X^2 + X^3 + 2*X^4 + X^5 + 2*X^6)*mk (1 + 2*X + 2*X^2 + X^3 + 2*X^4 + X^5)=mk (1 + X^2 + 2*X^3 + 2*X^4 + X^5 + 2*X^6) := by
  apply mk_mul_of_identity P _ _ _ (1 + X + 2*X^2 + 2*X^3) (- 1 - X - 2*X^2 - 2*X^3 + X^5 + 2*X^6 + 2*X^7 + X^8 + X^9 + X^10); unfold P; ring
lemma pow3_5_even : (mk (1 + 2*X + 2*X^2 + X^3 + 2*X^4 + X^5))^50=mk (X^2 + X^3 + 2*X^4 + X^5 + 2*X^6) := by change (mk (1 + 2*X + 2*X^2 + X^3 + 2*X^4 + X^5))^(25*2)=mk (X^2 + X^3 + 2*X^4 + X^5 + 2*X^6); rw [pow_mul,pow3_4,sq3_5]
lemma pow3_5 : (mk (1 + 2*X + 2*X^2 + X^3 + 2*X^4 + X^5))^51=mk (1 + X^2 + 2*X^3 + 2*X^4 + X^5 + 2*X^6) := by change (mk (1 + 2*X + 2*X^2 + X^3 + 2*X^4 + X^5))^(50+1)=mk (1 + X^2 + 2*X^3 + 2*X^4 + X^5 + 2*X^6); rw [pow_succ,pow3_5_even,mul3_5]
lemma sq3_6 : (mk (1 + X^2 + 2*X^3 + 2*X^4 + X^5 + 2*X^6))^2=mk (X + 2*X^2) := by
  apply mk_pow_of_identity P _ _ (2 + 2*X^2 + X^3 + X^4) (- 1 - X - 2*X^2 + 3*X^6 + 2*X^7 + 2*X^8 + 3*X^9 + 2*X^10 + X^11 + X^12); unfold P; ring
lemma pow3_6 : (mk (1 + 2*X + 2*X^2 + X^3 + 2*X^4 + X^5))^102=mk (X + 2*X^2) := by change (mk (1 + 2*X + 2*X^2 + X^3 + 2*X^4 + X^5))^(51*2)=mk (X + 2*X^2); rw [pow_mul,pow3_5,sq3_6]
lemma sq3_7 : (mk (X + 2*X^2))^2=mk (X^2 + X^3 + X^4) := by
  apply mk_pow_of_identity P _ _ 0 (X^3 + X^4); unfold P; ring
lemma mul3_7 : mk (X^2 + X^3 + X^4)*mk (1 + 2*X + 2*X^2 + X^3 + 2*X^4 + X^5)=mk (X + 2*X^3 + 2*X^4 + 2*X^5) := by
  apply mk_mul_of_identity P _ _ _ (X) (- X + X^4 + X^5 + X^6 + X^7 + X^8); unfold P; ring
lemma pow3_7_even : (mk (1 + 2*X + 2*X^2 + X^3 + 2*X^4 + X^5))^204=mk (X^2 + X^3 + X^4) := by change (mk (1 + 2*X + 2*X^2 + X^3 + 2*X^4 + X^5))^(102*2)=mk (X^2 + X^3 + X^4); rw [pow_mul,pow3_6,sq3_7]
lemma pow3_7 : (mk (1 + 2*X + 2*X^2 + X^3 + 2*X^4 + X^5))^205=mk (X + 2*X^3 + 2*X^4 + 2*X^5) := by change (mk (1 + 2*X + 2*X^2 + X^3 + 2*X^4 + X^5))^(204+1)=mk (X + 2*X^3 + 2*X^4 + 2*X^5); rw [pow_succ,pow3_7_even,mul3_7]
lemma sq3_8 : (mk (X + 2*X^3 + 2*X^4 + 2*X^5))^2=mk (2 + X^2 + 2*X^6 + X^7) := by
  apply mk_pow_of_identity P _ _ (2 + 2*X + X^2) (- 2 - 2*X - 2*X^2 - X^3 + X^4 + X^7 + 3*X^8 + 2*X^9 + X^10); unfold P; ring
lemma pow3_8 : (mk (1 + 2*X + 2*X^2 + X^3 + 2*X^4 + X^5))^410=mk (2 + X^2 + 2*X^6 + X^7) := by change (mk (1 + 2*X + 2*X^2 + X^3 + 2*X^4 + X^5))^(205*2)=mk (2 + X^2 + 2*X^6 + X^7); rw [pow_mul,pow3_7,sq3_8]
lemma sq3_9 : (mk (2 + X^2 + 2*X^6 + X^7))^2=mk (X^2 + 2*X^6 + X^7) := by
  apply mk_pow_of_identity P _ _ (2 + 2*X + X^2 + X^5 + X^6) (- 2*X - X^2 - X^3 - 2*X^5 - X^6 - X^7 - X^10 - X^11 + X^12 + X^13); unfold P; ring
lemma pow3_9 : (mk (1 + 2*X + 2*X^2 + X^3 + 2*X^4 + X^5))^820=mk (X^2 + 2*X^6 + X^7) := by change (mk (1 + 2*X + 2*X^2 + X^3 + 2*X^4 + X^5))^(410*2)=mk (X^2 + 2*X^6 + X^7); rw [pow_mul,pow3_8,sq3_9]
lemma sq4_1 : (mk (2 + 2*X + 2*X^2 + 2*X^4 + X^7))^2=mk (X + X^2 + 2*X^3 + 2*X^4) := by
  apply mk_pow_of_identity P _ _ (2 + X + X^2 + 2*X^3 + 2*X^4 + X^6) (X + 2*X^2 + X^4 - X^9 - X^10 - X^12); unfold P; ring
lemma mul4_1 : mk (X + X^2 + 2*X^3 + 2*X^4)*mk (2 + 2*X + 2*X^2 + 2*X^4 + X^7)=mk (2 + 2*X + 2*X^2 + X^5 + X^7) := by
  apply mk_mul_of_identity P _ _ _ (2 + 2*X + 2*X^2 + 2*X^3) (- 2 - 2*X - 2*X^2 + 2*X^4 + X^5 - X^7 - X^8 - X^9); unfold P; ring
lemma pow4_1_even : (mk (2 + 2*X + 2*X^2 + 2*X^4 + X^7))^2=mk (X + X^2 + 2*X^3 + 2*X^4) := by change (mk (2 + 2*X + 2*X^2 + 2*X^4 + X^7))^(1*2)=mk (X + X^2 + 2*X^3 + 2*X^4); rw [pow_mul,pow_one,sq4_1]
lemma pow4_1 : (mk (2 + 2*X + 2*X^2 + 2*X^4 + X^7))^3=mk (2 + 2*X + 2*X^2 + X^5 + X^7) := by change (mk (2 + 2*X + 2*X^2 + 2*X^4 + X^7))^(2+1)=mk (2 + 2*X + 2*X^2 + X^5 + X^7); rw [pow_succ,pow4_1_even,mul4_1]
lemma sq4_2 : (mk (2 + 2*X + 2*X^2 + X^5 + X^7))^2=mk (2 + 2*X + X^2 + 2*X^3 + X^4 + X^6) := by
  apply mk_pow_of_identity P _ _ (1 + X + X^3 + X^4 + X^6) (X + 3*X^2 + X^3 - X^6 + 2*X^7 - X^11); unfold P; ring
lemma pow4_2 : (mk (2 + 2*X + 2*X^2 + 2*X^4 + X^7))^6=mk (2 + 2*X + X^2 + 2*X^3 + X^4 + X^6) := by change (mk (2 + 2*X + 2*X^2 + 2*X^4 + X^7))^(3*2)=mk (2 + 2*X + X^2 + 2*X^3 + X^4 + X^6); rw [pow_mul,pow4_1,sq4_2]
lemma sq4_3 : (mk (2 + 2*X + X^2 + 2*X^3 + X^4 + X^6))^2=mk (2*X + 2*X^2 + X^4 + X^7) := by
  apply mk_pow_of_identity P _ _ (2 + 2*X + X^2 + X^4) (3*X^3 + 3*X^4 + X^5 + X^6 + X^7); unfold P; ring
lemma pow4_3 : (mk (2 + 2*X + 2*X^2 + 2*X^4 + X^7))^12=mk (2*X + 2*X^2 + X^4 + X^7) := by change (mk (2 + 2*X + 2*X^2 + 2*X^4 + X^7))^(6*2)=mk (2*X + 2*X^2 + X^4 + X^7); rw [pow_mul,pow4_2,sq4_3]
lemma sq4_4 : (mk (2*X + 2*X^2 + X^4 + X^7))^2=mk (2*X^2 + X^3 + 2*X^4 + 2*X^5) := by
  apply mk_pow_of_identity P _ _ (X^2 + 2*X^4 + X^6) (2*X^3 - X^4 - X^7 + X^8 - X^10 - X^12); unfold P; ring
lemma mul4_4 : mk (2*X^2 + X^3 + 2*X^4 + 2*X^5)*mk (2 + 2*X + 2*X^2 + 2*X^4 + X^7)=mk (1 + 2*X + 2*X^2 + 2*X^4 + X^5 + 2*X^7) := by
  apply mk_mul_of_identity P _ _ _ (1 + 2*X^2 + 2*X^3 + 2*X^4) (- 1 - X - X^2 + X^5 + 3*X^6 - X^8 - X^10); unfold P; ring
lemma pow4_4_even : (mk (2 + 2*X + 2*X^2 + 2*X^4 + X^7))^24=mk (2*X^2 + X^3 + 2*X^4 + 2*X^5) := by change (mk (2 + 2*X + 2*X^2 + 2*X^4 + X^7))^(12*2)=mk (2*X^2 + X^3 + 2*X^4 + 2*X^5); rw [pow_mul,pow4_3,sq4_4]
lemma pow4_4 : (mk (2 + 2*X + 2*X^2 + 2*X^4 + X^7))^25=mk (1 + 2*X + 2*X^2 + 2*X^4 + X^5 + 2*X^7) := by change (mk (2 + 2*X + 2*X^2 + 2*X^4 + X^7))^(24+1)=mk (1 + 2*X + 2*X^2 + 2*X^4 + X^5 + 2*X^7); rw [pow_succ,pow4_4_even,mul4_4]
lemma sq4_5 : (mk (1 + 2*X + 2*X^2 + 2*X^4 + X^5 + 2*X^7))^2=mk (2 + 2*X^2 + X^3 + X^4 + 2*X^5 + 2*X^7) := by
  apply mk_pow_of_identity P _ _ (1 + X^2 + X^6) (- 1 + X + X^2 + 2*X^3 + 2*X^4 + 2*X^5 + 3*X^6 + X^7 + 3*X^8 + 4*X^9 + 2*X^11 + X^12 + X^14); unfold P; ring
lemma mul4_5 : mk (2 + 2*X^2 + X^3 + X^4 + 2*X^5 + 2*X^7)*mk (2 + 2*X + 2*X^2 + 2*X^4 + X^7)=mk (2 + 2*X^2 + X^4 + 2*X^5 + 2*X^6 + 2*X^7) := by
  apply mk_mul_of_identity P _ _ _ (1 + X^2 + X^3 + 2*X^6) (X + X^2 + X^3 + 3*X^4 + X^5 + X^6 + 2*X^7 + 3*X^9); unfold P; ring
lemma pow4_5_even : (mk (2 + 2*X + 2*X^2 + 2*X^4 + X^7))^50=mk (2 + 2*X^2 + X^3 + X^4 + 2*X^5 + 2*X^7) := by change (mk (2 + 2*X + 2*X^2 + 2*X^4 + X^7))^(25*2)=mk (2 + 2*X^2 + X^3 + X^4 + 2*X^5 + 2*X^7); rw [pow_mul,pow4_4,sq4_5]
lemma pow4_5 : (mk (2 + 2*X + 2*X^2 + 2*X^4 + X^7))^51=mk (2 + 2*X^2 + X^4 + 2*X^5 + 2*X^6 + 2*X^7) := by change (mk (2 + 2*X + 2*X^2 + 2*X^4 + X^7))^(50+1)=mk (2 + 2*X^2 + X^4 + 2*X^5 + 2*X^6 + 2*X^7); rw [pow_succ,pow4_5_even,mul4_5]
lemma sq4_6 : (mk (2 + 2*X^2 + X^4 + 2*X^5 + 2*X^6 + 2*X^7))^2=mk (X + 2*X^2 + 2*X^5 + X^6) := by
  apply mk_pow_of_identity P _ _ (2 + 2*X^2 + 2*X^3 + 2*X^4 + 2*X^5 + X^6) (- X - 2*X^3 - 2*X^5 + X^6 + 3*X^7 + 2*X^9 + 2*X^11 + 3*X^12 + 2*X^13 + X^14); unfold P; ring
lemma pow4_6 : (mk (2 + 2*X + 2*X^2 + 2*X^4 + X^7))^102=mk (X + 2*X^2 + 2*X^5 + X^6) := by change (mk (2 + 2*X + 2*X^2 + 2*X^4 + X^7))^(51*2)=mk (X + 2*X^2 + 2*X^5 + X^6); rw [pow_mul,pow4_5,sq4_6]
lemma sq4_7 : (mk (X + 2*X^2 + 2*X^5 + X^6))^2=mk (2 + X + 2*X^2 + 2*X^3 + X^4 + X^6 + X^7) := by
  apply mk_pow_of_identity P _ _ (2 + X^3 + X^4) (- 2 - X - X^2 - 2*X^5 + 3*X^7 - X^9 + X^10 + X^11); unfold P; ring
lemma mul4_7 : mk (2 + X + 2*X^2 + 2*X^3 + X^4 + X^6 + X^7)*mk (2 + 2*X + 2*X^2 + 2*X^4 + X^7)=mk (1 + X^2 + X^3 + X^4 + X^5 + 2*X^7) := by
  apply mk_mul_of_identity P _ _ _ (2*X^4 + X^5 + X^6) (1 + 2*X + 3*X^2 + 3*X^3 + 3*X^4 + X^5 + X^6 + 2*X^7 + 2*X^8 - X^12); unfold P; ring
lemma pow4_7_even : (mk (2 + 2*X + 2*X^2 + 2*X^4 + X^7))^204=mk (2 + X + 2*X^2 + 2*X^3 + X^4 + X^6 + X^7) := by change (mk (2 + 2*X + 2*X^2 + 2*X^4 + X^7))^(102*2)=mk (2 + X + 2*X^2 + 2*X^3 + X^4 + X^6 + X^7); rw [pow_mul,pow4_6,sq4_7]
lemma pow4_7 : (mk (2 + 2*X + 2*X^2 + 2*X^4 + X^7))^205=mk (1 + X^2 + X^3 + X^4 + X^5 + 2*X^7) := by change (mk (2 + 2*X + 2*X^2 + 2*X^4 + X^7))^(204+1)=mk (1 + X^2 + X^3 + X^4 + X^5 + 2*X^7); rw [pow_succ,pow4_7_even,mul4_7]
lemma sq4_8 : (mk (1 + X^2 + X^3 + X^4 + X^5 + 2*X^7))^2=mk (2*X + X^2 + X^3 + 2*X^4 + X^5 + 2*X^7) := by
  apply mk_pow_of_identity P _ _ (2 + X + 2*X^2 + 2*X^3 + X^6) (- 1 - 2*X - 2*X^2 - 2*X^3 - X^4 - X^5 - X^6 - 2*X^8 + X^9 + X^10 + X^12 + X^14); unfold P; ring
lemma pow4_8 : (mk (2 + 2*X + 2*X^2 + 2*X^4 + X^7))^410=mk (2*X + X^2 + X^3 + 2*X^4 + X^5 + 2*X^7) := by change (mk (2 + 2*X + 2*X^2 + 2*X^4 + X^7))^(205*2)=mk (2*X + X^2 + X^3 + 2*X^4 + X^5 + 2*X^7); rw [pow_mul,pow4_7,sq4_8]
lemma sq4_9 : (mk (2*X + X^2 + X^3 + 2*X^4 + X^5 + 2*X^7))^2=mk (2 + 2*X^2 + X^6 + 2*X^7) := by
  apply mk_pow_of_identity P _ _ (2 + 2*X + 2*X^2 + X^6) (- 2 - 2*X - 2*X^2 + X^4 + 2*X^5 - X^7 + 3*X^8 + 2*X^9 + X^10 + 2*X^11 + X^12 + X^14); unfold P; ring
lemma pow4_9 : (mk (2 + 2*X + 2*X^2 + 2*X^4 + X^7))^820=mk (2 + 2*X^2 + X^6 + 2*X^7) := by change (mk (2 + 2*X + 2*X^2 + 2*X^4 + X^7))^(410*2)=mk (2 + 2*X^2 + X^6 + 2*X^7); rw [pow_mul,pow4_8,sq4_9]
lemma sq5_1 : (mk (2 + 2*X + X^2 + 2*X^4 + 2*X^6 + 2*X^7))^2=mk (1 + 2*X + X^3 + X^4 + 2*X^6 + 2*X^7) := by
  apply mk_pow_of_identity P _ _ (X^2 + X^3 + 2*X^5 + X^6) (1 + 2*X + 2*X^2 + 2*X^4 + X^5 + 2*X^6 + 3*X^7 + 4*X^8 + X^9 + X^10 + X^11 + X^12 + 2*X^13 + X^14); unfold P; ring
lemma mul5_1 : mk (1 + 2*X + X^3 + X^4 + 2*X^6 + 2*X^7)*mk (2 + 2*X + X^2 + 2*X^4 + 2*X^6 + 2*X^7)=mk (2 + 2*X + X^2 + X^5 + 2*X^6) := by
  apply mk_mul_of_identity P _ _ _ (2*X + X^2 + 2*X^3 + 2*X^5 + X^6) (- X^3 + X^4 - X^6 + 3*X^7 + 2*X^8 + X^10 + X^12 + 2*X^13 + X^14); unfold P; ring
lemma pow5_1_even : (mk (2 + 2*X + X^2 + 2*X^4 + 2*X^6 + 2*X^7))^2=mk (1 + 2*X + X^3 + X^4 + 2*X^6 + 2*X^7) := by change (mk (2 + 2*X + X^2 + 2*X^4 + 2*X^6 + 2*X^7))^(1*2)=mk (1 + 2*X + X^3 + X^4 + 2*X^6 + 2*X^7); rw [pow_mul,pow_one,sq5_1]
lemma pow5_1 : (mk (2 + 2*X + X^2 + 2*X^4 + 2*X^6 + 2*X^7))^3=mk (2 + 2*X + X^2 + X^5 + 2*X^6) := by change (mk (2 + 2*X + X^2 + 2*X^4 + 2*X^6 + 2*X^7))^(2+1)=mk (2 + 2*X + X^2 + X^5 + 2*X^6); rw [pow_succ,pow5_1_even,mul5_1]
lemma sq5_2 : (mk (2 + 2*X + X^2 + X^5 + 2*X^6))^2=mk (2*X^3 + X^4 + X^5 + X^7) := by
  apply mk_pow_of_identity P _ _ (2 + X^3 + X^4) (2*X + 2*X^2 - X^4 - X^5 + 3*X^6 + 3*X^7 - X^9 + X^11 + X^12); unfold P; ring
lemma pow5_2 : (mk (2 + 2*X + X^2 + 2*X^4 + 2*X^6 + 2*X^7))^6=mk (2*X^3 + X^4 + X^5 + X^7) := by change (mk (2 + 2*X + X^2 + 2*X^4 + 2*X^6 + 2*X^7))^(3*2)=mk (2*X^3 + X^4 + X^5 + X^7); rw [pow_mul,pow5_1,sq5_2]
lemma sq5_3 : (mk (2*X^3 + X^4 + X^5 + X^7))^2=mk (X^2 + 2*X^3 + 2*X^5 + X^6 + X^7) := by
  apply mk_pow_of_identity P _ _ (X^2 + X^4 + X^6) (- X^2 - X^3 - X^4 - X^5 + X^8 + X^10); unfold P; ring
lemma pow5_3 : (mk (2 + 2*X + X^2 + 2*X^4 + 2*X^6 + 2*X^7))^12=mk (X^2 + 2*X^3 + 2*X^5 + X^6 + X^7) := by change (mk (2 + 2*X + X^2 + 2*X^4 + 2*X^6 + 2*X^7))^(6*2)=mk (X^2 + 2*X^3 + 2*X^5 + X^6 + X^7); rw [pow_mul,pow5_2,sq5_3]
lemma sq5_4 : (mk (X^2 + 2*X^3 + 2*X^5 + X^6 + X^7))^2=mk (X + 2*X^2 + 2*X^3 + 2*X^4 + 2*X^5) := by
  apply mk_pow_of_identity P _ _ (X + X^4 + 2*X^5 + X^6) (- X - X^2 - X^3 - X^4 - X^5 - X^6 + 3*X^8 + X^9 + X^10 + X^12); unfold P; ring
lemma mul5_4 : mk (X + 2*X^2 + 2*X^3 + 2*X^4 + 2*X^5)*mk (2 + 2*X + X^2 + 2*X^4 + 2*X^6 + 2*X^7)=mk (2 + 2*X + 2*X^3 + 2*X^4 + 2*X^5 + X^7) := by
  apply mk_mul_of_identity P _ _ _ (2 + 2*X + X^2 + 2*X^3 + X^4) (- 2 - 2*X + X^4 + X^5 + X^6 + X^7 + X^8 + 2*X^9 + 2*X^10 + 2*X^11 + X^12); unfold P; ring
lemma pow5_4_even : (mk (2 + 2*X + X^2 + 2*X^4 + 2*X^6 + 2*X^7))^24=mk (X + 2*X^2 + 2*X^3 + 2*X^4 + 2*X^5) := by change (mk (2 + 2*X + X^2 + 2*X^4 + 2*X^6 + 2*X^7))^(12*2)=mk (X + 2*X^2 + 2*X^3 + 2*X^4 + 2*X^5); rw [pow_mul,pow5_3,sq5_4]
lemma pow5_4 : (mk (2 + 2*X + X^2 + 2*X^4 + 2*X^6 + 2*X^7))^25=mk (2 + 2*X + 2*X^3 + 2*X^4 + 2*X^5 + X^7) := by change (mk (2 + 2*X + X^2 + 2*X^4 + 2*X^6 + 2*X^7))^(24+1)=mk (2 + 2*X + 2*X^3 + 2*X^4 + 2*X^5 + X^7); rw [pow_succ,pow5_4_even,mul5_4]
lemma sq5_5 : (mk (2 + 2*X + 2*X^3 + 2*X^4 + 2*X^5 + X^7))^2=mk (1 + 2*X + 2*X^3 + 2*X^5 + X^6 + X^7) := by
  apply mk_pow_of_identity P _ _ (2*X^2 + 2*X^3 + X^6) (1 + 2*X + 4*X^4 + 4*X^5 + 3*X^6 + 2*X^7 + 3*X^8 + 2*X^9 + 2*X^10 + X^12); unfold P; ring
lemma mul5_5 : mk (1 + 2*X + 2*X^3 + 2*X^5 + X^6 + X^7)*mk (2 + 2*X + X^2 + 2*X^4 + 2*X^6 + 2*X^7)=mk (2 + 2*X^2 + X^3 + 2*X^6 + X^7) := by
  apply mk_mul_of_identity P _ _ _ (X^3 + X^4 + X^5 + 2*X^6) (2*X + X^2 + X^3 + X^4 + 2*X^5 + 4*X^7 + X^8 + 2*X^9 + X^10 + X^12 + X^13); unfold P; ring
lemma pow5_5_even : (mk (2 + 2*X + X^2 + 2*X^4 + 2*X^6 + 2*X^7))^50=mk (1 + 2*X + 2*X^3 + 2*X^5 + X^6 + X^7) := by change (mk (2 + 2*X + X^2 + 2*X^4 + 2*X^6 + 2*X^7))^(25*2)=mk (1 + 2*X + 2*X^3 + 2*X^5 + X^6 + X^7); rw [pow_mul,pow5_4,sq5_5]
lemma pow5_5 : (mk (2 + 2*X + X^2 + 2*X^4 + 2*X^6 + 2*X^7))^51=mk (2 + 2*X^2 + X^3 + 2*X^6 + X^7) := by change (mk (2 + 2*X + X^2 + 2*X^4 + 2*X^6 + 2*X^7))^(50+1)=mk (2 + 2*X^2 + X^3 + 2*X^6 + X^7); rw [pow_succ,pow5_5_even,mul5_5]
lemma sq5_6 : (mk (2 + 2*X^2 + X^3 + 2*X^6 + X^7))^2=mk (2 + X + 2*X^2 + 2*X^3 + X^4 + X^6) := by
  apply mk_pow_of_identity P _ _ (1 + 2*X + X^5 + X^6) (- 2*X + X^2 + X^4 + 2*X^8 + 2*X^9 - X^11 + X^12 + X^13); unfold P; ring
lemma pow5_6 : (mk (2 + 2*X + X^2 + 2*X^4 + 2*X^6 + 2*X^7))^102=mk (2 + X + 2*X^2 + 2*X^3 + X^4 + X^6) := by change (mk (2 + 2*X + X^2 + 2*X^4 + 2*X^6 + 2*X^7))^(51*2)=mk (2 + X + 2*X^2 + 2*X^3 + X^4 + X^6); rw [pow_mul,pow5_5,sq5_6]
lemma sq5_7 : (mk (2 + X + 2*X^2 + 2*X^3 + X^4 + X^6))^2=mk (2 + 2*X + X^2 + X^5 + 2*X^7) := by
  apply mk_pow_of_identity P _ _ (1 + 2*X + X^2 + X^4) (- X + X^2 + 3*X^3 + 3*X^4 + 2*X^5 + 2*X^6 + X^8); unfold P; ring
lemma mul5_7 : mk (2 + 2*X + X^2 + X^5 + 2*X^7)*mk (2 + 2*X + X^2 + 2*X^4 + 2*X^6 + 2*X^7)=mk (1 + X^2 + 2*X^6 + X^7) := by
  apply mk_mul_of_identity P _ _ _ (X + X^4 + X^5 + X^6) (1 + 2*X + 2*X^2 + X^3 + X^4 + X^5 + 3*X^7 + 3*X^8 + X^9 - X^10 + X^11 + X^13 + X^14); unfold P; ring
lemma pow5_7_even : (mk (2 + 2*X + X^2 + 2*X^4 + 2*X^6 + 2*X^7))^204=mk (2 + 2*X + X^2 + X^5 + 2*X^7) := by change (mk (2 + 2*X + X^2 + 2*X^4 + 2*X^6 + 2*X^7))^(102*2)=mk (2 + 2*X + X^2 + X^5 + 2*X^7); rw [pow_mul,pow5_6,sq5_7]
lemma pow5_7 : (mk (2 + 2*X + X^2 + 2*X^4 + 2*X^6 + 2*X^7))^205=mk (1 + X^2 + 2*X^6 + X^7) := by change (mk (2 + 2*X + X^2 + 2*X^4 + 2*X^6 + 2*X^7))^(204+1)=mk (1 + X^2 + 2*X^6 + X^7); rw [pow_succ,pow5_7_even,mul5_7]
lemma sq5_8 : (mk (1 + X^2 + 2*X^6 + X^7))^2=mk (2*X^2 + X^6 + 2*X^7) := by
  apply mk_pow_of_identity P _ _ (2 + 2*X + X^2 + X^5 + X^6) (- 1 - 2*X - 2*X^2 - X^3 - 2*X^5 - 2*X^6 - 2*X^7 - X^10 - X^11 + X^12 + X^13); unfold P; ring
lemma pow5_8 : (mk (2 + 2*X + X^2 + 2*X^4 + 2*X^6 + 2*X^7))^410=mk (2*X^2 + X^6 + 2*X^7) := by change (mk (2 + 2*X + X^2 + 2*X^4 + 2*X^6 + 2*X^7))^(205*2)=mk (2*X^2 + X^6 + 2*X^7); rw [pow_mul,pow5_7,sq5_8]
lemma sq5_9 : (mk (2*X^2 + X^6 + 2*X^7))^2=mk (2) := by
  apply mk_pow_of_identity P _ _ (2 + 2*X + X^2 + X^5 + X^6) (- 2 - 2*X - 2*X^2 - X^3 + X^4 - 2*X^5 - 3*X^6 - 2*X^7 + 2*X^9 - X^10 - X^11 + X^13 + X^14); unfold P; ring
lemma pow5_9 : (mk (2 + 2*X + X^2 + 2*X^4 + 2*X^6 + 2*X^7))^820=mk (2) := by change (mk (2 + 2*X + X^2 + 2*X^4 + 2*X^6 + 2*X^7))^(410*2)=mk (2); rw [pow_mul,pow5_8,sq5_9]
lemma sq6_1 : (mk (2*X^2 + X^3 + X^4 + 2*X^5 + X^6))^2=mk (2 + X + 2*X^3 + 2*X^4 + X^5 + 2*X^6) := by
  apply mk_pow_of_identity P _ _ (2 + 2*X^2 + X^3 + X^4) (- 2 - X - 2*X^2 - 2*X^3 - X^4 - X^5 + 2*X^7 + X^8 + X^9 + X^10 + X^11); unfold P; ring
lemma mul6_1 : mk (2 + X + 2*X^3 + 2*X^4 + X^5 + 2*X^6)*mk (2*X^2 + X^3 + X^4 + 2*X^5 + X^6)=mk (2*X^2 + 2*X^3 + 2*X^4 + 2*X^5 + 2*X^6 + 2*X^7) := by
  apply mk_mul_of_identity P _ _ _ (X^2 + 2*X^3 + 2*X^4) (- X^3 - 2*X^4 + X^5 + 2*X^6 + X^7 + 2*X^8 + X^9 + X^10 + X^11); unfold P; ring
lemma pow6_1_even : (mk (2*X^2 + X^3 + X^4 + 2*X^5 + X^6))^2=mk (2 + X + 2*X^3 + 2*X^4 + X^5 + 2*X^6) := by change (mk (2*X^2 + X^3 + X^4 + 2*X^5 + X^6))^(1*2)=mk (2 + X + 2*X^3 + 2*X^4 + X^5 + 2*X^6); rw [pow_mul,pow_one,sq6_1]
lemma pow6_1 : (mk (2*X^2 + X^3 + X^4 + 2*X^5 + X^6))^3=mk (2*X^2 + 2*X^3 + 2*X^4 + 2*X^5 + 2*X^6 + 2*X^7) := by change (mk (2*X^2 + X^3 + X^4 + 2*X^5 + X^6))^(2+1)=mk (2*X^2 + 2*X^3 + 2*X^4 + 2*X^5 + 2*X^6 + 2*X^7); rw [pow_succ,pow6_1_even,mul6_1]
lemma sq6_2 : (mk (2*X^2 + 2*X^3 + 2*X^4 + 2*X^5 + 2*X^6 + 2*X^7))^2=mk (2 + X^2 + 2*X^3 + X^4 + X^5 + X^7) := by
  apply mk_pow_of_identity P _ _ (2 + 2*X + 2*X^2 + 2*X^4 + 2*X^5 + X^6) (- 2 - 2*X - 3*X^2 - 2*X^3 - X^4 - X^5 + 2*X^7 + 5*X^8 + 6*X^9 + 4*X^10 + 4*X^11 + 3*X^12 + 2*X^13 + X^14); unfold P; ring
lemma pow6_2 : (mk (2*X^2 + X^3 + X^4 + 2*X^5 + X^6))^6=mk (2 + X^2 + 2*X^3 + X^4 + X^5 + X^7) := by change (mk (2*X^2 + X^3 + X^4 + 2*X^5 + X^6))^(3*2)=mk (2 + X^2 + 2*X^3 + X^4 + X^5 + X^7); rw [pow_mul,pow6_1,sq6_2]
lemma sq6_3 : (mk (2 + X^2 + 2*X^3 + X^4 + X^5 + X^7))^2=mk (1 + 2*X + 2*X^3 + 2*X^4 + X^5 + 2*X^6 + 2*X^7) := by
  apply mk_pow_of_identity P _ _ (2*X + X^2 + X^4 + X^6) (1 - 2*X + X^3 + 2*X^5 - X^6 + X^7 + X^8 + X^10); unfold P; ring
lemma pow6_3 : (mk (2*X^2 + X^3 + X^4 + 2*X^5 + X^6))^12=mk (1 + 2*X + 2*X^3 + 2*X^4 + X^5 + 2*X^6 + 2*X^7) := by change (mk (2*X^2 + X^3 + X^4 + 2*X^5 + X^6))^(6*2)=mk (1 + 2*X + 2*X^3 + 2*X^4 + X^5 + 2*X^6 + 2*X^7); rw [pow_mul,pow6_2,sq6_3]
lemma sq6_4 : (mk (1 + 2*X + 2*X^3 + 2*X^4 + X^5 + 2*X^6 + 2*X^7))^2=mk (X + X^3 + 2*X^4 + 2*X^5 + X^6) := by
  apply mk_pow_of_identity P _ _ (2 + 2*X + 2*X^3 + X^4 + 2*X^5 + X^6) (- 1 - X - X^3 + 2*X^4 - X^5 + 5*X^7 + 3*X^8 + 2*X^9 + 4*X^10 + 2*X^11 + 2*X^12 + 2*X^13 + X^14); unfold P; ring
lemma mul6_4 : mk (X + X^3 + 2*X^4 + 2*X^5 + X^6)*mk (2*X^2 + X^3 + X^4 + 2*X^5 + X^6)=mk (2*X + X^2 + X^3 + X^4 + X^5 + 2*X^6) := by
  apply mk_mul_of_identity P _ _ _ (2*X + X^3 + X^4) (- 2*X - X^2 - X^3 - X^4 + 2*X^7 + 2*X^8 + X^9 + 2*X^10 + X^11); unfold P; ring
lemma pow6_4_even : (mk (2*X^2 + X^3 + X^4 + 2*X^5 + X^6))^24=mk (X + X^3 + 2*X^4 + 2*X^5 + X^6) := by change (mk (2*X^2 + X^3 + X^4 + 2*X^5 + X^6))^(12*2)=mk (X + X^3 + 2*X^4 + 2*X^5 + X^6); rw [pow_mul,pow6_3,sq6_4]
lemma pow6_4 : (mk (2*X^2 + X^3 + X^4 + 2*X^5 + X^6))^25=mk (2*X + X^2 + X^3 + X^4 + X^5 + 2*X^6) := by change (mk (2*X^2 + X^3 + X^4 + 2*X^5 + X^6))^(24+1)=mk (2*X + X^2 + X^3 + X^4 + X^5 + 2*X^6); rw [pow_succ,pow6_4_even,mul6_4]
lemma sq6_5 : (mk (2*X + X^2 + X^3 + X^4 + X^5 + 2*X^6))^2=mk (1 + 2*X + X^2 + X^3 + X^4 + 2*X^5 + 2*X^6 + X^7) := by
  apply mk_pow_of_identity P _ _ (1 + X^2 + X^3 + X^4) (- 1 - X + X^6 + 3*X^7 + X^8 + X^9 + X^10 + X^11 + X^12); unfold P; ring
lemma mul6_5 : mk (1 + 2*X + X^2 + X^3 + X^4 + 2*X^5 + 2*X^6 + X^7)*mk (2*X^2 + X^3 + X^4 + 2*X^5 + X^6)=mk (2 + 2*X + X^2 + 2*X^3 + X^4 + X^7) := by
  apply mk_mul_of_identity P _ _ _ (2 + X + 2*X^2 + X^4 + X^5) (- 2 - 2*X - 2*X^2 + X^6 + X^7 + 2*X^8 + 2*X^9 + X^10 + 2*X^11 + X^12); unfold P; ring
lemma pow6_5_even : (mk (2*X^2 + X^3 + X^4 + 2*X^5 + X^6))^50=mk (1 + 2*X + X^2 + X^3 + X^4 + 2*X^5 + 2*X^6 + X^7) := by change (mk (2*X^2 + X^3 + X^4 + 2*X^5 + X^6))^(25*2)=mk (1 + 2*X + X^2 + X^3 + X^4 + 2*X^5 + 2*X^6 + X^7); rw [pow_mul,pow6_4,sq6_5]
lemma pow6_5 : (mk (2*X^2 + X^3 + X^4 + 2*X^5 + X^6))^51=mk (2 + 2*X + X^2 + 2*X^3 + X^4 + X^7) := by change (mk (2*X^2 + X^3 + X^4 + 2*X^5 + X^6))^(50+1)=mk (2 + 2*X + X^2 + 2*X^3 + X^4 + X^7); rw [pow_succ,pow6_5_even,mul6_5]
lemma sq6_6 : (mk (2 + 2*X + X^2 + 2*X^3 + X^4 + X^7))^2=mk (X + X^2 + X^4 + 2*X^5 + X^6 + 2*X^7) := by
  apply mk_pow_of_identity P _ _ (2 + X + 2*X^2 + 2*X^4 + X^6) (X + 3*X^3 + 2*X^4 - X^6 - X^9 - X^12); unfold P; ring
lemma pow6_6 : (mk (2*X^2 + X^3 + X^4 + 2*X^5 + X^6))^102=mk (X + X^2 + X^4 + 2*X^5 + X^6 + 2*X^7) := by change (mk (2*X^2 + X^3 + X^4 + 2*X^5 + X^6))^(51*2)=mk (X + X^2 + X^4 + 2*X^5 + X^6 + 2*X^7); rw [pow_mul,pow6_5,sq6_6]
lemma sq6_7 : (mk (X + X^2 + X^4 + 2*X^5 + X^6 + 2*X^7))^2=mk (2*X + X^2 + 2*X^4 + 2*X^5 + X^7) := by
  apply mk_pow_of_identity P _ _ (2*X + 2*X^2 + 2*X^3 + 2*X^4 + X^5 + X^6) (- 2*X - 2*X^2 - 2*X^3 - 3*X^4 - 2*X^5 - X^6 - X^7 + X^11 + 2*X^12 + X^13 + X^14); unfold P; ring
lemma mul6_7 : mk (2*X + X^2 + 2*X^4 + 2*X^5 + X^7)*mk (2*X^2 + X^3 + X^4 + 2*X^5 + X^6)=mk (1 + X + X^3 + X^4 + X^5 + X^6 + X^7) := by
  apply mk_mul_of_identity P _ _ _ (1 + 2*X + 2*X^3 + 2*X^4 + X^5) (- 1 - 2*X - X^2 - X^3 - X^4 - 2*X^5 + 2*X^7 + X^10); unfold P; ring
lemma pow6_7_even : (mk (2*X^2 + X^3 + X^4 + 2*X^5 + X^6))^204=mk (2*X + X^2 + 2*X^4 + 2*X^5 + X^7) := by change (mk (2*X^2 + X^3 + X^4 + 2*X^5 + X^6))^(102*2)=mk (2*X + X^2 + 2*X^4 + 2*X^5 + X^7); rw [pow_mul,pow6_6,sq6_7]
lemma pow6_7 : (mk (2*X^2 + X^3 + X^4 + 2*X^5 + X^6))^205=mk (1 + X + X^3 + X^4 + X^5 + X^6 + X^7) := by change (mk (2*X^2 + X^3 + X^4 + 2*X^5 + X^6))^(204+1)=mk (1 + X + X^3 + X^4 + X^5 + X^6 + X^7); rw [pow_succ,pow6_7_even,mul6_7]
lemma sq6_8 : (mk (1 + X + X^3 + X^4 + X^5 + X^6 + X^7))^2=mk (X^2 + X^4 + 2*X^7) := by
  apply mk_pow_of_identity P _ _ (2 + 2*X^2 + 2*X^4 + 2*X^5 + X^6) (- 1 - 2*X^2 - X^4 - 2*X^5 - X^6 - X^7 - X^10); unfold P; ring
lemma pow6_8 : (mk (2*X^2 + X^3 + X^4 + 2*X^5 + X^6))^410=mk (X^2 + X^4 + 2*X^7) := by change (mk (2*X^2 + X^3 + X^4 + 2*X^5 + X^6))^(205*2)=mk (X^2 + X^4 + 2*X^7); rw [pow_mul,pow6_7,sq6_8]
lemma sq6_9 : (mk (X^2 + X^4 + 2*X^7))^2=mk (1 + 2*X^2 + X^6 + 2*X^7) := by
  apply mk_pow_of_identity P _ _ (1 + X + X^2 + 2*X^3 + 2*X^4 + X^6) (- 1 - X - 2*X^2 - 2*X^3 - 2*X^4 - 2*X^5 - 2*X^6 - 2*X^7 - 2*X^8 - X^9 - X^10 - X^12 + X^14); unfold P; ring
lemma pow6_9 : (mk (2*X^2 + X^3 + X^4 + 2*X^5 + X^6))^820=mk (1 + 2*X^2 + X^6 + 2*X^7) := by change (mk (2*X^2 + X^3 + X^4 + 2*X^5 + X^6))^(410*2)=mk (1 + 2*X^2 + X^6 + 2*X^7); rw [pow_mul,pow6_8,sq6_9]
lemma sq7_1 : (mk (1 + 2*X^2 + X^3 + X^4 + 2*X^5 + X^6 + 2*X^7))^2=mk (2 + X + X^2 + 2*X^3 + X^7) := by
  apply mk_pow_of_identity P _ _ (1 + 2*X + 2*X^3 + 2*X^4 + X^5 + X^6) (- 1 - 2*X - 2*X^3 - X^6 + 3*X^7 + X^8 + 2*X^9 + 2*X^10 + X^11 + 2*X^12 + X^13 + X^14); unfold P; ring
lemma mul7_1 : mk (2 + X + X^2 + 2*X^3 + X^7)*mk (1 + 2*X^2 + X^3 + X^4 + 2*X^5 + X^6 + 2*X^7)=mk (X + X^3 + X^5 + 2*X^6) := by
  apply mk_mul_of_identity P _ _ _ (1 + X + 2*X^3 + X^5 + 2*X^6) (- X + X^2 + X^4 + X^5 - X^6 + 2*X^7 + X^9 + X^10 - 2*X^11); unfold P; ring
lemma pow7_1_even : (mk (1 + 2*X^2 + X^3 + X^4 + 2*X^5 + X^6 + 2*X^7))^2=mk (2 + X + X^2 + 2*X^3 + X^7) := by change (mk (1 + 2*X^2 + X^3 + X^4 + 2*X^5 + X^6 + 2*X^7))^(1*2)=mk (2 + X + X^2 + 2*X^3 + X^7); rw [pow_mul,pow_one,sq7_1]
lemma pow7_1 : (mk (1 + 2*X^2 + X^3 + X^4 + 2*X^5 + X^6 + 2*X^7))^3=mk (X + X^3 + X^5 + 2*X^6) := by change (mk (1 + 2*X^2 + X^3 + X^4 + 2*X^5 + X^6 + 2*X^7))^(2+1)=mk (X + X^3 + X^5 + 2*X^6); rw [pow_succ,pow7_1_even,mul7_1]
lemma sq7_2 : (mk (X + X^3 + X^5 + 2*X^6))^2=mk (X + 2*X^4 + X^5) := by
  apply mk_pow_of_identity P _ _ (X + X^3 + X^4) (- X - X^3 - X^4 - X^5 + X^7 + X^11 + X^12); unfold P; ring
lemma pow7_2 : (mk (1 + 2*X^2 + X^3 + X^4 + 2*X^5 + X^6 + 2*X^7))^6=mk (X + 2*X^4 + X^5) := by change (mk (1 + 2*X^2 + X^3 + X^4 + 2*X^5 + X^6 + 2*X^7))^(3*2)=mk (X + 2*X^4 + X^5); rw [pow_mul,pow7_1,sq7_2]
lemma sq7_3 : (mk (X + 2*X^4 + X^5))^2=mk (X + X^2 + X^3 + 2*X^4 + X^5) := by
  apply mk_pow_of_identity P _ _ (X + X^2) (- X - X^2 - X^3 - X^4 + X^5 - X^7 + X^8 + X^9); unfold P; ring
lemma pow7_3 : (mk (1 + 2*X^2 + X^3 + X^4 + 2*X^5 + X^6 + 2*X^7))^12=mk (X + X^2 + X^3 + 2*X^4 + X^5) := by change (mk (1 + 2*X^2 + X^3 + X^4 + 2*X^5 + X^6 + 2*X^7))^(6*2)=mk (X + X^2 + X^3 + 2*X^4 + X^5); rw [pow_mul,pow7_2,sq7_3]
lemma sq7_4 : (mk (X + X^2 + X^3 + 2*X^4 + X^5))^2=mk (2 + 2*X + 2*X^2 + 2*X^4 + 2*X^5) := by
  apply mk_pow_of_identity P _ _ (2 + X + X^2) (- 2 - 2*X - 2*X^2 + X^6 + X^7 + X^8 + X^9); unfold P; ring
lemma mul7_4 : mk (2 + 2*X + 2*X^2 + 2*X^4 + 2*X^5)*mk (1 + 2*X^2 + X^3 + X^4 + 2*X^5 + X^6 + 2*X^7)=mk (1 + 2*X + X^2 + 2*X^3 + 2*X^5 + 2*X^6 + X^7) := by
  apply mk_mul_of_identity P _ _ _ (2 + 2*X + 2*X^2 + X^4) (- 1 - 2*X - X^2 + 2*X^4 + X^5 + X^6 + 3*X^7 + 2*X^8 + 2*X^9 + X^10 + 2*X^11 + X^12); unfold P; ring
lemma pow7_4_even : (mk (1 + 2*X^2 + X^3 + X^4 + 2*X^5 + X^6 + 2*X^7))^24=mk (2 + 2*X + 2*X^2 + 2*X^4 + 2*X^5) := by change (mk (1 + 2*X^2 + X^3 + X^4 + 2*X^5 + X^6 + 2*X^7))^(12*2)=mk (2 + 2*X + 2*X^2 + 2*X^4 + 2*X^5); rw [pow_mul,pow7_3,sq7_4]
lemma pow7_4 : (mk (1 + 2*X^2 + X^3 + X^4 + 2*X^5 + X^6 + 2*X^7))^25=mk (1 + 2*X + X^2 + 2*X^3 + 2*X^5 + 2*X^6 + X^7) := by change (mk (1 + 2*X^2 + X^3 + X^4 + 2*X^5 + X^6 + 2*X^7))^(24+1)=mk (1 + 2*X + X^2 + 2*X^3 + 2*X^5 + 2*X^6 + X^7); rw [pow_succ,pow7_4_even,mul7_4]
lemma sq7_5 : (mk (1 + 2*X + X^2 + 2*X^3 + 2*X^5 + 2*X^6 + X^7))^2=mk (1 + X + 2*X^2 + 2*X^3 + 2*X^7) := by
  apply mk_pow_of_identity P _ _ (2*X^2 + 2*X^3 + X^4 + X^5 + X^6) (X + X^4 + X^5 + 4*X^6 + 2*X^7 + 3*X^8 + 2*X^9 + X^10 + X^11 + 2*X^12 + X^13); unfold P; ring
lemma mul7_5 : mk (1 + X + 2*X^2 + 2*X^3 + 2*X^7)*mk (1 + 2*X^2 + X^3 + X^4 + 2*X^5 + X^6 + 2*X^7)=mk (1 + X + X^3 + X^5 + X^7) := by
  apply mk_mul_of_identity P _ _ _ (2*X^2 + X^3 + 2*X^5 + X^6) (X^4 + X^5 + X^6 + X^7 + X^8 + 3*X^9 - X^11 + X^12 + X^14); unfold P; ring
lemma pow7_5_even : (mk (1 + 2*X^2 + X^3 + X^4 + 2*X^5 + X^6 + 2*X^7))^50=mk (1 + X + 2*X^2 + 2*X^3 + 2*X^7) := by change (mk (1 + 2*X^2 + X^3 + X^4 + 2*X^5 + X^6 + 2*X^7))^(25*2)=mk (1 + X + 2*X^2 + 2*X^3 + 2*X^7); rw [pow_mul,pow7_4,sq7_5]
lemma pow7_5 : (mk (1 + 2*X^2 + X^3 + X^4 + 2*X^5 + X^6 + 2*X^7))^51=mk (1 + X + X^3 + X^5 + X^7) := by change (mk (1 + 2*X^2 + X^3 + X^4 + 2*X^5 + X^6 + 2*X^7))^(50+1)=mk (1 + X + X^3 + X^5 + X^7); rw [pow_succ,pow7_5_even,mul7_5]
lemma sq7_6 : (mk (1 + X + X^3 + X^5 + X^7))^2=mk (X^2 + X^3 + 2*X^5 + X^6) := by
  apply mk_pow_of_identity P _ _ (2 + 2*X^2 + X^3 + X^4 + X^6) (- 1 - 2*X^2 - X^3 - X^4 - 2*X^5 - X^6 - X^7 - X^8 - X^9 - X^11); unfold P; ring
lemma pow7_6 : (mk (1 + 2*X^2 + X^3 + X^4 + 2*X^5 + X^6 + 2*X^7))^102=mk (X^2 + X^3 + 2*X^5 + X^6) := by change (mk (1 + 2*X^2 + X^3 + X^4 + 2*X^5 + X^6 + 2*X^7))^(51*2)=mk (X^2 + X^3 + 2*X^5 + X^6); rw [pow_mul,pow7_5,sq7_6]
lemma sq7_7 : (mk (X^2 + X^3 + 2*X^5 + X^6))^2=mk (1 + X + 2*X^3 + X^4 + X^5 + X^6 + 2*X^7) := by
  apply mk_pow_of_identity P _ _ (1 + 2*X + X^3 + X^4) (- 1 - 2*X - X^2 - 2*X^3 - X^4 - X^5 - 2*X^6 + X^8 - X^9 + X^10 + X^11); unfold P; ring
lemma mul7_7 : mk (1 + X + 2*X^3 + X^4 + X^5 + X^6 + 2*X^7)*mk (1 + 2*X^2 + X^3 + X^4 + 2*X^5 + X^6 + 2*X^7)=mk (2*X + 2*X^2 + X^3 + X^5 + X^7) := by
  apply mk_mul_of_identity P _ _ _ (2 + 2*X^2 + X^3 + X^5 + X^6) (- 1 - X - 2*X^2 + X^6 + X^7 + X^8 + 3*X^9 + 2*X^10 + X^11 + 2*X^12 + X^13 + X^14); unfold P; ring
lemma pow7_7_even : (mk (1 + 2*X^2 + X^3 + X^4 + 2*X^5 + X^6 + 2*X^7))^204=mk (1 + X + 2*X^3 + X^4 + X^5 + X^6 + 2*X^7) := by change (mk (1 + 2*X^2 + X^3 + X^4 + 2*X^5 + X^6 + 2*X^7))^(102*2)=mk (1 + X + 2*X^3 + X^4 + X^5 + X^6 + 2*X^7); rw [pow_mul,pow7_6,sq7_7]
lemma pow7_7 : (mk (1 + 2*X^2 + X^3 + X^4 + 2*X^5 + X^6 + 2*X^7))^205=mk (2*X + 2*X^2 + X^3 + X^5 + X^7) := by change (mk (1 + 2*X^2 + X^3 + X^4 + 2*X^5 + X^6 + 2*X^7))^(204+1)=mk (2*X + 2*X^2 + X^3 + X^5 + X^7); rw [pow_succ,pow7_7_even,mul7_7]
lemma sq7_8 : (mk (2*X + 2*X^2 + X^3 + X^5 + X^7))^2=mk (1 + X^2 + 2*X^6 + X^7) := by
  apply mk_pow_of_identity P _ _ (1 + X + 2*X^2 + X^3 + X^4 + X^6) (- 1 - X - X^2 + X^3 + X^4 - X^6 - X^7 - X^11); unfold P; ring
lemma pow7_8 : (mk (1 + 2*X^2 + X^3 + X^4 + 2*X^5 + X^6 + 2*X^7))^410=mk (1 + X^2 + 2*X^6 + X^7) := by change (mk (1 + 2*X^2 + X^3 + X^4 + 2*X^5 + X^6 + 2*X^7))^(205*2)=mk (1 + X^2 + 2*X^6 + X^7); rw [pow_mul,pow7_7,sq7_8]
lemma sq7_9 : (mk (1 + X^2 + 2*X^6 + X^7))^2=mk (2*X^2 + X^6 + 2*X^7) := by
  apply mk_pow_of_identity P _ _ (2 + 2*X + X^2 + X^5 + X^6) (- 1 - 2*X - 2*X^2 - X^3 - 2*X^5 - 2*X^6 - 2*X^7 - X^10 - X^11 + X^12 + X^13); unfold P; ring
lemma pow7_9 : (mk (1 + 2*X^2 + X^3 + X^4 + 2*X^5 + X^6 + 2*X^7))^820=mk (2*X^2 + X^6 + 2*X^7) := by change (mk (1 + 2*X^2 + X^3 + X^4 + 2*X^5 + X^6 + 2*X^7))^(410*2)=mk (2*X^2 + X^6 + 2*X^7); rw [pow_mul,pow7_8,sq7_9]
def Rpoly : Fin 8→R := ![(1 + X^2 + 2*X^6 + X^7),(1),(2 + X^2 + 2*X^6 + X^7),(X^2 + 2*X^6 + X^7),(2 + 2*X^2 + X^6 + 2*X^7),(2),(1 + 2*X^2 + X^6 + 2*X^7),(2*X^2 + X^6 + 2*X^7)]
def Rmat : Fin 8→Fin 8→ZMod 3 := ![![1,0,1,0,0,0,2,1],![1,0,0,0,0,0,0,0],![2,0,1,0,0,0,2,1],![0,0,1,0,0,0,2,1],![2,0,2,0,0,0,1,2],![2,0,0,0,0,0,0,0],![1,0,2,0,0,0,1,2],![0,0,2,0,0,0,1,2]]
lemma rdegree : ∀ i,(Rpoly i).natDegree<P.natDegree := by intro i; rw [P_degree]; fin_cases i <;> simp [Rpoly] <;> compute_degree!
lemma rcoeff : ∀ i (j:Fin 8),(Rpoly i).coeff j=Rmat i j := by intro i j; fin_cases i <;> fin_cases j <;> norm_num [Rpoly,Rmat,coeff_add,coeff_X_pow,coeff_X,coeff_one]
lemma label_inj : Function.Injective (fun i=>mk (Rpoly i)) := mk_labels_injective P P_monic 8 8 Rpoly rdegree Rmat rcoeff (by decide)
lemma power_label : ∀ i:Fin 8,(mk (Cpoly i))^820=mk (Rpoly i) := by
  intro i
  fin_cases i
  · exact pow0_9
  · exact pow1_9
  · exact pow2_9
  · exact pow3_9
  · exact pow4_9
  · exact pow5_9
  · exact pow6_9
  · exact pow7_9
lemma hc_cons : ∀ i:Fin 8, (mk (Cpoly i))=@Fin.cons 7 (fun _=>E) (mk (X^3 + X^4 + X^6 + X^7)) (fun i=>mk (bpoly i)) i := by intro i; fin_cases i <;> rfl
lemma hinj : Function.Injective (fun i:Fin 8=>(@Fin.cons 7 (fun _=>E) (mk (X^3 + X^4 + X^6 + X^7)) (fun i=>mk (bpoly i)) i)^(820)) := by
  intro i j h; apply label_inj; change mk (Rpoly i)=mk (Rpoly j); rw [←power_label i,←power_label j,hc_cons,hc_cons]; exact h
theorem case_partition {K F:Type*} [Field K] [Field F] [Algebra K F] [Fintype K] [Fintype F]
    [Module (ZMod 3) K] [Module (ZMod 3) F] [IsScalarTower (ZMod 3) K K] [IsScalarTower (ZMod 3) K F]
    (hK:Fintype.card K=3) (hF:Fintype.card F=6561) : hasProjectiveCircuitPartition K F 8 := by
  exact prime_witness_partition (K:=K) (F:=F) P P_irreducible hK (by norm_num [P_degree,hF]) 5 820 (by decide)
    (by norm_num [hF]) (by rw [hK]; decide) _ bindep _ zsum zne hinj
#print axioms case_partition
end Case8Q3K8
