import Mathlib
import RiisProfileListsFormal
import RiisUniversalPositiveKernelFormal
import RiisTwoOnePairFormal
open Finset Classical
noncomputable section
namespace RiisResidualStripping
open RiisUnequal RiisProfile RiisBorderGeometry RiisBorderCounts RiisDescriptorCoverage RiisRationalSeparation RiisP16MeanInjectivity
open RiisP16FiniteGates RiisCatalogActual RiisProfileLists RiisP16Normalization RiisRenewalMean RiisActualRank RiisKernelIdentity RiisLowCountMeans
set_option maxHeartbeats 3000000

def weight (C : Comp) : Real := 16^C.2*beta^C.1
def listMean (P : List Comp) : Real := (P.map weight).sum
def listMass (P : List Comp) (j : Nat) : Real := listMean (P.filter (fun c=>len c==j))
def listS (P Q : List Comp) (n : Nat) : Real := ∑ j∈range (n+1),|listMass Q j-listMass P j|

theorem listMean_append (A B : List Comp) : listMean (A++B)=listMean A+listMean B := by
  simp [listMean,List.map_append,List.sum_append]

theorem listMass_append (A B : List Comp) (j : Nat) :
    listMass (A++B) j=listMass A j+listMass B j := by
  unfold listMass
  rw [List.filter_append,listMean_append]

theorem listMass_entries (w : Bits) (n j : Nat) :
    listMass (entries w n) j=RiisP16ActualMean.val w n j := by
  unfold listMass
  rw [entries_rep w n j]
  cases E:datum w n j with
  | none=>simp [E,listMean,RiisP16ActualMean.val]
  | some z=>
    have H:=(datum_some_bound w n j z E)
    have H' := datum_some w n j H.2.1 H.2.2
    have Z:z=j-ones w j:=Option.some.inj (E.symm.trans H')
    have O:j-z=ones w j:=by have:=ones_le w j;omega
    rw [border_val w n j ((mem_profile w n j).mpr H.2)]
    simp [listMean,weight,E,Z,O,Nat.sub_sub_self (ones_le w j)]

theorem listMean_mass (P : List Comp) (n : Nat) (H : ∀ C∈P,len C≤n) :
    listMean P=∑ j∈range (n+1),listMass P j := by
  induction P with
  | nil=>simp [listMean,listMass]
  | cons C P ih=>
    have hc:=H C (by simp)
    have hp:∀ D∈P,len D≤n:=fun D hD=>H D (by simp [hD])
    have E (j : Nat) : listMass (C::P) j=listMass P j+(if len C=j then weight C else 0) := by
      unfold listMass
      by_cases H:len C=j <;> simp [List.filter_cons,H,listMean,add_comm]
    simp_rw [E,sum_add_distrib,←ih hp]
    have F : (∑ j∈range (n+1),if len C=j then weight C else 0)=weight C := by
      rw [sum_eq_single (len C)]
      · simp
      · intro b hb h; simp [Ne.symm h]
      · intro h;exact False.elim (h (mem_range.mpr (by omega)))
    rw [F]
    simp [listMean,add_comm]

theorem listMean_entries (w : Bits) (n : Nat) :
    listMean (entries w n)=mean (lawOf hp hq w n) := by
  rw [listMean_mass (entries w n) n (len_cap w n n),RiisTwoOnePair.mean_reindex]
  simp_rw [listMass_entries]

theorem strip_common (A B : List Comp) :
    ∃ P X Y, A=P++X ∧ B=P++Y ∧ (X=[]∨Y=[]∨X.head?≠Y.head?) := by
  induction A generalizing B with
  | nil=>exact ⟨[],[],B,rfl,rfl,Or.inl rfl⟩
  | cons a A ih=>
    cases B with
    | nil=>exact ⟨[],a::A,[],rfl,rfl,Or.inr (Or.inl rfl)⟩
    | cons b B=>
      by_cases H:a=b
      · subst b
        obtain ⟨P,X,Y,HA,HB,HD⟩:=ih B
        exact ⟨a::P,X,Y,by simp [HA],by simp [HB],HD⟩
      · exact ⟨[],a::A,b::B,rfl,rfl,Or.inr (Or.inr (by simp [H]))⟩

theorem strip_actual (a b : Bits) (n : Nat) (hn : 0<n) (H : ones a n=ones b n)
    (Hdiff : entries a n≠entries b n) :
    ∃ P C X Y,
      entries a n=P++C::X ∧ entries b n=P++C::Y ∧
      (X=[]∨Y=[]∨X.head?≠Y.head?) ∧
      (C::X=entries a (len C)) ∧ (C::Y=entries b (len C)) := by
  have HA:=full_head a n hn
  have HB:=full_head b n hn
  rw [←H] at HB
  obtain ⟨P,X,Y,HA',HB',HD⟩:=strip_common (entriesUpTo a n (n-1)) (entriesUpTo b n (n-1))
  let Q:=(n-ones a n,ones a n)::P
  have HQA:entries a n=Q++X:=by simp [HA,HA',Q]
  have HQB:entries b n=Q++Y:=by simp [HB,HB',Q]
  have Hq : Q≠[]:=by simp [Q]
  cases hC:Q.getLast? with
  | none=>exact False.elim (Hq (List.getLast?_eq_none_iff.mp hC))
  | some C=>
    obtain ⟨R,HR⟩:=List.getLast?_eq_some_iff.mp hC
    rw [HR,List.append_assoc,List.singleton_append] at HQA HQB
    exact ⟨R,C,X,Y,HQA,HQB,HD,suffix_cut a n R C X HQA,suffix_cut b n R C Y HQB⟩

theorem cancellation_actual (a b : Bits) (n : Nat) (P X Y : List Comp)
    (HA : entries a n=P++X) (HB : entries b n=P++Y) :
    mean (lawOf hp hq b n)-mean (lawOf hp hq a n)=listMean Y-listMean X ∧
    S (lawOf hp hq a n) (lawOf hp hq b n)=listS X Y n := by
  constructor
  · rw [←listMean_entries a n,←listMean_entries b n,HA,HB,listMean_append,listMean_append]
    ring
  · rw [RiisTwoOneProfile.mass_reindex]
    simp_rw [←listMass_entries a n,←listMass_entries b n,HA,HB,listMass_append]
    unfold listS
    apply sum_congr rfl
    intro j hj
    congr 1
    ring

theorem list_weight_nonneg (C : Comp) : 0≤weight C := by unfold weight beta;positivity

theorem listMass_nonneg (P : List Comp) (j : Nat) : 0≤listMass P j := by
  unfold listMass listMean
  induction (P.filter (fun c=>len c==j)) with
  | nil=>simp
  | cons C T ih=>simp only [List.map_cons,List.sum_cons];exact add_nonneg (list_weight_nonneg C) ih

theorem residual_mass_upper (P Q : List Comp) (n : Nat) (HP : ∀ C∈P,len C≤n) (HQ : ∀ C∈Q,len C≤n) :
    listS P Q n≤listMean P+listMean Q := by
  unfold listS
  rw [listMean_mass P n HP,listMean_mass Q n HQ,←sum_add_distrib]
  apply sum_le_sum
  intro j hj
  have H1:=listMass_nonneg P j
  have H2:=listMass_nonneg Q j
  exact abs_le.mpr ⟨by linarith,by linarith⟩

end RiisResidualStripping
#print axioms RiisResidualStripping.strip_actual
#print axioms RiisResidualStripping.cancellation_actual
#print axioms RiisResidualStripping.residual_mass_upper

