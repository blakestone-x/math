import PathWalk
namespace GelToken
variable {V : Type*} [DecidableEq V]

omit [DecidableEq V] in
theorem edgeMatches_symm_vertices (e : V×V) (a b : V) :
    edgeMatches e (a,b)↔edgeMatches e (b,a) := by simp [edgeMatches,or_comm]

omit [DecidableEq V] in
theorem edgeMatches_comm (e p : V×V) : edgeMatches e p↔edgeMatches p e := by
  rcases e with ⟨a,b⟩
  rcases p with ⟨c,d⟩
  simp only [edgeMatches,Prod.mk.injEq]
  constructor <;> rintro (⟨h1,h2⟩|⟨h1,h2⟩)
  · exact Or.inl ⟨h1.symm,h2.symm⟩
  · exact Or.inr ⟨h2.symm,h1.symm⟩
  · exact Or.inl ⟨h1.symm,h2.symm⟩
  · exact Or.inr ⟨h2.symm,h1.symm⟩

theorem tokens_step_mono (es : List (V×V)) (e : V×V) (v : V) :
    tokens es v⊆tokens (e::es) v := by
  rcases e with ⟨a,b⟩
  intro u hu
  simp only [tokens]
  split
  · rename_i h
    rcases h with rfl|rfl
    · exact Or.inl hu
    · exact Or.inr hu
  · exact hu

theorem token_from_edge (es : List (V×V)) (a b : V) (h : eventGraph es a b) :
    a∈tokens es b := by
  induction es with
  | nil=>obtain ⟨e,he,_⟩:=h; simp at he
  | cons e es ih=>
      obtain ⟨f,hf,hf'⟩:=h
      rcases List.mem_cons.mp hf with rfl|hf
      · rcases hf' with rfl|rfl
        · simp [tokens,token_self]
        · simp [tokens,token_self]
      · exact tokens_step_mono es e b (ih ⟨f,hf,hf'⟩)

theorem noCollision_pairwise_matches (es : List (V×V)) (h : noCollision es) :
    es.Pairwise (fun e p=>¬edgeMatches e p) := by
  induction es with
  | nil=>simp
  | cons e es ih=>
      rcases e with ⟨a,b⟩
      obtain ⟨h0,_,hd⟩:=h
      rw [List.pairwise_cons]
      refine ⟨?_,ih h0⟩
      intro q hq hmatch
      have hG : eventGraph es a b := ⟨q,hq,(edgeMatches_comm _ _).mp hmatch⟩
      exact Set.disjoint_left.mp hd (token_self es a) (token_from_edge es a b hG)

def rankLabel : List (V×V)→V→V→Nat
  | [],_,_=>0
  | e::es,a,b=>if edgeMatches e (a,b) then es.length+1 else rankLabel es a b

theorem rankLabel_symm (es : List (V×V)) (a b : V) : rankLabel es a b=rankLabel es b a := by
  induction es with
  | nil=>rfl
  | cons e es ih=>
      simp only [rankLabel,edgeMatches_symm_vertices e a b,ih]

theorem rankLabel_bound (es : List (V×V)) (a b : V) : rankLabel es a b≤es.length := by
  induction es with
  | nil=>simp [rankLabel]
  | cons e es ih=>simp only [rankLabel,List.length_cons]; split <;> omega

theorem rankLabel_pairwise (es : List (V×V)) (h : es.Pairwise (fun e p=>¬edgeMatches e p)) :
    es.Pairwise (fun e p=>rankLabel es p.1 p.2<rankLabel es e.1 e.2) := by
  induction es with
  | nil=>simp
  | cons e es ih=>
      rw [List.pairwise_cons] at h ⊢
      have hr : rankLabel (e::es) e.1 e.2=es.length+1 := by simp [rankLabel,edgeMatches]
      have he (p : V×V) (hp:p∈es) :
          rankLabel (e::es) p.1 p.2=rankLabel es p.1 p.2 := by
        have hh : ¬edgeMatches e (p.1,p.2) := by simpa using h.1 p hp
        simp [rankLabel,hh]
      constructor
      · intro p hp
        rw [hr,he p hp]
        exact Nat.lt_succ_of_le (rankLabel_bound es p.1 p.2)
      · exact (ih h.2).imp_of_mem fun {e p} he' hp hh=>by rw [he e he',he p hp]; exact hh

end GelToken

namespace GelLower
open GelToken
variable {V : Type*} [DecidableEq V]

theorem eventGraph_good (es : List (V×V)) (h : noCollision es) :
    ∃ l : V→V→ℝ,(∀ a b,l a b=l b a) ∧ Good (eventGraph es) l := by
  let l : V→V→ℝ:=fun a b=>(rankLabel es a b:ℝ)
  have hl : ∀ a b,l a b=l b a := fun a b=>by dsimp [l]; exact_mod_cast rankLabel_symm es a b
  have hs := rankLabel_pairwise es (noCollision_pairwise_matches es h)
  have hs' : es.Pairwise (fun e p=>l p.1 p.2<l e.1 e.2) :=
    hs.imp (fun h=>by dsimp [l]; exact_mod_cast h)
  exact ⟨l,hl,good_of_ordered_events es l hl hs' h⟩

end GelLower

#print axioms GelToken.edgeMatches_symm_vertices
#print axioms GelToken.edgeMatches_comm
#print axioms GelToken.tokens_step_mono
#print axioms GelToken.token_from_edge
#print axioms GelToken.noCollision_pairwise_matches
#print axioms GelToken.rankLabel
#print axioms GelToken.rankLabel_symm
#print axioms GelToken.rankLabel_bound
#print axioms GelToken.rankLabel_pairwise
#print axioms GelLower.eventGraph_good
