import Mathlib.Tactic

namespace ThreeSpectrumFormal

variable {X : Type*} [LinearOrder X]

def initial (A : Set X) : Prop := ∀ ⦃x y⦄, x ≤ y → y ∈ A → x ∈ A

def interval (A : Set X) : Prop := ∀ ⦃x y z⦄, x ∈ A → z ∈ A → x ≤ y → y ≤ z → y ∈ A

noncomputable def stage (A B : Set X) (x : X) : ℕ := by
  classical
  exact (if x ∈ A then 0 else 1) + (if x ∈ B then 0 else 1)

omit [LinearOrder X] in
theorem stage_bound (A B : Set X) (x : X) : stage A B x ≤ 2 := by
  classical
  unfold stage
  split <;> split <;> decide

theorem stage_mono {A B : Set X} (hA : initial A) (hB : initial B)
    {x y : X} (h : x ≤ y) : stage A B x ≤ stage A B y := by
  classical
  unfold stage
  have ha : x ∉ A → y ∉ A := fun hx hy => hx (hA h hy)
  have hb : x ∉ B → y ∉ B := fun hx hy => hx (hB h hy)
  by_cases hxA : x ∈ A <;> by_cases hxB : x ∈ B <;>
  by_cases hyA : y ∈ A <;> by_cases hyB : y ∈ B <;>
  simp_all

theorem stage_equal_flags {A B : Set X} (hA : initial A) (hB : initial B)
    {x y : X} (h : x ≤ y) (he : stage A B x = stage A B y) :
    (x ∈ A ↔ y ∈ A) ∧ (x ∈ B ↔ y ∈ B) := by
  classical
  unfold stage at he
  have ha : x ∉ A → y ∉ A := fun hx hy => hx (hA h hy)
  have hb : x ∉ B → y ∉ B := fun hx hy => hx (hB h hy)
  by_cases hxA : x ∈ A <;> by_cases hxB : x ∈ B <;>
  by_cases hyA : y ∈ A <;> by_cases hyB : y ∈ B <;>
  simp_all

def stratum (A B G : Set X) (j : ℕ) : Set X :=
  {x | x ∈ G ∧ stage A B x = j}

theorem stratum_interval {A B G : Set X}
    (hA : initial A) (hB : initial B)
    (hG : ∀ ⦃x y z⦄, x ∈ G → z ∈ G → x ≤ y → y ≤ z →
      (x ∈ A ↔ z ∈ A) → (x ∈ B ↔ z ∈ B) → y ∈ G)
    (j : ℕ) : interval (stratum A B G j) := by
  intro x y z hx hz hxy hyz
  have hs : stage A B x = stage A B z := hx.2.trans hz.2.symm
  have hf := stage_equal_flags hA hB (hxy.trans hyz) hs
  refine ⟨hG hx.1 hz.1 hxy hyz hf.1 hf.2, ?_⟩
  exact le_antisymm
    (hz.2 ▸ stage_mono hA hB hyz)
    (hx.2 ▸ stage_mono hA hB hxy)

theorem three_interval_cover {A B G : Set X}
    (hA : initial A) (hB : initial B)
    (hG : ∀ ⦃x y z⦄, x ∈ G → z ∈ G → x ≤ y → y ≤ z →
      (x ∈ A ↔ z ∈ A) → (x ∈ B ↔ z ∈ B) → y ∈ G) :
    ∃ C₀ C₁ C₂ : Set X, interval C₀ ∧ interval C₁ ∧ interval C₂ ∧
      G = C₀ ∪ C₁ ∪ C₂ := by
  refine ⟨stratum A B G 0, stratum A B G 1, stratum A B G 2,
    stratum_interval hA hB hG 0, stratum_interval hA hB hG 1,
    stratum_interval hA hB hG 2, ?_⟩
  ext x
  simp only [Set.mem_union, stratum, Set.mem_setOf_eq]
  constructor
  · intro hx
    have h := stage_bound A B x
    interval_cases stage A B x <;> aesop
  · tauto

theorem no_two_cover {G : Set X} {a b c d e : X}
    (hab : a ≤ b) (hbc : b ≤ c) (hcd : c ≤ d) (hde : d ≤ e)
    (ha : a ∈ G) (hc : c ∈ G) (he : e ∈ G)
    (hb : b ∉ G) (hd : d ∉ G) :
    ¬ ∃ A B : Set X, interval A ∧ interval B ∧ G = A ∪ B := by
  rintro ⟨A,B,hA,hB,rfl⟩
  rcases ha with ha|ha <;> rcases hc with hc|hc <;> rcases he with he|he
  all_goals first
    | exact hb (Or.inl (hA ha hc hab hbc))
    | exact hb (Or.inr (hB ha hc hab hbc))
    | exact hd (Or.inl (hA hc he hcd hde))
    | exact hd (Or.inr (hB hc he hcd hde))
    | exact hb (Or.inl (hA ha he hab (hbc.trans (hcd.trans hde))))
    | exact hb (Or.inr (hB ha he hab (hbc.trans (hcd.trans hde))))

theorem family_cutoffs {b l : ℝ}
    (hb : 1 < b) (hl : 1-1/b < l) (hl1 : l < 1) (hlb : l < b-1) :
    1 < (b-1)/l ∧ (b-1)/l < b ∧ b < 1/(1-l) := by
  have hb0 : 0 < b := by linarith
  have h1 : 1/b < 1 := (div_lt_one hb0).mpr hb
  have hl0 : 0 < l := by linarith
  have h2 : 1-l < 1/b := by linarith
  have h3 : b*(1-l) < 1 := by
    have hh := (lt_div_iff₀ hb0).mp h2
    linarith [mul_comm b (1-l)]
  refine ⟨(lt_div_iff₀ hl0).mpr (by simpa using hlb), ?_,
    (lt_div_iff₀ (sub_pos.mpr hl1)).mpr h3⟩
  apply (div_lt_iff₀ hl0).mpr
  linarith

def localSpectrum (b l : ℝ) : Set (WithTop ℝ) :=
  {p | (↑(1:ℝ) ≤ p ∧ p < ↑((b-1)/l)) ∨ ↑(1/(1-l)) < p}

def sharpSpectrum : Set (WithTop ℝ) :=
  localSpectrum 2 (3/4) ∩ localSpectrum 10 (19/20)

theorem sharp_exact :
    sharpSpectrum = Set.Ico (↑(1:ℝ)) (↑(4/3:ℝ)) ∪
      Set.Ioo (↑(4:ℝ)) (↑(180/19:ℝ)) ∪ Set.Ioi (↑(20:ℝ)) := by
  ext p
  simp only [sharpSpectrum, localSpectrum, Set.mem_inter_iff, Set.mem_setOf_eq,
    Set.mem_union, Set.mem_Ico, Set.mem_Ioo, Set.mem_Ioi]
  have h1 : (2-1:ℝ)/(3/4)=4/3 := by norm_num
  have h2 : (1:ℝ)/(1-3/4)=4 := by norm_num
  have h3 : (10-1:ℝ)/(19/20)=180/19 := by norm_num
  have h4 : (1:ℝ)/(1-19/20)=20 := by norm_num
  rw [h1,h2,h3,h4]
  have h14 : (↑(1:ℝ) : WithTop ℝ) < ↑(4/3:ℝ) := WithTop.coe_lt_coe.mpr (by norm_num)
  have h43 : (↑(4/3:ℝ) : WithTop ℝ) < ↑(4:ℝ) := WithTop.coe_lt_coe.mpr (by norm_num)
  have h4b : (↑(4:ℝ) : WithTop ℝ) < ↑(180/19:ℝ) := WithTop.coe_lt_coe.mpr (by norm_num)
  have hb20 : (↑(180/19:ℝ) : WithTop ℝ) < ↑(20:ℝ) := WithTop.coe_lt_coe.mpr (by norm_num)
  constructor
  · rintro ⟨h|h,k|k⟩
    · exact Or.inl (Or.inl h)
    · exact False.elim ((not_lt_of_ge (le_of_lt (h.2.trans (h43.trans (h4b.trans hb20))))) k)
    · exact Or.inl (Or.inr ⟨h,k.2⟩)
    · exact Or.inr k
  · rintro ((h|h)|h)
    · exact ⟨Or.inl h,Or.inl ⟨h.1,h.2.trans (h43.trans h4b)⟩⟩
    · exact ⟨Or.inr h.1,Or.inl ⟨le_of_lt ((h14.trans h43).trans h.1),h.2⟩⟩
    · exact ⟨Or.inr ((h4b.trans hb20).trans h),Or.inr h⟩

theorem sharp_not_two :
    ¬ ∃ A B : Set (WithTop ℝ), interval A ∧ interval B ∧ sharpSpectrum = A ∪ B := by
  apply no_two_cover (a := (↑(1:ℝ):WithTop ℝ)) (b := ↑(2:ℝ))
    (c := ↑(5:ℝ)) (d := ↑(10:ℝ)) (e := ↑(21:ℝ))
  all_goals first
    | exact WithTop.coe_le_coe.mpr (by norm_num)
    | rw [sharp_exact]; simp only [Set.mem_union, Set.mem_Ico, Set.mem_Ioo, Set.mem_Ioi, WithTop.coe_le_coe, WithTop.coe_lt_coe]; norm_num

#print axioms stage_bound
#print axioms stage_mono
#print axioms stage_equal_flags
#print axioms stratum_interval
#print axioms three_interval_cover
#print axioms no_two_cover
#print axioms family_cutoffs
#print axioms sharp_exact
#print axioms sharp_not_two
end ThreeSpectrumFormal
