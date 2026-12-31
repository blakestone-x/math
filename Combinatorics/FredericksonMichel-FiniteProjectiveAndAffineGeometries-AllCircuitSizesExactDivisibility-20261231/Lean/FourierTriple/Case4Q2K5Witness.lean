import Case4Q2K5
import LabelCert
open Polynomial CircuitCertificate ProjectiveTiling
open scoped BigOperators
set_option linter.unusedSimpArgs false
set_option linter.unusedTactic false
noncomputable section
namespace Case4Q2K5
local instance : Fact (Nat.Prime 2) := ⟨by decide⟩
local notation "R" => (ZMod 2)[X]
local notation "E" => AdjoinRoot P
local notation "mk" => AdjoinRoot.mk P
lemma P_monic : P.Monic := by unfold P; monicity!
def bpoly : Fin 4→R := ![(1),(X^3),(X^2 + X^3),(X + X^3)]
def Cpoly : Fin 5→R := ![(1 + X + X^2 + X^3),(1),(X^3),(X^2 + X^3),(X + X^3)]
def bmat : Fin 4→Fin 4→ZMod 2 := ![![1,0,0,0],![0,0,0,1],![0,0,1,1],![0,1,0,1]]
def Lmat : Fin 4→Fin 4→ZMod 2 := ![![1,0,0,0],![0,1,1,1],![0,0,1,0],![0,1,0,0]]
lemma bdegree : ∀ i,(bpoly i).natDegree<P.natDegree := by intro i; rw [P_degree]; fin_cases i <;> simp [bpoly] <;> compute_degree!
lemma bcoeff : ∀ i (j:Fin 4),(bpoly i).coeff j=bmat i j := by intro i j; fin_cases i <;> fin_cases j <;> norm_num [bpoly,bmat,coeff_add,coeff_X_pow,coeff_X,coeff_one]
lemma bleft : ∀ i j,(∑ l,Lmat i l*(bpoly j).coeff l)=if i=j then 1 else 0 := by
  simp_rw [bcoeff]
  decide
lemma bindep : LinearIndependent (ZMod 2) (fun i=>mk (bpoly i)) := linearIndependent_mk_of_left_inverse P P_monic 4 4 bpoly Lmat bdegree bleft
lemma zsum : mk (1 + X + X^2 + X^3)=-(∑ i:Fin 4,mk (bpoly i)) := by
  rw [eq_neg_iff_add_eq_zero]
  have h : ((1 + X + X^2 + X^3):R)+(∑ i:Fin 4,bpoly i)=(2:R)*(1 + X + X^2 + 2*X^3) := by simp [bpoly,Fin.sum_univ_succ]; ring
  have hh := congrArg mk h
  have hp : (2:R)=0 := CharP.cast_eq_zero R 2
  rw [hp,zero_mul,map_zero] at hh
  simpa only [map_sum,map_add] using hh
lemma zne : mk (1 + X + X^2 + X^3)≠0 := by
  apply AdjoinRoot.mk_ne_zero_of_natDegree_lt P_monic
  · have h : ((1 + X + X^2 + X^3):R).natDegree=3 := by compute_degree!
    intro he; simp [he] at h
  · rw [P_degree]; compute_degree!
lemma sq0_1 : (mk (1 + X + X^2 + X^3))^2=mk (X + X^3) := by
  apply mk_pow_of_identity P _ _ (1 + X^2) (X^2 + X^3 + X^4 + X^5); unfold P; ring
lemma mul0_1 : mk (X + X^3)*mk (1 + X + X^2 + X^3)=mk (X^2 + X^3) := by
  apply mk_mul_of_identity P _ _ _ (X + X^2) (- X^2 + X^4); unfold P; ring
lemma pow0_1_even : (mk (1 + X + X^2 + X^3))^2=mk (X + X^3) := by change (mk (1 + X + X^2 + X^3))^(1*2)=mk (X + X^3); rw [pow_mul,pow_one,sq0_1]
lemma pow0_1 : (mk (1 + X + X^2 + X^3))^3=mk (X^2 + X^3) := by change (mk (1 + X + X^2 + X^3))^(2+1)=mk (X^2 + X^3); rw [pow_succ,pow0_1_even,mul0_1]
lemma sq1_1 : (mk (1))^2=mk (1) := by
  apply mk_pow_of_identity P _ _ 0 0; unfold P; ring
lemma mul1_1 : mk (1)*mk (1)=mk (1) := by
  apply mk_mul_of_identity P _ _ _ 0 0; unfold P; ring
lemma pow1_1_even : (mk (1))^2=mk (1) := by change (mk (1))^(1*2)=mk (1); rw [pow_mul,pow_one,sq1_1]
lemma pow1_1 : (mk (1))^3=mk (1) := by change (mk (1))^(2+1)=mk (1); rw [pow_succ,pow1_1_even,mul1_1]
lemma sq2_1 : (mk (X^3))^2=mk (X^2 + X^3) := by
  apply mk_pow_of_identity P _ _ (X^2) (- X^2 - X^3); unfold P; ring
lemma mul2_1 : mk (X^2 + X^3)*mk (X^3)=mk (X + X^3) := by
  apply mk_mul_of_identity P _ _ _ (X + X^2) (- X - X^2 - X^3); unfold P; ring
lemma pow2_1_even : (mk (X^3))^2=mk (X^2 + X^3) := by change (mk (X^3))^(1*2)=mk (X^2 + X^3); rw [pow_mul,pow_one,sq2_1]
lemma pow2_1 : (mk (X^3))^3=mk (X + X^3) := by change (mk (X^3))^(2+1)=mk (X + X^3); rw [pow_succ,pow2_1_even,mul2_1]
lemma sq3_1 : (mk (X^2 + X^3))^2=mk (1 + X + X^2 + X^3) := by
  apply mk_pow_of_identity P _ _ (1 + X^2) (- 1 - X - X^2 - X^3 + X^5); unfold P; ring
lemma mul3_1 : mk (1 + X + X^2 + X^3)*mk (X^2 + X^3)=mk (X^3) := by
  apply mk_mul_of_identity P _ _ _ (X^2) (X^4 + X^5); unfold P; ring
lemma pow3_1_even : (mk (X^2 + X^3))^2=mk (1 + X + X^2 + X^3) := by change (mk (X^2 + X^3))^(1*2)=mk (1 + X + X^2 + X^3); rw [pow_mul,pow_one,sq3_1]
lemma pow3_1 : (mk (X^2 + X^3))^3=mk (X^3) := by change (mk (X^2 + X^3))^(2+1)=mk (X^3); rw [pow_succ,pow3_1_even,mul3_1]
lemma sq4_1 : (mk (X + X^3))^2=mk (X^3) := by
  apply mk_pow_of_identity P _ _ (X^2) (- X^3 + X^4); unfold P; ring
lemma mul4_1 : mk (X^3)*mk (X + X^3)=mk (1 + X + X^2 + X^3) := by
  apply mk_mul_of_identity P _ _ _ (1 + X^2) (- 1 - X - X^2 - X^3); unfold P; ring
lemma pow4_1_even : (mk (X + X^3))^2=mk (X^3) := by change (mk (X + X^3))^(1*2)=mk (X^3); rw [pow_mul,pow_one,sq4_1]
lemma pow4_1 : (mk (X + X^3))^3=mk (1 + X + X^2 + X^3) := by change (mk (X + X^3))^(2+1)=mk (1 + X + X^2 + X^3); rw [pow_succ,pow4_1_even,mul4_1]
def Rpoly : Fin 5→R := ![(X^2 + X^3),(1),(X + X^3),(X^3),(1 + X + X^2 + X^3)]
def Rmat : Fin 5→Fin 4→ZMod 2 := ![![0,0,1,1],![1,0,0,0],![0,1,0,1],![0,0,0,1],![1,1,1,1]]
lemma rdegree : ∀ i,(Rpoly i).natDegree<P.natDegree := by intro i; rw [P_degree]; fin_cases i <;> simp [Rpoly] <;> compute_degree!
lemma rcoeff : ∀ i (j:Fin 4),(Rpoly i).coeff j=Rmat i j := by intro i j; fin_cases i <;> fin_cases j <;> norm_num [Rpoly,Rmat,coeff_add,coeff_X_pow,coeff_X,coeff_one]
lemma label_inj : Function.Injective (fun i=>mk (Rpoly i)) := mk_labels_injective P P_monic 5 4 Rpoly rdegree Rmat rcoeff (by decide)
lemma power_label : ∀ i:Fin 5,(mk (Cpoly i))^3=mk (Rpoly i) := by
  intro i
  fin_cases i
  · exact pow0_1
  · exact pow1_1
  · exact pow2_1
  · exact pow3_1
  · exact pow4_1
lemma hc_cons : ∀ i:Fin 5, (mk (Cpoly i))=@Fin.cons 4 (fun _=>E) (mk (1 + X + X^2 + X^3)) (fun i=>mk (bpoly i)) i := by intro i; fin_cases i <;> rfl
lemma hinj : Function.Injective (fun i:Fin 5=>(@Fin.cons 4 (fun _=>E) (mk (1 + X + X^2 + X^3)) (fun i=>mk (bpoly i)) i)^(3)) := by
  intro i j h; apply label_inj; change mk (Rpoly i)=mk (Rpoly j); rw [←power_label i,←power_label j,hc_cons,hc_cons]; exact h
theorem case_partition {K F:Type*} [Field K] [Field F] [Algebra K F] [Fintype K] [Fintype F]
    [Module (ZMod 2) K] [Module (ZMod 2) F] [IsScalarTower (ZMod 2) K K] [IsScalarTower (ZMod 2) K F]
    (hK:Fintype.card K=2) (hF:Fintype.card F=16) : hasProjectiveCircuitPartition K F 5 := by
  exact prime_witness_partition (K:=K) (F:=F) P P_irreducible hK (by norm_num [P_degree,hF]) 2 3 (by decide)
    (by norm_num [hF]) (by rw [hK]; decide) _ bindep _ zsum zne hinj
#print axioms case_partition
end Case4Q2K5
