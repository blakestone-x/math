import Benso.Extract
namespace Benso
universe u v
variable {V : Type u} {T : Type v}
inductive Decorates (P : Grammar V T) : Tree V T → List T → Prop
  | leaf (a : T) : Decorates P (.leaf a) [a]
  | node (A : V) (ts : List (Tree V T)) (ws : List (List T)) (u v : List T)
      (hc : cycleContext P A u v) (hw : List.Forall₂ (Decorates P) ts ws) :
      Decorates P (.node A ts) (u ++ ws.flatten ++ v)
theorem choose_children (P : Grammar V T) (F : Set V) (ts : List (Tree V T))
    (h : ∀ t ∈ ts, ∃ s, symbol s = symbol t ∧ valid P s ∧ noRepeat F s ∧ Decorates P s (yield t)) :
    ∃ ss : List (Tree V T), ss.map symbol = ts.map symbol ∧
      (∀ s ∈ ss, valid P s ∧ noRepeat F s) ∧ List.Forall₂ (Decorates P) ss (ts.map yield) := by
  induction ts with
  | nil => exact ⟨[],rfl,by simp,.nil⟩
  | cons t ts ih =>
    obtain ⟨s,hs,hv,hn,hd⟩ := h t (by simp)
    obtain ⟨ss,hss,hvs,hds⟩ := ih (fun t ht => h t (by simp [ht]))
    refine ⟨s::ss,by simp [hs,hss],?_,.cons hd hds⟩
    intro x hx
    simp only [List.mem_cons] at hx
    rcases hx with rfl | hx
    · exact ⟨hv,hn⟩
    · exact hvs x hx
theorem prune (P : Grammar V T) (F : Set V) (t : Tree V T) (ht : valid P t)
    (hF : ∀ A ∈ labels t, A ∉ F) :
    ∃ s, symbol s = symbol t ∧ valid P s ∧ noRepeat F s ∧ Decorates P s (yield t) := by
  cases t with
  | leaf a => exact ⟨.leaf a,rfl,valid_leaf P a,noRepeat_leaf F a,by rw [yield_leaf]; exact .leaf a⟩
  | node A ss =>
    obtain ⟨u,v,ts,hc,hv,hy,hn,hle,hlabels⟩ := root_cut P A ss ht
    have hA : A ∉ F := hF A (by simp)
    have hchild (x : Tree V T) (hx : x ∈ ts) : ∀ B ∈ labels x, B ∉ insert A F := by
      intro B hB
      have hBF := hF B (hlabels B (labels_child A ts hx B hB))
      have hBA : B ≠ A := by rintro rfl; exact hn x hx hB
      simpa [Set.mem_insert_iff] using And.intro hBA hBF
    obtain ⟨rs,hr,hvr,hdr⟩ := choose_children P (insert A F) ts (fun x hx =>
      prune P (insert A F) x ((valid_node P A ts).1 hv |>.2 x hx) (hchild x hx))
    refine ⟨.node A rs,rfl,?_,?_,?_⟩
    · exact (valid_node P A rs).2 ⟨by rw [hr]; exact ((valid_node P A ts).1 hv).1,
        fun r hr => (hvr r hr).1⟩
    · exact (noRepeat_node F A rs).2 ⟨hA,fun r hr => (hvr r hr).2⟩
    · rw [hy,yield_node,List.flatMap_def]
      exact .node A rs (ts.map yield) u v hc hdr
termination_by sizeOf t
decreasing_by
  subst t
  exact lt_of_lt_of_le (subtree_size A ts hx) hle
theorem reconstruct_children (P : Grammar V T) (ts : List (Tree V T)) (ws : List (List T))
    (h : List.Forall₂ (fun t w => ∃ s, symbol s = symbol t ∧ valid P s ∧ yield s = w) ts ws) :
    ∃ ss : List (Tree V T), ss.map symbol = ts.map symbol ∧ (∀ s ∈ ss, valid P s) ∧
      ss.flatMap yield = ws.flatten := by
  induction h with
  | nil => exact ⟨[],rfl,by simp,rfl⟩
  | cons h htail ih =>
    obtain ⟨s,hs,hv,hy⟩ := h
    obtain ⟨ss,hss,hvs,hys⟩ := ih
    refine ⟨s::ss,by simp [hs,hss],?_,by simp [hy,hys]⟩
    intro x hx
    simp only [List.mem_cons] at hx
    rcases hx with rfl | hx
    · exact hv
    · exact hvs x hx
theorem reconstruct (P : Grammar V T) (s : Tree V T) (w : List T) (hs : valid P s)
    (hd : Decorates P s w) : ∃ t, symbol t = symbol s ∧ valid P t ∧ yield t = w := by
  cases hd with
  | leaf a => exact ⟨.leaf a,rfl,valid_leaf P a,yield_leaf a⟩
  | node A ts ws u v hc hw =>
    have hh : List.Forall₂ (fun t w => ∃ s, symbol s = symbol t ∧ valid P s ∧ yield s = w) ts ws := by
      -- strengthen by the membership evidence needed for recursive calls
      have aux (ls : List (Tree V T)) (ms : List (List T)) (hsub : ∀ x ∈ ls, x ∈ ts)
          (hrel : List.Forall₂ (Decorates P) ls ms) :
          List.Forall₂ (fun t w => ∃ s, symbol s = symbol t ∧ valid P s ∧ yield s = w) ls ms := by
        induction hrel with
        | nil => exact .nil
        | cons ht htail ih =>
          rename_i t w ls ms
          have hmem := hsub t (by simp)
          exact .cons (reconstruct P t w ((valid_node P A ts).1 hs |>.2 t hmem) ht)
            (ih (fun x hx => hsub x (by simp [hx])))
      exact aux ts ws (fun _ h => h) hw
    obtain ⟨ss,hss,hv,hy⟩ := reconstruct_children P ts ws hh
    have hvs : valid P (.node A ss) := (valid_node P A ss).2
      ⟨by rw [hss]; exact ((valid_node P A ts).1 hs).1,hv⟩
    obtain ⟨t,ht,hts,hty⟩ := cycle_wrap P A u v hc (.node A ss) hvs rfl
    exact ⟨t,hts,ht,by simpa [hy] using hty⟩
termination_by sizeOf s
decreasing_by
  subst s
  exact subtree_size A ts hmem
def language (P : Grammar V T) (A : V) : Set (List T) :=
  {w | ∃ t : Tree V T, symbol t = Sum.inl A ∧ valid P t ∧ yield t = w}
theorem skeleton_language (P : Grammar V T) (A : V) (w : List T) :
    w ∈ language P A ↔ ∃ s : Tree V T, symbol s = Sum.inl A ∧ valid P s ∧ noRepeat ∅ s ∧ Decorates P s w := by
  constructor
  · rintro ⟨t,ht,hv,rfl⟩
    obtain ⟨s,hs,hvs,hn,hd⟩ := prune P ∅ t hv (by simp)
    exact ⟨s,hs.trans ht,hvs,hn,hd⟩
  · rintro ⟨s,hs,hv,_,hd⟩
    obtain ⟨t,ht,hvt,hy⟩ := reconstruct P s w hv hd
    exact ⟨t,ht.trans hs,hvt,hy⟩
end Benso

#print axioms Benso.Decorates
#print axioms Benso.choose_children
#print axioms Benso.prune
#print axioms Benso.reconstruct_children
#print axioms Benso.reconstruct
#print axioms Benso.language
#print axioms Benso.skeleton_language
