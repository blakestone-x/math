import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

open scoped BigOperators
namespace EMS

noncomputable def cum (w : ℕ → ℝ) (j : ℕ) : ℝ := ∑ i ∈ Finset.range j, w i
noncomputable def work (w : ℕ → ℝ) (j : ℕ) : ℝ := ∑ i ∈ Finset.range j, ((i : ℝ)+1)*w i
noncomputable def deadline (B : ℝ) (j : ℕ) : ℝ := B*(j:ℝ)*((j:ℝ)+1)/2

theorem abel (w : ℕ → ℝ) (j : ℕ) :
    work w j = (j:ℝ)*cum w j - ∑ i ∈ Finset.range j, cum w i := by
  induction j with
  | zero => simp [work,cum]
  | succ j ih =>
    rw [show work w (j+1) = work w j + ((j:ℝ)+1)*w j by simp [work,Finset.sum_range_succ]]
    rw [show cum w (j+1) = cum w j + w j by simp [cum,Finset.sum_range_succ]]
    rw [Finset.sum_range_succ, Nat.cast_succ, ih]
    ring

theorem sum_linear (B : ℝ) (j : ℕ) :
    (∑ i ∈ Finset.range j, B*(i:ℝ)) = B*(j:ℝ)*((j:ℝ)-1)/2 := by
  induction j with
  | zero => simp
  | succ j ih => rw [Finset.sum_range_succ, ih, Nat.cast_succ]; ring

theorem prefix_le (w : ℕ → ℝ) (B : ℝ) (m : ℕ)
    (hwork : ∀ j ≤ m, work w j ≤ deadline B j) :
    ∀ j ≤ m, cum w j ≤ B*(j:ℝ) := by
  intro j
  induction j using Nat.strong_induction_on with
  | h j ih =>
    intro hj
    by_cases hzero : j=0
    · simp [hzero,cum]
    · have hpos : (0:ℝ) < (j:ℝ) := by exact_mod_cast Nat.pos_of_ne_zero hzero
      have hs : (∑ i ∈ Finset.range j, cum w i) ≤ ∑ i ∈ Finset.range j, B*(i:ℝ) :=
        Finset.sum_le_sum (fun i hi => ih i (Finset.mem_range.mp hi) (le_trans (Nat.le_of_lt (Finset.mem_range.mp hi)) hj))
      rw [sum_linear] at hs
      have hw := hwork j hj
      rw [abel] at hw
      unfold deadline at hw
      apply le_of_mul_le_mul_left _ hpos
      calc
        (j:ℝ) * cum w j ≤ B*(j:ℝ)*((j:ℝ)+1)/2 + (∑ i ∈ Finset.range j, cum w i) := by linarith
        _ ≤ B*(j:ℝ)*((j:ℝ)+1)/2 + B*(j:ℝ)*((j:ℝ)-1)/2 := by linarith
        _ = (j:ℝ)*(B*(j:ℝ)) := by ring

theorem bucket_exact (w : ℕ → ℝ) (B : ℝ) (m : ℕ)
    (hwork : ∀ j ≤ m, work w j ≤ deadline B j)
    (htotal : cum w m = B*(m:ℝ)) :
    ∀ j < m, w j = B := by
  have hW := prefix_le w B m hwork
  have hsumle : (∑ i ∈ Finset.range m, cum w i) ≤ ∑ i ∈ Finset.range m, B*(i:ℝ) :=
    Finset.sum_le_sum (fun i hi => hW i (Nat.le_of_lt (Finset.mem_range.mp hi)))
  have hw := hwork m (le_refl m)
  rw [abel, htotal] at hw
  unfold deadline at hw
  have hsumge : (∑ i ∈ Finset.range m, B*(i:ℝ)) ≤ ∑ i ∈ Finset.range m, cum w i := by
    rw [sum_linear]
    nlinarith [hw]
  have heq := (Finset.sum_eq_sum_iff_of_le (fun (i : ℕ) (hi : i ∈ Finset.range m) =>
    hW i (Nat.le_of_lt (Finset.mem_range.mp hi)))).mp (le_antisymm hsumle hsumge)
  have hall : ∀ j ≤ m, cum w j = B*(j:ℝ) := by
    intro j hj
    by_cases h : j=m
    · simpa [h] using htotal
    · exact heq j (Finset.mem_range.mpr (Nat.lt_of_le_of_ne hj h))
  intro j hj
  have h1 := hall j (Nat.le_of_lt hj)
  have h2 := hall (j+1) (Nat.succ_le_of_lt hj)
  rw [show cum w (j+1) = cum w j + w j by simp [cum,Finset.sum_range_succ], Nat.cast_succ, h1] at h2
  ring_nf at h2
  linarith

#print axioms EMS.abel
#print axioms EMS.prefix_le
#print axioms EMS.bucket_exact
/-- Exact weight assigned to a zero-based completion bucket. -/
noncomputable def bucketWeight (a : ℕ → ℝ) (rate : ℕ → ℕ) (n j : ℕ) : ℝ :=
    ∑ i ∈ Finset.range n, if rate i = j then a i else 0

noncomputable def processing (a : ℕ → ℝ) (rate : ℕ → ℕ) (n : ℕ) : ℝ :=
    ∑ i ∈ Finset.range n, ((rate i : ℝ)+1)*a i


theorem work_bucket_eq (a : ℕ → ℝ) (rate : ℕ → ℕ) (n j : ℕ) :
    work (bucketWeight a rate n) j =
      ∑ i ∈ Finset.range n, if rate i < j then ((rate i:ℝ)+1)*a i else 0 := by
  unfold work bucketWeight
  simp only [Finset.mul_sum, mul_ite, mul_zero]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro i hi
  rw [Finset.sum_ite_eq]
  simp only [Finset.mem_range]

theorem total_bucket_eq (a : ℕ → ℝ) (rate : ℕ → ℕ) (n m : ℕ)
    (hrate : ∀ i < n, rate i < m) :
    cum (bucketWeight a rate n) m = ∑ i ∈ Finset.range n, a i := by
  unfold cum bucketWeight
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro i hi
  rw [Finset.sum_ite_eq]
  simp only [Finset.mem_range, hrate i (Finset.mem_range.mp hi), if_true]

theorem deadline_mono (B : ℝ) (hB : 0 ≤ B) {i j : ℕ} (hij : i ≤ j) :
    deadline B i ≤ deadline B j := by
  unfold deadline
  have hi : 0 ≤ (i:ℝ) := by positivity
  have hj : 0 ≤ (j:ℝ) := by positivity
  have hc : (i:ℝ) ≤ (j:ℝ) := by exact_mod_cast hij
  have hm : (i:ℝ)*((i:ℝ)+1) ≤ (j:ℝ)*((j:ℝ)+1) := by
    nlinarith [mul_nonneg (sub_nonneg.mpr hc) (add_nonneg hi hj)]
  have hh := mul_le_mul_of_nonneg_left hm hB
  nlinarith

/-- A finite nonidle schedule, where job i has duration (rate i+1)*a i
and finishes by its assigned bucket deadline, forces each aggregate
bucket-prefix work below the corresponding deadline. The rates are
zero-based and need not be monotone for this implication. -/
theorem schedule_work_le (a : ℕ → ℝ) (rate : ℕ → ℕ) (B : ℝ) (n : ℕ)
    (hB : 0 ≤ B) (hweight : ∀ i < n, 0 ≤ a i)
    (hfinish : ∀ i < n, processing a rate (i+1) ≤ deadline B (rate i + 1))
    (j : ℕ) : work (bucketWeight a rate n) j ≤ deadline B j := by
  rw [work_bucket_eq, ← Finset.sum_filter]
  let S := (Finset.range n).filter (fun i => rate i < j)
  change (∑ i ∈ S, ((rate i:ℝ)+1)*a i) ≤ deadline B j
  by_cases hS : S.Nonempty
  · let i := S.max' hS
    have hi : i ∈ S := Finset.max'_mem S hS
    have hin : i<n := Finset.mem_range.mp ((Finset.mem_filter.mp hi).1)
    have hir : rate i<j := (Finset.mem_filter.mp hi).2
    have hsub : S ⊆ Finset.range (i+1) := by
      intro v hv
      exact Finset.mem_range.mpr (Nat.lt_succ_iff.mpr (Finset.le_max' S v hv))
    have hsum := Finset.sum_le_sum_of_subset_of_nonneg hsub (fun v hv _ => 
      mul_nonneg (by positivity : 0 ≤ (rate v:ℝ)+1)
        (hweight v (lt_of_le_of_lt (Nat.lt_succ_iff.mp (Finset.mem_range.mp hv)) hin)))
    calc
      (∑ v ∈ S, ((rate v:ℝ)+1)*a v) ≤ processing a rate (i+1) := hsum
      _ ≤ deadline B (rate i+1) := hfinish i hin
      _ ≤ deadline B j := deadline_mono B hB (Nat.succ_le_of_lt hir)
  · have he : S = ∅ := Finset.not_nonempty_iff_eq_empty.mp hS
    rw [he, Finset.sum_empty]
    unfold deadline
    positivity

/-- The exact forcing step for the schedule in the 3-PARTITION
reduction: all jobs have assigned rate in {1,...,m}, their nonidle
completion times meet the corresponding deadlines, and the total
item weight is mB. Then every bucket has total weight exactly B. -/
theorem schedule_forces_exact_bins (a : ℕ → ℝ) (rate : ℕ → ℕ) (B : ℝ) (n m : ℕ)
    (hB : 0 ≤ B) (hweight : ∀ i < n, 0 ≤ a i)
    (hrate : ∀ i < n, rate i < m)
    (hfinish : ∀ i < n, processing a rate (i+1) ≤ deadline B (rate i + 1))
    (htotal : (∑ i ∈ Finset.range n, a i) = B*(m:ℝ)) :
    ∀ j < m, bucketWeight a rate n j = B := by
  apply bucket_exact (bucketWeight a rate n) B m
  · intro j hj
    exact schedule_work_le a rate B n hB hweight hfinish j
  · rw [total_bucket_eq a rate n m hrate, htotal]

#print axioms EMS.work_bucket_eq
#print axioms EMS.total_bucket_eq
#print axioms EMS.deadline_mono
#print axioms EMS.schedule_work_le
#print axioms EMS.schedule_forces_exact_bins

/-- Under the strict 3-PARTITION item bounds, a bucket of weight B has
exactly three jobs. -/
theorem exact_bin_card (a : ℕ → ℝ) (rate : ℕ → ℕ) (B : ℝ) (n j : ℕ)
    (hB : 0 < B) (hlow : ∀ i<n, B/4 < a i)
    (hhigh : ∀ i<n, a i < B/2)
    (hexact : bucketWeight a rate n j = B) :
    ((Finset.range n).filter (fun i => rate i = j)).card = 3 := by
  let S := (Finset.range n).filter (fun i => rate i = j)
  have hs : (∑ i ∈ S, a i) = B := by
    unfold bucketWeight at hexact
    rw [← Finset.sum_filter] at hexact
    exact hexact
  have hnonempty : S.Nonempty := by
    by_contra hn
    rw [Finset.not_nonempty_iff_eq_empty.mp hn, Finset.sum_empty] at hs
    linarith
  have h1 : (∑ i ∈ S, B/4) < ∑ i ∈ S, a i :=
    Finset.sum_lt_sum_of_nonempty hnonempty
      (fun i hi => hlow i (Finset.mem_range.mp (Finset.mem_filter.mp hi).1))
  have h2 : (∑ i ∈ S, a i) < ∑ i ∈ S, B/2 :=
    Finset.sum_lt_sum_of_nonempty hnonempty
      (fun i hi => hhigh i (Finset.mem_range.mp (Finset.mem_filter.mp hi).1))
  simp only [Finset.sum_const, nsmul_eq_mul, hs] at h1 h2
  have hlt : (S.card:ℝ)<4 := by
    by_contra! hcontra
    nlinarith [mul_nonneg (sub_nonneg.mpr hcontra) hB.le]
  have hgt : (2:ℝ)<S.card := by
    by_contra! hcontra
    nlinarith [mul_nonneg (sub_nonneg.mpr hcontra) hB.le]
  have hltN : S.card<4 := by exact_mod_cast hlt
  have hgtN : 2<S.card := by exact_mod_cast hgt
  change S.card = 3
  omega

theorem schedule_forces_three_partition_bins
    (a : ℕ → ℝ) (rate : ℕ → ℕ) (B : ℝ) (n m : ℕ)
    (hB : 0 < B)
    (hlow : ∀ i<n, B/4 < a i) (hhigh : ∀ i<n, a i < B/2)
    (hrate : ∀ i<n, rate i < m)
    (hfinish : ∀ i<n, processing a rate (i+1) ≤ deadline B (rate i+1))
    (htotal : (∑ i ∈ Finset.range n, a i) = B*(m:ℝ)) :
    ∀ j<m, bucketWeight a rate n j = B ∧
      ((Finset.range n).filter (fun i => rate i=j)).card = 3 := by
  have hw : ∀ i<n, 0 ≤ a i := by
    intro i hi
    linarith [hlow i hi]
  intro j hj
  have he := schedule_forces_exact_bins a rate B n m hB.le hw hrate hfinish htotal j hj
  exact ⟨he, exact_bin_card a rate B n j hB hlow hhigh he⟩

#print axioms EMS.exact_bin_card
#print axioms EMS.schedule_forces_three_partition_bins
end EMS
