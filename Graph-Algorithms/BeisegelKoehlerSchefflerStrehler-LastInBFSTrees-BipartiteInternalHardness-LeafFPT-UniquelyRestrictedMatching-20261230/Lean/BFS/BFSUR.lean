import BFSMatch
namespace BFSUR
set_option maxHeartbeats 0
def UniquePerm {I : Type*} (E : I→I→Prop) : Prop :=
  (∀ i,E i i) ∧ ∀ σ:Equiv.Perm I,(∀ i,E i (σ i))→∀ i,σ i=i
open Classical in
theorem stable_image {I : Type*} [Fintype I] [Nonempty I] (f : I→I) :
    ∃ S : Finset I,S.Nonempty ∧ S.image f=S := by
  classical
  let T (n : Nat) := Finset.univ.image (f^[n])
  let C : Set Nat := Set.range (fun n=>(T n).card)
  obtain ⟨n,hn⟩ : ∃ n,(T n).card=sInf C := Nat.sInf_mem (show C.Nonempty from ⟨(T 0).card,⟨0,rfl⟩⟩)
  have hsub : T (n+1)⊆T n := by
    intro x hx
    obtain ⟨u,hu,rfl⟩ := Finset.mem_image.mp hx
    exact Finset.mem_image.mpr ⟨f u,Finset.mem_univ _,(Function.iterate_succ_apply f n u).symm⟩
  have hc : (T n).card≤(T (n+1)).card := by
    rw [hn]
    exact Nat.sInf_le ⟨n+1,rfl⟩
  have he : T (n+1)=T n := Finset.eq_of_subset_of_card_le hsub hc
  refine ⟨T n,Finset.image_nonempty.mpr Finset.univ_nonempty,?_⟩
  have h : (T n).image f=T (n+1) := by
    unfold T
    rw [Finset.image_image]
    congr 1
    funext u
    exact (Function.iterate_succ_apply' f n u).symm
  rw [h,he]
theorem no_fixed_perm {I : Type*} [Fintype I] [Nonempty I] (f : I→I) (hf : ∀ u,f u≠u) :
    ∃ σ:Equiv.Perm I,(∀ u,σ u=u∨σ u=f u) ∧ ∃ u,σ u≠u := by
  classical
  obtain ⟨S,hS,he⟩ := stable_image f
  let g : S→S := fun u=>⟨f u.val,(congrArg (fun S' : Finset I=>f u.val∈S') he).mp (Finset.mem_image_of_mem f u.property)⟩
  have hg : Function.Surjective g := by
    intro v
    have hm : v.val∈S.image f := (congrArg (fun S' : Finset I=>v.val∈S') he).mpr v.property
    obtain ⟨u,hu,huv⟩ := Finset.mem_image.mp hm
    exact ⟨⟨u,hu⟩,Subtype.ext huv⟩
  let e : Equiv.Perm S := Equiv.ofBijective g ⟨Finite.injective_iff_surjective.mpr hg,hg⟩
  let σ : Equiv.Perm I := Equiv.Perm.ofSubtype e
  have hσ (u : I) (hu : u∈S) : σ u=f u := by
    change Equiv.Perm.ofSubtype e u=f u
    rw [Equiv.Perm.ofSubtype_apply_of_mem e hu]
    rfl
  refine ⟨σ,?_,?_⟩
  · intro u
    by_cases hu:u∈S
    · exact Or.inr (hσ u hu)
    · exact Or.inl (Equiv.Perm.ofSubtype_apply_of_not_mem e hu)
  · obtain ⟨u,hu⟩ := hS
    exact ⟨u,by rw [hσ u hu]; exact hf u⟩
theorem unique_sink {I : Type*} [Fintype I] (E : I→I→Prop) (h : UniquePerm E)
    (S : Finset I) (hS : S.Nonempty) :
    ∃ u∈S,∀ v∈S,v≠u→¬E u v := by
  classical
  by_contra hn
  push Not at hn
  have H (u : S) : ∃ v:S,v≠u∧E u.val v.val := by
    obtain ⟨v,hv,hne,he⟩ := hn u.val u.property
    exact ⟨⟨v,hv⟩,fun h=>hne (congrArg Subtype.val h),he⟩
  choose f hf hE using H
  letI : Nonempty S := ⟨⟨hS.choose,hS.choose_spec⟩⟩
  obtain ⟨σ,hσ,⟨u,hu⟩⟩ := no_fixed_perm f hf
  let τ : Equiv.Perm I := Equiv.Perm.ofSubtype σ
  have hτ : ∀ u,E u (τ u) := by
    intro u
    by_cases hu:u∈S
    · change E u (Equiv.Perm.ofSubtype σ u)
      rw [Equiv.Perm.ofSubtype_apply_of_mem σ hu]
      rcases hσ ⟨u,hu⟩ with he|he
      · rw [he]; exact h.1 _
      · rw [he]; exact hE ⟨u,hu⟩
    · rw [show τ u=u from Equiv.Perm.ofSubtype_apply_of_not_mem σ hu]
      exact h.1 _
  have hh := h.2 τ hτ u.val
  change Equiv.Perm.ofSubtype σ u.val=u.val at hh
  rw [Equiv.Perm.ofSubtype_apply_of_mem σ u.property] at hh
  exact hu (Subtype.ext hh)
theorem unique_rank_on {I : Type*} [Fintype I] (E : I→I→Prop) (h : UniquePerm E)
    (S : Finset I) : ∃ rank : I→Nat,Set.InjOn rank ↑S ∧
      (∀ i∈S,rank i<S.card) ∧ ∀ i∈S,∀ j∈S,rank i<rank j→¬E j i := by
  classical
  induction S using Finset.strongInductionOn with
  | _ S ih =>
    by_cases hS:S.Nonempty
    · obtain ⟨u,hu,hsink⟩ := unique_sink E h S hS
      obtain ⟨r,hinj,hbound,hord⟩ := ih (S.erase u) (Finset.erase_ssubset hu)
      let rank (i : I) := if i=u then (S.erase u).card else r i
      have hlt : (S.erase u).card<S.card := Finset.card_lt_card (Finset.erase_ssubset hu)
      have hrest (i : I) (hi : i∈S) (hne : i≠u) : rank i<(S.erase u).card := by
        rw [show rank i=r i from if_neg hne]
        exact hbound _ (Finset.mem_erase.mpr ⟨hne,hi⟩)
      refine ⟨rank,?_,?_,?_⟩
      · intro i hi j hj he
        by_cases hi':i=u <;> by_cases hj':j=u
        · exact hi'.trans hj'.symm
        · have hlt' := hrest j hj hj'
          rw [show rank i=(S.erase u).card from if_pos hi'] at he
          omega
        · have hlt' := hrest i hi hi'
          rw [show rank j=(S.erase u).card from if_pos hj'] at he
          omega
        · exact hinj (Finset.mem_erase.mpr ⟨hi',hi⟩) (Finset.mem_erase.mpr ⟨hj',hj⟩) (by simpa [rank,hi',hj'] using he)
      · intro i hi
        by_cases h:i=u
        · simpa [rank,h] using hlt
        · exact (hrest i hi h).trans hlt
      · intro i hi j hj hr
        by_cases hj':j=u
        · subst j
          have hne : i≠u := fun he=>by subst i; exact (lt_irrefl _) hr
          exact hsink i hi hne
        · have hi':i≠u := by
            intro he
            rw [show rank i=(S.erase u).card from if_pos he] at hr
            have hh := hrest j hj hj'
            omega
          exact hord i (Finset.mem_erase.mpr ⟨hi',hi⟩) j (Finset.mem_erase.mpr ⟨hj',hj⟩) (by simpa [rank,hi',hj'] using hr)
    · have he : S=∅ := Finset.not_nonempty_iff_eq_empty.mp hS
      subst S
      exact ⟨fun _=>0,by simp,by simp,by simp⟩
theorem unique_triangular_order {I : Type*} [Fintype I] (E : I→I→Prop) (h : UniquePerm E) :
    ∃ e : Fin (Fintype.card I) ≃ I,
      (∀ i,E (e i) (e i))∧∀ i j,i < j→¬E (e j) (e i) := by
  classical
  obtain ⟨r,hinj,hbound,hord⟩ := unique_rank_on E h (Finset.univ : Finset I)
  let f (i : I) : Fin (Fintype.card I) := ⟨r i,by simpa using hbound i (Finset.mem_univ _)⟩
  have hf : Function.Injective f := by
    intro i j he
    exact hinj (Finset.mem_univ _) (Finset.mem_univ _) (congrArg Fin.val he)
  let e : I ≃ Fin (Fintype.card I) := Equiv.ofBijective f ((Fintype.bijective_iff_injective_and_card f).mpr ⟨hf,by simp⟩)
  refine ⟨e.symm,fun i=>h.1 _,?_⟩
  intro i j hij
  have hi : r (e.symm i)=i.val := congrArg Fin.val (e.apply_symm_apply i)
  have hj : r (e.symm j)=j.val := congrArg Fin.val (e.apply_symm_apply j)
  exact hord _ (Finset.mem_univ _) _ (Finset.mem_univ _) (by rw [hi,hj]; exact hij)
theorem triangular_unique_fin {n : Nat} (E : Fin n→Fin n→Prop)
    (hdiag : ∀ i,E i i) (htri : ∀ i j,i < j→¬E j i) : UniquePerm E := by
  classical
  refine ⟨hdiag,?_⟩
  intro σ hσ i
  have hle (j : Fin n) : j≤σ j := by
    by_contra hn
    exact htri (σ j) j (lt_of_not_ge hn) (hσ j)
  have he := Equiv.sum_comp σ (fun i:Fin n=>i.val)
  by_contra hne
  have hlt : i.val<(σ i).val := lt_of_le_of_ne (hle i) (fun h=>hne (Fin.ext h).symm)
  have h := Finset.sum_lt_sum (s:=(Finset.univ : Finset (Fin n))) (f:=fun i=>i.val)
    (g:=fun i=>(σ i).val) (fun j _=>hle j) ⟨i,Finset.mem_univ _,hlt⟩
  dsimp only at h he
  omega
def UniqueMatching {A B I : Type*} (E : A→B→Prop) (a : I→A) (b : I→B) : Prop :=
  Function.Injective a∧Function.Injective b∧UniquePerm (fun i j=>E (a i) (b j))
end BFSUR
namespace BFSMatch
theorem triangular_is_UR {A B : Type*} {s : Nat} {E : A→B→Prop} {a : Fin s→A} {b : Fin s→B}
    (h : Triangular E a b) : BFSUR.UniqueMatching E a b :=
  ⟨row_inj h,col_inj h,BFSUR.triangular_unique_fin (fun i j=>E (a i) (b j)) h.1 h.2⟩
theorem UR_has_triangular_order {A B : Type*} {s : Nat} {E : A→B→Prop} {a : Fin s→A} {b : Fin s→B}
    (h : BFSUR.UniqueMatching E a b) :
    ∃ e : Equiv.Perm (Fin s),Triangular E (a∘e) (b∘e) := by
  obtain ⟨e,h1,h2⟩ := BFSUR.unique_triangular_order (fun i j=>E (a i) (b j)) h.2.2
  let f : Fin s≃Fin (Fintype.card (Fin s)) := finCongr (Fintype.card_fin s).symm
  refine ⟨f.trans e,?_,?_⟩
  · intro i
    exact h1 (f i)
  · intro i j hij
    apply h2
    exact hij
theorem mc_UR_iff {q n M : Nat} (D : MCData q n M) :
    MCValue D ↔ ∃ s:Nat,levelCount (q+n)*(q+n)≤s ∧
      ∃ a : Fin s→RowVertex (mcPattern D) (levelCount (q+n)),
      ∃ b : Fin s→ColVertex (mcPattern D) (levelCount (q+n)),BFSUR.UniqueMatching (adj (mcPattern D)) a b := by
  constructor
  · intro h
    obtain ⟨s,hs,a,b,ht⟩ := (mc_larger_matching_iff D).mp h
    exact ⟨s,hs,a,b,triangular_is_UR ht⟩
  · rintro ⟨s,hs,a,b,h⟩
    obtain ⟨e,he⟩ := UR_has_triangular_order h
    exact (mc_larger_matching_iff D).mpr ⟨s,hs,a∘e,b∘e,he⟩
end BFSMatch

#print axioms BFSUR.stable_image
#print axioms BFSUR.no_fixed_perm
#print axioms BFSUR.unique_sink
#print axioms BFSUR.unique_rank_on
#print axioms BFSUR.unique_triangular_order
#print axioms BFSUR.triangular_unique_fin
#print axioms BFSMatch.triangular_is_UR
#print axioms BFSMatch.UR_has_triangular_order
#print axioms BFSMatch.mc_UR_iff
