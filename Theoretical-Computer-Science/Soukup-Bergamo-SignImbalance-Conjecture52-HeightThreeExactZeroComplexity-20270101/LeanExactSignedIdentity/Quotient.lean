import Matching
import Mathlib.Order.Interval.Finset.Basic
namespace SoukupDiamond
open Vertex
variable {Q:Type*} [PartialOrder Q] [Fintype Q]

def rank : Vertex Q→ℕ
| a=>0
| low _=>0
| b=>1
| c=>1
| d=>2
| high _=>2

omit [Fintype Q] in
theorem rank_strict (p₀ p₁:Q) (x y:Vertex Q) (h:rel p₀ p₁ x y) : rank x<rank y := by
  cases x <;> cases y <;> simp [rel,rank] at *

omit [Fintype Q] in
theorem rel_trans (p₀ p₁:Q) : ∀⦃x y z⦄,rel p₀ p₁ x y→ rel p₀ p₁ y z→ rel p₀ p₁ x z := by
  intro x y z hxy hyz
  cases x <;> cases y <;> cases z <;> simp [rel] at *

omit [Fintype Q] in
theorem rel_irrefl (p₀ p₁:Q) : ∀x,¬rel p₀ p₁ x x := by
  intro x h
  exact (lt_irrefl _) (rank_strict p₀ p₁ x x h)

omit [Fintype Q] in
theorem height_three (p₀ p₁:Q) :
    (∃x y z:Vertex Q,rel p₀ p₁ x y ∧ rel p₀ p₁ y z) ∧
    ¬∃x y z w:Vertex Q,rel p₀ p₁ x y ∧ rel p₀ p₁ y z ∧ rel p₀ p₁ z w := by
  refine ⟨⟨a,b,d,trivial,trivial⟩,?_⟩
  rintro ⟨x,y,z,w,hxy,hyz,hzw⟩
  have H1:=rank_strict p₀ p₁ x y hxy
  have H2:=rank_strict p₀ p₁ y z hyz
  have H3:=rank_strict p₀ p₁ z w hzw
  have hw:rank w≤2:=by cases w <;> simp [rank]
  omega

inductive Block (Q:Type*)
| bottom | leaf | core : Q→Block Q
deriving DecidableEq, Fintype

open Block

def collapsePlus : Vertex Q→Block Q
| low q=>core q
| high q=>core q
| a=>bottom
| b=>bottom
| c=>leaf
| d=>leaf

def collapseMinus : Vertex Q→Block Q
| low q=>core q
| high q=>core q
| a=>bottom
| c=>bottom
| b=>leaf
| d=>leaf

def quotientRel (p₀ p₁:Q) (collapse:Vertex Q→Block Q) (u w:Block Q):Prop :=
  u≠w ∧ ∃x y,rel p₀ p₁ x y ∧ collapse x=u ∧ collapse y=w

def rawLeaf (p:Q):Block Q→Block Q→Prop
| bottom,leaf=>True
| bottom,core _=>True
| leaf,core y=>y=p
| core x,core y=>x⋖y
| _,_=>False

omit [Fintype Q] in
theorem quotient_plus (p₀ p₁:Q) (u w:Block Q) :
    quotientRel p₀ p₁ collapsePlus u w ↔ rawLeaf p₁ u w := by
  constructor
  · rintro ⟨hne,x,y,H,rfl,rfl⟩
    cases x <;> cases y <;> simp [rel,collapsePlus,rawLeaf] at *
    all_goals first | exact H | exact H.resolve_left hne
  · intro hr
    cases u <;> cases w <;> simp [rawLeaf] at hr
    · exact ⟨by simp,a,c,trivial,rfl,rfl⟩
    · exact ⟨by simp,a,high _,trivial,rfl,rfl⟩
    · exact ⟨by simp,c,high _,hr,rfl,rfl⟩
    · exact ⟨fun h=>hr.ne (Block.core.inj h),low _,high _,Or.inr hr,rfl,rfl⟩

omit [Fintype Q] in
theorem quotient_minus (p₀ p₁:Q) (u w:Block Q) :
    quotientRel p₀ p₁ collapseMinus u w ↔ rawLeaf p₀ u w := by
  constructor
  · rintro ⟨hne,x,y,H,rfl,rfl⟩
    cases x <;> cases y <;> simp [rel,collapseMinus,rawLeaf] at *
    all_goals first | exact H | exact H.resolve_left hne
  · intro hr
    cases u <;> cases w <;> simp [rawLeaf] at hr
    · exact ⟨by simp,a,b,trivial,rfl,rfl⟩
    · exact ⟨by simp,a,high _,trivial,rfl,rfl⟩
    · exact ⟨by simp,b,high _,hr,rfl,rfl⟩
    · exact ⟨fun h=>hr.ne (Block.core.inj h),low _,high _,Or.inr hr,rfl,rfl⟩

def expectedLeaf (p:Q):Block Q→Block Q→Prop
| bottom,leaf=>True
| bottom,core _=>True
| leaf,core y=>y=p
| core x,core y=>x<y
| _,_=>False

omit [Fintype Q] in
theorem expected_trans (p:Q) (hp:∀y,p≤y→y=p) : ∀⦃x y z⦄,expectedLeaf p x y→ expectedLeaf p y z→ expectedLeaf p x z := by
  intro u v w huv hvw
  cases u <;> cases v <;> cases w <;> simp [expectedLeaf] at *
  · subst_vars
    exact False.elim (hvw.ne (hp _ hvw.le).symm)
  · exact huv.trans hvw

omit [Fintype Q] in
theorem raw_closure (p:Q) (hp:∀y,p≤y→y=p) [LocallyFiniteOrder Q] (u w:Block Q) :
    Relation.TransGen (rawLeaf p) u w ↔ expectedLeaf p u w := by
  have Hraw {v z:Block Q} (h:rawLeaf p v z):expectedLeaf p v z := by
    cases v <;> cases z <;> simp [rawLeaf,expectedLeaf] at *
    all_goals first | exact h | exact h.lt
  constructor
  · intro H
    induction H with
    | single h=>exact Hraw h
    | tail H h ih=>exact expected_trans p hp ih (Hraw h)
  · intro H
    cases u <;> cases w <;> simp [expectedLeaf] at H
    · exact Relation.TransGen.single trivial
    · exact Relation.TransGen.single trivial
    · exact Relation.TransGen.single H
    · exact Relation.TransGen.lift Block.core (fun _ _ h=>h) (lt_iff_transGen_covBy.mp H)

omit [Fintype Q] in
theorem plus_quotient_closure (p₀ p₁:Q) (hp₁:∀y,p₁≤y→y=p₁) [LocallyFiniteOrder Q] (u w:Block Q) :
    Relation.TransGen (quotientRel p₀ p₁ collapsePlus) u w ↔ expectedLeaf p₁ u w := by
  have H:quotientRel p₀ p₁ collapsePlus=rawLeaf p₁:=by funext x y; exact propext (quotient_plus p₀ p₁ x y)
  rw [H,raw_closure p₁ hp₁]

omit [Fintype Q] in
theorem minus_quotient_closure (p₀ p₁:Q) (hp₀:∀y,p₀≤y→y=p₀) [LocallyFiniteOrder Q] (u w:Block Q) :
    Relation.TransGen (quotientRel p₀ p₁ collapseMinus) u w ↔ expectedLeaf p₀ u w := by
  have H:quotientRel p₀ p₁ collapseMinus=rawLeaf p₀:=by funext x y; exact propext (quotient_minus p₀ p₁ x y)
  rw [H,raw_closure p₀ hp₀]

end SoukupDiamond

#print axioms SoukupDiamond.rank_strict
#print axioms SoukupDiamond.rel_trans
#print axioms SoukupDiamond.rel_irrefl
#print axioms SoukupDiamond.height_three
#print axioms SoukupDiamond.quotient_plus
#print axioms SoukupDiamond.quotient_minus
#print axioms SoukupDiamond.expected_trans
#print axioms SoukupDiamond.raw_closure
#print axioms SoukupDiamond.plus_quotient_closure
#print axioms SoukupDiamond.minus_quotient_closure
