import Mathlib.Data.Fintype.Sum
import Mathlib.Data.Finset.Card
import Mathlib.Data.Finset.Sum
import Mathlib.Data.Fintype.Sigma
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Option
import Mathlib.Tactic.Ring

namespace AffineBearing
open Finset

variable {P L C : Type*} [Fintype P] [Fintype L]
  [DecidableEq P] [DecidableEq L] [DecidableEq C]

structure Plane (P L C : Type*) [Fintype P] [Fintype L] [DecidableEq P] [DecidableEq L] [DecidableEq C] where
  inc : P → L → Prop
  decInc : DecidableRel inc
  cls : L → C
  q : ℕ
  qpos : 0 < q
  pointCard : Fintype.card P = q*q
  lineCard : Fintype.card L = q*(q+1)
  lineSize : ∀ l, (Finset.univ.filter fun p => @decide (inc p l) (decInc p l)).card = q
  pointSize : ∀ p, (Finset.univ.filter fun l => @decide (inc p l) (decInc p l)).card = q+1
  classSize : ∀ l, (Finset.univ.filter fun m => cls m = cls l).card = q
  join : ∀ p r, p ≠ r → ∃! l, inc p l ∧ inc r l
  meet : ∀ l m, cls l ≠ cls m → ∃! p, inc p l ∧ inc p m
  parallelThrough : ∀ p l, ∃! m, inc p m ∧ cls m = cls l
  disjoint : ∀ p l m, inc p l → inc p m → cls l = cls m → l = m

namespace Plane

variable (A : Plane P L C)
local instance : DecidableRel A.inc := A.decInc

def adj : P ⊕ L → P ⊕ L → Prop
 | .inl _, .inl _ => False
 | .inl p, .inr l => A.inc p l
 | .inr l, .inl p => A.inc p l
 | .inr l, .inr m => l ≠ m ∧ A.cls l = A.cls m

instance : DecidableRel A.adj := fun x y => by cases x <;> cases y <;> unfold adj <;> infer_instance

theorem adj_symm {x y} (h : A.adj x y) : A.adj y x := by
  cases x <;> cases y <;> simp only [adj] at *
  · exact h
  · exact h
  · exact ⟨h.1.symm,h.2.symm⟩

theorem adj_irrefl (x : P ⊕ L) : ¬ A.adj x x := by cases x <;> simp [adj]

theorem nonadj_unique_common (x y : P ⊕ L) (hne : x ≠ y) (hn : ¬ A.adj x y) :
    ∃! z, A.adj x z ∧ A.adj z y := by
  cases x with
  | inl p =>
    cases y with
    | inl r =>
      obtain ⟨l, hl, hu⟩ := A.join p r (fun h => hne (congrArg Sum.inl h))
      refine ⟨Sum.inr l, hl, ?_⟩
      intro z hz
      cases z with
      | inl s => exact False.elim hz.1
      | inr m => exact congrArg Sum.inr (hu m hz)
    | inr l =>
      obtain ⟨m, hm, hu⟩ := A.parallelThrough p l
      have hn' : ¬ A.inc p l := hn
      have hml : m ≠ l := fun e => hn' (e ▸ hm.1)
      refine ⟨Sum.inr m, ⟨hm.1,hml,hm.2⟩, ?_⟩
      intro z hz
      cases z with
      | inl s => exact False.elim hz.1
      | inr n => exact congrArg Sum.inr (hu n ⟨hz.1,hz.2.2⟩)
  | inr l =>
    cases y with
    | inl p =>
      obtain ⟨m, hm, hu⟩ := A.parallelThrough p l
      have hn' : ¬ A.inc p l := hn
      have hml : m ≠ l := fun e => hn' (e ▸ hm.1)
      refine ⟨Sum.inr m, ⟨⟨hml.symm,hm.2.symm⟩,hm.1⟩, ?_⟩
      intro z hz
      cases z with
      | inl s => exact False.elim hz.2
      | inr n => exact congrArg Sum.inr (hu n ⟨hz.2,hz.1.2.symm⟩)
    | inr m =>
      have hlm : l ≠ m := fun h => hne (congrArg Sum.inr h)
      have hc : A.cls l ≠ A.cls m := fun h => hn ⟨hlm,h⟩
      obtain ⟨p,hp,hu⟩ := A.meet l m hc
      refine ⟨Sum.inl p,hp,?_⟩
      intro z hz
      cases z with
      | inl r => exact congrArg Sum.inl (hu r hz)
      | inr n => exact False.elim (hc (hz.1.2.trans hz.2.2))

def neighbors (x : P ⊕ L) : Finset (P ⊕ L) := univ.filter (A.adj x)

def onPoints (l : L) : Finset P := univ.filter (fun p => A.inc p l)
def onLines (p : P) : Finset L := univ.filter (A.inc p)
def parallelLines (l : L) : Finset L := univ.filter (fun m => A.cls m = A.cls l)

theorem onPoints_card (l : L) : (A.onPoints l).card = A.q := by
  simpa [onPoints] using A.lineSize l

theorem onLines_card (p : P) : (A.onLines p).card = A.q+1 := by
  simpa [onLines] using A.pointSize p

theorem parallelLines_card (l : L) : (A.parallelLines l).card = A.q := A.classSize l

theorem self_parallel (l : L) : l ∈ A.parallelLines l := by simp [parallelLines]

theorem point_neighbors (p : P) :
    A.neighbors (.inl p) = (∅ : Finset P).disjSum (A.onLines p) := by
  ext x; cases x <;> simp [neighbors, adj, onLines]

theorem line_neighbors (l : L) :
    A.neighbors (.inr l) = (A.onPoints l).disjSum ((A.parallelLines l).erase l) := by
  ext x; cases x <;> simp [neighbors, adj, onPoints,parallelLines,eq_comm]

theorem degree_point (p : P) : (A.neighbors (.inl p)).card = A.q+1 := by
  rw [A.point_neighbors, card_disjSum, card_empty, Nat.zero_add, A.onLines_card]

theorem degree_line (l : L) : (A.neighbors (.inr l)).card = 2*A.q-1 := by
  rw [A.line_neighbors, card_disjSum,card_erase_of_mem (A.self_parallel l),A.onPoints_card,A.parallelLines_card]
  have h := A.qpos
  omega

def children (x y : P ⊕ L) : Finset (P ⊕ L) :=
  univ.filter (fun z => A.adj y z ∧ z ≠ x ∧ ¬ A.adj x z)

theorem children_point_line (p : P) (l : L) (h : A.inc p l) :
  A.children (.inl p) (.inr l) =
    ((A.onPoints l).erase p).disjSum ((A.parallelLines l).erase l) := by
  ext z
  cases z with
  | inl r => simp [children,adj,onPoints,and_comm]
  | inr m =>
    simp [children,adj,parallelLines]
    constructor
    · rintro ⟨⟨hm,hc⟩,_⟩
      exact ⟨Ne.symm hm,hc.symm⟩
    · rintro ⟨hm,hc⟩
      refine ⟨⟨Ne.symm hm,hc.symm⟩,?_⟩
      intro hp
      exact hm (A.disjoint p m l hp h hc)

theorem children_line_point (l : L) (p : P) (h : A.inc p l) :
  A.children (.inr l) (.inl p) =
    (∅ : Finset P).disjSum ((A.onLines p).erase l) := by
  ext z
  cases z with
  | inl r => simp [children,adj]
  | inr m =>
    simp [children,adj,onLines]
    constructor
    · rintro ⟨hm,hne,_⟩
      exact ⟨hne,hm⟩
    · rintro ⟨hne,hm⟩
      refine ⟨hm,hne,?_⟩
      intro _
      exact fun hc => hne (A.disjoint p m l hm h hc.symm)

theorem children_line_line (l m : L) (hne : l ≠ m) (hc : A.cls l = A.cls m) :
  A.children (.inr l) (.inr m) =
    (A.onPoints m).disjSum (∅ : Finset L) := by
  ext z
  cases z with
  | inl p =>
    simp [children,adj,onPoints]
    intro hp hl
    exact hne (A.disjoint p l m hl hp hc)
  | inr n =>
    simp [children,adj]
    intro _ hcn hn
    exact ⟨Ne.symm hn,hc.trans hcn⟩

theorem point_branch_count (p : P) (l : L) (h : A.inc p l) :
    (A.children (.inl p) (.inr l)).card = 2*A.q-2 := by
  have hp : p ∈ A.onPoints l := by simp [onPoints,h]
  rw [A.children_point_line p l h,card_disjSum,card_erase_of_mem hp,card_erase_of_mem (A.self_parallel l),
    A.onPoints_card,A.parallelLines_card]
  have hq := A.qpos
  omega

theorem line_point_branch_count (l : L) (p : P) (h : A.inc p l) :
    (A.children (.inr l) (.inl p)).card = A.q := by
  have hl : l ∈ A.onLines p := by simp [onLines,h]
  rw [A.children_line_point l p h,card_disjSum,card_empty,card_erase_of_mem hl,A.onLines_card]
  omega

theorem line_line_branch_count (l m : L) (hne : l ≠ m) (hc : A.cls l = A.cls m) :
    (A.children (.inr l) (.inr m)).card = A.q := by
  rw [A.children_line_line l m hne hc,card_disjSum,card_empty,A.onPoints_card,Nat.add_zero]

theorem card_vertices : Fintype.card (P ⊕ L) = A.q*A.q + A.q*(A.q+1) := by
  rw [Fintype.card_sum,A.pointCard,A.lineCard]

variable {P' L' C' : Type*} [Fintype P'] [Fintype L'] [DecidableEq P'] [DecidableEq L'] [DecidableEq C']
variable (B : Plane P' L' C')

theorem degree_preserved (e : (P ⊕ L) ≃ (P' ⊕ L'))
    (he : ∀ x y, A.adj x y ↔ B.adj (e x) (e y)) (x : P ⊕ L) :
    (A.neighbors x).card = (B.neighbors (e x)).card := by
  have hm : (A.neighbors x).map e.toEmbedding = B.neighbors (e x) := by
    ext z
    simp only [mem_map,neighbors,mem_filter,mem_univ,true_and,Equiv.toEmbedding_apply]
    constructor
    · rintro ⟨y,hy,rfl⟩
      exact (he x y).1 hy
    · intro hz
      exact ⟨e.symm z,(he x (e.symm z)).2 (by simpa using hz),e.apply_symm_apply z⟩
  rw [← hm,card_map]

theorem point_type_preserved (hq : A.q = B.q) (hgt : 2 < A.q)
    (e : (P ⊕ L) ≃ (P' ⊕ L')) (he : ∀ x y, A.adj x y ↔ B.adj (e x) (e y)) (p : P) :
    ∃ r : P', e (.inl p) = .inl r := by
  have hd := degree_preserved A B e he (.inl p)
  rw [A.degree_point] at hd
  cases hx : e (Sum.inl p) with
  | inl r => exact ⟨r,rfl⟩
  | inr l =>
    rw [hx,B.degree_line] at hd
    omega

theorem line_type_preserved (hq : A.q = B.q) (hgt : 2 < A.q)
    (e : (P ⊕ L) ≃ (P' ⊕ L')) (he : ∀ x y, A.adj x y ↔ B.adj (e x) (e y)) (l : L) :
    ∃ m : L', e (.inr l) = .inr m := by
  have hd := degree_preserved A B e he (.inr l)
  rw [A.degree_line] at hd
  cases hx : e (Sum.inr l) with
  | inr m => exact ⟨m,rfl⟩
  | inl r =>
    rw [hx,B.degree_point] at hd
    omega

theorem incidence_preserved (e : (P ⊕ L) ≃ (P' ⊕ L'))
    (he : ∀ x y, A.adj x y ↔ B.adj (e x) (e y))
    (p : P) (l : L) (r : P') (m : L')
    (hp : e (.inl p) = .inl r) (hl : e (.inr l) = .inr m) :
    A.inc p l ↔ B.inc r m := by
  simpa only [adj,hp,hl] using he (.inl p) (.inr l)

theorem unique_child_branch (x z : P ⊕ L) (hne : x ≠ z) (hn : ¬ A.adj x z) :
    ∃! y, y ∈ A.neighbors x ∧ z ∈ A.children x y := by
  obtain ⟨y,hy,hu⟩ := A.nonadj_unique_common x z hne hn
  refine ⟨y,?_,?_⟩
  · simpa [neighbors,children, hne.symm,hn] using hy
  · intro w hw
    apply hu w
    simpa [neighbors,children,hne.symm,hn] using hw

theorem point_profile (p : P) :
    (A.neighbors (.inl p)).card = A.q+1 ∧
    ∀ y ∈ A.neighbors (.inl p), (A.children (.inl p) y).card = 2*A.q-2 := by
  refine ⟨A.degree_point p,?_⟩
  intro y hy
  have ha : A.adj (.inl p) y := by simpa [neighbors] using hy
  cases y with
  | inl r => exact False.elim ha
  | inr l => exact A.point_branch_count p l ha

theorem line_profile (l : L) :
    (A.neighbors (.inr l)).card = 2*A.q-1 ∧
    ∀ y ∈ A.neighbors (.inr l), (A.children (.inr l) y).card = A.q := by
  refine ⟨A.degree_line l,?_⟩
  intro y hy
  have ha : A.adj (.inr l) y := by simpa [neighbors] using hy
  cases y with
  | inl p => exact A.line_point_branch_count l p ha
  | inr m => exact A.line_line_branch_count l m ha.1 ha.2

/-- Canonical depth-two bearing tree addresses. None marks a first-level branch;
    some w marks its second-level child. -/
abbrev Address (x : P ⊕ L) := Unit ⊕ (Σ y : A.neighbors x, Option ↥(A.children x y))

def addressVertex (x : P ⊕ L) : A.Address x → P ⊕ L
  | .inl _ => x
  | .inr ⟨y,none⟩ => y
  | .inr ⟨_,some z⟩ => z

theorem addressVertex_surjective (x : P ⊕ L) : Function.Surjective (A.addressVertex x) := by
  intro z
  by_cases h : z = x
  · subst z
    exact ⟨.inl (),rfl⟩
  · by_cases hn : A.adj x z
    · exact ⟨.inr ⟨⟨z,by simpa [neighbors] using hn⟩,none⟩,rfl⟩
    · obtain ⟨y,hy,_⟩ := A.unique_child_branch x z (Ne.symm h) hn
      exact ⟨.inr ⟨⟨y,hy.1⟩,some ⟨z,hy.2⟩⟩,rfl⟩

theorem address_card_point (p : P) :
    Fintype.card (A.Address (.inl p)) = 1+(A.q+1)*(1+(2*A.q-2)) := by
  classical
  rw [Fintype.card_sum,Fintype.card_unit,Fintype.card_sigma]
  simp only [Fintype.card_option,Fintype.card_coe]
  have h := A.point_profile p
  rw [Finset.sum_congr rfl (fun y _ => by rw [h.2 y y.property])]
  simp [h.1,Nat.add_comm]

theorem address_card_line (l : L) :
    Fintype.card (A.Address (.inr l)) = 1+(2*A.q-1)*(1+A.q) := by
  classical
  rw [Fintype.card_sum,Fintype.card_unit,Fintype.card_sigma]
  simp only [Fintype.card_option,Fintype.card_coe]
  have h := A.line_profile l
  rw [Finset.sum_congr rfl (fun y _ => by rw [h.2 y y.property])]
  simp [h.1,Nat.add_comm]

theorem addressVertex_bijective (x : P ⊕ L) : Function.Bijective (A.addressVertex x) := by
  classical
  have hc : Fintype.card (A.Address x) = Fintype.card (P ⊕ L) := by
    rw [A.card_vertices]
    have hq := A.qpos
    cases x with
    | inl p =>
      rw [A.address_card_point]
      have h : 2*A.q-2=2*(A.q-1) := by omega
      rw [h]
      obtain ⟨n,hn⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.ne_of_gt hq)
      rw [hn]
      simp
      ring
    | inr l =>
      rw [A.address_card_line]
      have h : 2*A.q-1=2*(A.q-1)+1 := by omega
      rw [h]
      obtain ⟨n,hn⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.ne_of_gt hq)
      rw [hn]
      simp
      ring
  exact (Fintype.bijective_iff_surjective_and_card _).2 ⟨A.addressVertex_surjective x,hc⟩

/-- Rooted depth-two isomorphism: a bijection of branches and a bijection
of the second-level children on each corresponding branch. -/
structure BearingIso (x : P ⊕ L) (z : P' ⊕ L') where
  branchEquiv : ↥(A.neighbors x) ≃ ↥(B.neighbors z)
  leafEquiv : ∀ y : A.neighbors x,
    ↥(A.children x y) ≃ ↥(B.children z (branchEquiv y))

noncomputable def pointBearingIso (hq : A.q = B.q) (p : P) (r : P') :
    BearingIso A B (.inl p) (.inl r) where
  branchEquiv := Fintype.equivOfCardEq (by simp [A.degree_point,B.degree_point,hq])
  leafEquiv := fun y => Fintype.equivOfCardEq (by
    rw [Fintype.card_coe,Fintype.card_coe,(A.point_profile p).2 y y.property,
      (B.point_profile r).2 _ (Subtype.property _), hq])

noncomputable def lineBearingIso (hq : A.q = B.q) (l : L) (m : L') :
    BearingIso A B (.inr l) (.inr m) where
  branchEquiv := Fintype.equivOfCardEq (by simp [A.degree_line,B.degree_line,hq])
  leafEquiv := fun y => Fintype.equivOfCardEq (by
    rw [Fintype.card_coe,Fintype.card_coe,(A.line_profile l).2 y y.property,
      (B.line_profile m).2 _ (Subtype.property _), hq])

theorem matching_bearing_multisets (hq : A.q = B.q) :
    ∃ e : (P ⊕ L) ≃ (P' ⊕ L'), ∀ x, Nonempty (BearingIso A B x (e x)) := by
  classical
  let ep : P ≃ P' := Fintype.equivOfCardEq (by rw [A.pointCard,B.pointCard,hq])
  let el : L ≃ L' := Fintype.equivOfCardEq (by rw [A.lineCard,B.lineCard,hq])
  refine ⟨Equiv.sumCongr ep el,?_⟩
  intro x
  cases x with
  | inl p => exact ⟨pointBearingIso A B hq p (ep p)⟩
  | inr l => exact ⟨lineBearingIso A B hq l (el l)⟩

end Plane
end AffineBearing

#print axioms AffineBearing.Plane.adj_symm
#print axioms AffineBearing.Plane.adj_irrefl
#print axioms AffineBearing.Plane.nonadj_unique_common
#print axioms AffineBearing.Plane.onPoints_card
#print axioms AffineBearing.Plane.onLines_card
#print axioms AffineBearing.Plane.parallelLines_card
#print axioms AffineBearing.Plane.self_parallel
#print axioms AffineBearing.Plane.point_neighbors
#print axioms AffineBearing.Plane.line_neighbors
#print axioms AffineBearing.Plane.degree_point
#print axioms AffineBearing.Plane.degree_line
#print axioms AffineBearing.Plane.children_point_line
#print axioms AffineBearing.Plane.children_line_point
#print axioms AffineBearing.Plane.children_line_line
#print axioms AffineBearing.Plane.point_branch_count
#print axioms AffineBearing.Plane.line_point_branch_count
#print axioms AffineBearing.Plane.line_line_branch_count
#print axioms AffineBearing.Plane.card_vertices
#print axioms AffineBearing.Plane.degree_preserved
#print axioms AffineBearing.Plane.point_type_preserved
#print axioms AffineBearing.Plane.line_type_preserved
#print axioms AffineBearing.Plane.incidence_preserved
#print axioms AffineBearing.Plane.unique_child_branch
#print axioms AffineBearing.Plane.point_profile
#print axioms AffineBearing.Plane.line_profile
#print axioms AffineBearing.Plane.addressVertex_surjective
#print axioms AffineBearing.Plane.address_card_point
#print axioms AffineBearing.Plane.address_card_line
#print axioms AffineBearing.Plane.addressVertex_bijective
#print axioms AffineBearing.Plane.pointBearingIso
#print axioms AffineBearing.Plane.lineBearingIso
#print axioms AffineBearing.Plane.matching_bearing_multisets
