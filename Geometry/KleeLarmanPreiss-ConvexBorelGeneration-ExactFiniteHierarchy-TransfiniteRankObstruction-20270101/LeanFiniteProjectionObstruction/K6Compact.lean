import K6Data
namespace K6
open Set Classical
noncomputable section
variable {X : Type*} [TopologicalSpace X] [T2Space X] [CompactSpace X]

def vertical (T : Set (X×ℝ)) : Fibers X := fun u => {s | (u,s)∈T}

omit [T2Space X] [CompactSpace X] in
theorem compact_vertical {T : Set (X×ℝ)} (hT : IsClosed T) (hv : ∀ u,valid (vertical T u)) (u : X) :
    IsCompact (vertical T u) := by
  apply isCompact_Icc.of_isClosed_subset
  · exact hT.preimage (continuous_const.prodMk continuous_id)
  · exact (hv u).1

omit [T2Space X] in
theorem compact_relation {T : Set (X×ℝ)} (hT : IsClosed T) (hv : ∀ u,valid (vertical T u)) :
    IsCompact T := by
  apply (isCompact_univ.prod (isCompact_Icc (a:=(0:ℝ)) (b:=1))).of_isClosed_subset hT
  intro z hz
  exact ⟨mem_univ _,(hv z.1).1 (show z.2∈vertical T z.1 from hz)⟩

omit [TopologicalSpace X] [T2Space X] [CompactSpace X] in
theorem vertical_domain_eq {T : Set (X×ℝ)} :
    domain (vertical T) = Prod.fst '' T := by
  ext u
  constructor
  · rintro ⟨s,hs⟩
    exact ⟨(u,s),hs,rfl⟩
  · rintro ⟨⟨v,s⟩,hs,rfl⟩
    exact ⟨s,hs⟩

theorem closed_lo_sublevel {T : Set (X×ℝ)} (hT : IsClosed T) (hv : ∀ u,valid (vertical T u)) (r : ℝ) :
    IsClosed {u | lo (vertical T u)≤r} := by
  by_cases hr:2≤r
  · have he : {u | lo (vertical T u)≤r}=univ := eq_univ_of_forall (fun u => (lo_bounds (hv u)).2.trans hr)
    rw [he]; exact isClosed_univ
  · have he : {u | lo (vertical T u)≤r}=Prod.fst '' (T∩{z | z.2≤r}) := by
      ext u
      constructor
      · intro hu
        have hn : (vertical T u).Nonempty := by
          by_contra hn
          exact hr (by simpa [lo,hn] using hu)
        refine ⟨(u,lo (vertical T u)),⟨?_,hu⟩,rfl⟩
        change lo (vertical T u)∈vertical T u
        rw [lo,if_pos hn]
        exact (compact_vertical hT hv u).sInf_mem hn
      · rintro ⟨⟨v,s⟩,⟨hz,hs⟩,rfl⟩
        exact (lo_le (hv v) (show s∈vertical T v from hz)).trans hs
    rw [he]
    exact ((compact_relation hT hv).inter_right (isClosed_le continuous_snd continuous_const)).image continuous_fst |>.isClosed

theorem closed_hi_superlevel {T : Set (X×ℝ)} (hT : IsClosed T) (hv : ∀ u,valid (vertical T u)) (r : ℝ) :
    IsClosed {u | r≤hi (vertical T u)} := by
  by_cases hr:r≤ -1
  · have he : {u | r≤hi (vertical T u)}=univ := eq_univ_of_forall (fun u => hr.trans (hi_bounds (hv u)).1)
    rw [he]; exact isClosed_univ
  · have he : {u | r≤hi (vertical T u)}=Prod.fst '' (T∩{z | r≤z.2}) := by
      ext u
      constructor
      · intro hu
        have hn : (vertical T u).Nonempty := by
          by_contra hn
          exact hr (by simpa [hi,hn] using hu)
        refine ⟨(u,hi (vertical T u)),⟨?_,hu⟩,rfl⟩
        change hi (vertical T u)∈vertical T u
        rw [hi,if_pos hn]
        exact (compact_vertical hT hv u).sSup_mem hn
      · rintro ⟨⟨v,s⟩,⟨hz,hs⟩,rfl⟩
        exact hs.trans (le_hi (hv v) (show s∈vertical T v from hz))
    rw [he]
    exact ((compact_relation hT hv).inter_right (isClosed_le continuous_const continuous_snd)).image continuous_fst |>.isClosed

theorem compact_base_data {T : Set (X×ℝ)} (hT : IsClosed T) (hv : ∀ u,valid (vertical T u)) :
    DataDepth 1 (vertical T) := by
  have hc : IsClosed (domain (vertical T)) := by
    rw [vertical_domain_eq]
    exact ((compact_relation hT hv).image continuous_fst).isClosed
  have hL : leftSet (vertical T)=domain (vertical T) := by
    ext u
    constructor
    · exact fun h => ⟨_,h⟩
    · intro h
      change (vertical T u).Nonempty at h
      change lo (vertical T u)∈vertical T u
      rw [lo,if_pos h]
      exact (compact_vertical hT hv u).sInf_mem h
  have hR : rightSet (vertical T)=domain (vertical T) := by
    ext u
    constructor
    · exact fun h => ⟨_,h⟩
    · intro h
      change (vertical T u).Nonempty at h
      change hi (vertical T u)∈vertical T u
      rw [hi,if_pos h]
      exact (compact_vertical hT hv u).sSup_mem h
  refine ⟨Depth.lift (Depth.closed hc),?_,?_,?_,?_⟩
  · intro r
    constructor
    · have he : {u | lo (vertical T u)<r}=(⋃ q : ℚ, if (q:ℝ)<r then {u | lo (vertical T u)≤(q:ℝ)} else ∅) := by
        ext u
        simp only [mem_setOf_eq,mem_iUnion]
        constructor
        · intro hu
          obtain ⟨q,hq,hr⟩ := exists_rat_btwn hu
          exact ⟨q,by simp [hr,hq.le]⟩
        · rintro ⟨q,hq⟩
          split at hq
          · exact lt_of_le_of_lt hq ‹(q:ℝ)<r›
          · exact False.elim hq
      rw [he]
      apply depth_union_countable
      intro q
      split
      · exact Depth.closed (closed_lo_sublevel hT hv _)
      · exact depth_empty _
    · have H := Depth.lift (Depth.compl (Depth.closed (closed_lo_sublevel hT hv r)))
      convert H using 1
      ext u
      simp [not_le]
  · intro r
    constructor
    · have H := Depth.lift (Depth.compl (Depth.closed (closed_hi_superlevel hT hv r)))
      convert H using 1
      ext u
      simp [not_le]
    · have he : {u | r<hi (vertical T u)}=(⋃ q : ℚ, if r<(q:ℝ) then {u | (q:ℝ)≤hi (vertical T u)} else ∅) := by
        ext u
        simp only [mem_setOf_eq,mem_iUnion]
        constructor
        · intro hu
          obtain ⟨q,hq,hr⟩ := exists_rat_btwn hu
          exact ⟨q,by simp [hq,hr.le]⟩
        · rintro ⟨q,hq⟩
          split at hq
          · exact lt_of_lt_of_le ‹r<(q:ℝ)› hq
          · exact False.elim hq
      rw [he]
      apply depth_union_countable
      intro q
      split
      · exact Depth.closed (closed_hi_superlevel hT hv _)
      · exact depth_empty _
  · rw [hL]; exact Depth.lift (Depth.closed hc)
  · rw [hR]; exact Depth.lift (Depth.closed hc)
end
end K6

#print axioms K6.vertical
#print axioms K6.compact_vertical
#print axioms K6.compact_relation
#print axioms K6.vertical_domain_eq
#print axioms K6.closed_lo_sublevel
#print axioms K6.closed_hi_superlevel
#print axioms K6.compact_base_data
