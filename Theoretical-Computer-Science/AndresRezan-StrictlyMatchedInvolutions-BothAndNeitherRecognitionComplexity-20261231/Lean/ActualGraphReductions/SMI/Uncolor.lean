import SMI.Markers
namespace SMI
set_option linter.unusedSectionVars false
variable {V : Type*} [Fintype V] {L : ℕ}

def bandIndex (c : V→Fin L) : V⊕Marker V L→Fin L
| .inl v => c v
| .inr m => m.1

theorem class_nonempty (c : V→Fin L) (hc : Function.Surjective c) (i : Fin L) :
    0<(classSet c i).card := by
  obtain ⟨v,hv⟩ := hc i
  exact Finset.card_pos.mpr ⟨v,(mem_classSet c i v).mpr hv⟩

theorem aug_degree_band (G : Graph V) (c : V→Fin L)
    (hs : Function.Surjective c) (u : V⊕Marker V L) :
    M V (bandIndex c u)≤degree (augment G c) u ∧
      degree (augment G c) u≤M V (bandIndex c u)+Fintype.card V-1 := by
  cases u with
  | inl v =>
    rw [degree_original]; simp only [bandIndex]
    have hb := degree_upper G v
    have hN : 0<Fintype.card V := Fintype.card_pos_iff.mpr ⟨v⟩
    omega
  | inr m =>
    obtain ⟨i,j⟩ := m
    rw [degree_marker]; simp only [bandIndex]
    have hc := class_nonempty c hs i
    have hcb := Finset.card_le_univ (classSet c i)
    have hN : 0<Fintype.card V := by omega
    have hM : 0<M V i := by unfold M; positivity
    omega

theorem band_unique (N : ℕ) (hn : 0<N) (i j : Fin L) (d : ℕ)
    (hi : 2*N*(i.val+1)≤d ∧ d≤2*N*(i.val+1)+N-1)
    (hj : 2*N*(j.val+1)≤d ∧ d≤2*N*(j.val+1)+N-1) : i=j := by
  apply Fin.ext
  by_contra he
  rcases Nat.lt_or_gt_of_ne he with h|h
  · have hh := Nat.mul_le_mul_left (2*N) (show i.val+2≤j.val+1 by omega)
    rw [show 2*N*(i.val+2)=2*N*(i.val+1)+2*N by ring] at hh
    omega
  · have hh := Nat.mul_le_mul_left (2*N) (show j.val + 2 ≤ i.val + 1 by omega)
    rw [show 2*N*(j.val+2)=2*N*(j.val+1)+2*N by ring] at hh
    omega

theorem aug_auto_band (G : Graph V) (c : V→Fin L) (hs : Function.Surjective c)
    (hN : 0<Fintype.card V) {f : V⊕Marker V L→V⊕Marker V L}
    (hf : Automorphism (augment G c) f) (u : V⊕Marker V L) :
    bandIndex c (f u)=bandIndex c u := by
  have h1 := aug_degree_band G c hs (f u)
  rw [degree_auto hf u] at h1
  exact band_unique _ hN _ _ _ h1 (aug_degree_band G c hs u)

theorem aug_auto_original (G : Graph V) (c : V→Fin L) (hs : Function.Surjective c)
    (hc : CliqueClasses G c) (he : ExternalNeighbor G c)
    {f : V⊕Marker V L→V⊕Marker V L} (hf : Automorphism (augment G c) f) (v : V) :
    ∃ w : V,f (.inl v)=.inl w ∧ c w=c v := by
  have hN : 0<Fintype.card V := Fintype.card_pos_iff.mpr ⟨v⟩
  have hb := aug_auto_band G c hs hN hf (.inl v)
  have hd := degree_auto hf (.inl v)
  cases h : f (.inl v) with
  | inl w => exact ⟨w,rfl,by simpa [h,bandIndex] using hb⟩
  | inr m =>
    obtain ⟨i,j⟩ := m
    have hi : i=c v := by simpa [h,bandIndex] using hb
    subst i
    rw [h,degree_marker,degree_original] at hd
    have hM : 0<M V (c v) := by unfold M; positivity
    have hl := degree_lower G c hc he v
    omega

theorem aug_auto_marker (G : Graph V) (c : V→Fin L) (hs : Function.Surjective c)
    (hc : CliqueClasses G c) (he : ExternalNeighbor G c)
    {f : V⊕Marker V L→V⊕Marker V L} (hf : Automorphism (augment G c) f)
    (m : Marker V L) : ∃ n : Marker V L,f (.inr m)=.inr n ∧ m.1=n.1 := by
  obtain ⟨v,hv⟩ := hs m.1
  have hN : 0<Fintype.card V := Fintype.card_pos_iff.mpr ⟨v⟩
  have hb := aug_auto_band G c hs hN hf (.inr m)
  have hd := degree_auto hf (.inr m)
  cases h : f (.inr m) with
  | inl w =>
    obtain ⟨i,j⟩ := m
    have hi : c w=i := by simpa [h,bandIndex] using hb
    rw [h,degree_original,degree_marker,hi] at hd
    have hM : 0<M V i := by unfold M; positivity
    have hl := degree_lower G c hc he w
    rw [hi] at hl
    omega
  | inr n => exact ⟨n,rfl,by simpa [h,bandIndex] using hb.symm⟩

def Half (V : Type*) [Fintype V] {L : ℕ} (i : Fin L) := Fintype.card V*(i.val+1)
theorem marker_twice (i : Fin L) : M V i=2*Half V i := by unfold M Half; ring

def pairSwap (i : Fin L) (j : Fin (M V i)) : Fin (M V i) :=
  if h : j.val<Half V i then ⟨j.val+Half V i,by have hm := marker_twice (V:=V) i; omega⟩
  else ⟨j.val-Half V i,by have := j.isLt; omega⟩

theorem pairSwap_involution (i : Fin L) : Function.Involutive (pairSwap (V:=V) i) := by
  intro j
  have hj := j.isLt
  have hm := marker_twice (V:=V) i
  unfold pairSwap
  split
  · rename_i h
    rw [dif_neg (by change ¬(j.val+Half V i<Half V i); omega)]
    apply Fin.ext; change _ = j.val; simp
  · rename_i h
    rw [dif_pos (by change j.val-Half V i<Half V i; omega)]
    apply Fin.ext; change _ = j.val; simp; omega

theorem pairSwap_free (i : Fin L) (j : Fin (M V i)) : pairSwap i j≠j := by
  have hj := j.isLt
  have hm := marker_twice (V:=V) i
  have hh : 0<Half V i := by omega
  intro h
  have he := congrArg Fin.val h
  unfold pairSwap at he
  split at he <;> simp at he <;> omega

def markerSwap (m : Marker V L) : Marker V L := ⟨m.1,pairSwap m.1 m.2⟩
theorem markerSwap_involution : Function.Involutive (markerSwap (V:=V) (L:=L)) := by
  rintro ⟨i,j⟩
  exact congrArg (Sigma.mk i) (pairSwap_involution i j)
theorem markerSwap_free (m : Marker V L) : markerSwap m≠m := by
  rintro h
  obtain ⟨i,j⟩ := m
  exact pairSwap_free i j (eq_of_heq (Sigma.mk.inj h).2)

def ColoredFree (G : Graph V) (c : V→Fin L) : Prop :=
  ∃ f : V→V, Matched G f ∧ (∀ v,f v≠v) ∧ ∀ v,c (f v)=c v

theorem source_marker_color_removal (G : Graph V) (c : V→Fin L) (hs : Function.Surjective c)
    (hc : CliqueClasses G c) (he : ExternalNeighbor G c) :
    FF (augment G c) ↔ ColoredFree G c := by
  classical
  constructor
  · rintro ⟨f,hf,hfree⟩
    let g := fun v=>Classical.choose (aug_auto_original G c hs hc he (matched_auto hf) v)
    have hg (v : V) : f (.inl v)=.inl (g v) := (Classical.choose_spec (aug_auto_original G c hs hc he (matched_auto hf) v)).1
    have hgc (v : V) : c (g v)=c v := (Classical.choose_spec (aug_auto_original G c hs hc he (matched_auto hf) v)).2
    have hgf (v : V) : g v≠v := fun h=>hfree (.inl v) (by rw [hg,h])
    refine ⟨g,⟨?_,?_,?_,?_⟩,hgf,hgc⟩
    · intro v; have hh := hf.1 (.inl v); rw [hg,hg] at hh; exact Sum.inl.inj hh
    · intro u v; have hh := hf.2.1 (.inl u) (.inl v); rwa [hg,hg] at hh
    · intro u hu; have hh := hf.2.2.1 (.inl u) (hfree _); rwa [hg] at hh
    · intro u v h; exact False.elim (hgf u h)
  · rintro ⟨g,hg,hfree,hc'⟩
    let f : V⊕Marker V L→V⊕Marker V L := Sum.map g markerSwap
    have hi : Function.Involutive f := by
      intro u; cases u with
      | inl u => exact congrArg Sum.inl (hg.1 u)
      | inr m => exact congrArg Sum.inr (markerSwap_involution m)
    have hf (u : V⊕Marker V L) : f u≠u := by
      cases u with
      | inl u => exact fun h=>hfree u (Sum.inl.inj h)
      | inr m => exact fun h=>markerSwap_free m (Sum.inr.inj h)
    refine ⟨f,⟨hi,?_,?_,?_⟩,hf⟩
    · intro u v
      cases u with
      | inl u =>
        cases v with
        | inl v => exact hg.2.1 u v
        | inr m => change c (g u)=m.1 ↔ c u=m.1; rw [hc']
      | inr m =>
        cases v with
        | inl v => change c (g v)=m.1 ↔ c v=m.1; rw [hc']
        | inr n =>
          change m.1=n.1 ∧ markerSwap m≠markerSwap n ↔ m.1=n.1 ∧ m≠n
          rw [(markerSwap_involution (V:=V) (L:=L)).injective.ne_iff]
    · intro u hu
      cases u with
      | inl u => exact hg.2.2.1 u (hfree u)
      | inr m => exact ⟨rfl,(markerSwap_free m).symm⟩
    · intro u v h; exact False.elim (hf u h)


#print axioms SMI.class_nonempty
#print axioms SMI.aug_degree_band
#print axioms SMI.band_unique
#print axioms SMI.aug_auto_band
#print axioms SMI.aug_auto_original
#print axioms SMI.aug_auto_marker
#print axioms SMI.marker_twice
#print axioms SMI.pairSwap_involution
#print axioms SMI.pairSwap_free
#print axioms SMI.markerSwap_involution
#print axioms SMI.markerSwap_free
#print axioms SMI.source_marker_color_removal

end SMI
