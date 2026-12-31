import Spin.Filtration
namespace Spin
set_option linter.unusedSectionVars false
variable {ι : Type*} [DecidableEq ι]

def carrierChoices (T D : Finset ι) (t : ℕ) : Finset (Finset ι) :=
  (T.powersetCard (D.card+t)).filter (fun C=>D⊆C)

theorem source_carrier_choice_bijection (T D : Finset ι) (hD : D⊆T) (t : ℕ) :
    carrierChoices T D t=((T\D).powersetCard t).image (fun A=>D∪A) := by
  ext C
  simp only [carrierChoices,Finset.mem_filter,Finset.mem_powersetCard,Finset.mem_image]
  constructor
  · rintro ⟨⟨hC,hcard⟩,hDC⟩
    refine ⟨C\D,⟨?_,?_⟩,Finset.union_sdiff_of_subset hDC⟩
    · intro x hx
      obtain ⟨hx,hnd⟩ := Finset.mem_sdiff.mp hx
      exact Finset.mem_sdiff.mpr ⟨hC hx,hnd⟩
    · rw [Finset.card_sdiff_of_subset hDC,hcard]; omega
  · rintro ⟨A,⟨hA,hcard⟩,rfl⟩
    have hd : Disjoint D A := Finset.disjoint_left.mpr (fun x hx hAx=>(Finset.mem_sdiff.mp (hA hAx)).2 hx)
    exact ⟨⟨Finset.union_subset hD (hA.trans Finset.sdiff_subset),by rw [Finset.card_union_of_disjoint hd,hcard]⟩,Finset.subset_union_left⟩

theorem source_carrier_count (T D : Finset ι) (hD : D⊆T) (t : ℕ) :
    (carrierChoices T D t).card=(T.card-D.card).choose t := by
  rw [source_carrier_choice_bijection T D hD,Finset.card_image_of_injOn,
      Finset.card_powersetCard,Finset.card_sdiff_of_subset hD]
  intro A hA B hB he
  have hd (X : Finset ι) (hx : X∈(T\D).powersetCard t) : Disjoint D X :=
    Finset.disjoint_left.mpr (fun x hdx hxx=>(Finset.mem_sdiff.mp ((Finset.mem_powersetCard.mp hx).1 hxx)).2 hdx)
  have h := congrArg (fun s : Finset ι=>s\D) he
  change (D∪A)\D=(D∪B)\D at h
  rw [Finset.union_sdiff_cancel_left (hd A hA),Finset.union_sdiff_cancel_left (hd B hB)] at h
  exact h

end Spin

namespace Spin
open scoped BigOperators
variable {ι G : Type*} [DecidableEq ι] [Group G]
variable (θ : G→*Equiv.Perm ι) (z : G) (hz : θ z=1) (hc : ∀ g,z*g=g*z)

noncomputable def carrierFrom {D C : Finset ι} (g : G) (hm : ∀ x∉D,θ g x=x) (hDC : D⊆C) :
    Carrier θ := ⟨C,g,fun x hx=>hm x (fun h=>hx (hDC h))⟩

noncomputable def fixedLiftCarrierSum (T D : Finset ι) (t : ℕ) (g : G)
    (hm : ∀ x∉D,θ g x=x) : SpinAlgebra θ z hz hc :=
  ∑ C ∈ (carrierChoices T D t).attach,
    spinBasis θ z hz hc (carrierFrom θ g hm (Finset.mem_filter.mp C.property).2)

theorem source_forget_fixed_lift_sum (T D : Finset ι) (hD : D⊆T) (t : ℕ) (g : G)
    (hm : ∀ x∉D,θ g x=x) :
    sourceForget θ z hz hc (fixedLiftCarrierSum θ z hz hc T D t g hm)=
      (T.card-D.card).choose t • signedBasis z hc g := by
  unfold fixedLiftCarrierSum
  rw [map_sum]
  have h (C : { C // C ∈ carrierChoices T D t}) :
      sourceForget θ z hz hc (spinBasis θ z hz hc (carrierFrom θ g hm (Finset.mem_filter.mp C.property).2))=
      signedBasis z hc g := source_forget_basis _ _ _ _ _
  simp only [h,Finset.sum_const,Finset.card_attach,source_carrier_count T D hD]

end Spin

#print axioms Spin.source_carrier_choice_bijection
#print axioms Spin.source_carrier_count
#print axioms Spin.source_forget_fixed_lift_sum
