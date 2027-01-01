import CliquePartition

namespace BergeWing
def centralCount (c : Finset V) : Nat := (c.filter (fun x => x.val < 5)).card
theorem central_tri_count : ∀ i : Fin 7, 2 ≤ centralCount (triSet i) := by decide
theorem clique_charge (c : Finset V) (hc : IsClique c) :
    2*c.card ≤ 2*min 2 c.card + centralCount c := by
  have h3 := three_color_clique_bound c c (Finset.Subset.refl _) hc
  by_cases h2 : c.card ≤ 2
  · omega
  · have he : c.card = 3 := by omega
    obtain ⟨a,b,d,hab,had,hbd,rfl⟩ := Finset.card_eq_three.mp he
    have ht : triangle a b d := ⟨hc a (by simp) b (by simp) hab,
      hc b (by simp) d (by simp) hbd,hc d (by simp) a (by simp) had.symm⟩
    obtain ⟨i,hi⟩ := (triangle_list a b d).mp ht
    have hh := central_tri_count i
    rw [← hi] at hh
    omega
theorem centralCount_union (c s : Finset V) (h : Disjoint c s) :
    centralCount (c ∪ s) = centralCount c + centralCount s := by
  unfold centralCount
  rw [Finset.filter_union,Finset.card_union_of_disjoint]
  exact Finset.disjoint_of_subset_left (Finset.filter_subset _ _) (Finset.disjoint_of_subset_right (Finset.filter_subset _ _) h)
theorem partition_charge {l : List (Finset V)} {s : Finset V} (h : CliqueDecomp l s) :
    2*s.card ≤ 2*cost l + centralCount s := by
  induction h with
  | empty => decide
  | @cons c l s hc hd hr ih =>
    have h1 := clique_charge c hc
    rw [Finset.card_union_of_disjoint hd,centralCount_union c s hd]
    simp only [cost,List.map_cons,List.sum_cons]
    change 2*(c.card+s.card) ≤ 2*(min 2 c.card + cost l) + (centralCount c + centralCount s)
    omega
theorem alpha_full_upper (u : Finset V) (h : triFree u) : u.card ≤ 7 := by
  by_contra hh
  let d := Finset.univ \ u
  have hd : d.card ≤ 2 := by
    dsimp [d]
    rw [Finset.card_sdiff]
    simp
    omega
  have hpair : ∃ a b : V, d ⊆ {a,b} := by
    by_cases h1 : d.card ≤ 1
    · obtain ⟨a,ha⟩ := Finset.card_le_one_iff_subset_singleton.mp h1
      refine ⟨a,a,?_⟩
      intro x hx
      exact Finset.mem_insert.mpr (Or.inr (ha hx))
    · obtain ⟨a,b,_,he⟩ := Finset.card_eq_two.mp (by omega : d.card = 2)
      exact ⟨a,b,he.le⟩
  obtain ⟨a,b,hab⟩ := hpair
  have check : ∀ a b : V, ∃ i : Fin 7, i.val < 5 ∧ Disjoint ({a,b} : Finset V) (triSet i) := by decide
  obtain ⟨i,_,hi⟩ := check a b
  have hi' : triSet i ⊆ u := by
    intro x hx
    by_contra hx'
    have hxd : x ∈ d := by simp [d,hx']
    exact Finset.disjoint_left.mp hi (hab hxd) hx
  obtain ⟨x,y,z,hxy,hxz,hyz,he⟩ := Finset.card_eq_three.mp (tri_card i)
  have ht : triangle x y z := (triangle_list x y z).mpr ⟨i,he.symm⟩
  exact h x (hi' (by rw [he]; simp)) y (hi' (by rw [he]; simp)) z (hi' (by rw [he]; simp)) ht
theorem full_alpha : IsGreatest (bipartiteCards Finset.univ) 7 := by
  constructor
  · let u : Finset V := {1,3,5,6,7,8,9}
    have htf : triFree u := by unfold triFree; decide
    exact ⟨u,Finset.subset_univ _,two_color_triangle_free u htf,by decide⟩
  · rintro k ⟨u,_,⟨c,hc⟩,rfl⟩
    exact alpha_full_upper u (triangle_free_of_proper u c hc)
theorem full_theta : IsLeast (cliqueCosts Finset.univ) 8 := by
  constructor
  · let p : Finset (Fin 7) := {0,2}
    have hp : pairDisj p := by decide
    obtain ⟨l,hl,hc⟩ := packing_partition p Finset.univ hp (fun _ _ => Finset.subset_univ _)
    exact ⟨l,hl,by simpa [p] using hc⟩
  · rintro k ⟨l,hl,rfl⟩
    have h := partition_charge hl
    have hcentral : centralCount (Finset.univ : Finset V) = 5 := by decide
    simp only [hcentral,Finset.card_univ,Fintype.card_fin] at h
    omega
theorem proper_equal (s : Finset V) (hs : s ≠ Finset.univ) :
    ∃ k, IsGreatest (bipartiteCards s) k ∧ IsLeast (cliqueCosts s) k := by
  let t := present s
  obtain ⟨hp,hdis,hh,hcard⟩ := triangle_presence_certificate t (proper_not_all_wings s hs)
  have hsub : ∀ i∈selected t, triSet i ⊆ s :=
    fun i hi => (Finset.mem_filter.mp (hp hi)).2
  obtain ⟨l,hl,hcost⟩ := packing_partition (selected t) s hdis hsub
  let u := s \ hitting t
  have htf : triFree u := deletion_triangle_free s (hitting t) hh
  obtain ⟨c,hc⟩ := two_color_triangle_free u htf
  have hu : u ⊆ s := Finset.sdiff_subset
  have hle := weak_duality hl hu c hc
  have hdiff : s.card ≤ u.card + (hitting t).card := by
    have h := Finset.card_sdiff_add_card_inter s (hitting t)
    have h' := Finset.card_le_card (Finset.inter_subset_right : s ∩ hitting t ⊆ hitting t)
    change u.card + (s ∩ hitting t).card = s.card at h
    omega
  have he : u.card = cost l := by omega
  refine ⟨cost l,⟨⟨u,hu,⟨c,hc⟩,he⟩,?_⟩,⟨⟨l,hl,rfl⟩,?_⟩⟩
  · rintro k ⟨v,hv,⟨d,hd⟩,rfl⟩; exact weak_duality hl hv d hd
  · rintro k ⟨m,hm,rfl⟩
    rw [← he]
    exact weak_duality hm hu c hc
end BergeWing

#print axioms BergeWing.centralCount
#print axioms BergeWing.central_tri_count
#print axioms BergeWing.clique_charge
#print axioms BergeWing.centralCount_union
#print axioms BergeWing.partition_charge
#print axioms BergeWing.alpha_full_upper
#print axioms BergeWing.full_alpha
#print axioms BergeWing.full_theta
#print axioms BergeWing.proper_equal
