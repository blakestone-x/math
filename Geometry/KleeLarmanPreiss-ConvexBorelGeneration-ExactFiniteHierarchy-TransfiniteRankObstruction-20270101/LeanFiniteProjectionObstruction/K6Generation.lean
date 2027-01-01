import K6Compact
namespace K6
open Set Classical
noncomputable section
variable {E : Type*} [AddCommGroup E] [Module ℝ E] [TopologicalSpace E]

/-- Klee's alternating monotone convex hierarchy (even base rank, odd union,
even intersection). -/
inductive ConvRank : ℕ → Set E → Prop
  | zero {C} : IsClosed C → Convex ℝ C → ConvRank 0 C
  | union {n} {C : ℕ → Set E} : n%2=0 → Monotone C → (∀ j,ConvRank n (C j)) → ConvRank (n+1) (⋃ j,C j)
  | inter {n} {C : ℕ → Set E} : n%2=1 → Antitone C → (∀ j,ConvRank n (C j)) → ConvRank (n+1) (⋂ j,C j)

theorem rank_convex {n : ℕ} {C : Set E} (h : ConvRank n C) : Convex ℝ C := by
  induction h with
  | zero _ h => exact h
  | union _ hm _ ih => exact hm.directed_le.convex_iUnion ih
  | inter _ _ _ ih => exact convex_iInter ih

theorem rank_succ {n : ℕ} {C : Set E} (h : ConvRank n C) : ConvRank (n+1) C := by
  by_cases hp:n%2=0
  · simpa only [iUnion_const] using (ConvRank.union (C:=fun _ => C) hp monotone_const (fun _ => h))
  · have hp' : n%2=1 := by omega
    simpa only [iInter_const] using (ConvRank.inter (C:=fun _ => C) hp' antitone_const (fun _ => h))

theorem rank_mono {n m : ℕ} {C : Set E} (hle : n≤m) (h : ConvRank n C) : ConvRank m C := by
  induction hle with
  | refl => exact h
  | step _ ih => exact rank_succ ih

theorem rank_cut {n : ℕ} {C D : Set E} (h : ConvRank n C) (hc : IsClosed D) (hv : Convex ℝ D) :
    ConvRank n (C∩D) := by
  induction h with
  | zero hc' hv' => exact ConvRank.zero (hc'.inter hc) (hv'.inter hv)
  | @union n C hn hm hC ih =>
      have he : (⋃ j,C j)∩D = ⋃ j,C j∩D := by
        ext x; simp only [mem_inter_iff,mem_iUnion]; tauto
      rw [he]
      exact ConvRank.union hn (fun i j hij => Set.inter_subset_inter_left _ (hm hij)) ih
  | @inter n C hn hm hC ih =>
      have he : (⋂ j,C j)∩D = ⋂ j,C j∩D := by
        ext x; simp only [mem_inter_iff,mem_iInter]
        exact ⟨fun ⟨h1,h2⟩ j => ⟨h1 j,h2⟩,fun h => ⟨fun j => (h j).1,(h 0).2⟩⟩
      rw [he]
      exact ConvRank.inter hn (fun i j hij => Set.inter_subset_inter_left _ (hm hij)) ih

variable {X : Type*} [TopologicalSpace X] [T2Space X] [CompactSpace X]

def clip (f : X → E) (C : Set (E×ℝ)) : Fibers X := fun u => {s | (f u,s)∈C ∧ s∈Icc 0 1}

omit [TopologicalSpace E] [TopologicalSpace X] [T2Space X] [CompactSpace X] in
theorem clip_valid (f : X → E) {C : Set (E×ℝ)} (hC : Convex ℝ C) (u : X) : valid (clip f C u) := by
  refine ⟨fun s hs => hs.2,(convex_iff_ordConnected).mp ?_⟩
  intro x hx y hy a b ha hb hab
  change (f u,a•x+b•y)∈C ∧ a•x+b•y∈Icc 0 1
  have hr := hC hx.1 hy.1 ha hb hab
  have hE : a•f u + b•f u=f u := by rw [← add_smul,hab,one_smul]
  exact ⟨by simpa [Prod.smul_mk,Prod.mk_add_mk,hE] using hr,convex_Icc (0:ℝ) 1 hx.2 hy.2 ha hb hab⟩

theorem clip_base (f : X → E) (hf : Continuous f) {C : Set (E×ℝ)} (hC : IsClosed C) (hv : Convex ℝ C) :
    DataDepth 1 (clip f C) := by
  let T : Set (X×ℝ) := {z | (f z.1,z.2)∈C ∧ z.2∈Icc 0 1}
  have hc : IsClosed T := (hC.preimage ((hf.comp continuous_fst).prodMk continuous_snd)).inter
    (isClosed_Icc.preimage continuous_snd)
  exact compact_base_data hc (clip_valid f hv)

omit [AddCommGroup E] [Module ℝ E] [TopologicalSpace E] [TopologicalSpace X] [T2Space X] [CompactSpace X] in
theorem clip_union (f : X → E) (C : ℕ → Set (E×ℝ)) :
    clip f (⋃ j,C j)=fUnion (fun j => clip f (C j)) := by
  funext u
  ext s
  simp only [clip,fUnion,mem_setOf_eq,mem_iUnion]
  tauto

omit [AddCommGroup E] [Module ℝ E] [TopologicalSpace E] [TopologicalSpace X] [T2Space X] [CompactSpace X] in
theorem clip_inter (f : X → E) (C : ℕ → Set (E×ℝ)) :
    clip f (⋂ j,C j)=fInter (fun j => clip f (C j)) := by
  funext u
  ext s
  simp only [clip,fInter,mem_setOf_eq,mem_iInter]
  exact ⟨fun ⟨h1,h2⟩ j => ⟨h1 j,h2⟩,fun h => ⟨fun j => (h j).1,(h 0).2⟩⟩

theorem finite_generation_data (f : X → E) (hf : Continuous f) {n : ℕ} {C : Set (E×ℝ)}
    (h : ConvRank n C) : DataDepth (1+4*n) (clip f C) := by
  induction h with
  | zero hc hv => simpa using clip_base f hf hc hv
  | @union n C hn hm hC ih =>
    rw [clip_union]
    have hD := data_union (fun j => clip_valid f (rank_convex (hC j)))
      (fun u i j hij s hs => ⟨hm hij hs.1,hs.2⟩) ih
    convert hD using 1
  | @inter n C hn hm hC ih =>
    rw [clip_inter]
    have hD := data_inter (fun j => clip_valid f (rank_convex (hC j))) ih
    convert hD using 1

theorem finite_generation_projection (f : X → E) (hf : Continuous f) {n : ℕ} {C : Set (E×ℝ)}
    (h : ConvRank n C) : Depth (1+4*n) {u | ∃ s∈Icc (0:ℝ) 1,(f u,s)∈C} := by
  have he : {u | ∃ s∈Icc (0:ℝ) 1,(f u,s)∈C}=domain (clip f C) := by
    ext u
    simp only [domain,clip,mem_setOf_eq,Set.Nonempty]
    exact ⟨fun ⟨s,hs,hc⟩ => ⟨s,hc,hs⟩,fun ⟨s,hc,hs⟩ => ⟨s,hs,hc⟩⟩
  rw [he]
  exact (finite_generation_data f hf h).1
end
end K6

#print axioms K6.ConvRank
#print axioms K6.rank_convex
#print axioms K6.rank_succ
#print axioms K6.rank_mono
#print axioms K6.rank_cut
#print axioms K6.clip
#print axioms K6.clip_valid
#print axioms K6.clip_base
#print axioms K6.clip_union
#print axioms K6.clip_inter
#print axioms K6.finite_generation_data
#print axioms K6.finite_generation_projection
