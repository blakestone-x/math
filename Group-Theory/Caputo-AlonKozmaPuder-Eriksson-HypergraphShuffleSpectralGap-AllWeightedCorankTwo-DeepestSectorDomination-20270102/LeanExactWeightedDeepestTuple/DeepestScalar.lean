import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Data.Real.Basic
import Mathlib.Tactic
namespace CaputoTuple
theorem choose_mono_half (m a b : ℕ) (hab : a≤b) (hb : b≤m/2) :
    m.choose a≤m.choose b := by
  induction b with
  | zero =>
    have this : a=0 := by omega
    simp [this]
  | succ b ih =>
    by_cases h : a=b+1
    · simp [h]
    · exact (ih (by omega) (by omega)).trans (Nat.choose_le_succ_of_lt_half_left (by omega))
theorem choose_ge_card {m d : ℕ} (hd : 0<d) (hdm : d<m) : m≤m.choose d := by
  by_cases h : d≤m/2
  · simpa using choose_mono_half m 1 d hd h
  · rw [←Nat.choose_symm hdm.le]
    simpa using choose_mono_half m 1 (m-d) (by omega) (by omega)
noncomputable def deepestRay (j m d : ℕ) : ℝ :=
  1-((j:ℝ)+(m:ℝ))*(d:ℝ)*((m:ℝ)-(d:ℝ))/((j:ℝ)*(m:ℝ)^2)
theorem deepestRay_decompose {j m d : ℕ} (hj : 0<j) (hm : 0<m) :
    deepestRay j m d=((j:ℝ)-d)*(m:ℝ)/((j:ℝ)*((j:ℝ)+m))+
      (d:ℝ)*(j:ℝ)/((m:ℝ)*((j:ℝ)+m))+
      (((j:ℝ)+m)*(d:ℝ)-(j:ℝ)*(m:ℝ))^2/((j:ℝ)*(m:ℝ)^2*((j:ℝ)+m)) := by
  unfold deepestRay
  have hj' : (0:ℝ)<j := by exact_mod_cast hj
  have hm' : (0:ℝ)<m := by exact_mod_cast hm
  field_simp
  ring
theorem deepestRay_outside {j m d : ℕ} (hj : 0<j) (hm : 0<m) :
    ((j:ℝ)-d)*(m:ℝ)/((j:ℝ)*((j:ℝ)+m))≤deepestRay j m d := by
  rw [deepestRay_decompose hj hm]
  have hj' : (0:ℝ)<j := by exact_mod_cast hj
  have hm' : (0:ℝ)<m := by exact_mod_cast hm
  have h1 : 0≤(d:ℝ)*(j:ℝ)/((m:ℝ)*((j:ℝ)+m)) := by positivity
  have h2 : 0≤(((j:ℝ)+m)*(d:ℝ)-(j:ℝ)*(m:ℝ))^2/((j:ℝ)*(m:ℝ)^2*((j:ℝ)+m)) := by positivity
  linarith
theorem deepestRay_quarter_bound {j m d : ℕ} (hj : 0<j) (hm : 0<m) (hd : d≤m) :
    1-((j:ℝ)+m)/(4*(j:ℝ))≤deepestRay j m d := by
  have hj' : (0:ℝ)<j := by exact_mod_cast hj
  have hm' : (0:ℝ)<m := by exact_mod_cast hm
  have hd' : (d:ℝ)≤m := by exact_mod_cast hd
  have hprod : (d:ℝ)*((m:ℝ)-d)≤(m:ℝ)^2/4 := by nlinarith [sq_nonneg ((m:ℝ)-2*d)]
  unfold deepestRay
  apply sub_le_sub_left
  apply (div_le_div_iff₀ (by positivity) (by positivity)).2
  have h1 := mul_le_mul_of_nonneg_left hprod (show 0≤(j:ℝ)+m by positivity)
  have h2 := mul_le_mul_of_nonneg_right h1 (show 0≤4*(j:ℝ) by positivity)
  nlinarith
theorem deepestRay_final {j m : ℕ} (hj : 0<j) (hm : 0<m) :
    deepestRay j m j=(j:ℝ)^2/(m:ℝ)^2 := by
  unfold deepestRay
  have hj' : (0:ℝ)<j := by exact_mod_cast hj
  have hm' : (0:ℝ)<m := by exact_mod_cast hm
  field_simp
  ring
theorem deepest_scalar_comparison {j m d : ℕ} (hj : 2≤j) (hm : 0<m) (hdj : d≤j) (hdm : d≤m) :
    (1:ℝ)/(m.choose d:ℝ)≤deepestRay j m d := by
  have hj' : (2:ℝ)≤j := by exact_mod_cast hj
  have hm' : (0:ℝ)<m := by exact_mod_cast hm
  have hC : (0:ℝ)<(m.choose d:ℝ) := by exact_mod_cast Nat.choose_pos hdm
  by_cases hz : d=0
  · simp [hz,deepestRay]
  by_cases he : d=m
  · simp [he,deepestRay]
  have hd : 0<d := by omega
  have hdm' : d<m := lt_of_le_of_ne hdm he
  have hCm : (m:ℝ)≤(m.choose d:ℝ) := by exact_mod_cast choose_ge_card hd hdm'
  have hb : 1/(m.choose d:ℝ)≤1/(m:ℝ) := one_div_le_one_div_of_le hm' hCm
  have hquarter := deepestRay_quarter_bound (by omega : 0<j) hm hdm
  by_cases hjm : m≤j
  · have hmj : (m:ℝ)≤j := by exact_mod_cast hjm
    have hm2 : (2:ℝ)≤m := by exact_mod_cast (by omega : 2≤m)
    have hR : (1/2:ℝ)≤deepestRay j m d := by
      have hh : ((j:ℝ)+m)/(4*(j:ℝ))≤1/2 := by
        apply (div_le_iff₀ (by positivity)).2
        linarith
      linarith
    exact hb.trans ((one_div_le_one_div_of_le (by norm_num) hm2).trans hR)
  by_cases hmid : m<2*j
  · have hmj : (m:ℝ)<2*(j:ℝ) := by exact_mod_cast hmid
    have hR : (1/4:ℝ)≤deepestRay j m d := by
      have hh : ((j:ℝ)+m)/(4*(j:ℝ))≤3/4 := by
        apply (div_le_iff₀ (by positivity)).2
        linarith
      linarith
    by_cases h4 : 4≤m
    · exact hb.trans ((one_div_le_one_div_of_le (by norm_num) (by exact_mod_cast h4)).trans hR)
    · obtain rfl : j=2 := by omega
      obtain rfl : m=3 := by omega
      interval_cases d <;> norm_num [deepestRay,Nat.choose]
  have hm2j : (m:ℝ)≥2*(j:ℝ) := by exact_mod_cast (by omega : 2*j≤m)
  by_cases hdlt : d<j
  · have hD : (1:ℝ)≤(j:ℝ)-d := by
      have hh : (d:ℝ)+1≤(j:ℝ) := by exact_mod_cast (by omega : d+1≤j)
      linarith
    have h1 : (j:ℝ)*((j:ℝ)+m)≤(m:ℝ)^2 := by
      have ha := mul_le_mul_of_nonneg_right hm2j (le_of_lt hm')
      nlinarith [mul_nonneg (show 0≤(j:ℝ) by positivity) (show 0≤(m:ℝ)-j by linarith)]
    have h2 : (m:ℝ)^2≤((j:ℝ)-d)*(m:ℝ)^2 := le_mul_of_one_le_left (sq_nonneg _) hD
    have h3 : 1/(m:ℝ)≤((j:ℝ)-d)*(m:ℝ)/((j:ℝ)*((j:ℝ)+m)) := by
      apply (div_le_div_iff₀ hm' (by positivity)).2
      nlinarith
    exact hb.trans (h3.trans (deepestRay_outside (by omega) hm))
  have hdeq : d=j := by omega
  subst d
  rw [deepestRay_final (by omega) hm]
  have hchoose : (m.choose 2:ℝ)≤(m.choose j:ℝ) := by exact_mod_cast choose_mono_half m 2 j hj (by omega)
  have hchoose2 : (m.choose 2:ℝ)*2=(m:ℝ)*((m:ℝ)-1) := by
    have h := Nat.choose_succ_right_eq m 1
    simp at h
    have h' : ((m.choose 2*2:ℕ):ℝ)=((m*(m-1):ℕ):ℝ) := by exact_mod_cast h
    push_cast at h'
    rw [Nat.cast_sub (by omega : 1≤m)] at h'
    simpa using h'
  have hm4 : (4:ℝ)≤m := by exact_mod_cast (by omega : 4≤m)
  have hsq : (m:ℝ)^2≤(j:ℝ)^2*(m.choose j:ℝ) := by
    calc
      _ ≤ 2*(m:ℝ)*((m:ℝ)-1) := by nlinarith
      _ = 4*(m.choose 2:ℝ) := by linarith
      _ ≤ (j:ℝ)^2*(m.choose j:ℝ) := mul_le_mul (by nlinarith) hchoose (by positivity) (by positivity)
  exact (div_le_div_iff₀ hC (by positivity)).2 (by simpa [mul_comm] using hsq)
end CaputoTuple

#print axioms CaputoTuple.choose_mono_half
#print axioms CaputoTuple.choose_ge_card
#print axioms CaputoTuple.deepestRay
#print axioms CaputoTuple.deepestRay_decompose
#print axioms CaputoTuple.deepestRay_outside
#print axioms CaputoTuple.deepestRay_quarter_bound
#print axioms CaputoTuple.deepestRay_final
#print axioms CaputoTuple.deepest_scalar_comparison
