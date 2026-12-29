import Criterion
namespace Roommates
open Finset
variable {V : Type*} {c : ℕ} {G : Instance V c}

def topSet (C : Coloring G) (s : ℕ) (v : V) : Finset (Fin c) :=
  univ.filter (fun h=>((C.col v).symm h).val<s)

def bottomSet (C : Coloring G) (s : ℕ) (v : V) : Finset (Fin c) :=
  univ.filter (fun h=>c-s≤((C.col v).symm h).val)

theorem top_mem (C : Coloring G) (s : ℕ) (v : V) (h : Fin c) :
    h∈topSet C s v ↔ ((C.col v).symm h).val<s := by simp [topSet]

theorem bottom_mem (C : Coloring G) (s : ℕ) (v : V) (h : Fin c) :
    h∈bottomSet C s v ↔ c-s≤((C.col v).symm h).val := by simp [bottomSet]

theorem top_bottom_disjoint (C : Coloring G) (s : ℕ) (hs : 2*s≤c) (v : V) :
    Disjoint (topSet C s v) (bottomSet C s v) := by
  apply Finset.disjoint_left.2
  intro h ht hb
  rw [top_mem] at ht
  rw [bottom_mem] at hb
  omega

theorem top_exact (C : Coloring G) (v : V) (r : Fin c) :
    topSet C r.val v=better C v r := by
  ext h
  rw [top_mem,mem_better]
  rfl

theorem bottom_exact (C : Coloring G) (v : V) (r : Fin c) :
    bottomSet C r.val v=worse C v r.rev := by
  ext h
  rw [bottom_mem,mem_worse,Fin.lt_def,Fin.val_rev]
  have hr:=r.isLt
  omega

theorem top_card (C : Coloring G) (s : ℕ) (hs : s<c) (v : V) :
    (topSet C s v).card=s := by
  let r : Fin c:=⟨s,hs⟩
  change (topSet C r.val v).card=s
  rw [top_exact,better,card_image_of_injective _ (C.col v).injective,Fin.card_Iio]

theorem bottom_card (C : Coloring G) (s : ℕ) (hs : s<c) (v : V) :
    (bottomSet C s v).card=s := by
  let r : Fin c:=⟨s,hs⟩
  change (bottomSet C r.val v).card=s
  rw [bottom_exact,worse,card_image_of_injective _ (C.col v).injective,Fin.card_Ioi,Fin.val_rev]
  change c-1-(c-(s+1))=s
  omega

-- The rank-(s+1) (one-based) connector transfers the top/bottom s-set directly.
theorem middle_transfer_set (C : Coloring G) (hs : ∀ v r,better C v r=worse C (G.nbr v r) r.rev)
    (v : V) (r : Fin c) :
    topSet C r.val v=bottomSet C r.val (G.nbr v r) := by
  rw [top_exact,bottom_exact,hs v r]

-- The rank-s (one-based) connector transfers by adjoining its own color.
theorem edge_transfer_set (C : Coloring G) (hs : ∀ v r,better C v r=worse C (G.nbr v r) r.rev)
    (v : V) (r : Fin c) :
    topSet C (r.val+1) v=bottomSet C (r.val+1) (G.nbr v r) := by
  have hpref : ∀ h, (C.col v).symm h<r ↔ r.rev<(C.col (G.nbr v r)).symm h := by
    intro h
    rw [←mem_better,←mem_worse,hs v r]
  have hsame : ∀ h, (C.col v).symm h=r ↔ (C.col (G.nbr v r)).symm h=r.rev := by
    intro h
    rw [Equiv.symm_apply_eq,Equiv.symm_apply_eq,C.shared v r]
  ext h
  rw [top_mem,bottom_mem]
  have hpr := hpref h
  have he := hsame h
  rw [Fin.lt_def,Fin.lt_def,Fin.val_rev] at hpr
  have hval : ((C.col v).symm h).val=r.val ↔ ((C.col (G.nbr v r)).symm h).val=r.rev.val := by
    simpa only [Fin.ext_iff] using he
  rw [Fin.val_rev] at hval
  have hr:=r.isLt
  omega

end Roommates
#print axioms Roommates.topSet
#print axioms Roommates.bottomSet
#print axioms Roommates.top_mem
#print axioms Roommates.bottom_mem
#print axioms Roommates.top_bottom_disjoint
#print axioms Roommates.top_exact
#print axioms Roommates.bottom_exact
#print axioms Roommates.top_card
#print axioms Roommates.bottom_card
#print axioms Roommates.middle_transfer_set
#print axioms Roommates.edge_transfer_set
