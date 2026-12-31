import SMI.Actions
namespace SMI
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false
variable {V : Type*} [Fintype V] {L : ℕ}

def M (V : Type*) [Fintype V] {L : ℕ} (i : Fin L) := 2*Fintype.card V*(i.val+1)
abbrev Marker (V : Type*) [Fintype V] (L : ℕ) := Σ i : Fin L, Fin (M V i)

def augment (G : Graph V) (c : V→Fin L) : Graph (V⊕Marker V L) where
  Adj u v := match u,v with
    | .inl u,.inl v => G.Adj u v
    | .inl u,.inr m => c u=m.1
    | .inr m,.inl u => c u=m.1
    | .inr m,.inr n => m.1=n.1 ∧ m≠n
  symm u v := by
    cases u <;> cases v
    · exact G.symm _ _
    · exact id
    · exact id
    · exact fun h=>⟨h.1.symm,h.2.symm⟩
  loopless u := by cases u with
    | inl u => exact G.loopless u
    | inr m => exact fun h=>h.2 rfl

noncomputable def neighbors {U : Type*} [Fintype U] (G : Graph U) (v : U) : Finset U := by
  classical exact Finset.univ.filter (G.Adj v)
noncomputable def degree {U : Type*} [Fintype U] (G : Graph U) (v : U) : ℕ := (neighbors G v).card
noncomputable def classSet (c : V→Fin L) (i : Fin L) : Finset V := by
  classical exact Finset.univ.filter (fun v=>c v=i)

@[simp] theorem mem_neighbors {U : Type*} [Fintype U] (G : Graph U) (u v : U) :
    v∈neighbors G u ↔ G.Adj u v := by classical simp [neighbors]
@[simp] theorem mem_classSet (c : V→Fin L) (i : Fin L) (v : V) :
    v∈classSet c i ↔ c v=i := by classical simp [classSet]

theorem degree_auto {U : Type*} [Fintype U] {G : Graph U} {f : U→U}
    (hf : Automorphism G f) (v : U) : degree G (f v)=degree G v := by
  classical
  have he : neighbors G (f v)=(neighbors G v).image f := by
    ext x
    obtain ⟨y,rfl⟩ := hf.1.2 x
    simp only [mem_neighbors,Finset.mem_image,hf.2]
    constructor
    · intro h; exact ⟨y,h,rfl⟩
    · rintro ⟨z,hz,he⟩; exact hf.1.1 he ▸ hz
  unfold degree
  rw [he,Finset.card_image_of_injective _ hf.1.1]

def markerIn (i : Fin L) (j : Fin (M V i)) : V⊕Marker V L := .inr ⟨i,j⟩
theorem markerIn_inj (i : Fin L) : Function.Injective (markerIn (V:=V) i) := by
  intro j k he
  have hh := Sum.inr.inj he
  exact eq_of_heq (Sigma.mk.inj hh).2

theorem image_disjoint [DecidableEq (V⊕Marker V L)] (S : Finset V) (i : Fin L) (T : Finset (Fin (M V i))) :
    Disjoint (S.image (Sum.inl : V→V⊕Marker V L)) (T.image (markerIn i)) := by
  classical
  rw [Finset.disjoint_left]
  intro x hx hy
  obtain ⟨v,hv,rfl⟩ := Finset.mem_image.mp hx
  obtain ⟨j,hj,he⟩ := Finset.mem_image.mp hy
  exact Sum.inr_ne_inl he

theorem degree_original (G : Graph V) (c : V→Fin L) (v : V) :
    degree (augment G c) (.inl v)=degree G v+M V (c v) := by
  classical
  let i := c v
  have he : neighbors (augment G c) (.inl v) =
      (neighbors G v).image Sum.inl ∪ (Finset.univ : Finset (Fin (M V i))).image (markerIn i) := by
    ext u
    cases u with
    | inl u => simp [augment,markerIn]
    | inr m =>
      obtain ⟨j,k⟩ := m
      constructor
      · intro hx
        have he : i=j := (mem_neighbors _ _ _).mp hx
        subst j
        exact Finset.mem_union_right _ (Finset.mem_image.mpr ⟨k,Finset.mem_univ _,rfl⟩)
      · intro hx
        rcases Finset.mem_union.mp hx with hx|hx
        · obtain ⟨u,hu,hh⟩ := Finset.mem_image.mp hx
          exact False.elim (Sum.inl_ne_inr hh)
        · obtain ⟨a,ha,hh⟩ := Finset.mem_image.mp hx
          exact (mem_neighbors _ _ _).mpr (congrArg Sigma.fst (Sum.inr.inj hh))
  unfold degree
  rw [he,Finset.card_union_of_disjoint (image_disjoint _ _ _),
    Finset.card_image_of_injective _ Sum.inl_injective,Finset.card_image_of_injective _ (markerIn_inj i),
    Finset.card_univ,Fintype.card_fin]

theorem degree_marker (G : Graph V) (c : V→Fin L) (i : Fin L) (j : Fin (M V i)) :
    degree (augment G c) (.inr ⟨i,j⟩)=((classSet c i).card)+(M V i-1) := by
  classical
  have he : neighbors (augment G c) (.inr ⟨i,j⟩) =
      (classSet c i).image Sum.inl ∪ ((Finset.univ.erase j).image (markerIn i)) := by
    ext u
    cases u with
    | inl u => simp [augment,markerIn]
    | inr m =>
      obtain ⟨k,l⟩ := m
      constructor
      · intro hx
        have hh := (mem_neighbors _ _ _).mp hx
        change i=k ∧ (Sigma.mk i j : Marker V L)≠(Sigma.mk k l : Marker V L) at hh
        obtain ⟨rfl,h⟩ := hh
        refine Finset.mem_union_right _ (Finset.mem_image.mpr ⟨l,Finset.mem_erase.mpr ⟨?_,Finset.mem_univ _⟩,rfl⟩)
        exact fun e=>h (by rw [e])
      · intro hx
        rcases Finset.mem_union.mp hx with hx|hx
        · obtain ⟨u,hu,hh⟩ := Finset.mem_image.mp hx
          exact False.elim (Sum.inl_ne_inr hh)
        · obtain ⟨a,ha,he⟩ := Finset.mem_image.mp hx
          have hh := Sum.inr.inj he
          rw [←hh]
          apply (mem_neighbors _ _ _).mpr
          exact ⟨rfl,fun e=>(Finset.mem_erase.mp ha).1 (eq_of_heq (Sigma.mk.inj e).2).symm⟩
  unfold degree
  rw [he,Finset.card_union_of_disjoint (image_disjoint _ _ _),
    Finset.card_image_of_injective _ Sum.inl_injective,Finset.card_image_of_injective _ (markerIn_inj i),
    Finset.card_erase_of_mem (Finset.mem_univ _),Finset.card_univ,Fintype.card_fin]

theorem degree_upper (G : Graph V) (v : V) : degree G v≤Fintype.card V-1 := by
  classical
  have hs : neighbors G v⊆Finset.univ.erase v := by
    intro u hu
    simp only [mem_neighbors] at hu
    exact Finset.mem_erase.mpr ⟨fun he=>G.loopless v (he ▸ hu),Finset.mem_univ _⟩
  have h := Finset.card_le_card hs
  rwa [Finset.card_erase_of_mem (Finset.mem_univ _),Finset.card_univ] at h

def CliqueClasses (G : Graph V) (c : V→Fin L) :=
  ∀ u v,c u=c v → u≠v → G.Adj u v
def ExternalNeighbor (G : Graph V) (c : V→Fin L) :=
  ∀ u,∃ v,c u≠c v ∧ G.Adj u v

theorem degree_lower (G : Graph V) (c : V→Fin L) (hc : CliqueClasses G c)
    (he : ExternalNeighbor G c) (v : V) : (classSet c (c v)).card≤degree G v := by
  classical
  obtain ⟨w,hw,ha⟩ := he v
  have hv : v∈classSet c (c v) := by simp
  have hw' : w∉classSet c (c v) := by simpa using hw.symm
  have hsub : insert w ((classSet c (c v)).erase v)⊆neighbors G v := by
    intro u hu
    rcases Finset.mem_insert.mp hu with rfl|hu
    · exact mem_neighbors _ _ _ |>.mpr ha
    · obtain ⟨hne,hmem⟩ := Finset.mem_erase.mp hu
      exact (mem_neighbors _ _ _).mpr (hc _ _ ((mem_classSet _ _ _).mp hmem).symm hne.symm)
  have hcard := Finset.card_le_card hsub
  rw [Finset.card_insert_of_notMem (fun h=>hw' (Finset.mem_of_mem_erase h)),Finset.card_erase_of_mem hv] at hcard
  exact le_trans (by omega) hcard


#print axioms SMI.mem_neighbors
#print axioms SMI.mem_classSet
#print axioms SMI.degree_auto
#print axioms SMI.markerIn_inj
#print axioms SMI.image_disjoint
#print axioms SMI.degree_original
#print axioms SMI.degree_marker
#print axioms SMI.degree_upper
#print axioms SMI.degree_lower

end SMI
