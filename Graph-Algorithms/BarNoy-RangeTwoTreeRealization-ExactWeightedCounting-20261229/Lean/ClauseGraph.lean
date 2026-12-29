import OriginalWeight
import Mathlib.Logic.Relation
namespace Grouped
open Relation
variable {O I G:Type*}
def ClauseEdge (U:O→Bool→Prop) (R:O→O→Bool→Bool→Prop) (a b:Literal O):Prop:=
  (a.1=b.1 ∧ b.2= !a.2 ∧ ¬U a.1 a.2) ∨
  (¬R a.1 b.1 a.2 (!b.2)) ∨ (¬R b.1 a.1 (!b.2) a.2)

theorem edge_contrapositive (U:O→Bool→Prop) (R:O→O→Bool→Bool→Prop)
    (a b:Literal O) (h:ClauseEdge U R a b):ClauseEdge U R (negLit b) (negLit a):=by
  rcases a with ⟨i,a⟩; rcases b with ⟨j,b⟩
  simp only [ClauseEdge,negLit,Bool.not_not] at *
  rcases h with h|h|h
  · left
    obtain ⟨he,hb,hu⟩:=h
    subst j
    subst b
    simp [hu]
  · exact Or.inr (Or.inr h)
  · exact Or.inr (Or.inl h)

theorem exact_clause_graph (U:O→Bool→Prop) (R:O→O→Bool→Bool→Prop) (x:Assignment O):
    Sat U R x ↔ ImpSat (ClauseEdge U R) x:=by
  constructor
  · intro h a b he ha
    have hh:Truth x (negLit b) ↔ ¬Truth x b:=not_truth_neg x b
    by_contra hfalse
    have hnb:=hh.2 hfalse
    rcases he with he|he|he
    · obtain ⟨hij,hbits,hu⟩:=he
      unfold Truth at ha
      exact hu (ha ▸ h.1 a.1)
    · unfold Truth at ha hnb
      change x b.1= !b.2 at hnb
      exact he (by rw [←ha,←hnb]; exact h.2 a.1 b.1)
    · unfold Truth at ha hnb
      change x b.1= !b.2 at hnb
      exact he (by rw [←ha,←hnb]; exact h.2 b.1 a.1)
  · intro h
    constructor
    · intro o
      by_contra hn
      have he:ClauseEdge U R (o,x o) (o,!(x o)):=Or.inl ⟨rfl,rfl,hn⟩
      have hcontra:=h _ _ he rfl
      change x o= !(x o) at hcontra
      cases hx:x o <;> rw [hx] at hcontra <;> contradiction
    · intro o p
      by_contra hn
      have he:ClauseEdge U R (o,x o) (p,!(x p)):=by
        right; left
        simp only [Bool.not_not]
        exact hn
      have hc:=h _ _ he rfl
      change x p= !(x p) at hc
      cases hp:x p <;> rw [hp] at hc <;> contradiction

theorem truth_along_path (E:Literal O→Literal O→Prop) (x:Assignment O)
    (h:ImpSat E x) {a b:Literal O} (hp:ReflTransGen E a b) (ha:Truth x a):
    Truth x b:=by
  induction hp with
  | refl => exact ha
  | tail _ he ih => exact h _ _ he ih

def literalMap (q:O→I) (s:O→Bool) (a:Literal O):Literal I:=(q a.1,oriented (s a.1) a.2)

theorem literalMap_neg (q:O→I) (s:O→Bool) (a:Literal O):
    literalMap q s (negLit a)=negLit (literalMap q s a):=by
  rcases a with ⟨o,b⟩
  unfold literalMap negLit
  dsimp
  congr 1
  cases hs:s o <;> cases b <;> simp [oriented]

theorem truth_encode (q:O→I) (s:O→Bool) (x:Assignment I) (a:Literal O):
    Truth (encode q s x) a ↔ Truth x (literalMap q s a):=by
  rcases a with ⟨o,b⟩
  unfold Truth encode literalMap
  dsimp
  constructor
  · intro h
    have hh:=congrArg (oriented (s o)) h
    simpa [oriented_inv] using hh
  · intro h
    rw [h,oriented_inv]

def QuotEdge (q:O→I) (s:O→Bool) (E:Literal O→Literal O→Prop) (a b:Literal I):Prop:=
  ∃ u v:Literal O,literalMap q s u=a ∧ literalMap q s v=b ∧ E u v

theorem quot_edge_contra (q:O→I) (s:O→Bool) (E:Literal O→Literal O→Prop)
    (hc:∀ a b,E a b→E (negLit b) (negLit a)) (a b:Literal I)
    (h:QuotEdge q s E a b):QuotEdge q s E (negLit b) (negLit a):=by
  obtain ⟨u,v,hu,hv,he⟩:=h
  exact ⟨negLit v,negLit u,by rw [literalMap_neg,hv],by rw [literalMap_neg,hu],hc u v he⟩

theorem quot_sat_iff (q:O→I) (s:O→Bool) (U:O→Bool→Prop) (R:O→O→Bool→Bool→Prop)
    (x:Assignment I):Sat (reducedU q s U) (reducedR q s R) x ↔ ImpSat (QuotEdge q s (ClauseEdge U R)) x:=by
  rw [reduced_sat_iff,exact_clause_graph]
  constructor
  · intro h a b he ha
    obtain ⟨u,v,hu,hv,he⟩:=he
    rw [←hu] at ha
    rw [←hv]
    exact (truth_encode q s x v).1 (h u v he ((truth_encode q s x u).2 ha))
  · intro h u v he hu
    exact (truth_encode q s x v).2 (h _ _ ⟨u,v,rfl,rfl,he⟩ ((truth_encode q s x u).1 hu))

-- All original satisfying assignments are in the image of the SCC coordinate map
-- if equal mapped literals really are mutually reachable.
theorem representation_from_scc (q:O→I) (s:O→Bool) (hq:Function.Surjective q)
    (U:O→Bool→Prop) (R:O→O→Bool→Bool→Prop)
    (hpath:∀ a b:Literal O,literalMap q s a=literalMap q s b→
      ReflTransGen (ClauseEdge U R) a b)
    (y:Assignment O) (hy:Sat U R y):
    ∃ x:Assignment I,encode q s x=y:=by
  classical
  let rep (i:I):O:=Classical.choose (hq i)
  let x (i:I):Bool:=oriented (s (rep i)) (y (rep i))
  refine ⟨x,?_⟩
  funext o
  have hr:q (rep (q o))=q o:=Classical.choose_spec (hq (q o))
  let a:Literal O:=(rep (q o),y (rep (q o)))
  let b:Literal O:=(o,oriented (s o) (x (q o)))
  have he:literalMap q s a=literalMap q s b:=by
    unfold literalMap a b
    dsimp [x]
    rw [hr,oriented_inv]
  have ht:Truth y b:=truth_along_path (ClauseEdge U R) y ((exact_clause_graph U R y).1 hy) (hpath a b he) rfl
  exact ht.symm

def BasicTable (R:O→O→Bool→Bool→Prop) (o p:O):Prop:=
  (∀ a b,R o p a b) ∨ (∀ a b,R o p a b ↔ a=b) ∨
    (∀ a b,R o p a b ↔ a≠b) ∨ (∀ a b,¬R o p a b)

theorem same_group_merged (q:O→I) (s:O→Bool) (g:O→G)
    (U:O→Bool→Prop) (R:O→O→Bool→Bool→Prop)
    (hbasic:∀ o p,g o=g p→BasicTable R o p)
    (hmodel:∃ x:Assignment O,Sat U R x)
    (hscc:∀ a b:Literal O,ReflTransGen (ClauseEdge U R) a b→ReflTransGen (ClauseEdge U R) b a→
      literalMap q s a=literalMap q s b):
    ∀ o p,q o≠q p→g o=g p→∀ a b,R o p a b:=by
  intro o p hqne hg
  rcases hbasic o p hg with hf|he|hn|hz
  · exact hf
  · have he1:ClauseEdge U R (o,true) (p,true):=by
      right; left; exact fun h=>by have hh:=(he true false).1 h; contradiction
    have he2:ClauseEdge U R (p,true) (o,true):=by
      right; right; exact fun h=>by have hh:=(he false true).1 h; contradiction
    have hqeq:=congrArg Prod.fst (hscc _ _ (ReflTransGen.single he1) (ReflTransGen.single he2))
    exact False.elim (hqne hqeq)
  · have he1:ClauseEdge U R (o,true) (p,false):=by
      right; left; exact fun h=>(hn true true).1 h rfl
    have he2:ClauseEdge U R (p,false) (o,true):=by
      right; right; exact fun h=>(hn false false).1 h rfl
    have hqeq:=congrArg Prod.fst (hscc _ _ (ReflTransGen.single he1) (ReflTransGen.single he2))
    exact False.elim (hqne hqeq)
  · obtain ⟨x,hx⟩:=hmodel
    exact False.elim (hz (x o) (x p) (hx.2 o p))

end Grouped

#print axioms Grouped.edge_contrapositive
#print axioms Grouped.exact_clause_graph
#print axioms Grouped.truth_along_path
#print axioms Grouped.literalMap_neg
#print axioms Grouped.truth_encode
#print axioms Grouped.quot_edge_contra
#print axioms Grouped.quot_sat_iff
#print axioms Grouped.representation_from_scc
#print axioms Grouped.same_group_merged
