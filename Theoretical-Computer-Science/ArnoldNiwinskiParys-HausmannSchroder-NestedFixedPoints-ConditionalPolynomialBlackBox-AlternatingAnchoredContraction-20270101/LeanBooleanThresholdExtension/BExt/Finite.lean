import Mathlib.Data.Finset.Max
import Mathlib.Tactic
namespace BExt
noncomputable section
open Classical
variable {I : Type*} [Fintype I]
def Box (x : I→ℝ) : Prop := ∀ i,0≤x i ∧ x i≤1
def threshold (x : I→ℝ) (t : ℝ) : Finset I := Finset.univ.filter fun i=>t≤x i
def queries (x : I→ℝ) : Finset ℝ := insert 1 (Finset.univ.image x)
def masks (x : I→ℝ) : Finset (Finset I) := (queries x).image (threshold x)
def Positives (f : Finset I→Bool) (x : I→ℝ) : Finset ℝ :=
  insert 0 ((queries x).filter fun t=>f (threshold x t)=true)
def extension (f : Finset I→Bool) (x : I→ℝ) : ℝ :=
  (Positives f x).sup' ⟨0,Finset.mem_insert_self _ _⟩ id
def IsMonotone (f : Finset I→Bool) : Prop := ∀ S T,S⊆T→f S=true→f T=true
theorem threshold_mem (x : I→ℝ) (t : ℝ) (i : I) : i∈threshold x t ↔ t≤x i := by
  simp [threshold]
theorem threshold_antitone (x : I→ℝ) {s t : ℝ} (h : s≤t) : threshold x t ⊆ threshold x s := by
  intro i hi
  exact (threshold_mem x s i).2 (h.trans ((threshold_mem x t i).1 hi))
theorem threshold_compare {x y : I→ℝ} {s t e : ℝ} (hxy : ∀ i,x i≤y i+e) (hst : s≤t-e) :
    threshold x t ⊆ threshold y s := by
  intro i hi
  have hh := (threshold_mem x t i).1 hi
  exact (threshold_mem y s i).2 (by linarith [hxy i])
theorem query_bounds {x : I→ℝ} (hx : Box x) {t : ℝ} (ht : t∈queries x) : 0≤t∧t≤1 := by
  rcases Finset.mem_insert.mp ht with rfl|ht
  · norm_num
  · obtain ⟨i,_,rfl⟩ := Finset.mem_image.mp ht
    exact hx i
theorem extension_bounds (f : Finset I→Bool) {x : I→ℝ} (hx : Box x) :
    0≤extension f x ∧ extension f x≤1 := by
  unfold extension
  constructor
  · exact Finset.le_sup' id (Finset.mem_insert_self 0 _)
  · apply Finset.sup'_le
    intro t ht
    rcases Finset.mem_insert.mp ht with rfl|ht
    · norm_num
    · exact (query_bounds hx (Finset.mem_filter.mp ht).1).2
theorem extension_mem (f : Finset I→Bool) (x : I→ℝ) : extension f x ∈ Positives f x := by
  obtain ⟨t,ht,he⟩ := Finset.exists_mem_eq_sup' (show (Positives f x).Nonempty from ⟨0,Finset.mem_insert_self _ _⟩) id
  change extension f x=t at he
  rwa [he]
theorem positive_witness {f : Finset I→Bool} {x : I→ℝ} (h : 0<extension f x) :
    extension f x∈queries x ∧ f (threshold x (extension f x))=true := by
  have hm := extension_mem f x
  rcases Finset.mem_insert.mp hm with he|he
  · linarith
  · exact Finset.mem_filter.mp he
theorem query_le_extension {f : Finset I→Bool} {x : I→ℝ} {t : ℝ}
    (ht : t∈queries x) (hf : f (threshold x t)=true) : t≤extension f x :=
  Finset.le_sup' id (Finset.mem_insert_of_mem (Finset.mem_filter.mpr ⟨ht,hf⟩))
/-- Every threshold has a representative among the coordinate-value breakpoints plus 1. -/
theorem threshold_representative (x : I→ℝ) {t : ℝ} (ht : t≤1) :
    ∃ u∈queries x, t≤u ∧ threshold x t=threshold x u := by
  by_cases h : (threshold x t).Nonempty
  · let S := (threshold x t).image x
    have hS : S.Nonempty := h.image x
    let u := S.min' hS
    have huS := Finset.min'_mem S hS
    obtain ⟨i,hi,he⟩ := Finset.mem_image.mp huS
    have hut : t≤u := by change t≤S.min' hS; rw [← he]; exact (threshold_mem x t i).1 hi
    have huQ : u∈queries x := Finset.mem_insert_of_mem (Finset.mem_image.mpr ⟨i,Finset.mem_univ i,he⟩)
    refine ⟨u,huQ,hut,Finset.Subset.antisymm ?_ (threshold_antitone x hut)⟩
    intro j hj
    exact (threshold_mem x u j).2 (Finset.min'_le S _ (Finset.mem_image.mpr ⟨j,hj,rfl⟩))
  · have h0 : threshold x t=∅ := Finset.not_nonempty_iff_eq_empty.mp h
    have h1 : threshold x 1=∅ := by
      apply Finset.eq_empty_of_forall_notMem
      intro i hi
      have := threshold_antitone x ht hi
      simp [h0] at this
    exact ⟨1,Finset.mem_insert_self _ _,ht,h0.trans h1.symm⟩
theorem arbitrary_threshold_le_extension {f : Finset I→Bool} {x : I→ℝ} {t : ℝ}
    (ht : t≤1) (hf : f (threshold x t)=true) : t≤extension f x := by
  obtain ⟨u,hu,hut,he⟩ := threshold_representative x ht
  exact hut.trans (query_le_extension hu (by rwa [← he]))
theorem extension_one_sided {f : Finset I→Bool} (hf : IsMonotone f)
    {x y : I→ℝ} (hx : Box x) (hy : Box y) {e : ℝ} (he : 0≤e) (hxy : ∀ i,x i≤y i+e) :
    extension f x≤extension f y+e := by
  by_cases h : extension f x≤e
  · linarith [(extension_bounds f hy).1]
  · have hpos : 0<extension f x := by linarith
    have hh := (positive_witness hpos).2
    have hsub := threshold_compare hxy (s:=extension f x-e) (t:=extension f x) le_rfl
    have hfy := hf _ _ hsub hh
    have hle := arbitrary_threshold_le_extension (show extension f x-e≤1 by linarith [(extension_bounds f hx).2]) hfy
    linarith
theorem extension_mono {f : Finset I→Bool} (hf : IsMonotone f)
    {x y : I→ℝ} (hx : Box x) (hy : Box y) (hxy : ∀ i,x i≤y i) : extension f x≤extension f y := by
  have h := extension_one_sided hf hx hy (e:=0) le_rfl (fun i=>by simpa using hxy i)
  simpa using h
theorem extension_nonexpansive {f : Finset I→Bool} (hf : IsMonotone f)
    {x y : I→ℝ} (hx : Box x) (hy : Box y) {e : ℝ} (he : 0≤e) (hxy : ∀ i,|x i-y i|≤e) :
    |extension f x-extension f y|≤e := by
  have h1 := extension_one_sided hf hx hy he (fun i=>by linarith [(abs_le.mp (hxy i)).2])
  have h2 := extension_one_sided hf hy hx he (fun i=>by linarith [(abs_le.mp (hxy i)).1])
  exact abs_le.mpr ⟨by linarith,by linarith⟩
/-- Original Boolean input and exact threshold agreement. -/
def indicator (S : Finset I) (i : I) : ℝ := if i∈S then 1 else 0
omit [Fintype I] in theorem indicator_box (S : Finset I) : Box (indicator S) := by
  intro i
  by_cases h : i∈S <;> simp [indicator,h]
theorem indicator_threshold (S : Finset I) {t : ℝ} (ht : 0<t) (ht' : t≤1) :
    threshold (indicator S) t=S := by
  ext i
  rw [threshold_mem]
  by_cases hi : i∈S
  · simp [indicator,hi,ht']
  · simp [indicator,hi,not_le_of_gt ht]
theorem extension_boolean {f : Finset I→Bool} (S : Finset I) :
    extension f (indicator S)=if f S then 1 else 0 := by
  have hb := extension_bounds f (indicator_box S)
  by_cases h : f S=true
  · simp [h]
    apply le_antisymm hb.2
    exact arbitrary_threshold_le_extension (t:=1) le_rfl (by rwa [indicator_threshold S zero_lt_one le_rfl])
  · simp [h]
    apply le_antisymm _ hb.1
    by_contra! hh
    have hf := (positive_witness hh).2
    rw [indicator_threshold S hh hb.2] at hf
    exact h hf
/-- Query masks form a single chain; evaluating all candidate masks requires at most N+1 calls. -/
theorem query_count (x : I→ℝ) : (queries x).card≤Fintype.card I+1 := by
  unfold queries
  exact (Finset.card_insert_le _ _).trans (Nat.add_le_add_right (by simpa using (Finset.card_image_le (s:=Finset.univ) (f:=x))) 1)
theorem mask_count (x : I→ℝ) : (masks x).card≤Fintype.card I+1 :=
  Finset.card_image_le.trans (query_count x)
theorem masks_chain (x : I→ℝ) {S T : Finset I} (hS : S∈masks x) (hT : T∈masks x) : S⊆T ∨ T⊆S := by
  obtain ⟨s,_,rfl⟩ := Finset.mem_image.mp hS
  obtain ⟨t,_,rfl⟩ := Finset.mem_image.mp hT
  rcases le_total s t with h|h
  · exact Or.inr (threshold_antitone x h)
  · exact Or.inl (threshold_antitone x h)
theorem extension_query_congr {f g : Finset I→Bool} (x : I→ℝ)
    (h : ∀ S∈masks x,f S=g S) : extension f x=extension g x := by
  have he : Positives f x=Positives g x := by
    unfold Positives
    congr 1
    apply Finset.filter_congr
    intro t ht
    rw [h _ (Finset.mem_image.mpr ⟨t,ht,rfl⟩)]
  unfold extension
  congr
theorem extension_grid {f : Finset I→Bool} {x : I→ℝ} {Q : ℕ}
    (hx : ∀ i,∃ z : ℤ,(Q:ℝ)*x i=z) : ∃ z : ℤ,(Q:ℝ)*extension f x=z := by
  have h := extension_mem f x
  rcases Finset.mem_insert.mp h with h|h
  · exact ⟨0,by rw [h,mul_zero]; simp⟩
  · rcases Finset.mem_insert.mp (Finset.mem_filter.mp h).1 with h|h
    · exact ⟨Q,by rw [h,mul_one]; simp⟩
    · obtain ⟨i,_,hi⟩ := Finset.mem_image.mp h
      rw [← hi]
      exact hx i
end
end BExt

#print axioms BExt.Box
#print axioms BExt.threshold
#print axioms BExt.queries
#print axioms BExt.masks
#print axioms BExt.Positives
#print axioms BExt.extension
#print axioms BExt.IsMonotone
#print axioms BExt.threshold_mem
#print axioms BExt.threshold_antitone
#print axioms BExt.threshold_compare
#print axioms BExt.query_bounds
#print axioms BExt.extension_bounds
#print axioms BExt.extension_mem
#print axioms BExt.positive_witness
#print axioms BExt.query_le_extension
#print axioms BExt.threshold_representative
#print axioms BExt.arbitrary_threshold_le_extension
#print axioms BExt.extension_one_sided
#print axioms BExt.extension_mono
#print axioms BExt.extension_nonexpansive
#print axioms BExt.indicator
#print axioms BExt.indicator_box
#print axioms BExt.indicator_threshold
#print axioms BExt.extension_boolean
#print axioms BExt.query_count
#print axioms BExt.mask_count
#print axioms BExt.masks_chain
#print axioms BExt.extension_query_congr
#print axioms BExt.extension_grid
