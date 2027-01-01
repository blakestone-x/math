import Sorting.Closure
namespace Sorting
set_option linter.unusedSimpArgs false
variable {I : Type*} [DecidableEq I]
namespace Layer

theorem lowOut_eq_self (L : Layer I) (a : I) (h : L.lowLike a) : L.lowOut a=a := by simp [lowOut,h]
theorem highOut_eq_self (L : Layer I) (a : I) (h : L.highLike a) : L.highOut a=a := by simp [highOut,h]
theorem lowOut_paired (L : Layer I) (a : I) (h : L.mate a≠a) : L.mate (L.lowOut a)≠L.lowOut a := by
  unfold lowOut
  split
  · exact h
  · rw [L.inv];exact Ne.symm h
theorem highOut_paired (L : Layer I) (a : I) (h : L.mate a≠a) : L.mate (L.highOut a)≠L.highOut a := by
  unfold highOut
  split
  · exact h
  · rw [L.inv];exact Ne.symm h
theorem lowOut_low (L : Layer I) (a : I) (h : L.mate a≠a) : L.low (L.lowOut a)=true :=
  (L.lowOut_type a).resolve_left (L.lowOut_paired a h)
theorem highOut_high (L : Layer I) (a : I) (h : L.mate a≠a) : L.low (L.highOut a)=false :=
  (L.highOut_type a).resolve_left (L.highOut_paired a h)
theorem low_high_mate (L : Layer I) (a : I) (h : L.mate a≠a) : L.mate (L.lowOut a)=L.highOut a := by
  unfold lowOut highOut
  by_cases hl : L.low a=true
  · simp [lowLike,highLike,h,hl]
  · have hh := Bool.eq_false_of_not_eq_true hl
    simp [lowLike,highLike,h,hl,hh,L.inv a]
theorem low_high_distinct (L : Layer I) (a : I) (h : L.mate a≠a) : L.lowOut a≠L.highOut a := by
  rw [← L.low_high_mate a h]
  exact Ne.symm (L.lowOut_paired a h)
theorem block_reps (L : Layer I) (a x : I) : x∈L.block a ↔ x=L.lowOut a∨x=L.highOut a := by
  by_cases h : L.mate a=a
  · simp [mem_block,lowOut,highOut,lowLike,highLike,h]
  · by_cases hl : L.low a=true
    · simp [mem_block,lowOut,highOut,lowLike,highLike,h,hl]
    · have hh := Bool.eq_false_of_not_eq_true hl
      simp [mem_block,lowOut,highOut,lowLike,highLike,h,hl,hh,or_comm]
end Layer

theorem aligned_reps (F S : Layer I) {i j a b : I} (ha : aligned F S i j)
    (h₁ : a∈S.block i) (h₂ : b∈S.block j) : aligned F S a b := by
  have h₁' := S.block_same h₁
  have h₂' := S.block_same h₂
  refine ⟨?_,?_,?_⟩
  · rcases (S.mem_block i a).1 h₁ with rfl|rfl
    · exact ha.1
    · rw [S.inv];exact Ne.symm ha.1
  · rcases (S.mem_block j b).1 h₂ with rfl|rfl
    · exact ha.2.1
    · rw [S.inv];exact Ne.symm ha.2.1
  · rw [h₁',h₂'];exact ha.2.2

theorem aligned_arrow (F S : Layer I) {i j : I} (h : aligned F S i j) : arrow F S i j := by
  obtain ⟨b,hb,he⟩ := h.2.2 i ((S.mem_block i i).2 (Or.inl rfl))
  exact ⟨i,(S.mem_block i i).2 (Or.inl rfl),b,hb,he⟩

theorem aligned_no_reverse_arrow (F S : Layer I) {i j : I} (ha : aligned F S i j) :
    ¬arrow F S j i := by
  rintro ⟨a,ha',b,_,he⟩
  obtain ⟨c,_,he'⟩ := aligned_dest F S i j ha a ha'
  exact F.edge_no_chain he' he

theorem aligned_cross_imp (F S : Layer I) (hn : noRepeat F S) {i j a b : I}
    (ha : aligned F S i j) (h₁ : a∈S.block i) (h₂ : b∈S.block j) :
    strict F S a b ↔ ¬(a=S.highOut i ∧ b=S.lowOut j) := by
  have hrd := aligned_disjoint F S hn ha
  have hd := S.block_disjoint hrd
  have hne : a≠b := fun he => Set.disjoint_left.mp hd h₁ (he.symm ▸ h₂)
  have hdis : b∉S.block a := by rw [S.block_same h₁]; exact fun h => Set.disjoint_left.mp hd h h₂
  have hal := aligned_reps F S ha h₁ h₂
  have har := aligned_arrow F S hal
  have hse : ¬S.edge a b := fun h => hdis ((S.mem_block a b).2 (Or.inr h.1.symm))
  unfold strict
  rw [and_iff_right hne]
  rw [complete_local_rule F S hn a b hne]
  simp only [hse,false_or,hdis,not_false_eq_true,true_and,hal,har,and_true]
  have hA : S.lowLike a ↔ a=S.lowOut i := by
    constructor
    · intro h; exact ((S.lowOut_eq_self a h).symm.trans (S.lowOut_block h₁))
    · rintro rfl; exact S.lowOut_type i
  have hB : S.highLike b ↔ b=S.highOut j := by
    constructor
    · intro h; exact ((S.highOut_eq_self b h).symm.trans (S.highOut_block h₂))
    · rintro rfl; exact S.highOut_type j
  have hA' : ¬S.lowLike a ↔ a=S.highOut i := by
    rw [S.block_reps i a] at h₁
    have hh := S.low_high_distinct i ha.1
    rw [hA];rcases h₁ with rfl|rfl <;> simp [hh,hh.symm]
  have hB' : ¬S.highLike b ↔ b=S.lowOut j := by
    rw [S.block_reps j b] at h₂
    have hh := S.low_high_distinct j ha.2.1
    rw [hB];rcases h₂ with rfl|rfl <;> simp [hh,hh.symm]
  rw [←hA',←hB']
  by_cases hA0 : S.lowLike a <;> by_cases hB0 : S.highLike b <;> simp [hA0,hB0]

theorem aligned_reverse_no_imp (F S : Layer I) (hn : noRepeat F S) {i j a b : I}
    (ha : aligned F S i j) (h₁ : a∈S.block j) (h₂ : b∈S.block i) :
    ¬strict F S a b := by
  intro h
  have hrd := aligned_disjoint F S hn ha
  have hd := S.block_disjoint hrd
  have hdis : b∉S.block a := by rw [S.block_same h₁];exact fun h => Set.disjoint_left.mp hd h₂ h
  have har : ¬arrow F S a b := by
    unfold arrow
    rw [S.block_same h₁,S.block_same h₂]
    exact aligned_no_reverse_arrow F S ha
  have hal : ¬aligned F S a b := fun h => har (aligned_arrow F S h)
  have hs : ¬S.edge a b := fun h => hdis ((S.mem_block a b).2 (Or.inr h.1.symm))
  have hh := (complete_local_rule F S hn a b h.1).1 h.2
  simp [hs,hal,har] at hh

theorem same_block_strict_reps (F S : Layer I) (hn : noRepeat F S) {i a b : I}
    (hi : S.mate i≠i) (ha : a∈S.block i) (hb : b∈S.block i) :
    strict F S a b ↔ a=S.lowOut i∧b=S.highOut i := by
  constructor
  · intro h
    have he := (same_block F S hn a b h.1 (by rw [S.block_same ha]; exact hb)).1 h.2
    have hal : S.lowLike a := Or.inr he.2.2
    have hbh : S.highLike b := Or.inr (S.edge_high a b he)
    exact ⟨(S.lowOut_eq_self a hal).symm.trans (S.lowOut_block ha),
      (S.highOut_eq_self b hbh).symm.trans (S.highOut_block hb)⟩
  · rintro ⟨h₁,h₂⟩
    rw [h₁,h₂]
    have he : S.edge (S.lowOut i) (S.highOut i) := ⟨S.low_high_mate i hi,S.low_high_distinct i hi,S.lowOut_low i hi⟩
    exact ⟨he.2.1,fun b => S.run_admissible (F.run b) _ _ he⟩

def diamondFive (S : Layer I) (i j a b : I) : Prop :=
  (a=S.lowOut i ∧ b=S.highOut i) ∨ (a=S.lowOut j ∧ b=S.highOut j) ∨
  (a=S.lowOut i ∧ b=S.highOut j) ∨ (a=S.lowOut i ∧ b=S.lowOut j) ∨
  (a=S.highOut i ∧ b=S.highOut j)

theorem diamond_five_exact (F S : Layer I) (hn : noRepeat F S) {i j a b : I}
    (hal : aligned F S i j) (ha : a∈diamond S i j) (hb : b∈diamond S i j) :
    strict F S a b ↔ diamondFive S i j a b := by
  have hd := S.block_disjoint (aligned_disjoint F S hn hal)
  have hii := S.low_high_distinct i hal.1
  have hjj := S.low_high_distinct j hal.2.1
  have hcross (x y : I) (hx : x∈S.block i) (hy : y∈S.block j) : x≠y :=
    fun h => Set.disjoint_left.mp hd hx (h.symm ▸ hy)
  have h₁ := hcross _ _ (S.lowOut_mem i) (S.lowOut_mem j)
  have h₂ := hcross _ _ (S.lowOut_mem i) (S.highOut_mem j)
  have h₃ := hcross _ _ (S.highOut_mem i) (S.lowOut_mem j)
  have h₄ := hcross _ _ (S.highOut_mem i) (S.highOut_mem j)
  rcases ha with ha|ha <;> rcases hb with hb|hb
  · rw [same_block_strict_reps F S hn hal.1 ha hb]
    rw [S.block_reps i a] at ha
    rw [S.block_reps i b] at hb
    rcases ha with rfl|rfl <;> rcases hb with rfl|rfl <;> simp [diamondFive,hii,hii.symm,h₁,h₂,h₃,h₄]
  · rw [aligned_cross_imp F S hn hal ha hb]
    rw [S.block_reps i a] at ha
    rw [S.block_reps j b] at hb
    rcases ha with rfl|rfl <;> rcases hb with rfl|rfl <;> simp [diamondFive,hii,hii.symm,hjj,hjj.symm,h₁,h₂,h₃,h₄,h₁.symm,h₂.symm,h₃.symm,h₄.symm]
  · have hh := aligned_reverse_no_imp F S hn hal ha hb
    rw [S.block_reps j a] at ha
    rw [S.block_reps i b] at hb
    rcases ha with rfl|rfl <;> rcases hb with rfl|rfl <;> simp [diamondFive,hh,hii,hii.symm,hjj,hjj.symm,h₁,h₂,h₃,h₄,h₁.symm,h₂.symm,h₃.symm,h₄.symm]
  · rw [same_block_strict_reps F S hn hal.2.1 ha hb]
    rw [S.block_reps j a] at ha
    rw [S.block_reps j b] at hb
    rcases ha with rfl|rfl <;> rcases hb with rfl|rfl <;> simp [diamondFive,hjj,hjj.symm,h₁.symm,h₂.symm,h₃.symm,h₄.symm]
end Sorting

#print axioms Sorting.Layer.lowOut_eq_self
#print axioms Sorting.Layer.highOut_eq_self
#print axioms Sorting.Layer.lowOut_paired
#print axioms Sorting.Layer.highOut_paired
#print axioms Sorting.Layer.lowOut_low
#print axioms Sorting.Layer.highOut_high
#print axioms Sorting.Layer.low_high_mate
#print axioms Sorting.Layer.low_high_distinct
#print axioms Sorting.Layer.block_reps
#print axioms Sorting.aligned_reps
#print axioms Sorting.aligned_arrow
#print axioms Sorting.aligned_no_reverse_arrow
#print axioms Sorting.aligned_cross_imp
#print axioms Sorting.aligned_reverse_no_imp
#print axioms Sorting.same_block_strict_reps
#print axioms Sorting.diamondFive
#print axioms Sorting.diamond_five_exact
