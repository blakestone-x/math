import BC.Boundary
namespace BC
open scoped BigOperators
noncomputable section
open Classical

/-- Actual residual adjacency after removing the finite edge set F. -/
def RetAdj {n : ℕ} (G : Graph n) (F : Finset (Edge n)) (u v : Vertex n) : Prop :=
  (u,v)∈edgeSet G \ F ∨ (v,u)∈edgeSet G \ F

def Reach {n : ℕ} (G : Graph n) (F : Finset (Edge n)) (u v : Vertex n) : Prop :=
  Relation.ReflTransGen (RetAdj G F) u v

def Component {n : ℕ} (G : Graph n) (F : Finset (Edge n)) (u : Vertex n) :
    Finset (Vertex n) := Finset.univ.filter (Reach G F u)

@[simp] theorem component_mem {n : ℕ} (G : Graph n) (F : Finset (Edge n)) (u v : Vertex n) :
    v∈Component G F u ↔ Reach G F u v := by simp [Component]

theorem reach_refl {n : ℕ} (G : Graph n) (F : Finset (Edge n)) (u : Vertex n) :
    Reach G F u u := Relation.ReflTransGen.refl

theorem reach_symm {n : ℕ} {G : Graph n} {F : Finset (Edge n)} {u v : Vertex n}
    (h : Reach G F u v) : Reach G F v u := by
  induction h with
  | refl => exact Relation.ReflTransGen.refl
  | @tail b c _ he ih =>
    have hr : RetAdj G F c b := Or.symm he
    exact (Relation.ReflTransGen.single hr).trans ih

theorem reach_trans {n : ℕ} {G : Graph n} {F : Finset (Edge n)} {u v w : Vertex n}
    (h : Reach G F u v) (h' : Reach G F v w) : Reach G F u w := h.trans h'

theorem component_refl {n : ℕ} (G : Graph n) (F : Finset (Edge n)) (u : Vertex n) :
    u∈Component G F u := (component_mem G F u u).mpr (reach_refl G F u)

theorem components_disjoint {n : ℕ} {G : Graph n} {F : Finset (Edge n)} {u v : Vertex n}
    (hne : ¬Reach G F u v) : Disjoint (Component G F u) (Component G F v) := by
  rw [Finset.disjoint_left]
  intro z hu hv
  exact hne (reach_trans ((component_mem _ _ _ _).mp hu)
    (reach_symm ((component_mem _ _ _ _).mp hv)))

theorem adj_mono {n : ℕ} {G : Graph n} {F D : Finset (Edge n)} (h : D⊆F)
    {u v : Vertex n} : RetAdj G F u v → RetAdj G D u v := by
  unfold RetAdj
  intro ha
  rcases ha with ha | ha
  · exact Or.inl (Finset.mem_sdiff.mpr ⟨(Finset.mem_sdiff.mp ha).1,
      fun hd => (Finset.mem_sdiff.mp ha).2 (h hd)⟩)
  · exact Or.inr (Finset.mem_sdiff.mpr ⟨(Finset.mem_sdiff.mp ha).1,
      fun hd => (Finset.mem_sdiff.mp ha).2 (h hd)⟩)

theorem reach_mono {n : ℕ} {G : Graph n} {F D : Finset (Edge n)} (h : D⊆F)
    {u v : Vertex n} (hr : Reach G F u v) : Reach G D u v := by
  induction hr with
  | refl => exact Relation.ReflTransGen.refl
  | tail _ he ih => exact ih.tail (adj_mono h he)

theorem component_mono {n : ℕ} {G : Graph n} {F D : Finset (Edge n)} (h : D⊆F) (u : Vertex n) :
    Component G F u ⊆ Component G D u := by
  intro v hv
  exact (component_mem _ _ _ _).mpr (reach_mono h ((component_mem _ _ _ _).mp hv))

theorem component_boundary_subset {n : ℕ} (G : Graph n) (F : Finset (Edge n)) (u : Vertex n) :
    boundary G (Component G F u) ⊆ F := by
  intro e he
  obtain ⟨he,ha⟩ := Finset.mem_filter.mp he
  by_contra hf
  rcases ha with ha | ha
  · have hstep : RetAdj G F e.1 e.2 := Or.inl (Finset.mem_sdiff.mpr ⟨he,hf⟩)
    exact ha.2 ((component_mem _ _ _ _).mpr (((component_mem _ _ _ _).mp ha.1).tail hstep))
  · have hstep : RetAdj G F e.2 e.1 := Or.inr (Finset.mem_sdiff.mpr ⟨he,hf⟩)
    exact ha.1 ((component_mem _ _ _ _).mpr (((component_mem _ _ _ _).mp ha.2).tail hstep))

theorem retained_boundary_stays {n : ℕ} (G : Graph n) (X : Finset (Vertex n))
    {u v : Vertex n} (hu : u∈X) (h : RetAdj G (boundary G X) u v) : v∈X := by
  by_contra hv
  rcases h with h | h
  · exact (Finset.mem_sdiff.mp h).2
      (Finset.mem_filter.mpr ⟨(Finset.mem_sdiff.mp h).1,Or.inl ⟨hu,hv⟩⟩)
  · exact (Finset.mem_sdiff.mp h).2
      (Finset.mem_filter.mpr ⟨(Finset.mem_sdiff.mp h).1,Or.inr ⟨hv,hu⟩⟩)

theorem path_boundary_stays {n : ℕ} (G : Graph n) (X : Finset (Vertex n))
    {u v : Vertex n} (hu : u∈X) (h : Reach G (boundary G X) u v) : v∈X := by
  induction h with
  | refl => exact hu
  | tail _ he ih => exact retained_boundary_stays G X ih he

theorem induced_retained {n : ℕ} (G : Graph n) (X : Finset (Vertex n))
    {u v : Vertex n} (h : Adj G X u v) : RetAdj G (boundary G X) u v := by
  rcases h with h | h
  · obtain ⟨he,hu,hv⟩ := Finset.mem_filter.mp h
    exact Or.inl (Finset.mem_sdiff.mpr ⟨he,fun hb => by
      rcases (Finset.mem_filter.mp hb).2 with hh | hh
      · exact hh.2 hv
      · exact hh.1 hu⟩)
  · obtain ⟨he,hv,hu⟩ := Finset.mem_filter.mp h
    exact Or.inr (Finset.mem_sdiff.mpr ⟨he,fun hb => by
      rcases (Finset.mem_filter.mp hb).2 with hh | hh
      · exact hh.2 hu
      · exact hh.1 hv⟩)

theorem induced_reach {n : ℕ} (G : Graph n) (X : Finset (Vertex n)) {u v : Vertex n}
    (h : Relation.ReflTransGen (Adj G X) u v) : Reach G (boundary G X) u v := by
  induction h with
  | refl => exact Relation.ReflTransGen.refl
  | tail _ he ih => exact ih.tail (induced_retained G X he)

theorem boundary_complement {n : ℕ} (G : Graph n) (X : Finset (Vertex n)) :
    boundary G (outside X)=boundary G X := by
  ext e
  simp only [boundary,Finset.mem_filter,outside_mem,not_not]
  tauto

theorem component_boundary_left {n : ℕ} (G : Graph n) (X : Finset (Vertex n))
    (hX : Connected G X) (u : Vertex n) (hu : u∈X) :
    Component G (boundary G X) u=X := by
  ext v
  rw [component_mem]
  exact ⟨path_boundary_stays G X hu,fun hv => induced_reach G X (hX u hu v hv)⟩

theorem component_boundary_right {n : ℕ} (G : Graph n) (X : Finset (Vertex n))
    (hX : Connected G (outside X)) (u : Vertex n) (hu : u∉X) :
    Component G (boundary G X) u=outside X := by
  rw [← boundary_complement G X]
  exact component_boundary_left G (outside X) hX u ((outside_mem X u).mpr hu)

/-- A valid extra edge-cut as in the source: deletion of actual graph edges,
at least two components and every residual component has size at least m. -/
def ValidCut {n : ℕ} (G : Graph n) (m : ℕ) (F : Finset (Edge n)) : Prop :=
  F⊆edgeSet G ∧ (∃ u v, ¬Reach G F u v) ∧
  ∀ u, m≤(Component G F u).card

def MinimumCut {n : ℕ} (G : Graph n) (m : ℕ) (F : Finset (Edge n)) : Prop :=
  ValidCut G m F ∧ ∀ D, ValidCut G m D → F.card≤D.card

def OptimalOrder (n m r : ℕ) : Prop :=
  m≤r ∧ r≤2^n/2 ∧ ∀ s, m≤s → s≤2^n/2 → xi n r≤xi n s

theorem valid_boundary {n : ℕ} (G : Graph n) (m : ℕ) (X : Finset (Vertex n))
    (hm : 0<m) (hs : m≤X.card) (ht : m≤(outside X).card)
    (hX : Connected G X) (hY : Connected G (outside X)) :
    ValidCut G m (boundary G X) := by
  refine ⟨boundary_subset G X,?_,?_⟩
  · obtain ⟨u,hu⟩ := Finset.card_pos.mp (by omega : 0<X.card)
    obtain ⟨v,hv⟩ := Finset.card_pos.mp (by omega : 0<(outside X).card)
    exact ⟨u,v,fun h => (outside_mem X v).mp hv (path_boundary_stays G X hu h)⟩
  · intro u
    by_cases hu : u∈X
    · rw [component_boundary_left G X hX u hu]; exact hs
    · rw [component_boundary_right G X hY u hu]; exact ht

theorem valid_component_boundary {n : ℕ} (G : Graph n) (m : ℕ) (F : Finset (Edge n))
    (hF : ValidCut G m F) (u v : Vertex n) (hv : ¬Reach G F u v) :
    ValidCut G m (boundary G (Component G F u)) := by
  refine ⟨boundary_subset _ _,?_,?_⟩
  · refine ⟨u,v,?_⟩
    intro h
    exact hv ((component_mem _ _ _ _).mp
      (path_boundary_stays G (Component G F u) (component_refl G F u) h))
  · intro w
    exact (hF.2.2 w).trans (Finset.card_le_card (component_mono (component_boundary_subset G F u) w))

theorem small_component {n : ℕ} (G : Graph n) (m : ℕ) (F : Finset (Edge n))
    (hF : ValidCut G m F) :
    ∃ u v, ¬Reach G F u v ∧ m≤(Component G F u).card ∧
      (Component G F u).card≤2^n/2 := by
  obtain ⟨u,v,hn⟩ := hF.2.1
  have hdis := components_disjoint hn
  have hc := child_size_le (Component G F u ∪ Component G F v)
  rw [Finset.card_union_of_disjoint hdis] at hc
  by_cases hu : (Component G F u).card≤2^n/2
  · exact ⟨u,v,hn,hF.2.2 u,hu⟩
  · exact ⟨v,u,fun h => hn (reach_symm h),hF.2.2 v,by omega⟩

theorem extremal_boundary_valid {n : ℕ} (G : Graph n) (m : ℕ) (X : Finset (Vertex n))
    (hm : 0<m) (hr : m≤X.card) (hs : X.card≤2^n/2) (hX : Extremal G X) :
    ValidCut G m (boundary G X) := by
  apply valid_boundary G m X hm hr
  · rw [outside_card]; omega
  · exact extremal_connected G X hX
  · exact complement_connected G X hX

/-- Exact characterization of minimum extra cuts, with actual edge deletion
and connected components (not a numerical surrogate). -/
theorem minimum_cut_iff {n : ℕ} (G : Graph n) (m : ℕ) (hm : 0<m) (F : Finset (Edge n)) :
    MinimumCut G m F ↔ ∃ X : Finset (Vertex n), F=boundary G X ∧
      Extremal G X ∧ OptimalOrder n m X.card := by
  constructor
  · rintro ⟨hF,hmin⟩
    obtain ⟨u,v,hv,hr,hs⟩ := small_component G m F hF
    let X := Component G F u
    have hsub : boundary G X⊆F := component_boundary_subset G F u
    have hvalid := valid_component_boundary G m F hF u v hv
    have hcard : F.card≤(boundary G X).card := hmin _ hvalid
    have hEq : F=boundary G X := (Finset.eq_of_subset_of_card_le hsub hcard).symm
    have hall : ∀ s, m≤s → s≤2^n/2 → F.card≤xi n s := by
      intro s hms hsN
      obtain ⟨Y,hY,heY⟩ := attain G s (by omega)
      have hYe := (extremal_iff _ _).mpr (by rwa [hY])
      have hvY := extremal_boundary_valid G m Y hm (by omega) (by omega) hYe
      have hminY := hmin _ hvY
      rw [boundary_extremal G Y hYe,hY] at hminY
      exact hminY
    have hbEq : (boundary G X).card=xi n X.card := by
      apply le_antisymm
      · rw [← hEq]
        exact hall _ hr hs
      · exact boundary_lower G X
    refine ⟨X,hEq,(boundary_eq_iff G X).mp hbEq,hr,hs,?_⟩
    intro s hms hsN
    rw [← hbEq,← hEq]
    exact hall s hms hsN
  · rintro ⟨X,rfl,hX,hr,hs,hopt⟩
    refine ⟨extremal_boundary_valid G m X hm hr hs hX,?_⟩
    intro D hD
    obtain ⟨u,v,hv,hmY,hsY⟩ := small_component G m D hD
    rw [boundary_extremal G X hX]
    calc
      xi n X.card ≤ xi n (Component G D u).card := hopt _ hmY hsY
      _ ≤ (boundary G (Component G D u)).card := boundary_lower _ _
      _ ≤ D.card := Finset.card_le_card (component_boundary_subset G D u)

/-- Every minimum cut leaves exactly the two nonempty components X and Xᶜ. -/
theorem minimum_cut_two_components {n : ℕ} (G : Graph n) (m : ℕ) (hm : 0<m)
    (F : Finset (Edge n)) (hF : MinimumCut G m F) :
    ∃ X : Finset (Vertex n), (X.Nonempty ∧ (outside X).Nonempty) ∧
      (∀ u, Component G F u=X ∨ Component G F u=outside X) ∧
      (∃ u, Component G F u=X) ∧ (∃ v, Component G F v=outside X) := by
  obtain ⟨X,rfl,hX,hr,hs,_⟩ := (minimum_cut_iff G m hm F).mp hF
  have hc := extremal_connected G X hX
  have hd := complement_connected G X hX
  obtain ⟨a,ha⟩ := Finset.card_pos.mp (by omega : 0<X.card)
  obtain ⟨b,hb⟩ := Finset.card_pos.mp (by rw [outside_card]; omega : 0<(outside X).card)
  refine ⟨X,⟨⟨a,ha⟩,⟨b,hb⟩⟩,?_,⟨a,component_boundary_left G X hc a ha⟩,
    ⟨b,component_boundary_right G X hd b ((outside_mem X b).mp hb)⟩⟩
  intro u
  by_cases hu : u∈X
  · exact Or.inl (component_boundary_left G X hc u hu)
  · exact Or.inr (component_boundary_right G X hd u hu)

end
#print axioms BC.component_mem
#print axioms BC.reach_refl
#print axioms BC.reach_symm
#print axioms BC.reach_trans
#print axioms BC.component_refl
#print axioms BC.components_disjoint
#print axioms BC.adj_mono
#print axioms BC.reach_mono
#print axioms BC.component_mono
#print axioms BC.component_boundary_subset
#print axioms BC.retained_boundary_stays
#print axioms BC.path_boundary_stays
#print axioms BC.induced_retained
#print axioms BC.induced_reach
#print axioms BC.boundary_complement
#print axioms BC.component_boundary_left
#print axioms BC.component_boundary_right
#print axioms BC.valid_boundary
#print axioms BC.valid_component_boundary
#print axioms BC.small_component
#print axioms BC.extremal_boundary_valid
#print axioms BC.minimum_cut_iff
#print axioms BC.minimum_cut_two_components

end BC
