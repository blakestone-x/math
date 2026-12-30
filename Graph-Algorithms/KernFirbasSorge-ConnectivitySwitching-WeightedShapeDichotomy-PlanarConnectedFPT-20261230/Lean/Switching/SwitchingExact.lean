import SwitchingConverse
namespace Switching.Net
set_option maxHeartbeats 0
set_option maxRecDepth 10000
universe u
variable {V J : Type u} (D : Net V J) {F : Finset J}
theorem choose_incidence_list (p : List V) (h : p.IsChain (D.chosenAdj F)) :
    ∃ es : List J, es.map D.loc=p.dropLast ∧ es.map (fun i=>D.loc (D.rev i))=p.tail ∧
      ∀ i∈es,i∈F ∧ ∃ L R : List V,p=L++D.loc i::D.loc (D.rev i)::R := by
  induction p with
  | nil => exact ⟨[],by simp⟩
  | cons u t ih =>
    cases t with
    | nil => exact ⟨[],by simp⟩
    | cons v t =>
      obtain ⟨i,hi,hu,hv⟩ := (List.isChain_cons_cons.mp h).1
      obtain ⟨es,hd,ha,he⟩ := ih h.tail
      refine ⟨i::es,?_,?_,?_⟩
      · rw [List.map_cons,hu,hd,List.dropLast_cons_cons]
      · rw [List.map_cons,hv,ha]
        rfl
      · intro j hj
        rcases List.mem_cons.mp hj with rfl|hj
        · exact ⟨hi,[],t,by simp [hu,hv]⟩
        · obtain ⟨hjF,L,R,hjEq⟩ := he j hj
          exact ⟨hjF,u::L,R,by rw [List.cons_append,←hjEq]⟩
section Index
variable [DecidableEq V]
theorem adjacent_indices (p : List V) (hn : p.Nodup) (L R : List V) (v w : V)
    (he : p=L++v::w::R) : p.idxOf w=p.idxOf v+1 := by
  rw [he] at hn ⊢
  have hh := (List.nodup_append.mp hn).2.2
  have hvL : v∉L := fun h=>hh v h v (by simp) rfl
  have hwL : w∉L := fun h=>hh w h w (by simp) rfl
  have hvw : v≠w := by
    intro h
    exact (List.nodup_cons.mp (List.nodup_append.mp hn).2.1).1 (by simp [h])
  rw [List.idxOf_append_of_notMem hwL,List.idxOf_append_of_notMem hvL,List.idxOf_cons_self,List.idxOf_cons]
  have hb : (v==w)=false := Bool.eq_false_of_not_eq_true (fun h=>hvw (eq_of_beq h))
  rw [hb,List.idxOf_cons_self]
  rfl
theorem no_reversed_pair (p : List V) (hn : p.Nodup) (L R L' R' : List V) (v w : V)
    (he : p=L++v::w::R) (hf : p=L'++w::v::R') : False := by
  have h1 := adjacent_indices p hn L R v w he
  have h2 := adjacent_indices p hn L' R' w v hf
  omega
end Index
variable [Fintype V] [Fintype J] [DecidableEq V] [DecidableEq J]
theorem matching_to_incPath (a b : V) (hab : a≠b)
    (hn : ∀ v,D.n v=if v=a∨v=b then 1 else 2) (M : D.GlobalMatching F) :
    ∃ P : D.IncPath a b,P.selected⊆F := by
  obtain ⟨t,hnd,hch,hlast,hcomp⟩ := D.matching_simple_compatible_path a b hn M
  have ht : t≠[] := by
    intro he
    rw [he] at hlast
    exact hab (Option.some.inj hlast)
  have hlast' : t.getLast?=some b := by
    cases t with
    | nil => contradiction
    | cons v l => exact hlast
  obtain ⟨inner,htEq⟩ := List.getLast?_eq_some_iff.mp hlast'
  rw [htEq] at hnd hch
  let p := a::inner++[b]
  obtain ⟨es,hdep,harr,hmem⟩ := D.choose_incidence_list p hch
  have hd : es.map D.loc=a::inner := by
    change es.map D.loc=(a::inner++[b]).dropLast at hdep
    have hh : ∀ l : List V,(l++[b]).dropLast=l := by
      intro l
      induction l with
      | nil=>rfl
      | cons v l ih=>
        cases l with
        | nil=>rfl
        | cons w t=>
          change v :: (w :: t ++ [b]).dropLast = v :: w :: t
          rw [ih]
    simpa only [←List.cons_append,hh] using hdep
  have ha : es.map (fun i=>D.loc (D.rev i))=inner++[b] := harr
  have hcompat : ∀ i∈es,∀ j∈es,∀ h : D.loc (D.rev i)=D.loc j,
      D.cls (D.loc j) ⟨D.rev i,h⟩ ≠ D.cls (D.loc j) ⟨j,rfl⟩ := by
    intro i hi j hj h he
    have hiF := (hmem i hi).1
    have hjF := (hmem j hj).1
    let ii : D.Inc (D.loc j) := ⟨D.rev i,h⟩
    let jj : D.Inc (D.loc j) := ⟨j,rfl⟩
    have hinc := (M.localMatching (D.loc j)).class_inj
      ((GlobalMatching.mem_localX _ ii).2 (M.selected_symmetric _ hiF))
      ((GlobalMatching.mem_localX _ jj).2 hjF) he
    have hr : D.rev i=j := congrArg Subtype.val hinc
    obtain ⟨L,R,hiEq⟩ := (hmem i hi).2
    obtain ⟨L',R',hjEq⟩ := (hmem j hj).2
    rw [←hr,D.rev_inv] at hjEq
    exact no_reversed_pair p hnd L R L' R' (D.loc i) (D.loc (D.rev i)) hiEq hjEq
  let P : D.IncPath a b := ⟨inner,es,hd,ha,hnd,hcompat⟩
  refine ⟨P,?_⟩
  intro i hi
  rcases (P.selected_mem i).1 hi with hi|⟨j,hj,hji⟩
  · exact (hmem i hi).1
  · exact hji ▸ M.selected_symmetric j (hmem j hj).1
theorem match_subset_weight (a b : V) (hn : ∀ v,D.n v=if v=a∨v=b then 1 else 2)
    (M : D.GlobalMatching F) (F' : Finset J) (M' : D.GlobalMatching F') (hle : F'⊆F)
    (c : J→ℚ) (hcost : D.ChargeHyp a b c) : weight F' c≤weight F c := by
  classical
  have hparent := (global_pattern_iff a b hn).1 ⟨M⟩
  have hchild := (global_pattern_iff a b hn).1 ⟨M'⟩
  have hmass (v : V) : D.mass F' c v≤D.mass F c v := by
    have hfiber : F'.filter (fun i=>D.loc i=v) ⊆ F.filter (fun i=>D.loc i=v) := by
      intro i hi
      obtain ⟨hi',hv⟩ := Finset.mem_filter.mp hi
      exact Finset.mem_filter.mpr ⟨hle hi',hv⟩
    by_cases hv:v=a∨v=b
    · have he := hparent.2 v
      rw [if_pos hv,D.localX_card] at he
      have he' := hchild.2 v
      rw [if_pos hv,D.localX_card] at he'
      have hEq := Finset.eq_of_subset_of_card_le hfiber (show D.degree F v≤D.degree F' v by omega)
      exact le_of_eq (by unfold mass; rw [hEq])
    · have he := hparent.2 v
      rw [if_neg hv,D.localX_card] at he
      have he' := hchild.2 v
      rw [if_neg hv,D.localX_card] at he'
      rcases he' with h0|⟨h2,_⟩
      · have hEq : F'.filter (fun i=>D.loc i=v)=∅ := Finset.card_eq_zero.mp h0
        have he0 : D.mass F' c v=0 := by simp [mass,hEq]
        rw [he0]
        exact D.mass_nonneg_of_matching a b hn M c hcost v
      · have hle' : D.degree F v≤D.degree F' v := by rcases he with he|⟨he,_⟩ <;> omega
        have hEq := Finset.eq_of_subset_of_card_le hfiber hle'
        exact le_of_eq (by unfold mass; rw [hEq])
  unfold weight
  rw [←Finset.sum_fiberwise F' D.loc c,←Finset.sum_fiberwise F D.loc c]
  exact Finset.sum_le_sum (fun v _=>hmass v)
theorem weighted_matching_path_iff (a b : V) (hab : a≠b)
    (hn : ∀ v,D.n v=if v=a∨v=b then 1 else 2) (c : J→ℚ) (hcost : D.ChargeHyp a b c)
    (budget : ℚ) :
    (∃ F : Finset J,Nonempty (D.GlobalMatching F) ∧ weight F c≤budget) ↔
    (∃ P : D.IncPath a b,weight P.selected c≤budget) := by
  constructor
  · rintro ⟨F,⟨M⟩,h⟩
    obtain ⟨P,hsub⟩ := D.matching_to_incPath a b hab hn M
    obtain ⟨M'⟩ := P.path_to_matching hn
    exact ⟨P,(D.match_subset_weight a b hn M P.selected M' hsub c hcost).trans h⟩
  · rintro ⟨P,h⟩
    exact ⟨P.selected,P.path_to_matching hn,h⟩
end Switching.Net
#print axioms Switching.Net.choose_incidence_list
#print axioms Switching.Net.adjacent_indices
#print axioms Switching.Net.no_reversed_pair
#print axioms Switching.Net.matching_to_incPath
#print axioms Switching.Net.match_subset_weight
#print axioms Switching.Net.weighted_matching_path_iff
