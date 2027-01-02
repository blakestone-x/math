import ActualAllLengths
import LabelCount
namespace GelToken
variable {V : Type*} [DecidableEq V]

abbrev edgeMatches (e p : V×V) : Prop := e=p ∨ e=(p.2,p.1)

def eventGraph (es : List (V×V)) (a b : V) : Prop := ∃ e∈es,edgeMatches e (a,b)

inductive Trace : V→V→List (V×V)→Prop
  | nil (u : V) : Trace u u []
  | append {u a b : V} {p : List (V×V)} : Trace u a p → Trace u b ((a,b)::p)

omit [DecidableEq V] in
theorem edgeMatches_label (l : V→V→ℝ) (hl : ∀ a b,l a b=l b a)
    {e p : V×V} (h : edgeMatches e p) : l e.1 e.2=l p.1 p.2 := by
  rcases e with ⟨a,b⟩
  rcases p with ⟨c,d⟩
  rcases h with h|h <;> cases h
  · rfl
  · exact hl _ _

theorem trace_walk (es : List (V×V)) (l : V→V→ℝ) (hl : ∀ a b,l a b=l b a)
    (hs : es.Pairwise (fun e p=>l p.1 p.2<l e.1 e.2)) (u v : V) (p : List (V×V))
    (ht : Trace u v p) (hp : p.Pairwise (fun e q=>l q.1 q.2<l e.1 e.2))
    (hm : ∀ e∈p,∃ f∈es,edgeMatches f e) :
    Walk es u v p := by
  induction es generalizing v p with
  | nil=>
      cases ht with
      | nil=>exact Walk.nil u
      | @append a b p ht=>
          obtain ⟨f,hf,_⟩:=hm (a,v) (by simp)
          simp at hf
  | cons e es ih=>
      rw [List.pairwise_cons] at hs
      cases ht with
      | nil=>exact Walk.skip e (ih hs.2 u [] (Trace.nil u) (by simp) (by simp))
      | @append a b p ht=>
          rw [List.pairwise_cons] at hp
          by_cases he:edgeMatches e (a,v)
          · have hmem : ∀ q∈p,∃ f∈es,edgeMatches f q := by
              intro q hq
              obtain ⟨f,hf,hm'⟩:=hm q (by simp [hq])
              rcases List.mem_cons.mp hf with rfl|hf
              · have hh:=hp.1 q hq
                have h1:=edgeMatches_label l hl he
                have h2:=edgeMatches_label l hl hm'
                linarith
              · exact ⟨f,hf,hm'⟩
            have hw := ih hs.2 a p ht hp.2 hmem
            rcases he with rfl|rfl
            · exact Walk.forward hw
            · exact Walk.backward hw
          · have hmem : ∀ q∈(a,v)::p,∃ f∈es,edgeMatches f q := by
              intro q hq
              obtain ⟨f,hf,hm'⟩:=hm q hq
              rcases List.mem_cons.mp hf with rfl|hf
              · rcases List.mem_cons.mp hq with rfl|hq
                · exact False.elim (he hm')
                · obtain ⟨g,hg,hg'⟩:=hm (a,v) (by simp)
                  rcases List.mem_cons.mp hg with rfl|hg
                  · exact False.elim (he hg')
                  · have h1:=hs.1 g hg
                    have h2:=edgeMatches_label l hl hg'
                    have h3:=hp.1 q hq
                    have h4:=edgeMatches_label l hl hm'
                    linarith
              · exact ⟨f,hf,hm'⟩
            exact Walk.skip e (ih hs.2 v _ (Trace.append ht) (List.pairwise_cons.mpr hp) hmem)

end GelToken

#print axioms GelToken.edgeMatches
#print axioms GelToken.eventGraph
#print axioms GelToken.Trace
#print axioms GelToken.edgeMatches_label
#print axioms GelToken.trace_walk
