import Mathlib.Data.Fintype.Prod
import Mathlib.Algebra.Group.Basic
import Mathlib.Tactic
namespace HLatin
variable {G A B C:Type*} [Fintype G] [DecidableEq A] [DecidableEq B] [DecidableEq C] [AddGroup G]

def tests (f:G→A) (g:G→B) (h:G→C) : Finset (A×B×C) :=
  Finset.univ.image (fun p:G×G=>(f p.1,g p.2,h (p.1+p.2)))

theorem mem_tests (f:G→A) (g:G→B) (h:G→C) (x:A×B×C) :
    x∈tests f g h ↔ ∃i j,x=(f i,g j,h (i+j)) := by
  simp only [tests,Finset.mem_image,Finset.mem_univ,true_and]
  constructor
  · rintro ⟨⟨i,j⟩,he⟩; exact ⟨i,j,he.symm⟩
  · rintro ⟨i,j,he⟩; exact ⟨(i,j),he.symm⟩

theorem test_count (f:G→A) (g:G→B) (h:G→C) (hf:Function.Injective f) (hg:Function.Injective g) :
    (tests f g h).card=Fintype.card G^2 := by
  unfold tests
  rw [Finset.card_image_of_injective]
  · simp [pow_two]
  · intro p q he
    exact Prod.ext (hf (congrArg Prod.fst he)) (hg (congrArg (fun x:A×B×C=>x.2.1) he))

theorem pair_uniqueness (f:G→A) (g:G→B) (h:G→C)
    (hf:Function.Injective f) (hg:Function.Injective g) (hh:Function.Injective h) :
    ∀x∈tests f g h,∀y∈tests f g h,
      (x.1=y.1 ∧ x.2.1=y.2.1 ∨ x.1=y.1 ∧ x.2.2=y.2.2 ∨
        x.2.1=y.2.1 ∧ x.2.2=y.2.2)→x=y := by
  intro x hx y hy H
  obtain ⟨i,j,rfl⟩:=(mem_tests f g h x).1 hx
  obtain ⟨i',j',rfl⟩:=(mem_tests f g h y).1 hy
  rcases H with ⟨H1,H2⟩|⟨H1,H2⟩|⟨H1,H2⟩
  · have hi:=hf H1
    have hj:=hg H2
    subst i'; subst j'; rfl
  · have hi:=hf H1
    subst i'
    have hj:=add_left_cancel (hh H2)
    subst j'; rfl
  · have hj:=hg H1
    subst j'
    have hi:=add_right_cancel (hh H2)
    subst i'; rfl

theorem pair_coverage (f:G→A) (g:G→B) (h:G→C) :
    (∀i j,∃x∈tests f g h,x.1=f i ∧ x.2.1=g j) ∧
    (∀i k,∃x∈tests f g h,x.1=f i ∧ x.2.2=h k) ∧
    (∀j k,∃x∈tests f g h,x.2.1=g j ∧ x.2.2=h k) := by
  refine ⟨?_,?_,?_⟩
  · intro i j
    exact ⟨(f i,g j,h (i+j)),(mem_tests f g h _).2 ⟨i,j,rfl⟩,rfl,rfl⟩
  · intro i k
    refine ⟨(f i,g (-i+k),h (i+(-i+k))),(mem_tests f g h _).2 ⟨i,-i+k,rfl⟩,rfl,?_⟩
    simp [←add_assoc]
  · intro j k
    refine ⟨(f (k-j),g j,h ((k-j)+j)),(mem_tests f g h _).2 ⟨k-j,j,rfl⟩,rfl,?_⟩
    simp


theorem tests_edge_disjoint {Edge:Type*} (f:G→A) (g:G→B) (h:G→C)
    (hf:Function.Injective f) (hg:Function.Injective g) (hh:Function.Injective h)
    (edges:A×B×C→Finset Edge)
    (hoverlap:∀x y:A×B×C,x≠y→∀e∈edges x,e∈edges y→
      (x.1=y.1 ∧ x.2.1=y.2.1 ∨ x.1=y.1 ∧ x.2.2=y.2.2 ∨
        x.2.1=y.2.1 ∧ x.2.2=y.2.2)) :
    ∀x∈tests f g h,∀y∈tests f g h,x≠y→Disjoint (edges x) (edges y) := by
  intro x hx y hy hne
  rw [Finset.disjoint_left]
  intro e hex hey
  exact hne (pair_uniqueness f g h hf hg hh x hx y hy (hoverlap x y hne e hex hey))

end HLatin

#print axioms HLatin.mem_tests
#print axioms HLatin.test_count
#print axioms HLatin.pair_uniqueness
#print axioms HLatin.pair_coverage

#print axioms HLatin.tests_edge_disjoint
