import TripleOverlap

noncomputable section

namespace ConnectedTriple
open SimpleGraph
variable {V : Type*} (G : SimpleGraph V)

theorem split_anti_to_matching (A B : Set V) (ha : AntiMatchingOn G A)
    (hi : (A∩B).Nonempty) (hu : (A\B).Nonempty)
    (hcross : ∀ x∈A, x∉B → ∀ y∈A,y∈B → ¬G.Adj x y) :
    MatchingOn G A := by
  classical
  obtain ⟨i,hiA,hiB⟩ := hi
  obtain ⟨u,huA,huB⟩ := hu
  have noedge (x y : V) (hx : x∈A) (hy : y∈A) : ¬G.Adj x y := by
    by_cases hxb : x∈B <;> by_cases hyb : y∈B
    · have hux : u≠x := fun h=>huB (h ▸ hxb)
      have huy : u≠y := fun h=>huB (h ▸ hyb)
      have he := ha u huA x hx y hy hux huy (hcross u huA huB x hx hxb) (hcross u huA huB y hy hyb)
      rw [he]; simp
    · exact fun hG=>hcross y hy hyb x hx hxb hG.symm
    · exact hcross x hx hxb y hy hyb
    · have hix : i≠x := fun h=>hxb (h ▸ hiB)
      have hiy : i≠y := fun h=>hyb (h ▸ hiB)
      have he := ha i hiA x hx y hy hix hiy
        (fun hG=>hcross x hx hxb i hiA hiB hG.symm)
        (fun hG=>hcross y hy hyb i hiA hiB hG.symm)
      rw [he]; simp
  intro x hx y hy z hz hG1 hG2
  exact (noedge x y hx hy hG1).elim

theorem split_matching_to_anti (A B : Set V) (ha : MatchingOn G A)
    (hi : (A∩B).Nonempty) (hu : (A\B).Nonempty)
    (hcross : ∀ x∈A, x∉B → ∀ y∈A,y∈B → G.Adj x y) :
    AntiMatchingOn G A := by
  classical
  obtain ⟨i,hiA,hiB⟩ := hi
  obtain ⟨u,huA,huB⟩ := hu
  have alledge (x y : V) (hx : x∈A) (hy : y∈A) (hne : x≠y) : G.Adj x y := by
    by_cases hxb : x∈B <;> by_cases hyb : y∈B
    · exact (hne (ha u huA x hx y hy (hcross u huA huB x hx hxb) (hcross u huA huB y hy hyb))).elim
    · exact (hcross y hy hyb x hx hxb).symm
    · exact hcross x hx hxb y hy hyb
    · exact (hne (ha i hiA x hx y hy
        (hcross x hx hxb i hiA hiB).symm (hcross y hy hyb i hiA hiB).symm)).elim
  intro x hx y hy z hz hxy hxz hG1 hG2
  exact (hG1 (alledge x y hx hy hxy)).elim

theorem union_matching_cross (A B : Set V) (ha : MatchingOn G A) (hb : MatchingOn G B)
    (hcrossA : ∀ x∈A, x∉B → ∀ y∈B, ¬G.Adj x y)
    (hcrossB : ∀ x∈B, x∉A → ∀ y∈A, ¬G.Adj x y) :
    MatchingOn G (A∪B) := by
  classical
  intro x hx y hy z hz hxy hxz
  by_cases hxA : x∈A
  · have hyA : y∈A := by
      by_contra h
      have hyB := hy.resolve_left h
      exact hcrossB y hyB h x hxA hxy.symm
    have hzA : z∈A := by
      by_contra h
      have hzB := hz.resolve_left h
      exact hcrossB z hzB h x hxA hxz.symm
    exact ha x hxA y hyA z hzA hxy hxz
  · have hxB := hx.resolve_left hxA
    have hyB : y∈B := by
      by_contra h
      have hyA := hy.resolve_right h
      exact hcrossA y hyA h x hxB hxy.symm
    have hzB : z∈B := by
      by_contra h
      have hzA := hz.resolve_right h
      exact hcrossA z hzA h x hxB hxz.symm
    exact hb x hxB y hyB z hzB hxy hxz

theorem union_anti_cross (A B : Set V) (ha : AntiMatchingOn G A) (hb : AntiMatchingOn G B)
    (hcrossA : ∀ x∈A, x∉B → ∀ y∈B,G.Adj x y)
    (hcrossB : ∀ x∈B, x∉A → ∀ y∈A,G.Adj x y) :
    AntiMatchingOn G (A∪B) := by
  classical
  intro x hx y hy z hz hxy' hxz' hxy hxz
  by_cases hxA : x∈A
  · have hyA : y∈A := by
      by_contra h
      have hyB := hy.resolve_left h
      exact hxy (hcrossB y hyB h x hxA).symm
    have hzA : z∈A := by
      by_contra h
      have hzB := hz.resolve_left h
      exact hxz (hcrossB z hzB h x hxA).symm
    exact ha x hxA y hyA z hzA hxy' hxz' hxy hxz
  · have hxB := hx.resolve_left hxA
    have hyB : y∈B := by
      by_contra h
      have hyA := hy.resolve_right h
      exact hxy (hcrossA y hyA h x hxB).symm
    have hzB : z∈B := by
      by_contra h
      have hzA := hz.resolve_right h
      exact hxz (hcrossA z hzA h x hxB).symm
    exact hb x hxB y hyB z hzB hxy' hxz' hxy hxz

theorem overlapping_admissible_union (A B : Set V) (ha : Admissible G A)
    (hb : Admissible G B) (hi : (A∩B).Nonempty)
    (hu : (A\B).Nonempty) (hw : (B\A).Nonempty) :
    Admissible G (A∪B) := by
  classical
  obtain ⟨hma,hsA,hclassA⟩ := ha
  obtain ⟨hmb,hsB,hclassB⟩ := hb
  have hu0 := hu
  have hw0 := hw
  obtain ⟨u,hu'⟩ := hu
  obtain ⟨w,hw'⟩ := hw
  have hca : MatchingOn G A ∨ AntiMatchingOn G A := by
    rcases hclassA with h|h|h
    · exact Or.inl h
    · exact Or.inr h
    · exact (path_overlap_impossible G hma hmb h hi hu0 hw0).elim
  have hcb : MatchingOn G B ∨ AntiMatchingOn G B := by
    rcases hclassB with h|h|h
    · exact Or.inl h
    · exact Or.inr h
    · exact (path_overlap_impossible G hmb hma h (by simpa [Set.inter_comm] using hi) hw0 hu0).elim
  refine ⟨module_union G A B hma hmb hi,⟨u,Or.inl hu'.1,w,Or.inr hw'.1,fun he=>hu'.2 (he ▸ hw'.1)⟩,?_⟩
  by_cases hG : G.Adj u w
  · have hcA : ∀ x∈A, x∉B → ∀ y∈B,G.Adj x y :=
      fun x hx hx' y hy=>(overlap_cross_left G A B hma hmb hu' hw' ⟨hx,hx'⟩ hy).mpr hG
    have hcB : ∀ x∈B, x∉A → ∀ y∈A,G.Adj x y :=
      fun x hx hx' y hy=>(overlap_cross_right G A B hma hmb hu' hw' ⟨hx,hx'⟩ hy).mpr hG
    have ha' : AntiMatchingOn G A := hca.elim
      (fun h=>split_matching_to_anti G A B h hi hu0 (fun x hx hx' y _ hy'=>hcA x hx hx' y hy')) id
    have hb' : AntiMatchingOn G B := hcb.elim
      (fun h=>split_matching_to_anti G B A h (by simpa [Set.inter_comm] using hi) hw0 (fun x hx hx' y _ hy'=>hcB x hx hx' y hy')) id
    exact Or.inr (Or.inl (union_anti_cross G A B ha' hb' hcA hcB))
  · have hcA : ∀ x∈A,x∉B → ∀ y∈B,¬G.Adj x y :=
      fun x hx hx' y hy hG'=>hG ((overlap_cross_left G A B hma hmb hu' hw' ⟨hx,hx'⟩ hy).mp hG')
    have hcB : ∀ x∈B,x∉A → ∀ y∈A,¬G.Adj x y :=
      fun x hx hx' y hy hG'=>hG ((overlap_cross_right G A B hma hmb hu' hw' ⟨hx,hx'⟩ hy).mp hG')
    have ha' : MatchingOn G A := hca.elim id
      (fun h=>split_anti_to_matching G A B h hi hu0 (fun x hx hx' y _ hy'=>hcA x hx hx' y hy'))
    have hb' : MatchingOn G B := hcb.elim id
      (fun h=>split_anti_to_matching G B A h (by simpa [Set.inter_comm] using hi) hw0 (fun x hx hx' y _ hy'=>hcB x hx hx' y hy'))
    exact Or.inl (union_matching_cross G A B ha' hb' hcA hcB)

end ConnectedTriple

#print axioms ConnectedTriple.split_anti_to_matching
#print axioms ConnectedTriple.split_matching_to_anti
#print axioms ConnectedTriple.union_matching_cross
#print axioms ConnectedTriple.union_anti_cross
#print axioms ConnectedTriple.overlapping_admissible_union
