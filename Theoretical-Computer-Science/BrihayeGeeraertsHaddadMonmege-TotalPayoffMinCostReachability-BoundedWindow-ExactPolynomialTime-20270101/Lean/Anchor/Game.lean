import Anchor.Recover
open scoped BigOperators
namespace Anchoring
noncomputable section
open Classical
variable {D : Type*} [Fintype D]
structure WeightedGame (D : Type*) where
  moves : D→Finset D
  nonempty_moves : ∀ i,(moves i).Nonempty
  isMax : D→Bool
  weight : D→D→ℤ
variable (g : WeightedGame D)
def core (x : D→ℝ) (i : D) : ℝ :=
  if g.isMax i then (g.moves i).sup' (g.nonempty_moves i) (fun j=>(g.weight i j:ℝ)+x j)
  else (g.moves i).inf' (g.nonempty_moves i) (fun j=>(g.weight i j:ℝ)+x j)
omit [Fintype D] in
theorem core_mono {x y : D→ℝ} (h : ∀ j,x j≤y j) (i : D) : core g x i≤core g y i := by
  unfold core
  split
  · apply Finset.sup'_le
    intro j hj
    exact (by linarith [h j] : (g.weight i j:ℝ)+x j≤(g.weight i j:ℝ)+y j).trans
      (Finset.le_sup' (fun j=>(g.weight i j:ℝ)+y j) hj)
  · apply Finset.le_inf'
    intro j hj
    exact (Finset.inf'_le (fun j=>(g.weight i j:ℝ)+x j) hj).trans (by linarith [h j])
omit [Fintype D] in
theorem core_shift (x : D→ℝ) (a : ℝ) (i : D) : core g (fun j=>x j+a) i=core g x i+a := by
  unfold core
  split
  · simp_rw [← add_assoc]
    exact (Finset.sup'_add _ _ _ _).symm
  · simp_rw [← add_assoc]
    obtain ⟨j,hj,he⟩ := Finset.exists_mem_eq_inf' (g.nonempty_moves i) (fun j=>(g.weight i j:ℝ)+x j)
    apply le_antisymm
    · rw [he]; exact Finset.inf'_le _ hj
    · apply Finset.le_inf'
      intro j hj
      linarith [Finset.inf'_le (fun j=>(g.weight i j:ℝ)+x j) hj]
theorem core_nonexpansive (x y : D→ℝ) : dist (core g x) (core g y)≤dist x y := by
  apply (dist_pi_le_iff dist_nonneg).2
  intro i
  rw [Real.dist_eq,abs_le]
  have hx : ∀ j,x j≤y j+dist x y := fun j=>by
    have h := (dist_pi_le_iff dist_nonneg).1 (show dist x y≤dist x y from le_rfl) j
    rw [Real.dist_eq] at h
    linarith [(abs_le.mp h).2]
  have hy : ∀ j,y j≤x j+dist x y := fun j=>by
    have h := (dist_pi_le_iff dist_nonneg).1 (show dist x y≤dist x y from le_rfl) j
    rw [Real.dist_eq] at h
    linarith [(abs_le.mp h).1]
  have h1 := core_mono g hx i
  have h2 := core_mono g hy i
  rw [core_shift] at h1 h2
  exact ⟨by linarith,by linarith⟩
omit [Fintype D] in
theorem core_grid {Q : ℕ} {x : D→ℝ} (hx : Grid Q x) : Grid Q (core g x) := by
  intro i
  unfold core
  split
  · obtain ⟨j,hj,he⟩ := Finset.exists_mem_eq_sup' (g.nonempty_moves i) (fun j=>(g.weight i j:ℝ)+x j)
    obtain ⟨z,hz⟩ := hx j
    refine ⟨(Q:ℤ)*g.weight i j+z,?_⟩
    rw [he,mul_add,hz]; push_cast; ring
  · obtain ⟨j,hj,he⟩ := Finset.exists_mem_eq_inf' (g.nonempty_moves i) (fun j=>(g.weight i j:ℝ)+x j)
    obtain ⟨z,hz⟩ := hx j
    refine ⟨(Q:ℤ)*g.weight i j+z,?_⟩
    rw [he,mul_add,hz]; push_cast; ring
def exitMin (Y X : D→ℝ) (i : D) := min (X i) (max 0 (Y i))
def inner (B : ℕ) (Y X : D→ℝ) : D→ℝ := clip B (core g (exitMin Y X))
omit [Fintype D] in
theorem exitMin_mono {Y X X' : D→ℝ} (h : ∀ i,X i≤X' i) (i : D) :
    exitMin Y X i≤exitMin Y X' i := min_le_min (h i) le_rfl
theorem exitMin_shift_le (a b d : ℝ) (hd : 0≤d) : min (a+d) b≤min a b+d := by
  rw [← min_add_add_right]
  exact min_le_min le_rfl (by linarith)
theorem exitMin_nonexpansive (Y X Z : D→ℝ) : dist (exitMin Y X) (exitMin Y Z)≤dist X Z := by
  apply (dist_pi_le_iff dist_nonneg).2
  intro i
  have h := (dist_pi_le_iff dist_nonneg).1 (show dist X Z≤dist X Z from le_rfl) i
  rw [Real.dist_eq,abs_le] at h ⊢
  have h1 : exitMin Y X i≤exitMin Y Z i+dist X Z := by
    exact (min_le_min (show X i≤Z i+dist X Z by linarith [h.2]) le_rfl).trans (exitMin_shift_le _ _ _ dist_nonneg)
  have h2 : exitMin Y Z i≤exitMin Y X i+dist X Z := by
    exact (min_le_min (show Z i≤X i+dist X Z by linarith [h.1]) le_rfl).trans (exitMin_shift_le _ _ _ dist_nonneg)
  exact ⟨by linarith,by linarith⟩
omit [Fintype D] in
theorem exitMin_grid {Q : ℕ} {Y X : D→ℝ} (hY : Grid Q Y) (hX : Grid Q X) : Grid Q (exitMin Y X) := by
  intro i
  unfold exitMin
  rcases le_total (X i) (max 0 (Y i)) with h|h
  · rw [min_eq_left h]; exact hX i
  · rw [min_eq_right h]
    rcases le_total 0 (Y i) with hY0|hY0
    · rw [max_eq_right hY0]; exact hY i
    · rw [max_eq_left hY0]; exact ⟨0,by simp⟩
omit [Fintype D] in
theorem clip_grid {B Q : ℕ} {X : D→ℝ} (hX : Grid Q X) : Grid Q (clip B X) := by
  intro i
  unfold clip
  rcases le_total (min (B:ℝ) (X i)) (-(B:ℝ)) with h|h
  · rw [max_eq_left h]; exact lower_grid B Q i
  · rw [max_eq_right h]
    rcases le_total (B:ℝ) (X i) with h|h
    · rw [min_eq_left h]; exact upper_grid B Q i
    · rw [min_eq_right h]; exact hX i
omit [Fintype D] in
theorem inner_maps_box (B : ℕ) (Y : D→ℝ) : MapsBox B (inner g B Y) :=
  fun _X _ => clip_box B _
omit [Fintype D] in
theorem inner_monotone (B : ℕ) (Y : D→ℝ) : MonotoneBox B (inner g B Y) := by
  intro X Z _ _ h
  exact clip_mono B (core_mono g (exitMin_mono h))
omit [Fintype D] in
theorem inner_grid {B Q : ℕ} {Y : D→ℝ} (hY : Grid Q Y) : MapsGrid B Q (inner g B Y) :=
  fun _X _ hX => clip_grid (core_grid g (exitMin_grid hY hX))
theorem inner_nonexpansive (B : ℕ) (Y : D→ℝ) : NonexpansiveBox B (inner g B Y) :=
  fun X Z _ _ => (clip_nonexpansive B _ _).trans ((core_nonexpansive g _ _).trans (exitMin_nonexpansive Y X Z))
end
end Anchoring

#print axioms Anchoring.WeightedGame
#print axioms Anchoring.core
#print axioms Anchoring.core_mono
#print axioms Anchoring.core_shift
#print axioms Anchoring.core_nonexpansive
#print axioms Anchoring.core_grid
#print axioms Anchoring.exitMin
#print axioms Anchoring.inner
#print axioms Anchoring.exitMin_mono
#print axioms Anchoring.exitMin_shift_le
#print axioms Anchoring.exitMin_nonexpansive
#print axioms Anchoring.exitMin_grid
#print axioms Anchoring.clip_grid
#print axioms Anchoring.inner_maps_box
#print axioms Anchoring.inner_monotone
#print axioms Anchoring.inner_grid
#print axioms Anchoring.inner_nonexpansive
