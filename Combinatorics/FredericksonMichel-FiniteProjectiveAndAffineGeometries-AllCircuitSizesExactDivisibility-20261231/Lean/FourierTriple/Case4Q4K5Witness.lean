import Case4Q4K5
import LabelCert
import ExtensionWitness
open Polynomial CircuitCertificate ProjectiveTiling
open scoped BigOperators
set_option linter.unusedSimpArgs false
set_option linter.unusedTactic false
noncomputable section
namespace Case4Q4K5
local instance : Fact (Nat.Prime 2) := ⟨by decide⟩
local notation "R" => (ZMod 2)[X]
local notation "E" => AdjoinRoot P
local notation "mk" => AdjoinRoot.mk P
lemma P_monic : P.Monic := by unfold P; monicity!
def bpoly : Fin 4→R := ![(1),(1 + X + X^4 + X^7),(X^6),(1 + X + X^2 + X^6 + X^7)]
def Cpoly : Fin 5→R := ![(1 + X^2 + X^4),(1),(1 + X + X^4 + X^7),(X^6),(1 + X + X^2 + X^6 + X^7)]
def bmat : Fin 4→Fin 8→ZMod 2 := ![![1,0,0,0,0,0,0,0],![1,1,0,0,1,0,0,1],![0,0,0,0,0,0,1,0],![1,1,1,0,0,0,1,1]]
def Lmat : Fin 4→Fin 8→ZMod 2 := ![![1,1,0,0,0,0,0,0],![0,1,1,0,0,0,0,0],![0,0,1,0,0,0,1,0],![0,0,1,0,0,0,0,0]]
lemma bdegree : ∀ i,(bpoly i).natDegree<P.natDegree := by intro i; rw [P_degree]; fin_cases i <;> simp [bpoly] <;> compute_degree!
lemma bcoeff : ∀ i (j:Fin 8),(bpoly i).coeff j=bmat i j := by intro i j; fin_cases i <;> fin_cases j <;> norm_num [bpoly,bmat,coeff_add,coeff_X_pow,coeff_X,coeff_one]
lemma bleft : ∀ i j,(∑ l,Lmat i l*(bpoly j).coeff l)=if i=j then 1 else 0 := by
  simp_rw [bcoeff]
  decide
lemma bindep : LinearIndependent (ZMod 2) (fun i=>mk (bpoly i)) := linearIndependent_mk_of_left_inverse P P_monic 4 8 bpoly Lmat bdegree bleft
lemma zsum : mk (1 + X^2 + X^4)=-(∑ i:Fin 4,mk (bpoly i)) := by
  rw [eq_neg_iff_add_eq_zero]
  have h : ((1 + X^2 + X^4):R)+(∑ i:Fin 4,bpoly i)=(2:R)*(2 + X + X^2 + X^4 + X^6 + X^7) := by simp [bpoly,Fin.sum_univ_succ]; ring
  have hh := congrArg mk h
  have hp : (2:R)=0 := CharP.cast_eq_zero R 2
  rw [hp,zero_mul,map_zero] at hh
  simpa only [map_sum,map_add] using hh
lemma zne : mk (1 + X^2 + X^4)≠0 := by
  apply AdjoinRoot.mk_ne_zero_of_natDegree_lt P_monic
  · have h : ((1 + X^2 + X^4):R).natDegree=4 := by compute_degree!
    intro he; simp [he] at h
  · rw [P_degree]; compute_degree!
lemma sq0_1 : (mk (1 + X^2 + X^4))^2=mk (X^2 + X^3 + X^5 + X^7) := by
  apply mk_pow_of_identity P _ _ (1) (- X^3 + X^4 - X^5 + X^6 - X^7); unfold P; ring
lemma mul0_1 : mk (X^2 + X^3 + X^5 + X^7)*mk (1 + X^2 + X^4)=mk (X + X^3 + X^4 + X^5 + X^7) := by
  apply mk_mul_of_identity P _ _ _ (X + X^2 + X^3) (- X - X^3 - X^4 - X^5 - X^6 - X^8 - X^10); unfold P; ring
lemma pow0_1_even : (mk (1 + X^2 + X^4))^2=mk (X^2 + X^3 + X^5 + X^7) := by change (mk (1 + X^2 + X^4))^(1*2)=mk (X^2 + X^3 + X^5 + X^7); rw [pow_mul,pow_one,sq0_1]
lemma pow0_1 : (mk (1 + X^2 + X^4))^3=mk (X + X^3 + X^4 + X^5 + X^7) := by change (mk (1 + X^2 + X^4))^(2+1)=mk (X + X^3 + X^4 + X^5 + X^7); rw [pow_succ,pow0_1_even,mul0_1]
lemma sq0_2 : (mk (X + X^3 + X^4 + X^5 + X^7))^2=mk (X^7) := by
  apply mk_pow_of_identity P _ _ (X^2 + X^4 + X^5 + X^6) (- X^7 + X^8 - X^9 - X^13); unfold P; ring
lemma pow0_2 : (mk (1 + X^2 + X^4))^6=mk (X^7) := by change (mk (1 + X^2 + X^4))^(3*2)=mk (X^7); rw [pow_mul,pow0_1,sq0_2]
lemma sq0_3 : (mk (X^7))^2=mk (X + X^3 + X^6) := by
  apply mk_pow_of_identity P _ _ (X + X^4 + X^5 + X^6) (- X - X^3 - X^4 - X^5 - 2*X^6 - X^7 - 2*X^8 - 2*X^9 - X^10 - X^11 - X^12 - X^13); unfold P; ring
lemma pow0_3 : (mk (1 + X^2 + X^4))^12=mk (X + X^3 + X^6) := by change (mk (1 + X^2 + X^4))^(6*2)=mk (X + X^3 + X^6); rw [pow_mul,pow0_2,sq0_3]
lemma sq0_4 : (mk (X + X^3 + X^6))^2=mk (X^3 + X^7) := by
  apply mk_pow_of_identity P _ _ (X^2 + X^3 + X^4) (- X^3 - X^5 - X^6 - X^7 - X^8 - X^10 - X^11); unfold P; ring
lemma mul0_4 : mk (X^3 + X^7)*mk (1 + X^2 + X^4)=mk (1 + X^3 + X^7) := by
  apply mk_mul_of_identity P _ _ _ (1 + X^2 + X^3) (- 1 - X^2 - X^3 - X^4 - X^5 - X^6 - X^7 - X^8 - X^10); unfold P; ring
lemma pow0_4_even : (mk (1 + X^2 + X^4))^24=mk (X^3 + X^7) := by change (mk (1 + X^2 + X^4))^(12*2)=mk (X^3 + X^7); rw [pow_mul,pow0_3,sq0_4]
lemma pow0_4 : (mk (1 + X^2 + X^4))^25=mk (1 + X^3 + X^7) := by change (mk (1 + X^2 + X^4))^(24+1)=mk (1 + X^3 + X^7); rw [pow_succ,pow0_4_even,mul0_4]
lemma sq0_5 : (mk (1 + X^3 + X^7))^2=mk (1 + X + X^3) := by
  apply mk_pow_of_identity P _ _ (X + X^4 + X^5 + X^6) (- X - X^4 - X^5 - X^6 - 2*X^8 - 2*X^9 - X^11 - X^12 - X^13); unfold P; ring
lemma mul0_5 : mk (1 + X + X^3)*mk (1 + X^2 + X^4)=mk (1 + X + X^2 + X^4 + X^7) := by
  apply mk_mul_of_identity P _ _ _ 0 (X^3 + X^5); unfold P; ring
lemma pow0_5_even : (mk (1 + X^2 + X^4))^50=mk (1 + X + X^3) := by change (mk (1 + X^2 + X^4))^(25*2)=mk (1 + X + X^3); rw [pow_mul,pow0_4,sq0_5]
lemma pow0_5 : (mk (1 + X^2 + X^4))^51=mk (1 + X + X^2 + X^4 + X^7) := by change (mk (1 + X^2 + X^4))^(50+1)=mk (1 + X + X^2 + X^4 + X^7); rw [pow_succ,pow0_5_even,mul0_5]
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
lemma pow1_3 : (mk (1))^12=mk (1) := by change (mk (1))^(6*2)=mk (1); rw [pow_mul,pow1_2,sq1_3]
lemma sq1_4 : (mk (1))^2=mk (1) := by
  apply mk_pow_of_identity P _ _ 0 0; unfold P; ring
lemma mul1_4 : mk (1)*mk (1)=mk (1) := by
  apply mk_mul_of_identity P _ _ _ 0 0; unfold P; ring
lemma pow1_4_even : (mk (1))^24=mk (1) := by change (mk (1))^(12*2)=mk (1); rw [pow_mul,pow1_3,sq1_4]
lemma pow1_4 : (mk (1))^25=mk (1) := by change (mk (1))^(24+1)=mk (1); rw [pow_succ,pow1_4_even,mul1_4]
lemma sq1_5 : (mk (1))^2=mk (1) := by
  apply mk_pow_of_identity P _ _ 0 0; unfold P; ring
lemma mul1_5 : mk (1)*mk (1)=mk (1) := by
  apply mk_mul_of_identity P _ _ _ 0 0; unfold P; ring
lemma pow1_5_even : (mk (1))^50=mk (1) := by change (mk (1))^(25*2)=mk (1); rw [pow_mul,pow1_4,sq1_5]
lemma pow1_5 : (mk (1))^51=mk (1) := by change (mk (1))^(50+1)=mk (1); rw [pow_succ,pow1_5_even,mul1_5]
lemma sq2_1 : (mk (1 + X + X^4 + X^7))^2=mk (X + X^4 + X^5 + X^6 + X^7) := by
  apply mk_pow_of_identity P _ _ (1 + X + X^4 + X^5 + X^6) (- X^3 - X^4 - X^5 - 2*X^6 - X^7 - X^8 - 2*X^9 - X^10 - X^12 - X^13); unfold P; ring
lemma mul2_1 : mk (X + X^4 + X^5 + X^6 + X^7)*mk (1 + X + X^4 + X^7)=mk (X^2 + X^3 + X^4 + X^6 + X^7) := by
  apply mk_mul_of_identity P _ _ _ (X + X^4 + X^6) (- X^3 - X^4 + X^5 - X^6 - X^9); unfold P; ring
lemma pow2_1_even : (mk (1 + X + X^4 + X^7))^2=mk (X + X^4 + X^5 + X^6 + X^7) := by change (mk (1 + X + X^4 + X^7))^(1*2)=mk (X + X^4 + X^5 + X^6 + X^7); rw [pow_mul,pow_one,sq2_1]
lemma pow2_1 : (mk (1 + X + X^4 + X^7))^3=mk (X^2 + X^3 + X^4 + X^6 + X^7) := by change (mk (1 + X + X^4 + X^7))^(2+1)=mk (X^2 + X^3 + X^4 + X^6 + X^7); rw [pow_succ,pow2_1_even,mul2_1]
lemma sq2_2 : (mk (X^2 + X^3 + X^4 + X^6 + X^7))^2=mk (1 + X + X^3 + X^5 + X^6) := by
  apply mk_pow_of_identity P _ _ (1 + X + X^2 + X^3 + X^5 + X^6) (- 1 - X - X^2 - 2*X^3 - X^4 - 2*X^5 - X^6 - X^7 - X^8); unfold P; ring
lemma pow2_2 : (mk (1 + X + X^4 + X^7))^6=mk (1 + X + X^3 + X^5 + X^6) := by change (mk (1 + X + X^4 + X^7))^(3*2)=mk (1 + X + X^3 + X^5 + X^6); rw [pow_mul,pow2_1,sq2_2]
lemma sq2_3 : (mk (1 + X + X^3 + X^5 + X^6))^2=mk (X + X^3 + X^4 + X^5 + X^7) := by
  apply mk_pow_of_identity P _ _ (1 + X + X^3 + X^4) (- X^3 - X^4 - X^5 + X^6 - X^7 - X^8); unfold P; ring
lemma pow2_3 : (mk (1 + X + X^4 + X^7))^12=mk (X + X^3 + X^4 + X^5 + X^7) := by change (mk (1 + X + X^4 + X^7))^(6*2)=mk (X + X^3 + X^4 + X^5 + X^7); rw [pow_mul,pow2_2,sq2_3]
lemma sq2_4 : (mk (X + X^3 + X^4 + X^5 + X^7))^2=mk (X^7) := by
  apply mk_pow_of_identity P _ _ (X^2 + X^4 + X^5 + X^6) (- X^7 + X^8 - X^9 - X^13); unfold P; ring
lemma mul2_4 : mk (X^7)*mk (1 + X + X^4 + X^7)=mk (1 + X^4) := by
  apply mk_mul_of_identity P _ _ _ (1 + X^2 + X^3 + X^4 + X^5 + X^6) (- 1 - X^2 - X^3 - 2*X^4 - 2*X^5 - 2*X^6 - 2*X^7 - 2*X^8 - 2*X^9 - 2*X^10 - X^11 - X^12 - X^13); unfold P; ring
lemma pow2_4_even : (mk (1 + X + X^4 + X^7))^24=mk (X^7) := by change (mk (1 + X + X^4 + X^7))^(12*2)=mk (X^7); rw [pow_mul,pow2_3,sq2_4]
lemma pow2_4 : (mk (1 + X + X^4 + X^7))^25=mk (1 + X^4) := by change (mk (1 + X + X^4 + X^7))^(24+1)=mk (1 + X^4); rw [pow_succ,pow2_4_even,mul2_4]
lemma sq2_5 : (mk (1 + X^4))^2=mk (X^2 + X^3 + X^4 + X^5 + X^7) := by
  apply mk_pow_of_identity P _ _ (1) (- X^2 - X^3 - X^5 - X^7); unfold P; ring
lemma mul2_5 : mk (X^2 + X^3 + X^4 + X^5 + X^7)*mk (1 + X + X^4 + X^7)=mk (1 + X^4 + X^5 + X^7) := by
  apply mk_mul_of_identity P _ _ _ (1 + X^3 + X^5 + X^6) (- 1 - X^5 - X^7 - X^8 - X^10 - X^13); unfold P; ring
lemma pow2_5_even : (mk (1 + X + X^4 + X^7))^50=mk (X^2 + X^3 + X^4 + X^5 + X^7) := by change (mk (1 + X + X^4 + X^7))^(25*2)=mk (X^2 + X^3 + X^4 + X^5 + X^7); rw [pow_mul,pow2_4,sq2_5]
lemma pow2_5 : (mk (1 + X + X^4 + X^7))^51=mk (1 + X^4 + X^5 + X^7) := by change (mk (1 + X + X^4 + X^7))^(50+1)=mk (1 + X^4 + X^5 + X^7); rw [pow_succ,pow2_5_even,mul2_5]
lemma sq3_1 : (mk (X^6))^2=mk (X^2 + X^3 + X^6 + X^7) := by
  apply mk_pow_of_identity P _ _ (X^2 + X^3 + X^4) (- X^2 - X^3 - X^4 - X^5 - 2*X^6 - 2*X^7 - X^8 - X^9 - X^10 - X^11); unfold P; ring
lemma mul3_1 : mk (X^2 + X^3 + X^6 + X^7)*mk (X^6)=mk (1 + X + X^4 + X^7) := by
  apply mk_mul_of_identity P _ _ _ (1 + X + X^2 + X^5) (- 1 - X - X^2 - X^3 - 2*X^4 - 2*X^5 - X^6 - 2*X^7 - X^8 - X^9 - X^10); unfold P; ring
lemma pow3_1_even : (mk (X^6))^2=mk (X^2 + X^3 + X^6 + X^7) := by change (mk (X^6))^(1*2)=mk (X^2 + X^3 + X^6 + X^7); rw [pow_mul,pow_one,sq3_1]
lemma pow3_1 : (mk (X^6))^3=mk (1 + X + X^4 + X^7) := by change (mk (X^6))^(2+1)=mk (1 + X + X^4 + X^7); rw [pow_succ,pow3_1_even,mul3_1]
lemma sq3_2 : (mk (1 + X + X^4 + X^7))^2=mk (X + X^4 + X^5 + X^6 + X^7) := by
  apply mk_pow_of_identity P _ _ (1 + X + X^4 + X^5 + X^6) (- X^3 - X^4 - X^5 - 2*X^6 - X^7 - X^8 - 2*X^9 - X^10 - X^12 - X^13); unfold P; ring
lemma pow3_2 : (mk (X^6))^6=mk (X + X^4 + X^5 + X^6 + X^7) := by change (mk (X^6))^(3*2)=mk (X + X^4 + X^5 + X^6 + X^7); rw [pow_mul,pow3_1,sq3_2]
lemma sq3_3 : (mk (X + X^4 + X^5 + X^6 + X^7))^2=mk (X^2 + X^3) := by
  apply mk_pow_of_identity P _ _ (X^3 + X^5 + X^6) (- X^3 + X^11 + X^12); unfold P; ring
lemma pow3_3 : (mk (X^6))^12=mk (X^2 + X^3) := by change (mk (X^6))^(6*2)=mk (X^2 + X^3); rw [pow_mul,pow3_2,sq3_3]
lemma sq3_4 : (mk (X^2 + X^3))^2=mk (X^4 + X^6) := by
  apply mk_pow_of_identity P _ _ 0 (X^5); unfold P; ring
lemma mul3_4 : mk (X^4 + X^6)*mk (X^6)=mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7) := by
  apply mk_mul_of_identity P _ _ _ (1 + X + X^3 + X^4) (- 1 - X - X^2 - 2*X^3 - 2*X^4 - 2*X^5 - 2*X^6 - 2*X^7 - 2*X^8 - X^9 - X^11); unfold P; ring
lemma pow3_4_even : (mk (X^6))^24=mk (X^4 + X^6) := by change (mk (X^6))^(12*2)=mk (X^4 + X^6); rw [pow_mul,pow3_3,sq3_4]
lemma pow3_4 : (mk (X^6))^25=mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7) := by change (mk (X^6))^(24+1)=mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7); rw [pow_succ,pow3_4_even,mul3_4]
lemma sq3_5 : (mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7))^2=mk (1 + X^2 + X^3 + X^4 + X^6) := by
  apply mk_pow_of_identity P _ _ (X^3 + X^5 + X^6) (X + X^2 + X^3 + 2*X^4 + 2*X^5 + 2*X^6 + 3*X^7 + 2*X^8 + 2*X^9 + X^10 + X^11 + X^12); unfold P; ring
lemma mul3_5 : mk (1 + X^2 + X^3 + X^4 + X^6)*mk (X^6)=mk (1 + X^2 + X^6 + X^7) := by
  apply mk_mul_of_identity P _ _ _ (1 + X^3 + X^4) (- 1 - X^2 - X^3 - X^4 - X^5 - X^6 - 2*X^7 - X^8 - X^11); unfold P; ring
lemma pow3_5_even : (mk (X^6))^50=mk (1 + X^2 + X^3 + X^4 + X^6) := by change (mk (X^6))^(25*2)=mk (1 + X^2 + X^3 + X^4 + X^6); rw [pow_mul,pow3_4,sq3_5]
lemma pow3_5 : (mk (X^6))^51=mk (1 + X^2 + X^6 + X^7) := by change (mk (X^6))^(50+1)=mk (1 + X^2 + X^6 + X^7); rw [pow_succ,pow3_5_even,mul3_5]
lemma sq4_1 : (mk (1 + X + X^2 + X^6 + X^7))^2=mk (1 + X + X^4 + X^7) := by
  apply mk_pow_of_identity P _ _ (X + X^2 + X^3 + X^5 + X^6) (X^2 - X^4 - 2*X^5 - X^6 - X^9 - 2*X^10 - X^11); unfold P; ring
lemma mul4_1 : mk (1 + X + X^4 + X^7)*mk (1 + X + X^2 + X^6 + X^7)=mk (X^2 + X^6) := by
  apply mk_mul_of_identity P _ _ _ (1 + X^6) (X + X^7); unfold P; ring
lemma pow4_1_even : (mk (1 + X + X^2 + X^6 + X^7))^2=mk (1 + X + X^4 + X^7) := by change (mk (1 + X + X^2 + X^6 + X^7))^(1*2)=mk (1 + X + X^4 + X^7); rw [pow_mul,pow_one,sq4_1]
lemma pow4_1 : (mk (1 + X + X^2 + X^6 + X^7))^3=mk (X^2 + X^6) := by change (mk (1 + X + X^2 + X^6 + X^7))^(2+1)=mk (X^2 + X^6); rw [pow_succ,pow4_1_even,mul4_1]
lemma sq4_2 : (mk (X^2 + X^6))^2=mk (X^2 + X^3 + X^4 + X^6 + X^7) := by
  apply mk_pow_of_identity P _ _ (X^2 + X^3 + X^4) (- X^2 - X^3 - X^4 - X^5 - 2*X^6 - 2*X^7 - X^9 - X^10 - X^11); unfold P; ring
lemma pow4_2 : (mk (1 + X + X^2 + X^6 + X^7))^6=mk (X^2 + X^3 + X^4 + X^6 + X^7) := by change (mk (1 + X + X^2 + X^6 + X^7))^(3*2)=mk (X^2 + X^3 + X^4 + X^6 + X^7); rw [pow_mul,pow4_1,sq4_2]
lemma sq4_3 : (mk (X^2 + X^3 + X^4 + X^6 + X^7))^2=mk (1 + X + X^3 + X^5 + X^6) := by
  apply mk_pow_of_identity P _ _ (1 + X + X^2 + X^3 + X^5 + X^6) (- 1 - X - X^2 - 2*X^3 - X^4 - 2*X^5 - X^6 - X^7 - X^8); unfold P; ring
lemma pow4_3 : (mk (1 + X + X^2 + X^6 + X^7))^12=mk (1 + X + X^3 + X^5 + X^6) := by change (mk (1 + X + X^2 + X^6 + X^7))^(6*2)=mk (1 + X + X^3 + X^5 + X^6); rw [pow_mul,pow4_2,sq4_3]
lemma sq4_4 : (mk (1 + X + X^3 + X^5 + X^6))^2=mk (X + X^3 + X^4 + X^5 + X^7) := by
  apply mk_pow_of_identity P _ _ (1 + X + X^3 + X^4) (- X^3 - X^4 - X^5 + X^6 - X^7 - X^8); unfold P; ring
lemma mul4_4 : mk (X + X^3 + X^4 + X^5 + X^7)*mk (1 + X + X^2 + X^6 + X^7)=mk (1 + X^2) := by
  apply mk_mul_of_identity P _ _ _ (1 + X + X^2 + X^4 + X^6) (- 1 - X^2 - X^4 - X^6 - X^8 - X^9); unfold P; ring
lemma pow4_4_even : (mk (1 + X + X^2 + X^6 + X^7))^24=mk (X + X^3 + X^4 + X^5 + X^7) := by change (mk (1 + X + X^2 + X^6 + X^7))^(12*2)=mk (X + X^3 + X^4 + X^5 + X^7); rw [pow_mul,pow4_3,sq4_4]
lemma pow4_4 : (mk (1 + X + X^2 + X^6 + X^7))^25=mk (1 + X^2) := by change (mk (1 + X + X^2 + X^6 + X^7))^(24+1)=mk (1 + X^2); rw [pow_succ,pow4_4_even,mul4_4]
lemma sq4_5 : (mk (1 + X^2))^2=mk (1 + X^4) := by
  apply mk_pow_of_identity P _ _ 0 (X^2); unfold P; ring
lemma mul4_5 : mk (1 + X^4)*mk (1 + X + X^2 + X^6 + X^7)=mk (X + X^5 + X^6 + X^7) := by
  apply mk_mul_of_identity P _ _ _ (1 + X^3) (- X^3 - X^5 - X^7 - X^8); unfold P; ring
lemma pow4_5_even : (mk (1 + X + X^2 + X^6 + X^7))^50=mk (1 + X^4) := by change (mk (1 + X + X^2 + X^6 + X^7))^(25*2)=mk (1 + X^4); rw [pow_mul,pow4_4,sq4_5]
lemma pow4_5 : (mk (1 + X + X^2 + X^6 + X^7))^51=mk (X + X^5 + X^6 + X^7) := by change (mk (1 + X + X^2 + X^6 + X^7))^(50+1)=mk (X + X^5 + X^6 + X^7); rw [pow_succ,pow4_5_even,mul4_5]
def Rpoly : Fin 5→R := ![(1 + X + X^2 + X^4 + X^7),(1),(1 + X^4 + X^5 + X^7),(1 + X^2 + X^6 + X^7),(X + X^5 + X^6 + X^7)]
def Rmat : Fin 5→Fin 8→ZMod 2 := ![![1,1,1,0,1,0,0,1],![1,0,0,0,0,0,0,0],![1,0,0,0,1,1,0,1],![1,0,1,0,0,0,1,1],![0,1,0,0,0,1,1,1]]
lemma rdegree : ∀ i,(Rpoly i).natDegree<P.natDegree := by intro i; rw [P_degree]; fin_cases i <;> simp [Rpoly] <;> compute_degree!
lemma rcoeff : ∀ i (j:Fin 8),(Rpoly i).coeff j=Rmat i j := by intro i j; fin_cases i <;> fin_cases j <;> norm_num [Rpoly,Rmat,coeff_add,coeff_X_pow,coeff_X,coeff_one]
lemma label_inj : Function.Injective (fun i=>mk (Rpoly i)) := mk_labels_injective P P_monic 5 8 Rpoly rdegree Rmat rcoeff (by decide)
lemma power_label : ∀ i:Fin 5,(mk (Cpoly i))^51=mk (Rpoly i) := by
  intro i
  fin_cases i
  · exact pow0_5
  · exact pow1_5
  · exact pow2_5
  · exact pow3_5
  · exact pow4_5
lemma hc_cons : ∀ i:Fin 5, (mk (Cpoly i))=@Fin.cons 4 (fun _=>E) (mk (1 + X^2 + X^4)) (fun i=>mk (bpoly i)) i := by intro i; fin_cases i <;> rfl
lemma hinj : Function.Injective (fun i:Fin 5=>(@Fin.cons 4 (fun _=>E) (mk (1 + X^2 + X^4)) (fun i=>mk (bpoly i)) i)^(51)) := by
  intro i j h; apply label_inj; change mk (Rpoly i)=mk (Rpoly j); rw [←power_label i,←power_label j,hc_cons,hc_cons]; exact h
def beta : E := mk (X + X^2 + X^5)
def pp : Fin 8→R := ![(1),(X + X^2 + X^5),(1 + X + X^4 + X^7),(1 + X + X^3 + X^4 + X^5 + X^6),(X^6),(1 + X + X^3 + X^4 + X^6),(1 + X + X^2 + X^6 + X^7),(1 + X + X^2 + X^3 + X^4)]
def ppMat : Fin 8→Fin 8→ZMod 2 := ![![1,0,0,0,0,0,0,0],![0,1,1,0,0,1,0,0],![1,1,0,0,1,0,0,1],![1,1,0,1,1,1,1,0],![0,0,0,0,0,0,1,0],![1,1,0,1,1,0,1,0],![1,1,1,0,0,0,1,1],![1,1,1,1,1,0,0,0]]
def ppInv : Fin 8→Fin 8→ZMod 2 := ![![1,0,0,1,0,0,0,1],![0,1,0,1,0,0,0,1],![0,0,0,1,1,0,0,0],![0,1,0,1,0,1,0,1],![0,1,1,0,0,0,1,1],![0,0,1,0,1,1,0,1],![0,0,0,1,1,0,0,1],![0,1,1,0,1,0,0,0]]
lemma ppdegree : ∀ i,(pp i).natDegree<P.natDegree := by intro i; rw [P_degree]; fin_cases i <;> simp [pp] <;> compute_degree!
lemma ppcoeff : ∀ i (j:Fin 8),(pp i).coeff j=ppMat i j := by intro i j; fin_cases i <;> fin_cases j <;> norm_num [pp,ppMat,coeff_add,coeff_X_pow,coeff_X,coeff_one]
lemma ppleft : ∀ i j,(∑ l,ppInv i l*(pp j).coeff l)=if i=j then 1 else 0 := by simp_rw [ppcoeff]; decide
lemma ppindep : LinearIndependent (ZMod 2) (fun i=>mk (pp i)) := linearIndependent_mk_of_left_inverse P P_monic 8 8 pp ppInv ppdegree ppleft
lemma prod_eq (i:Fin 4) (j:Fin 2) : mk (pp (finProdFinEquiv (i,j)))=mk (bpoly i)*beta^(j:ℕ) := by
  fin_cases i <;> fin_cases j
  · simp [finProdFinEquiv, pp,bpoly]
  · change mk (X + X^2 + X^5)=mk (1)*(mk (X + X^2 + X^5))^1
    rw [pow_one]; symm; apply mk_mul_of_identity P _ _ _ 0 0; unfold P; ring
  · simp [finProdFinEquiv, pp,bpoly]
  · change mk (1 + X + X^3 + X^4 + X^5 + X^6)=mk (1 + X + X^4 + X^7)*(mk (X + X^2 + X^5))^1
    rw [pow_one]; symm; apply mk_mul_of_identity P _ _ _ (1 + X^2 + X^3 + X^4) (- 1 - X^3 - 2*X^4 - X^5 - X^6 - 2*X^7 - X^8 - X^10 - X^11); unfold P; ring
  · simp [finProdFinEquiv, pp,bpoly]
  · change mk (1 + X + X^3 + X^4 + X^6)=mk (X^6)*(mk (X + X^2 + X^5))^1
    rw [pow_one]; symm; apply mk_mul_of_identity P _ _ _ (1 + X + X^2 + X^3) (- 1 - X - X^2 - 2*X^3 - 2*X^4 - 2*X^5 - 2*X^6 - X^7 - X^8 - X^9 - X^10); unfold P; ring
  · simp [finProdFinEquiv, pp,bpoly]
  · change mk (1 + X + X^2 + X^3 + X^4)=mk (1 + X + X^2 + X^6 + X^7)*(mk (X + X^2 + X^5))^1
    rw [pow_one]; symm; apply mk_mul_of_identity P _ _ _ (1 + X^4) (- 1 - X^4); unfold P; ring
lemma beta_fixed : beta^4=beta := by unfold beta; apply mk_pow_of_identity P _ _ (X + X^2 + X^3 + X^4 + X^7 + X^10 + X^11 + X^12) (- X - X^2 - X^3 - X^4 + X^6 + X^8 + 4*X^9 + 4*X^10 + X^12 + 5*X^13 + X^14 - 2*X^15 + X^16 + X^17 - X^18 - X^19); unfold P; ring
lemma prod_indep : LinearIndependent (ZMod 2) (fun ij:Fin 4×Fin 2=>mk (bpoly ij.1)*beta^(ij.2:ℕ)) := by
  convert ppindep.comp (fun ij:Fin 4×Fin 2=>finProdFinEquiv ij) (finProdFinEquiv : Fin 4×Fin 2 ≃ Fin (4*2)).injective using 1
  ext ij; exact (prod_eq ij.1 ij.2).symm
lemma hbnonzero : ∀ i:Fin 4,mk (bpoly i)≠0 := bindep.ne_zero
theorem case_partition {K F:Type*} [Field K] [Field F] [Algebra K F] [Fintype K] [Fintype F]
    [Module (ZMod 2) K] [Module (ZMod 2) F] [IsScalarTower (ZMod 2) K K] [IsScalarTower (ZMod 2) K F]
    (hK:Fintype.card K=4) (hF:Fintype.card F=256) : hasProjectiveCircuitPartition K F 5 := by
  exact extension_witness_partition (K:=K) (F:=F) P P_irreducible 2 (by decide) hK (by norm_num [P_degree,hF]) 2 51 (by decide)
    (by norm_num [hF]) (by rw [hK]; decide) _ hbnonzero beta (by rw [hK]; exact beta_fixed) prod_indep _ zsum zne hinj
#print axioms case_partition
end Case4Q4K5
