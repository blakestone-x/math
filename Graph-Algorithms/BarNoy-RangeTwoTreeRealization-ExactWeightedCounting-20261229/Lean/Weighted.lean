import Cube
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Rat.Defs
namespace Grouped
open Finset
open scoped BigOperators
variable {I G:Type*} [Fintype I] [DecidableEq I]

noncomputable def modelSet (U:I→Bool→Prop) (R:I→I→Bool→Bool→Prop):Finset (Assignment I):=by
  classical
  exact univ.filter (Sat U R)
noncomputable def fiberSet (g:I→G) (U:I→Bool→Prop) (R:I→I→Bool→Bool→Prop)
    (region:G) (x:Assignment I):Finset (Assignment I):=by
  classical
  exact univ.filter (Fiber g U R region x)
noncomputable def domains (g:I→G) (U:I→Bool→Prop) (R:I→I→Bool→Bool→Prop)
    (region:G) (x:Assignment I) (j:I):Finset Bool:=by
  classical
  exact univ.filter (Domain g U R region x j)
noncomputable def mass (w:I→Bool→ℚ) (S:Finset (Assignment I)):ℚ:=∑ x∈S,∏ i,w i (x i)

theorem mem_modelSet (U:I→Bool→Prop) (R:I→I→Bool→Bool→Prop) (x:Assignment I):
    x∈modelSet U R ↔ Sat U R x:=by
  classical
  simp [modelSet]
theorem mem_fiberSet (g:I→G) (U:I→Bool→Prop) (R:I→I→Bool→Bool→Prop)
    (region:G) (x y:Assignment I):y∈fiberSet g U R region x ↔ Fiber g U R region x y:=by
  classical
  simp [fiberSet]
omit [Fintype I] [DecidableEq I] in theorem mem_domains (g:I→G) (U:I→Bool→Prop) (R:I→I→Bool→Bool→Prop)
    (region:G) (x:Assignment I) (j:I) (b:Bool):b∈domains g U R region x j ↔ Domain g U R region x j b:=by
  classical
  simp [domains]

theorem fiber_finset_pi (g:I→G) (U:I→Bool→Prop) (R:I→I→Bool→Bool→Prop)
    (hn:Normal g R) (region:G) (x:Assignment I):
    fiberSet g U R region x=Fintype.piFinset (domains g U R region x):=by
  classical
  ext y
  rw [mem_fiberSet,Fintype.mem_piFinset]
  simp only [mem_domains]
  exact fiber_is_cube g U R hn region x y

theorem exact_weighted_cube (g:I→G) (U:I→Bool→Prop) (R:I→I→Bool→Bool→Prop)
    (hn:Normal g R) (region:G) (x:Assignment I) (w:I→Bool→ℚ):
    mass w (fiberSet g U R region x)=∏ i,∑ b∈domains g U R region x i,w i b:=by
  classical
  unfold mass
  rw [fiber_finset_pi g U R hn region x,←Finset.prod_univ_sum]

omit [DecidableEq I] in theorem mass_union_exact (w:I→Bool→ℚ) (S T:Finset (Assignment I)):
    mass w (S∪T)=mass w S+mass w T-mass w (S∩T):=by
  classical
  unfold mass
  have h:=Finset.sum_union_inter (s₁:=S) (s₂:=T) (f:=fun x:Assignment I=>∏ i,w i (x i))
  linarith

theorem same_fiber_intersect_equal (g:I→G) (U:I→Bool→Prop) (R:I→I→Bool→Bool→Prop)
    (region:G) (x y:Assignment I) (hz:(fiberSet g U R region x ∩ fiberSet g U R region y).Nonempty):
    fiberSet g U R region x=fiberSet g U R region y:=by
  classical
  obtain ⟨z,hz⟩:=hz
  obtain ⟨h1,h2⟩:=mem_inter.mp hz
  ext t
  rw [mem_fiberSet,mem_fiberSet]
  exact same_group_fibers g U R region x y z (mem_fiberSet _ _ _ _ _ _ |>.1 h1)
    (mem_fiberSet _ _ _ _ _ _ |>.1 h2) t

theorem different_fiber_card (g:I→G) (U:I→Bool→Prop) (R:I→I→Bool→Bool→Prop)
    (g1 g2:G) (hg:g1≠g2) (x y:Assignment I):
    (fiberSet g U R g1 x ∩ fiberSet g U R g2 y).card≤1:=by
  classical
  rw [Finset.card_le_one_iff]
  intro p q hp hq
  obtain ⟨hp1,hp2⟩:=mem_inter.mp hp
  obtain ⟨hq1,hq2⟩:=mem_inter.mp hq
  exact distinct_group_intersection_unique g U R g1 g2 hg x y p q
    ((mem_fiberSet _ _ _ _ _ _).1 hp1) ((mem_fiberSet _ _ _ _ _ _).1 hp2)
    ((mem_fiberSet _ _ _ _ _ _).1 hq1) ((mem_fiberSet _ _ _ _ _ _).1 hq2)

-- Exact mass of a newly processed cube minus duplicate intersection points.
omit [DecidableEq I] in theorem mass_insert_cube {J:Type*} [DecidableEq J] (w:I→Bool→ℚ)
    (s:Finset J) (C:J→Finset (Assignment I)) (j:J):
    mass w (C j ∪ s.biUnion C)=mass w (s.biUnion C)+mass w (C j)-
      mass w (s.biUnion (fun k=>C j ∩ C k)):=by
  classical
  have h:C j∩s.biUnion C=s.biUnion (fun k=>C j∩C k):=by ext x; simp; aesop
  rw [mass_union_exact,h,add_comm (mass w (C j))]

omit [DecidableEq I] in theorem intersection_point_bound {J:Type*} [DecidableEq J] (s:Finset J)
    (C:J→Finset (Assignment I)) (j:J)
    (h:∀ k∈s,(C j∩C k).card≤1):
    (s.biUnion (fun k=>C j∩C k)).card≤s.card:=by
  classical
  calc
    _≤∑ k∈s,(C j∩C k).card:=Finset.card_biUnion_le
    _≤∑ k∈s,1:=Finset.sum_le_sum h
    _=s.card:=by simp

end Grouped

#print axioms Grouped.mem_modelSet
#print axioms Grouped.mem_fiberSet
#print axioms Grouped.mem_domains
#print axioms Grouped.fiber_finset_pi
#print axioms Grouped.exact_weighted_cube
#print axioms Grouped.mass_union_exact
#print axioms Grouped.same_fiber_intersect_equal
#print axioms Grouped.different_fiber_card
#print axioms Grouped.mass_insert_cube
#print axioms Grouped.intersection_point_bound
