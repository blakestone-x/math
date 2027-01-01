import Sorting.PureComponent
namespace Sorting
variable {I : Type*} [Fintype I] [DecidableEq I]
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false

def graphAuto (F S : Layer I) (e : I≃I) : Prop :=
  ∀ a b,strict F S (e a) (e b)↔strict F S a b

def localAlign (F S T : Layer I) (U : Set I) (e : I≃I) : Prop :=
  (∀ i∈U,e i∈U) ∧ (∀ i∉U,e i=i) ∧ graphAuto F S e ∧
  ∀ i∈U,e (S.mate i)=T.mate (e i)

theorem leaf_same_edges (F S : Layer I) (hn : noRepeat F S) (ha : noAligned F S)
    {v a b : I} (hda : deg F S a≤1) (hdb : deg F S b≤1)
    (hea : adj F S a v) (heb : adj F S b v) :
    (∀ y,strict F S a y↔strict F S b y) ∧ (∀ y,strict F S y a↔strict F S y b) := by
  have hoa : (∀ y,strict F S a y→y=v) := fun y h => leaf_unique_neighbor F S hda (Or.inl h) hea
  have hob : (∀ y,strict F S b y→y=v) := fun y h => leaf_unique_neighbor F S hdb (Or.inl h) heb
  have hia : (∀ y,strict F S y a→y=v) := fun y h => leaf_unique_neighbor F S hda (Or.inr h) hea
  have hib : (∀ y,strict F S y b→y=v) := fun y h => leaf_unique_neighbor F S hdb (Or.inr h) heb
  have hdir : strict F S a v↔strict F S b v := by
    constructor
    · intro h
      rcases heb with h'|h'
      · exact h'
      · exact ((src_not_snk F S v).1 (strict_types F S hn ha h').1 (strict_types F S hn ha h).2).elim
    · intro h
      rcases hea with h'|h'
      · exact h'
      · exact ((src_not_snk F S v).1 (strict_types F S hn ha h').1 (strict_types F S hn ha h).2).elim
  have hdir' : strict F S v a↔strict F S v b := by
    constructor
    · intro h
      rcases heb with h'|h'
      · exact ((src_not_snk F S v).1 (strict_types F S hn ha h).1 (strict_types F S hn ha h').2).elim
      · exact h'
    · intro h
      rcases hea with h'|h'
      · exact ((src_not_snk F S v).1 (strict_types F S hn ha h).1 (strict_types F S hn ha h').2).elim
      · exact h'
  constructor
  · intro y
    constructor
    · intro h; rw [hoa y h];exact hdir.1 (hoa y h ▸ h)
    · intro h; rw [hob y h];exact hdir.2 (hob y h ▸ h)
  · intro y
    constructor
    · intro h; rw [hia y h];exact hdir'.1 (hia y h ▸ h)
    · intro h; rw [hib y h];exact hdir'.2 (hib y h ▸ h)

theorem swap_same_edges (F S : Layer I) {a b : I}
    (h : (∀ y,strict F S a y↔strict F S b y) ∧ (∀ y,strict F S y a↔strict F S y b)) :
    graphAuto F S (Equiv.swap a b) := by
  intro i j
  have h₁ : ∀ y,strict F S (Equiv.swap a b i) y↔strict F S i y := by
    intro y
    by_cases hi : i=a
    · subst i; rw [Equiv.swap_apply_left];exact (h.1 y).symm
    · by_cases hj : i=b
      · subst i;rw [Equiv.swap_apply_right];exact h.1 y
      · rw [Equiv.swap_apply_of_ne_of_ne hi hj]
  have h₂ : strict F S i (Equiv.swap a b j)↔strict F S i j := by
    by_cases hi : j=a
    · subst j;rw [Equiv.swap_apply_left];exact (h.2 i).symm
    · by_cases hj : j=b
      · subst j;rw [Equiv.swap_apply_right];exact h.2 i
      · rw [Equiv.swap_apply_of_ne_of_ne hi hj]
  exact (h₁ _).trans h₂

theorem leaf_component_align (F S G T : Layer I) (hnF : noRepeat F S) (haF : noAligned F S)
    (hnG : noRepeat G T) (haG : noAligned G T) (he : ∀ a b,strict F S a b↔strict G T a b) {v : I}
    (hv : diff S T v) (hd : 3≤deg F S v) :
    ∃ e : I≃I, localAlign F S T (Orbit.component S T v) e := by
  obtain ⟨hs,ht,hds,hdt⟩ := degree_three_partners F S G T hnF haF hnG haG he hv hd
  obtain ⟨hTa,hSb⟩ := degree_three_leaf_fixed_other F S G T hnF haF hnG haG he hv hd
  let a := S.mate v
  let b := T.mate v
  have ha : a≠v := hs
  have hb : b≠v := ht
  have hab : a≠b := hv
  have hSa : S.mate a=v := S.inv v
  have hTb : T.mate b=v := T.inv v
  let U : Set I := {v,a,b}
  have hScl : closed S U := by
    intro i hi
    change i=v∨i=a∨i=b at hi
    change S.mate i=v∨S.mate i=a∨S.mate i=b
    rcases hi with hi|hi|hi
    · exact Or.inr (Or.inl (congrArg S.mate hi))
    · rw [hi,hSa]; exact Or.inl rfl
    · rw [hi];exact Or.inr (Or.inr hSb)
  have hTcl : closed T U := by
    intro i hi
    change i=v∨i=a∨i=b at hi
    change T.mate i=v∨T.mate i=a∨T.mate i=b
    rcases hi with hi|hi|hi
    · exact Or.inr (Or.inr (congrArg T.mate hi))
    · rw [hi];exact Or.inr (Or.inl hTa)
    · rw [hi,hTb];exact Or.inl rfl
  have hEq : Orbit.component S T v=U := by
    apply Set.Subset.antisymm (Orbit.component_subset_closed S T U hScl hTcl (by simp [U])) ?_
    intro i hi
    change i=v∨i=a∨i=b at hi
    rcases hi with hi|hi|hi
    · rw [hi];exact Orbit.component_refl S T v
    · rw [hi];exact Orbit.component_closed_S S T v v (Orbit.component_refl S T v)
    · rw [hi];exact Orbit.component_closed_T S T v v (Orbit.component_refl S T v)
  have hea : adj F S a v := adj_symm (adj_edgeAt F S v hs)
  have heb : adj F S b v := adj_symm ((adj_edgeAt G T v ht).elim (fun h => Or.inl ((he _ _).2 h)) (fun h => Or.inr ((he _ _).2 h)))
  let e := Equiv.swap a b
  have hv' : e v=v := Equiv.swap_apply_of_ne_of_ne ha.symm hb.symm
  have hea' : e a=b := Equiv.swap_apply_left a b
  have heb' : e b=a := Equiv.swap_apply_right a b
  have hT_a : T.mate a=a := hTa
  have hS_b : S.mate b=b := hSb
  refine ⟨e,?_⟩
  rw [hEq]
  refine ⟨?_,?_,swap_same_edges F S (leaf_same_edges F S hnF haF hds.le hdt.le hea heb),?_⟩
  · intro i hi
    change i=v∨i=a∨i=b at hi
    change e i=v∨e i=a∨e i=b
    rcases hi with rfl|rfl|rfl <;> simp [hv',hea',heb']
  · intro i hi
    exact Equiv.swap_apply_of_ne_of_ne (fun h => hi (Or.inr (Or.inl h))) (fun h => hi (Or.inr (Or.inr h)))
  · intro i hi
    change i=v∨i=a∨i=b at hi
    rcases hi with hi|hi|hi
    · rw [hi]
      change e a=T.mate (e v)
      rw [hea',hv']
    · rw [hi,hSa,hv',hea',hTb]
    · rw [hi,hS_b,heb',hT_a]

theorem pure_component_align (F S G T : Layer I)
    (hnF : noRepeat F S) (haF : noAligned F S) (hnG : noRepeat G T) (haG : noAligned G T)
    (hfF : F.free.card≤1) (hfG : G.free.card≤1) (he : ∀ a b,strict F S a b↔strict G T a b)
    (x : I) (hx : diff S T x) (hdeg : ∀ y∈Orbit.component S T x,deg F S y≤2) :
    ∃ e : I≃I, localAlign F S T (Orbit.component S T x) e := by
  classical
  let U := Orbit.component S T x
  have hclosed := pure_component_graph_closed F S G T hnF haF hnG haG he hx hdeg
  obtain ⟨e,hmate,hgraph⟩ := pure_component_reflection F S G T hnF haF hnG haG hfF hfG he x hx hdeg
  let f : Equiv.Perm I := Equiv.Perm.ofSubtype e
  have hf (a : I) (ha : a∈U) : f a=(e ⟨a,ha⟩).val := Equiv.Perm.ofSubtype_apply_of_mem e ha
  have hfix (a : I) (ha : a∉U) : f a=a := Equiv.Perm.ofSubtype_apply_of_not_mem e ha
  have hmem (a : I) (ha : a∈U) : f a∈U := by rw [hf a ha];exact (e ⟨a,ha⟩).property
  refine ⟨f,hmem,hfix,?_,?_⟩
  · intro a b
    by_cases ha : a∈U <;> by_cases hb : b∈U
    · rw [hf a ha,hf b hb];exact hgraph ⟨a,ha⟩ ⟨b,hb⟩
    · have hh : ¬strict F S a b := fun h => hb (hclosed a ha b (Or.inl h))
      have hh' : ¬strict F S (f a) (f b) := by rw [hfix b hb];exact fun h => hb (hclosed _ (hmem a ha) b (Or.inl h))
      exact iff_of_false hh' hh
    · have hh : ¬strict F S a b := fun h => ha (hclosed b hb a (Or.inr h))
      have hh' : ¬strict F S (f a) (f b) := by rw [hfix a ha];exact fun h => ha (hclosed _ (hmem b hb) a (Or.inr h))
      exact iff_of_false hh' hh
    · rw [hfix a ha,hfix b hb]
  · intro a ha
    rw [hf a ha,hf (S.mate a) (Orbit.component_closed_S S T x a ha)]
    exact hmate ⟨a,ha⟩

theorem any_component_align (F S G T : Layer I)
    (hnF : noRepeat F S) (haF : noAligned F S) (hnG : noRepeat G T) (haG : noAligned G T)
    (hfF : F.free.card≤1) (hfG : G.free.card≤1) (he : ∀ a b,strict F S a b↔strict G T a b)
    (x : I) : ∃ e : I≃I,localAlign F S T (Orbit.component S T x) e := by
  classical
  by_cases hx : diff S T x
  · by_cases hdeg : ∃ y∈Orbit.component S T x,3≤deg F S y
    · obtain ⟨y,hy,hdy⟩ := hdeg
      have hd := pure_component_diff S T hx hy
      have hh := leaf_component_align F S G T hnF haF hnG haG he hd hdy
      rw [Orbit.component_eq S T hy] at hh
      exact hh
    · have hdeg' : ∀ y∈Orbit.component S T x,deg F S y≤2 := by
        intro y hy
        by_contra! hh
        exact hdeg ⟨y,hy,hh⟩
      exact pure_component_align F S G T hnF haF hnG haG hfF hfG he x hx hdeg'
  · have hc : Orbit.component S T x⊆({x | diff S T x}:Set I)ᶜ :=
      Orbit.component_subset_closed S T _ (closed_compl S _ (diff_closed_S S T)) (closed_compl T _ (diff_closed_T S T)) hx
    exact ⟨Equiv.refl I,fun _ h => h,fun _ _ => rfl,fun _ _ => Iff.rfl,
      fun i hi => not_ne_iff.mp (hc hi)⟩
end Sorting

#print axioms Sorting.graphAuto
#print axioms Sorting.localAlign
#print axioms Sorting.leaf_same_edges
#print axioms Sorting.swap_same_edges
#print axioms Sorting.leaf_component_align
#print axioms Sorting.pure_component_align
#print axioms Sorting.any_component_align
