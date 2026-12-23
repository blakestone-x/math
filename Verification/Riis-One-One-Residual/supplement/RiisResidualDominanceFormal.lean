import Mathlib
import RiisResidualStrippingFormal
import RiisP16RankAssemblyFormal
open Finset Classical
noncomputable section
namespace RiisResidualDominance
open RiisUnequal RiisProfile RiisP16Normalization RiisRenewalMean RiisActualRank RiisKernelIdentity
open RiisP16FiniteGates RiisProfileLists RiisCatalogActual RiisResidualStripping RiisP16RankAssembly
set_option maxHeartbeats 3000000

theorem listMean_nonneg (T : List Comp) : 0≤listMean T := by
  unfold listMean
  induction T with
  | nil=>simp
  | cons X T ih=>simp only [List.map_cons,List.sum_cons];exact add_nonneg (list_weight_nonneg X) ih

theorem listMean_mem_ge (P : List Comp) (C : Comp) (H : C∈P) : weight C≤listMean P := by
  induction P with
  | nil=>simp at H
  | cons A T ih=>
    have HT := listMean_nonneg T
    unfold listMean at *
    simp only [List.map_cons,List.sum_cons]
    rcases List.mem_cons.mp H with rfl|H
    · linarith
    · have E:=ih H
      linarith [list_weight_nonneg A]

theorem listMass_mem_ge (P : List Comp) (C : Comp) (H : C∈P) :
    weight C≤listMass P (len C) := by
  unfold listMass
  apply listMean_mem_ge
  exact List.mem_filter.mpr ⟨H,by simp⟩

theorem listMass_empty_above (P : List Comp) (j : Nat) (H : ∀ C∈P,len C < j) :
    listMass P j=0 := by
  have E : P.filter (fun c=>len c==j)=[]:=by
    apply List.filter_eq_nil_iff.mpr
    intro C HC
    have h:=H C HC
    simp [show len C≠j by omega]
  simp [listMass,listMean,E]

theorem listMass_prefix_le (P : List Comp) (n k : Nat) (hk:k≤n) (H:∀ C∈P,len C≤n) :
    (∑ d∈range k,listMass P (n-d))≤listMean P := by
  have E : (∑ d∈range k,listMass P (n-d))≤∑ d∈range n,listMass P (n-d) :=
    sum_le_sum_of_subset_of_nonneg (range_mono hk) (fun d hd hnot=>listMass_nonneg P _)
  have F : (∑ d∈range n,listMass P (n-d))=∑ j∈range n,listMass P (j+1) := by
    rw [←sum_range_reflect]
    apply sum_congr rfl
    intro i hi
    congr 1
    have:=mem_range.mp hi;omega
  rw [F] at E
  have G:=listMean_mass P n H
  rw [sum_range_succ'] at G
  linarith [listMass_nonneg P 0]

theorem residual_prefix (a b : Bits) (n k : Nat) (P X Y : List Comp) (hk:k≤n)
    (HA : entries a n=P++X) (HB : entries b n=P++Y) :
    prefixMass (delta (lawOf hp hq a n) (lawOf hp hq b n)) k=
    (∑ d∈range k,listMass Y (n-d))-(∑ d∈range k,listMass X (n-d)) := by
  unfold prefixMass
  rw [←sum_sub_distrib]
  apply sum_congr rfl
  intro d hd
  have hd':d<n:=(mem_range.mp hd).trans_le hk
  unfold delta
  rw [←val_h a n d hd',←val_h b n d hd',←listMass_entries a n,←listMass_entries b n,HA,HB,listMass_append,listMass_append]
  ring

theorem top_dominance (a b : Bits) (n : Nat) (P X Y : List Comp) (C : Comp)
    (HA : entries a n=P++X) (HB : entries b n=P++Y)
    (HC : C∈Y) (Hlen : ∀ A∈X,len A < len C) (Hweight : listMean X < weight C) :
    mean (lawOf hp hq a n) < mean (lawOf hp hq b n) ∧
    ∀ k,k≤n→0≤prefixMass (delta (lawOf hp hq a n) (lawOf hp hq b n)) k := by
  have Hx : ∀ A∈X,len A≤n:=fun A hA=>rep_len a n (entries a n) (entries_rep a n) A (by rw [HA];exact List.mem_append.mpr (Or.inr hA))
  have Hy : ∀ B∈Y,len B≤n:=fun B hB=>rep_len b n (entries b n) (entries_rep b n) B (by rw [HB];exact List.mem_append.mpr (Or.inr hB))
  have hcpos:0<len C:=(entries_mem b n C (by rw [HB];exact List.mem_append.mpr (Or.inr HC))).2.1
  have hcn:=Hy C HC
  have Hμ:=(cancellation_actual a b n P X Y HA HB).1
  refine ⟨by linarith [listMean_mem_ge Y C HC],?_⟩
  intro k hk
  rw [residual_prefix a b n k P X Y hk HA HB]
  have Hnon : 0≤∑ d∈range k,listMass Y (n-d):=sum_nonneg (fun d _=>listMass_nonneg Y _)
  by_cases Hk:n-len C<k
  · have E : weight C≤∑ d∈range k,listMass Y (n-d) := by
      have Em:=listMass_mem_ge Y C HC
      have Es:=single_le_sum (f:=fun d=>listMass Y (n-d)) (fun d _=>listMass_nonneg Y _) (mem_range.mpr Hk : n-len C∈range k)
      change listMass Y (n-(n-len C))≤_ at Es
      rw [Nat.sub_sub_self hcn] at Es
      exact Em.trans Es
    linarith [listMass_prefix_le X n k hk Hx]
  · have Hzero : ∑ d∈range k,listMass X (n-d)=0 := by
      apply sum_eq_zero
      intro d hd
      apply listMass_empty_above
      intro A HA
      have E:=Hlen A HA
      have hd':=mem_range.mp hd
      omega
    rw [Hzero,sub_zero]
    exact Hnon

theorem top_dominance_accepted (a b : Bits) (n : Nat) (P X Y : List Comp) (C : Comp)
    (HA : entries a n=P++X) (HB : entries b n=P++Y)
    (HC : C∈Y) (Hlen : ∀ A∈X,len A < len C) (Hweight : listMean X < weight C) :
    accepted a b n := Or.inr (Or.inr (top_dominance a b n P X Y C HA HB HC Hlen Hweight))

end RiisResidualDominance
#print axioms RiisResidualDominance.top_dominance
#print axioms RiisResidualDominance.top_dominance_accepted

