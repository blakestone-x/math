import Mathlib.Tactic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
open scoped BigOperators
namespace MetricExpansion

def CompatibleFamily {V I : Type*} (d : I → V → V → ℝ) (r : I → ℝ) : Prop :=
  ∀ i j x y, |d i x y - d j x y| ≤ r i + r j

theorem chain_le {V : Type*} (d : V → V → ℝ) (diag : ∀ x, d x x = 0)
    (tri : ∀ x y z, d x z ≤ d x y + d y z) (x : ℕ → V) (m : ℕ) :
    d (x 0) (x m) ≤ ∑ l ∈ Finset.range m, d (x l) (x (l+1)) := by
  induction m with
  | zero => simp [diag]
  | succ m ih =>
    rw [Finset.sum_range_succ]
    exact (tri (x 0) (x m) (x (m+1))).trans (add_le_add_left ih _)

theorem directed_cmp {V I : Type*} {d : I → V → V → ℝ} {r : I → ℝ}
    (hc : CompatibleFamily d r) (i j : I) (x y : V) :
    d i x y ≤ d j x y + r i + r j := by
  have h := (abs_le.mp (hc i j x y)).2
  linarith

theorem first_path_bound {V I : Type*} {d : I → V → V → ℝ} {r : I → ℝ}
    (diag : ∀ i x, d i x x = 0) (tri : ∀ i x y z, d i x z ≤ d i x y + d i y z)
    (hc : CompatibleFamily d r) (x : ℕ → V) (j : ℕ → I) (m : ℕ) (i : I) :
    d i (x 0) (x m) ≤
      (∑ l ∈ Finset.range m, d (j l) (x l) (x (l+1))) +
      (∑ l ∈ Finset.range m, r (j l)) + (m : ℝ) * r i := by
  apply (chain_le (d i) (diag i) (tri i) x m).trans
  calc
    (∑ l ∈ Finset.range m, d i (x l) (x (l+1))) ≤
        ∑ l ∈ Finset.range m, (d (j l) (x l) (x (l+1)) + r i + r (j l)) :=
      Finset.sum_le_sum fun l _ => directed_cmp hc i (j l) _ _
    _ = _ := by simp [Finset.sum_add_distrib, mul_comm]; ring

theorem second_path_bound {V I : Type*} {d : I → V → V → ℝ} {r : I → ℝ}
    (diag : ∀ i x, d i x x = 0) (tri : ∀ i x y z, d i x z ≤ d i x y + d i y z)
    (hc : CompatibleFamily d r) (x : ℕ → V) (j : ℕ → I) {m h : ℕ} (hh : h < m)
    (i : I) :
    d i (x 0) (x m) ≤
      (∑ l ∈ Finset.range m, d (j l) (x l) (x (l+1))) +
      (∑ l ∈ Finset.range m, r (j l)) + ((m : ℝ)-1) * r (j h) + r i := by
  let F := Finset.range m
  have hm : h ∈ F := Finset.mem_range.mpr hh
  have hb : (∑ l ∈ F.erase h, d (j h) (x l) (x (l+1))) ≤
      ∑ l ∈ F.erase h, (d (j l) (x l) (x (l+1)) + r (j h) + r (j l)) :=
    Finset.sum_le_sum fun l _ => directed_cmp hc (j h) (j l) _ _
  have hc' := chain_le (d (j h)) (diag (j h)) (tri (j h)) x m
  change d (j h) (x 0) (x m) ≤ ∑ l ∈ F, d (j h) (x l) (x (l+1)) at hc'
  have hd := directed_cmp hc i (j h) (x 0) (x m)
  have he : (F.erase h).card = m-1 := by simp [F, Finset.card_erase_of_mem hm]
  have hmpos : 1 ≤ m := by omega
  rw [Finset.sum_add_distrib, Finset.sum_add_distrib] at hb
  simp only [Finset.sum_const, nsmul_eq_mul, he, Nat.cast_sub hmpos, Nat.cast_one] at hb
  have hs1 := Finset.sum_erase_add F (fun l => d (j h) (x l) (x (l+1))) hm
  have hs2 := Finset.sum_erase_add F (fun l => d (j l) (x l) (x (l+1))) hm
  have hs3 := Finset.sum_erase_add F (fun l => r (j l)) hm
  change d i (x 0) (x m) ≤
      (∑ l ∈ F, d (j l) (x l) (x (l+1))) +
      (∑ l ∈ F, r (j l)) + ((m : ℝ)-1) * r (j h) + r i
  linarith

theorem min_radius_bound {I : Type*} (r : I → ℝ) (j : ℕ → I)
    {m h : ℕ} (hmin : ∀ l < m, r (j h) ≤ r (j l)) :
    (m : ℝ) * r (j h) ≤ ∑ l ∈ Finset.range m, r (j l) := by
  calc
    _ = ∑ l ∈ Finset.range m, r (j h) := by simp
    _ ≤ _ := Finset.sum_le_sum fun l hl => hmin l (Finset.mem_range.mp hl)

noncomputable def factor (m : ℝ) : ℝ := 2*m/(m+1)

theorem factor_compare {m n : ℝ} (hm : 0 ≤ m) (hmn : m ≤ n) :
    factor m ≤ factor n := by
  unfold factor
  apply (div_le_div_iff₀ (by linarith) (by linarith)).2
  nlinarith

theorem min_overhead_bound {m S t : ℝ} (hm : 1 ≤ m) :
    min (S+m*t) ((2-1/m)*S+t) ≤ factor m * (S+t) := by
  have hmp : 0 < m := by linarith
  have hmp' : 0 < m+1 := by linarith
  unfold factor
  by_cases h : m*t ≤ S
  · apply (min_le_left _ _).trans
    rw [div_mul_eq_mul_div, le_div_iff₀ hmp']
    nlinarith [mul_nonneg (sub_nonneg.mpr hm) (sub_nonneg.mpr h)]
  · apply (min_le_right _ _).trans
    rw [div_mul_eq_mul_div, le_div_iff₀ hmp']
    have hz := mul_nonneg (sub_nonneg.mpr hm) (sub_nonneg.mpr (le_of_not_ge h))
    have hd : m * ((2-1/m)*S+t) = (2*m-1)*S+m*t := by field_simp
    apply (le_of_mul_le_mul_left ?_ hmp)
    calc
      m * (((2-1/m)*S+t)*(m+1)) = ((2*m-1)*S+m*t)*(m+1) := by rw [← hd]; ring
      _ ≤ m*(2*m*(S+t)) := by nlinarith

theorem path_radius_lower {V I : Type*} {d : I → V → V → ℝ} {r : I → ℝ}
    (diag : ∀ i x, d i x x = 0) (tri : ∀ i x y z, d i x z ≤ d i x y + d i y z)
    (hc : CompatibleFamily d r) (hr : ∀ i, 0 ≤ r i)
    (x : ℕ → V) (j : ℕ → I) {m n h : ℕ} (hh : h < m) (hmn : m ≤ n)
    (hmin : ∀ l < m, r (j h) ≤ r (j l)) (i : I) :
    d i (x 0) (x m) - factor (n : ℝ) * r i ≤
      ∑ l ∈ Finset.range m, (d (j l) (x l) (x (l+1)) + factor (n : ℝ) * r (j l)) := by
  let S := ∑ l ∈ Finset.range m, r (j l)
  let D := ∑ l ∈ Finset.range m, d (j l) (x l) (x (l+1))
  have hm : (1 : ℝ) ≤ m := by exact_mod_cast (show 1 ≤ m by omega)
  have hmp : (0 : ℝ) < m := by linarith
  have hS : 0 ≤ S := Finset.sum_nonneg fun l _ => hr _
  have h1 := first_path_bound diag tri hc x j m i
  have h2 := second_path_bound diag tri hc x j hh i
  have h3 := min_radius_bound r j hmin
  change d i (x 0) (x m) ≤ D + S + (m : ℝ) * r i at h1
  change d i (x 0) (x m) ≤ D + S + ((m : ℝ)-1)*r (j h) + r i at h2
  change (m : ℝ)*r (j h) ≤ S at h3
  have h4 : r (j h) ≤ S/(m:ℝ) := (le_div_iff₀ hmp).2 (by linarith)
  have h5 : d i (x 0) (x m) - D ≤ (2-1/(m:ℝ))*S+r i := by
    have h6 := mul_le_mul_of_nonneg_left h4 (by linarith : 0 ≤ (m : ℝ)-1)
    have he : S + ((m : ℝ)-1)*(S/(m:ℝ)) = (2-1/(m:ℝ))*S := by field_simp; ring
    linarith
  have h7 : d i (x 0) (x m) - D ≤ min (S+(m:ℝ)*r i) ((2-1/(m:ℝ))*S+r i) :=
    le_min (by linarith) h5
  have h8 := h7.trans (min_overhead_bound hm)
  have h9 := mul_le_mul_of_nonneg_right (factor_compare (by positivity : 0 ≤ (m:ℝ))
    (by exact_mod_cast hmn : (m:ℝ) ≤ n)) (show 0 ≤ S+r i by linarith [hr i])
  rw [Finset.sum_add_distrib, ← Finset.mul_sum]
  change d i (x 0) (x m) - factor (n:ℝ)*r i ≤ D+factor (n:ℝ)*S
  linarith

def pos (j k : ℕ) : ℝ := 3*(k:ℝ) - if 0 < j ∧ j ≤ k then 2 else 0
def lineMetric (j : ℕ) (x y : ℕ) : ℝ := |pos j x-pos j y|

theorem line_diag (j x : ℕ) : lineMetric j x x = 0 := by simp [lineMetric]
theorem line_symm (j x y : ℕ) : lineMetric j x y = lineMetric j y x := by
  unfold lineMetric; rw [abs_sub_comm]
theorem line_triangle (j x y z : ℕ) : lineMetric j x z ≤ lineMetric j x y+lineMetric j y z := by
  unfold lineMetric
  have h := abs_add_le (pos j x-pos j y) (pos j y-pos j z)
  convert h using 2; ring

theorem pos_strict (j : ℕ) : StrictMono (pos j) := by
  intro a b hab
  have hh : (a:ℝ)+1 ≤ b := by exact_mod_cast (show a+1 ≤ b by omega)
  unfold pos
  split <;> split <;> linarith

theorem line_pos (j x y : ℕ) (h : x ≠ y) : 0 < lineMetric j x y := by
  exact abs_pos.mpr (sub_ne_zero.mpr ((pos_strict j).injective.ne h))

theorem line_ordered (j x y : ℕ) (hxy : x ≤ y) :
    lineMetric j x y = pos j y-pos j x := by
  unfold lineMetric
  rw [abs_of_nonpos (sub_nonpos.mpr ((pos_strict j).monotone hxy))]
  ring

theorem line_pair_bound (i j x y : ℕ) :
    |lineMetric i x y-lineMetric j x y| ≤ 2 := by
  wlog hxy : x ≤ y generalizing x y
  · rw [line_symm i x y, line_symm j x y]
    exact this y x (by omega)
  rw [line_ordered i x y hxy, line_ordered j x y hxy]
  have hi : (0 < i ∧ i ≤ x) → (0 < i ∧ i ≤ y) := fun h => ⟨h.1,h.2.trans hxy⟩
  have hj : (0 < j ∧ j ≤ x) → (0 < j ∧ j ≤ y) := fun h => ⟨h.1,h.2.trans hxy⟩
  unfold pos
  split <;> split <;> split <;> split <;> apply abs_le.mpr <;> constructor <;> try linarith
  · rename_i hiy hix hjy hjx
    exact (hjy (hj hjx)).elim
  · rename_i hiy hix hjy hjx
    exact (hiy (hi hix)).elim

theorem line_base (m : ℕ) : lineMetric 0 0 m = 3*(m:ℝ) := by
  rw [line_ordered _ _ _ (Nat.zero_le _)]
  simp [pos]

theorem line_gap (j : ℕ) : lineMetric (j+1) j (j+1) = 1 := by
  rw [line_ordered _ _ _ (by omega)]
  simp [pos]
  ring

theorem no_center_below {m : ℕ} {L : ℝ} (d : ℕ → ℕ → ℝ)
    (diag : ∀ x, d x x = 0) (tri : ∀ x y z, d x z ≤ d x y+d y z)
    (hclose : ∀ j ≤ m, ∀ x ≤ m, ∀ y ≤ m, |d x y-lineMetric j x y| ≤ L) :
    factor (m:ℝ) ≤ L := by
  have hbase := (abs_le.mp (hclose 0 (Nat.zero_le _) 0 (Nat.zero_le _) m le_rfl)).1
  rw [line_base] at hbase
  have hchain := chain_le d diag tri id m
  have hsum : (∑ l ∈ Finset.range m, d l (l+1)) ≤ (m:ℝ)*(1+L) := by
    calc
      _ ≤ ∑ l ∈ Finset.range m, (1+L) := by
        apply Finset.sum_le_sum
        intro l hl
        have hh : l < m := Finset.mem_range.mp hl
        have hg := (abs_le.mp (hclose (l+1) (by omega) l (by omega) (l+1) (by omega))).2
        rw [line_gap] at hg
        linarith
      _ = _ := by simp; ring
  change d 0 m ≤ ∑ l ∈ Finset.range m, d l (l+1) at hchain
  unfold factor
  apply (div_le_iff₀ (by positivity)).2
  nlinarith

theorem no_three_center (d : ℕ → ℕ → ℝ)
    (diag : ∀ x, d x x = 0) (tri : ∀ x y z, d x z ≤ d x y+d y z) :
    ¬ (∀ j ≤ 2, ∀ x ≤ 2, ∀ y ≤ 2, |d x y-lineMetric j x y| ≤ 1) := by
  intro h
  have hh := no_center_below d diag tri h
  norm_num [factor] at hh

theorem bounded_positive_coordinate {A : Type*} (f : ℝ → A → ℝ) (M : ℝ)
    (hn : ∀ t a, 0 ≤ f t a) (hb : ∀ a, f 0 a ≤ M)
    (hl : ∀ t a, |f t a-f 0 a| ≤ |t|) (t : ℝ) (ht : 0 ≤ t) (a : A) :
    |f t a-f (-t) a| ≤ M+t := by
  have h1 := (abs_le.mp (hl t a)).2
  have h2 := (abs_le.mp (hl (-t) a)).2
  rw [abs_of_nonneg ht] at h1
  rw [abs_neg, abs_of_nonneg ht] at h2
  exact abs_le.mpr ⟨by linarith [hn t a, hb a], by linarith [hn (-t) a, hb a]⟩

theorem no_bounded_positive_line {A : Type*} (f : ℝ → A → ℝ) (M : ℝ)
    (hn : ∀ t a, 0 ≤ f t a) (hb : ∀ a, f 0 a ≤ M)
    (hl : ∀ t a, |f t a-f 0 a| ≤ |t|)
    (isoLower : ∀ t s B : ℝ, (∀ a, |f t a-f s a| ≤ B) → |t-s| ≤ B) : False := by
  let t := max M 0 + 1
  have ht : 0 < t := by dsimp [t]; linarith [le_max_right M 0]
  have hMt : M < t := by dsimp [t]; linarith [le_max_left M 0]
  have hh := isoLower t (-t) (M+t) (bounded_positive_coordinate f M hn hb hl t ht.le)
  rw [abs_of_nonneg (by linarith)] at hh
  linarith

theorem line_pair_exact {i j : ℕ} (hij : i < j) :
    |lineMetric i (j-1) j-lineMetric j (j-1) j| = 2 := by
  have hj : j-1+1 = j := by omega
  have hgap := line_gap (j-1)
  rw [hj] at hgap
  rw [hgap, line_ordered _ _ _ (by omega)]
  have hi : i ≤ j-1 := by omega
  have hle : i ≤ j := by omega
  unfold pos
  by_cases h : 0 < i
  · simp [h,hi,hle]
    have hcast : ((j-1 : ℕ):ℝ) = (j:ℝ)-1 := by rw [Nat.cast_sub (by omega : 1 ≤ j), Nat.cast_one]
    rw [hcast]
    ring_nf
    norm_num
  · simp [h]
    have hcast : ((j-1 : ℕ):ℝ) = (j:ℝ)-1 := by rw [Nat.cast_sub (by omega : 1 ≤ j), Nat.cast_one]
    rw [hcast]
    ring_nf
    norm_num

theorem any_path_radius_lower {V I : Type*} {d : I → V → V → ℝ} {r : I → ℝ}
    (diag : ∀ i x, d i x x = 0) (tri : ∀ i x y z, d i x z ≤ d i x y + d i y z)
    (hc : CompatibleFamily d r) (hr : ∀ i, 0 ≤ r i)
    (x : ℕ → V) (j : ℕ → I) {m n : ℕ} (hm : 0 < m) (hmn : m ≤ n) (i : I) :
    d i (x 0) (x m) - factor (n : ℝ) * r i ≤
      ∑ l ∈ Finset.range m, (d (j l) (x l) (x (l+1)) + factor (n : ℝ) * r (j l)) := by
  obtain ⟨h,hh,hmin⟩ := Finset.exists_min_image (Finset.range m) (fun l => r (j l))
    ⟨0, Finset.mem_range.mpr hm⟩
  exact path_radius_lower diag tri hc hr x j (Finset.mem_range.mp hh) hmn
    (fun l hl => hmin l (Finset.mem_range.mpr hl)) i

theorem factor_two_center {V I : Type*} [Fintype I] [Nonempty I]
    {d : I → V → V → ℝ} {r : I → ℝ} (hc : CompatibleFamily d r) :
    ∃ i, ∀ j x y, |d i x y-d j x y| ≤ 2*r j := by
  classical
  obtain ⟨i,_,hi⟩ := Finset.exists_min_image Finset.univ r Finset.univ_nonempty
  refine ⟨i, fun j x y => (hc i j x y).trans ?_⟩
  linarith [hi j (Finset.mem_univ j)]

#print axioms any_path_radius_lower
#print axioms factor_two_center
#print axioms chain_le
#print axioms directed_cmp
#print axioms first_path_bound
#print axioms second_path_bound
#print axioms min_radius_bound
#print axioms factor_compare
#print axioms min_overhead_bound
#print axioms path_radius_lower
#print axioms line_diag
#print axioms line_symm
#print axioms line_triangle
#print axioms pos_strict
#print axioms line_pos
#print axioms line_ordered
#print axioms line_pair_bound
#print axioms line_base
#print axioms line_gap
#print axioms no_center_below
#print axioms no_three_center
#print axioms bounded_positive_coordinate
#print axioms no_bounded_positive_line
#print axioms line_pair_exact
end MetricExpansion
