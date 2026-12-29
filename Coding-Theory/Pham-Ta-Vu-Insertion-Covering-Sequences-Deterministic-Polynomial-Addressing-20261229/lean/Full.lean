import Mathlib.Tactic
open scoped BigOperators
namespace VTAddressFormal
def bit (y : ℕ→Bool) (i : ℕ) : ℤ := if y i then 1 else 0
def pref (y : ℕ→Bool) (j : ℕ) : ℤ := ∑ i∈Finset.range j,bit y i
theorem bit_bounds (y : ℕ→Bool) (i : ℕ) : 0≤bit y i ∧ bit y i≤1 := by
  cases h:y i <;> simp [bit,h]
theorem pref_succ (y : ℕ→Bool) (j : ℕ) : pref y (j+1)=pref y j+bit y j := by
  exact Finset.sum_range_succ _ _
theorem pref_mono (y : ℕ→Bool) {j k : ℕ} (h : j≤k) : pref y j≤pref y k := by
  unfold pref
  exact Finset.sum_le_sum_of_subset_of_nonneg (Finset.range_mono h) (fun i _ _ => (bit_bounds y i).1)
theorem pref_lipschitz (y : ℕ→Bool) {j k : ℕ} (h : j≤k) :
    pref y k-pref y j≤(k:ℤ)-(j:ℤ) := by
  obtain ⟨d,hd⟩ := Nat.exists_eq_add_of_le h
  subst k
  induction d with
  | zero => simp
  | succ d ih =>
    rw [Nat.add_succ,pref_succ]
    push_cast
    have hi := ih (by omega)
    push_cast at hi
    linarith [(bit_bounds y (j+d)).2]
theorem pref_nonneg (y : ℕ→Bool) (j : ℕ) : 0≤pref y j := by
  simpa [pref] using (pref_mono y (Nat.zero_le j))
theorem pref_le (y : ℕ→Bool) (j : ℕ) : pref y j≤(j:ℤ) := by
  simpa [pref] using (pref_lipschitz y (Nat.zero_le j))
def removed (y : ℕ→Bool) (ℓ j : ℕ) : ℤ :=
  if y j then pref y ℓ+(j:ℤ)-pref y j else pref y ℓ-pref y j
theorem removed_bounds (y : ℕ→Bool) {ℓ j : ℕ} (hj:j<ℓ) :
    0≤removed y ℓ j ∧ removed y ℓ j≤(ℓ:ℤ) := by
  have h1 := pref_mono y (Nat.le_of_lt hj)
  have h2 := pref_lipschitz y (Nat.le_of_lt hj)
  have h3 := pref_nonneg y j
  have h4 := pref_le y j
  have h5 := pref_le y ℓ
  cases h:y j <;> simp only [removed,h,Bool.false_eq_true,if_false,if_true]
  all_goals constructor <;> omega
def firstRun (y : ℕ→Bool) (j : ℕ) : Prop := j=0 ∨ y (j-1)≠y j
theorem removed_strict_distinct (y : ℕ→Bool) {ℓ j k : ℕ} (hjk:j<k) (hk:k<ℓ)
    (hc : firstRun y k) :
    removed y ℓ j ≠ removed y ℓ k ∧ |removed y ℓ j-removed y ℓ k|<(ℓ:ℤ) := by
  have hj : j<ℓ := hjk.trans hk
  have hB := removed_bounds y hj
  have hC := removed_bounds y hk
  have hpk := pref_mono y (Nat.le_of_lt hjk)
  have hpl := pref_lipschitz y (Nat.le_of_lt hjk)
  have hkl := pref_mono y (Nat.le_of_lt hk)
  have hjl := pref_mono y (Nat.le_of_lt hj)
  have hjs := pref_succ y j
  have hks := pref_succ y k
  have hmid := pref_mono y (show j+1≤k by omega)
  have hmid2 := pref_lipschitz y (show j+1≤k by omega)
  have hls := pref_mono y (show k+1≤ℓ by omega)
  have hls2 := pref_lipschitz y (show k+1≤ℓ by omega)
  have hkj := pref_mono y (show j≤k-1 by omega)
  have hkj2 := pref_lipschitz y (show j≤k-1 by omega)
  have hk1 := pref_succ y (k-1)
  rw [show k-1+1=k by omega] at hk1
  have hcanon : y (k-1)≠y k := hc.resolve_left (by omega)
  have hj0 := pref_nonneg y j
  have hk0 := pref_nonneg y k
  have hj1 := pref_le y j
  have hk2 := pref_le y k
  have hkp := pref_le y (k-1)
  have hkn := pref_nonneg y (k-1)
  have hjp := pref_le y (j+1)
  have hjn := pref_nonneg y (j+1)
  have hL := pref_le y ℓ
  cases hJ:y j <;> cases hK:y k
  all_goals
    have hprev : y (k-1)=!(y k) := by cases hP:y (k-1) <;> simp_all
    simp [removed,bit,hJ,hK,hprev] at *
    rw [abs_lt]
    constructor
    · omega
    · constructor <;> omega
def checksum (y : ℕ→Bool) (ℓ : ℕ) : ℤ :=
  ∑ i∈Finset.range ℓ, ((i:ℤ)+1)*bit y i
def deleteAt (y : ℕ→Bool) (j : ℕ) : ℕ→Bool := fun i => if i<j then y i else y (i+1)
def deletedChecksum (y : ℕ→Bool) (ℓ j : ℕ) : ℤ :=
  checksum y j + ∑ i∈Finset.Ico (j+1) ℓ, (i:ℤ)*bit y i
theorem actual_delete_checksum (y : ℕ→Bool) {ℓ j : ℕ} (hj:j<ℓ) :
    checksum (deleteAt y j) (ℓ-1)=deletedChecksum y ℓ j := by
  unfold checksum deletedChecksum
  have he : ℓ-1=j+(ℓ-(j+1)) := by omega
  rw [he,Finset.sum_range_add,Finset.sum_Ico_eq_sum_range]
  congr 1
  · apply Finset.sum_congr rfl
    intro i hi
    have h := Finset.mem_range.mp hi
    simp [bit,deleteAt,h]
  · apply Finset.sum_congr rfl
    intro i _
    have h : ¬j+i<j := by omega
    simp only [bit,deleteAt,if_neg h,Nat.cast_add,Nat.cast_one]
    rw [show j+i+1=j+1+i by omega]
    ring
theorem checksum_drop (y : ℕ→Bool) {ℓ j : ℕ} (hj:j<ℓ) :
    checksum y ℓ-deletedChecksum y ℓ j=removed y ℓ j := by
  have h1 := Finset.sum_range_add_sum_Ico (fun i => ((i:ℤ)+1)*bit y i) (show j+1≤ℓ by omega)
  have h2 := Finset.sum_range_add_sum_Ico (bit y) (show j+1≤ℓ by omega)
  rw [Finset.sum_range_succ] at h1 h2
  have hs : (∑ i∈Finset.Ico (j+1) ℓ, ((i:ℤ)+1)*bit y i) =
      (∑ i∈Finset.Ico (j+1) ℓ, (i:ℤ)*bit y i)+(∑ i∈Finset.Ico (j+1) ℓ,bit y i) := by
    simp only [add_mul,one_mul,Finset.sum_add_distrib]
  rw [hs] at h1
  change checksum y ℓ - (checksum y j + ∑ i∈Finset.Ico (j+1) ℓ, (i:ℤ)*bit y i)=removed y ℓ j
  unfold checksum removed pref
  cases hy:y j
  · have hb : bit y j=0 := by simp [bit,hy]
    rw [hb] at h1 h2
    simp only [Bool.false_eq_true,if_false]
    linarith
  · have hb : bit y j=1 := by simp [bit,hy]
    rw [hb] at h1 h2
    simp only [if_true]
    linarith
theorem mod_distinct {a b m : ℤ} (hne:a≠b) (ha:|a-b|<m) : a%m≠b%m := by
  rw [abs_lt] at ha
  intro h
  rcases lt_or_gt_of_ne hne with hab|hab
  · have h0 := (Int.emod_eq_emod_iff_emod_sub_eq_zero).mp h.symm
    rw [Int.emod_eq_of_lt (by omega) (by omega)] at h0
    omega
  · have h0 := (Int.emod_eq_emod_iff_emod_sub_eq_zero).mp h
    rw [Int.emod_eq_of_lt (by omega) (by omega)] at h0
    omega
theorem canonical_VT_distinct (y : ℕ→Bool) {ℓ j k : ℕ} (hjk:j<k) (hk:k<ℓ)
    (hc : firstRun y k) :
    checksum (deleteAt y j) (ℓ-1)%(ℓ:ℤ) ≠ checksum (deleteAt y k) (ℓ-1)%(ℓ:ℤ) := by
  have hj : j<ℓ := hjk.trans hk
  rw [actual_delete_checksum y hj,actual_delete_checksum y hk]
  have h1 := checksum_drop y hj
  have h2 := checksum_drop y hk
  have h := removed_strict_distinct y hjk hk hc
  apply mod_distinct
  · omega
  · rw [show deletedChecksum y ℓ j-deletedChecksum y ℓ k =
      -(removed y ℓ j-removed y ℓ k) by omega,abs_neg]
    exact h.2
theorem canonical_unique (y : ℕ→Bool) (ℓ : ℕ) (a : ℤ) :
    ∀ j k : ℕ, j<ℓ → k<ℓ → firstRun y j → firstRun y k →
    checksum (deleteAt y j) (ℓ-1)%(ℓ:ℤ)=a →
    checksum (deleteAt y k) (ℓ-1)%(ℓ:ℤ)=a → j=k := by
  intro j k hj hk hcj hck h1 h2
  rcases lt_trichotomy j k with h|h|h
  · exact False.elim (canonical_VT_distinct y h hk hck (h1.trans h2.symm))
  · exact h
  · exact False.elim (canonical_VT_distinct y h hj hcj (h2.trans h1.symm))
theorem adjacent_same_delete (y : ℕ→Bool) (j : ℕ) (h : y j=y (j+1)) :
    deleteAt y j=deleteAt y (j+1) := by
  funext i
  unfold deleteAt
  by_cases hi:i<j
  · simp [hi,show i<j+1 by omega]
  · by_cases he:i=j
    · subst i
      simp [h]
    · simp [hi,show ¬i<j+1 by omega]
theorem canonical_representative (y : ℕ→Bool) (j : ℕ) :
    ∃ k≤j,firstRun y k ∧ deleteAt y k=deleteAt y j := by
  induction j with
  | zero => exact ⟨0,le_refl _,Or.inl rfl,rfl⟩
  | succ j ih =>
    by_cases h:y j=y (j+1)
    · obtain ⟨k,hk,hc,he⟩ := ih
      exact ⟨k,Nat.le_succ_of_le hk,hc,he.trans (adjacent_same_delete y j h)⟩
    · exact ⟨j+1,le_refl _,Or.inr (by simpa using h),rfl⟩
theorem coverage_canonical (y : ℕ→Bool) (ℓ : ℕ) (a : ℤ) :
    (∃ j<ℓ,checksum (deleteAt y j) (ℓ-1)%(ℓ:ℤ)=a) ↔
    (∃ j<ℓ,firstRun y j ∧ checksum (deleteAt y j) (ℓ-1)%(ℓ:ℤ)=a) := by
  constructor
  · rintro ⟨j,hj,ha⟩
    obtain ⟨k,hk,hc,he⟩ := canonical_representative y j
    exact ⟨k,hk.trans_lt hj,hc,by rwa [he]⟩
  · rintro ⟨j,hj,_,ha⟩
    exact ⟨j,hj,ha⟩
noncomputable def canonicalPositions (y : ℕ→Bool) (ℓ : ℕ) : Finset ℕ := by
  classical exact (Finset.range ℓ).filter (firstRun y)
noncomputable def syndromeSet (y : ℕ→Bool) (ℓ : ℕ) : Finset ℤ :=
  (Finset.range ℓ).image (fun j => checksum (deleteAt y j) (ℓ-1)%(ℓ:ℤ))
theorem syndrome_card_runs (y : ℕ→Bool) (ℓ : ℕ) :
    (syndromeSet y ℓ).card=(canonicalPositions y ℓ).card := by
  classical
  have h : syndromeSet y ℓ =
      (canonicalPositions y ℓ).image (fun j => checksum (deleteAt y j) (ℓ-1)%(ℓ:ℤ)) := by
    ext a
    simp only [syndromeSet,canonicalPositions,Finset.mem_image,Finset.mem_range,Finset.mem_filter]
    exact (coverage_canonical y ℓ a).trans (by
      constructor
      · rintro ⟨j,hj,hc,ha⟩; exact ⟨j,⟨hj,hc⟩,ha⟩
      · rintro ⟨j,⟨hj,hc⟩,ha⟩; exact ⟨j,hj,hc,ha⟩)
  rw [h]
  apply Finset.card_image_of_injOn
  intro j hj k hk he
  simp only [canonicalPositions,Finset.mem_coe,Finset.mem_filter,Finset.mem_range] at hj hk
  exact canonical_unique y ℓ _ j k hj.1 hk.1 hj.2 hk.2 he rfl
theorem patch_step_bound (t L M : ℕ) (ht : 4≤t) (hL : L=t/4) (hM : M=t-L)
    (a b : ℝ) (ha : a≤16/(L:ℝ)+(2/3:ℝ)*b) (hb : b≤1152/(M:ℝ)) :
    a≤1152/(t:ℝ) := by
  have hLp : 0<L := by omega
  have hMp : 0<M := by omega
  have ht0 : 0<t := by omega
  have hLa : t≤8*L := by omega
  have hMa : 3*t≤4*M := by omega
  have h1 : (16:ℝ)/(L:ℝ)≤128/(t:ℝ) := by
    apply (div_le_div_iff₀ (by exact_mod_cast hLp) (by exact_mod_cast ht0)).mpr
    have hh : (t:ℝ)≤8*(L:ℝ) := by exact_mod_cast hLa
    linarith
  have h2 : (2/3:ℝ)*(1152/(M:ℝ))≤1024/(t:ℝ) := by
    rw [← mul_div_assoc]
    apply (div_le_div_iff₀ (by exact_mod_cast hMp) (by exact_mod_cast ht0)).mpr
    have hh : 3*(t:ℝ)≤4*(M:ℝ) := by exact_mod_cast hMa
    linarith
  have h3 : (2/3:ℝ)*b≤(2/3:ℝ)*(1152/(M:ℝ)) := mul_le_mul_of_nonneg_left hb (by norm_num)
  calc
    a ≤ 128/(t:ℝ)+1024/(t:ℝ) := by linarith
    _ = _ := by rw [← add_div]; norm_num
theorem patch_all_lengths (f : ℕ→ℝ) (hbase : ∀ n≤2,f n≤1)
    (hrec : ∀ n≥3, let L : ℕ := (n+1)/4; let M : ℕ := n+1-L;
      f n≤16/(L:ℝ)+(2/3:ℝ)*f (M-1)) :
    ∀ n, f n≤1152/((n+1:ℕ):ℝ) := by
  intro n
  induction n using Nat.strong_induction_on with
  | h n ih =>
    by_cases h:n≤2
    · have hh := hbase n h
      have hpos : 0<((n+1:ℕ):ℝ) := by positivity
      apply (le_div_iff₀ hpos).mpr
      have hc : ((n+1:ℕ):ℝ)≤3 := by exact_mod_cast (show n+1≤3 by omega)
      nlinarith
    · let L := (n+1)/4
      let M := n+1-L
      have hL : L=(n+1)/4 := rfl
      have hM : M=n+1-L := rfl
      have hMp : 0<M := by omega
      have hsmall : M-1<n := by omega
      have hb := ih (M-1) hsmall
      rw [show M-1+1=M by omega] at hb
      exact patch_step_bound (n+1) L M (by omega) hL hM (f n) (f (M-1)) (hrec n (by omega)) hb
#print axioms pref_mono
#print axioms pref_lipschitz
#print axioms removed_bounds
#print axioms removed_strict_distinct
#print axioms actual_delete_checksum
#print axioms checksum_drop
#print axioms mod_distinct
#print axioms canonical_VT_distinct
#print axioms canonical_unique
#print axioms adjacent_same_delete
#print axioms canonical_representative
#print axioms coverage_canonical
#print axioms syndrome_card_runs
#print axioms patch_step_bound
#print axioms patch_all_lengths
end VTAddressFormal
