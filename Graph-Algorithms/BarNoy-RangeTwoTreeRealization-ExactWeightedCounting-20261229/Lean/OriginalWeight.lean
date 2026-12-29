import Family
namespace Grouped
open Finset
open scoped BigOperators
variable {O I G:Type*} [Fintype O] [Fintype I] [DecidableEq O] [DecidableEq I]

noncomputable def reducedWeight (q:O→I) (s:O→Bool) (w:O→Bool→ℚ) (i:I) (b:Bool):ℚ:=
  ∏ o∈univ.filter (fun o=>q o=i),w o (oriented (s o) b)

omit [DecidableEq O] in theorem exact_weight_factor (q:O→I) (s:O→Bool) (w:O→Bool→ℚ) (x:Assignment I):
    (∏ o,w o (encode q s x o))=∏ i,reducedWeight q s w i (x i):=by
  classical
  unfold reducedWeight
  rw [←Finset.prod_fiberwise univ q (fun o=>w o (encode q s x o))]
  apply Finset.prod_congr rfl
  intro i hi
  apply Finset.prod_congr rfl
  intro o ho
  have hq: q o=i:=(mem_filter.mp ho).2
  simp [encode,hq]

theorem original_modelSet_image (q:O→I) (s:O→Bool)
    (U:O→Bool→Prop) (R:O→O→Bool→Bool→Prop)
    (hrepr:∀ y:Assignment O,Sat U R y→∃ x:Assignment I,encode q s x=y):
    modelSet U R=(modelSet (reducedU q s U) (reducedR q s R)).image (encode q s):=by
  classical
  ext y
  rw [mem_modelSet,Finset.mem_image]
  constructor
  · intro hy
    obtain ⟨x,hx⟩:=hrepr y hy
    have hsat:Sat U R (encode q s x):=by rw [hx]; exact hy
    exact ⟨x,(mem_modelSet _ _ _).2 ((reduced_sat_iff q s U R x).2 hsat),hx⟩
  · rintro ⟨x,hx,hxy⟩
    rw [←hxy]
    exact (reduced_sat_iff q s U R x).1 ((mem_modelSet _ _ _).1 hx)

theorem exact_original_mass (q:O→I) (s:O→Bool) (hq:Function.Surjective q)
    (U:O→Bool→Prop) (R:O→O→Bool→Bool→Prop) (w:O→Bool→ℚ)
    (hrepr:∀ y:Assignment O,Sat U R y→∃ x:Assignment I,encode q s x=y):
    mass w (modelSet U R)=mass (reducedWeight q s w)
      (modelSet (reducedU q s U) (reducedR q s R)):=by
  classical
  unfold mass
  rw [original_modelSet_image q s U R hrepr,Finset.sum_image]
  · apply Finset.sum_congr rfl
    intro x hx
    exact exact_weight_factor q s w x
  · intro a ha b hb he
    exact encode_injective q s hq he

theorem weighted_original_cube_decomposition (q:O→I) (s:O→Bool) (g:O→G) (hq:Function.Surjective q)
    (U:O→Bool→Prop) (R:O→O→Bool→Bool→Prop) (w:O→Bool→ℚ)
    (hsame:∀ o p,q o≠q p→g o=g p→∀ a b,R o p a b)
    (hcross:∀ o p,g o≠g p→∃ a b,¬R o p a b)
    (hrepr:∀ y:Assignment O,Sat U R y→∃ x:Assignment I,encode q s x=y)
    (E:Literal I→Literal I→Prop) (rank:Literal I→ℕ)
    (hcontra:∀ a b,E a b→E (negLit b) (negLit a))
    (hrank:∀ a b,E a b→a≠b→ rank a<rank b)
    (heq:∀ x:Assignment I,Sat (reducedU q s U) (reducedR q s R) x ↔ ImpSat E x)
    (hmodels:∃ x y:Assignment O,Sat U R x ∧ Sat U R y ∧ x≠y):
    ∃ C:Finset (Finset (Assignment I)),
      C.card≤Fintype.card I ∧
      mass w (modelSet U R)=mass (reducedWeight q s w) (C.biUnion id) ∧
      (∀ S∈C,∃ dom:I→Finset Bool,S=Fintype.piFinset dom ∧
        mass (reducedWeight q s w) S=∏ i,∑ b∈dom i,reducedWeight q s w i b) ∧
      (∀ S∈C,∀ T∈C,S≠T→(S∩T).card≤1):=by
  classical
  have hn:=reduced_normal q s g hq R hsame hcross
  have hm:∃ x y:Assignment I,Sat (reducedU q s U) (reducedR q s R) x ∧
      Sat (reducedU q s U) (reducedR q s R) y ∧ x≠y:=by
    obtain ⟨a,b,ha,hb,hab⟩:=hmodels
    obtain ⟨x,hx⟩:=hrepr a ha
    obtain ⟨y,hy⟩:=hrepr b hb
    refine ⟨x,y,(reduced_sat_iff q s U R x).2 (by rw [hx]; exact ha),
      (reduced_sat_iff q s U R y).2 (by rw [hy]; exact hb),?_⟩
    intro he
    exact hab (hx.symm.trans (by rw [he,hy]))
  obtain ⟨C,hC,hU,hCube,hpair⟩:=grouped_cube_decomposition (region q g) (reducedU q s U)
    (reducedR q s R) hn E rank hcontra hrank heq hm
  refine ⟨C,hC,?_,?_,hpair⟩
  · rw [exact_original_mass q s hq U R w hrepr,hU]
  · intro S hS
    obtain ⟨dom,hdom⟩:=hCube S hS
    refine ⟨dom,hdom,?_⟩
    rw [hdom]
    unfold mass
    exact (Finset.prod_univ_sum dom (reducedWeight q s w)).symm

end Grouped

#print axioms Grouped.exact_weight_factor
#print axioms Grouped.original_modelSet_image
#print axioms Grouped.exact_original_mass
#print axioms Grouped.weighted_original_cube_decomposition
