import SwitchingCost
namespace Switching
set_option maxHeartbeats 0
set_option maxRecDepth 10000
theorem map_nodup_inj {A B : Type*} (f : A→B) (l : List A) (hn : (l.map f).Nodup) :
    ∀ x∈l,∀ y∈l,f x=f y→x=y := by
  induction l with
  | nil => simp
  | cons a l ih =>
    simp only [List.map_cons,List.nodup_cons] at hn
    intro x hx y hy he
    rcases List.mem_cons.mp hx with hxa|hxt
    · subst x
      rcases List.mem_cons.mp hy with hya|hyt
      · exact hya.symm
      · exfalso
        apply hn.1
        rw [he]
        exact List.mem_map.mpr ⟨y,hyt,rfl⟩
    · rcases List.mem_cons.mp hy with hya|hyt
      · subst y
        exfalso
        apply hn.1
        rw [←he]
        exact List.mem_map.mpr ⟨x,hxt,rfl⟩
      · exact ih hn.2 x hxt y hyt he
namespace Net
universe u
variable {V J : Type u} (D : Net V J)
structure IncPath (a b : V) where
  inner : List V
  edges : List J
  depart : edges.map D.loc = a::inner
  arrive : edges.map (fun i=>D.loc (D.rev i)) = inner++[b]
  simple : (a::inner++[b]).Nodup
  compatible : ∀ i∈edges,∀ j∈edges,∀ h : D.loc (D.rev i)=D.loc j,
    D.cls (D.loc j) ⟨D.rev i,h⟩ ≠ D.cls (D.loc j) ⟨j,rfl⟩
namespace IncPath
variable {D} {a b : V} (P : D.IncPath a b)
theorem dep_nodup : (P.edges.map D.loc).Nodup := by
  rw [P.depart]
  exact (List.nodup_append.mp P.simple).1
theorem arr_nodup : (P.edges.map (fun i=>D.loc (D.rev i))).Nodup := by
  rw [P.arrive]
  exact (List.nodup_cons.mp P.simple).2
theorem a_not_inner : a∉P.inner := by
  intro h
  exact (List.nodup_cons.mp P.simple).1 (List.mem_append_left _ h)
theorem b_not_inner : b∉P.inner := by
  intro h
  exact (List.nodup_append.mp (List.nodup_cons.mp P.simple).2).2.2 b h b (by simp) rfl
include P in
theorem ab_ne : a≠b := by
  intro h
  apply (List.nodup_cons.mp P.simple).1
  exact List.mem_append.mpr (Or.inr (List.mem_singleton.mpr h))
theorem dep_unique {i j : J} (hi : i∈P.edges) (hj : j∈P.edges) (h : D.loc i=D.loc j) : i=j :=
  map_nodup_inj D.loc P.edges P.dep_nodup i hi j hj h
theorem arr_unique {i j : J} (hi : i∈P.edges) (hj : j∈P.edges) (h : D.loc (D.rev i)=D.loc (D.rev j)) : i=j :=
  map_nodup_inj (fun i=>D.loc (D.rev i)) P.edges P.arr_nodup i hi j hj h
theorem dep_exists (v : V) : (∃ i∈P.edges,D.loc i=v) ↔ v∈a::P.inner := by
  rw [←P.depart]
  exact List.mem_map.symm
theorem arr_exists (v : V) : (∃ i∈P.edges,D.loc (D.rev i)=v) ↔ v∈P.inner++[b] := by
  rw [←P.arrive]
  exact List.mem_map.symm
variable [DecidableEq J] [DecidableEq V] [Fintype J]
def selected : Finset J := P.edges.toFinset ∪ (P.edges.map D.rev).toFinset
omit [DecidableEq V] [Fintype J] in
theorem selected_mem (i : J) : i∈P.selected ↔ i∈P.edges ∨ ∃ j∈P.edges,D.rev j=i := by
  simp [selected,List.mem_map]
omit [DecidableEq V] [Fintype J] in
theorem selected_symmetric : D.Symmetric P.selected := by
  intro i hi
  apply (P.selected_mem _).2
  rcases (P.selected_mem i).1 hi with hi|⟨j,hj,he⟩
  · exact Or.inr ⟨i,hi,rfl⟩
  · left
    rw [←he,D.rev_inv]
    exact hj
omit [Fintype J] in
theorem fiber_a : ∃ i, P.selected.filter (fun j=>D.loc j=a)={i} := by
  obtain ⟨i,hi,hiv⟩ := (P.dep_exists a).2 (by simp)
  refine ⟨i,?_⟩
  ext j
  rw [Finset.mem_filter,Finset.mem_singleton,P.selected_mem]
  constructor
  · rintro ⟨(hj|⟨k,hk,hkj⟩),hjv⟩
    · exact P.dep_unique hj hi (hjv.trans hiv.symm)
    · have ha := (P.arr_exists a).1 ⟨k,hk,hkj ▸ hjv⟩
      simp only [List.mem_append,List.mem_singleton] at ha
      exact False.elim (ha.elim P.a_not_inner P.ab_ne)
  · rintro rfl
    exact ⟨Or.inl hi,hiv⟩
omit [Fintype J] in
theorem fiber_b : ∃ i, P.selected.filter (fun j=>D.loc j=b)={i} := by
  obtain ⟨i,hi,hiv⟩ := (P.arr_exists b).2 (by simp)
  refine ⟨D.rev i,?_⟩
  ext j
  rw [Finset.mem_filter,Finset.mem_singleton,P.selected_mem]
  constructor
  · rintro ⟨(hj|⟨k,hk,hkj⟩),hjv⟩
    · have hb := (P.dep_exists b).1 ⟨j,hj,hjv⟩
      exact False.elim ((List.mem_cons.mp hb).elim (fun h=>P.ab_ne h.symm) P.b_not_inner)
    · have h := P.arr_unique hk hi ((hkj ▸ hjv).trans hiv.symm)
      rw [←hkj,h]
  · rintro rfl
    exact ⟨Or.inr ⟨i,hi,rfl⟩,hiv⟩
omit [Fintype J] in
theorem fiber_inside (v : V) (hv : v∈P.inner) :
    ∃ i j : D.Inc v,i.val∈P.edges ∧ (∃ q∈P.edges,j.val=D.rev q) ∧
      D.cls v i≠D.cls v j ∧
      P.selected.filter (fun k=>D.loc k=v)={i.val,j.val} := by
  obtain ⟨i,hi,hiv⟩ := (P.dep_exists v).2 (by simp [hv])
  obtain ⟨j,hj,hjv⟩ := (P.arr_exists v).2 (by simp [hv])
  let ii : D.Inc v := ⟨i,hiv⟩
  let jj : D.Inc v := ⟨D.rev j,hjv⟩
  have hne : D.cls v ii≠D.cls v jj := by
    dsimp [ii,jj]
    subst v
    exact (P.compatible j hj i hi hjv).symm
  refine ⟨ii,jj,hi,⟨j,hj,rfl⟩,hne,?_⟩
  ext k
  rw [Finset.mem_filter,P.selected_mem]
  change ((k∈P.edges ∨ ∃ j∈P.edges,D.rev j=k) ∧ D.loc k=v) ↔ k∈({i,D.rev j}:Finset J)
  constructor
  · rintro ⟨(hk|⟨q,hq,hqk⟩),hkv⟩
    · have he := P.dep_unique hk hi (hkv.trans hiv.symm)
      simp [he]
    · have he := P.arr_unique hq hj ((hqk ▸ hkv).trans hjv.symm)
      rw [←hqk,he]
      simp
  · intro hk
    rcases Finset.mem_insert.mp hk with rfl|hk
    · exact ⟨Or.inl hi,hiv⟩
    · have he := Finset.mem_singleton.mp hk
      subst k
      exact ⟨Or.inr ⟨j,hj,rfl⟩,hjv⟩
omit [Fintype J] in
theorem fiber_outside (v : V) (hva : v≠a) (hvb : v≠b) (hv : v∉P.inner) :
    P.selected.filter (fun k=>D.loc k=v)=∅ := by
  apply Finset.eq_empty_iff_forall_notMem.mpr
  intro k hk
  obtain ⟨hk,hkv⟩ := Finset.mem_filter.mp hk
  rcases (P.selected_mem _).1 hk with hk|⟨j,hj,hjk⟩
  · exact (List.mem_cons.mp ((P.dep_exists v).1 ⟨k,hk,hkv⟩)).elim hva hv
  · have h := (P.arr_exists v).1 ⟨j,hj,hjk ▸ hkv⟩
    exact (List.mem_append.mp h).elim hv (fun h=>hvb (List.mem_singleton.mp h))
theorem local_terminal_a : (GlobalMatching.localX (D:=D) (F:=P.selected) a).card=1 := by
  obtain ⟨i,he⟩ := P.fiber_a
  rw [D.localX_card,degree,he,Finset.card_singleton]
theorem local_terminal_b : (GlobalMatching.localX (D:=D) (F:=P.selected) b).card=1 := by
  obtain ⟨i,he⟩ := P.fiber_b
  rw [D.localX_card,degree,he,Finset.card_singleton]
theorem local_inside (v : V) (hv : v∈P.inner) :
    (GlobalMatching.localX (D:=D) (F:=P.selected) v).card=2 ∧
      Set.InjOn (D.cls v) (↑(GlobalMatching.localX (D:=D) (F:=P.selected) v) : Set (D.Inc v)) := by
  obtain ⟨i,j,hi,hj,hne,he⟩ := P.fiber_inside v hv
  have hne' : i.val≠j.val := fun h=>hne (congrArg (D.cls v) (Subtype.ext h))
  constructor
  · rw [D.localX_card,degree,he,Finset.card_pair hne']
  · intro x hx y hy h
    have hx' : x.val∈P.selected.filter (fun k=>D.loc k=v) :=
      Finset.mem_filter.mpr ⟨(GlobalMatching.mem_localX v x).1 hx,x.property⟩
    have hy' : y.val∈P.selected.filter (fun k=>D.loc k=v) :=
      Finset.mem_filter.mpr ⟨(GlobalMatching.mem_localX v y).1 hy,y.property⟩
    rw [he] at hx' hy'
    simp only [Finset.mem_insert,Finset.mem_singleton] at hx' hy'
    have hx'' : x=i∨x=j := hx'.imp Subtype.ext Subtype.ext
    have hy'' : y=i∨y=j := hy'.imp Subtype.ext Subtype.ext
    rcases hx'' with rfl|rfl <;> rcases hy'' with rfl|rfl
    · rfl
    · exact False.elim (hne h)
    · exact False.elim (hne h.symm)
    · rfl
theorem local_outside (v : V) (hva : v≠a) (hvb : v≠b) (hv : v∉P.inner) :
    (GlobalMatching.localX (D:=D) (F:=P.selected) v).card=0 := by
  rw [D.localX_card,degree,P.fiber_outside v hva hvb hv]
  rfl
theorem path_to_matching (hn : ∀ v,D.n v=if v=a∨v=b then 1 else 2) :
    Nonempty (D.GlobalMatching P.selected) := by
  apply (global_pattern_iff a b hn).2
  refine ⟨P.selected_symmetric,?_⟩
  intro v
  by_cases h:v=a∨v=b
  · rw [if_pos h]
    rcases h with rfl|rfl
    · exact P.local_terminal_a
    · exact P.local_terminal_b
  · rw [if_neg h]
    by_cases hv:v∈P.inner
    · exact Or.inr (P.local_inside v hv)
    · exact Or.inl (P.local_outside v (fun h'=>h (Or.inl h')) (fun h'=>h (Or.inr h')) hv)
end IncPath
end Net
end Switching
#print axioms Switching.map_nodup_inj
#print axioms Switching.Net.IncPath.dep_nodup
#print axioms Switching.Net.IncPath.arr_nodup
#print axioms Switching.Net.IncPath.a_not_inner
#print axioms Switching.Net.IncPath.b_not_inner
#print axioms Switching.Net.IncPath.ab_ne
#print axioms Switching.Net.IncPath.dep_unique
#print axioms Switching.Net.IncPath.arr_unique
#print axioms Switching.Net.IncPath.dep_exists
#print axioms Switching.Net.IncPath.arr_exists
#print axioms Switching.Net.IncPath.selected_mem
#print axioms Switching.Net.IncPath.selected_symmetric
#print axioms Switching.Net.IncPath.fiber_a
#print axioms Switching.Net.IncPath.fiber_b
#print axioms Switching.Net.IncPath.fiber_inside
#print axioms Switching.Net.IncPath.fiber_outside
#print axioms Switching.Net.IncPath.local_terminal_a
#print axioms Switching.Net.IncPath.local_terminal_b
#print axioms Switching.Net.IncPath.local_inside
#print axioms Switching.Net.IncPath.local_outside
#print axioms Switching.Net.IncPath.path_to_matching
