import Mathlib
import RiisResidualStrippingFormal
open Finset Classical
noncomputable section
namespace RiisCatalogResidualScale
open RiisUnequal RiisProfile RiisP16Normalization RiisRenewalMean RiisActualRank RiisCatalogActual
open RiisP16FiniteGates RiisProfileLists RiisResidualStripping RiisLowCountMeans
set_option maxHeartbeats 3000000

theorem weight_scaled (C : Comp) (H : C.1≤102) :
    (RiisP16FiniteGates.h C:Real)=(D:Real)*weight C := by
  unfold RiisP16FiniteGates.h weight beta
  push_cast
  have HD : (D:Real)=(15:Real)^102 := by norm_num [D]
  rw [HD,pow_add,div_pow,show (15:Real)^102=15^(102-C.1)*15^C.1 by rw [←pow_add,Nat.sub_add_cancel H]]
  field_simp
  ring

theorem mean_scaled (P : List Comp) (H : ∀ C∈P,C.1≤102) :
    (RiisP16FiniteGates.mean P:Real)=(D:Real)*listMean P := by
  induction P with
  | nil=>simp [RiisP16FiniteGates.mean,listMean]
  | cons C T ih=>
    simp only [RiisP16FiniteGates.mean,listMean,List.map_cons,List.sum_cons,Int.cast_add]
    rw [weight_scaled C (H C (by simp))]
    have E:=ih (fun C HC=>H C (by simp [HC]))
    unfold RiisP16FiniteGates.mean listMean at E
    rw [E]
    ring

theorem mass_scaled (P : List Comp) (j : Nat) (H : ∀ C∈P,C.1≤102) :
    (massAt P j:Real)=(D:Real)*listMass P j := by
  unfold massAt listMass
  exact mean_scaled _ (fun C HC=>H C (List.mem_filter.mp HC).1)

theorem mass_above (P : List Comp) (j k : Nat) (H : ∀ C∈P,len C≤k) (hj:k<j) :
    listMass P j=0 := by
  have E:P.filter (fun C=>len C==j)=[]:=by
    apply List.filter_eq_nil_iff.mpr
    intro C HC
    have h:=H C HC
    simp [show len C≠j by omega]
  simp [listMass,listMean,E]

theorem sum_trim (P Q : List Comp) (n k : Nat)
    (HP : ∀ C∈P,len C≤n ∧ len C≤k) (HQ : ∀ C∈Q,len C≤n ∧ len C≤k) :
    listS P Q n=listS P Q k := by
  unfold listS
  rcases le_total n k with h|h
  · apply sum_subset (range_mono (by omega))
    intro j hj hnot
    have H':n<j:=by have E:¬j<n+1:=fun h=>hnot (mem_range.mpr h);omega
    rw [mass_above P j n (fun C HC=>(HP C HC).1) H',mass_above Q j n (fun C HC=>(HQ C HC).1) H',sub_self,abs_zero]
  · symm
    apply sum_subset (range_mono (by omega))
    intro j hj hnot
    have H':k<j:=by have E:¬j<k+1:=fun h=>hnot (mem_range.mpr h);omega
    rw [mass_above P j k (fun C HC=>(HP C HC).2) H',mass_above Q j k (fun C HC=>(HQ C HC).2) H',sub_self,abs_zero]

theorem signedL1_scaled (P Q : List Comp) (n : Nat)
    (HP : ∀ C∈P,C.1≤102 ∧ len C<105 ∧ len C≤n)
    (HQ : ∀ C∈Q,C.1≤102 ∧ len C<105 ∧ len C≤n) :
    (signedL1 P Q:Real)=(D:Real)*listS P Q n := by
  rw [sum_trim P Q n 104 (fun C HC=>⟨(HP C HC).2.2,by have:=(HP C HC).2.1;omega⟩)
    (fun C HC=>⟨(HQ C HC).2.2,by have:=(HQ C HC).2.1;omega⟩)]
  unfold signedL1 listS
  rw [sumRange_list,Int.cast_sum,mul_sum]
  apply sum_congr rfl
  intro j hj
  have E:Int.ofNat (massAt Q j-massAt P j).natAbs=|massAt Q j-massAt P j|:=Int.natCast_natAbs _
  rw [E,Int.cast_abs,Int.cast_sub,mass_scaled Q j (fun C HC=>(HQ C HC).1),mass_scaled P j (fun C HC=>(HP C HC).1),←mul_sub,abs_mul,abs_of_nonneg (by unfold D;positivity)]

def capCheck (r : Row) : Bool :=
  (r.A++r.B).all (fun C=>decide (C.1≤102 ∧ len C<105)) &&
  decide ((r.A.headD (0,0)).2=1 ∧ (r.B.headD (0,0)).2=1 ∧ r.A.headD (0,0)≠r.B.headD (0,0)) &&
  r.parents.all (fun C=>decide (C.1≤102 ∧ 1≤C.1 ∧ 16≤len C ∧ RiisP16FiniteGates.h C<2^56*D))
theorem allCaps : catalog.all capCheck=true := by decide +kernel

theorem row_caps (r : Row) (hr:r∈catalog) :
    (∀ C∈r.A,C.1≤102 ∧ len C<105) ∧ (∀ C∈r.B,C.1≤102 ∧ len C<105) ∧
    (∃ U V A B,r.A=U::A ∧ r.B=V::B ∧ U.2=1 ∧ V.2=1 ∧ U≠V) ∧
    (∀ C∈r.parents,C.1≤102 ∧ 1≤C.1 ∧ 16≤len C ∧ RiisP16FiniteGates.h C<2^56*D) := by
  have H:=List.all_eq_true.mp allCaps r hr
  simp only [capCheck,Bool.and_eq_true,decide_eq_true_eq] at H
  have HE := List.all_eq_true.mp H.1.1
  refine ⟨fun C hC=>of_decide_eq_true (HE C (List.mem_append.mpr (Or.inl hC))),
    fun C hC=>of_decide_eq_true (HE C (List.mem_append.mpr (Or.inr hC))),?_,
    fun C hC=>of_decide_eq_true (List.all_eq_true.mp H.2 C hC)⟩
  cases HA:r.A with
  | nil=>simp [HA] at H
  | cons U A=>
    cases HB:r.B with
    | nil=>simp [HB] at H
    | cons V B=>
      have X:=H.1.2
      simp [HA,HB] at X
      exact ⟨U,V,A,B,rfl,rfl,X.1,X.2.1,X.2.2⟩

theorem actual_residual_stats (r : Row) (hr:r∈catalog) (a b : Bits) (n : Nat) (P : List Comp)
    (HA : entries a n=P++r.A) (HB : entries b n=P++r.B) :
    (D:Real)*(mean (lawOf hp hq b n)-mean (lawOf hp hq a n))=(r.mb:Real)-(r.ma:Real) ∧
    (D:Real)*S (lawOf hp hq a n) (lawOf hp hq b n)=(r.S:Real) := by
  have HC:=row_caps r hr
  have Hs:=all_stats r hr
  have H1:=mean_scaled r.A (fun C hC=>(HC.1 C hC).1)
  have H2:=mean_scaled r.B (fun C hC=>(HC.2.1 C hC).1)
  have H3:=signedL1_scaled r.A r.B n
    (fun C hC=>⟨(HC.1 C hC).1,(HC.1 C hC).2,rep_len a n _ (entries_rep a n) C (by rw [HA];exact List.mem_append.mpr (Or.inr hC))⟩)
    (fun C hC=>⟨(HC.2.1 C hC).1,(HC.2.1 C hC).2,rep_len b n _ (entries_rep b n) C (by rw [HB];exact List.mem_append.mpr (Or.inr hC))⟩)
  have E:=cancellation_actual a b n P r.A r.B HA HB
  rw [E.1,E.2]
  rw [Hs.1,Hs.2.1,Hs.2.2.2.2]
  exact ⟨by linarith, H3.symm⟩

end RiisCatalogResidualScale
#print axioms RiisCatalogResidualScale.allCaps
#print axioms RiisCatalogResidualScale.actual_residual_stats

