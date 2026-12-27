import Binary

/-! One real Lipschitz function realizing the binary data at every depth. -/
noncomputable section
namespace Separated

private theorem extend_one (n : ℕ) (x : Leaf n) :
    ∃ y : Leaf (n+1), loc (n+1) y = loc n x ∧ val (n+1) y = val n x := by
  induction n with
  | zero => exact ⟨(false, ()), by norm_num [loc, bit], by norm_num [val, bit]⟩
  | succ n ih =>
    obtain ⟨b,x⟩ := x
    obtain ⟨y,h₁,h₂⟩ := ih x
    exact ⟨(b,y), by rw [loc, loc, h₁], by rw [val, val, h₂]⟩

private theorem pad_to (n m : ℕ) (h : n ≤ m) (x : Leaf n) :
    ∃ y : Leaf m, loc m y = loc n x ∧ val m y = val n x := by
  induction h with
  | refl => exact ⟨x,rfl,rfl⟩
  | @step m _ ih =>
    obtain ⟨y,h₁,h₂⟩ := ih
    obtain ⟨z,h₃,h₄⟩ := extend_one m y
    exact ⟨z,h₃.trans h₁,h₄.trans h₂⟩

private theorem lip_one_level (n : ℕ) (x y : Leaf n) :
    |val n x / 2 - val n y / 2| ≤ |loc n x - loc n y| := by
  by_cases h : x = y
  · subst y
    simp
  have hp : 0 < |loc n x - loc n y| := lt_of_lt_of_le (by positivity) (sep n x y h)
  have hs := lip n x y
  rw [slope, abs_div, div_le_iff₀ hp] at hs
  rw [← sub_div, abs_div, abs_of_pos (by norm_num : (0 : ℝ) < 2)]
  linarith

private theorem lip_all_levels (n m : ℕ) (x : Leaf n) (y : Leaf m) :
    |val n x / 2 - val m y / 2| ≤ |loc n x - loc m y| := by
  obtain ⟨x',h₁,h₂⟩ := pad_to n (max n m) (le_max_left _ _) x
  obtain ⟨y',h₃,h₄⟩ := pad_to m (max n m) (le_max_right _ _) y
  rw [← h₁, ← h₂, ← h₃, ← h₄]
  exact lip_one_level _ x' y'

private theorem lip_exterior (n : ℕ) (x : Leaf n) (t : ℝ) (ht : 1/2 ≤ |t|) :
    |val n x / 2 - 0| ≤ |loc n x - t| := by
  obtain ⟨h₁,h₂⟩ := size n x
  have ha := abs_add_le (t - loc n x) (loc n x)
  rw [sub_add_cancel, abs_sub_comm t] at ha
  rw [sub_zero, abs_div, abs_of_pos (by norm_num : (0 : ℝ) < 2)]
  linarith

/-- The relation of prescribed locations and ordinates, including exterior zeros. -/
private def datum (t v : ℝ) : Prop :=
  (∃ n : ℕ, ∃ x : Leaf n, t = loc n x ∧ v = val n x / 2) ∨
  (1/2 ≤ |t| ∧ v = 0)

private theorem datum_lip {s t a b : ℝ} (ha : datum s a) (hb : datum t b) :
    |a-b| ≤ |s-t| := by
  rcases ha with ⟨n,x,rfl,rfl⟩ | ⟨hs,rfl⟩ <;>
    rcases hb with ⟨m,y,rfl,rfl⟩ | ⟨ht,rfl⟩
  · exact lip_all_levels n m x y
  · exact lip_exterior n x t ht
  · rw [abs_sub_comm, abs_sub_comm s]
    exact lip_exterior m y s hs
  · simp

private def cones (u : ℝ) : Set ℝ :=
  {z | ∃ t v : ℝ, datum t v ∧ z = v + |u-t|}

private theorem cones_nonempty (u : ℝ) : (cones u).Nonempty :=
  ⟨0 + |u - 1|, 1, 0, Or.inr ⟨by norm_num, rfl⟩, rfl⟩

private theorem cones_bdd (u : ℝ) : BddBelow (cones u) := by
  refine ⟨-1, ?_⟩
  rintro _ ⟨t,v,h,rfl⟩
  have hv : -1 ≤ v := by
    rcases h with ⟨n,x,rfl,rfl⟩ | ⟨_,rfl⟩
    · linarith [(abs_le.mp (size n x).2).1]
    · norm_num
  exact hv.trans (le_add_of_nonneg_right (abs_nonneg _))

private def extension (u : ℝ) := sInf (cones u)

private theorem extension_le (u t v : ℝ) (h : datum t v) :
    extension u ≤ v + |u-t| :=
  csInf_le (cones_bdd u) ⟨t,v,h,rfl⟩

private theorem extension_at (u a : ℝ) (ha : datum u a) : extension u = a := by
  apply le_antisymm
  · simpa using extension_le u u a ha
  · apply le_csInf (cones_nonempty u)
    rintro _ ⟨t,v,h,rfl⟩
    linarith [(le_abs_self (a-v)).trans (datum_lip ha h)]

private theorem extension_diff_le (u w : ℝ) :
    extension u - extension w ≤ |u-w| := by
  have h : extension u - |u-w| ≤ extension w := by
    apply le_csInf (cones_nonempty w)
    rintro _ ⟨t,v,hv,rfl⟩
    have htri := abs_add_le (u-w) (w-t)
    rw [sub_add_sub_cancel] at htri
    linarith [extension_le u t v hv]
  linarith

theorem scalar_extension : ∃ f : ℝ → ℝ,
    (∀ u v : ℝ, |f u - f v| ≤ |u-v|) ∧
    (∀ x : ℝ, 1/2 ≤ |x| → f x = 0) ∧
    (∀ n : ℕ, ∀ x : Leaf n, f (loc n x) = val n x / 2) := by
  refine ⟨extension, ?_, ?_, ?_⟩
  · intro u v
    rw [abs_le]
    have hv := extension_diff_le v u
    rw [abs_sub_comm v] at hv
    exact ⟨by linarith, extension_diff_le u v⟩
  · intro x hx
    exact extension_at _ _ (Or.inr ⟨hx,rfl⟩)
  · intro n x
    exact extension_at _ _ (Or.inl ⟨n,x,rfl,rfl⟩)

#print axioms scalar_extension

end Separated
