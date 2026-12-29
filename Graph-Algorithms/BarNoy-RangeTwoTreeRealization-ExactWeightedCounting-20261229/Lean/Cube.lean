import Mathlib.Data.Fintype.Basic
import Mathlib.Tactic
namespace Grouped
variable {I G:Type*} [DecidableEq I]

abbrev Assignment (I:Type*):=I→Bool
def flip (x:Assignment I) (i:I):Assignment I:=Function.update x i (!(x i))
def Sat (U:I→Bool→Prop) (R:I→I→Bool→Bool→Prop) (x:Assignment I):Prop:=
  (∀ i,U i (x i)) ∧ ∀ i j,R i j (x i) (x j)
def Flippable (U:I→Bool→Prop) (R:I→I→Bool→Bool→Prop) (i:I) (x:Assignment I):Prop:=
  Sat U R x ∧ Sat U R (flip x i)

theorem flip_self (x:Assignment I) (i:I):flip x i i= !(x i):=by simp [flip]
theorem flip_other (x:Assignment I) (i j:I) (h:j≠i):flip x i j=x j:=by simp [flip,h]
theorem flip_involutive (x:Assignment I) (i:I):flip (flip x i) i=x:=by
  funext j
  by_cases h:j=i
  · subst j; simp [flip_self]
  · simp [flip_other,h]

-- In the normal form, each within-group distinct pair is unrestricted.
-- Across different groups every pair has a forbidden entry.
def Normal (g:I→G) (R:I→I→Bool→Bool→Prop):Prop:=
  (∀ i j,i≠j → g i=g j → ∀ a b,R i j a b) ∧
  (∀ i j,g i≠g j → ∃ a b,¬R i j a b)

theorem outside_values_agree (g:I→G) (U:I→Bool→Prop) (R:I→I→Bool→Bool→Prop)
    (hn:Normal g R) (i j:I) (x y:Assignment I) (hx:Flippable U R i x) (hy:Flippable U R i y)
    (hg:g i≠g j):x j=y j:=by
  have hji:j≠i:=by intro h; subst j; exact hg rfl
  obtain ⟨a,b,hab⟩:=hn.2 i j hg
  have row (z:Assignment I) (hz:Flippable U R i z):∀ c:Bool,R i j c (z j):=by
    intro c
    have h1:=hz.1.2 i j
    have h2:=hz.2.2 i j
    rw [flip_self,flip_other _ _ _ hji] at h2
    cases c <;> cases hh:z i <;> simp_all
  by_contra h
  have hb:b=x j ∨ b=y j:=by cases b <;> cases hxj:x j <;> cases hyj:y j <;> simp_all
  rcases hb with hb|hb
  · apply hab; rw [hb]; exact row x hx a
  · apply hab; rw [hb]; exact row y hy a

def Fiber (g:I→G) (U:I→Bool→Prop) (R:I→I→Bool→Bool→Prop) (region:G)
    (x y:Assignment I):Prop:=Sat U R y ∧ ∀ j,g j≠region → y j=x j

def Domain (g:I→G) (U:I→Bool→Prop) (R:I→I→Bool→Bool→Prop) (region:G)
    (x:Assignment I) (j:I) (a:Bool):Prop:=
  ∃ y:Assignment I,Fiber g U R region x y ∧ y j=a

theorem fiber_is_cube (g:I→G) (U:I→Bool→Prop) (R:I→I→Bool→Bool→Prop)
    (hn:Normal g R) (region:G) (x y:Assignment I):
    Fiber g U R region x y ↔ ∀ j,Domain g U R region x j (y j):=by
  constructor
  · intro h j; exact ⟨y,h,rfl⟩
  · intro h
    have hout:∀ j,g j≠region→y j=x j:=by
      intro j hj
      obtain ⟨z,hz,he⟩:=h j
      exact he.symm.trans (hz.2 j hj)
    refine ⟨⟨?_,?_⟩,hout⟩
    · intro j
      obtain ⟨z,hz,hj⟩:=h j
      rw [←hj]
      exact hz.1.1 j
    · intro i j
      by_cases hij:i=j
      · subst j
        obtain ⟨z,hz,he⟩:=h i
        rw [←he]
        exact hz.1.2 i i
      · by_cases hi:g i=region
        · by_cases hj:g j=region
          · exact hn.1 i j hij (hi.trans hj.symm) _ _
          · obtain ⟨z,hz,he⟩:=h i
            rw [←he,hout j hj,←hz.2 j hj]
            exact hz.1.2 i j
        · obtain ⟨z,hz,he⟩:=h j
          rw [hout i hi,←hz.2 i hi,←he]
          exact hz.1.2 i j

theorem flippable_fiber (g:I→G) (U:I→Bool→Prop) (R:I→I→Bool→Bool→Prop)
    (hn:Normal g R) (i:I) (x:Assignment I) (hx:Flippable U R i x) (y:Assignment I):
    Flippable U R i y ↔ Fiber g U R (g i) x y:=by
  constructor
  · intro h
    refine ⟨h.1,?_⟩
    intro j hj
    exact outside_values_agree g U R hn i j y x h hx (Ne.symm hj)
  · intro hy
    refine ⟨hy.1,?_⟩
    have hdom:∀ j,Domain g U R (g i) x j (flip y i j):=by
      intro j
      by_cases h:j=i
      · subst j
        rw [flip_self]
        by_cases hyi:y i=x i
        · refine ⟨flip x i,⟨hx.2,?_⟩,?_⟩
          · intro j hj
            exact flip_other x i j (by intro h; subst j; exact hj rfl)
          · rw [flip_self,hyi]
        · refine ⟨x,⟨hx.1,fun _ _=>rfl⟩,?_⟩
          cases hxv:x i <;> cases hyv:y i <;> simp_all
      · rw [flip_other _ _ _ h]
        exact ⟨y,hy,rfl⟩
    exact ((fiber_is_cube g U R hn (g i) x (flip y i)).2 hdom).1

theorem exact_flippable_cube (g:I→G) (U:I→Bool→Prop) (R:I→I→Bool→Bool→Prop)
    (hn:Normal g R) (i:I) (x:Assignment I) (hx:Flippable U R i x):
    ∀ y:Assignment I,Flippable U R i y ↔ ∀ j,Domain g U R (g i) x j (y j):=
  fun y=>(flippable_fiber g U R hn i x hx y).trans (fiber_is_cube g U R hn _ x y)

omit [DecidableEq I] in theorem same_group_fibers (g:I→G) (U:I→Bool→Prop) (R:I→I→Bool→Bool→Prop)
    (region:G) (x y z:Assignment I) (hx:Fiber g U R region x z) (hy:Fiber g U R region y z):
    ∀ w:Assignment I,Fiber g U R region x w ↔ Fiber g U R region y w:=by
  intro w
  have hxy:∀ j,g j≠region→x j=y j:=by intro j hj; exact (hx.2 j hj).symm.trans (hy.2 j hj)
  constructor
  · intro h; exact ⟨h.1,fun j hj=>(h.2 j hj).trans (hxy j hj)⟩
  · intro h; exact ⟨h.1,fun j hj=>(h.2 j hj).trans (hxy j hj).symm⟩

omit [DecidableEq I] in theorem distinct_group_intersection_unique (g:I→G) (U:I→Bool→Prop) (R:I→I→Bool→Bool→Prop)
    (g1 g2:G) (hg:g1≠g2) (x y z w:Assignment I)
    (hz1:Fiber g U R g1 x z) (hz2:Fiber g U R g2 y z)
    (hw1:Fiber g U R g1 x w) (hw2:Fiber g U R g2 y w):z=w:=by
  funext j
  by_cases hj:g j=g1
  · have hj':g j≠g2:=hj ▸ hg
    exact (hz2.2 j hj').trans (hw2.2 j hj').symm
  · exact (hz1.2 j hj).trans (hw1.2 j hj).symm

end Grouped

#print axioms Grouped.flip_self
#print axioms Grouped.flip_other
#print axioms Grouped.flip_involutive
#print axioms Grouped.outside_values_agree
#print axioms Grouped.fiber_is_cube
#print axioms Grouped.flippable_fiber
#print axioms Grouped.exact_flippable_cube
#print axioms Grouped.same_group_fibers
#print axioms Grouped.distinct_group_intersection_unique
