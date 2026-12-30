import Full

namespace TemporalFeedback
open Finset
variable {V : Type*}

theorem vertices_suffix_sublist {x z : V} {a b : List (V×V)}
    (h : follows x z a) : (vertices z b).Sublist (vertices x (a++b)) := by
  induction a generalizing x with
  | nil =>
    change x=z at h
    subst z
    exact List.Sublist.refl _
  | cons e a ih =>
    have ha : follows e.2 z a := h.2
    have he := ih ha
    change (vertices z b).Sublist (x::vertices e.2 (a++b))
    exact he.cons x

theorem vertices_prefix_sublist (x : V) (a b : List (V×V)) :
    (vertices x a).Sublist (vertices x (a++b)) := by
  unfold vertices
  exact ((List.sublist_append_left a b).map Prod.snd).cons_cons x

def SimpleBiAdmissible {T : Type*} (label : V×V→T→Prop) (early late : T→Prop)
    (up down : T→T→Prop) (l : List (V×V)) : Prop :=
  BiAdmissible label early late up down l ∧ ∃ x y, follows x y l ∧ (vertices x l).Nodup

theorem simpleBiAdmissible_subwalk_closed {T : Type*} (label : V×V→T→Prop)
    (early late : T→Prop) (up down : T→T→Prop) :
    SubwalkClosed (SimpleBiAdmissible label early late up down) := by
  intro a b c h
  obtain ⟨hbi,x,y,hwalk,hnd⟩ := h
  have hbi' := biAdmissible_subwalk_closed label early late up down a b c hbi
  obtain ⟨v,hab,hc⟩ := (follows_append (a++b) c x y).mp hwalk
  obtain ⟨u,ha,hb⟩ := (follows_append a b x v).mp hab
  have hverts := (vertices_suffix_sublist (b:=b) ha).trans (vertices_prefix_sublist x (a++b) c)
  exact ⟨hbi',u,v,hb,hverts.nodup hnd⟩

theorem simpleBiAdmissible_simple_at_endpoints {T : Type*} {label : V×V→T→Prop}
    {early late : T→Prop} {up down : T→T→Prop} {l : List (V×V)} {x y : V}
    (h : SimpleBiAdmissible label early late up down l) (hwalk : follows x y l) :
    (vertices x l).Nodup := by
  obtain ⟨_,u,v,hu,hnd⟩ := h
  cases l with
  | nil => simp [vertices]
  | cons e l =>
    have he : x=u := hwalk.1.trans hu.1.symm
    subst u
    exact hnd

theorem simple_temporal_bipath_domain_bound [DecidableEq V] {T : Type*}
    (label : V×V→T→Prop) (early late : T→Prop) (up down : T→T→Prop)
    (k : ℕ) (F : (V×V)→Bool)
    (hg : GapUnique F (SimpleBiAdmissible label early late up down))
    (token : V×V→Fin k×Bool)
    (htoken : ∀ a b, F a=true → F b=true → token a=token b → a=b)
    (x r s : V) (S : Finset (List (V×V)))
    (hS : ∀ l∈S, (follows x r l ∨ follows x s l) ∧
      SimpleBiAdmissible label early late up down l ∧
      (((l.filter F).map token).map Prod.fst).Nodup) :
    S.card≤2*(∑ j∈Finset.range (k+1),2^j*(k.factorial/(k-j).factorial)) :=
  finite_feedback_two_root_bound k F _ (simpleBiAdmissible_subwalk_closed label early late up down)
    hg token htoken x r s S hS

theorem edge_endpoints_in_vertices {x y : V} {l : List (V×V)}
    (h : follows x y l) {e : V×V} (he : e∈l) :
    e.1∈vertices x l ∧ e.2∈vertices x l := by
  induction l generalizing x with
  | nil => simp at he
  | cons f l ih =>
    rcases List.mem_cons.mp he with rfl|he
    · exact ⟨by simp [vertices,h.1],by simp [vertices]⟩
    · obtain ⟨h1,h2⟩ := ih h.2 he
      exact ⟨List.mem_cons_of_mem x h1,List.mem_cons_of_mem x h2⟩

theorem simple_marked_tokens_nodup {k : ℕ} (F : (V×V)→Bool) (token : V×V→Fin k×Bool)
    (hkey : ∀ e f, F e=true → F f=true → (token e).1=(token f).1 →
      (e.1=f.1 ∧ e.2=f.2) ∨ (e.1=f.2 ∧ e.2=f.1))
    {x y : V} {l : List (V×V)} (h : follows x y l) (hnd : (vertices x l).Nodup) :
    (((l.filter F).map token).map Prod.fst).Nodup := by
  induction l generalizing x with
  | nil => simp
  | cons e l ih =>
    have hnd' : (vertices e.2 l).Nodup := (List.nodup_cons.mp hnd).2
    have hnot : x∉vertices e.2 l := (List.nodup_cons.mp hnd).1
    have htail := ih h.2 hnd'
    by_cases he : F e=true
    · simp only [List.filter_cons,he,if_true,List.map_cons,List.nodup_cons]
      refine ⟨?_,htail⟩
      intro hm
      obtain ⟨ft,hft,heq⟩ := List.mem_map.mp hm
      obtain ⟨f,hf,hf'⟩ := List.mem_map.mp hft
      have hff := List.mem_filter.mp hf
      have hkey' : (token e).1=(token f).1 := by rw [hf']; exact heq.symm
      obtain ⟨h1,h2⟩ := edge_endpoints_in_vertices h.2 hff.1
      rcases hkey e f he hff.2 hkey' with ⟨hh,_⟩|⟨hh,_⟩
      · exact hnot (by rw [h.1,hh]; exact h1)
      · exact hnot (by rw [h.1,hh]; exact h2)
    · have he' : F e=false := Bool.eq_false_iff.mpr he
      simpa [he'] using htail

theorem simple_bipath_bound_auto_tokens [DecidableEq V] {T : Type*}
    (label : V×V→T→Prop) (early late : T→Prop) (up down : T→T→Prop)
    (k : ℕ) (F : (V×V)→Bool)
    (hg : GapUnique F (SimpleBiAdmissible label early late up down))
    (token : V×V→Fin k×Bool)
    (htoken : ∀ a b, F a=true → F b=true → token a=token b → a=b)
    (hkey : ∀ e f, F e=true → F f=true → (token e).1=(token f).1 →
      (e.1=f.1 ∧ e.2=f.2) ∨ (e.1=f.2 ∧ e.2=f.1))
    (x r s : V) (S : Finset (List (V×V)))
    (hS : ∀ l∈S, (follows x r l ∨ follows x s l) ∧
      SimpleBiAdmissible label early late up down l) :
    S.card≤2*(∑ j∈Finset.range (k+1),2^j*(k.factorial/(k-j).factorial)) := by
  apply simple_temporal_bipath_domain_bound label early late up down k F hg token htoken x r s S
  intro l hl
  obtain ⟨hwalk,hadm⟩ := hS l hl
  refine ⟨hwalk,hadm,?_⟩
  rcases hwalk with hwalk|hwalk
  · exact simple_marked_tokens_nodup F token hkey hwalk (simpleBiAdmissible_simple_at_endpoints hadm hwalk)
  · exact simple_marked_tokens_nodup F token hkey hwalk (simpleBiAdmissible_simple_at_endpoints hadm hwalk)

end TemporalFeedback

#print axioms TemporalFeedback.vertices_suffix_sublist
#print axioms TemporalFeedback.vertices_prefix_sublist
#print axioms TemporalFeedback.simpleBiAdmissible_subwalk_closed
#print axioms TemporalFeedback.simpleBiAdmissible_simple_at_endpoints
#print axioms TemporalFeedback.simple_temporal_bipath_domain_bound

#print axioms TemporalFeedback.edge_endpoints_in_vertices
#print axioms TemporalFeedback.simple_marked_tokens_nodup
#print axioms TemporalFeedback.simple_bipath_bound_auto_tokens
