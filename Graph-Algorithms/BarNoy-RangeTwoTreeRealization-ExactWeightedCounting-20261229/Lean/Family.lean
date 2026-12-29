import Implication
import Weighted
import QuotientNormal
namespace Grouped
open Finset
open scoped BigOperators
variable {I G:Type*} [Fintype I] [DecidableEq I]

noncomputable def active (U:I→Bool→Prop) (R:I→I→Bool→Bool→Prop):Finset I:=by
  classical
  exact univ.filter (fun i=>∃ x:Assignment I,Flippable U R i x)

theorem mem_active (U:I→Bool→Prop) (R:I→I→Bool→Bool→Prop) (i:I):
    i∈active U R ↔ ∃ x:Assignment I,Flippable U R i x:=by
  classical
  simp [active]

noncomputable def witness (U:I→Bool→Prop) (R:I→I→Bool→Bool→Prop) (i:active U R):Assignment I:=
  Classical.choose ((mem_active U R i.val).1 i.property)

theorem witness_flippable (U:I→Bool→Prop) (R:I→I→Bool→Bool→Prop) (i:active U R):
    Flippable U R i.val (witness U R i):=Classical.choose_spec ((mem_active U R i.val).1 i.property)

noncomputable def family (g:I→G) (U:I→Bool→Prop) (R:I→I→Bool→Bool→Prop):
    Finset (Finset (Assignment I)):=by
  classical
  exact (active U R).attach.image (fun i=>fiberSet g U R (g i.val) (witness U R i))

theorem mem_family (g:I→G) (U:I→Bool→Prop) (R:I→I→Bool→Bool→Prop)
    (C:Finset (Assignment I)):
    C∈family g U R ↔ ∃ i:active U R,C=fiberSet g U R (g i.val) (witness U R i):=by
  classical
  simp only [family,Finset.mem_image,Finset.mem_attach,true_and]
  constructor
  · rintro ⟨i,hi⟩; exact ⟨i,hi.symm⟩
  · rintro ⟨i,hi⟩; exact ⟨i,hi.symm⟩

theorem family_card (g:I→G) (U:I→Bool→Prop) (R:I→I→Bool→Bool→Prop):
    (family g U R).card≤Fintype.card I:=by
  classical
  unfold family
  calc
    _≤(active U R).attach.card:=Finset.card_image_le
    _=(active U R).card:=Finset.card_attach
    _≤Fintype.card I:=Finset.card_le_univ _

theorem family_pair_intersection (g:I→G) (U:I→Bool→Prop) (R:I→I→Bool→Bool→Prop)
    (C D:Finset (Assignment I)) (hc:C∈family g U R) (hd:D∈family g U R) (hne:C≠D):
    (C∩D).card≤1:=by
  classical
  obtain ⟨i,hi⟩:=(mem_family g U R C).1 hc
  obtain ⟨j,hj⟩:=(mem_family g U R D).1 hd
  rw [hi,hj]
  by_cases hg:g i.val=g j.val
  · by_cases h:(fiberSet g U R (g i.val) (witness U R i) ∩
      fiberSet g U R (g j.val) (witness U R j)).Nonempty
    · rw [←hg] at h
      have hh:=same_fiber_intersect_equal g U R (g i.val) (witness U R i) (witness U R j) h
      exact False.elim (hne (hi.trans (hh.trans (by rw [hg,hj]))))
    · have h0:=Finset.not_nonempty_iff_eq_empty.mp h
      rw [h0,Finset.card_empty]
      decide
  · exact different_fiber_card g U R (g i.val) (g j.val) hg (witness U R i) (witness U R j)

theorem family_cube (g:I→G) (U:I→Bool→Prop) (R:I→I→Bool→Bool→Prop)
    (hn:Normal g R) (C:Finset (Assignment I)) (hc:C∈family g U R):
    ∃ dom:I→Finset Bool,C=Fintype.piFinset dom:=by
  obtain ⟨i,hi⟩:=(mem_family g U R C).1 hc
  exact ⟨domains g U R (g i.val) (witness U R i),hi.trans (fiber_finset_pi g U R hn _ _)⟩

theorem family_union (g:I→G) (U:I→Bool→Prop) (R:I→I→Bool→Bool→Prop)
    (hn:Normal g R) (hcover:∀ x:Assignment I,Sat U R x→∃ i,Flippable U R i x):
    modelSet U R=(family g U R).biUnion id:=by
  classical
  ext x
  rw [mem_modelSet,Finset.mem_biUnion]
  constructor
  · intro hx
    obtain ⟨i,hi⟩:=hcover x hx
    have hai:i∈active U R:=(mem_active U R i).2 ⟨x,hi⟩
    let j:active U R:=⟨i,hai⟩
    have hW:=witness_flippable U R j
    have hf: Fiber g U R (g i) (witness U R j) x:=
      (flippable_fiber g U R hn i (witness U R j) hW x).1 hi
    exact ⟨fiberSet g U R (g i) (witness U R j),
      (mem_family g U R _).2 ⟨j,rfl⟩,(mem_fiberSet _ _ _ _ _ _).2 hf⟩
  · rintro ⟨C,hC,hx⟩
    obtain ⟨i,hi⟩:=(mem_family g U R C).1 hC
    rw [hi] at hx
    exact ((mem_fiberSet _ _ _ _ _ _).1 hx).1

theorem grouped_cube_decomposition (g:I→G) (U:I→Bool→Prop) (R:I→I→Bool→Bool→Prop)
    (hn:Normal g R)
    (E:Literal I→Literal I→Prop) (rank:Literal I→ℕ)
    (hcontra:∀ a b,E a b→E (negLit b) (negLit a))
    (hrank:∀ a b,E a b→a≠b→ rank a<rank b)
    (heq:∀ x:Assignment I,Sat U R x ↔ ImpSat E x)
    (hmodels:∃ x y:Assignment I,Sat U R x ∧ Sat U R y ∧ x≠y):
    ∃ C:Finset (Finset (Assignment I)),
      C.card≤Fintype.card I ∧ modelSet U R=C.biUnion id ∧
      (∀ S∈C,∃ dom:I→Finset Bool,S=Fintype.piFinset dom) ∧
      (∀ S∈C,∀ T∈C,S≠T→(S∩T).card≤1):=by
  have hcover:=coverage_from_rank E rank hcontra hrank U R heq hmodels
  exact ⟨family g U R,family_card g U R,family_union g U R hn hcover,
    fun S hS=>family_cube g U R hn S hS,
    fun S hS T hT hne=>family_pair_intersection g U R S T hS hT hne⟩

end Grouped

#print axioms Grouped.mem_active
#print axioms Grouped.witness_flippable
#print axioms Grouped.mem_family
#print axioms Grouped.family_card
#print axioms Grouped.family_pair_intersection
#print axioms Grouped.family_cube
#print axioms Grouped.family_union
#print axioms Grouped.grouped_cube_decomposition
