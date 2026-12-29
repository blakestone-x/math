import SCC
namespace Grouped
open Relation Finset
open scoped BigOperators

variable {O G:Type*} [Fintype O] [DecidableEq O]
noncomputable instance coordFintype (E:Literal O→Literal O→Prop)
    (hc:∀ a b,E a b→E (negLit b) (negLit a)):Fintype (Coord E hc):=Fintype.ofFinite _
noncomputable instance coordDecEq (E:Literal O→Literal O→Prop)
    (hc:∀ a b,E a b→E (negLit b) (negLit a)):DecidableEq (Coord E hc):=Classical.decEq _

-- Source grouped Boolean model, including actual complementary SCC pairing.
-- No SCC quotient, rank, or encoding hypothesis remains.
theorem actual_grouped_weighted (g:O→G) (U:O→Bool→Prop) (R:O→O→Bool→Bool→Prop)
    (w:O→Bool→ℚ)
    (hbasic:∀ o p,g o=g p→BasicTable R o p)
    (hcross:∀ o p,g o≠g p→∃ a b,¬R o p a b)
    (hmodels:∃ x y:Assignment O,Sat U R x ∧ Sat U R y ∧ x≠y):
    let E:=ClauseEdge U R
    let hc:=edge_contrapositive U R
    let q:=coord E hc
    let s:=sign E hc
    ∃ C:Finset (Finset (Assignment (Coord E hc))),
      C.card≤Fintype.card O ∧
      mass w (modelSet U R)=mass (reducedWeight q s w) (C.biUnion id) ∧
      (∀ S∈C,∃ dom:Coord E hc→Finset Bool,S=Fintype.piFinset dom ∧
        mass (reducedWeight q s w) S=∏ i,∑ b∈dom i,reducedWeight q s w i b) ∧
      (∀ S∈C,∀ T∈C,S≠T→(S∩T).card≤1):=by
  dsimp only
  let E:=ClauseEdge U R
  let hc:=edge_contrapositive U R
  let q:=coord E hc
  let s:=sign E hc
  have hq:Function.Surjective q:=coord_surjective E hc
  have hmodel:∃ x:Assignment O,Sat U R x:=by
    obtain ⟨x,y,hx,hy,hne⟩:=hmodels
    exact ⟨x,hx⟩
  have himp:∃ x:Assignment O,ImpSat E x:=by
    obtain ⟨x,hx⟩:=hmodel
    exact ⟨x,(exact_clause_graph U R x).1 hx⟩
  have hclass (a b:Literal O):literalMap q s a=literalMap q s b↔
      ReflTransGen E a b ∧ ReflTransGen E b a:=exact_scc_quotient E hc himp a b
  have hsame:=same_group_merged q s g U R hbasic hmodel
    (fun a b hab hba=>(hclass a b).2 ⟨hab,hba⟩)
  have hrepr:=representation_from_scc q s hq U R
    (fun a b he=>((hclass a b).1 he).1)
  obtain ⟨rank,hrank⟩:=quotient_rank q s E hclass
  obtain ⟨C,hC,hm,hCube,hpair⟩:=weighted_original_cube_decomposition q s g hq U R w
    hsame hcross hrepr (QuotEdge q s E) rank (quot_edge_contra q s E hc) hrank
    (quot_sat_iff q s U R) hmodels
  exact ⟨C,hC.trans (Fintype.card_le_of_surjective q hq),hm,hCube,hpair⟩

theorem zero_or_unique_mass (U:O→Bool→Prop) (R:O→O→Bool→Bool→Prop)
    (w:O→Bool→ℚ)
    (h:¬∃ x y:Assignment O,Sat U R x ∧ Sat U R y ∧ x≠y):
    (modelSet U R=∅ ∧ mass w (modelSet U R)=0) ∨
    (∃ x:Assignment O,modelSet U R={x} ∧ mass w (modelSet U R)=∏ i,w i (x i)):=by
  classical
  by_cases hn:(modelSet U R).Nonempty
  · obtain ⟨x,hx⟩:=hn
    have he:modelSet U R={x}:=by
      ext y
      rw [mem_singleton]
      constructor
      · intro hy
        by_contra hne
        exact h ⟨y,x,(mem_modelSet _ _ _).1 hy,(mem_modelSet _ _ _).1 hx,hne⟩
      · intro he; subst y; exact hx
    exact Or.inr ⟨x,he,by rw [he]; simp [mass]⟩
  · have he:=Finset.not_nonempty_iff_eq_empty.mp hn
    exact Or.inl ⟨he,by rw [he]; simp [mass]⟩

end Grouped

#print axioms Grouped.actual_grouped_weighted
#print axioms Grouped.zero_or_unique_mass
