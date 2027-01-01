import OSI.Budget
open scoped BigOperators
namespace OSI

theorem scalar_truncation {α c M : ℝ} (ha : 0<α) (hc : 0 ≤ c) (hcM : c ≤ M) :
    c/(α+c)^2  ≤  min M α/(α+min M α)^2 := by
  by_cases hm : α ≤ M
  · rw [min_eq_right hm]
    apply (div_le_div_iff₀ (by positivity) (by positivity)).2
    have h := mul_nonneg ha.le (sq_nonneg (α-c))
    nlinarith
  · have hm' : M ≤ α := le_of_not_ge hm
    have hM : 0 ≤ M := hc.trans hcM
    rw [min_eq_left hm']
    apply (div_le_div_iff₀ (by positivity) (by positivity)).2
    have h1 : M*c ≤ α^2 := by
      -- direct from c ≤ M ≤ α
      have H := mul_le_mul (hcM.trans hm') hm' hM ha.le
      nlinarith
    have H := mul_nonneg (sub_nonneg.mpr hcM) (sub_nonneg.mpr h1)
    nlinarith

-- A real diagonal-coordinate principal block of a PSD matrix.
def diagPSD {ι : Type*} [Fintype ι] (c b : ι→ℝ) (Y : ℝ) : Prop :=
  ∀ v : ι→ℝ, ∀ s : ℝ, 0 ≤ (∑ i,c i*v i^2)+2*s*(∑ i,b i*v i)+Y*s^2

theorem psd_Y_nonneg {ι : Type*} [Fintype ι] {c b : ι→ℝ} {Y : ℝ}
    (H : diagPSD c b Y) : 0 ≤ Y := by
  simpa using H (fun _ => 0) 1

theorem psd_zero_coord {ι : Type*} [Fintype ι] {c b : ι→ℝ} {Y : ℝ}
    (H : diagPSD c b Y) (j : ι) (hc : c j=0) : b j=0 := by
  classical
  by_contra hb
  let v : ι→ℝ := fun i => if i=j then -(Y+1)/(2*b j) else 0
  have h1 : (∑ i,c i*v i^2)=0 := by
    apply Finset.sum_eq_zero
    intro i _
    by_cases hi : i=j <;> simp [v,hi,hc]
  have h2 : (∑ i,b i*v i)=b j*(-(Y+1)/(2*b j)) := by
    calc
      _ = ∑ i, if i=j then b j*(-(Y+1)/(2*b j)) else 0 := by
        apply Finset.sum_congr rfl
        intro i _
        by_cases hi : i=j <;> simp [v,hi]
      _ = _ := by simp
  have hh := H v 1
  rw [h1,h2] at hh
  have h3 : b j*(-(Y+1)/(2*b j))=-(Y+1)/2 := by field_simp
  rw [h3] at hh
  linarith

theorem schur_sum {ι : Type*} [Fintype ι] {c b : ι→ℝ} {Y : ℝ}
    (H : diagPSD c b Y) :
    (∑ i,b i^2/c i) ≤ Y := by
  let v := fun i => -b i/c i
  have h1 : (∑ i,c i*v i^2)=∑ i,b i^2/c i := by
    apply Finset.sum_congr rfl
    intro i _
    by_cases hc : c i=0
    · simp [v,hc]
    · dsimp [v]; field_simp
  have h2 : (∑ i,b i*v i)=-(∑ i,b i^2/c i) := by
    rw [←Finset.sum_neg_distrib]
    apply Finset.sum_congr rfl
    intro i _
    dsimp [v]; ring
  have hh := H v 1
  rw [h1,h2] at hh
  linarith

theorem diagonal_pointwise {ι : Type*} [Fintype ι] {c b : ι→ℝ} {Y α M : ℝ}
    (ha : 0<α) (hM : 0 ≤ M) (hc : ∀ i, 0 ≤ c i ∧ c i ≤ M) (H : diagPSD c b Y) :
    (∑ i,(b i/(α+c i))^2) ≤ loss α (min M α) Y := by
  let X := min M α
  have hX : 0 ≤ X := le_min hM ha.le
  have hcoeff : 0 ≤ X/(α+X)^2 := by positivity
  calc
    _  ≤  ∑ i,(b i^2/c i)*(X/(α+X)^2) := by
      apply Finset.sum_le_sum
      intro i _
      by_cases hi : c i=0
      · have hb := psd_zero_coord H i hi
        simp [hi,hb]
      · have hci : 0<c i := lt_of_le_of_ne (hc i).1 (Ne.symm hi)
        have hratio := scalar_truncation ha (hc i).1 (hc i).2
        have hweight : 0 ≤ b i^2/c i := by positivity
        calc
          _ = (b i^2/c i)*(c i/(α+c i)^2) := by field_simp
          _  ≤  _ := mul_le_mul_of_nonneg_left hratio hweight
    _ = (∑ i,b i^2/c i)*(X/(α+X)^2) := by rw [Finset.sum_mul]
    _  ≤  Y*(X/(α+X)^2) := mul_le_mul_of_nonneg_right (schur_sum H) hcoeff
    _ = _ := by unfold loss X; ring

end OSI

#print axioms OSI.scalar_truncation
#print axioms OSI.psd_Y_nonneg
#print axioms OSI.psd_zero_coord
#print axioms OSI.schur_sum
#print axioms OSI.diagonal_pointwise
