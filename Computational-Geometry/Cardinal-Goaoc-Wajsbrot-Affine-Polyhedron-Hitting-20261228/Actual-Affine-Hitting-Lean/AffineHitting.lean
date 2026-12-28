import Mathlib.Analysis.Convex.Hull
import Mathlib.Tactic
open Finset Set Classical
noncomputable section
namespace AffineHitting
set_option linter.unusedSectionVars false
def idx {N : ℕ} (i : Fin N) : ℝ := ((i.val+1 : ℕ) : ℝ)
def vertex {N : ℕ} (i : Fin N) : ℝ × ℝ := (idx i,(idx i)^2)
def slack {N : ℕ} (i : Fin N) (ω : ℝ × ℝ) : ℝ :=
  ω.2 - 2 * idx i * ω.1 + (idx i)^2
def domain (N : ℕ) : Set (ℝ × ℝ) :=
  {ω | 1 ≤ ω.1 ∧ ω.1 ≤ (N : ℝ) ∧
    ω.2 ≤ ((N:ℝ)+1)*ω.1-(N:ℝ) ∧
    ∀ j : ℕ, 1 ≤ j → j < N →
      (2*(j:ℝ)+1)*ω.1-(j:ℝ)*((j:ℝ)+1) ≤ ω.2}
theorem idx_bounds {N : ℕ} (i : Fin N) : 1 ≤ idx i ∧ idx i ≤ (N : ℝ) := by
  unfold idx
  exact_mod_cast (show 1 ≤ i.val+1 ∧ i.val+1 ≤ N from by omega)
theorem idx_injective {N : ℕ} : Function.Injective (idx : Fin N → ℝ) := by
  intro i j h
  apply Fin.ext
  unfold idx at h
  exact Nat.succ.inj (Nat.cast_injective h)
theorem slack_vertex {N : ℕ} (i j : Fin N) :
    slack i (vertex j) = (idx j-idx i)^2 := by
  unfold slack vertex
  ring
theorem vertex_in_domain {N : ℕ} (i : Fin N) : vertex i ∈ domain N := by
  have hi := idx_bounds i
  refine ⟨hi.1,hi.2,?_ ,?_⟩
  · change (idx i)^2 ≤ ((N:ℝ)+1)*idx i-(N:ℝ)
    nlinarith [mul_nonneg (sub_nonneg.mpr hi.1) (sub_nonneg.mpr hi.2)]
  · intro j hj hN
    change (2*(j:ℝ)+1)*idx i-(j:ℝ)*((j:ℝ)+1) ≤ (idx i)^2
    by_cases h : i.val+1 ≤ j
    · have h1 : idx i ≤ (j:ℝ) := by unfold idx; exact_mod_cast h
      have h2 : idx i ≤ (j:ℝ)+1 := by linarith
      nlinarith [mul_nonneg (sub_nonneg.mpr h1) (sub_nonneg.mpr h2)]
    · have h1 : (j:ℝ)+1 ≤ idx i := by
        unfold idx
        exact_mod_cast (show j+1 ≤ i.val+1 by omega)
      have h2 : (j:ℝ) ≤ idx i := by linarith
      nlinarith [mul_nonneg (sub_nonneg.mpr h1) (sub_nonneg.mpr h2)]
theorem slack_right {N : ℕ} (hN : 2 ≤ N) (i : Fin N) {ω : ℝ × ℝ}
    (hω : ω ∈ domain N) : ω.1 - idx i ≤ slack i ω := by
  obtain ⟨ht1,htN,_,hl⟩ := hω
  have hi := idx_bounds i
  by_cases h : i.val+1 < N
  · have h' := hl (i.val+1) (by omega) h
    change (2*idx i+1)*ω.1-idx i*(idx i+1) ≤ ω.2 at h'
    unfold slack
    nlinarith
  · have he : i.val+1 = N := by omega
    have hidx : idx i = (N:ℝ) := by simp [idx,he]
    have h' := hl i.val (by omega) i.isLt
    have he' : (i.val:ℝ) = idx i - 1 := by simp [idx]
    rw [he'] at h'
    unfold slack
    nlinarith
theorem slack_left {N : ℕ} (hN : 2 ≤ N) (i : Fin N) {ω : ℝ × ℝ}
    (hω : ω ∈ domain N) : idx i - ω.1 ≤ slack i ω := by
  obtain ⟨ht1,htN,_,hl⟩ := hω
  by_cases h : 1 ≤ i.val
  · have h' := hl i.val h i.isLt
    have he' : (i.val:ℝ) = idx i - 1 := by simp [idx]
    rw [he'] at h'
    unfold slack
    nlinarith
  · have he : i.val = 0 := by omega
    have hidx : idx i = 1 := by simp [idx,he]
    have h' := hl 1 (by omega) (by omega)
    norm_num at h'
    unfold slack
    rw [hidx]
    nlinarith
theorem slack_abs {N : ℕ} (hN : 2 ≤ N) (i : Fin N) {ω : ℝ × ℝ}
    (hω : ω ∈ domain N) : |ω.1 - idx i| ≤ slack i ω := by
  rw [abs_le]
  constructor
  · linarith [slack_left hN i hω]
  · exact slack_right hN i hω
theorem slack_nonnegative {N : ℕ} (hN : 2 ≤ N) (i : Fin N) {ω : ℝ × ℝ}
    (hω : ω ∈ domain N) : 0 ≤ slack i ω :=
  (abs_nonneg _).trans (slack_abs hN i hω)
theorem idx_gap {N : ℕ} {i j : Fin N} (h : i ≠ j) : 1 ≤ |idx i-idx j| := by
  by_cases hij : i.val < j.val
  · have hh : idx i + 1 ≤ idx j := by
      unfold idx
      exact_mod_cast (show i.val+1+1 ≤ j.val+1 by omega)
    rw [abs_of_nonpos (by linarith)]
    linarith
  · have hn : i.val ≠ j.val := fun he => h (Fin.ext he)
    have hh : idx j + 1 ≤ idx i := by
      unfold idx
      exact_mod_cast (show j.val+1+1 ≤ i.val+1 by omega)
    rw [abs_of_nonneg (by linarith)]
    linarith
theorem slack_pair_gap {N : ℕ} (hN : 2 ≤ N) {i j : Fin N} (h : i ≠ j)
    {ω : ℝ × ℝ} (hω : ω ∈ domain N) : 1 ≤ slack i ω + slack j ω := by
  have ha := slack_abs hN i hω
  have hb := slack_abs hN j hω
  have ht : |idx i-idx j| ≤ |ω.1-idx i| + |ω.1-idx j| := by
    rw [show idx i-idx j = -(ω.1-idx i)+(ω.1-idx j) by ring]
    simpa only [abs_neg] using abs_add_le (-(ω.1-idx i)) (ω.1-idx j)
  linarith [idx_gap h]
theorem slack_unique_small {N : ℕ} (hN : 2 ≤ N) {i j : Fin N} {ω : ℝ × ℝ}
    (hω : ω ∈ domain N) (hi : slack i ω < 1/2) (hj : slack j ω < 1/2) : i = j := by
  by_contra h
  linarith [slack_pair_gap hN h hω]


theorem domain_convex (N : ℕ) : Convex ℝ (domain N) := by
  intro x hx y hy a b ha hb hab
  obtain ⟨hx1,hx2,hx3,hx4⟩ := hx
  obtain ⟨hy1,hy2,hy3,hy4⟩ := hy
  change 1 ≤ a*x.1+b*y.1 ∧ a*x.1+b*y.1 ≤ (N:ℝ) ∧
    a*x.2+b*y.2 ≤ ((N:ℝ)+1)*(a*x.1+b*y.1)-(N:ℝ) ∧
    ∀ j : ℕ, 1 ≤ j → j < N →
      (2*(j:ℝ)+1)*(a*x.1+b*y.1)-(j:ℝ)*((j:ℝ)+1) ≤ a*x.2+b*y.2
  refine ⟨?_ ,?_ ,?_ ,?_⟩
  · nlinarith [mul_le_mul_of_nonneg_left hx1 ha,mul_le_mul_of_nonneg_left hy1 hb]
  · nlinarith [mul_le_mul_of_nonneg_left hx2 ha,mul_le_mul_of_nonneg_left hy2 hb]
  · calc
      _ ≤ a*(((N:ℝ)+1)*x.1-(N:ℝ)) +
          b*(((N:ℝ)+1)*y.1-(N:ℝ)) :=
        add_le_add (mul_le_mul_of_nonneg_left hx3 ha) (mul_le_mul_of_nonneg_left hy3 hb)
      _ = _ := by linear_combination -(N:ℝ) * hab
  · intro j hj hN
    calc
      _ = a*((2*(j:ℝ)+1)*x.1-(j:ℝ)*((j:ℝ)+1)) +
          b*((2*(j:ℝ)+1)*y.1-(j:ℝ)*((j:ℝ)+1)) := by
            linear_combination ((j:ℝ)*((j:ℝ)+1)) * hab
      _ ≤ _ := add_le_add (mul_le_mul_of_nonneg_left (hx4 j hj hN) ha)
        (mul_le_mul_of_nonneg_left (hy4 j hj hN) hb)
theorem hull_subset_domain (N : ℕ) :
    convexHull ℝ (Set.range (vertex : Fin N → ℝ × ℝ)) ⊆ domain N :=
  convexHull_min (by rintro x ⟨i,rfl⟩; exact vertex_in_domain i) (domain_convex N)

theorem adjacent_interval {N : ℕ} (hN : 2 ≤ N) {t : ℝ}
    (ht1 : 1 ≤ t) (htN : t ≤ (N:ℝ)) :
    ∃ j : ℕ, 1 ≤ j ∧ j < N ∧ (j:ℝ) ≤ t ∧ t ≤ (j:ℝ)+1 := by
  let j := ⌊t⌋₊
  have hl : (j:ℝ) ≤ t := Nat.floor_le (by linarith)
  have hu : t < (j:ℝ)+1 := Nat.lt_floor_add_one t
  have h1 : 1 ≤ j := by
    by_contra h
    have he : j = 0 := by omega
    rw [he] at hu
    norm_num at hu
    linarith
  by_cases hj : j < N
  · exact ⟨j,h1,hj,hl,hu.le⟩
  · have hj' : (N:ℝ) ≤ (j:ℝ) := by exact_mod_cast (show N ≤ j by omega)
    have he : t = (N:ℝ) := by linarith
    have hcast : ((N-1 : ℕ):ℝ) = (N:ℝ)-1 := by
      rw [Nat.cast_sub (by omega : 1 ≤ N)]; norm_num
    refine ⟨N-1,by omega,by omega,?_ ,?_⟩ <;> rw [hcast,he] <;> linarith
theorem vertex_mem_hull {N : ℕ} (i : Fin N) :
    vertex i ∈ convexHull ℝ (Set.range (vertex : Fin N → ℝ × ℝ)) :=
  subset_convexHull ℝ _ ⟨i,rfl⟩
theorem secant_lower_mem_hull {N j : ℕ} {t : ℝ}
    (hj1 : 1 ≤ j) (hjN : j < N) (htj : (j:ℝ) ≤ t) (htj1 : t ≤ (j:ℝ)+1) :
    (t,(2*(j:ℝ)+1)*t-(j:ℝ)*((j:ℝ)+1)) ∈
      convexHull ℝ (Set.range (vertex : Fin N → ℝ × ℝ)) := by
  let i : Fin N := ⟨j-1,by omega⟩
  let k : Fin N := ⟨j,by omega⟩
  have hi : idx i = (j:ℝ) := by
    change ((j-1+1 : ℕ):ℝ) = (j:ℝ)
    exact_mod_cast (show j-1+1 = j by omega)
  have hk : idx k = (j:ℝ)+1 := by simp [idx,k]
  have h := (convex_convexHull ℝ (Set.range (vertex : Fin N → ℝ × ℝ)))
    (vertex_mem_hull i) (vertex_mem_hull k)
    (a := ((j:ℝ)+1-t)) (b := (t-(j:ℝ))) (by linarith) (by linarith) (by ring)
  convert h using 1
  · apply Prod.ext <;> simp [vertex,hi,hk] <;> ring
theorem secant_upper_mem_hull {N : ℕ} (hN : 2 ≤ N) {t : ℝ}
    (ht1 : 1 ≤ t) (htN : t ≤ (N:ℝ)) :
    (t,((N:ℝ)+1)*t-(N:ℝ)) ∈
      convexHull ℝ (Set.range (vertex : Fin N → ℝ × ℝ)) := by
  let i : Fin N := ⟨0,by omega⟩
  let k : Fin N := ⟨N-1,by omega⟩
  have hi : idx i = 1 := by simp [idx,i]
  have hk : idx k = (N:ℝ) := by
    change ((N-1+1 : ℕ):ℝ) = (N:ℝ)
    exact_mod_cast (show N-1+1 = N by omega)
  have hn0 : (2:ℝ) ≤ N := by exact_mod_cast hN
  have hn : 0 < (N:ℝ)-1 := by linarith
  have hsum : ((N:ℝ)-t)/((N:ℝ)-1)+(t-1)/((N:ℝ)-1) = 1 := by
    field_simp
    ring
  have h := (convex_convexHull ℝ (Set.range (vertex : Fin N → ℝ × ℝ)))
    (vertex_mem_hull i) (vertex_mem_hull k)
    (a := ((N:ℝ)-t)/((N:ℝ)-1)) (b := (t-1)/((N:ℝ)-1))
    (div_nonneg (by linarith) hn.le) (div_nonneg (by linarith) hn.le) hsum
  convert h using 1
  · apply Prod.ext <;> simp [vertex,hi,hk] <;> field_simp <;> ring
theorem vertical_interpolation {C : Set (ℝ × ℝ)} (hC : Convex ℝ C)
    {t l u s : ℝ} (hl : (t,l) ∈ C) (hu : (t,u) ∈ C)
    (hls : l ≤ s) (hsu : s ≤ u) : (t,s) ∈ C := by
  by_cases he : l = u
  · have hs : s=l := by linarith
    simpa [hs] using hl
  · have hp : 0 < u-l := by linarith [lt_of_le_of_ne (hls.trans hsu) he]
    have hsum : (u-s)/(u-l)+(s-l)/(u-l) = 1 := by field_simp; ring
    have h := hC hl hu (a := (u-s)/(u-l)) (b := (s-l)/(u-l))
      (div_nonneg (by linarith) hp.le) (div_nonneg (by linarith) hp.le) hsum
    convert h using 1
    · apply Prod.ext <;> simp <;> field_simp <;> ring
theorem domain_equals_hull {N : ℕ} (hN : 2 ≤ N) :
    domain N = convexHull ℝ (Set.range (vertex : Fin N → ℝ × ℝ)) := by
  apply Set.Subset.antisymm _ (hull_subset_domain N)
  intro ω hω
  obtain ⟨t,s⟩ := ω
  obtain ⟨ht1,htN,hs,hl⟩ := hω
  obtain ⟨j,hj1,hjN,htj,htj1⟩ := adjacent_interval hN ht1 htN
  have hL := secant_lower_mem_hull hj1 hjN htj htj1
  have hU := secant_upper_mem_hull hN ht1 htN
  exact vertical_interpolation (convex_convexHull ℝ _) hL hU (hl j hj1 hjN) hs
section Family
variable {N d : ℕ} {Row : Fin N → Type*}
variable (a : ∀ i, Row i → (Fin d → ℝ)) (b : ∀ i, Row i → ℝ)
variable (B : Set (Fin d → ℝ)) (M : ℝ)
def evalRow (u x : Fin d → ℝ) : ℝ := ∑ k, u k * x k
def original (i : Fin N) : Set (Fin d → ℝ) :=
  {x | ∀ r : Row i, evalRow (a i r) x ≤ b i r}
def relaxed (ω : ℝ × ℝ) : Set (Fin d → ℝ) :=
  {x | x ∈ B ∧ ∀ i r, evalRow (a i r) x ≤ b i r + M * slack i ω}
theorem redundant_group (hM : 0 ≤ M) (hbound : ∀ i r x, x ∈ B →
    evalRow (a i r) x - b i r ≤ M/2) {ω : ℝ × ℝ} {i : Fin N}
    (hi : 1/2 ≤ slack i ω) {x : Fin d → ℝ} (hx : x ∈ B) (r : Row i) :
    evalRow (a i r) x ≤ b i r + M * slack i ω := by
  have h := hbound i r x hx
  nlinarith [mul_nonneg hM (sub_nonneg.mpr hi)]
theorem relaxed_vertex_subset (i : Fin N) :
    relaxed a b B M (vertex i) ⊆ original a b i := by
  intro x hx r
  have h := hx.2 i r
  rw [slack_vertex,sub_self,zero_pow (by norm_num),mul_zero,add_zero] at h
  exact h
theorem vertex_equal (hN : 2 ≤ N) (hM : 0 ≤ M)
    (hbox : ∀ i, original a b i ⊆ B)
    (hbound : ∀ i r x, x ∈ B → evalRow (a i r) x - b i r ≤ M/2)
    (i : Fin N) : relaxed a b B M (vertex i) = original a b i := by
  apply Set.Subset.antisymm (relaxed_vertex_subset a b B M i)
  intro x hx
  refine ⟨hbox i hx,?_⟩
  intro j r
  by_cases h : j = i
  · subst j
    simpa [slack_vertex] using hx r
  · have hs := slack_pair_gap hN h (vertex_in_domain i)
    rw [slack_vertex i i,sub_self,zero_pow (by norm_num),add_zero] at hs
    exact redundant_group a b B M hM hbound (by linarith) (hbox i hx) r
theorem domain_fiber_contains (hN : 2 ≤ N) (hM : 0 ≤ M)
    (hbox : ∀ i, original a b i ⊆ B)
    (hbound : ∀ i r x, x ∈ B → evalRow (a i r) x - b i r ≤ M/2)
    {ω : ℝ × ℝ} (hω : ω ∈ domain N) :
    ∃ i, original a b i ⊆ relaxed a b B M ω := by
  by_cases h : ∃ i : Fin N, slack i ω < 1/2
  · obtain ⟨i,hi⟩ := h
    refine ⟨i,fun x hx => ⟨hbox i hx,?_⟩⟩
    intro j r
    by_cases hji : j = i
    · subst j
      have hs := slack_nonnegative hN i hω
      have hh := hx r
      linarith [mul_nonneg hM hs]
    · have hj : 1/2 ≤ slack j ω := by
        by_contra hh
        exact hji (slack_unique_small hN hω (lt_of_not_ge hh) hi)
      exact redundant_group a b B M hM hbound hj (hbox i hx) r
  · let i : Fin N := ⟨0,by omega⟩
    refine ⟨i,fun x hx => ⟨hbox i hx,?_⟩⟩
    intro j r
    have hj : 1/2 ≤ slack j ω := le_of_not_gt (fun hj => h ⟨j,hj⟩)
    exact redundant_group a b B M hM hbound hj (hbox i hx) r
theorem domain_fiber_nonempty (hN : 2 ≤ N) (hM : 0 ≤ M)
    (hbox : ∀ i, original a b i ⊆ B)
    (hbound : ∀ i r x, x ∈ B → evalRow (a i r) x - b i r ≤ M/2)
    (hne : ∀ i, (original a b i).Nonempty)
    {ω : ℝ × ℝ} (hω : ω ∈ domain N) : (relaxed a b B M ω).Nonempty := by
  obtain ⟨i,hi⟩ := domain_fiber_contains a b B M hN hM hbox hbound hω
  exact (hne i).mono hi
def HitsOriginal (H : Set (Fin d → ℝ)) : Prop :=
  ∀ i, (H ∩ original a b i).Nonempty
def HitsContinuous (H : Set (Fin d → ℝ)) : Prop :=
  ∀ ω ∈ domain N, (H ∩ relaxed a b B M ω).Nonempty
theorem hitting_equivalence (hN : 2 ≤ N) (hM : 0 ≤ M)
    (hbox : ∀ i, original a b i ⊆ B)
    (hbound : ∀ i r x, x ∈ B → evalRow (a i r) x - b i r ≤ M/2)
    (H : Set (Fin d → ℝ)) :
    HitsOriginal a b H ↔ HitsContinuous a b B M H := by
  constructor
  · intro h ω hω
    obtain ⟨i,hi⟩ := domain_fiber_contains a b B M hN hM hbox hbound hω
    obtain ⟨x,hH,hQ⟩ := h i
    exact ⟨x,hH,hi hQ⟩
  · intro h i
    have he := h (vertex i) (vertex_in_domain i)
    rw [vertex_equal a b B M hN hM hbox hbound i] at he
    exact he
def originalCardinalities : Set ℕ :=
  {k | ∃ H : Finset (Fin d → ℝ), H.card = k ∧ HitsOriginal a b H}
def continuousCardinalities : Set ℕ :=
  {k | ∃ H : Finset (Fin d → ℝ), H.card = k ∧ HitsContinuous a b B M H}
theorem cardinality_set_equal (hN : 2 ≤ N) (hM : 0 ≤ M)
    (hbox : ∀ i, original a b i ⊆ B)
    (hbound : ∀ i r x, x ∈ B → evalRow (a i r) x - b i r ≤ M/2) :
    originalCardinalities a b = continuousCardinalities a b B M := by
  ext k
  simp only [originalCardinalities,continuousCardinalities,Set.mem_setOf_eq,
    hitting_equivalence a b B M hN hM hbox hbound]
theorem actual_finite_hitting (hne : ∀ i, (original a b i).Nonempty) :
    ∃ H : Finset (Fin d → ℝ), H.card ≤ N ∧ HitsOriginal a b H := by
  classical
  choose f hf using hne
  refine ⟨Finset.univ.image f,?_ ,?_⟩
  · exact Finset.card_image_le.trans_eq (by simp)
  · intro i
    exact ⟨f i,Finset.mem_image.mpr ⟨i,Finset.mem_univ _,rfl⟩,hf i⟩
theorem equal_actual_optimum (hN : 2 ≤ N) (hM : 0 ≤ M)
    (hbox : ∀ i, original a b i ⊆ B)
    (hbound : ∀ i r x, x ∈ B → evalRow (a i r) x - b i r ≤ M/2)
    (hne : ∀ i, (original a b i).Nonempty) :
    ∃ k : ℕ, k ≤ N ∧ IsLeast (originalCardinalities a b) k ∧
      IsLeast (continuousCardinalities a b B M) k := by
  obtain ⟨H,hcard,hH⟩ := actual_finite_hitting a b hne
  have hex : ∃ k, k ∈ originalCardinalities a b := ⟨H.card,H,rfl,hH⟩
  let k := Nat.find hex
  have hk : IsLeast (originalCardinalities a b) k :=
    ⟨Nat.find_spec hex,fun j hj => Nat.find_min' hex hj⟩
  exact ⟨k,(hk.2 ⟨H,rfl,hH⟩).trans hcard,hk,
    cardinality_set_equal a b B M hN hM hbox hbound ▸ hk⟩
end Family

section Box
variable {N d : ℕ} {Row : Fin N → Type*} [∀ i, Fintype (Row i)]
variable (a : ∀ i, Row i → Fin d → ℝ) (b : ∀ i, Row i → ℝ)
variable (lo hi : Fin d → ℝ)
def box : Set (Fin d → ℝ) := {x | ∀ k, lo k ≤ x k ∧ x k ≤ hi k}
def rowBound (i : Fin N) (r : Row i) : ℝ :=
  (∑ k, |a i r k| * max |lo k| |hi k|) + |b i r|
def bigM : ℝ := 2 * ∑ i, ∑ r : Row i, rowBound a b lo hi i r
theorem rowBound_nonneg (i : Fin N) (r : Row i) : 0 ≤ rowBound a b lo hi i r := by
  unfold rowBound
  exact add_nonneg (Finset.sum_nonneg (fun k _ =>
    mul_nonneg (abs_nonneg _) ((abs_nonneg _).trans (le_max_left _ _)))) (abs_nonneg _)
theorem bigM_nonneg : 0 ≤ bigM a b lo hi :=
  mul_nonneg (by norm_num) (Finset.sum_nonneg (fun i _ =>
    Finset.sum_nonneg (fun r _ => rowBound_nonneg a b lo hi i r)))
theorem box_abs (x : Fin d → ℝ) (hx : x ∈ box lo hi) (k : Fin d) :
    |x k| ≤ max |lo k| |hi k| := by
  rw [abs_le]
  constructor
  · have h := neg_abs_le (lo k)
    linarith [hx k,le_max_left |lo k| |hi k|]
  · linarith [hx k,le_abs_self (hi k),le_max_right |lo k| |hi k|]
theorem rowBound_valid (i : Fin N) (r : Row i) (x : Fin d → ℝ) (hx : x ∈ box lo hi) :
    evalRow (a i r) x - b i r ≤ rowBound a b lo hi i r := by
  unfold evalRow rowBound
  have h : (∑ k, a i r k * x k) ≤ ∑ k, |a i r k| * max |lo k| |hi k| := by
    apply Finset.sum_le_sum
    intro k _
    calc
      _ ≤ |a i r k * x k| := le_abs_self _
      _ = |a i r k| * |x k| := abs_mul _ _
      _ ≤ _ := mul_le_mul_of_nonneg_left (box_abs lo hi x hx k) (abs_nonneg _)
  linarith [neg_abs_le (b i r)]
theorem bigM_valid (i : Fin N) (r : Row i) (x : Fin d → ℝ) (hx : x ∈ box lo hi) :
    evalRow (a i r) x - b i r ≤ bigM a b lo hi / 2 := by
  have h := rowBound_valid a b lo hi i r x hx
  have h1 : rowBound a b lo hi i r ≤ ∑ r' : Row i, rowBound a b lo hi i r' :=
    Finset.single_le_sum (fun r' _ => rowBound_nonneg a b lo hi i r') (Finset.mem_univ r)
  have h2 : (∑ r' : Row i, rowBound a b lo hi i r') ≤
      ∑ j, ∑ r' : Row j, rowBound a b lo hi j r' :=
    Finset.single_le_sum (f := fun j => ∑ r' : Row j, rowBound a b lo hi j r') (fun j _ => Finset.sum_nonneg
      (fun r' _ => rowBound_nonneg a b lo hi j r')) (Finset.mem_univ i)
  unfold bigM
  linarith
theorem explicit_box_hitting (hN : 2 ≤ N)
    (hbox : ∀ i, original a b i ⊆ box lo hi) (H : Set (Fin d → ℝ)) :
    HitsOriginal a b H ↔ HitsContinuous a b (box lo hi) (bigM a b lo hi) H :=
  hitting_equivalence a b (box lo hi) (bigM a b lo hi) hN
    (bigM_nonneg a b lo hi) hbox (bigM_valid a b lo hi) H
theorem explicit_box_optimum (hN : 2 ≤ N)
    (hbox : ∀ i, original a b i ⊆ box lo hi)
    (hne : ∀ i, (original a b i).Nonempty) :
    ∃ k : ℕ, k ≤ N ∧ IsLeast (originalCardinalities a b) k ∧
      IsLeast (continuousCardinalities a b (box lo hi) (bigM a b lo hi)) k :=
  equal_actual_optimum a b (box lo hi) (bigM a b lo hi) hN
    (bigM_nonneg a b lo hi) hbox (bigM_valid a b lo hi) hne
end Box

section Endpoint
def escapingFiber (t : ℝ) : Set (ℝ × ℝ) :=
  {p | p.2 ≤ 2*t ∧ t ≤ (1-t)*p.1+p.2}
def singleHitsInterval (t : ℝ) : Prop :=
  ∃ p : ℝ × ℝ, ∀ s ∈ Set.Icc (0:ℝ) t, p ∈ escapingFiber s
theorem escaping_nonempty {t : ℝ} (ht : 0 ≤ t) : (escapingFiber t).Nonempty := by
  refine ⟨(0,t),?_⟩
  change t ≤ 2*t ∧ t ≤ (1-t)*0+t
  constructor <;> linarith
theorem escaping_single_hit {t : ℝ} (h1 : t < 1) :
    singleHitsInterval t := by
  refine ⟨(t/(1-t),0),?_⟩
  intro s hs
  refine ⟨by change (0:ℝ) ≤ 2*s; linarith [hs.1],?_⟩
  change s ≤ (1-s)*(t/(1-t))+0
  rw [add_zero,← mul_div_assoc]
  exact (le_div_iff₀ (by linarith : 0 < 1-t)).mpr (by nlinarith [hs.2])
theorem escaping_no_terminal_hit : ¬ singleHitsInterval 1 := by
  rintro ⟨p,hp⟩
  have h0 := hp 0 (by norm_num)
  have h1 := hp 1 (by norm_num)
  change p.2 ≤ 2*0 ∧ 0 ≤ (1-0)*p.1+p.2 at h0
  change p.2 ≤ 2*1 ∧ 1 ≤ (1-1)*p.1+p.2 at h1
  linarith [h0.1,h1.2]
theorem escaping_intersection_iff {t : ℝ} (ht : t ∈ Set.Icc (0:ℝ) 1) :
    singleHitsInterval t ↔ t < 1 := by
  refine ⟨?_ ,escaping_single_hit⟩
  intro h
  by_contra hn
  have he : t=1 := by linarith [ht.2]
  exact escaping_no_terminal_hit (he ▸ h)
theorem escaping_frontier_set :
    {t : ℝ | t ∈ Set.Icc (0:ℝ) 1 ∧ singleHitsInterval t} = Set.Ico (0:ℝ) 1 := by
  ext t
  constructor
  · intro h
    exact ⟨h.1.1,(escaping_intersection_iff h.1).mp h.2⟩
  · intro h
    exact ⟨⟨h.1,h.2.le⟩,escaping_single_hit h.2⟩
theorem escaping_frontier_sup :
    sSup {t : ℝ | t ∈ Set.Icc (0:ℝ) 1 ∧ singleHitsInterval t} = 1 := by
  rw [escaping_frontier_set]
  exact csSup_Ico (by norm_num)
theorem escaping_coordinate_lower {t : ℝ} (h1 : t < 1)
    {p : ℝ × ℝ} (h0 : p ∈ escapingFiber 0) (hp : p ∈ escapingFiber t) :
    t/(1-t) ≤ p.1 := by
  apply (div_le_iff₀ (by linarith : 0 < 1-t)).mpr
  have hy := h0.1
  have hh := hp.2
  change p.2 ≤ 2*0 at hy
  change t ≤ (1-t)*p.1+p.2 at hh
  nlinarith
end Endpoint

section Rational
variable {N d : ℕ} {Row : Fin N → Type*} [∀ i, Fintype (Row i)]
variable (aq : ∀ i, Row i → Fin d → ℚ) (bq : ∀ i, Row i → ℚ)
variable (lq uq : Fin d → ℚ)
def rationalBigM : ℚ := 2 * ∑ i, ∑ r : Row i,
    ((∑ k, |aq i r k| * max |lq k| |uq k|)+|bq i r|)
theorem rationalBigM_cast :
    (rationalBigM aq bq lq uq : ℝ) =
      bigM (fun i r k => (aq i r k : ℝ)) (fun i r => (bq i r : ℝ))
        (fun k => (lq k : ℝ)) (fun k => (uq k : ℝ)) := by
  unfold rationalBigM bigM rowBound
  push_cast
  rfl
theorem rationalBigM_nonnegative : 0 ≤ rationalBigM aq bq lq uq := by
  have h := bigM_nonneg (fun i r k => (aq i r k : ℝ)) (fun i r => (bq i r : ℝ))
    (fun k => (lq k : ℝ)) (fun k => (uq k : ℝ))
  rw [← rationalBigM_cast] at h
  exact_mod_cast h
end Rational

section Cover
variable {I : Type*} [DecidableEq I] {d : ℕ}
def fitsHalfOpen (p : I → Fin d → ℝ) (S : Finset I) : Prop :=
  ∃ z : Fin d → ℝ, ∀ i ∈ S, ∀ k, z k ≤ p i k ∧ p i k < z k+1
def fitsClosed (p : I → Fin d → ℝ) (S : Finset I) : Prop :=
  ∃ z : Fin d → ℝ, ∀ i ∈ S, ∀ k, z k ≤ p i k ∧ p i k ≤ z k+1
theorem halfOpen_iff_diff (p : I → Fin d → ℝ) (S : Finset I) :
    fitsHalfOpen p S ↔ ∀ i ∈ S, ∀ j ∈ S, ∀ k, p i k-p j k < 1 := by
  constructor
  · rintro ⟨z,hz⟩ i hi j hj k
    linarith [(hz i hi k).2,(hz j hj k).1]
  · intro h
    by_cases he : S.Nonempty
    · have hm (k : Fin d) : ∃ j ∈ S, ∀ i ∈ S, p j k ≤ p i k :=
        Finset.exists_min_image S (fun i => p i k) he
      choose f hf hfmin using hm
      refine ⟨fun k => p (f k) k,?_⟩
      intro i hi k
      exact ⟨hfmin k i hi,by linarith [h i hi (f k) (hf k) k]⟩
    · exact ⟨0,fun i hi => (he ⟨i,hi⟩).elim⟩
theorem closed_iff_diff (p : I → Fin d → ℝ) (S : Finset I) :
    fitsClosed p S ↔ ∀ i ∈ S, ∀ j ∈ S, ∀ k, p i k-p j k ≤ 1 := by
  constructor
  · rintro ⟨z,hz⟩ i hi j hj k
    linarith [(hz i hi k).2,(hz j hj k).1]
  · intro h
    by_cases he : S.Nonempty
    · have hm (k : Fin d) : ∃ j ∈ S, ∀ i ∈ S, p j k ≤ p i k :=
        Finset.exists_min_image S (fun i => p i k) he
      choose f hf hfmin using hm
      refine ⟨fun k => p (f k) k,?_⟩
      intro i hi k
      exact ⟨hfmin k i hi,by linarith [h i hi (f k) (hf k) k]⟩
    · exact ⟨0,fun i hi => (he ⟨i,hi⟩).elim⟩
theorem grid_diff_iff (D : ℤ) (hD : 2 ≤ D) (a b : ℤ) :
    (a:ℝ)/(D:ℝ)-(b:ℝ)/(D:ℝ) < 1 ↔
      (a:ℝ)/((D:ℝ)-1)-(b:ℝ)/((D:ℝ)-1) ≤ 1 := by
  have hp : (0:ℝ) < D := by exact_mod_cast (show 0 < D by omega)
  have hp' : 0 < (D:ℝ)-1 := by
    have hD' : (2:ℝ) ≤ D := by exact_mod_cast hD
    linarith
  rw [← sub_div,← sub_div,div_lt_iff₀ hp,div_le_iff₀ hp',one_mul,one_mul]
  exact_mod_cast (show a-b < D ↔ a-b ≤ D-1 by omega)
theorem halfOpen_grid_to_closed (D : ℤ) (hD : 2 ≤ D)
    (g : I → Fin d → ℤ) (S : Finset I) :
    fitsHalfOpen (fun i k => (g i k:ℝ)/(D:ℝ)) S ↔
      fitsClosed (fun i k => (g i k:ℝ)/((D:ℝ)-1)) S := by
  rw [halfOpen_iff_diff,closed_iff_diff]
  constructor <;> intro h i hi j hj k
  · exact (grid_diff_iff D hD (g i k) (g j k)).mp (h i hi j hj k)
  · exact (grid_diff_iff D hD (g i k) (g j k)).mpr (h i hi j hj k)
def coverHalf (p : I → Fin d → ℝ) (T : Finset I) (k : ℕ) : Prop :=
  ∃ G : Fin k → Finset I, (∀ j, fitsHalfOpen p (G j)) ∧ ∀ i ∈ T, ∃ j, i ∈ G j
def coverClosed (p : I → Fin d → ℝ) (T : Finset I) (k : ℕ) : Prop :=
  ∃ G : Fin k → Finset I, (∀ j, fitsClosed p (G j)) ∧ ∀ i ∈ T, ∃ j, i ∈ G j
theorem exact_grid_cover_transfer (D : ℤ) (hD : 2 ≤ D) (g : I → Fin d → ℤ)
    (T : Finset I) (k : ℕ) :
    coverHalf (fun i j => (g i j:ℝ)/(D:ℝ)) T k ↔
      coverClosed (fun i j => (g i j:ℝ)/((D:ℝ)-1)) T k := by
  unfold coverHalf coverClosed
  simp only [halfOpen_grid_to_closed D hD g]

def cube (c : Fin d → ℝ) : Set (Fin d → ℝ) :=
  {x | ∀ j, |x j-c j| ≤ (1/2:ℝ)}
theorem cube_symmetric (x c : Fin d → ℝ) : x ∈ cube c ↔ c ∈ cube x := by
  simp only [cube,Set.mem_setOf_eq,abs_sub_comm]
theorem closed_cover_iff_centers (p : I → Fin d → ℝ) (T : Finset I) (k : ℕ) :
    coverClosed p T k ↔ ∃ z : Fin k → Fin d → ℝ,
      ∀ i ∈ T, ∃ j, p i ∈ cube (z j) := by
  constructor
  · rintro ⟨G,hG,hT⟩
    choose z hz using hG
    refine ⟨fun j c => z j c+1/2,?_⟩
    intro i hi
    obtain ⟨j,hij⟩ := hT i hi
    refine ⟨j,?_⟩
    intro c
    rw [abs_le]
    constructor <;> linarith [(hz j i hij c).1,(hz j i hij c).2]
  · rintro ⟨z,hz⟩
    classical
    let G (j : Fin k) := T.filter (fun i => p i ∈ cube (z j))
    refine ⟨G,?_ ,?_⟩
    · intro j
      refine ⟨fun c => z j c-1/2,?_⟩
      intro i hi c
      have h := (Finset.mem_filter.mp hi).2 c
      rw [abs_le] at h
      constructor <;> linarith [h.1,h.2]
    · intro i hi
      obtain ⟨j,hj⟩ := hz i hi
      exact ⟨j,Finset.mem_filter.mpr ⟨hi,hj⟩⟩
theorem grid_cover_to_piercing (D : ℤ) (hD : 2 ≤ D) (g : I → Fin d → ℤ)
    (T : Finset I) (k : ℕ) :
    coverHalf (fun i j => (g i j:ℝ)/(D:ℝ)) T k ↔
      ∃ z : Fin k → Fin d → ℝ,
        ∀ i ∈ T, ∃ j, z j ∈ cube (fun c => (g i c:ℝ)/((D:ℝ)-1)) := by
  rw [exact_grid_cover_transfer D hD g T k,closed_cover_iff_centers]
  constructor <;> rintro ⟨z,hz⟩ <;> refine ⟨z,?_⟩ <;> intro i hi
  · obtain ⟨j,hj⟩ := hz i hi
    exact ⟨j,(cube_symmetric _ _).mp hj⟩
  · obtain ⟨j,hj⟩ := hz i hi
    exact ⟨j,(cube_symmetric _ _).mp hj⟩
end Cover

section UnitCube
variable {N d : ℕ}
def cubeA (_i : Fin N) : (Fin d × Bool) → Fin d → ℝ :=
  fun r k => if k = r.1 then (if r.2 then 1 else -1) else 0
def cubeB (p : Fin N → Fin d → ℝ) (i : Fin N) (r : Fin d × Bool) : ℝ :=
  (if r.2 then p i r.1 else -p i r.1)+1/2
theorem cube_row_eval (i : Fin N) (r : Fin d × Bool) (x : Fin d → ℝ) :
    evalRow (cubeA i r) x = (if r.2 then x r.1 else -x r.1) := by
  unfold evalRow cubeA
  rw [Finset.sum_eq_single r.1]
  · cases r.2 <;> simp
  · intro j _ hj
    simp [hj]
  · simp
theorem cube_inequality_eq (p : Fin N → Fin d → ℝ) (i : Fin N) :
    original cubeA (cubeB p) i = cube (p i) := by
  ext x
  constructor
  · intro h j
    have h1 := h (j,true)
    have h2 := h (j,false)
    rw [cube_row_eval] at h1 h2
    simp only [if_true,Bool.false_eq_true,if_false,cubeB] at h1 h2
    rw [abs_le]
    constructor <;> linarith
  · rintro h ⟨j,r⟩
    have hc := h j
    rw [abs_le] at hc
    change evalRow (cubeA i (j,r)) x ≤ cubeB p i (j,r)
    rw [cube_row_eval]
    cases r <;> simp [cubeB] <;> linarith [hc.1,hc.2]
def cubeRadiusBox (p : Fin N → Fin d → ℝ) (k : Fin d) : ℝ :=
    1/2 + ∑ i, |p i k|
theorem cube_box (p : Fin N → Fin d → ℝ) (i : Fin N) :
    original cubeA (cubeB p) i ⊆
      box (fun c => -cubeRadiusBox p c) (cubeRadiusBox p) := by
  rw [cube_inequality_eq]
  intro x hx j
  have h := hx j
  have hsum : |p i j| ≤ ∑ i', |p i' j| :=
    Finset.single_le_sum (fun i' _ => abs_nonneg (p i' j)) (Finset.mem_univ i)
  rw [abs_le] at h
  change -cubeRadiusBox p j ≤ x j ∧ x j ≤ cubeRadiusBox p j
  unfold cubeRadiusBox
  constructor <;> linarith [h.1,h.2,neg_abs_le (p i j),le_abs_self (p i j)]
theorem cube_continuum_tuple_equiv (p : Fin N → Fin d → ℝ) (hN : 2 ≤ N) (k : ℕ)
    (z : Fin k → Fin d → ℝ) :
    (∀ i : Fin N, ∃ j, z j ∈ cube (p i)) ↔
      ∀ ω ∈ domain N, ∃ j, z j ∈ relaxed cubeA (cubeB p)
        (box (fun c => -cubeRadiusBox p c) (cubeRadiusBox p))
        (bigM cubeA (cubeB p) (fun c => -cubeRadiusBox p c) (cubeRadiusBox p)) ω := by
  have h := explicit_box_hitting cubeA (cubeB p) (fun c => -cubeRadiusBox p c)
    (cubeRadiusBox p) hN (cube_box p) (Set.range z)
  unfold HitsOriginal HitsContinuous at h
  constructor
  · intro hz
    have h' : ∀ i, (Set.range z ∩ original cubeA (cubeB p) i).Nonempty := by
      intro i
      obtain ⟨j,hj⟩ := hz i
      exact ⟨z j,⟨j,rfl⟩,(cube_inequality_eq p i).symm ▸ hj⟩
    intro ω hω
    obtain ⟨x,⟨j,rfl⟩,hx⟩ := h.mp h' ω hω
    exact ⟨j,hx⟩
  · intro hz
    have h' : ∀ ω ∈ domain N, (Set.range z ∩ relaxed cubeA (cubeB p)
        (box (fun c => -cubeRadiusBox p c) (cubeRadiusBox p))
        (bigM cubeA (cubeB p) (fun c => -cubeRadiusBox p c) (cubeRadiusBox p)) ω).Nonempty := by
      intro ω hω
      obtain ⟨j,hj⟩ := hz ω hω
      exact ⟨z j,⟨j,rfl⟩,hj⟩
    intro i
    obtain ⟨x,⟨j,rfl⟩,hx⟩ := h.mpr h' i
    exact ⟨j,cube_inequality_eq p i ▸ hx⟩
theorem actual_grid_to_continuous_cover (D : ℤ) (hD : 2 ≤ D) (g : Fin N → Fin d → ℤ)
    (hN : 2 ≤ N) (k : ℕ) :
    coverHalf (fun i j => (g i j:ℝ)/(D:ℝ)) Finset.univ k ↔
      ∃ z : Fin k → Fin d → ℝ, ∀ ω ∈ domain N, ∃ j,
        z j ∈ relaxed cubeA (cubeB (fun i c => (g i c:ℝ)/((D:ℝ)-1)))
          (box (fun c => -cubeRadiusBox (fun i c => (g i c:ℝ)/((D:ℝ)-1)) c)
            (cubeRadiusBox (fun i c => (g i c:ℝ)/((D:ℝ)-1))))
          (bigM cubeA (cubeB (fun i c => (g i c:ℝ)/((D:ℝ)-1)))
            (fun c => -cubeRadiusBox (fun i c => (g i c:ℝ)/((D:ℝ)-1)) c)
            (cubeRadiusBox (fun i c => (g i c:ℝ)/((D:ℝ)-1)))) ω := by
  rw [grid_cover_to_piercing D hD g Finset.univ k]
  simp only [Finset.mem_univ,forall_true_left]
  exact exists_congr (fun z => cube_continuum_tuple_equiv
    (fun i c => (g i c:ℝ)/((D:ℝ)-1)) hN k z)

theorem cube_fiber_contains_unit_cube (p : Fin N → Fin d → ℝ) (hN : 2 ≤ N)
    {ω : ℝ × ℝ} (hω : ω ∈ domain N) :
    ∃ i, cube (p i) ⊆ relaxed cubeA (cubeB p)
      (box (fun c => -cubeRadiusBox p c) (cubeRadiusBox p))
      (bigM cubeA (cubeB p) (fun c => -cubeRadiusBox p c) (cubeRadiusBox p)) ω := by
  obtain ⟨i,hi⟩ := domain_fiber_contains cubeA (cubeB p)
    (box (fun c => -cubeRadiusBox p c) (cubeRadiusBox p))
    (bigM cubeA (cubeB p) (fun c => -cubeRadiusBox p c) (cubeRadiusBox p))
    hN (bigM_nonneg _ _ _ _) (cube_box p) (bigM_valid _ _ _ _) hω
  exact ⟨i,cube_inequality_eq p i ▸ hi⟩
theorem cube_relaxed_rectangular (p : Fin N → Fin d → ℝ) (lo hi : Fin d → ℝ)
    (M : ℝ) (ω : ℝ × ℝ) (x : Fin d → ℝ) :
    x ∈ relaxed cubeA (cubeB p) (box lo hi) M ω ↔
      (∀ j, lo j ≤ x j ∧ x j ≤ hi j) ∧
      ∀ i j, p i j - 1/2 - M*slack i ω ≤ x j ∧
        x j ≤ p i j + 1/2 + M*slack i ω := by
  constructor
  · rintro ⟨hx,h⟩
    refine ⟨hx,?_⟩
    intro i j
    have h1 := h i (j,true)
    have h2 := h i (j,false)
    rw [cube_row_eval] at h1 h2
    simp [cubeB] at h1 h2
    constructor <;> linarith
  · rintro ⟨hx,h⟩
    refine ⟨hx,?_⟩
    intro i r
    rcases r with ⟨j,r⟩
    have hh := h i j
    rw [cube_row_eval]
    cases r <;> simp [cubeB] <;> linarith [hh.1,hh.2]
end UnitCube
end AffineHitting

#print axioms AffineHitting.idx_bounds
#print axioms AffineHitting.idx_injective
#print axioms AffineHitting.slack_vertex
#print axioms AffineHitting.vertex_in_domain
#print axioms AffineHitting.slack_right
#print axioms AffineHitting.slack_left
#print axioms AffineHitting.slack_abs
#print axioms AffineHitting.slack_nonnegative
#print axioms AffineHitting.idx_gap
#print axioms AffineHitting.slack_pair_gap
#print axioms AffineHitting.slack_unique_small
#print axioms AffineHitting.domain_convex
#print axioms AffineHitting.hull_subset_domain
#print axioms AffineHitting.adjacent_interval
#print axioms AffineHitting.vertex_mem_hull
#print axioms AffineHitting.secant_lower_mem_hull
#print axioms AffineHitting.secant_upper_mem_hull
#print axioms AffineHitting.vertical_interpolation
#print axioms AffineHitting.domain_equals_hull
#print axioms AffineHitting.redundant_group
#print axioms AffineHitting.relaxed_vertex_subset
#print axioms AffineHitting.vertex_equal
#print axioms AffineHitting.domain_fiber_contains
#print axioms AffineHitting.domain_fiber_nonempty
#print axioms AffineHitting.hitting_equivalence
#print axioms AffineHitting.cardinality_set_equal
#print axioms AffineHitting.actual_finite_hitting
#print axioms AffineHitting.equal_actual_optimum
#print axioms AffineHitting.rowBound_nonneg
#print axioms AffineHitting.bigM_nonneg
#print axioms AffineHitting.box_abs
#print axioms AffineHitting.rowBound_valid
#print axioms AffineHitting.bigM_valid
#print axioms AffineHitting.explicit_box_hitting
#print axioms AffineHitting.explicit_box_optimum
#print axioms AffineHitting.escaping_nonempty
#print axioms AffineHitting.escaping_single_hit
#print axioms AffineHitting.escaping_no_terminal_hit
#print axioms AffineHitting.escaping_intersection_iff
#print axioms AffineHitting.escaping_frontier_set
#print axioms AffineHitting.escaping_frontier_sup
#print axioms AffineHitting.escaping_coordinate_lower
#print axioms AffineHitting.rationalBigM_cast
#print axioms AffineHitting.rationalBigM_nonnegative
#print axioms AffineHitting.halfOpen_iff_diff
#print axioms AffineHitting.closed_iff_diff
#print axioms AffineHitting.grid_diff_iff
#print axioms AffineHitting.halfOpen_grid_to_closed
#print axioms AffineHitting.exact_grid_cover_transfer
#print axioms AffineHitting.cube_symmetric
#print axioms AffineHitting.closed_cover_iff_centers
#print axioms AffineHitting.grid_cover_to_piercing
#print axioms AffineHitting.cube_row_eval
#print axioms AffineHitting.cube_inequality_eq
#print axioms AffineHitting.cube_box
#print axioms AffineHitting.cube_continuum_tuple_equiv
#print axioms AffineHitting.actual_grid_to_continuous_cover
#print axioms AffineHitting.cube_fiber_contains_unit_cube
#print axioms AffineHitting.cube_relaxed_rectangular
