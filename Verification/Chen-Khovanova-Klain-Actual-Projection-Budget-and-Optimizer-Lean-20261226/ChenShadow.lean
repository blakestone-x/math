import Mathlib
open scoped BigOperators
open Finset
namespace ChenShadow

def P {m : ℕ} (a b : ℝ) (x : Fin m → ℝ) : Prop :=
  (∑ i, x i)=0 ∧ (∀ i, -a  ≤  x i) ∧ (∀ i j, i ≠ j → -b  ≤  x i+x j)

def Hidden {m : ℕ} (K : (Fin m → ℝ) → Prop) : Prop :=
  ∀ w : Fin m → ℝ, (∑ i, w i)=0 → w ≠ 0 →
    ∃ c : Fin m → ℝ, (∑ i, c i)=1 ∧
    ∀ x, K x → ∃ τ : ℝ, ∀ i, 0  ≤  x i+c i+τ*w i

theorem positive_direction {m : ℕ} (w : Fin m → ℝ)
    (hs : (∑ i, w i)=0) (hn : w ≠ 0) : ∃ i, 0 < w i := by
  by_contra! h
  apply hn
  funext i
  change w i = 0
  have hz : ∑ j, -w j = 0 := by simp [hs]
  have hzero := (Finset.sum_eq_zero_iff_of_nonneg
    (s := univ) (f := fun j => -w j) (fun j _ => neg_nonneg.mpr (h j))).mp hz i (mem_univ i)
  linarith

theorem finite_interval {m : ℕ} (w y : Fin m → ℝ)
    (hp : ∃ i, 0<w i)
    (hz : ∀ i, w i=0 → 0 ≤ y i)
    (hpair : ∀ i j, 0<w i → w j<0 → 0 ≤ (-w j)*y i+w i*y j) :
    ∃ τ : ℝ, ∀ i, 0  ≤  y i+τ*w i := by
  classical
  let s := univ.filter (fun i => 0<w i)
  have hn : s.Nonempty := by
    obtain ⟨i, hi⟩ := hp
    exact ⟨i, by simp [s,hi]⟩
  obtain ⟨k,hk,hmax⟩ := exists_max_image s (fun i => -y i/w i) hn
  have hkpos : 0<w k := (mem_filter.mp hk).2
  refine ⟨-y k/w k, fun i => ?_⟩
  by_cases hi : 0<w i
  · have h := hmax i (by simp [s,hi])
    have h' := (div_le_iff₀ hi).mp h
    linarith
  by_cases h0 : w i=0
  · simpa [h0] using hz i h0
  · have hneg : w i<0 := lt_of_le_of_ne (le_of_not_gt hi) h0
    have h' : (-y k/w k)*(-w i)  ≤  y i := by
      have hpair' := hpair k i hkpos hneg
      rw [div_mul_eq_mul_div]
      exact (div_le_iff₀ hkpos).mpr (by nlinarith)
    linarith

theorem actual_polytope_hidden {m : ℕ} (hm : 3  ≤  m) (a b : ℝ)
    (hab : b ≤ 2*a) (budget : ((m:ℝ)-2)*a+b ≤ 1) :
    Hidden (P (m:=m) a b) := by
  classical
  intro w hs hn
  obtain ⟨k,hk⟩ := positive_direction w hs hn
  let S : ℝ := ∑ i, max (w i) 0
  have hS : 0 < S := by
    apply lt_of_lt_of_le hk
    have hr := single_le_sum (s := univ) (f := fun i => max (w i) 0)
      (fun i _ => le_max_right _ _) (mem_univ k)
    exact le_trans (le_max_left _ _) hr
  have hbound (i : Fin m) : w i  ≤  S := by
    exact le_trans (le_max_left _ _) (single_le_sum (s:=univ)
      (f:=fun i => max (w i) 0) (fun i _ => le_max_right _ _) (mem_univ i))
  have hnegSum : (∑ i, max (-w i) 0)=S := by
    calc
      _ = ∑ i, (max (w i) 0 - w i) := by
        apply sum_congr rfl
        intro i _
        by_cases hi : 0 ≤ w i
        · rw [max_eq_right (by linarith : -w i ≤ 0),max_eq_left hi]; ring
        · rw [max_eq_left (by linarith : 0 ≤ -w i),max_eq_right (le_of_not_ge hi)]; ring
      _ = S := by rw [sum_sub_distrib,hs,sub_zero]
  have hboundNeg (i : Fin m) : -w i  ≤  S := by
    rw [←hnegSum]
    exact le_trans (le_max_left _ _) (single_le_sum (s:=univ)
      (f:=fun i => max (-w i) 0) (fun i _ => le_max_right _ _) (mem_univ i))
  let v := 2*a-b
  have hv : 0 ≤ v := by dsimp [v]; linarith
  let slack := (1-((m:ℝ)*a-v))/(m:ℝ)
  have hmpos : 0<(m:ℝ) := by exact_mod_cast (show 0< m by omega)
  have hslack : 0 ≤ slack := by
    apply div_nonneg _ hmpos.le
    dsimp [v]; linarith
  let c : Fin m → ℝ := fun i => a-v*max (w i) 0/S+slack
  refine ⟨c, ?_, ?_⟩
  · dsimp [c]
    rw [sum_add_distrib,sum_sub_distrib,←sum_div,←mul_sum]
    simp only [sum_const,card_univ,Fintype.card_fin,nsmul_eq_mul]
    change (m:ℝ)*a-v*S/S+(m:ℝ)*slack=1
    dsimp [slack]
    field_simp
    ring
  · intro x hx
    apply finite_interval w (fun i => x i+c i) ⟨k,hk⟩
    · intro i hi
      have hx' := hx.2.1 i
      simp [c,hi]
      linarith
    · intro i j hp hq
      have hij : i ≠ j := by intro h; subst j; linarith
      have hxij := hx.2.2 i j hij
      have hxi := hx.2.1 i
      have hxj := hx.2.1 j
      have hpair' : v  ≤  (x i+a)+(x j+a) := by dsimp [v]; linarith
      have hiS : w i/S ≤ 1 := (div_le_iff₀ hS).mpr (by simpa using hbound i)
      have hjS : (-w j)/S ≤ 1 := (div_le_iff₀ hS).mpr (by simpa using hboundNeg j)
      have hq' : 0 ≤ -w j := by linarith
      have hsl : 0 ≤ ((-w j)+w i)*slack := mul_nonneg (by linarith) hslack
      have hbase : (-w j)*(v*w i/S)  ≤  (-w j)*(x i+a)+w i*(x j+a) := by
        by_cases horder : -w j ≤ w i
        · have hm' := mul_le_mul_of_nonneg_left hpair' hq'
          have hinc := mul_nonneg (sub_nonneg.mpr horder) (show 0 ≤ x j+a by linarith)
          have hdec := mul_le_mul_of_nonneg_left hiS (mul_nonneg hq' hv)
          calc
            _ = ((-w j)*v)*(w i/S) := by ring
            _  ≤  _ := by nlinarith
        · have hm' := mul_le_mul_of_nonneg_left hpair' hp.le
          have hinc := mul_nonneg (sub_nonneg.mpr (le_of_not_ge horder)) (show 0 ≤ x i+a by linarith)
          have hdec := mul_le_mul_of_nonneg_left hjS (mul_nonneg hp.le hv)
          calc
            _ = (w i*v)*((-w j)/S) := by ring
            _  ≤  _ := by nlinarith
      simp only [c,max_eq_left hp.le,max_eq_right hq.le,mul_zero,zero_div,sub_zero]
      nlinarith

theorem tetrahedron_rational_witness : Hidden (P (m:=4) (9/32) (7/16)) := by
  apply actual_polytope_hidden <;> norm_num

#print axioms tetrahedron_rational_witness
#print axioms positive_direction
#print axioms finite_interval
#print axioms actual_polytope_hidden
noncomputable def objective (k : ℕ) (x : ℝ) : ℝ :=
  (2*((k:ℝ)+1)/k)*(1-x/2)^(k+1)-(((k:ℝ)+2)/k)*(1-x)^(k+1)

theorem objective_deriv (k : ℕ) (x : ℝ) :
    deriv (objective k) x = (((k:ℝ)+1)/k)*
    (-((k:ℝ)+1)*(1-x/2)^k+((k:ℝ)+2)*(1-x)^k) := by
  have h1 : HasDerivAt (fun t : ℝ => 1-t/2) (-1/2) x := by
    convert (hasDerivAt_const x (1:ℝ)).sub ((hasDerivAt_id x).div_const 2) using 1
    ring
  have h2 : HasDerivAt (fun t : ℝ => 1-t) (-1) x := by
    convert (hasDerivAt_const x (1:ℝ)).sub (hasDerivAt_id x) using 1
    ring
  have h := ((h1.pow (k+1)).const_mul (2*((k:ℝ)+1)/k)).sub
    ((h2.pow (k+1)).const_mul (((k:ℝ)+2)/k))
  convert h.deriv using 1
  simp only [Nat.add_sub_cancel, Nat.cast_add, Nat.cast_one]
  ring

theorem exact_polynomial_unique_maximizer (k : ℕ) (hk : 0 < k) (r : ℝ)
    (hr0 : 0 < r) (hr1 : r < 1) (hr : ((k:ℝ)+2)*r^k=(k:ℝ)+1) :
    let l := 2*(1-r)/(2-r)
    l ∈ Set.Ioo (0:ℝ) 1 ∧ ∀ x ∈ Set.Icc (0:ℝ) 1, x ≠ l →
      objective k x < objective k l := by
  dsimp
  let l := 2*(1-r)/(2-r)
  have hden : 0 < 2-r := by linarith
  have hl0 : 0 < l := div_pos (by linarith) hden
  have hl1 : l < 1 := (div_lt_iff₀ hden).mpr (by linarith)
  have hrel : 1-l=r*(1-l/2) := by dsimp [l]; field_simp; ring
  have hcast : 0 < (k:ℝ) := by exact_mod_cast hk
  have hfac : 0 < ((k:ℝ)+1)/k := div_pos (by linarith) hcast
  have hcont : Continuous (objective k) := by unfold objective; fun_prop
  have hpos (x : ℝ) (hx0 : 0 ≤ x) (hxl : x < l) :
      0 < deriv (objective k) x := by
    have hxr : r*(1-x/2)<1-x := by
      nlinarith [mul_pos (show 0<1-r/2 by linarith) (sub_pos.mpr hxl)]
    have hbase : 0 ≤ r*(1-x/2) := mul_nonneg hr0.le (by linarith)
    have hh := pow_lt_pow_left₀ hxr hbase (Nat.ne_of_gt hk)
    rw [mul_pow] at hh
    have hh' := mul_lt_mul_of_pos_left hh (show 0<(k:ℝ)+2 by positivity)
    rw [←mul_assoc,hr] at hh'
    rw [objective_deriv]
    exact mul_pos hfac (by linarith)
  have hneg (x : ℝ) (hxl : l < x) (hx1 : x ≤ 1) :
      deriv (objective k) x < 0 := by
    have hxr : 1-x<r*(1-x/2) := by
      nlinarith [mul_pos (show 0<1-r/2 by linarith) (sub_pos.mpr hxl)]
    have hh := pow_lt_pow_left₀ hxr (show 0 ≤ 1-x by linarith) (Nat.ne_of_gt hk)
    rw [mul_pow] at hh
    have hh' := mul_lt_mul_of_pos_left hh (show 0<(k:ℝ)+2 by positivity)
    rw [←mul_assoc,hr] at hh'
    rw [objective_deriv]
    exact mul_neg_of_pos_of_neg hfac (by linarith)
  have hmono : StrictMonoOn (objective k) (Set.Icc 0 l) := by
    apply strictMonoOn_of_deriv_pos (convex_Icc _ _) hcont.continuousOn
    intro x hx
    rw [interior_Icc] at hx
    exact hpos x hx.1.le hx.2
  have hanti : StrictAntiOn (objective k) (Set.Icc l 1) := by
    apply strictAntiOn_of_deriv_neg (convex_Icc _ _) hcont.continuousOn
    intro x hx
    rw [interior_Icc] at hx
    exact hneg x hx.1 hx.2.le
  refine ⟨⟨hl0,hl1⟩, ?_⟩
  intro x hx hne
  rcases lt_or_gt_of_ne hne with h|h
  · exact hmono ⟨hx.1,h.le⟩ ⟨hl0.le,le_rfl⟩ h
  · exact hanti ⟨le_rfl,hl1.le⟩ ⟨h.le,hx.2⟩ h

theorem exact_polynomial_max_value (k : ℕ) (hk : 0 < k) (r : ℝ)
    (hr1 : r < 1) (hr : ((k:ℝ)+2)*r^k=(k:ℝ)+1) :
    objective k (2*(1-r)/(2-r)) = (((k:ℝ)+1)/k)/(2-r)^k := by
  have hd : 2-r ≠ 0 := by linarith
  have hk' : (k:ℝ) ≠ 0 := by exact_mod_cast (Nat.ne_of_gt hk)
  have h1 : 1-2*(1-r)/(2-r)/2=1/(2-r) := by field_simp; ring
  have h2 : 1-2*(1-r)/(2-r)=r/(2-r) := by field_simp; ring
  rw [objective,h1,h2,pow_succ,pow_succ,div_pow,div_pow,one_pow]
  field_simp
  linear_combination -r * hr

theorem rational_witness_objective : objective 2 (1/4) = 597/512 := by norm_num [objective]

noncomputable def exactRoot (k : ℕ) : ℝ :=
  (((k:ℝ)+1)/((k:ℝ)+2))^(1/(k:ℝ))

theorem exact_root_properties (k : ℕ) (hk : 0 < k) :
    0 < exactRoot k ∧ exactRoot k < 1 ∧ ((k:ℝ)+2)*(exactRoot k)^k=(k:ℝ)+1 := by
  have hk' : 0<(k:ℝ) := by exact_mod_cast hk
  have hnum : 0 < (k:ℝ)+1 := by positivity
  have hden : 0 < (k:ℝ)+2 := by positivity
  have hbase : 0 < ((k:ℝ)+1)/((k:ℝ)+2) := div_pos hnum hden
  have hbase1 : ((k:ℝ)+1)/((k:ℝ)+2)<1 := (div_lt_iff₀ hden).mpr (by linarith)
  have hexp : 0 < 1/(k:ℝ) := one_div_pos.mpr hk'
  refine ⟨Real.rpow_pos_of_pos hbase _,Real.rpow_lt_one hbase.le hbase1 hexp,?_⟩
  unfold exactRoot
  rw [←Real.rpow_natCast,←Real.rpow_mul hbase.le]
  have h : (1/(k:ℝ))*(k:ℝ)=1 := by field_simp
  rw [h,Real.rpow_one]
  field_simp

theorem exact_all_dimensions_polynomial_optimum (k : ℕ) (hk : 0<k) :
    let r := exactRoot k
    let l := 2*(1-r)/(2-r)
    l ∈ Set.Ioo (0:ℝ) 1 ∧
      objective k l = (((k:ℝ)+1)/k)/(2-r)^k ∧
      ∀ x ∈ Set.Icc (0:ℝ) 1, x ≠ l → objective k x < objective k l := by
  obtain ⟨h0,h1,h⟩ := exact_root_properties k hk
  obtain ⟨hl,hmax⟩ := exact_polynomial_unique_maximizer k hk _ h0 h1 h
  exact ⟨hl,exact_polynomial_max_value k hk _ h1 h,hmax⟩

#print axioms exact_root_properties
#print axioms exact_all_dimensions_polynomial_optimum
#print axioms objective_deriv
#print axioms exact_polynomial_unique_maximizer
#print axioms exact_polynomial_max_value
#print axioms rational_witness_objective
end ChenShadow
