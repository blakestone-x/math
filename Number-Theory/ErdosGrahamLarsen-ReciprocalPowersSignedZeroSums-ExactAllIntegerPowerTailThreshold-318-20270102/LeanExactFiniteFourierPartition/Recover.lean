import Greedy
open scoped BigOperators
namespace Erdos318
variable {A : Type*} [DecidableEq A]
theorem weightSum_sdiff (w : A→ℝ) (s t : Finset A) :
    weightSum w (s\t)+weightSum w (s∩t)=weightSum w s := by
  unfold weightSum
  rw [←Finset.sum_union]
  · congr 1
    ext x
    simp
    tauto
  · apply Finset.disjoint_left.mpr
    intro x hx hy
    exact (Finset.mem_sdiff.mp hx).2 (Finset.mem_inter.mp hy).2
omit [DecidableEq A] in
theorem weightSum_pos {w : A→ℝ} (s : Finset A) (hpos : ∀ x∈s,0<w x) (hs : s.Nonempty) :
    0<weightSum w s := Finset.sum_pos hpos hs
theorem equal_weight_differences {w : A→ℝ} {s t : Finset A} (hpos : ∀ x∈s∪t,0<w x)
    (hne : s≠t) (hsum : weightSum w s=weightSum w t) :
    (s\t).Nonempty ∧ (t\s).Nonempty ∧ weightSum w (s\t)=weightSum w (t\s) := by
  have h1 := weightSum_sdiff w s t
  have h2 := weightSum_sdiff w t s
  rw [Finset.inter_comm] at h2
  have heq : weightSum w (s\t)=weightSum w (t\s) := by linarith
  have hne1 : (s\t).Nonempty ∨ (t\s).Nonempty := by
    by_contra! h
    apply hne
    ext x
    have h1 := h.1
    have h2 := h.2
    constructor <;> intro hx
    · by_contra hn
      have : x∈s\t := Finset.mem_sdiff.mpr ⟨hx,hn⟩
      simp [h1] at this
    · by_contra hn
      have : x∈t\s := Finset.mem_sdiff.mpr ⟨hx,hn⟩
      simp [h2] at this
  have hp : 0<weightSum w (s\t) := by
    rcases hne1 with hs|ht
    · exact weightSum_pos _ (fun x hx=>hpos x (Finset.mem_union_left _ (Finset.mem_sdiff.mp hx).1)) hs
    · rw [heq]
      exact weightSum_pos _ (fun x hx=>hpos x (Finset.mem_union_right _ (Finset.mem_sdiff.mp hx).1)) ht
  refine ⟨?_,?_,heq⟩
  · by_contra h
    simp [Finset.not_nonempty_iff_eq_empty.mp h,weightSum] at hp
  · by_contra h
    rw [heq] at hp
    simp [Finset.not_nonempty_iff_eq_empty.mp h,weightSum] at hp
theorem weightSum_union {w : A→ℝ} {s t : Finset A} (h : Disjoint s t) :
    weightSum w (s∪t)=weightSum w s+weightSum w t := Finset.sum_union h
theorem two_reservoir_solutions_partition {w : A→ℝ}
    {X Y S D V W : Finset A} (hpos : ∀ x∈X∪Y,0<w x) (hcover : S∪D⊆X∪Y)
    (hSD : Disjoint S D) (hV : V⊆D) (hW : W⊆D) (hne : V≠W)
    (hSV : weightSum w S+weightSum w V=weightSum w Y)
    (hSW : weightSum w S+weightSum w W=weightSum w Y) :
    ∃ U T : Finset A,U⊆X ∧ T⊆Y ∧ U.Nonempty ∧ T.Nonempty ∧ weightSum w U=weightSum w T := by
  have hv : Disjoint S V := hSD.mono_right hV
  have hw : Disjoint S W := hSD.mono_right hW
  have hd : S∪V≠S∪W := by
    intro h
    apply hne
    ext x
    have h1 : x∈V→x∉S := fun hx hs=>Finset.disjoint_left.mp hv hs hx
    have h2 : x∈W→x∉S := fun hx hs=>Finset.disjoint_left.mp hw hs hx
    constructor
    · intro hx
      have hx' : x∈S∪W := by rw [←h]; exact Finset.mem_union_right _ hx
      exact (Finset.mem_union.mp hx').resolve_left (h1 hx)
    · intro hx
      have hx' : x∈S∪V := by rw [h]; exact Finset.mem_union_right _ hx
      exact (Finset.mem_union.mp hx').resolve_left (h2 hx)
  have hex : ∃ R : Finset A,R⊆X∪Y ∧ R≠Y ∧ weightSum w R=weightSum w Y := by
    by_cases h : S∪V=Y
    · refine ⟨S∪W,?_,fun hh=>hd (h.trans hh.symm),?_⟩
      · intro x hx
        exact hcover (Finset.mem_union.mpr ((Finset.mem_union.mp hx).imp id (fun hx=>hW hx)))
      · rw [weightSum_union hw,hSW]
    · refine ⟨S∪V,?_,h,?_⟩
      · intro x hx
        exact hcover (Finset.mem_union.mpr ((Finset.mem_union.mp hx).imp id (fun hx=>hV hx)))
      · rw [weightSum_union hv,hSV]
  obtain ⟨R,hR,hneR,hsum⟩ := hex
  have hposR : ∀ x∈R∪Y,0<w x := by
    intro x hx
    rcases Finset.mem_union.mp hx with hx|hx
    · exact hpos x (hR hx)
    · exact hpos x (Finset.mem_union_right _ hx)
  have hh := equal_weight_differences hposR hneR hsum
  exact ⟨R\Y,Y\R,fun x hx=>(Finset.mem_union.mp (hR (Finset.mem_sdiff.mp hx).1)).resolve_right (Finset.mem_sdiff.mp hx).2,
    fun x hx=>(Finset.mem_sdiff.mp hx).1,hh.1,hh.2.1,hh.2.2⟩
end Erdos318

#print axioms Erdos318.weightSum_sdiff
#print axioms Erdos318.weightSum_pos
#print axioms Erdos318.equal_weight_differences
#print axioms Erdos318.weightSum_union
#print axioms Erdos318.two_reservoir_solutions_partition
