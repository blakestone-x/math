import GenericTrace
namespace GelLower
open GelToken
variable {V : Type*} [DecidableEq V]

def pathEdges : List V→List (V×V)
  | a::b::cs=>(a,b)::pathEdges (b::cs)
  | _=>[]

omit [DecidableEq V] in
theorem labels_edges (l : V→V→ℝ) (p : List V) :
    labels l p=(pathEdges p).map (fun e=>l e.1 e.2) := by
  induction p with
  | nil=>rfl
  | cons a p ih=>
      cases p with
      | nil=>rfl
      | cons b p=>simp only [labels,pathEdges,List.map_cons]; congr 1

omit [DecidableEq V] in
theorem edges_graph (G : V→V→Prop) (p : List V) (hp : p.IsChain G) :
    ∀ e∈pathEdges p,G e.1 e.2 := by
  induction p with
  | nil=>simp [pathEdges]
  | cons a p ih=>
      cases p with
      | nil=>simp [pathEdges]
      | cons b p=>
          rw [List.isChain_cons_cons] at hp
          intro e he
          rcases List.mem_cons.mp he with rfl|he
          · exact hp.1
          · exact ih hp.2 e he

omit [DecidableEq V] in
theorem pathEdges_injective_head (u : V) (p q : List V) (h : pathEdges (u::p)=pathEdges (u::q)) :
    p=q := by
  induction p generalizing u q with
  | nil=>cases q <;> simp [pathEdges] at h ⊢
  | cons a p ih=>
      cases q with
      | nil=>simp [pathEdges] at h
      | cons b q=>
          simp only [pathEdges,List.cons.injEq,Prod.mk.injEq,true_and] at h
          obtain ⟨rfl,hh⟩:=h
          exact congrArg (List.cons a) (ih a q hh)

omit [DecidableEq V] in
theorem trace_prepend (u a b : V) (p : List (V×V)) (ht : Trace a b p) :
    Trace u b (p++[(u,a)]) := by
  induction ht with
  | nil=>exact Trace.append (Trace.nil u)
  | append ht ih=>exact Trace.append ih

omit [DecidableEq V] in
theorem path_trace (u v : V) (p : List V) :
    Trace u v (pathEdges (u::p++[v])).reverse := by
  induction p generalizing u with
  | nil=>exact Trace.append (Trace.nil u)
  | cons a p ih=>
      simp only [List.cons_append,pathEdges,List.reverse_cons]
      exact trace_prepend u a v _ (ih a)

omit [DecidableEq V] in
theorem event_label_injective (es : List (V×V)) (l : V→V→ℝ)
    (hs : es.Pairwise (fun e p=>l p.1 p.2<l e.1 e.2))
    {e f : V×V} (he:e∈es) (hf:f∈es) (h : l e.1 e.2=l f.1 f.2) : e=f := by
  have hn : (es.map (fun e=>l e.1 e.2)).Nodup := by
    rw [List.nodup_iff_pairwise_ne,List.pairwise_map]
    exact hs.imp (fun h=>ne_of_gt h)
  exact List.inj_on_of_nodup_map hn he hf h

omit [DecidableEq V] in
theorem consecutive_strict (es : List (V×V)) (l : V→V→ℝ) (hl : ∀ a b,l a b=l b a)
    (hs : es.Pairwise (fun e p=>l p.1 p.2<l e.1 e.2))
    (a b c : V) (hac:a≠c) (hab:eventGraph es a b) (hbc:eventGraph es b c) (h:l a b≤l b c) :
    l a b<l b c := by
  by_contra! hbad
  obtain ⟨e,he,he'⟩:=hab
  obtain ⟨f,hf,hf'⟩:=hbc
  have hh := event_label_injective es l hs he hf (by
    rw [edgeMatches_label l hl he',edgeMatches_label l hl hf']; exact le_antisymm h hbad)
  subst f
  rcases he' with he'|he' <;> rcases hf' with hf'|hf'
  all_goals have hh' := he'.symm.trans hf'
  all_goals rcases Prod.mk.inj hh' with ⟨h1,h2⟩
  all_goals first | exact hac h1 | exact hac h2 | exact hac (h1.trans h2) | exact hac (h2.trans h1)

omit [DecidableEq V] in
theorem strict_path_labels (es : List (V×V)) (l : V→V→ℝ) (hl : ∀ a b,l a b=l b a)
    (hs : es.Pairwise (fun e p=>l p.1 p.2<l e.1 e.2)) (p : List V)
    (hp : monotonePath (eventGraph es) l p) : (labels l p).IsChain (·<·) := by
  induction p with
  | nil=>simp [labels]
  | cons a p ih=>
      cases p with
      | nil=>simp [labels]
      | cons b p=>
          cases p with
          | nil=>simp [labels]
          | cons c p=>
              obtain ⟨hn,hg,hweak⟩:=hp
              have hac : a≠c := fun he=>(List.nodup_cons.mp hn).1 (by simp [he])
              rw [List.isChain_cons_cons] at hg
              have hbc := (List.isChain_cons_cons.mp hg.2).1
              simp only [labels,List.isChain_cons_cons] at hweak ⊢
              exact ⟨consecutive_strict es l hl hs a b c hac hg.1 hbc hweak.1,
                ih ⟨hn.of_cons,hg.2,by simpa only [labels] using hweak.2⟩⟩

theorem path_walk (es : List (V×V)) (l : V→V→ℝ) (hl : ∀ a b,l a b=l b a)
    (hs : es.Pairwise (fun e p=>l p.1 p.2<l e.1 e.2)) (u v : V) (p : List V)
    (hp : monotonePath (eventGraph es) l (u::p++[v])) :
    Walk es u v (pathEdges (u::p++[v])).reverse := by
  apply trace_walk es l hl hs u v _ (path_trace u v p)
  · have hh := strict_path_labels es l hl hs _ hp
    rw [labels_edges,List.isChain_iff_pairwise,List.pairwise_map] at hh
    simpa only [List.pairwise_reverse] using hh
  · intro e he
    simpa only [Prod.mk.eta] using edges_graph _ _ hp.2.1 e (List.mem_reverse.mp he)

theorem good_of_ordered_events (es : List (V×V)) (l : V→V→ℝ) (hl : ∀ a b,l a b=l b a)
    (hs : es.Pairwise (fun e p=>l p.1 p.2<l e.1 e.2)) (hn:noCollision es) :
    Good (eventGraph es) l := by
  intro u v huv p q hp hq
  have he:=walk_unique es hn u v _ _ (path_walk es l hl hs u v p hp) (path_walk es l hl hs u v q hq)
  have h' : pathEdges (u::p++[v])=pathEdges (u::q++[v]) := List.reverse_injective he
  exact List.append_cancel_right (pathEdges_injective_head u (p++[v]) (q++[v]) h')

end GelLower

#print axioms GelLower.pathEdges
#print axioms GelLower.labels_edges
#print axioms GelLower.edges_graph
#print axioms GelLower.pathEdges_injective_head
#print axioms GelLower.trace_prepend
#print axioms GelLower.path_trace
#print axioms GelLower.event_label_injective
#print axioms GelLower.consecutive_strict
#print axioms GelLower.strict_path_labels
#print axioms GelLower.path_walk
#print axioms GelLower.good_of_ordered_events
