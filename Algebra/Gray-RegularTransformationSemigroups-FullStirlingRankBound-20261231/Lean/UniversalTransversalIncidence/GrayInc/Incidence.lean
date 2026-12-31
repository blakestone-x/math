import GrayInc.Fibers
namespace GrayInc
open Finset
open scoped BigOperators
variable {α : Type*} [Fintype α] [DecidableEq α]
noncomputable section
abbrev Neighborhood (U : Finset (Finset α)) :=
  {P : Finset (Finset α) // valid P ∧ ∃ Y∈U,transversal P Y}

def EdgesLeft (U : Finset (Finset α)) :=
  Σ Y : U,{P : Finset (Finset α) // valid P ∧ transversal P Y.val}

def EdgesRight (U : Finset (Finset α)) :=
  Σ P : Neighborhood U,{Y : U // transversal P.val Y.val}

def edgeEquiv (U : Finset (Finset α)) : EdgesLeft U ≃ EdgesRight U :=
  ⟨fun ⟨Y,P⟩=>⟨⟨P.val,P.property.1,Y.val,Y.property,P.property.2⟩,⟨Y,P.property.2⟩⟩,
   fun ⟨P,Y⟩=>⟨Y.val,⟨P.val,P.property.1,Y.property⟩⟩,
   fun _=>rfl,fun _=>rfl⟩

theorem neighborhood_rank {U : Finset (Finset α)} {r : ℕ} (hU : ∀ Y∈U,Y.card=r) (P : Neighborhood U) :
    P.val.card=r := by
  obtain ⟨Y,hY,hP⟩ := P.property.2
  exact (transversal_part_card P.property.1 hP).trans (hU Y hY)

theorem edge_count_left {U : Finset (Finset α)} {r : ℕ} (hU : ∀ Y∈U,Y.card=r) :
    Nat.card (EdgesLeft U)=U.card*r^(Fintype.card α-r) := by
  classical
  letI (Y : U) : Fintype {P : Finset (Finset α) // valid P ∧ transversal P Y.val} := Fintype.ofFinite _
  letI : Fintype (EdgesLeft U) := by unfold EdgesLeft; infer_instance
  rw [Nat.card_eq_fintype_card]
  change Fintype.card (Σ Y : U,{P : Finset (Finset α) // valid P ∧ transversal P Y.val})=_
  rw [Fintype.card_sigma]
  have h (Y : U) : Fintype.card {P : Finset (Finset α) // valid P ∧ transversal P Y.val} = r^(Fintype.card α-r) := by
    rw [←Nat.card_eq_fintype_card,kernel_degree,hU Y.val Y.property]
  simp_rw [h,Finset.sum_const,card_univ,Fintype.card_coe,nsmul_eq_mul]
  rfl

theorem edge_count_right {U : Finset (Finset α)} {r : ℕ} (hU : ∀ Y∈U,Y.card=r) :
    Nat.card (EdgesRight U)≤Nat.card (Neighborhood U)*2^(Fintype.card α-r) := by
  classical
  letI : Fintype (Neighborhood U) := Fintype.ofFinite _
  letI (P : Neighborhood U) : Fintype {Y : U // transversal P.val Y.val} := Fintype.ofFinite _
  letI : Fintype (EdgesRight U) := by unfold EdgesRight; infer_instance
  rw [Nat.card_eq_fintype_card,Nat.card_eq_fintype_card]
  change Fintype.card (Σ P : Neighborhood U,{Y : U // transversal P.val Y.val})≤_
  rw [Fintype.card_sigma]
  have h (P : Neighborhood U) : Fintype.card {Y : U // transversal P.val Y.val}≤2^(Fintype.card α-r) := by
    letI : Fintype {Y : Finset α // transversal P.val Y} := Fintype.ofFinite _
    have hle := Fintype.card_le_of_injective
      (fun Y : {Y : U // transversal P.val Y.val}=> (⟨Y.val.val,Y.property⟩ : {Y : Finset α // transversal P.val Y}))
      (fun _ _ he=>Subtype.ext (Subtype.ext (congrArg (fun z : {Y : Finset α // transversal P.val Y}=>z.val) he)))
    have hb := transversal_degree_bound P.property.1
    rw [neighborhood_rank hU P,Nat.card_eq_fintype_card] at hb
    exact hle.trans hb
  calc
    _ ≤ ∑ _P : Neighborhood U,2^(Fintype.card α-r) := Finset.sum_le_sum (fun _ _=>h _)
    _ = _ := by simp

theorem transversal_expansion {U : Finset (Finset α)} {r : ℕ} (hU : ∀ Y∈U,Y.card=r) :
    U.card*r^(Fintype.card α-r)≤Nat.card (Neighborhood U)*2^(Fintype.card α-r) := by
  rw [←edge_count_left hU,Nat.card_congr (edgeEquiv U)]
  exact edge_count_right hU

end
end GrayInc

#print axioms GrayInc.Neighborhood
#print axioms GrayInc.EdgesLeft
#print axioms GrayInc.EdgesRight
#print axioms GrayInc.edgeEquiv
#print axioms GrayInc.neighborhood_rank
#print axioms GrayInc.edge_count_left
#print axioms GrayInc.edge_count_right
#print axioms GrayInc.transversal_expansion
