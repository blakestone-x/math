import Cert
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
open scoped BigOperators
open MeasureTheory
namespace BapatGini
noncomputable def grid (i : ℕ) : ℝ := (i:ℝ)/20
noncomputable def ratio (x : ℝ) (A : ℕ) : ℝ := x/Real.sqrt (x^2+(A:ℝ)/1000)
noncomputable def pbar (x : ℝ) : ℝ := 1-(∑ j : Fin 4,ratio x (aVals j))/4
theorem ratio_nonneg (x : ℝ) (A : ℕ) (hx : 0≤x) : 0≤ratio x A :=
  div_nonneg hx (Real.sqrt_nonneg _)
theorem ratio_le_one (x : ℝ) (A : ℕ) (hx : 0≤x) (hA : 0<A) : ratio x A≤1 := by
  have ha : 0<(A:ℝ) := by exact_mod_cast hA
  have hs : 0<Real.sqrt (x^2+(A:ℝ)/1000) := Real.sqrt_pos.2 (by positivity)
  apply (div_le_iff₀ hs).mpr
  rw [one_mul,← sq_le_sq₀ hx hs.le,Real.sq_sqrt (by positivity)]
  linarith
theorem ratio_mono (x y : ℝ) (A : ℕ) (hx : 0≤x) (hxy : x≤y) (hA : 0<A) :
  ratio x A≤ratio y A := by
  have ha : 0<(A:ℝ) := by exact_mod_cast hA
  have hy : 0≤y := hx.trans hxy
  have hsx : 0<Real.sqrt (x^2+(A:ℝ)/1000) := Real.sqrt_pos.2 (by positivity)
  have hsy : 0<Real.sqrt (y^2+(A:ℝ)/1000) := Real.sqrt_pos.2 (by positivity)
  apply (div_le_div_iff₀ hsx hsy).mpr
  apply (sq_le_sq₀ (by positivity) (by positivity)).mp
  rw [mul_pow,mul_pow,Real.sq_sqrt (by positivity),Real.sq_sqrt (by positivity)]
  have hh := mul_le_mul_of_nonneg_right ((sq_le_sq₀ hx hy).mpr hxy) (div_nonneg ha.le (by norm_num : 0≤(1000:ℝ)))
  nlinarith
theorem pbar_nonneg (x : ℝ) (hx : 0≤x) : 0≤pbar x := by
  have h : (∑ j : Fin 4,ratio x (aVals j))≤∑ _ : Fin 4,(1:ℝ) :=
    Finset.sum_le_sum (fun j _=>ratio_le_one x (aVals j) hx (aVals_pos j))
  simp at h
  unfold pbar
  linarith
theorem pbar_antitone (x y : ℝ) (hx : 0≤x) (hxy : x≤y) : pbar y≤pbar x := by
  have h : (∑ j : Fin 4,ratio x (aVals j))≤∑ j : Fin 4,ratio y (aVals j) :=
    Finset.sum_le_sum (fun j _=>ratio_mono x y (aVals j) hx hxy (aVals_pos j))
  unfold pbar
  linarith
theorem grid_ratio_lower (i A : ℕ) (hA : 0<A) :
  (k i A:ℝ)/(L:ℝ)≤ratio (grid i) A := by
  have ha : 0<(A:ℝ) := by exact_mod_cast hA
  have hs : 0<Real.sqrt ((grid i)^2+(A:ℝ)/1000) := Real.sqrt_pos.2 (by positivity)
  have hL : 0<(L:ℝ) := by norm_num [L]
  apply (div_le_div_iff₀ hL hs).mpr
  apply (sq_le_sq₀ (by positivity) (by unfold grid; positivity)).mp
  rw [mul_pow,mul_pow,Real.sq_sqrt (by positivity)]
  have H : (k i A:ℝ)^2*(5*(i:ℝ)*(i:ℝ)+2*(A:ℝ))≤5*(L:ℝ)*(L:ℝ)*(i:ℝ)*(i:ℝ) := by
    exact_mod_cast k_square_mul i A
  unfold grid
  nlinarith
theorem sum_k_le (i : ℕ) : (∑ j : Fin 4,k i (aVals j))≤4*L := by
  calc
    _ ≤ ∑ _ : Fin 4,L := Finset.sum_le_sum (fun j _=>k_le i (aVals j))
    _ = _ := by simp
theorem b_cast_formula (i : ℕ) :
  (b i:ℝ)/(4*(L:ℝ))=1-(∑ j : Fin 4,(k i (aVals j):ℝ)/(L:ℝ))/4 := by
  unfold b
  rw [Nat.cast_sub (sum_k_le i),Nat.cast_mul,Nat.cast_ofNat,Nat.cast_sum]
  rw [←Finset.sum_div]
  have hL : (L:ℝ)≠0 := by norm_num [L]
  field_simp
theorem grid_upper (i : ℕ) : pbar (grid i)≤(b i:ℝ)/(4*(L:ℝ)) := by
  rw [b_cast_formula]
  have h : (∑ j : Fin 4,(k i (aVals j):ℝ)/(L:ℝ))≤∑ j : Fin 4,ratio (grid i) (aVals j) :=
    Finset.sum_le_sum (fun j _=>grid_ratio_lower i (aVals j) (aVals_pos j))
  unfold pbar
  linarith
theorem grid_square_upper (i : ℕ) : pbar (grid i)^2≤((b i:ℝ)/(4*(L:ℝ)))^2 :=
  (sq_le_sq₀ (pbar_nonneg _ (by unfold grid; positivity)) (by positivity)).mpr (grid_upper i)
theorem riemann_arithmetic_bound :
  (∑ i ∈ Finset.range 100,pbar (grid i)^2)/20+1/1500 < (379:ℝ)/1000 := by
  have h : (∑ i ∈ Finset.range 100,pbar (grid i)^2)≤∑ i∈Finset.range 100,((b i:ℝ)/(4*(L:ℝ)))^2 :=
    Finset.sum_le_sum (fun i _=>grid_square_upper i)
  have hh : (∑ i∈Finset.range 100,((b i:ℝ)/(4*(L:ℝ)))^2)= (S:ℝ)/(16*(L:ℝ)^2) := by
    simp_rw [div_pow,← Finset.sum_div]
    unfold S
    push_cast
    ring
  rw [hh] at h
  rw [S_exact] at h
  norm_num [L] at h ⊢
  linarith
theorem continuous_ratio (A : ℕ) (hA : 0<A) : Continuous (fun x : ℝ => ratio x A) := by
  unfold ratio
  apply continuous_id.div
  · fun_prop
  · intro x
    exact ne_of_gt (Real.sqrt_pos.2 (by positivity))
theorem continuous_pbar : Continuous pbar := by
  unfold pbar
  have H : ∀ j : Fin 4, Continuous (fun x : ℝ => ratio x (aVals j)) := fun j=>continuous_ratio _ (aVals_pos j)
  fun_prop
theorem pbar_riemann_integral :
  (∫ x in (0:ℝ)..5,pbar x^2)≤(∑ i ∈ Finset.range 100,pbar (grid i)^2)/20 := by
  have hcont : Continuous (fun x : ℝ => pbar x^2) := continuous_pbar.pow 2
  have hsum := intervalIntegral.sum_integral_adjacent_intervals (a:=grid) (n:=100)
    (f:=fun x : ℝ=>pbar x^2) (μ:=volume) (fun k hk=>hcont.intervalIntegrable _ _)
  have h0 : grid 0=0 := by norm_num [grid]
  have h100 : grid 100=5 := by norm_num [grid]
  rw [h0,h100] at hsum
  rw [←hsum,Finset.sum_div]
  apply Finset.sum_le_sum
  intro i hi
  have hle : grid i≤grid (i+1) := by simp [grid,Nat.cast_add]; linarith
  have hI : IntervalIntegrable (fun x : ℝ=>pbar x^2) volume (grid i) (grid (i+1)) := hcont.intervalIntegrable _ _
  have hconst : IntervalIntegrable (fun _ : ℝ=>pbar (grid i)^2) volume (grid i) (grid (i+1)) := continuous_const.intervalIntegrable _ _
  calc
    _ ≤ ∫ x in grid i..grid (i+1),pbar (grid i)^2 := by
      apply intervalIntegral.integral_mono_on hle hI hconst
      intro x hx
      have hxi : 0≤grid i := by unfold grid; positivity
      have hx0 := hxi.trans hx.1
      exact (sq_le_sq₀ (pbar_nonneg x hx0) (pbar_nonneg _ hxi)).mpr (pbar_antitone _ _ hxi hx.1)
    _ = _ := by rw [intervalIntegral.integral_const]; simp [grid,Nat.cast_add]; ring
theorem strict_riemann_integral : (∫ x in (0:ℝ)..5,pbar x^2)+1/1500 < (379:ℝ)/1000 := by
  linarith [pbar_riemann_integral,riemann_arithmetic_bound]
theorem upper_envelope_integral {p : ℝ→ℝ} (hi : IntervalIntegrable (fun x=>p x^2) volume 0 5)
  (hn : ∀ x∈Set.Icc (0:ℝ) 5,0≤p x) (hb : ∀ x∈Set.Icc (0:ℝ) 5,p x≤pbar x) :
  (∫ x in (0:ℝ)..5,p x^2)+1/1500 < (379:ℝ)/1000 := by
  have hh := intervalIntegral.integral_mono_on (by norm_num : (0:ℝ)≤5) hi
    ((continuous_pbar.pow 2).intervalIntegrable _ _)
    (fun x hx=>(sq_le_sq₀ (hn x hx) (pbar_nonneg x hx.1)).mpr (hb x hx))
  linarith [strict_riemann_integral,hh]
theorem gini_strict_margin (moment tail : ℝ) (hm : (899:ℝ)/1000<moment) (ht : tail<379/1000) :
  1/Real.sqrt 2 < moment-tail/2 := by
  have h : 1/Real.sqrt 2 < (1419:ℝ)/2000 := by
    apply (div_lt_iff₀ (Real.sqrt_pos.2 (by norm_num : (0:ℝ)<2))).mpr
    apply (sq_lt_sq₀ (by norm_num) (by positivity)).mp
    rw [mul_pow,Real.sq_sqrt (by norm_num : (0:ℝ)≤2)]
    norm_num
  linarith
theorem tail_model_integrable :
  IntegrableOn (fun x : ℝ => (1/(2*x^2))^2) (Set.Ioi (5:ℝ)) := by
  have H : IntegrableOn (fun x : ℝ => (1/4:ℝ)*x^(-4:ℝ)) (Set.Ioi (5:ℝ)) :=
    (integrableOn_Ioi_rpow_of_lt (a:=(-4:ℝ)) (by norm_num) (c:=5) (by norm_num)).const_mul (1/4:ℝ)
  apply IntegrableOn.congr_fun H _ measurableSet_Ioi
  intro x hx
  have hp : 0<x := lt_trans (by norm_num : (0:ℝ)<5) hx
  change (1/4:ℝ)*x^(-4:ℝ)=(1/(2*x^2))^2
  rw [Real.rpow_neg hp.le,show (4:ℝ)=(4:ℕ) by norm_num,Real.rpow_natCast]
  field_simp [hp.ne']
  ring
theorem tail_model_integral :
  (∫ x in Set.Ioi (5:ℝ),(1/(2*x^2))^2)=(1:ℝ)/1500 := by
  calc
    _ = ∫ x in Set.Ioi (5:ℝ),(1/4:ℝ)*(x^(-4:ℝ)) := by
      apply setIntegral_congr_fun measurableSet_Ioi
      intro x hx
      have hp : 0<x := lt_trans (by norm_num : (0:ℝ)<5) hx
      change (1/(2*x^2))^2=(1/4:ℝ)*x^(-4:ℝ)
      rw [Real.rpow_neg hp.le,show (4:ℝ)=(4:ℕ) by norm_num,Real.rpow_natCast]
      field_simp [hp.ne']
      ring
    _ = _ := by
      rw [integral_const_mul,integral_Ioi_rpow_of_lt (by norm_num : (-4:ℝ)< -1) (by norm_num : (0:ℝ)<5)]
      norm_num [Real.rpow_neg,Real.rpow_natCast]
theorem full_envelope_square_integral {p : ℝ→ℝ}
    (hi : IntegrableOn (fun x=>p x^2) (Set.Ioi (0:ℝ)))
    (hI : IntervalIntegrable (fun x=>p x^2) volume 0 5)
    (hn : ∀ x∈Set.Icc (0:ℝ) 5,0≤p x) (hb : ∀ x∈Set.Icc (0:ℝ) 5,p x≤pbar x)
    (htn : ∀ x∈Set.Ioi (5:ℝ),0≤p x) (htb : ∀ x∈Set.Ioi (5:ℝ),p x≤1/(2*x^2)) :
    (∫ x in Set.Ioi (0:ℝ),p x^2)<(379:ℝ)/1000 := by
  have htailInt : IntegrableOn (fun x=>p x^2) (Set.Ioi (5:ℝ)) := hi.mono_set (fun x hx=>lt_trans (by norm_num : (0:ℝ)<5) hx)
  have htail : (∫ x in Set.Ioi (5:ℝ),p x^2)≤1/1500 := by
    rw [←tail_model_integral]
    apply setIntegral_mono_on htailInt tail_model_integrable measurableSet_Ioi
    intro x hx
    exact (sq_le_sq₀ (htn x hx) (by positivity)).mpr (htb x hx)
  have hleft := upper_envelope_integral hI hn hb
  have hsplit : Set.Ioc (0:ℝ) 5 ∪ Set.Ioi 5 = Set.Ioi 0 := by
    ext x; simp only [Set.mem_union,Set.mem_Ioc,Set.mem_Ioi]; constructor <;> intro h
    · rcases h with h|h <;> linarith
    · by_cases H : x≤5
      · exact Or.inl ⟨h,H⟩
      · exact Or.inr (lt_of_not_ge H)
  have hd : Disjoint (Set.Ioc (0:ℝ) 5) (Set.Ioi 5) := by
    apply Set.disjoint_left.mpr
    intro x hx hy
    exact not_lt_of_ge hx.2 hy
  rw [intervalIntegral.integral_of_le (by norm_num : (0:ℝ)≤5)] at hleft
  rw [←hsplit,setIntegral_union hd measurableSet_Ioi hI.1 htailInt]
  linarith
end BapatGini
#print axioms BapatGini.grid
#print axioms BapatGini.ratio
#print axioms BapatGini.pbar
#print axioms BapatGini.ratio_nonneg
#print axioms BapatGini.ratio_le_one
#print axioms BapatGini.ratio_mono
#print axioms BapatGini.pbar_nonneg
#print axioms BapatGini.pbar_antitone
#print axioms BapatGini.grid_ratio_lower
#print axioms BapatGini.sum_k_le
#print axioms BapatGini.b_cast_formula
#print axioms BapatGini.grid_upper
#print axioms BapatGini.grid_square_upper
#print axioms BapatGini.riemann_arithmetic_bound
#print axioms BapatGini.continuous_ratio
#print axioms BapatGini.continuous_pbar
#print axioms BapatGini.pbar_riemann_integral
#print axioms BapatGini.strict_riemann_integral
#print axioms BapatGini.upper_envelope_integral
#print axioms BapatGini.gini_strict_margin
#print axioms BapatGini.tail_model_integrable
#print axioms BapatGini.tail_model_integral
#print axioms BapatGini.full_envelope_square_integral
