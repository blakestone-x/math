import K6Interval
namespace K6
open Set Classical
noncomputable section
variable {X : Type*} [TopologicalSpace X]

/-- Explicit finite complexity: closed generators, finite Boolean operations at fixed
depth, countable unions/intersections costing one level. -/
inductive Depth : ℕ → Set X → Prop
  | closed {s} : IsClosed s → Depth 0 s
  | compl {n s} : Depth n s → Depth n sᶜ
  | union {n s t} : Depth n s → Depth n t → Depth n (s∪t)
  | inter {n s t} : Depth n s → Depth n t → Depth n (s∩t)
  | countUnion {n} {s : ℕ → Set X} : (∀ i,Depth n (s i)) → Depth (n+1) (⋃ i,s i)
  | countInter {n} {s : ℕ → Set X} : (∀ i,Depth n (s i)) → Depth (n+1) (⋂ i,s i)
  | lift {n s} : Depth n s → Depth (n+1) s

theorem depth_open {s : Set X} (h : IsOpen s) : Depth 0 s := by
  simpa using (Depth.compl (Depth.closed h.isClosed_compl))

theorem depth_mono {n m : ℕ} {s : Set X} (h : n≤m) (hs : Depth n s) : Depth m s := by
  induction h with
  | refl => exact hs
  | step _ ih => exact Depth.lift ih

theorem depth_univ (n : ℕ) : Depth n (univ : Set X) := depth_mono (Nat.zero_le _) (Depth.closed isClosed_univ)
theorem depth_empty (n : ℕ) : Depth n (∅ : Set X) := depth_mono (Nat.zero_le _) (Depth.closed isClosed_empty)

theorem depth_union_countable {ι : Type*} [Countable ι] [Nonempty ι] {n : ℕ}
    {s : ι → Set X} (h : ∀ i, Depth n (s i)) : Depth (n+1) (⋃ i,s i) := by
  obtain ⟨f,hf⟩ := exists_surjective_nat ι
  have he : (⋃ j,s (f j))=(⋃ i,s i) := by
    ext x
    simp only [mem_iUnion]
    exact ⟨fun ⟨i,hi⟩ => ⟨f i,hi⟩,fun ⟨i,hi⟩ => by obtain ⟨j,rfl⟩ := hf i; exact ⟨j,hi⟩⟩
  rw [← he]
  exact Depth.countUnion (fun i => h (f i))

theorem depth_inter_countable {ι : Type*} [Countable ι] [Nonempty ι] {n : ℕ}
    {s : ι → Set X} (h : ∀ i, Depth n (s i)) : Depth (n+1) (⋂ i,s i) := by
  obtain ⟨f,hf⟩ := exists_surjective_nat ι
  have he : (⋂ j,s (f j))=(⋂ i,s i) := by
    ext x
    simp only [mem_iInter]
    exact ⟨fun hx i => by obtain ⟨j,rfl⟩ := hf i; exact hx j,fun hx j => hx (f j)⟩
  rw [← he]
  exact Depth.countInter (fun i => h (f i))

def CutDepth (n : ℕ) (f : X → ℝ) : Prop :=
  ∀ r : ℝ, Depth n {x | f x<r} ∧ Depth n {x | r<f x}

theorem cut_mono {n m : ℕ} {f : X → ℝ} (h : n≤m) (hf : CutDepth n f) : CutDepth m f :=
  fun r => ⟨depth_mono h (hf r).1, depth_mono h (hf r).2⟩

theorem cut_le {n : ℕ} {f : X → ℝ} (h : CutDepth n f) (r : ℝ) : Depth n {x | f x≤r} := by
  have H := Depth.compl (h r).2
  convert H using 1
  ext x
  simp [not_lt]

theorem cut_ge {n : ℕ} {f : X → ℝ} (h : CutDepth n f) (r : ℝ) : Depth n {x | r≤f x} := by
  have H := Depth.compl (h r).1
  convert H using 1
  ext x
  simp [not_lt]

theorem cut_const (n : ℕ) (r : ℝ) : CutDepth n (fun _ : X => r) := by
  intro q
  constructor
  · by_cases h:r<q
    · simpa [h] using (depth_univ (X:=X) n)
    · simpa [h] using (depth_empty (X:=X) n)
  · by_cases h:q<r
    · simpa [h] using (depth_univ (X:=X) n)
    · simpa [h] using (depth_empty (X:=X) n)

theorem compare_lt {n : ℕ} {f g : X → ℝ} (hf : CutDepth n f) (hg : CutDepth n g) :
    Depth (n+1) {x | f x<g x} := by
  have he : {x | f x<g x}=(⋃ r : ℚ,({x | f x<(r:ℝ)}∩{x | (r:ℝ)<g x})) := by
    ext x
    simp only [mem_setOf_eq,mem_iUnion,mem_inter_iff]
    exact ⟨exists_rat_btwn,fun ⟨_,h1,h2⟩ => h1.trans h2⟩
  rw [he]
  exact depth_union_countable (fun r => Depth.inter (hf _).1 (hg _).2)

theorem compare_eq {n : ℕ} {f g : X → ℝ} (hf : CutDepth n f) (hg : CutDepth n g) :
    Depth (n+1) {x | f x=g x} := by
  have H := Depth.compl (Depth.union (compare_lt hf hg) (compare_lt hg hf))
  convert H using 1
  ext x
  simp [not_lt,le_antisymm_iff,and_comm]

theorem cuts_iSup {n : ℕ} {f : ℕ → X → ℝ} (hf : ∀ i, CutDepth n (f i))
    (hb : ∀ x,BddAbove (range (fun i => f i x))) : CutDepth (n+2) (fun x => ⨆ i,f i x) := by
  intro r
  constructor
  · have he : {x | (⨆ i,f i x)<r}=(⋃ q : ℚ, if (q:ℝ)<r then (⋂ i,{x | f i x≤(q:ℝ)}) else ∅) := by
      ext x
      simp only [mem_setOf_eq,mem_iUnion]
      constructor
      · intro hx
        obtain ⟨q,hq,hr⟩ := exists_rat_btwn hx
        refine ⟨q,?_⟩
        simp only [hr,if_true,mem_iInter,mem_setOf_eq]
        exact fun i => (le_ciSup (hb x) i).trans hq.le
      · rintro ⟨q,hq⟩
        split at hq
        · rename_i hr
          exact (ciSup_le (fun i => mem_iInter.mp hq i)).trans_lt hr
        · exact False.elim hq
    rw [he]
    apply depth_union_countable
    intro q
    split
    · exact Depth.countInter (fun i => cut_le (hf i) _)
    · exact depth_empty _
  · have he : {x | r<(⨆ i,f i x)}=(⋃ i,{x | r<f i x}) := by
      ext x
      simp only [mem_setOf_eq,mem_iUnion]
      exact lt_ciSup_iff (hb x)
    rw [he]
    exact Depth.lift (Depth.countUnion (fun i => (hf i r).2))

theorem cuts_iInf {n : ℕ} {f : ℕ → X → ℝ} (hf : ∀ i, CutDepth n (f i))
    (hb : ∀ x,BddBelow (range (fun i => f i x))) : CutDepth (n+2) (fun x => ⨅ i,f i x) := by
  intro r
  constructor
  · have he : {x | (⨅ i,f i x)<r}=(⋃ i,{x | f i x<r}) := by
      ext x
      simp only [mem_setOf_eq,mem_iUnion]
      exact ciInf_lt_iff (hb x)
    rw [he]
    exact Depth.lift (Depth.countUnion (fun i => (hf i r).1))
  · have he : {x | r<(⨅ i,f i x)}=(⋃ q : ℚ, if r<(q:ℝ) then (⋂ i,{x | (q:ℝ)≤f i x}) else ∅) := by
      ext x
      simp only [mem_setOf_eq,mem_iUnion]
      constructor
      · intro hx
        obtain ⟨q,hq,hr⟩ := exists_rat_btwn hx
        refine ⟨q,?_⟩
        simp only [hq,if_true,mem_iInter,mem_setOf_eq]
        exact fun i => hr.le.trans (ciInf_le (hb x) i)
      · rintro ⟨q,hq⟩
        split at hq
        · rename_i hr
          exact hr.trans_le (le_ciInf (fun i => mem_iInter.mp hq i))
        · exact False.elim hq
    rw [he]
    apply depth_union_countable
    intro q
    split
    · exact Depth.countInter (fun i => cut_ge (hf i) _)
    · exact depth_empty _

theorem cut_piecewise {n : ℕ} {f g : X → ℝ} {A : Set X}
    (hf : CutDepth n f) (hg : CutDepth n g) (hA : Depth n A) :
    CutDepth n (fun x => if x∈A then f x else g x) := by
  intro r
  constructor
  · have he : {x | (if x∈A then f x else g x)<r}=(A∩{x | f x<r})∪(Aᶜ∩{x | g x<r}) := by
      ext x
      by_cases h:x∈A <;> simp [h]
    rw [he]
    exact Depth.union (Depth.inter hA (hf r).1) (Depth.inter (Depth.compl hA) (hg r).1)
  · have he : {x | r<(if x∈A then f x else g x)}=(A∩{x | r<f x})∪(Aᶜ∩{x | r<g x}) := by
      ext x
      by_cases h:x∈A <;> simp [h]
    rw [he]
    exact Depth.union (Depth.inter hA (hf r).2) (Depth.inter (Depth.compl hA) (hg r).2)
end
end K6

#print axioms K6.Depth
#print axioms K6.depth_open
#print axioms K6.depth_mono
#print axioms K6.depth_univ
#print axioms K6.depth_empty
#print axioms K6.depth_union_countable
#print axioms K6.depth_inter_countable
#print axioms K6.CutDepth
#print axioms K6.cut_mono
#print axioms K6.cut_le
#print axioms K6.cut_ge
#print axioms K6.cut_const
#print axioms K6.compare_lt
#print axioms K6.compare_eq
#print axioms K6.cuts_iSup
#print axioms K6.cuts_iInf
#print axioms K6.cut_piecewise
