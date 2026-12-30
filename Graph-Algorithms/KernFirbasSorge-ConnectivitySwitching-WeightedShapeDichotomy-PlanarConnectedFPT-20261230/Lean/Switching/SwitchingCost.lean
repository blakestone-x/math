import SwitchingPath
namespace Switching.Net
set_option maxHeartbeats 0
set_option maxRecDepth 10000
universe u
variable {V J : Type u} (D : Net V J) {F : Finset J}
variable [Fintype V] [Fintype J] [DecidableEq V] [DecidableEq J]
omit [Fintype V] [DecidableEq J] in
theorem localX_pathF (p : List V) (v : V) :
    GlobalMatching.localX (D:=D) (F:=D.pathF F p) v =
      if v∈p then GlobalMatching.localX (D:=D) (F:=F) v else ∅ := by
  classical
  ext i
  rw [GlobalMatching.mem_localX]
  by_cases h:v∈p
  · rw [if_pos h,GlobalMatching.mem_localX]
    simp [pathF,i.property,h]
  · rw [if_neg h]
    simp [pathF,i.property,h]
omit [Fintype V] in
theorem pathF_matching (a b : V) (hab : a≠b) (hn : ∀ v,D.n v=if v=a∨v=b then 1 else 2)
    (M : D.GlobalMatching F) (p : List V) (hp : p.Nodup) (hc : p.IsChain (D.chosenAdj F))
    (hhead : p.head?=some a) (hlast : p.getLast?=some b) :
    Nonempty (D.GlobalMatching (D.pathF F p)) := by
  classical
  have ha : a∈p := by
    cases p with
    | nil=>simp at hhead
    | cons v t=>
      have he : v=a := Option.some.inj hhead
      subst v
      exact List.mem_cons_self
  have hb : b∈p := by
    obtain ⟨L,h⟩ := List.getLast?_eq_some_iff.mp hlast
    rw [h]
    simp
  apply (global_pattern_iff a b hn).2
  refine ⟨D.pathF_symmetric a b hab hn M p hp hc hhead hlast,?_⟩
  have hpat := (global_pattern_iff a b hn).1 ⟨M⟩
  intro v
  rw [D.localX_pathF p v]
  by_cases hv:v∈p
  · rw [if_pos hv]
    exact hpat.2 v
  · rw [if_neg hv]
    have he : ¬(v=a∨v=b) := by
      rintro (rfl|rfl) <;> contradiction
    simp [he]
def mass (F : Finset J) (c : J→ℚ) (v : V) : ℚ := ∑ i∈F.filter (fun i=>D.loc i=v),c i
def weight (F : Finset J) (c : J→ℚ) : ℚ := ∑ i∈F,c i
def ChargeHyp (a b : V) (c : J→ℚ) : Prop :=
  (∀ i,D.loc i=a∨D.loc i=b→c i=0) ∧
  (∀ v (i j : D.Inc v), D.cls v i≠D.cls v j → 0≤c i.val+c j.val)
omit [Fintype V] in
theorem mass_nonneg_of_matching (a b : V) (hn : ∀ v,D.n v=if v=a∨v=b then 1 else 2)
    (M : D.GlobalMatching F) (c : J→ℚ) (hcost : D.ChargeHyp a b c) (v : V) :
    0≤D.mass F c v := by
  classical
  by_cases h:v=a∨v=b
  · unfold mass
    apply Finset.sum_nonneg
    intro i hi
    have hv := (Finset.mem_filter.mp hi).2
    rw [hcost.1 i (hv ▸ h)]
  · have hv := ((global_pattern_iff a b hn).1 ⟨M⟩).2 v
    rw [if_neg h,D.localX_card] at hv
    rcases hv with h0|⟨h2,hclass⟩
    · have he : F.filter (fun i=>D.loc i=v)=∅ := Finset.card_eq_zero.mp h0
      simp [mass,he]
    · obtain ⟨i,j,hij,he⟩ := Finset.card_eq_two.mp h2
      have hi : i∈F.filter (fun k=>D.loc k=v) := by rw [he]; simp
      have hj : j∈F.filter (fun k=>D.loc k=v) := by rw [he]; simp
      let ii : D.Inc v := ⟨i,(Finset.mem_filter.mp hi).2⟩
      let jj : D.Inc v := ⟨j,(Finset.mem_filter.mp hj).2⟩
      have hne : D.cls v ii≠D.cls v jj := by
        intro heq
        have hh := hclass ((GlobalMatching.mem_localX v ii).2 (Finset.mem_filter.mp hi).1)
          ((GlobalMatching.mem_localX v jj).2 (Finset.mem_filter.mp hj).1) heq
        exact hij (congrArg Subtype.val hh)
      unfold mass
      rw [he,Finset.sum_pair hij]
      exact hcost.2 v ii jj hne
omit [Fintype J] [DecidableEq J] in
theorem restrict_weight_le (c : J→ℚ) (hm : ∀ v,0≤D.mass F c v) (C : Finset V) :
    weight (F.filter (fun i=>D.loc i∈C)) c≤weight F c := by
  unfold weight
  rw [←Finset.sum_fiberwise_eq_sum_filter F C D.loc c,←Finset.sum_fiberwise F D.loc c]
  exact Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ _) (fun v _ _=>hm v)
theorem path_weight_le (a b : V) (hn : ∀ v,D.n v=if v=a∨v=b then 1 else 2)
    (M : D.GlobalMatching F) (c : J→ℚ) (hcost : D.ChargeHyp a b c) (p : List V) :
    weight (D.pathF F p) c≤weight F c := by
  classical
  have he : D.pathF F p=F.filter (fun i=>D.loc i∈p.toFinset) := by ext i; simp [pathF]
  rw [he]
  exact D.restrict_weight_le c (D.mass_nonneg_of_matching a b hn M c hcost) p.toFinset
theorem matching_extract_path_weight (a b : V) (hab : a≠b)
    (hn : ∀ v,D.n v=if v=a∨v=b then 1 else 2) (M : D.GlobalMatching F)
    (c : J→ℚ) (hcost : D.ChargeHyp a b c) :
    ∃ p : List V,p.Nodup ∧ p.head?=some a ∧ p.getLast?=some b ∧
      p.IsChain (D.chosenAdj (D.pathF F p)) ∧
      (∀ v w,D.chosenAdj (D.pathF F p) v w ↔ Consecutive p v w) ∧
      Nonempty (D.GlobalMatching (D.pathF F p)) ∧ weight (D.pathF F p) c≤weight F c := by
  obtain ⟨t,hnd,hch,hlast,hcompat⟩ := D.matching_simple_compatible_path a b hn M
  let p := a::t
  have hhead : p.head?=some a := rfl
  have hadj := D.pathF_adj_iff a b hab hn M p hnd hch hhead hlast
  have hchain : p.IsChain (D.chosenAdj (D.pathF F p)) := by
    -- Every source chain edge has both vertices in the path.
    have hh : ∀ L R v w,p=L++v::w::R→D.chosenAdj (D.pathF F p) v w := fun L R v w he=>(hadj v w).2 ⟨L,R,Or.inl he⟩
    apply List.isChain_iff_forall_rel_of_append_cons_cons.mpr
    intro v w L R he
    exact hh L R v w he
  exact ⟨p,hnd,hhead,hlast,hchain,hadj,D.pathF_matching a b hab hn M p hnd hch hhead hlast,
    D.path_weight_le a b hn M c hcost p⟩
end Switching.Net
#print axioms Switching.Net.localX_pathF
#print axioms Switching.Net.pathF_matching
#print axioms Switching.Net.mass_nonneg_of_matching
#print axioms Switching.Net.restrict_weight_le
#print axioms Switching.Net.path_weight_le
#print axioms Switching.Net.matching_extract_path_weight
