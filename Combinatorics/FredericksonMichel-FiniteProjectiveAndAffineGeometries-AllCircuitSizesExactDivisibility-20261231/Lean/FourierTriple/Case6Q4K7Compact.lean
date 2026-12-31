import Case6Q4K7
import LabelCert
import RowPoly
import PrimeLabels
import NineLabels
import ExtensionWitness
open Polynomial CircuitCertificate ProjectiveTiling
open scoped BigOperators
set_option linter.unusedSimpArgs false
set_option linter.unusedTactic false
set_option linter.unnecessarySeqFocus false
noncomputable section
namespace Case6Q4K7
local instance : Fact (Nat.Prime 2) := ⟨by decide⟩
local notation "R" => (ZMod 2)[X]
local notation "E" => AdjoinRoot P
local notation "mk" => AdjoinRoot.mk P
lemma P_monic : P.Monic := by unfold P; monicity!
def bpoly : Fin 6→R := ![(X^7),(X),(X^2),(X^3),(X^4),(X^5)]
def bmat : Fin 6→Fin 12→ZMod 2 := ![![0,0,0,0,0,0,0,1,0,0,0,0],![0,1,0,0,0,0,0,0,0,0,0,0],![0,0,1,0,0,0,0,0,0,0,0,0],![0,0,0,1,0,0,0,0,0,0,0,0],![0,0,0,0,1,0,0,0,0,0,0,0],![0,0,0,0,0,1,0,0,0,0,0,0]]
def Lmat : Fin 6→Fin 12→ZMod 2 := ![![0,0,0,0,0,0,0,1,0,0,0,0],![0,1,0,0,0,0,0,0,0,0,0,0],![0,0,1,0,0,0,0,0,0,0,0,0],![0,0,0,1,0,0,0,0,0,0,0,0],![0,0,0,0,1,0,0,0,0,0,0,0],![0,0,0,0,0,1,0,0,0,0,0,0]]
lemma bpoly_row (i:Fin 6) : bpoly i=rowPoly (bmat i) := by
  fin_cases i <;> simp [bpoly,bmat,rowPoly,Fin.sum_univ_succ,←C_mul_X_pow_eq_monomial]
lemma bdegree : ∀ i,(bpoly i).natDegree<P.natDegree := by intro i; rw [bpoly_row,P_degree]; exact rowPoly_natDegree_lt _ (by decide)
lemma bcoeff : ∀ i (j:Fin 12),(bpoly i).coeff j=bmat i j := by intro i j; rw [bpoly_row,rowPoly_coeff]
lemma bleft : ∀ i j,(∑ l,Lmat i l*(bpoly j).coeff l)=if i=j then 1 else 0 := by simp_rw [bcoeff]; decide
lemma bindep : LinearIndependent (ZMod 2) (fun i=>mk (bpoly i)) := linearIndependent_mk_of_left_inverse P P_monic 6 12 bpoly Lmat bdegree bleft
lemma zsum : mk (X + X^2 + X^3 + X^4 + X^5 + X^7)=-(∑ i:Fin 6,mk (bpoly i)) := by
  rw [eq_neg_iff_add_eq_zero]
  have h : ((X + X^2 + X^3 + X^4 + X^5 + X^7):R)+(∑ i:Fin 6,bpoly i)=(2:R)*(X + X^2 + X^3 + X^4 + X^5 + X^7) := by simp [bpoly,Fin.sum_univ_succ]; ring
  have hh := congrArg mk h
  have hp : (2:R)=0 := CharP.cast_eq_zero R 2
  rw [hp,zero_mul,map_zero] at hh
  simpa only [map_sum,map_add] using hh
lemma zne : mk (X + X^2 + X^3 + X^4 + X^5 + X^7)≠0 := by
  apply AdjoinRoot.mk_ne_zero_of_natDegree_lt P_monic
  · have h:((X + X^2 + X^3 + X^4 + X^5 + X^7):R).natDegree=7 := by compute_degree!
    intro hz; simp [hz] at h
  · rw [P_degree]; compute_degree!
lemma rne : mk (1 + X^6 + X^8 + X^11)≠0 := by
  apply AdjoinRoot.mk_ne_zero_of_natDegree_lt P_monic
  · have h:((1 + X^6 + X^8 + X^11):R).natDegree=11 := by compute_degree!
    intro hz; simp [hz] at h
  · rw [P_degree]; compute_degree!
lemma rneone : mk (1 + X^6 + X^8 + X^11)≠1 := by
  rw [←map_one (AdjoinRoot.mk P)]
  intro h
  have hh : mk ((1 + X^6 + X^8 + X^11)-1)=0 := by rw [map_sub,h,sub_self]
  apply AdjoinRoot.mk_ne_zero_of_natDegree_lt P_monic _ _ hh
  · have hdeg:(((1 + X^6 + X^8 + X^11):R)-1).natDegree=11 := by compute_degree!
    intro hz; simp [hz] at hdeg
  · rw [P_degree]; compute_degree!
lemma g_sq1 : (mk (X))^2=mk (X^2) := by
  apply mk_pow_of_identity P _ _ 0 0; unfold P; ring
lemma g_pow1 : (mk (X))^2=mk (X^2) := by change (mk (X))^(1*2)=mk (X^2); rw [pow_mul,pow_one,g_sq1]
lemma g_sq2 : (mk (X^2))^2=mk (X^4) := by
  apply mk_pow_of_identity P _ _ 0 0; unfold P; ring
lemma g_pow2 : (mk (X))^4=mk (X^4) := by change (mk (X))^(2*2)=mk (X^4); rw [pow_mul,g_pow1,g_sq2]
lemma g_sq3 : (mk (X^4))^2=mk (X^8) := by
  apply mk_pow_of_identity P _ _ 0 0; unfold P; ring
lemma g_mul3 : mk (X^8)*mk (X)=mk (X^9) := by
  apply mk_mul_of_identity P _ _ _ 0 0; unfold P; ring
lemma g_pow3_even : (mk (X))^8=mk (X^8) := by change (mk (X))^(4*2)=mk (X^8); rw [pow_mul,g_pow2,g_sq3]
lemma g_pow3 : (mk (X))^9=mk (X^9) := by change (mk (X))^(8+1)=mk (X^9); rw [pow_succ,g_pow3_even,g_mul3]
lemma g_sq4 : (mk (X^9))^2=mk (1 + X^2 + X^3 + X^4 + X^5 + X^8 + X^10) := by
  apply mk_pow_of_identity P _ _ (1 + X^3 + X^5 + X^6) (- 1 - X^2 - X^3 - X^4 - 2*X^5 - X^6 - X^7 - 2*X^8 - X^9 - 2*X^10 - 2*X^11 - X^12 - X^13 - X^14 - X^15 - X^16 - X^17); unfold P; ring
lemma g_pow4 : (mk (X))^18=mk (1 + X^2 + X^3 + X^4 + X^5 + X^8 + X^10) := by change (mk (X))^(9*2)=mk (1 + X^2 + X^3 + X^4 + X^5 + X^8 + X^10); rw [pow_mul,g_pow3,g_sq4]
lemma g_sq5 : (mk (1 + X^2 + X^3 + X^4 + X^5 + X^8 + X^10))^2=mk (X + X^6 + X^7 + X^9 + X^11) := by
  apply mk_pow_of_identity P _ _ (1 + X + X^2 + X^3 + X^4 + X^5 + X^7 + X^8) (- X - X^6 - X^7 - 2*X^9 - 2*X^11 - X^12 - X^13 - X^14 - X^15 - X^16 - X^17 - X^19); unfold P; ring
lemma g_pow5 : (mk (X))^36=mk (X + X^6 + X^7 + X^9 + X^11) := by change (mk (X))^(18*2)=mk (X + X^6 + X^7 + X^9 + X^11); rw [pow_mul,g_pow4,g_sq5]
lemma g_sq6 : (mk (X + X^6 + X^7 + X^9 + X^11))^2=mk (1 + X^3 + X^5 + X^6 + X^7 + X^9 + X^10) := by
  apply mk_pow_of_identity P _ _ (1 + X^3 + X^4 + X^5 + X^6 + X^7 + X^9 + X^10) (- 1 - X^3 - X^4 - 2*X^5 - 2*X^6 - X^7 - X^8 - 3*X^9 - 2*X^10 - 3*X^11 - X^12 - X^13 - 2*X^14 - 2*X^15 - X^16 - X^17 - X^19 - X^21); unfold P; ring
lemma g_mul6 : mk (1 + X^3 + X^5 + X^6 + X^7 + X^9 + X^10)*mk (X)=mk (X + X^4 + X^6 + X^7 + X^8 + X^10 + X^11) := by
  apply mk_mul_of_identity P _ _ _ 0 0; unfold P; ring
lemma g_pow6_even : (mk (X))^72=mk (1 + X^3 + X^5 + X^6 + X^7 + X^9 + X^10) := by change (mk (X))^(36*2)=mk (1 + X^3 + X^5 + X^6 + X^7 + X^9 + X^10); rw [pow_mul,g_pow5,g_sq6]
lemma g_pow6 : (mk (X))^73=mk (X + X^4 + X^6 + X^7 + X^8 + X^10 + X^11) := by change (mk (X))^(72+1)=mk (X + X^4 + X^6 + X^7 + X^8 + X^10 + X^11); rw [pow_succ,g_pow6_even,g_mul6]
lemma g_sq7 : (mk (X + X^4 + X^6 + X^7 + X^8 + X^10 + X^11))^2=mk (1 + X + X^2 + X^6 + X^8 + X^10 + X^11) := by
  apply mk_pow_of_identity P _ _ (1 + X + X^2 + X^3 + X^5 + X^8 + X^9 + X^10) (- 1 - X - X^2 - X^3 - X^4 - X^5 - 2*X^6 - X^7 - X^8 - X^9 - 2*X^10 - X^11 - 2*X^13 + X^17 + X^18 - X^20); unfold P; ring
lemma g_pow7 : (mk (X))^146=mk (1 + X + X^2 + X^6 + X^8 + X^10 + X^11) := by change (mk (X))^(73*2)=mk (1 + X + X^2 + X^6 + X^8 + X^10 + X^11); rw [pow_mul,g_pow6,g_sq7]
lemma g_sq8 : (mk (1 + X + X^2 + X^6 + X^8 + X^10 + X^11))^2=mk (X^3 + X^5 + X^6 + X^8 + X^9) := by
  apply mk_pow_of_identity P _ _ (1 + X^3 + X^5 + X^8 + X^9 + X^10) (X + X^2 - 2*X^5 - X^9 + X^12 - X^13 - X^14 - 2*X^15 - X^20); unfold P; ring
lemma g_pow8 : (mk (X))^292=mk (X^3 + X^5 + X^6 + X^8 + X^9) := by change (mk (X))^(146*2)=mk (X^3 + X^5 + X^6 + X^8 + X^9); rw [pow_mul,g_pow7,g_sq8]
lemma g_sq9 : (mk (X^3 + X^5 + X^6 + X^8 + X^9))^2=mk (X + X^3 + X^4 + X^9 + X^11) := by
  apply mk_pow_of_identity P _ _ (X + X^4 + X^5 + X^6) (- X - X^3 - X^4 - X^5 - X^6 - X^7 - X^9 - X^10 + X^14 - X^16); unfold P; ring
lemma g_mul9 : mk (X + X^3 + X^4 + X^9 + X^11)*mk (X)=mk (1 + X^6 + X^8 + X^11) := by
  apply mk_mul_of_identity P _ _ _ (1) (- 1 - X^6 - X^8 - X^11); unfold P; ring
lemma g_pow9_even : (mk (X))^584=mk (X + X^3 + X^4 + X^9 + X^11) := by change (mk (X))^(292*2)=mk (X + X^3 + X^4 + X^9 + X^11); rw [pow_mul,g_pow8,g_sq9]
lemma g_pow9 : (mk (X))^585=mk (1 + X^6 + X^8 + X^11) := by change (mk (X))^(584+1)=mk (1 + X^6 + X^8 + X^11); rw [pow_succ,g_pow9_even,g_mul9]
lemma g_final : (mk (X))^585=mk (1 + X^6 + X^8 + X^11) := g_pow9
lemma z_sq1 : (mk (X + X^2 + X^3 + X^4 + X^5 + X^7))^2=mk (X + X^3 + X^5 + X^6 + X^9 + X^11) := by
  apply mk_pow_of_identity P _ _ (X + X^2) (- X + X^4 + X^5 + X^6 + X^7 + 2*X^8 + X^9 + X^10 - X^13); unfold P; ring
lemma z_pow1 : (mk (X + X^2 + X^3 + X^4 + X^5 + X^7))^2=mk (X + X^3 + X^5 + X^6 + X^9 + X^11) := by change (mk (X + X^2 + X^3 + X^4 + X^5 + X^7))^(1*2)=mk (X + X^3 + X^5 + X^6 + X^9 + X^11); rw [pow_mul,pow_one,z_sq1]
lemma z_sq2 : (mk (X + X^3 + X^5 + X^6 + X^9 + X^11))^2=mk (1 + X + X^2 + X^4 + X^7 + X^8 + X^10 + X^11) := by
  apply mk_pow_of_identity P _ _ (1 + X + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^9 + X^10) (- 1 - X - X^2 - X^3 - X^4 - 2*X^5 - X^6 - 2*X^7 - 2*X^8 - 2*X^9 - 2*X^10 - 3*X^11 - X^12 - 3*X^13 - X^14 - 2*X^15 - X^16 - X^17 - X^18 - X^19 - X^21); unfold P; ring
lemma z_pow2 : (mk (X + X^2 + X^3 + X^4 + X^5 + X^7))^4=mk (1 + X + X^2 + X^4 + X^7 + X^8 + X^10 + X^11) := by change (mk (X + X^2 + X^3 + X^4 + X^5 + X^7))^(2*2)=mk (1 + X + X^2 + X^4 + X^7 + X^8 + X^10 + X^11); rw [pow_mul,z_pow1,z_sq2]
lemma z_sq3 : (mk (1 + X + X^2 + X^4 + X^7 + X^8 + X^10 + X^11))^2=mk (1 + X + X^5) := by
  apply mk_pow_of_identity P _ _ (X + X^2 + X^3 + X^5 + X^8 + X^9 + X^10) (X^2 + X^4 - X^5 - X^7 + X^8 + X^11 + X^12 - 2*X^13 - X^14 - X^16 + X^18 - X^20); unfold P; ring
lemma z_mul3 : mk (1 + X + X^5)*mk (X + X^2 + X^3 + X^4 + X^5 + X^7)=mk (1 + X + X^2 + X^4 + X^5 + X^6 + X^8 + X^9 + X^11) := by
  apply mk_mul_of_identity P _ _ _ (1) (- 1 + X^3 + X^7 - X^11); unfold P; ring
lemma z_pow3_even : (mk (X + X^2 + X^3 + X^4 + X^5 + X^7))^8=mk (1 + X + X^5) := by change (mk (X + X^2 + X^3 + X^4 + X^5 + X^7))^(4*2)=mk (1 + X + X^5); rw [pow_mul,z_pow2,z_sq3]
lemma z_pow3 : (mk (X + X^2 + X^3 + X^4 + X^5 + X^7))^9=mk (1 + X + X^2 + X^4 + X^5 + X^6 + X^8 + X^9 + X^11) := by change (mk (X + X^2 + X^3 + X^4 + X^5 + X^7))^(8+1)=mk (1 + X + X^2 + X^4 + X^5 + X^6 + X^8 + X^9 + X^11); rw [pow_succ,z_pow3_even,z_mul3]
lemma z_sq4 : (mk (1 + X + X^2 + X^4 + X^5 + X^6 + X^8 + X^9 + X^11))^2=mk (X^2 + X^4 + X^6 + X^7 + X^9 + X^11) := by
  apply mk_pow_of_identity P _ _ (1 + X^2 + X^5 + X^6 + X^7 + X^9 + X^10) (X + X^3 + X^5 + X^6 + X^8 + X^9 + X^10 + X^13 - X^18 - X^21); unfold P; ring
lemma z_pow4 : (mk (X + X^2 + X^3 + X^4 + X^5 + X^7))^18=mk (X^2 + X^4 + X^6 + X^7 + X^9 + X^11) := by change (mk (X + X^2 + X^3 + X^4 + X^5 + X^7))^(9*2)=mk (X^2 + X^4 + X^6 + X^7 + X^9 + X^11); rw [pow_mul,z_pow3,z_sq4]
lemma z_sq5 : (mk (X^2 + X^4 + X^6 + X^7 + X^9 + X^11))^2=mk (1 + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10) := by
  apply mk_pow_of_identity P _ _ (1 + X^3 + X^4 + X^5 + X^6 + X^7 + X^9 + X^10) (- 1 - X^2 - X^3 - X^4 - 2*X^5 - X^6 - 2*X^7 - X^8 - 2*X^9 - 2*X^10 - X^11 - 2*X^12 + X^13 - 2*X^14 - X^15 - X^16 - X^17 - X^19 - X^21); unfold P; ring
lemma z_pow5 : (mk (X + X^2 + X^3 + X^4 + X^5 + X^7))^36=mk (1 + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10) := by change (mk (X + X^2 + X^3 + X^4 + X^5 + X^7))^(18*2)=mk (1 + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10); rw [pow_mul,z_pow4,z_sq5]
lemma z_sq6 : (mk (1 + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9 + X^10))^2=mk (X^2 + X^4 + X^5 + X^7 + X^8 + X^10 + X^11) := by
  apply mk_pow_of_identity P _ _ (1 + X^4 + X^6 + X^7 + X^8) (X^3 + X^5 + X^6 + 2*X^7 + X^8 + 3*X^9 + 2*X^10 + 2*X^11 + 2*X^12 + 3*X^13 + 2*X^14 + 2*X^15 + X^16 + X^17); unfold P; ring
lemma z_mul6 : mk (X^2 + X^4 + X^5 + X^7 + X^8 + X^10 + X^11)*mk (X + X^2 + X^3 + X^4 + X^5 + X^7)=mk (X + X^2 + X^3 + X^9 + X^10 + X^11) := by
  apply mk_mul_of_identity P _ _ _ (X + X^2 + X^3 + X^6) (- X - X^2 - X^3 + X^9 + X^12 + X^15); unfold P; ring
lemma z_pow6_even : (mk (X + X^2 + X^3 + X^4 + X^5 + X^7))^72=mk (X^2 + X^4 + X^5 + X^7 + X^8 + X^10 + X^11) := by change (mk (X + X^2 + X^3 + X^4 + X^5 + X^7))^(36*2)=mk (X^2 + X^4 + X^5 + X^7 + X^8 + X^10 + X^11); rw [pow_mul,z_pow5,z_sq6]
lemma z_pow6 : (mk (X + X^2 + X^3 + X^4 + X^5 + X^7))^73=mk (X + X^2 + X^3 + X^9 + X^10 + X^11) := by change (mk (X + X^2 + X^3 + X^4 + X^5 + X^7))^(72+1)=mk (X + X^2 + X^3 + X^9 + X^10 + X^11); rw [pow_succ,z_pow6_even,z_mul6]
lemma z_sq7 : (mk (X + X^2 + X^3 + X^9 + X^10 + X^11))^2=mk (1 + X + X^4 + X^5 + X^6 + X^8 + X^10 + X^11) := by
  apply mk_pow_of_identity P _ _ (1 + X + X^3 + X^4 + X^6 + X^8 + X^9 + X^10) (- 1 - X - X^5 - 2*X^6 - X^7 - 3*X^8 - 2*X^9 - 2*X^10 - X^11 - 2*X^14 - 2*X^15 - 2*X^16 - X^17 - X^18); unfold P; ring
lemma z_pow7 : (mk (X + X^2 + X^3 + X^4 + X^5 + X^7))^146=mk (1 + X + X^4 + X^5 + X^6 + X^8 + X^10 + X^11) := by change (mk (X + X^2 + X^3 + X^4 + X^5 + X^7))^(73*2)=mk (1 + X + X^4 + X^5 + X^6 + X^8 + X^10 + X^11); rw [pow_mul,z_pow6,z_sq7]
lemma z_sq8 : (mk (1 + X + X^4 + X^5 + X^6 + X^8 + X^10 + X^11))^2=mk (X^3 + X^4 + X^5 + X^6 + X^9 + X^10) := by
  apply mk_pow_of_identity P _ _ (1 + X^3 + X^5 + X^8 + X^9 + X^10) (X - X^3 + X^6 + X^11 + X^12 - X^13 + X^16 - X^20); unfold P; ring
lemma z_pow8 : (mk (X + X^2 + X^3 + X^4 + X^5 + X^7))^292=mk (X^3 + X^4 + X^5 + X^6 + X^9 + X^10) := by change (mk (X + X^2 + X^3 + X^4 + X^5 + X^7))^(146*2)=mk (X^3 + X^4 + X^5 + X^6 + X^9 + X^10); rw [pow_mul,z_pow7,z_sq8]
lemma z_sq9 : (mk (X^3 + X^4 + X^5 + X^6 + X^9 + X^10))^2=mk (1 + X^3 + X^7 + X^10) := by
  apply mk_pow_of_identity P _ _ (1 + X^2 + X^3 + X^6 + X^7 + X^8) (- 1 - X^2 - X^3 - X^4 - X^5 - X^6 - X^7 - X^8 + X^9 - X^10 - X^11 - X^12 + X^15 - X^17 - X^18); unfold P; ring
lemma z_mul9 : mk (1 + X^3 + X^7 + X^10)*mk (X + X^2 + X^3 + X^4 + X^5 + X^7)=mk (X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^9 + X^11) := by
  apply mk_mul_of_identity P _ _ _ (X + X^3 + X^4 + X^5) (- X^3 - X^5 - X^6 - X^7 - 2*X^9 - X^11 - X^13 - X^15 - X^16); unfold P; ring
lemma z_pow9_even : (mk (X + X^2 + X^3 + X^4 + X^5 + X^7))^584=mk (1 + X^3 + X^7 + X^10) := by change (mk (X + X^2 + X^3 + X^4 + X^5 + X^7))^(292*2)=mk (1 + X^3 + X^7 + X^10); rw [pow_mul,z_pow8,z_sq9]
lemma z_pow9 : (mk (X + X^2 + X^3 + X^4 + X^5 + X^7))^585=mk (X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^9 + X^11) := by change (mk (X + X^2 + X^3 + X^4 + X^5 + X^7))^(584+1)=mk (X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^9 + X^11); rw [pow_succ,z_pow9_even,z_mul9]
lemma z_final : (mk (X + X^2 + X^3 + X^4 + X^5 + X^7))^585=mk (X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^9 + X^11) := z_pow9
lemma rm_sq1 : (mk (1 + X^6 + X^8 + X^11))^2=mk (1 + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^9 + X^11) := by
  apply mk_pow_of_identity P _ _ (X^2 + X^3 + X^7 + X^9 + X^10) (- X^2 - X^3 - X^4 - X^5 - 2*X^7 - 2*X^9 - X^10 - X^11 - X^12 - 2*X^13 - X^14 - 2*X^15 - X^18 - X^20 - X^21); unfold P; ring
lemma rm_mul1 : mk (1 + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^9 + X^11)*mk (1 + X^6 + X^8 + X^11)=mk (X^6 + X^8 + X^11) := by
  apply mk_mul_of_identity P _ _ _ (1 + X^3 + X^5 + X^7 + X^8 + X^9 + X^10) (- X^5 - X^7 - X^8 - X^9 - X^10 - X^11 - X^12 - X^13 - X^14 - X^15 - X^16 - X^18 - X^19 - X^20 - X^21); unfold P; ring
lemma rm_pow1_even : (mk (1 + X^6 + X^8 + X^11))^2=mk (1 + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^9 + X^11) := by change (mk (1 + X^6 + X^8 + X^11))^(1*2)=mk (1 + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^9 + X^11); rw [pow_mul,pow_one,rm_sq1]
lemma rm_pow1 : (mk (1 + X^6 + X^8 + X^11))^3=mk (X^6 + X^8 + X^11) := by change (mk (1 + X^6 + X^8 + X^11))^(2+1)=mk (X^6 + X^8 + X^11); rw [pow_succ,rm_pow1_even,rm_mul1]
lemma rm_sq2 : (mk (X^6 + X^8 + X^11))^2=mk (X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^9 + X^11) := by
  apply mk_pow_of_identity P _ _ (X^2 + X^3 + X^7 + X^9 + X^10) (- X^2 - X^3 - X^4 - X^5 - X^6 - 2*X^7 - X^8 - 2*X^9 - X^10 - 2*X^11 - X^12 - 2*X^13 - X^14 - 2*X^15 - X^18 - X^20 - X^21); unfold P; ring
lemma rm_pow2 : (mk (1 + X^6 + X^8 + X^11))^6=mk (X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^9 + X^11) := by change (mk (1 + X^6 + X^8 + X^11))^(3*2)=mk (X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^9 + X^11); rw [pow_mul,rm_pow1,rm_sq2]
lemma rm_final : (mk (1 + X^6 + X^8 + X^11))^6=mk (X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^9 + X^11) := rm_pow2
lemma rk_sq1 : (mk (1 + X^6 + X^8 + X^11))^2=mk (1 + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^9 + X^11) := by
  apply mk_pow_of_identity P _ _ (X^2 + X^3 + X^7 + X^9 + X^10) (- X^2 - X^3 - X^4 - X^5 - 2*X^7 - 2*X^9 - X^10 - X^11 - X^12 - 2*X^13 - X^14 - 2*X^15 - X^18 - X^20 - X^21); unfold P; ring
lemma rk_mul1 : mk (1 + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^9 + X^11)*mk (1 + X^6 + X^8 + X^11)=mk (X^6 + X^8 + X^11) := by
  apply mk_mul_of_identity P _ _ _ (1 + X^3 + X^5 + X^7 + X^8 + X^9 + X^10) (- X^5 - X^7 - X^8 - X^9 - X^10 - X^11 - X^12 - X^13 - X^14 - X^15 - X^16 - X^18 - X^19 - X^20 - X^21); unfold P; ring
lemma rk_pow1_even : (mk (1 + X^6 + X^8 + X^11))^2=mk (1 + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^9 + X^11) := by change (mk (1 + X^6 + X^8 + X^11))^(1*2)=mk (1 + X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^9 + X^11); rw [pow_mul,pow_one,rk_sq1]
lemma rk_pow1 : (mk (1 + X^6 + X^8 + X^11))^3=mk (X^6 + X^8 + X^11) := by change (mk (1 + X^6 + X^8 + X^11))^(2+1)=mk (X^6 + X^8 + X^11); rw [pow_succ,rk_pow1_even,rk_mul1]
lemma rk_sq2 : (mk (X^6 + X^8 + X^11))^2=mk (X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^9 + X^11) := by
  apply mk_pow_of_identity P _ _ (X^2 + X^3 + X^7 + X^9 + X^10) (- X^2 - X^3 - X^4 - X^5 - X^6 - 2*X^7 - X^8 - 2*X^9 - X^10 - 2*X^11 - X^12 - 2*X^13 - X^14 - 2*X^15 - X^18 - X^20 - X^21); unfold P; ring
lemma rk_mul2 : mk (X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^9 + X^11)*mk (1 + X^6 + X^8 + X^11)=mk (1) := by
  apply mk_mul_of_identity P _ _ _ (1 + X^3 + X^5 + X^7 + X^8 + X^9 + X^10) (- 1 - X^5 - X^7 - X^8 - X^9 - X^10 - X^11 - X^12 - X^13 - X^14 - X^15 - X^16 - X^18 - X^19 - X^20 - X^21); unfold P; ring
lemma rk_pow2_even : (mk (1 + X^6 + X^8 + X^11))^6=mk (X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^9 + X^11) := by change (mk (1 + X^6 + X^8 + X^11))^(3*2)=mk (X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^9 + X^11); rw [pow_mul,rk_pow1,rk_sq2]
lemma rk_pow2 : (mk (1 + X^6 + X^8 + X^11))^7=mk (1) := by change (mk (1 + X^6 + X^8 + X^11))^(6+1)=mk (1); rw [pow_succ,rk_pow2_even,rk_mul2]
lemma rk_final : (mk (1 + X^6 + X^8 + X^11))^7=mk (1) := rk_pow2
lemma gp0 : (mk (X))^0=mk 1 := by simp
lemma gp1 : (mk (X))^1=mk (X) := by simp
lemma gpstep2 : mk (X)*mk (X)=mk (X^2) := by
  apply mk_mul_of_identity P _ _ _ 0 0; unfold P; ring
lemma gp2 : (mk (X))^2=mk (X^2) := by change (mk (X))^(1+1)=_; rw [pow_succ,gp1,gpstep2]
lemma gpstep3 : mk (X^2)*mk (X)=mk (X^3) := by
  apply mk_mul_of_identity P _ _ _ 0 0; unfold P; ring
lemma gp3 : (mk (X))^3=mk (X^3) := by change (mk (X))^(2+1)=_; rw [pow_succ,gp2,gpstep3]
lemma gpstep4 : mk (X^3)*mk (X)=mk (X^4) := by
  apply mk_mul_of_identity P _ _ _ 0 0; unfold P; ring
lemma gp4 : (mk (X))^4=mk (X^4) := by change (mk (X))^(3+1)=_; rw [pow_succ,gp3,gpstep4]
lemma gpstep5 : mk (X^4)*mk (X)=mk (X^5) := by
  apply mk_mul_of_identity P _ _ _ 0 0; unfold P; ring
lemma gp5 : (mk (X))^5=mk (X^5) := by change (mk (X))^(4+1)=_; rw [pow_succ,gp4,gpstep5]
lemma gpstep6 : mk (X^5)*mk (X)=mk (X^6) := by
  apply mk_mul_of_identity P _ _ _ 0 0; unfold P; ring
lemma gp6 : (mk (X))^6=mk (X^6) := by change (mk (X))^(5+1)=_; rw [pow_succ,gp5,gpstep6]
lemma gpstep7 : mk (X^6)*mk (X)=mk (X^7) := by
  apply mk_mul_of_identity P _ _ _ 0 0; unfold P; ring
lemma gp7 : (mk (X))^7=mk (X^7) := by change (mk (X))^(6+1)=_; rw [pow_succ,gp6,gpstep7]
def labels : Fin 7→Fin 7 := ![6,0,1,2,3,4,5]
lemma rpow1 : (mk (1 + X^6 + X^8 + X^11))^7=1 := by simpa only [map_one] using rk_final
lemma g_label (i:Fin 6) : (mk (bpoly i))^585=(mk (1 + X^6 + X^8 + X^11))^(labels i.succ:ℕ) := by
  fin_cases i
  · change (mk (X^7))^585=(mk (1 + X^6 + X^8 + X^11))^0
    rw [←gp7,←pow_mul,Nat.mul_comm 7 585,pow_mul,g_final]
    change (mk (1 + X^6 + X^8 + X^11))^(7+0)=_
    rw [pow_add,rpow1,one_mul]
  · change (mk (X))^585=(mk (1 + X^6 + X^8 + X^11))^1
    rw [←gp1,←pow_mul,Nat.mul_comm 1 585,pow_mul,g_final]
  · change (mk (X^2))^585=(mk (1 + X^6 + X^8 + X^11))^2
    rw [←gp2,←pow_mul,Nat.mul_comm 2 585,pow_mul,g_final]
  · change (mk (X^3))^585=(mk (1 + X^6 + X^8 + X^11))^3
    rw [←gp3,←pow_mul,Nat.mul_comm 3 585,pow_mul,g_final]
  · change (mk (X^4))^585=(mk (1 + X^6 + X^8 + X^11))^4
    rw [←gp4,←pow_mul,Nat.mul_comm 4 585,pow_mul,g_final]
  · change (mk (X^5))^585=(mk (1 + X^6 + X^8 + X^11))^5
    rw [←gp5,←pow_mul,Nat.mul_comm 5 585,pow_mul,g_final]
lemma label_power (i:Fin 7) : (@Fin.cons 6 (fun _=>E) (mk (X + X^2 + X^3 + X^4 + X^5 + X^7)) (fun j=>mk (bpoly j)) i)^585=(mk (1 + X^6 + X^8 + X^11))^(labels i:ℕ) := by
  refine Fin.cases ?_ (fun j=>g_label j) i
  change (mk (X + X^2 + X^3 + X^4 + X^5 + X^7))^585=(mk (1 + X^6 + X^8 + X^11))^6
  rw [z_final,rm_final]
local instance : Fact (Irreducible P) := ⟨P_irreducible⟩
lemma labels_inj : Function.Injective (fun i:Fin 7=>(@Fin.cons 6 (fun _=>E) (mk (X + X^2 + X^3 + X^4 + X^5 + X^7)) (fun j=>mk (bpoly j)) i)^585) := by
  intro i j h
  have hh := (show Function.Injective labels by decide)
  apply hh
  apply prime_label_powers_injective (by decide) _ rne rpow1 rneone
  simpa only [label_power] using h
def beta : E := mk (1 + X^2 + X^5 + X^8 + X^9 + X^10 + X^11)
def pp : Fin 12→R := ![(X^7),(1 + X + X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9),(X),(1 + X + X^2 + X^3 + X^4 + X^5 + X^8 + X^9),(X^2),(X + X^2 + X^3 + X^4 + X^5 + X^6 + X^9 + X^10),(X^3),(X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^10 + X^11),(X^4),(1 + X^2 + X^3 + X^7 + X^10),(X^5),(X + X^3 + X^4 + X^8 + X^11)]
def ppMat : Fin 12→Fin 12→ZMod 2 := ![![0,0,0,0,0,0,0,1,0,0,0,0],![1,1,1,0,1,1,1,1,1,1,0,0],![0,1,0,0,0,0,0,0,0,0,0,0],![1,1,1,1,1,1,0,0,1,1,0,0],![0,0,1,0,0,0,0,0,0,0,0,0],![0,1,1,1,1,1,1,0,0,1,1,0],![0,0,0,1,0,0,0,0,0,0,0,0],![0,0,1,1,1,1,1,1,0,0,1,1],![0,0,0,0,1,0,0,0,0,0,0,0],![1,0,1,1,0,0,0,1,0,0,1,0],![0,0,0,0,0,1,0,0,0,0,0,0],![0,1,0,1,1,0,0,0,1,0,0,1]]
def ppInv : Fin 12→Fin 12→ZMod 2 := ![![1,0,0,0,0,0,1,1,0,1,0,0],![0,0,0,0,0,0,1,0,1,1,0,1],![1,1,0,0,0,0,0,0,0,0,1,1],![1,0,0,0,0,0,1,0,0,0,1,0],![1,0,1,0,0,0,0,0,1,1,0,1],![1,0,0,0,0,0,0,0,1,0,1,1],![0,0,0,1,0,0,1,0,0,1,1,1],![1,0,0,0,0,0,0,0,0,1,1,0],![0,0,0,0,1,0,0,0,0,1,0,1],![0,0,0,0,0,0,0,0,1,1,1,1],![1,0,0,0,0,1,0,0,0,0,1,0],![1,0,0,0,0,0,0,0,0,1,1,1]]
lemma pp_row (i:Fin 12) : pp i=rowPoly (ppMat i) := by fin_cases i <;> simp [pp,ppMat,rowPoly,Fin.sum_univ_succ,←C_mul_X_pow_eq_monomial] <;> ring
lemma ppdegree : ∀ i,(pp i).natDegree<P.natDegree := by intro i; rw [pp_row,P_degree]; exact rowPoly_natDegree_lt _ (by decide)
lemma ppcoeff : ∀ i (j:Fin 12),(pp i).coeff j=ppMat i j := by intro i j; rw [pp_row,rowPoly_coeff]
lemma ppleft : ∀ i j,(∑ l,ppInv i l*(pp j).coeff l)=if i=j then 1 else 0 := by simp_rw [ppcoeff]; decide
lemma ppindep : LinearIndependent (ZMod 2) (fun i=>mk (pp i)) := linearIndependent_mk_of_left_inverse P P_monic 12 12 pp ppInv ppdegree ppleft
lemma betaq_sq1 : (mk (1 + X^2 + X^5 + X^8 + X^9 + X^10 + X^11))^2=mk (X^2 + X^5 + X^8 + X^9 + X^10 + X^11) := by
  apply mk_pow_of_identity P _ _ (1 + X^6 + X^8 + X^9 + X^10) (- X^6 + X^7 - X^8 - X^12 + X^13 - X^14 + X^19); unfold P; ring
lemma betaq_pow1 : (mk (1 + X^2 + X^5 + X^8 + X^9 + X^10 + X^11))^2=mk (X^2 + X^5 + X^8 + X^9 + X^10 + X^11) := by change (mk (1 + X^2 + X^5 + X^8 + X^9 + X^10 + X^11))^(1*2)=mk (X^2 + X^5 + X^8 + X^9 + X^10 + X^11); rw [pow_mul,pow_one,betaq_sq1]
lemma betaq_sq2 : (mk (X^2 + X^5 + X^8 + X^9 + X^10 + X^11))^2=mk (1 + X^2 + X^5 + X^8 + X^9 + X^10 + X^11) := by
  apply mk_pow_of_identity P _ _ (1 + X^6 + X^8 + X^9 + X^10) (- 1 - X^2 - X^5 - X^6 + X^7 - 2*X^8 - X^9 - X^10 - X^11 - X^12 + X^13 - X^14 + X^19); unfold P; ring
lemma betaq_pow2 : (mk (1 + X^2 + X^5 + X^8 + X^9 + X^10 + X^11))^4=mk (1 + X^2 + X^5 + X^8 + X^9 + X^10 + X^11) := by change (mk (1 + X^2 + X^5 + X^8 + X^9 + X^10 + X^11))^(2*2)=mk (1 + X^2 + X^5 + X^8 + X^9 + X^10 + X^11); rw [pow_mul,betaq_pow1,betaq_sq2]
lemma betaq_final : (mk (1 + X^2 + X^5 + X^8 + X^9 + X^10 + X^11))^4=mk (1 + X^2 + X^5 + X^8 + X^9 + X^10 + X^11) := betaq_pow2
lemma beta_fixed : beta^4=beta := by exact betaq_final
lemma prod_eq (i:Fin 6) (j:Fin 2) : mk (pp (finProdFinEquiv (i,j)))=mk (bpoly i)*beta^(j:ℕ) := by
  fin_cases i <;> fin_cases j
  · simp [finProdFinEquiv, pp,bpoly]
  · change mk (1 + X + X^2 + X^4 + X^5 + X^6 + X^7 + X^8 + X^9)=mk (X^7)*(mk (1 + X^2 + X^5 + X^8 + X^9 + X^10 + X^11))^1
    rw [pow_one]; symm; apply mk_mul_of_identity P _ _ _ (1 + X + X^3 + X^6) (- 1 - X - X^2 - X^3 - X^4 - 2*X^5 - 2*X^6 - X^7 - 2*X^8 - X^9 - X^10 - 2*X^11 - X^12 - X^13 - X^14); unfold P; ring
  · simp [finProdFinEquiv, pp,bpoly]
  · change mk (1 + X + X^2 + X^3 + X^4 + X^5 + X^8 + X^9)=mk (X)*(mk (1 + X^2 + X^5 + X^8 + X^9 + X^10 + X^11))^1
    rw [pow_one]; symm; apply mk_mul_of_identity P _ _ _ (1) (- 1 - X^2 - X^4 - X^5 - X^8); unfold P; ring
  · simp [finProdFinEquiv, pp,bpoly]
  · change mk (X + X^2 + X^3 + X^4 + X^5 + X^6 + X^9 + X^10)=mk (X^2)*(mk (1 + X^2 + X^5 + X^8 + X^9 + X^10 + X^11))^1
    rw [pow_one]; symm; apply mk_mul_of_identity P _ _ _ (X) (- X - X^3 - X^5 - X^6 - X^9); unfold P; ring
  · simp [finProdFinEquiv, pp,bpoly]
  · change mk (X^2 + X^3 + X^4 + X^5 + X^6 + X^7 + X^10 + X^11)=mk (X^3)*(mk (1 + X^2 + X^5 + X^8 + X^9 + X^10 + X^11))^1
    rw [pow_one]; symm; apply mk_mul_of_identity P _ _ _ (X^2) (- X^2 - X^4 - X^6 - X^7 - X^10); unfold P; ring
  · simp [finProdFinEquiv, pp,bpoly]
  · change mk (1 + X^2 + X^3 + X^7 + X^10)=mk (X^4)*(mk (1 + X^2 + X^5 + X^8 + X^9 + X^10 + X^11))^1
    rw [pow_one]; symm; apply mk_mul_of_identity P _ _ _ (1 + X^3) (- 1 - X^2 - X^3 - X^5 - X^7 - X^8 - X^10 - X^11); unfold P; ring
  · simp [finProdFinEquiv, pp,bpoly]
  · change mk (X + X^3 + X^4 + X^8 + X^11)=mk (X^5)*(mk (1 + X^2 + X^5 + X^8 + X^9 + X^10 + X^11))^1
    rw [pow_one]; symm; apply mk_mul_of_identity P _ _ _ (X + X^4) (- X - X^3 - X^4 - X^6 - X^8 - X^9 - X^11 - X^12); unfold P; ring
lemma prod_indep : LinearIndependent (ZMod 2) (fun ij:Fin 6×Fin 2=>mk (bpoly ij.1)*beta^(ij.2:ℕ)) := by
  convert ppindep.comp (fun ij:Fin 6×Fin 2=>finProdFinEquiv ij) (finProdFinEquiv : Fin 6×Fin 2 ≃ Fin (6*2)).injective using 1
  ext ij; exact (prod_eq ij.1 ij.2).symm
lemma hbnonzero : ∀ i:Fin 6,mk (bpoly i)≠0 := bindep.ne_zero
theorem case_partition {K F:Type*} [Field K] [Field F] [Algebra K F] [Fintype K] [Fintype F]
    [Module (ZMod 2) K] [Module (ZMod 2) F] [IsScalarTower (ZMod 2) K K] [IsScalarTower (ZMod 2) K F]
    (hK:Fintype.card K=4) (hF:Fintype.card F=4096) : hasProjectiveCircuitPartition K F 7 := by
  exact extension_witness_partition (K:=K) (F:=F) P P_irreducible 2 (by decide) hK (by norm_num [P_degree,hF]) 4 585 (by decide)
    (by norm_num [hF]) (by rw [hK]; decide) _ hbnonzero beta (by rw [hK]; exact beta_fixed) prod_indep _ zsum zne labels_inj
#print axioms case_partition
end Case6Q4K7
