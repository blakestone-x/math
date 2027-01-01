import H92Tree
namespace CameronH92
open Finset Relation
variable {V:Type*} [Fintype V] [DecidableEq V] (P:CyclicIncidence V)
noncomputable def Bundle (child:V):Finset V:=open Classical in univ.filter
  (fun x=>Branch P child x∧∀ z,Branch P child z→Adj P x z)
theorem bundle_mem {child x:V}:x∈Bundle P child↔Branch P child x∧∀ z,Branch P child z→Adj P x z := by
  classical
  simp [Bundle]
theorem child_in_bundle (child:V):child∈Bundle P child :=
  (bundle_mem P).mpr ⟨fun _ h=>h,fun _ h=>Or.inl h⟩
theorem recursive_bundle {p:ℕ} (hp:Primary P p) {parent child:V}
    (hc:FirstChild P p parent child):
    ∃ hi:V,hi∈Bundle P child∧
      Bundle P child=P.C hi\P.C parent∧
      Depth P p parent<Depth P p hi∧
      (Bundle P child).card=p^(Depth P p hi)-p^(Depth P p parent)∧
      (∀ x,Branch P child x∧x∉Bundle P child↔StrictDesc P hi x) := by
  classical
  obtain ⟨hi,hhi,hmax⟩:=Finset.exists_max_image (Bundle P child) (ord P) ⟨child,child_in_bundle P child⟩
  obtain ⟨hbranch,huniv⟩:=(bundle_mem P).mp hhi
  have hpar:=branch_is_strict_desc P hp hc hbranch
  have hdep:=strict_desc_depth P hp hpar
  have he:Bundle P child=P.C hi\P.C parent:=by
    ext x
    rw [Finset.mem_sdiff]
    constructor
    · intro hx
      obtain ⟨hbx,hux⟩:=(bundle_mem P).mp hx
      have hle:=hmax x hx
      have hadj:=hux hi hbranch
      have hs:=subset_of_adj_order P hadj hle
      refine ⟨hs (P.self_mem x),?_⟩
      intro hxp
      have H:=branch_is_strict_desc P hp hc hbx
      exact H.2 (Finset.Subset.antisymm H.1 ((P.mem_iff_subset parent x).mp hxp))
    · rintro ⟨hx,hn⟩
      have hps:P.C parent⊆P.C hi:=hpar.1
      have hxs:P.C x⊆P.C hi:=(P.mem_iff_subset hi x).mp hx
      have hlt:Depth P p parent<Depth P p x:=by
        by_contra! hh
        have hs: P.C x⊆P.C parent:=
          (primary_ancestor P hp hx ((P.mem_iff_subset hi parent).mpr hps)).mpr hh
        exact hn (hs (P.self_mem x))
      have hchildle:Depth P p child≤Depth P p x:=by have H:=hc.2;omega
      have hbx:Branch P child x:=(primary_ancestor P hp ((P.mem_iff_subset hi child).mpr hbranch) hx).mpr hchildle
      exact (bundle_mem P).mpr ⟨hbx,fun z hz=>
        primepow_neighborhood_nested P hp.1 (primary_depth_order P hp hi) hxs z (huniv z hz)⟩
  refine ⟨hi,hhi,he,hdep,?_,?_⟩
  · rw [he,Finset.card_sdiff_of_subset hpar.1,←ord,←ord,primary_depth_order P hp hi,primary_depth_order P hp parent]
  · intro x
    constructor
    · rintro ⟨hbx,hn⟩
      have ha:=huniv x hbx
      have hxs:P.C hi⊆P.C x:=by
        rcases ha with h|h
        · exact h
        · exfalso
          have hstrict:=branch_is_strict_desc P hp hc hbx
          have hxp:x∉P.C parent:=fun hx=>hstrict.2 (Finset.Subset.antisymm hstrict.1 ((P.mem_iff_subset parent x).mp hx))
          apply hn
          rw [he,Finset.mem_sdiff]
          exact ⟨h (P.self_mem x),hxp⟩
      refine ⟨hxs,?_⟩
      intro hEq
      exact hn ((bundle_mem P).mpr ⟨hbx,fun z hz=> (equal_C_twin P hEq z).mp (huniv z hz)⟩)
    · intro h
      refine ⟨hbranch.trans h.1,?_⟩
      intro hx
      rw [he,Finset.mem_sdiff] at hx
      exact h.2 (Finset.Subset.antisymm h.1 ((P.mem_iff_subset hi x).mp hx.1))
noncomputable def BranchSet (child:V):Finset V:=open Classical in univ.filter (Branch P child)
theorem component_size_multiple_parent {p:ℕ} (hp:Primary P p) {parent child:V}
    (hc:FirstChild P p parent child):
    (p^(Depth P p parent))∣(BranchSet P child).card := by
  classical
  let S:=BranchSet P child
  change (p^(Depth P p parent))∣S.card
  let nodes:Finset (Finset V):=S.image P.C
  have hsplit:S.card=∑ A∈nodes,((S.filter fun x=>P.C x=A).card) := by
    rw [←Finset.card_eq_sum_card_image]
  rw [hsplit]
  apply Finset.dvd_sum
  intro A hA
  obtain ⟨x,hx,rfl⟩:=mem_image.mp hA
  have hx':Branch P child x:=by simpa [S,BranchSet] using hx
  have he:S.filter (fun y=>P.C y=P.C x)=GClass P x:=by
    ext y
    simp only [mem_filter,gclass_mem]
    constructor
    · exact And.right
    · intro h
      refine ⟨?_,h⟩
      change y∈(univ:Finset V).filter (Branch P child)
      refine mem_filter.mpr ⟨mem_univ _,?_⟩
      change P.C child⊆P.C y
      rwa [h]
  rw [he,gclass_card,primary_depth_order P hp x]
  have H:=primary_depth_mono P hp hx'
  have Hc:=hc.2
  have hxpos:0<Depth P p x:=by omega
  rw [Nat.totient_prime_pow hp.1 hxpos]
  exact dvd_mul_of_dvd_left (pow_dvd_pow p (by omega)) _
end CameronH92

#print axioms CameronH92.Bundle
#print axioms CameronH92.bundle_mem
#print axioms CameronH92.child_in_bundle
#print axioms CameronH92.recursive_bundle
#print axioms CameronH92.BranchSet
#print axioms CameronH92.component_size_multiple_parent
