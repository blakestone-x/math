import Mathlib.Data.Real.Basic
import Mathlib.Data.Fintype.Card
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Group.Finset.Piecewise
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity

open scoped BigOperators
noncomputable section
attribute [local instance] Classical.propDecidable

namespace BezdekLitvak

/-- The actual unit L1 ball in R^N, expressed in finite coordinates. -/
def CrossBody {N : ℕ} (x : Fin N → ℝ) : Prop :=
  ∑ i : Fin N, |x i| ≤ 1

/-- Half-width of the actual coordinate planks. -/
noncomputable def threshold (N r : ℕ) : ℝ :=
  1 / ((N - r + 1 : ℕ) : ℝ)

/-- Membership in the closed coordinate plank i, not a black-box coverage premise. -/
def InPlank {N : ℕ} (r : ℕ) (i : Fin N) (x : Fin N → ℝ) : Prop :=
  |x i| ≤ threshold N r

noncomputable def coverCount {N : ℕ} (r : ℕ) (x : Fin N → ℝ) : ℕ := by
  classical exact (Finset.univ.filter fun i : Fin N => InPlank r i x).card

/-- Every coordinate projection of the actual L1 body is the entire interval [-1,1]. -/
theorem coordinate_bound {N : ℕ} {x : Fin N → ℝ}
    (hx : CrossBody x) (i : Fin N) : -1 ≤ x i ∧ x i ≤ 1 := by
  classical
  have h : |x i| ≤ ∑ j : Fin N, |x j| :=
    Finset.single_le_sum (fun j _ => abs_nonneg (x j)) (Finset.mem_univ i)
  exact abs_le.mp (h.trans hx)

theorem coordinate_attained {N : ℕ} (i : Fin N) (a : ℝ) (ha : |a| ≤ 1) :
    ∃ x : Fin N → ℝ, CrossBody x ∧ x i = a := by
  classical
  refine ⟨fun j => if j = i then a else 0, ?_, by simp⟩
  unfold CrossBody
  calc
    (∑ j : Fin N, |if j = i then a else 0|) =
        ∑ j : Fin N, if j = i then |a| else 0 := by
      apply Finset.sum_congr rfl
      intro j hj
      by_cases h : j = i <;> simp [h]
    _ = |a| := by simp
    _ ≤ 1 := ha

/-- Actual r-fold coverage: outside the closed plank is the strict inequality,
    so k=N-r+1 outside coordinates would force L1 norm >1. -/
theorem crosspolytope_actual_r_cover {N r : ℕ} (hr : 1 ≤ r) (hrN : r ≤ N)
    (x : Fin N → ℝ) (hx : CrossBody x) : r ≤ coverCount r x := by
  classical
  let k : ℕ := N - r + 1
  let t : ℝ := threshold N r
  let good : Finset (Fin N) := Finset.univ.filter fun i => |x i| ≤ t
  let bad : Finset (Fin N) := Finset.univ.filter fun i => t < |x i|
  have hk : 0 < k := by dsimp [k]; omega
  have ht : 0 < t := by
    change 0 < 1 / (k : ℝ)
    positivity
  have hkR : (k : ℝ) ≠ 0 := by positivity
  have hkt : (k : ℝ) * t = 1 := by
    change (k : ℝ) * (1 / (k : ℝ)) = 1
    field_simp
  have hu : good ∪ bad = Finset.univ := by
    ext i
    simp [good, bad, le_or_gt]
  have hd : Disjoint good bad := by
    apply Finset.disjoint_left.mpr
    intro i hi hj
    have h1 : |x i| ≤ t := (Finset.mem_filter.mp hi).2
    have h2 : t < |x i| := (Finset.mem_filter.mp hj).2
    linarith
  have hcards : good.card + bad.card = N := by
    rw [← Finset.card_union_of_disjoint hd, hu]
    simp
  change r ≤ good.card
  by_contra hnot
  have hbad : k ≤ bad.card := by dsimp [k]; omega
  have hne : bad.Nonempty := Finset.card_pos.mp (by omega)
  have hs : (∑ _i ∈ bad, t) < ∑ i ∈ bad, |x i| := by
    apply Finset.sum_lt_sum
    · intro i hi
      exact (Finset.mem_filter.mp hi).2.le
    · obtain ⟨i,hi⟩ := hne
      exact ⟨i,hi,(Finset.mem_filter.mp hi).2⟩
  have hbadR : (k : ℝ) ≤ (bad.card : ℝ) := by exact_mod_cast hbad
  have hm : 1 ≤ (bad.card : ℝ) * t := by
    rw [← hkt]
    exact mul_le_mul_of_nonneg_right hbadR ht.le
  have hs' : (bad.card : ℝ) * t < ∑ i ∈ bad, |x i| := by simpa using hs
  have hsle : ∑ i ∈ bad, |x i| ≤ ∑ i : Fin N, |x i| := by
    apply Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ _)
    intro i hi hj
    exact abs_nonneg _
  unfold CrossBody at hx
  linarith

/-- Normalized relative width of [-t,t] within the attained interval [-1,1]. -/
theorem relative_width_eq (t : ℝ) :
    (t - (-t)) / (1 - (-1)) = t := by ring

theorem crosspolytope_total_relative_width (N r : ℕ) :
    (∑ _i : Fin N, (threshold N r - (-threshold N r)) / (1 - (-1))) =
      (N : ℝ) / ((N - r + 1 : ℕ) : ℝ) := by
  simp only [relative_width_eq]
  simp [threshold, div_eq_mul_inv]

/-- Strict finite counterexample for every r >= 2 in dimension N > r. -/
theorem crosspolytope_cost_strict {N r : ℕ} (hr : 2 ≤ r) (hN : r < N) :
    (∑ _i : Fin N, (threshold N r - (-threshold N r)) / (1 - (-1))) < (r : ℝ) := by
  rw [crosspolytope_total_relative_width]
  have hk : (0 : ℝ) < ((N - r + 1 : ℕ) : ℝ) := by positivity
  apply (div_lt_iff₀ hk).mpr
  have hrR : (1 : ℝ) < (r : ℝ) := by exact_mod_cast (show 1 < r by omega)
  have hNR : (r : ℝ) < (N : ℝ) := by exact_mod_cast hN
  rw [Nat.cast_add, Nat.cast_sub (by omega : r ≤ N)]
  push_cast
  nlinarith [mul_pos (sub_pos.mpr hrR) (sub_pos.mpr hNR)]

/-- The literal highlighted double-cover case: the three coordinate planks on
    the three-dimensional octahedron cover twice and total exactly 3/2. -/
theorem octahedral_double_cover :
    (∀ x : Fin 3 → ℝ, CrossBody x → 2 ≤ coverCount 2 x) ∧
      (∑ _i : Fin 3, (threshold 3 2 - (-threshold 3 2)) / (1 - (-1))) = (3/2 : ℝ) := by
  constructor
  · intro x hx
    exact crosspolytope_actual_r_cover (by norm_num) (by norm_num) x hx
  · rw [crosspolytope_total_relative_width]
    norm_num

/-- Finite combinatorial averaging: if every k-subset carries weight >=1,
    the entire set has weight >= |s|/k. No positivity of individual weights needed. -/
theorem fixed_subset_average {ι : Type*} [DecidableEq ι] (k : ℕ) (hk : 0 < k)
    (w : ι → ℝ) (s : Finset ι) (hks : k ≤ s.card)
    (h : ∀ t : Finset ι, t ⊆ s → t.card = k → 1 ≤ ∑ i ∈ t, w i) :
    (s.card : ℝ) ≤ (k : ℝ) * ∑ i ∈ s, w i := by
  classical
  have aux : ∀ n : ℕ, ∀ s : Finset ι, s.card = n → k ≤ n →
      (∀ t : Finset ι, t ⊆ s → t.card = k → 1 ≤ ∑ i ∈ t, w i) →
      (s.card : ℝ) ≤ (k : ℝ) * ∑ i ∈ s, w i := by
    intro n
    induction n with
    | zero =>
      intro s hs hn hh
      omega
    | succ n ih =>
      intro s hs hn hh
      by_cases he : n + 1 = k
      · have hx : 1 ≤ ∑ i ∈ s, w i := hh s (fun _ hi => hi) (by omega)
        rw [hs]
        have hnk : (↑(n + 1) : ℝ) = (k : ℝ) := by exact_mod_cast he
        rw [hnk]
        simpa using mul_le_mul_of_nonneg_left hx (show (0:ℝ) ≤ k by positivity)
      · have hkn : k ≤ n := by omega
        have hnpos : 0 < (n : ℝ) := by exact_mod_cast (show 0 < n by omega)
        let W : ℝ := ∑ i ∈ s, w i
        have hper : ∀ i ∈ s, (n : ℝ) ≤
            (k : ℝ) * ∑ j ∈ s.erase i, w j := by
          intro i hi
          have hc : (s.erase i).card = n := by
            rw [Finset.card_erase_of_mem hi, hs]
            omega
          have hp := ih (s.erase i) hc hkn
            (fun t ht htc => hh t (ht.trans (Finset.erase_subset i s)) htc)
          simpa [hc] using hp
        have hsum := Finset.sum_le_sum hper
        have hL : (∑ _i ∈ s, (n : ℝ)) = (s.card : ℝ) * (n : ℝ) := by simp
        have hR : (∑ i ∈ s, (k : ℝ) * ∑ j ∈ s.erase i, w j) =
            (k : ℝ) * ((s.card : ℝ) * W - W) := by
          rw [← Finset.mul_sum]
          congr 1
          calc
            (∑ i ∈ s, ∑ j ∈ s.erase i, w j) = ∑ i ∈ s, (W - w i) := by
              apply Finset.sum_congr rfl
              intro i hi
              have hh' := Finset.sum_erase_add s w hi
              change (∑ j ∈ s.erase i, w j) + w i = W at hh'
              linarith
            _ = _ := by rw [Finset.sum_sub_distrib]; simp [W]
        rw [hL,hR,hs] at hsum
        push_cast at hsum
        rw [hs]
        push_cast
        change (n : ℝ) + 1 ≤ (k : ℝ) * W
        by_contra hfail
        have hstrict : 0 < (n : ℝ) + 1 - (k : ℝ) * W :=
          sub_pos.mpr (lt_of_not_ge hfail)
        nlinarith [mul_pos hnpos hstrict]
  exact aux s.card s rfl hks h

/-- In a real r-fold cover, every (N-r+1)-subfamily is an actual one-cover.
    This theorem has no Ball assumption. -/
theorem subfamily_is_cover {X : Type*} {N r : ℕ} (hr : 1 ≤ r) (hrN : r ≤ N)
    (p : Fin N → X → Prop)
    (hcover : ∀ x : X, r ≤ (Finset.univ.filter fun i : Fin N => p i x).card)
    (s : Finset (Fin N)) (hs : s.card = N - r + 1) :
    ∀ x : X, ∃ i ∈ s, p i x := by
  classical
  intro x
  by_contra hn
  let t : Finset (Fin N) := Finset.univ.filter fun i => p i x
  have ht : r ≤ t.card := hcover x
  have hd : Disjoint s t := by
    apply Finset.disjoint_left.mpr
    intro i hi hit
    exact hn ⟨i,hi,(Finset.mem_filter.mp hit).2⟩
  have hct : (s ∪ t).card ≤ N := by
    simpa using Finset.card_le_univ (s ∪ t)
  rw [Finset.card_union_of_disjoint hd] at hct
  omega

/-- Exact lower bound conditional ONLY on the credited classical one-cover
    theorem (Ball), represented as hBall on the actual plank family. -/
theorem fixed_N_lower_from_Ball {X : Type*} {N r : ℕ}
    (hr : 1 ≤ r) (hrN : r ≤ N) (p : Fin N → X → Prop)
    (w : Fin N → ℝ)
    (hcover : ∀ x : X, r ≤ (Finset.univ.filter fun i : Fin N => p i x).card)
    (hBall : ∀ s : Finset (Fin N), (∀ x : X, ∃ i ∈ s, p i x) →
      1 ≤ ∑ i ∈ s, w i) :
    (N : ℝ) / ((N - r + 1 : ℕ) : ℝ) ≤ ∑ i : Fin N, w i := by
  classical
  let k : ℕ := N - r + 1
  have hk : 0 < k := by dsimp [k]; omega
  have hkn : k ≤ N := by dsimp [k]; omega
  have h : ∀ s : Finset (Fin N), s ⊆ Finset.univ → s.card = k →
      1 ≤ ∑ i ∈ s, w i := by
    intro s hsu hs
    exact hBall s (subfamily_is_cover hr hrN p hcover s hs)
  have ha := fixed_subset_average k hk w Finset.univ (by simpa using hkn) h
  simp only [Finset.card_univ,Fintype.card_fin] at ha
  change (N : ℝ) / (k : ℝ) ≤ ∑ i : Fin N, w i
  apply (div_le_iff₀ (show (0:ℝ) < k by positivity)).mpr
  simpa [mul_comm] using ha

end BezdekLitvak

#print axioms BezdekLitvak.coordinate_bound
#print axioms BezdekLitvak.coordinate_attained
#print axioms BezdekLitvak.crosspolytope_actual_r_cover
#print axioms BezdekLitvak.crosspolytope_total_relative_width
#print axioms BezdekLitvak.crosspolytope_cost_strict
#print axioms BezdekLitvak.octahedral_double_cover
#print axioms BezdekLitvak.fixed_subset_average
#print axioms BezdekLitvak.subfamily_is_cover
#print axioms BezdekLitvak.fixed_N_lower_from_Ball
