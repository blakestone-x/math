import Opt
namespace Roommates
open Finset
variable {V : Type*} {c : ℕ} [Fintype V] {G : Instance V c}

omit [Fintype V] in theorem color_rank_perfect (C : Coloring G) (h : Fin c) :
    Perfect G (fun v=>(C.col v).symm h) := by
  intro v
  let r:=(C.col v).symm h
  have h0 : C.col v r=h := (C.col v).apply_symm_apply h
  have he:=C.shared v r
  rw [h0] at he
  exact (Equiv.symm_apply_eq _).2 he

omit [Fintype V] in theorem color_rank_noblock (C : Coloring G) (h : Fin c) (hs : Stable G (colorMatching C h)) :
    ∀ v r,¬(r<(C.col v).symm h ∧ r.rev<(C.col (G.nbr v r)).symm h) := by
  intro v r ⟨h1,h2⟩
  exact (hs.2 v r) ⟨Or.inr ⟨_,rfl,h1⟩,Or.inr ⟨_,rfl,h2⟩⟩

-- All labels except one are independently stable. Exact selected saturation
-- makes prefix and opposing suffix membership coincide except possibly that label;
-- equal cardinality forces the last label's membership to coincide too.
theorem one_missing_stable (C : Coloring G) (h0 : Fin c)
    (H : ∀ h,h≠h0→Stable G (colorMatching C h)) : ∀ h,Stable G (colorMatching C h) := by
  apply (stable_coloring_iff C).2
  intro v r
  have hmem : ∀ h,h≠h0→(h∈better C v r ↔ h∈worse C (G.nbr v r) r.rev) := by
    intro h hh
    rw [mem_better,mem_worse]
    exact rank_transfer_strict (fun v=>(C.col v).symm h) (color_rank_perfect C h)
      (color_rank_noblock C h (H h hh)) v r
  have hcard := better_worse_card C v (G.nbr v r) r
  by_cases h0b : h0∈better C v r
  · have hsub : worse C (G.nbr v r) r.rev ⊆ better C v r := by
      intro h hh
      by_cases he : h=h0
      · exact he ▸ h0b
      · exact (hmem h he).2 hh
    exact (eq_of_subset_of_card_le hsub (le_of_eq hcard)).symm
  · have hsub : better C v r ⊆ worse C (G.nbr v r) r.rev := by
      intro h hh
      by_cases he : h=h0
      · exact (h0b (he ▸ hh)).elim
      · exact (hmem h he).1 hh
    exact eq_of_subset_of_card_le hsub (le_of_eq hcard.symm)


theorem missing_rank {n : ℕ} (p : Fin n→Fin (n+1)) (hp : Function.Injective p) :
    ∃ q : Fin (n+1), (∀ j : Fin n, p j ≠ q) ∧ ∀ r : Fin (n+1), (∀ j : Fin n, p j ≠ r) → r = q := by
  classical
  let F : Finset (Fin (n+1)) := Finset.univ.image p
  have hF : F.card=n := by rw [Finset.card_image_of_injective _ hp,Finset.card_univ,Fintype.card_fin]
  have hc : (univ\F).card=1 := by rw [card_sdiff,inter_univ,card_univ,Fintype.card_fin,hF]; omega
  obtain ⟨q,hq⟩:=Finset.card_eq_one.mp hc
  have hqmem : q∈univ\F := by rw [hq]; simp
  have hn : q∉F := (mem_sdiff.mp hqmem).2
  refine ⟨q,?_,?_⟩
  · intro j he
    exact hn (mem_image.mpr ⟨j,mem_univ _,he⟩)
  · intro r hr
    have hnr : r∉F := by
      intro h
      obtain ⟨j,_,he⟩:=mem_image.mp h
      exact hr j he
    have hrmem : r∈univ\F := mem_sdiff.mpr ⟨mem_univ _,hnr⟩
    rw [hq,mem_singleton] at hrmem
    exact hrmem

theorem almost_full_completion {n : ℕ} {G : Instance V (n+1)}
    (m : Fin n→V→Option (Fin (n+1))) (hm : FamilySize G n m) :
    ∃ M : Fin (n+1)→V→Option (Fin (n+1)),
      DisjointFamily G M ∧ ∀ j : Fin n,M j.castSucc=m j := by
  classical
  choose p hp hms _hstab using fun h=>stable_rank (m h) (hm.1 h)
  have hinj : ∀ v,Function.Injective (fun j=>p j v) := by
    intro v j k he
    exact hm.2.1 j k v (p j v) (hms j v) (by change p j v=p k v at he; rw [he]; exact hms k v)
  choose q hq hqu using fun v=>missing_rank (fun j=>p j v) (hinj v)
  have hqperfect : Perfect G q := by
    intro v
    symm
    apply hqu (G.nbr v (q v)) ((q v).rev)
    intro j hj
    have h := hp j (G.nbr v (q v))
    rw [hj,G.back,Fin.rev_rev] at h
    exact hq v j h
  let f : V→Fin (n+1)→Fin (n+1):=fun v j=>if h:j.val<n then p ⟨j.val,h⟩ v else q v
  have hfcast : ∀ v j,f v j.castSucc=p j v := by
    intro v j
    simp [f,j.isLt]
  have hflast : ∀ v,f v (Fin.last n)=q v := by intro v; simp [f]
  have hcases : ∀ j : Fin (n+1), (∃ k : Fin n,j=k.castSucc) ∨ j=Fin.last n := by
    intro j
    by_cases h:j.val<n
    · exact Or.inl ⟨⟨j.val,h⟩,rfl⟩
    · exact Or.inr (Fin.ext (by have hj:=j.isLt; simp; omega))
  have hf_inj : ∀ v,Function.Injective (f v) := by
    intro v j k h
    rcases hcases j with ⟨j',rfl⟩|rfl <;> rcases hcases k with ⟨k',rfl⟩|rfl
    · rw [hfcast,hfcast] at h
      rw [hinj v h]
    · rw [hfcast,hflast] at h
      exact (hq v j' h).elim
    · rw [hflast,hfcast] at h
      exact (hq v k' h.symm).elim
    · rfl
  have hf_perfect : ∀ j,Perfect G (fun v=>f v j) := by
    intro j
    rcases hcases j with ⟨k,rfl⟩|rfl
    · have he : (fun v=>f v k.castSucc)=p k := funext (fun v=>hfcast v k)
      rw [he]; exact hp k
    · have he : (fun v=>f v (Fin.last n))=q := funext hflast
      rw [he]; exact hqperfect
  let E : V→Fin (n+1)≃Fin (n+1):=fun v=>Equiv.ofBijective (f v) ((Fintype.bijective_iff_injective_and_card _).mpr ⟨hf_inj v,rfl⟩)
  let col : V→Fin (n+1)≃Fin (n+1):=fun v=>(E v).symm
  have hshared : ∀ v r,col v r=col (G.nbr v r) r.rev := by
    intro v r
    let j:=col v r
    have he : f v j=r := (E v).apply_symm_apply r
    have hh:=hf_perfect j v
    change f (G.nbr v (f v j)) j=(f v j).rev at hh
    rw [he] at hh
    exact (((E (G.nbr v r)).symm_apply_eq).2 hh.symm).symm
  let C : Coloring G:=⟨col,hshared⟩
  have hc : ∀ j:Fin n,colorMatching C j.castSucc=m j := by
    intro j
    funext v
    change some (f v j.castSucc)=m j v
    rw [hfcast,hms]
  have hs : ∀ h,h≠Fin.last n→Stable G (colorMatching C h) := by
    intro h hh
    rcases hcases h with ⟨j,rfl⟩|rfl
    · rw [hc]; exact hm.1 j
    · exact (hh rfl).elim
  exact ⟨colorMatching C,⟨one_missing_stable C _ hs,color_disjoint C⟩,hc⟩

end Roommates
#print axioms Roommates.color_rank_perfect
#print axioms Roommates.color_rank_noblock
#print axioms Roommates.one_missing_stable
#print axioms Roommates.missing_rank
#print axioms Roommates.almost_full_completion
