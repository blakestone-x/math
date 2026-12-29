import Mathlib.Tactic
namespace FragmentationEnergyFormal
open Finset

noncomputable def gradientEnergy (n : ℕ) (mass b : ℕ → ℝ) : ℝ :=
  ∑ i ∈ Finset.range (n+1), (b i-b (i+1))^2/mass i

theorem finite_gradient_bound (n : ℕ) (mass b : ℕ → ℝ)
    (hm : ∀ i≤n,0<mass i) (hb0 : b 0=0) (hbn : b (n+1)=0) :
    gradientEnergy n mass b ≤
      2*∑ j ∈ Finset.range n, (b (j+1))^2*(1/mass j+1/mass (j+1)) := by
  unfold gradientEnergy
  have hstep : ∀ i ∈ Finset.range (n+1), (b i-b (i+1))^2/mass i ≤
      2*(b i)^2/mass i+2*(b (i+1))^2/mass i := by
    intro i hi
    have hp := hm i (by simpa using Nat.lt_succ_iff.mp (Finset.mem_range.mp hi))
    rw [← add_div]
    apply (div_le_div_iff_of_pos_right hp).mpr
    nlinarith [sq_nonneg (b i+b (i+1))]
  calc
    _ ≤ ∑ i ∈ Finset.range (n+1), (2*(b i)^2/mass i+2*(b (i+1))^2/mass i) :=
      Finset.sum_le_sum hstep
    _ = _ := by
      rw [Finset.sum_add_distrib,Finset.sum_range_succ' (fun i => 2*(b i)^2/mass i),
        Finset.sum_range_succ (fun i => 2*(b (i+1))^2/mass i)]
      simp [hb0,hbn]
      rw [Finset.mul_sum,← Finset.sum_add_distrib]
      apply Finset.sum_congr rfl
      intro i hi
      ring

theorem finite_normalized_gradient (n : ℕ) (mass b f q phi gap : ℕ → ℝ) (M R : ℝ)
    (hm : ∀ i≤n,0<mass i) (hb0 : b 0=0) (hbn : b (n+1)=0)
    (hq : ∀ j<n,0≤q j ∧ q j≤1)
    (hphi : ∀ j<n, |phi j|≤M)
    (hclip : ∀ j<n, R < Real.sqrt (q j*(1-q j))*gap j → phi j=0)
    (hb : ∀ j<n,b (j+1)=f j*Real.sqrt (q j*(1-q j))*phi j) :
    gradientEnergy n mass b ≤
      2*∑ j ∈ Finset.range n, (f j)^2*q j*(1-q j)*M^2*
        (if Real.sqrt (q j*(1-q j))*gap j ≤ R then 1 else 0)*
        (1/mass j+1/mass (j+1)) := by
  apply (finite_gradient_bound n mass b hm hb0 hbn).trans
  apply mul_le_mul_of_nonneg_left _ (by norm_num)
  apply Finset.sum_le_sum
  intro j hj
  have hjn := Finset.mem_range.mp hj
  have hweight : 0≤q j*(1-q j) := mul_nonneg (hq j hjn).1 (sub_nonneg.mpr (hq j hjn).2)
  have hc : 0≤1/mass j+1/mass (j+1) := by
    have h1 := hm j (by omega)
    have h2 := hm (j+1) (by omega)
    positivity
  have he : (b (j+1))^2=(f j)^2*(q j*(1-q j))*(phi j)^2 := by
    rw [hb j hjn,mul_pow,mul_pow,Real.sq_sqrt hweight]
  rw [he]
  apply mul_le_mul_of_nonneg_right _ hc
  by_cases hgate : Real.sqrt (q j*(1-q j))*gap j ≤ R
  · rw [if_pos hgate,mul_one]
    have hM : (phi j)^2≤M^2 := by
      have h := hphi j hjn
      rw [abs_le] at h
      nlinarith
    calc
      _ ≤ (f j)^2*(q j*(1-q j))*M^2 :=
        mul_le_mul_of_nonneg_left hM (mul_nonneg (sq_nonneg _) hweight)
      _ = _ := by ring
  · rw [if_neg hgate,mul_zero,hclip j hjn (lt_of_not_ge hgate)]
    ring_nf
    exact le_rfl

theorem mass_product_le_sum {I : Type*} [DecidableEq I] (s : Finset I) (m : I→ℝ)
    (hs : s.Nonempty) (h : ∀ i∈s,0≤m i ∧ m i≤1) :
    (∏ i∈s,m i) ≤ ∑ i∈s,m i := by
  obtain ⟨i,hi⟩ := hs
  rw [← Finset.prod_erase_mul s m hi]
  have hp : (∏ j∈s.erase i,m j) ≤ 1 :=
    Finset.prod_le_one (fun j hj => (h j (mem_of_mem_erase hj)).1)
      (fun j hj => (h j (mem_of_mem_erase hj)).2)
  calc
    _ ≤ 1*m i := mul_le_mul_of_nonneg_right hp (h i hi).1
    _ ≤ _ := by simpa using Finset.single_le_sum (fun j hj => (h j hj).1) hi

theorem sqrt_mass_product_le {I : Type*} [DecidableEq I] (s : Finset I) (m : I→ℝ)
    (hs : s.Nonempty) (h : ∀ i∈s,0≤m i ∧ m i≤1) :
    (∏ i∈s,Real.sqrt (m i)) ≤ Real.sqrt (∑ i∈s,m i) := by
  have hsq : (∏ i∈s,Real.sqrt (m i))^2 = ∏ i∈s,m i := by
    rw [← Finset.prod_pow]
    apply Finset.prod_congr rfl
    intro i hi
    exact Real.sq_sqrt (h i hi).1
  have hpos : 0 ≤ ∏ i∈s,Real.sqrt (m i) := Finset.prod_nonneg (fun i _=>Real.sqrt_nonneg _)
  have hle := Real.sqrt_le_sqrt (mass_product_le_sum s m hs h)
  rw [← hsq,Real.sqrt_sq_eq_abs,abs_of_nonneg hpos] at hle
  exact hle

theorem split_mass_weight {I : Type*} [DecidableEq I] (L R : Finset I) (m : I→ℝ)
    (hL : L.Nonempty) (hR : R.Nonempty) (hd : Disjoint L R)
    (h : ∀ i∈L∪R,0≤m i ∧ m i≤1) (ht : ∑ i∈L∪R,m i=1) :
    (∏ i∈L∪R,Real.sqrt (m i)) ≤
      Real.sqrt ((∑ i∈L,m i)*(1-∑ i∈L,m i)) := by
  have hpL := sqrt_mass_product_le L m hL (fun i hi=>h i (mem_union_left _ hi))
  have hpR := sqrt_mass_product_le R m hR (fun i hi=>h i (mem_union_right _ hi))
  have hnL : 0≤∑ i∈L,m i := Finset.sum_nonneg (fun i hi=>(h i (mem_union_left _ hi)).1)
  have hnR : 0≤∏ i∈R, Real.sqrt (m i) := Finset.prod_nonneg (fun i _=>Real.sqrt_nonneg _)
  rw [Finset.sum_union hd] at ht
  have he : 1-(∑ i∈L,m i)=∑ i∈R,m i := by linarith
  rw [he,Real.sqrt_mul hnL,Finset.prod_union hd]
  exact mul_le_mul hpL hpR hnR (Real.sqrt_nonneg _)

theorem small_mass_cancellation {I : Type*} [DecidableEq I] (s : Finset I) (m : I→ℝ)
    (i : I) (hi : i∈s) (hm : ∀ j∈s,0<m j) (w K : ℝ) (hw : 0<w) :
    (w/m i)*(∏ j∈s,m j)*(K/Real.sqrt w)*(∏ j∈s.erase i,1/Real.sqrt (m j)) =
      K*Real.sqrt w*(∏ j∈s.erase i,Real.sqrt (m j)) := by
  have hmi := hm i hi
  have hsq := Real.sq_sqrt hw.le
  have hsp := Real.sqrt_pos.mpr hw
  have hp : (∏ j∈s.erase i,m j)*(∏ j∈s.erase i,1/Real.sqrt (m j)) =
      ∏ j∈s.erase i,Real.sqrt (m j) := by
    rw [← Finset.prod_mul_distrib]
    apply Finset.prod_congr rfl
    intro j hj
    have h := hm j (mem_of_mem_erase hj)
    have hs := Real.sq_sqrt h.le
    have hn := Real.sqrt_pos.mpr h
    field_simp
    nlinarith
  rw [← Finset.prod_erase_mul s m hi]
  calc
    _ = (w*K/Real.sqrt w)*((∏ j∈s.erase i,m j)*(∏ j∈s.erase i,1/Real.sqrt (m j))) := by
      field_simp
    _ = _ := by
      rw [hp]
      congr 1
      field_simp
      rw [hsq]
      ring

theorem center_gap_identity (q x y : ℝ) (hq : 0≤q ∧ q≤1) :
    q*x^2+(1-q)*y^2 =
      (q*x+(1-q)*y)^2+(Real.sqrt (q*(1-q))*(y-x))^2 := by
  have h := Real.sq_sqrt (mul_nonneg hq.1 (sub_nonneg.mpr hq.2))
  rw [mul_pow,h]
  ring

theorem center_gap_inverse (q x y : ℝ) (hq : 0<q ∧ q<1) :
    let m := q*x+(1-q)*y
    let r := Real.sqrt (q*(1-q))*(y-x)
    m-(1-q)*r/Real.sqrt (q*(1-q))=x ∧
      m+q*r/Real.sqrt (q*(1-q))=y := by
  dsimp only
  have hp : 0<Real.sqrt (q*(1-q)) := Real.sqrt_pos.mpr (mul_pos hq.1 (sub_pos.mpr hq.2))
  constructor <;> field_simp <;> ring

theorem center_gap_jacobian (q : ℝ) (hq : 0<q ∧ q<1) :
    let w := q*(1-q)
    w * ((q*Real.sqrt w+(1-q)*Real.sqrt w)⁻¹) = Real.sqrt w := by
  dsimp only
  have hp : 0<Real.sqrt (q*(1-q)) := Real.sqrt_pos.mpr (mul_pos hq.1 (sub_pos.mpr hq.2))
  have hs := Real.sq_sqrt hp.le
  have he : q*Real.sqrt (q*(1-q))+(1-q)*Real.sqrt (q*(1-q))=Real.sqrt (q*(1-q)) := by ring
  rw [he]
  field_simp
  exact (Real.sq_sqrt (mul_nonneg hq.1.le (sub_nonneg.mpr hq.2.le))).symm

end FragmentationEnergyFormal
#print axioms FragmentationEnergyFormal.finite_gradient_bound
#print axioms FragmentationEnergyFormal.finite_normalized_gradient
#print axioms FragmentationEnergyFormal.mass_product_le_sum
#print axioms FragmentationEnergyFormal.sqrt_mass_product_le
#print axioms FragmentationEnergyFormal.split_mass_weight
#print axioms FragmentationEnergyFormal.small_mass_cancellation
#print axioms FragmentationEnergyFormal.center_gap_identity
#print axioms FragmentationEnergyFormal.center_gap_inverse
#print axioms FragmentationEnergyFormal.center_gap_jacobian
